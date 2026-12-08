# Reconcile the 25 existing initialization issues with their GitHub Project fields.
# Run in PowerShell. Default is read-only. Use -Apply to fill missing values.
[CmdletBinding()]
param([switch]$Apply)

$ErrorActionPreference = 'Stop'
$owner = 'im24a-burtonp'
$repo = "$owner/orbits-product-concept"
$projectNumber = '1'
$projectUrl = "https://github.com/users/$owner/projects/$projectNumber"

function Invoke-Gh([string[]]$Arguments) {
    $output = & gh @Arguments
    if ($LASTEXITCODE -ne 0) { throw "GitHub CLI failed during '$($Arguments[0]) $($Arguments[1])'." }
    $output -join [Environment]::NewLine
}

function Get-BoardItems {
    $result = (Invoke-Gh @('project','item-list',$projectNumber,'--owner',$owner,'--limit','1000','--format','json')) | ConvertFrom-Json
    if ($result.totalCount -gt @($result.items).Count) { throw 'Incomplete Project inventory. Check pagination.' }
    $result.items
}

function Get-Option($Field, [string[]]$Names) {
    foreach ($name in $Names) {
        $option = $Field.options | Where-Object name -eq $name
        if ($option) { return $option }
    }
}

function Set-Field($Item, $Field, [string[]]$ValueArguments) {
    $arguments = @('project','item-edit','--id',$Item.id,'--project-id',$project.id,'--field-id',$Field.id) + $ValueArguments
    $null = Invoke-Gh $arguments
}

$project = (Invoke-Gh @('project','view',$projectNumber,'--owner',$owner,'--format','json')) | ConvertFrom-Json
if ($project.url -ne $projectUrl -or $project.title -ne 'ORBITS Board') { throw 'Unexpected Project identity.' }
$fields = ((Invoke-Gh @('project','field-list',$projectNumber,'--owner',$owner,'--limit','100','--format','json')) | ConvertFrom-Json).fields
$status = $fields | Where-Object name -eq 'Status'
$priority = $fields | Where-Object name -eq 'Priority'
$estimate = $fields | Where-Object name -eq 'Estimate'
Write-Host "Project fields:" ($fields.name -join ', ')
Write-Host "Workflow:" ($status.options.name -join ', ')
$priorities = @{
    Must = Get-Option $priority @('Must','P0','High')
    Should = Get-Option $priority @('Should','P1','Medium')
    Could = Get-Option $priority @('Could','P2','Low')
}
$items = @(Get-BoardItems)
$expected = @{}
foreach ($number in 1..25) {
    $url = "https://github.com/$repo/issues/$number"
    $issue = (Invoke-Gh @('issue','view',$url,'--json','number,title,url,body,state')) | ConvertFrom-Json
    if ($issue.url -ne $url -or $issue.body -notmatch '\*\*Planning\*\* (Must|Should|Could) · (\d+) person-hours') {
        throw "Could not read initialization estimate for $url. Check the issue manually."
    }
    $rank = $Matches[1]
    $hours = [int]$Matches[2]
    $entries = @($items | Where-Object { $_.content.url -eq $url })
    if ($entries.Count -gt 1) { throw "Repeated Project item for $url" }
    $initial = switch ($number) { 1 {'In progress'} {$_ -in 2..4} {'Ready'} default {'Backlog'} }
    if (!$Apply) {
        [pscustomobject]@{Issue=$number; Title=$issue.title; Membership=$entries.Count; CurrentStatus=$entries[0].status; InitialStatus=$initial; Priority=$rank; PersonHours=$hours}
        continue
    }
    if (!$entries.Count) {
        $null = Invoke-Gh @('project','item-add',$projectNumber,'--owner',$owner,'--url',$url)
        $items = @(Get-BoardItems)
        $entries = @($items | Where-Object { $_.content.url -eq $url })
        if ($entries.Count -ne 1) { throw "Could not verify new membership for $url" }
    }
    $item = $entries[0]
    $targetStatus = Get-Option $status @($initial)
    # Promote the initially auto-added Backlog only during initial field setup.
    $initialBacklog = $item.status -eq 'Backlog' -and !$item.priority -and $null -eq $item.estimate
    if ($issue.state -eq 'OPEN' -and $targetStatus -and (!$item.status -or $initialBacklog) -and $item.status -ne $targetStatus.name) {
        Set-Field $item $status @('--single-select-option-id',$targetStatus.id)
    }
    if (!$item.priority -and $priorities[$rank]) { Set-Field $item $priority @('--single-select-option-id',$priorities[$rank].id) }
    if ($null -eq $item.estimate -and $estimate) { Set-Field $item $estimate @('--number',[string]$hours) }
    $expected[$url] = $rank
}
if (!$Apply) { return }

$verified = @(Get-BoardItems)
foreach ($url in $expected.Keys) {
    $matchesForIssue = @($verified | Where-Object { $_.content.url -eq $url })
    if ($matchesForIssue.Count -ne 1) { throw "Final membership check failed for $url" }
    $item = $matchesForIssue[0]
    if (!$item.status -or ($priorities[$expected[$url]] -and !$item.priority) -or ($estimate -and $null -eq $item.estimate)) {
        throw "Missing Project fields on $url"
    }
    [pscustomobject]@{Issue=$url; Title=$item.title; Status=$item.status; Priority=$item.priority; Estimate=$item.estimate}
}
Write-Host "Verified $($expected.Count) unique repository issues on $projectUrl."
