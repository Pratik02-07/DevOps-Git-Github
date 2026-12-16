# Git & GitHub — Interview Questions and Answers

Below are all **51 interview questions** from your uploaded Git PDF, in the original order, with short, simple, interview-ready answers and important commands.   Git.pdf

The PDF contains questions only, so the answers are based on standard Git and GitHub practices. For experience-based questions, I have provided sample answers suitable for a fresher or junior DevOps engineer without claiming professional experience you may not have.

---

## 1. What is the difference between `git fetch` and `git pull`, and when should you use each?

**Answer:** `git fetch` downloads remote changes without merging them into the current branch. `git pull` downloads and integrates those changes.

Use fetch to review changes first and pull to update your current branch.

```bash
git fetch origin
git pull origin main
```

## 2. What is the difference between `git rebase` and `git merge`?

**Answer:** Git merge combines two branches and preserves their history. Git rebase moves commits onto another base and creates a linear history.

```bash
git merge feature
git rebase main
```

Merge preserves existing commits, while rebase rewrites the replayed commits.

## 3. What is Git, why do teams use it, and what is a branching strategy?

**Answer:** Git is a distributed version control system used to track source code changes.

Teams use it for collaboration, version management and code recovery.

A branching strategy defines how developers create, manage and merge branches.

## 4. What is `git cherry-pick` and how do you use it?

**Answer:** Git cherry-pick applies a specific commit from another branch to the current branch without merging the entire branch.

```bash
git cherry-pick <commit-id>
```

It is useful when we need only a particular feature or bug fix.

## 5. How do you explain a Git branching strategy for a delivery team?

**Answer:** A branching strategy defines how a team manages development, testing, releases and production code.

For example:

| Branch | Purpose |
|---|---|
| `main` | Production-ready code |
| `develop` | Development and integration |
| `feature/*` | New features |
| `release/*` | Release preparation |
| `hotfix/*` | Urgent production fixes |

This is commonly associated with Git Flow.

## 6. What do `git stash` and `git stash pop` do?

**Answer:** `git stash` temporarily saves uncommitted changes. `git stash pop` restores those changes and removes the stash entry if successful.

```bash
git stash
git stash pop
```

## 7. What is Git stash, and when should you use it?

**Answer:** Git stash temporarily saves unfinished work without creating a commit.

I use it when I need to switch branches or work on an urgent task.

```bash
git stash
git switch main
git stash pop
```

By default, stash does not include untracked files. To include them:

```bash
git stash -u
```

## 8. What is the difference between `git fetch` and `git pull`, including what each does internally?

**Answer:** Git fetch downloads Git objects and updates remote-tracking references such as `origin/main`.

Git pull performs a fetch and then integrates the downloaded changes using merge or rebase.

```text
git fetch → Download

git pull  → Fetch + Merge/Rebase
```

## 9. What does `git add` change in Git's object database and index?

**Answer:** Git add stores the file content as a blob object in Git's object database and updates the staging index to reference that content.

It prepares changes for the next commit.

```bash
git add app.py
```

It does not create a commit.

## 10. How do you handle a Git merge conflict, and do you inspect the source or target branch history?

**Answer:** I check the conflicted files, inspect changes and commit history from both branches, resolve the conflicts, stage the files and complete the merge.

```bash
git status
git log --oneline --graph --all
git diff
git add <file>
git commit
```

I inspect both source and target branches to understand the changes.

## 11. What is Git rebase?

**Answer:** Git rebase replays commits from one branch onto another base commit to create a cleaner, linear history.

```bash
git switch feature
git rebase main
```

We should avoid rebasing shared branches without coordinating with the team.

## 12. How do you clone a Git repository used for multi-environment deployments? Does a local repository get transferred to the remote?

**Answer:** I use `git clone` to download the remote repository to my local machine.

```bash
git clone <repository-url>
git branch -a
```

