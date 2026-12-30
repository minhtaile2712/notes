---
title: git
---

# Git

- `git update-ref -d HEAD`: undo the initial commit and keep your files
- `git show beb3 -- path/to/file`: Displays the commit metadata (author, date, message) followed by the diff.
- `git diff beb3^ beb3 -- path/to/file`: Displays only the diff.
- add `-w` flag to ignore whitespace and line endings.
- `^M` symbol represents a CR (\r) character. Windows uses CRLF (\r\n). Linux/macOS use LF (\n).
- `git show beb3^:path/to/file > ~/workspaces/before.txt`
- `git show beb3:path/to/file > ~/workspaces/after.txt`

```sh
# ignore CRLF change when viewing blames
echo 'b3e3ac430f1ea6887636e467eaa1b27cb91f82de' > .git-blame-ignore-revs
git config blame.ignoreRevsFile .git-blame-ignore-revs

# converse CRLF to LF
echo '* text=auto' > .gitattributes
git add --renormalize .
```

## Initial setup

```sh
git config --global alias.loga 'log --oneline --graph --all'
git config --global alias.logog 'log --oneline --graph'
git config --global alias.logof 'log --oneline --first-parent'
git config --global fetch.prune true
git config --global init.defaultBranch 'main'
git config --global user.name "minhtaile2712"
git config --global user.email "minhtaile2712@gmail.com"
# git config --list --show-origin # check
```

## git worktree

```sh
# create ../wionpos-check with branch wionposv3/dev checked out
git worktree add ../wionpos-check wionposv3/dev

# creates new branch tailm/wionpos-dev from wionposv3/dev and checks it out in ../wionpos-check
git worktree add ../wionpos-check wionposv3/dev -b tailm/wionpos-dev

# remove a worktree
git worktree remove ../wionpos-check
```

## Clone

```sh
git clone https://github.com/minhtaile2712/tests
# Clone to different name
git clone https://github.com/minhtaile2712/tests tai-tests
```

## Branch

```sh
git branch # list local branches
git branch -r # list remote branches
git branch -a # list all branches
git branch -l '*tailm' # list matched local branches
```

Create branch

```sh
git branch new-branch # Based on the current
git branch new-branch origin/remote-branch # Tracking a remote
```

Switch branch

```sh
git switch old-branch # Switch to existing one
git switch - # Switch to previous one

git switch --detach tag-name # Switch to tag
git switch -c new-branch-name tag-name # create a new branch starting at that tag
git checkout tag_name
```

Create branch and switch to it

```sh
git switch -c new-branch # Based on the current
git switch -c new-branch origin/remote-branch # Tracking a remote
```

Delete branch

```sh
git branch -d branch-name
# Force
git branch -D branch-name
# Remote branch
git push origin -d branch-name
```

Refresh branch

```sh
git fetch
git rebase origin/original-branch
git log --oneline --graph
git push
```

See upstream of a branch
`git status -sb`

Fetch and pull (update and upgrade)

```sh
git fetch origin wionpos/stagging
git fetch -u origin wionpos/stagging:wionpos/stagging
```

## Staging

```sh
# check files status
git status

# see what you’ve changed but not yet staged
git diff

# add new files for tracking
git add <file-name1> [<file-name2>]

# add all files for tracking
git add .

# view the changes you staged for the next commit
git diff --cached
# or
git diff --staged

# unstage a staged file, run:
git restore --staged file1

# remove all files from stage, run:
git restore --staged .
git reset HEAD -- .

# de-modify a modified file, run:
git restore file1
```

## Cherrypick

```sh
git cherry-pick -m 1 <merge-commit-hash>
```

## Files

```sh

# remove file from staging area but keep the file in your working tree

# keep the file on your hard drive but not have Git track it anymore
git rm --cached file1

# remove files from your working directory and your tracked files
git rm file1 file2

# rename
git mv filefrom fileto
```

## Commits

```sh
git commit -m "first commit"

# stage and commit every file that is already tracked
git commit -a -m "stage every file that is already tracked"

# undoing Things
git commit --amend
```

```sh
### See all the branches that haven’t yet been merged in

$ git branch --no-merged

### Changing a branch name

$ git branch --move bad-name new-name

### To see the corrected branch on the remote, push it

$ git push --set-upstream origin corrected-branch-name
$ git push origin --delete bad-branch-name

$ git branch --move master main
$ git push --set-upstream origin main
$ git push origin --delete master

## Remote Branches

### Get a full list of remote references

$ git ls-remote <remote>
$ git remote show <remote>

## Merging (test to main)

$ git checkout main
$ git merge test
```

## Remotes

```sh
### Show your remotes

$ git remote
$ git remote -v

### Add new remote

$ git remote add origin2 https://github.com/minhtaile2712/test2.git

### Fetches any data from server that you don’t yet have

git fetch

## Logging

### Show commit history for the desired branch

$ git log testing

### Print out the history of your commits,

### showing where your branch pointers are

### and how your history has diverged.

$ git log --oneline --decorate --graph --all
$ git log --oneline --decorate

## find dangling commit

git fsck --lost-found

## Tracking

git checkout --track origin/serverfix
git checkout -b sf origin/serverfix
```

## Submodules

```sh
# add submodule
git submodule add https://github.com/minhtaile2712/minhtaile2712 path/to/subm
git submodule init
git submodule update

# remove the submodule entry from .git/config
git submodule deinit -f path/to/submodule

# remove the submodule directory from the superproject's .git/modules directory
rm -rf .git/modules/path/to/submodule

# remove the entry in .gitmodules and remove the submodule directory located at path/to/submodule
git rm -f path/to/submodule


# clone repository with submodules
git clone --recurse-submodules https://github.com/chaconinc/MainProject
# for already cloned project
git submodule init
git submodule update

# or
git submodule update --init

# or for nested submodules
git submodule update --init --recursive

# fetch and update submodules
git submodule update --remote
```

## pull request (pr)

```sh
git clone https://github.com/canonical/cloud-init.git
cd cloud-init
git fetch origin pull/5752/head:pr-5752
git checkout pr-5752
code .
```
