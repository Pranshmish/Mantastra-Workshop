# MMMUT RESO Workshop Guide: From Git to Production with AI

A structured, end-to-end handbook covering all workshop topics in practical execution order: **Git & GitHub** -> **AI-Powered Coding Assistants** -> **Prompt Engineering** -> **Deployment Using Vercel**.

---

## Table of Contents

1. [Workshop Roadmap & Agenda](#workshop-roadmap--agenda)
2. [Pre-Workshop Setup Checklist](#pre-workshop-setup-checklist)
3. [Module 1: Git & GitHub](#module-1-git--github)
4. [Module 2: AI-Powered Coding Assistants](#module-2-ai-powered-coding-assistants)
5. [Module 3: Prompt Engineering](#module-3-prompt-engineering)
6. [Module 4: Deployment Using Vercel](#module-4-deployment-using-vercel)
7. [End-to-End Hands-On Mini-Project](#end-to-end-hands-on-mini-project)
8. [Quick Reference Cheat Sheet](#quick-reference-cheat-sheet)

---

## Workshop Roadmap & Agenda

| Order | Module | Core Focus | Outcome |
| :--- | :--- | :--- | :--- |
| 1 | **Git & GitHub** | Version control, repo management, collaboration | Local repo synced to GitHub with branches and a Pull Request |
| 2 | **AI-Powered Coding Assistants** | AI IDEs, copilots, agentic dev tools | Understanding how to integrate AI safely into a Git workflow |
| 3 | **Prompt Engineering** | Structured prompting techniques for coding & problem solving | Reusable prompt templates producing reliable, verifiable outputs |
| 4 | **Deployment Using Vercel** | Hosting, CI/CD, env vars, deployment configs | Live web app deployed from GitHub with preview & production pipelines |

**Why this order?**
- Setting up **Git & GitHub** first gives you version control and a safety net before generating or editing code.
- Learning **AI Coding Assistants** next introduces the tools you will use inside your repository.
- Mastering **Prompt Engineering** teaches you how to drive those tools with precision.
- Finishing with **Vercel** takes your finished GitHub repository live on the internet.

---

## Pre-Workshop Setup Checklist

- [ ] **Git** installed (`git --version`)
- [ ] **VS Code** or an AI-enabled editor installed (e.g., Cursor, VS Code + Copilot)
- [ ] **Node.js (LTS)** installed (`node -v`, `npm -v`) — for web app & Vercel CLI
- [ ] **GitHub** account created and verified
- [ ] **Vercel** account created (recommended: sign in with GitHub)
- [ ] Modern web browser (Chrome, Edge, Firefox)

---

## Module 1: Git & GitHub

> **Objective:** Track changes reliably, manage repositories cleanly, and collaborate with teams without losing work.

### 1.1 Key Concepts

- **Version Control System (VCS):** Tracks file changes over time so you can inspect history, compare versions, revert mistakes, and work in parallel.
- **Git vs. GitHub:**
  - **Git:** Local, distributed command-line tool that tracks commits and branches on your machine.
  - **GitHub:** Cloud hosting platform for Git repositories that adds Pull Requests, Issues, code reviews, Actions (CI/CD), and collaboration controls.
- **The Three Git Areas:**
  1. **Working Directory:** Files you are currently editing.
  2. **Staging Area (Index):** Snapshot of changes marked for the next commit (`git add`).
  3. **Local Repository:** Committed history stored in `.git/` (`git commit`).
  4. **Remote Repository:** Cloud copy on GitHub (`git push` / `git pull`).

```text
Working Directory  --[git add]-->  Staging Area  --[git commit]-->  Local Repo  --[git push]-->  GitHub (Remote)
                                                                                 <--[git pull]--
```

### 1.2 One-Time Local Configuration

```bash
git config --global user.name "Your Name"
git config --global user.email "you@example.com"
git config --global init.defaultBranch main
git config --list
```

**Authentication with GitHub:**
- **HTTPS + Personal Access Token (PAT)** or **GitHub CLI** (`gh auth login`) — easiest for beginners.
- **SSH Keys** — recommended for long-term daily use (`ssh-keygen -t ed25519 -C "you@example.com"`).

### 1.3 Core Daily Workflow

```bash
# Start a new repo or copy an existing one
git init                                  # Initialize repo in current folder
git clone https://github.com/user/repo.git

# Check state & inspect changes
git status                                # See modified, staged, untracked files
git diff                                  # Unstaged changes
git diff --staged                         # Staged changes

# Stage & commit
git add index.html                        # Stage one file
git add .                                 # Stage all tracked/new changes
git commit -m "feat: add landing hero"    # Save snapshot with clear message

# View history
git log --oneline --graph --all
```

### 1.4 Commit Message Best Practices (Conventional Commits)

Use a short, imperative format: `<type>: <summary>`.

| Prefix | Meaning | Example |
| :--- | :--- | :--- |
| `feat:` | New feature | `feat: add responsive navbar` |
| `fix:` | Bug fix | `fix: prevent empty form submit` |
| `docs:` | Documentation only | `docs: add setup instructions` |
| `refactor:` | Code cleanup, no behavior change | `refactor: extract api helper` |
| `style:` | Formatting / CSS | `style: align card spacing` |
| `chore:` | Config, deps, tooling | `chore: update .gitignore` |

### 1.5 Branching & Merging

Branches let you build features or fixes in isolation without breaking `main`.

```bash
git branch                                # List local branches
git switch -c feat/login-form             # Create & switch to a new branch
git switch main                           # Switch back to main
git merge feat/login-form                 # Merge feature branch into main
git branch -d feat/login-form             # Delete merged branch
```

**Handling Merge Conflicts:**
1. Run `git status` to identify conflicted files.
2. Open the file and locate markers:
   ```text
   <<<<<<< HEAD
   Current branch content
   =======
   Incoming branch content
   >>>>>>> feat/login-form
   ```
3. Keep the correct code and remove all `<<<<<<<`, `=======`, `>>>>>>>` markers.
4. Stage and commit the resolution:
   ```bash
   git add <resolved-file>
   git commit -m "fix: resolve merge conflict in navbar"
   ```

### 1.6 Repository Management on GitHub

- **Connecting a Remote:**
  ```bash
  git remote add origin https://github.com/<username>/<repo>.git
  git remote -v
  git push -u origin main
  ```
- **Syncing Updates:**
  - `git fetch` — downloads remote info without modifying your working files.
  - `git pull` — fetches and merges remote changes into your current branch.
  - `git push` — uploads your local commits to GitHub.
- **Essential Repository Files:**
  - `README.md` — project purpose, features, tech stack, setup & run steps, live demo URL.
  - `.gitignore` — prevents committing secrets and generated folders.
    ```gitignore
    node_modules/
    dist/
    build/
    .env
    .env.local
    .vercel/
    .DS_Store
    ```
  - `LICENSE` — defines how others can use your code (e.g., MIT).
- **Security Rule:** Never commit API keys, passwords, `.env` files, or private tokens. If leaked, rotate/revoke the key immediately—deleting it in a new commit does not remove it from Git history.

### 1.7 Collaborative Development Workflow: Issues, Bug Fixing & Pull Requests

In open-source and team workshops, contributors never push directly to `main`. Instead, follow the **Issue -> Fork/Branch -> Fix -> Pull Request** cycle:

```text
Find Bug -> Raise Issue -> Fork & Sync -> Branch -> Fix & Test -> Push -> Open PR -> Review -> Merge (Issue Auto-Closes)
```

#### Step 1: Find a Bug & Raise a GitHub Issue
1. Search existing Issues first to avoid duplicates.
2. Click **Issues -> New Issue** and write a clear, reproducible report.
3. Add relevant labels (e.g., `bug`, `good first issue`, `documentation`, `enhancement`).
4. If you want to fix an existing issue, comment to claim it before starting work (wait to be assigned in team repos).

**Bug Report Issue Template:**
```markdown
### Bug Description
Short summary of what is broken.

### Steps to Reproduce
1. Go to '...'
2. Click '...'
3. Observe error

### Expected Behavior
What should happen instead.

### Actual Behavior / Error
Exact error message, console log, or screenshot.

### Environment
- OS / Browser: e.g., Windows 11 / Chrome
- Branch / Commit: e.g., main
```

#### Step 2: Fork & Sync the Repository (Workshop / External Repos)
When you do not have direct write access to the organizer's repository:
1. Click **Fork** on the original GitHub repository to create a copy under your account.
2. Clone **your fork** and link the original repo as `upstream`:
   ```bash
   git clone https://github.com/<your-username>/<repo>.git
   cd <repo>
   git remote add upstream https://github.com/<org-or-owner>/<repo>.git
   git remote -v
   ```
3. Before starting any fix, sync your `main` branch with `upstream`:
   ```bash
   git switch main
   git fetch upstream
   git merge upstream/main
   git push origin main
   ```

#### Step 3: Create a Branch & Fix the Bug
1. Create a descriptive branch linked to the issue number:
   ```bash
   git switch -c fix/issue-12-navbar-overflow
   ```
2. Reproduce the bug locally before editing code.
3. Make the **smallest clean fix** that solves the issue (avoid unrelated formatting or file edits).
4. Test your fix and inspect every changed line with `git diff`.

#### Step 4: Commit & Push Your Fix
```bash
git status
git add <changed-files>
git commit -m "fix: prevent navbar overflow on mobile (#12)"
git push -u origin fix/issue-12-navbar-overflow
```

#### Step 5: Raise a Pull Request (PR)
1. Open your fork (or the original repo) on GitHub and click **Compare & pull request**.
2. Confirm the target **base** (`<owner>/main`) and source **compare** (`<your-username>/fix/issue-12-navbar-overflow`).
3. Use a linking keyword so GitHub **auto-closes the issue on merge**:
   - `Fixes #12`, `Closes #12`, or `Resolves #12`
4. Attach screenshots/GIFs for UI bug fixes. (Use **Draft PR** if the work is still in progress and you want early feedback.)

**Pull Request Description Template:**
```markdown
### Summary
Fixes #12

Briefly describe the root cause and what this PR changes.

### Changes Made
- Updated mobile CSS flex-wrap in `navbar.css`
- Verified layout at 375px, 768px, and 1280px widths

### How to Test
1. Run the app locally
2. Resize viewport below 600px
3. Confirm nav links do not overflow horizontally

### Checklist
- [ ] Tested locally with no console/build errors
- [ ] No unrelated files or secrets included
- [ ] Linked the related issue
```

#### Step 6: Code Review & Updating an Open PR
- **Addressing feedback:** Make edits on the **same branch**, commit, and push—the open PR updates automatically. Do not open a new PR for review fixes.
- **If your PR has conflicts or falls behind `main`:**
  ```bash
  git fetch upstream
  git switch fix/issue-12-navbar-overflow
  git merge upstream/main          # Resolve any conflicts, then:
  git add <resolved-file>
  git commit -m "fix: sync branch with upstream main"
  git push
  ```
- **Review etiquette:** Respond politely to comments, mark conversations resolved after fixing, and re-request review when ready.

#### Step 7: Merge, Clean Up & Branch Protection
1. Maintainer merges the PR (**Merge commit**, **Squash and merge**, or **Rebase and merge**).
2. The linked issue (`Fixes #12`) closes automatically.
3. Delete the merged feature branch on GitHub and locally:
   ```bash
   git switch main
   git pull upstream main
   git push origin main
   git branch -d fix/issue-12-navbar-overflow
   ```
4. **Branch Protection Rules (Repo Settings):** Maintainers should protect `main` by requiring Pull Requests, at least 1 review approval, and passing status checks before merging.

### 1.8 Safe Undo & Recovery Commands

| Goal | Command |
| :--- | :--- |
| Discard edits in one unstaged file | `git restore <file>` |
| Unstage a file without losing edits | `git restore --staged <file>` |
| Temporarily save uncommitted work | `git stash` / `git stash pop` |
| Undo a pushed commit safely | `git revert <commit-hash>` |
| Recover a lost commit/branch pointer | `git reflog` |

> **Rule of Thumb:** Avoid `git push --force` on shared branches (`main`). If rewriting history on a personal branch, prefer `git push --force-with-lease`.

---

## Module 2: AI-Powered Coding Assistants

> **Objective:** Understand the modern AI developer tool landscape and use coding assistants productively without sacrificing code quality or security.

### 2.1 What Are AI-Powered Coding Assistants?

AI coding assistants use Large Language Models (LLMs) trained on code and documentation to help developers write, understand, debug, refactor, and ship software faster.

### 2.2 Categories of AI Development Tools

| Category | How It Works | Examples | Best For |
| :--- | :--- | :--- | :--- |
| **Inline Autocomplete** | Predicts the next line or block as you type | GitHub Copilot, Supermaven, Codeium | Boilerplate, repetitive code, fast completions |
| **IDE Chat & Edit** | Reads open files/workspace to explain or edit code | Cursor, GitHub Copilot Chat, Windsurf, VS Code AI extensions | Targeted fixes, refactoring, Q&A over a repo |
| **Agentic / CLI Coding Tools** | Plans multi-step tasks, edits multiple files, runs terminal commands & tests | Antigravity, Claude Code, Codex CLI, Gemini CLI | Feature scaffolding, multi-file refactors, debugging loops |
| **General Chat & Reasoning UIs** | Browser/desktop assistants for ideation, architecture, learning | ChatGPT, Claude, Gemini | Design discussions, algorithm explanation, prompt drafting |
| **Specialized Dev Tools** | Focused on UI generation, docs, SQL, or PR reviews | v0 (UI), Stitch, Copilot PR Review, CodeRabbit | Rapid UI prototyping, automated PR feedback |

### 2.3 High-Value Use Cases in the Software Lifecycle

1. **Project Scaffolding:** Generate folder structures, starter configs, and boilerplate routes.
2. **Code Explanation:** Summarize unfamiliar files, regexes, error traces, or legacy functions.
3. **Debugging:** Analyze stack traces, reproduce edge cases, and propose targeted fixes.
4. **Refactoring:** Improve readability, remove duplication, add types, or modernize syntax.
5. **Testing:** Generate unit tests, edge-case inputs, and integration test templates.
6. **Documentation:** Draft `README.md`, API docs, JSDoc/docstrings, and PR descriptions.
7. **Git Assistance:** Summarize diffs, draft commit messages, explain merge conflicts.

### 2.4 Effective AI + Git Workflow

Treat an AI assistant like a fast junior developer—you remain the engineer and reviewer.

1. **Branch first:** Create a feature branch before letting an AI make broad edits.
2. **Keep tasks small:** Ask for one focused change at a time.
3. **Inspect every diff:** Run `git diff` or review changes in your IDE before accepting or committing.
4. **Verify behavior:** Run the app, linter, type-checker, and tests after every AI-assisted change.
5. **Commit clean checkpoints:** Commit working states frequently so you can revert bad AI edits instantly.

### 2.5 Limitations, Risks & Safety Hygiene

- **Hallucinations:** AI may invent non-existent library methods, flags, or outdated APIs—verify against official docs or run the code.
- **Security Vulnerabilities:** Review generated code for hardcoded secrets, missing input validation, SQL/XSS injection, or insecure defaults.
- **Sensitive Data:** Never paste API keys, passwords, `.env` values, or private user data into prompts.
- **Over-engineering:** Watch for unnecessary dependencies or abstractions; keep solutions minimal.
- **Dependency Checks:** Verify any newly suggested package name actually exists and is actively maintained before installing.
- **Understanding First:** Never submit code you cannot explain line by line.

---

## Module 3: Prompt Engineering

> **Objective:** Write clear, structured prompts that consistently produce accurate, relevant, and ready-to-use AI outputs.

### 3.1 What Is Prompt Engineering?

Prompt engineering is the practice of designing clear, structured instructions and context so an AI model understands your exact goal, constraints, and expected output format—reducing guesswork and back-and-forth retries.

### 3.2 Core Principles

1. **Be Specific:** Replace vague asks ("make it better") with exact criteria ("reduce nesting, use async/await, preserve error handling").
2. **Provide Context:** Share tech stack, framework version, relevant code snippet, and exact error message.
3. **Set Constraints:** State what *not* to do (e.g., "no external libraries," "do not change public function signatures").
4. **Define Output Format:** Ask for a diff, checklist, JSON, table, markdown, or code-only response.
5. **Iterate Step by Step:** Treat prompting as a conversation—generate, test, feed back actual errors/output, refine.

### 3.3 The Structured Prompt Framework (RCTCE)

Use this 5-part template for any non-trivial request:

| Element | Purpose | Example |
| :--- | :--- | :--- |
| **Role** | Sets expertise & perspective | "Act as a senior React & accessibility engineer." |
| **Context** | Supplies background, stack, files, errors | "Next.js 15 App Router, Tailwind CSS, TypeScript. Form fails validation on empty email." |
| **Task** | States the exact action | "Fix the email validation logic and show an inline error message." |
| **Constraints** | Boundaries and rules | "Do not add new npm packages. Keep existing prop names unchanged." |
| **Expected Format** | Shape of the output | "Return only the updated component code and a 3-bullet summary of changes." |

### 3.4 Effective Prompting Techniques

1. **Zero-Shot Prompting:** Direct instruction with no examples (best for straightforward tasks).
   > "Write a `.gitignore` file for a Vite + React + Node.js project."

2. **Few-Shot Prompting:** Provide 1–3 input/output examples to lock in style, tone, or schema.
   > "Convert feature descriptions to Conventional Commits.
   > Input: added dark mode toggle -> Output: `feat: add dark mode toggle`
   > Input: fixed crash on empty list -> Output: `fix: handle empty list state`
   > Input: updated setup steps -> Output:"

3. **Step-by-Step / Chain-of-Thought:** Ask the model to reason through steps before outputting the final answer.
   > "First identify the root cause of this race condition step by step, then provide the minimal fix."

4. **Task Decomposition:** Break large features into ordered prompts.
   - Step 1: Design data model & routes.
   - Step 2: Implement core API / logic.
   - Step 3: Build UI component.
   - Step 4: Add validation & tests.

5. **Negative Constraints:** Explicitly exclude unwanted behavior.
   > "Explain REST vs GraphQL without marketing jargon and keep it under 150 words."

6. **System / Project Instructions:** Store repo-wide rules in instruction files (e.g., `AGENTS.md`, `CLAUDE.md`, `.cursor/rules`, `.github/copilot-instructions.md`) so the AI follows your coding style, stack, and conventions automatically.

7. **Role Reversal / Self-Critique:** Ask the AI to review its own output for edge cases.
   > "Review the solution above for security issues, missing edge cases, and performance bottlenecks."

### 3.5 Weak vs. Strong Prompts

| Task | Weak Prompt | Strong Prompt |
| :--- | :--- | :--- |
| Build UI | "Make a portfolio site." | "Create a single-page responsive portfolio using HTML, Tailwind CSS CDN, and vanilla JS with sections: Hero, About, Projects (3-card grid), and Contact form with client-side validation. No build step required." |
| Debug | "My code doesn't work, fix it." | "In Node.js 22 with Express, `POST /api/login` throws `TypeError: Cannot read properties of undefined (reading 'email')`. Here is `server.js` [snippet]. Identify why `req.body` is undefined and show the minimal fix." |
| Refactor | "Clean up this function." | "Refactor this Python function to eliminate duplicated branches, add type hints, and handle `None` inputs gracefully without changing its return format." |
| Learn | "Explain Git rebase." | "Explain `git rebase` vs `git merge` to a beginner using a 5-line ASCII diagram, one example command sequence, and 2 rules for when *not* to use rebase." |

### 3.6 Ready-to-Use Developer Prompt Templates

**Debugging Template**
```text
Context: [Language/Framework/Version]
Goal: [What should happen]
Actual behavior: [What happens instead + exact error message]
Code: [Relevant snippet only]
Task: Identify the root cause first, then provide the minimal fix and explain why it works.
```

**Code Review Template**
```text
Review the code below for:
1. Bugs and edge cases
2. Security issues
3. Readability and maintainability
Constraints: Do not rewrite working code unnecessarily. Output a prioritized bullet list with line-level suggestions.
[Paste diff or snippet]
```

**README / Documentation Template**
```text
Generate a concise README.md for this project with: Project Summary, Features, Tech Stack, Local Setup Commands, Environment Variables (.env.example names only, no secrets), and Deployment instructions for Vercel.
```

### 3.7 Common Prompting Mistakes

- Asking for an entire full-stack app in one vague prompt.
- Omitting error messages, versions, or file context.
- Accepting the first answer without asking for edge cases or testing it.
- Mixing unrelated tasks in the same prompt (split into focused turns).

---

## Module 4: Deployment Using Vercel

> **Objective:** Deploy web applications from GitHub to a live HTTPS URL and manage builds, previews, environment variables, and configuration cleanly.

### 4.1 What Is Vercel?

Vercel is a cloud platform optimized for frontend and full-stack web applications (static HTML/CSS/JS, Vite, React, Next.js, Vue, Svelte, Astro, and serverless/edge functions). It integrates natively with GitHub for automatic Continuous Integration & Continuous Deployment (CI/CD).

### 4.2 Deployment Environments

| Environment | Trigger | Purpose |
| :--- | :--- | :--- |
| **Development** | Local machine (`npm run dev` / `vercel dev`) | Local coding and debugging |
| **Preview** | Every push to a non-production branch or Pull Request | Testing & sharing a unique live URL before merging |
| **Production** | Push or merge to the production branch (usually `main`) | Public live domain served to users |

### 4.3 Method A: Deploy via GitHub Integration (Recommended)

1. Push your working project to a GitHub repository.
2. Log in to Vercel (`https://vercel.com`) and click **Add New -> Project**.
3. Import your GitHub repository (grant access to the repo if prompted).
4. Verify **Configure Project** settings:
   - **Framework Preset:** Auto-detected (e.g., Vite, Next.js, or Other for static HTML).
   - **Root Directory:** `./` (change if the web app lives in a subfolder like `frontend/`).
   - **Build Command:** e.g., `npm run build` (leave empty for plain static HTML).
   - **Output Directory:** e.g., `dist` (Vite), `build` (CRA), `.next` (Next.js), or `.` (static HTML).
5. Add any required **Environment Variables**.
6. Click **Deploy**.
7. Vercel builds your app, assigns a `*.vercel.app` HTTPS URL, and enables automatic redeployments on every push to GitHub.

### 4.4 Method B: Deploy via Vercel CLI

```bash
npm install -g vercel     # Install globally
vercel login              # Authenticate your account
vercel                    # Deploy a Preview build (links project on first run)
vercel --prod             # Deploy directly to Production
vercel env ls             # List configured environment variables
vercel logs <url>         # Inspect deployment logs
```

### 4.5 Managing Deployment Configurations

#### Environment Variables
- Store API keys, base URLs, and secrets in **Project Settings -> Environment Variables** (never commit them to Git).
- Scope each variable to the right environments: **Development**, **Preview**, and/or **Production**.
- Client-side exposure rule:
  - **Vite:** Only variables prefixed with `VITE_` are exposed to browser code.
  - **Next.js:** Only variables prefixed with `NEXT_PUBLIC_` are exposed to browser code.
  - Keep private secrets **unprefixed** so they stay server-side only.
- After adding or changing env vars, trigger a **Redeploy** so the new values take effect.

#### Custom Configuration (`vercel.json`)
Place `vercel.json` at the project root when you need custom routing, rewrites, redirects, or headers.

Example for a **Single-Page App (SPA)** (fixes `404` errors when refreshing client-side routes like `/about`):

```json
{
  "rewrites": [
    { "source": "/(.*)", "destination": "/index.html" }
  ]
}
```

Example with redirects and security headers:

```json
{
  "cleanUrls": true,
  "redirects": [
    { "source": "/old-page", "destination": "/new-page", "permanent": true }
  ],
  "headers": [
    {
      "source": "/(.*)",
      "headers": [
        { "key": "X-Content-Type-Options", "value": "nosniff" },
        { "key": "X-Frame-Options", "value": "DENY" }
      ]
    }
  ]
}
```

#### Custom Domains & HTTPS
- Navigate to **Project Settings -> Domains**, add your domain, and create the DNS records shown by Vercel (`A` record for root domain or `CNAME` for subdomains like `www`).
- SSL/TLS certificates are provisioned and renewed automatically.

### 4.6 Debugging, Monitoring & Rollbacks

| Issue | Where to Look / Fix |
| :--- | :--- |
| Build fails on Vercel (worked locally) | Check **Build Logs**; confirm case-sensitive file imports (Linux build servers), Node.js version, dependencies in `package.json`, and output directory |
| App loads blank page | Open browser DevTools Console; check asset paths and missing `VITE_` / `NEXT_PUBLIC_` env vars |
| Refreshing `/route` gives `404` | Add SPA rewrite rule in `vercel.json` |
| API error in serverless route | Check **Runtime / Function Logs** in the Vercel dashboard |
| Bad release reached production | Open **Deployments**, pick the previous healthy deployment, and click **Promote to Production** (instant rollback) |

### 4.7 Pre-Deployment Checklist

- [ ] Local production build succeeds (`npm run build`).
- [ ] No secrets or `.env` files are tracked by Git.
- [ ] `.env.example` documents required variable names without real values.
- [ ] All required env vars are set in Vercel for Preview and Production.
- [ ] SPA rewrites added in `vercel.json` if using client-side routing.
- [ ] `README.md` updated with the live Vercel URL.

---

## End-to-End Hands-On Mini-Project

Follow these steps to practice all four modules in one workflow:

1. **Git & GitHub (Fork, Issue & Branch):**
   - Fork and clone the workshop repo (or create `reso-portfolio-demo`), add the `upstream` remote, and run the app locally.
   - Spot or introduce a small bug, then raise a **GitHub Issue** using the Bug Report template (label it `bug`).
   - Claim the issue and create a branch: `git switch -c fix/issue-1-bug-name`.
2. **AI Coding Assistant + Prompt Engineering:**
   - Use an AI coding assistant with a **structured prompt (RCTCE)** or the Debugging template to diagnose the root cause and apply a minimal fix (or build a responsive section).
   - Inspect `git diff`, test locally, and run the Code Review prompt template to check for edge cases and accessibility.
3. **Raise a Pull Request & Merge:**
   - Stage, commit with Conventional Commits (`fix: resolve mobile overflow (#1)`), and push your branch.
   - Open a **Pull Request** referencing `Fixes #1`, request/complete a peer review, push any follow-up fixes to the same branch, and merge into `main` so the issue auto-closes.
4. **Deploy on Vercel:**
   - Import the repository into Vercel and deploy.
   - Make a small config/env tweak on a new branch, push, and verify the **Preview URL**.
   - Merge to `main` and verify the live **Production URL**.
   - Add the live URL to `README.md` and push.

---

## Quick Reference Cheat Sheet

### Git Essentials

```bash
git status                              # Check working tree & staging
git add .                               # Stage changes
git commit -m "type: message"           # Commit staged snapshot
git switch -c feat/name                 # Create & switch branch
git pull origin main                    # Pull latest remote changes
git push -u origin feat/name            # Push new branch & track it
git log --oneline --graph --all         # Compact visual commit history
git diff                                # Inspect unstaged changes
git remote add upstream <repo-url>      # Link original repo for forks
git fetch upstream && git merge upstream/main  # Sync fork main branch
git stash && git stash pop              # Save & restore temp changes
git revert <hash>                       # Safe undo for pushed commit
```

### RCTCE Prompt Formula

```text
Role:            [Expertise persona]
Context:         [Stack, versions, files, errors]
Task:            [Single clear goal]
Constraints:     [What to keep, avoid, or limit]
Expected Format: [Diff / code / bullets / table / JSON]
```

### Vercel CLI Essentials

```bash
vercel                  # Deploy preview build
vercel --prod           # Deploy production build
vercel env ls           # List env variables
vercel env pull         # Pull env vars into local .env.local
vercel logs <url>       # Stream/view deployment logs
```