Cloning transfers repository data from remote to local. Git push transfers local commits to the remote repository.

## 13. How do you resolve a merge conflict when two people change the same file?

**Answer:** I inspect the conflicting changes, decide which changes should be kept, edit the file, remove the conflict markers and commit the resolved file.

```bash
git status
git add <file>
git commit
```

We can keep the current version, incoming version or combine both versions.

## 14. How do you resolve a Git merge conflict automatically?

**Answer:** Git automatically resolves non-conflicting changes. For some conflicts, we can tell Git to prefer the current or incoming branch.

```bash
git merge -X ours feature
```

Or:

```bash
git merge -X theirs feature
```

These options do not resolve every type of conflict. Complex conflicts require manual resolution and testing.

## 15. What is `git checkout`, and what is it used for today?

**Answer:** Git checkout is used to switch branches, inspect commits or restore files.

```bash
git checkout main
git checkout -b feature
```

Modern Git provides separate commands:

```bash
git switch main
git restore app.py
```

## 16. What is a Git merge conflict?

**Answer:** A merge conflict occurs when Git cannot automatically combine changes from different branches.

It commonly happens when two developers modify the same lines differently.

```text
<<<<<<< HEAD
Current branch changes
=======
Incoming branch changes
>>>>>>> feature
```

The developer must resolve the conflict.

## 17. How do Git merge and Git rebase differ when integrating a feature branch into main?

**Answer:** Merge combines the feature branch with main while preserving existing commit history.

Rebase replays feature commits on top of main to create a linear history.

```text
Merge:

A ── B ── C ───── M
      \          /
       D ────── E

Rebase:

A ── B ── C ── D' ── E'
```

## 18. What branching strategies have you used, and which one do you follow now?

**Sample answer:** I have practiced GitHub Flow and studied Git Flow and trunk-based development.

I currently prefer GitHub Flow for my personal projects because it is simple and works well with CI/CD.

```text
main → feature → Pull Request → Review → Merge
```

## 19. What branching strategy do you follow for a large team with a complex application?

**Answer:** For a complex application with scheduled releases, Git Flow can be useful because it separates development, features, releases and production fixes.

For teams delivering continuously, trunk-based development with automated testing and feature flags can be a better choice.

## 20. What is a stale branch in Git?

**Answer:** A stale branch is a branch that has not been updated or actively used for a long time.

It may be outdated, abandoned or already merged.

We review it before deleting it.

```bash
git branch --merged
git branch -d <branch-name>
```

## 21. How do you list all Git commits from the last three days?

**Answer:** We use `git log` with the `--since` option.

```bash
git log --all --since="3 days ago"
```

For short output:

```bash
git log --all --since="3 days ago" --oneline
```

## 22. What branching strategy does your organization follow, and why did you choose it?

**Sample answer:** For my practice projects, I follow GitHub Flow because it is simple, supports frequent releases and integrates easily with CI/CD.

For larger projects with scheduled releases, I would consider Git Flow.

## 23. What is the difference between `git pull` and `git clone`?

**Answer:** Git clone creates a local copy of an existing remote repository.

Git pull updates an existing local repository by fetching and integrating remote changes.

```bash
git clone <repository-url>
git pull origin main
```

## 24. How do `git pull` and `git fetch` differ, and what does `git merge` do?

**Answer:**

| Command | Purpose |
|---|---|
| `git fetch` | Downloads remote changes |
| `git pull` | Downloads and integrates changes |
| `git merge` | Combines development histories |

```bash
git fetch origin
git merge origin/main
```

## 25. How do you inspect the differences between two Git commits?

**Answer:** We use the `git diff` command with two commit IDs.

```bash
git diff <commit1> <commit2>
```

To see only changed file names:

```bash
git diff --name-only <commit1> <commit2>
```

---

# Git Commands and Branching Strategies

## 26. If ten developers push to the same repository, how do you remove the tenth developer's commit?

