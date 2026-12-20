# Contributing Guide

Thank you for participating in the **MMMUT RESO Bug Hunt**!

## Workflow

1. **Pick or raise an Issue** in the **Issues** tab. Comment to claim it before editing code.
2. **Fork** this repository and clone your fork locally.
3. **Link `upstream`:**
   ```bash
   git remote add upstream https://github.com/Pranshmish/Mantastra-Workshop.git
   ```
4. **Sync `main` and create a feature/fix branch:**
   ```bash
   git switch main
   git fetch upstream
   git merge upstream/main
   git switch -c fix/issue-<number>-short-description
   ```
5. **Make the smallest clean change** that solves the issue. Test in your browser and inspect `git diff`.
6. **Commit using Conventional Commits:**
   ```bash
   git add <files>
   git commit -m "fix: short summary (#<number>)"
   git push -u origin fix/issue-<number>-short-description
   ```
7. **Open a Pull Request** targeting `main` and include `Fixes #<number>` in the description.

## Rules

- Do not push directly to `main`.
- Keep one issue per Pull Request.
- Never commit secrets, `.env` files, or unrelated formatting changes.
- Respond politely to code review comments and push updates to the same branch.
