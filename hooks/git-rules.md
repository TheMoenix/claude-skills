Git and deploy rules from the user (they apply to every repo):
- On a feature branch, commit and push when the user asked for it in this session, or a skill the user started says to. No confirmation is needed. End commit messages with the attribution line the session gives.
- On `main`, `dev` and `prod`, the user makes every commit and push: the guard blocks them. Leave changes in the working tree and end your report with a suggested one-line commit message.
- When nobody asked for a commit, leave changes in the working tree and suggest a one-line commit message.
- Run commands that merge, rebase, tag, force push or discard changes only when the user asked for it in this session. The user is asked to confirm each one.
- Deploying is the user's call: leave deploy scripts, pipelines, release merges and cluster changes to them.
