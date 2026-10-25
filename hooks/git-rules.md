Git and deploy rules from the user (they apply to every repo):
- The user makes every commit. Leave changes in the working tree and end your report with a suggested one-line commit message.
- Run commands that commit, push, merge, rebase, tag or discard changes only when the user asked for it in this session. The user is asked to confirm each one.
- Deploying is the user's call: leave deploy scripts, pipelines, release merges and cluster changes to them.