**Answer:** I use `git revert` to safely undo that specific commit without rewriting the shared history.

```bash
git revert <commit-id>
git push origin main
```

Git revert creates a new commit that reverses the selected changes.

## 27. What is Git stash and when do you use it?

**Answer:** Git stash temporarily stores uncommitted changes. I use it when switching branches or handling urgent tasks without committing unfinished work.

```bash
git stash
git stash list
git stash pop
```

## 28. In Git, what do the push and pull commands do?

**Answer:** Git push sends local commits to the remote repository. Git pull downloads and integrates remote changes into the current local branch.

```text
Push → Local to Remote
Pull → Remote to Local + Integration
```

```bash
git push origin main
git pull origin main
```

## 29. What are Git tags used for?

**Answer:** Git tags mark specific commits, usually for software releases and version tracking.

```bash
git tag -a v1.0.0 -m "Version 1 release"
git push origin v1.0.0
```

Examples: `v1.0.0`, `v1.1.0`, `v2.0.0`.

## 30. What are the different types of branches in Git?

**Answer:** Common branch types used by development teams are:

| Branch | Purpose |
|---|---|
| Main | Production-ready code |
| Develop | Ongoing development |
| Feature | New functionality |
| Release | Release preparation |
| Hotfix | Urgent production fixes |
| Bugfix | Regular bug fixes |

These are naming conventions, not special built-in Git branch types.

## 31. How can you remove the last two Git commits?

**Answer:** If the commits are local, we can use Git reset.

```bash
git reset --soft HEAD~2
```

This removes the last two commits from the current branch but keeps their changes staged.

To discard their changes:

```bash
git reset --hard HEAD~2
```

For shared or pushed commits, use `git revert` instead to avoid rewriting history.

## 32. What Git branching strategies do you use?

**Sample answer:** I have practiced GitHub Flow and understand other common strategies such as Git Flow, GitLab Flow and trunk-based development.

I prefer GitHub Flow for small projects and continuous delivery.

## 33. Which GitHub branching strategy do you use, and how does it work?

**Sample answer:** I use GitHub Flow for my practice projects. Developers create feature branches from main, make changes, push the branch, create a Pull Request and merge after review and testing.

```text
main
  ↓
Feature Branch
  ↓
Commit & Push
  ↓
Pull Request
  ↓
Review & Test
  ↓
Merge into main
```

## 34. What is a trunk-based branching strategy?

**Answer:** Trunk-based development is a strategy where developers frequently integrate small changes into a single main branch.

It uses short-lived branches, automated testing and often feature flags.

It helps reduce merge conflicts and supports continuous delivery.

## 35. Which Git commands do you use in day-to-day work?

**Answer:** I commonly use Git status, add, commit, push, pull, fetch, branch, switch, merge, diff and log to manage source code.

```bash
git status
git add .
git commit -m "Update application"
git push
git pull
git log --oneline
```

## 36. Which Git branching strategies do teams use, and how do you choose one?

**Answer:** Teams commonly use Git Flow, GitHub Flow, GitLab Flow and trunk-based development.

| Strategy | Best suited for |
|---|---|
| Git Flow | Scheduled releases |
| GitHub Flow | Simple CI/CD workflows |
| GitLab Flow | Release or environment-based workflows |
| Trunk-based | Frequent continuous delivery |

The choice depends on team size, release frequency and project requirements.

## 37. Why did you choose that Git branching strategy?

**Sample answer:** I chose GitHub Flow because it is simple, easy to manage and supports code reviews and automated CI/CD pipelines.

It also reduces the complexity of maintaining multiple long-lived branches.

## 38. Which Git commands do you use daily, and what does each one do?

**Answer:**

