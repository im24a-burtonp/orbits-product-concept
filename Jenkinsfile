pipeline {
    agent any

    environment {
        PROJECT_NAME = 'orbits-product-concept'
        BRANCH_NAME  = 'main'
        REPO_URL     = "https://github.com/im24a-burtonp/${PROJECT_NAME}.git"
    }

    stages {
        stage('Checkout') {
            steps {
                git branch: env.BRANCH_NAME,
                    url: env.REPO_URL
            }
        }
    }
}
