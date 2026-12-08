# Architecture and delivery

**Status.** React, Node.js, Blender and Git/GitHub are the established directions. JavaScript is preferred. Framework, database, auth and provider selection remain open. The initial checkout contains no implementation or run commands.

Keep the store, trusted order creation and persistent storage as distinct responsibilities. They may ship in one application. The browser displays the catalog and cart. The server owns prices, validation, order writes and safe receipt responses. Serve the pre-rendered assets independently of any appearance generator. See the [order contract](order-contract.md).

| Candidate for team review            | What decides it                                                                                                                     |
| ------------------------------------ | ----------------------------------------------------------------------------------------------------------------------------------- |
| React with Vite and a small Node API | Can both developers run it and deploy or demonstrate both processes with one database?                                              |
| React with server routes in Next.js  | Does a single application simplify routing and local setup for the team?                                                            |
| Managed database and functions       | Check transaction support, migrations and runtime. Switching the intended Node backend to Deno-based Edge Functions needs approval. |

MySQL is a preference. PostgreSQL is another candidate. A managed database, styling library, ORM, TypeScript and authentication provider are choices for the team. Record the approved option and rejected alternatives in the [decision register](../decisions/register.md).

**Hosting decision.** Evaluate the provider's current official terms at selection time. Record date, cost ceiling, support for both contributors, runtime, persistent database, inactivity behavior, media transfer/storage and how to recover for the demo. Candidate sources include [Vercel Hobby](https://vercel.com/docs/plans/hobby), [Vercel Git deployments](https://vercel.com/docs/git) and [Supabase pricing](https://supabase.com/pricing). No service or plan has been selected. Seek separate authorization before provisioning or deploying.

**Local handoff.** Once commands exist, document supported versions, setup, safe environment variable names, migration order, fictional fixtures, start/stop and test commands. Have the other developer start from a clean checkout and demonstrate a purchase after a server/database restart. Rehearse using local media and persistent local storage even if the hosted demo works. The school's public repository requirement applies independently of website hosting.