| Command | Purpose |
|---|---|
| `git clone` | Copy a repository |
| `git status` | Check repository status |
| `git add` | Stage changes |
| `git commit` | Save staged changes |
| `git push` | Upload commits |
| `git pull` | Fetch and integrate changes |
| `git fetch` | Download remote changes |
| `git branch` | Manage branches |
| `git switch` | Switch branches |
| `git merge` | Combine branches |
| `git log` | View commit history |
| `git diff` | View differences |
| `git stash` | Temporarily save changes |
| `git revert` | Undo a commit safely |

## 39. Which Git commands publish a local edit to one file on the remote repository?

**Answer:** I check the changes, stage the required file, commit it and push the commit.

```bash
git status
git add app.py
git commit -m "Update application"
git push origin feature-branch
```

If the main branch is protected, I create a Pull Request.

## 40. What branching strategy do you use, how do you protect the release branch, and how do you fix a production bug?

**Answer:** In Git Flow, I use feature, develop, release, main and hotfix branches.

I protect important branches using Pull Requests, required approvals and CI/CD checks.

For a production bug, I create a hotfix branch from the production version, fix and test the issue, and merge it into main and the relevant development or release branches.

```text
Production Bug
      ↓
Hotfix Branch
      ↓
Fix & Test
      ↓
Pull Request
      ↓
Merge
      ↓
Deploy
```

---

# GitHub, Deployment and Advanced Git

## 41. How do you migrate a Git repository from GitHub to GitLab while preserving full commit history?

**Answer:** I create a mirror clone of the original repository and push it to the new repository.

```bash
git clone --mirror <github-repository-url>

cd repository.git

git push --mirror <gitlab-repository-url>
```

This preserves Git commit history, branches and tags.

GitHub Issues, Pull Requests, secrets and other platform-specific data require separate migration.

Use an empty destination repository because mirror push can overwrite or delete destination references.

## 42. What Git branching strategy do you use, and how do you deploy different branches to different environments?

**Answer:** One approach is to use an environment-based branching strategy and configure CI/CD pipelines to deploy branches to their respective environments.

| Branch | Environment |
|---|---|
| `feature/*` | Preview or testing |
| `develop` | Development |
| `release/*` | Staging / UAT |
| `main` | Production |

Production deployments should require appropriate testing and approvals.

## 43. Which source code management tools have you used?

**Sample answer:** I have hands-on practice with Git for version control and GitHub for remote repository management, branching, Pull Requests and collaboration.

I am also familiar with GitLab, Bitbucket and AWS CodeCommit.

Only mention tools as hands-on experience if you have actually used them.

## 44. What Git branching strategy is used in your organization?

**Sample answer:** In my personal and training projects, I use GitHub Flow. I create feature branches from main and merge changes through Pull Requests after review and testing.

## 45. How is deployment to different environments done from the Git repository?

**Answer:** We configure a CI/CD pipeline to deploy applications based on branch changes, release tags or deployment approvals.

```text
Git Repository
      ↓
CI/CD Pipeline
      ↓
Build & Test
      ↓
Development
      ↓
Staging / UAT
      ↓
Approval
      ↓
Production
```

Tools such as Jenkins, GitHub Actions and AWS CodePipeline can automate this process.

Ideally, the same tested build artifact is promoted between environments.

## 46. What branching strategies do you use?

**Sample answer:** I have practiced GitHub Flow and studied Git Flow, GitLab Flow and trunk-based development.

I choose a branching strategy based on project complexity, team requirements and release frequency.

## 47. If someone force-pushed and the main branch tip was lost, how do you recover it?

**Answer:** I check the Git reflog or another developer's local repository to find the previous commit ID.

```bash
git reflog
```

Once I find the correct commit, I create a recovery branch.

```bash
git branch recovery-main <commit-id>
```

I verify the recovered history before restoring main.

Recovery is possible if the required commit still exists in a repository or backup.

## 48. After recovering the main branch lost in a force-push, how do you publish that history back to the remote?

**Answer:** After verifying the recovered commit and coordinating with the team, I restore the local main branch and push the recovered history using `--force-with-lease`.

```bash
git fetch origin
git switch main
git reset --hard <recovered-commit-id>
git push --force-with-lease origin main
```

I first check for newer remote commits and preserve any valid changes. This operation may also require administrator approval if the branch is protected.

## 49. After a commit in GitHub, which validations do you run? Do you validate before or after the commit?

**Answer:** I perform validations both before committing locally and after pushing to GitHub.

| Before commit | After push |
|---|---|
| Code formatting | CI/CD checks |
| Linting | Automated tests |
| Local unit tests | Build validation |
| Secret scanning | Security scanning |
| Pre-commit hooks | Integration tests |

The Pull Request should be merged only after required validations pass.

## 50. What is the purpose of Git submodules?

**Answer:** Git submodules allow us to include another Git repository inside a parent repository while maintaining its separate history.

The parent repository tracks a specific commit of the submodule.

```bash
git submodule add <repository-url>
```

To download a repository with its submodules:

```bash
git clone --recurse-submodules <repository-url>
```

## 51. What is the difference between `git push --force-with-lease` and `git push --force`?

**Answer:** Git push force overwrites remote branch history without checking whether someone else has updated it.

Force-with-lease checks whether the remote branch matches the expected state before overwriting it.

```bash
git push --force origin feature
```

```bash
git push --force-with-lease origin feature
```

**Force-with-lease is safer**, but both commands rewrite remote history and should be used carefully.

---

# Important Git Interview Comparison Table

| Topic | Difference |
|---|---|
| Git vs GitHub | Version control tool vs repository hosting platform |
| Fetch vs Pull | Download vs download and integrate |
| Clone vs Pull | Create local copy vs update existing copy |
| Merge vs Rebase | Preserve history vs replay commits |
| Reset vs Revert | Move branch reference vs create an undo commit |
| Stash vs Commit | Temporary storage vs recorded snapshot |
| Branch vs Tag | Moving development reference vs usually fixed version reference |
| Fork vs Clone | Server-side repository copy vs local repository copy |
| Pull vs Pull Request | Git command vs collaboration feature |
| Force vs Force-with-lease | Unconditional overwrite vs checked overwrite |
| Restore vs Reset | Restore file/index content vs reset references or index |

# Git Reset — Important Interview Question

| Mode | Commit removed from branch | Staging area | Working directory |
|---|---|---|---|
| `--soft` | Yes | Preserved | Preserved |
| `--mixed` | Yes | Reset | Preserved |
| `--hard` | Yes | Reset | Reset |

```bash
git reset --soft HEAD~1
git reset --mixed HEAD~1
git reset --hard HEAD~1
```

**Remember:** Prefer `git revert` when undoing commits on shared branches.

---

# Most Important Questions to Practice for a DevOps Interview

Prioritize these questions from the 51-question set:

| Priority | Topic | Question numbers |
|---|---|---|
| Very High | Fetch vs Pull | 1, 8, 24 |
| Very High | Merge vs Rebase | 2, 11, 17 |
| Very High | Merge Conflicts | 10, 13, 14, 16 |
| Very High | Branching Strategies | 3, 5, 18, 19, 34, 36 |
| Very High | Reset vs Revert | 26, 31 |
| High | Git Stash | 6, 7, 27 |
| High | Cherry-pick | 4 |
| High | Branch Protection | 40 |
| High | Multi-environment Deployment | 42, 45 |
| High | CI/CD Validations | 49 |
| High | Force Push and Recovery | 47, 48, 51 |
| Medium | Repository Migration | 41 |
| Medium | Git Tags | 29 |
| Medium | Git Submodules | 50 |

For your DevOps preparation, practice these commands in your existing `git-training` repository on Ubuntu. Use a separate disposable repository for destructive commands such as `git reset --hard`, force-push and history recovery.

**Interview tip:** Answer with three things whenever possible: **what it is, why we use it, and one example command.** This will keep your answers short, technical and easy to remember.