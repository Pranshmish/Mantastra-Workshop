# Student Workflow Guide — MMMUT RESO Workshop (`Mantastra-Workshop`)

The complete, step-by-step roadmap explaining **exactly how students use this repository** from first click to a live Vercel deployment.

- **Repository:** [https://github.com/Pranshmish/Mantastra-Workshop](https://github.com/Pranshmish/Mantastra-Workshop)
- **Live Issues:** [https://github.com/Pranshmish/Mantastra-Workshop/issues](https://github.com/Pranshmish/Mantastra-Workshop/issues)
- **Presentation Slides:** [The_AI_Developer_Pipeline.pdf](The_AI_Developer_Pipeline.pdf)
- **Theory Handbook:** [MMMUT_RESO_Workshop_Guide.md](MMMUT_RESO_Workshop_Guide.md)
- **Reference Walkthrough:** [FULL_SOLVED_TUTORIAL.md](FULL_SOLVED_TUTORIAL.md)

---

## End-to-End Student Pipeline

```text
[1] Open Repo & Slides
        |
[2] Fork -> Clone -> Link upstream -> Run app locally
        |
[3] Pick an Issue (#1-#6) or Raise a New Bug Report
        |
[4] Sync main -> Create branch (fix/issue-N-short-name)
        |
[5] Reproduce Bug -> Prompt AI (RCTCE) -> Minimal Fix -> Test Locally
        |
[6] Inspect git diff -> Commit (Conventional) -> Push to Fork (origin)
        |
[7] Open Pull Request with "Fixes #N" targeting organizer main
        |
[8] Code Review / Sync Conflicts -> Merge PR -> Issue Auto-Closes
        |
[9] Deploy Fork on Vercel -> Check Preview URL & Headers -> Live Production URL
```

---

## Phase 0: Pre-Session Setup Checklist

Complete these before coding starts:

| Requirement | Verify Command | Expected |
| :--- | :--- | :--- |
| **Git** installed | `git --version` | `git version 2.x` |
| **Code Editor** installed | VS Code or Cursor | Opens cleanly |
| **Node.js (LTS)** *(optional)* | `node -v` | `v18+` or `v20+` / `v22+` (for `npx serve .` and `node --check`) |
| **GitHub account** | Sign in at [github.com](https://github.com) | Verified email |
| **Vercel account** | Sign in at [vercel.com](https://vercel.com) | Connected with GitHub |
| **Modern browser** | Chrome / Edge / Brave / Firefox | DevTools (`F12`) works |

Configure your Git identity once (use the email attached to your GitHub account):

```bash
git config --global user.name "Your Full Name"
git config --global user.email "you@example.com"
git config --global init.defaultBranch main
git config --list
```

---

## Phase 1: Explore the Repository

Before touching code, know what is inside the repository:

| File / Folder | Purpose |
| :--- | :--- |
| `index.html` | Main page structure (Navbar, Hero, Tracks, Task Tracker, Registration Form) |
| `styles.css` | Theme variables, layout, cards, buttons, forms, responsive rules |
| `app.js` | Event search/filter, Task Tracker (`localStorage`), form validation, theme toggle |
| `vercel.json` | Deployment configuration (`cleanUrls`, headers, rewrites) |
| `.github/ISSUE_TEMPLATE/bug_report.yml` | Structured template used when raising new bug reports |
| `.github/PULL_REQUEST_TEMPLATE.md` | Auto-filled checklist when opening a Pull Request |
| `CONTRIBUTING.md` | Quick rules and branch/PR workflow |
| `The_AI_Developer_Pipeline.pdf` | 16-slide workshop presentation deck |
| `MMMUT_RESO_Workshop_Guide.md` | Full concept handbook (Git, AI Tools, Prompting, Vercel) |
| `FULL_SOLVED_TUTORIAL.md` | Issue-creation guide + verified solutions & diffs |

> **Golden Rule:** Never push directly to the organizer's `main` branch. Every student works inside their own **Fork** on a dedicated **Issue Branch**.

---

## Phase 2: Fork, Clone & Run Locally

### 2.1 Fork on GitHub
1. Open [Pranshmish/Mantastra-Workshop](https://github.com/Pranshmish/Mantastra-Workshop).
2. Click **Fork** (top right) -> **Create fork**.
3. You now have your own copy at `https://github.com/<your-username>/Mantastra-Workshop`.

### 2.2 Clone Your Fork & Add `upstream`
Replace `<your-username>` with your GitHub username:

```bash
git clone https://github.com/<your-username>/Mantastra-Workshop.git
cd Mantastra-Workshop
git remote add upstream https://github.com/Pranshmish/Mantastra-Workshop.git
git remote -v
```

Confirm `git remote -v` shows **both** remotes:
- `origin` -> `https://github.com/<your-username>/Mantastra-Workshop.git` (your fork — **push here**)
- `upstream` -> `https://github.com/Pranshmish/Mantastra-Workshop.git` (organizer repo — **pull updates from here**)

### 2.3 Run the Starter App Locally
Pick any one method (zero `npm install` needed):
- **Option A (Fastest):** Double-click `index.html` to open in your browser.
- **Option B (Recommended with Node.js):**
  ```bash
  npx serve .
  ```
- **Option C (VS Code):** Right-click `index.html` -> **Open with Live Server**.

---

## Phase 3: Pick an Issue (or Raise Your Own)

### 3.1 Existing Open Issues (Easy -> Deployment)

| # | Issue | Labels | File(s) | Skill Practiced |
| :--- | :--- | :--- | :--- | :--- |
| [1](https://github.com/Pranshmish/Mantastra-Workshop/issues/1) | Fix typo in hero heading and README | `documentation`, `good first issue` | `index.html`, `README.md` | First branch, diff, commit & PR |
| [2](https://github.com/Pranshmish/Mantastra-Workshop/issues/2) | Mobile navbar overflows horizontally on narrow screens | `bug`, `good first issue`, `css` | `styles.css` | DevTools responsive testing + CSS prompt |
| [3](https://github.com/Pranshmish/Mantastra-Workshop/issues/3) | Event search is case-sensitive and never shows empty state | `bug`, `javascript` | `app.js` | JS filtering + DOM empty state debugging |
| [4](https://github.com/Pranshmish/Mantastra-Workshop/issues/4) | Task Tracker resets on refresh and accepts blank tasks | `bug`, `javascript` | `app.js` | DevTools `localStorage` debugging + trimming |
| [5](https://github.com/Pranshmish/Mantastra-Workshop/issues/5) | Registration form accepts invalid emails and lacks accessibility attributes | `enhancement`, `accessibility`, `javascript` | `index.html`, `app.js` | Code review, validation & a11y |
| [6](https://github.com/Pranshmish/Mantastra-Workshop/issues/6) | Harden `vercel.json` with security headers and 404 fallback | `enhancement`, `deployment`, `vercel` | `vercel.json` | Vercel config + header verification |

### 3.2 Claiming an Issue
1. Open the issue in the **Issues** tab.
2. Check comments to ensure no one else is already working on it (or follow instructor pairing instructions).
3. Comment: `I would like to work on this issue.`

### 3.3 Raising a Brand-New Issue (Find-a-Bug Challenge)
Spotted a new bug not listed above?
1. Search existing Issues first to avoid duplicates.
2. Click **Issues -> New Issue -> Bug Report** (loads `.github/ISSUE_TEMPLATE/bug_report.yml`).
3. Fill in all required fields:
   - **Title:** `[Bug]: Short clear summary`
   - **Bug Description:** What is broken
   - **Steps to Reproduce:** Numbered steps another person can follow
   - **Expected Behavior:** What should happen
   - **Actual Behavior / Screenshot:** Exact error or screenshot
   - **Environment:** e.g., `Windows 11 / Chrome 131`
4. Attach relevant labels (e.g., `bug`, `css`, `javascript`) and click **Create**.
5. Note the new issue number (e.g., `#7`) to link in your PR.

> **Hidden Bug Hint:** Click **Light Mode**, then refresh (`F5`). Does your theme preference stay saved?

---

## Phase 4: Sync `main` & Create Your Branch

Always start every new issue from an up-to-date `main` branch.

**Bash / Git Bash / macOS / Linux:**
```bash
git switch main
git fetch upstream && git merge upstream/main
git push origin main
git switch -c fix/issue-<N>-short-description
```

**Windows PowerShell 5.1 (uses `;` instead of `&&`):**
```powershell
git switch main
git fetch upstream
git merge upstream/main
git push origin main
git switch -c fix/issue-<N>-short-description
```

**Branch naming examples:**
- `fix/issue-1-typos`
- `fix/issue-2-mobile-navbar`
- `fix/issue-3-event-search`
- `fix/issue-4-task-persistence`
- `fix/issue-5-form-validation-a11y`
- `feat/issue-6-vercel-headers`

---

## Phase 5: Reproduce -> Prompt AI -> Fix -> Verify

### 5.1 Reproduce the Bug First
Never edit blindly. Confirm the failure in your browser (`F12` DevTools):
- **Layout bugs (#2):** Toggle Device Toolbar (`Ctrl+Shift+M`) -> test at `375px` width.
- **JS/DOM bugs (#3):** Check search input with `"git"`, `"vercel"`, and `"xyz123"`.
- **Storage bugs (#4):** Open **Application -> Local Storage** and compare keys before/after refresh.
- **Form bugs (#5):** Submit `"not-an-email"` and click field labels to test focus.
- **Config bugs (#6):** Check **Network -> Response Headers** after deploying on Vercel.

### 5.2 Drive Your AI Assistant with the RCTCE Prompt Structure
```text
Role:            [e.g., Senior frontend engineer]
Context:         [File name, relevant snippet, exact bug / error message]
Task:            [Single clear goal matching the Issue acceptance criteria]
Constraints:     [No new libraries, minimal diff, leave unrelated files untouched]
Expected Format: [Only the minimal diff + 2-bullet explanation]
```

**Useful Prompt Modes:**
- **Debugging (#3, #4):** Share exact input, expected output, and actual output; ask for root cause *before* the fix.
- **Code Review (#5):** Paste `#register-form` and submit handler; ask for validation + accessibility gaps only.
- **Verification:** Ask the AI to list 3 edge cases you should manually test after applying its patch.

### 5.3 Apply Minimal Fix & Verify Before Committing
Run every check that applies to your issue:

- [ ] Bug no longer reproduces in the browser.
- [ ] Zero red errors in DevTools **Console**.
- [ ] If you edited `app.js`, syntax passes: `node --check app.js`
- [ ] If you edited `vercel.json`, JSON is valid:
  - PowerShell: `Get-Content vercel.json -Raw | ConvertFrom-Json | Out-Null`
  - Bash/Node: `node -e "JSON.parse(require('fs').readFileSync('vercel.json','utf8'))"`
- [ ] Check every changed line with `git diff` — no accidental formatting changes, no extra files, no `.env` or secrets.
- [ ] You understand every line you are about to submit.

---

## Phase 6: Stage, Commit & Push to Your Fork

### 6.1 Stage Only Relevant Files
```bash
git status
git add <changed-file-1> <changed-file-2>
```
*(Avoid blind `git add .` when temporary files exist.)*

### 6.2 Commit Using Conventional Commits

| Prefix | When to Use | Example |
| :--- | :--- | :--- |
| `fix:` | Bug fix | `fix: prevent navbar overflow on mobile (#2)` |
| `feat:` | New feature or enhancement | `feat: validate email format and add a11y labels (#5)` |
| `docs:` | Docs / typos / README | `docs: fix typos in hero heading and README (#1)` |
| `style:` | Formatting / CSS polish | `style: tighten card spacing` |
| `refactor:` | Cleanup without behavior change | `refactor: simplify task filter helper` |
| `chore:` | Config / deployment | `chore: add security headers in vercel.json (#6)` |

```bash
git commit -m "fix: short imperative summary (#<N>)"
```

### 6.3 Push Your Branch to `origin` (Your Fork)
```bash
git push -u origin fix/issue-<N>-short-description
```
*(For later follow-up commits on the same branch, simply run `git push`.)*

---

## Phase 7: Raise a Pull Request (PR)

1. Open your fork on GitHub and click **Compare & pull request**.
2. **Double-check the branch bar carefully:**
   - **base repository:** `Pranshmish/Mantastra-Workshop` | **base:** `main`
   - **head repository:** `<your-username>/Mantastra-Workshop` | **compare:** `fix/issue-<N>-short-description`
3. Write a clear PR title matching your commit (e.g., `fix: prevent navbar horizontal overflow on mobile`).
4. Complete the auto-loaded checklist from `.github/PULL_REQUEST_TEMPLATE.md` and **include a closing keyword** so GitHub links and auto-closes the issue on merge:
   - `Fixes #<N>` (or `Closes #<N>` / `Resolves #<N>`)
5. For UI changes (like Issue #2), attach **before / after screenshots**.
6. Click **Create pull request** *(or **Create draft pull request** if still in progress)*.

---

## Phase 8: Code Review, Conflict Resolution & Cleanup

### 8.1 Responding to Review Comments
- **Never close your PR and open a new one for review fixes.**
- Edit the files on the **same branch**, commit, and push:
  ```bash
  git add <updated-file>
  git commit -m "refactor: address review feedback"
  git push
  ```
- Your open PR updates automatically. Reply politely to each review thread and mark resolved when addressed.

### 8.2 Fixing a PR That Falls Behind `main` or Has Merge Conflicts
```bash
git fetch upstream
git switch fix/issue-<N>-short-description
git merge upstream/main
```
If Git flags a conflict:
1. Run `git status` to see conflicted files.
2. Open each file and look for:
   ```text
   <<<<<<< HEAD
   Your branch code
   =======
   Incoming upstream/main code
   >>>>>>> upstream/main
   ```
3. Keep the correct combined code and delete all `<<<<<<<`, `=======`, `>>>>>>>` lines.
4. Test the app, then finish the merge:
   ```bash
   git add <resolved-file>
   git commit -m "fix: resolve merge conflict with upstream main"
   git push
   ```

### 8.3 After Your PR Is Merged
1. Confirm the linked Issue (`Fixes #<N>`) closed automatically.
2. Sync your local `main`, sync your fork `origin/main`, and delete the merged branch:
   ```bash
   git switch main
   git fetch upstream
   git merge upstream/main
   git push origin main
   git branch -d fix/issue-<N>-short-description
   ```

---

## Phase 9: Deploy Live on Vercel

### 9.1 Deploy Your Fork (Zero Build Step)
1. Log in to [vercel.com](https://vercel.com) with GitHub.
2. Click **Add New -> Project** and import `<your-username>/Mantastra-Workshop`.
3. Keep project settings:
   - **Framework Preset:** `Other`
   - **Root Directory:** `./`
   - **Build Command:** *(empty)*
   - **Output Directory:** *(empty)*
4. Click **Deploy**. You receive a live HTTPS URL (`https://<project>.vercel.app`).

### 9.2 Verify Preview vs. Production Deployments
- Pushing a branch / opening a PR automatically generates a unique **Preview URL** (posted by the Vercel bot inside the PR).
- Merging to `main` automatically updates the live **Production URL**.
- If a bad release ever ships, open **Deployments -> previous healthy build -> Promote to Production** for an instant rollback.

### 9.3 Verify Security Headers (Issue #6)
Open DevTools **Network** tab -> reload -> click the document request -> inspect **Response Headers**, or run:
```bash
curl -I https://<your-project>.vercel.app
```
Confirm all three headers appear:
- `x-content-type-options: nosniff`
- `x-frame-options: DENY`
- `referrer-policy: strict-origin-when-cross-origin`

---

## Common Errors & Instant Fixes

| Problem | Cause | Fix |
| :--- | :--- | :--- |
| `Permission to Pranshmish/Mantastra-Workshop.git denied` (`403`) | Pushing to `upstream` instead of your fork | Push to `origin`: `git push -u origin <branch>` |
| `The token '&&' is not a valid statement separator` | Windows PowerShell 5.1 | Run commands on separate lines or join with `;` |
| Wrong target repo on PR | Forgot to check **base** dropdown | Change **base repository** to `Pranshmish/Mantastra-Workshop`, branch `main` |
| `Your local changes would be overwritten by checkout` | Uncommitted edits when switching branch | Save them temporarily with `git stash`, switch, then `git stash pop` |
| PR didn't auto-close the issue | Missing closing keyword | Add `Fixes #<N>` in the PR description (not just the commit) |
| Vercel shows blank page or old changes | Cached browser tab or wrong repo imported | Confirm you imported *your* fork, then hard-refresh (`Ctrl+Shift+R`) |
| `vercel.json` headers missing | Invalid JSON or wrong filename | Validate JSON syntax and verify file is named `vercel.json` at repo root |

---

## Safe Undo & Recovery Cheat Sheet

| Goal | Command |
| :--- | :--- |
| Discard unsaved edits in one file | `git restore <file>` |
| Unstage a file without losing edits | `git restore --staged <file>` |
| Temporarily hide uncommitted changes | `git stash` / `git stash pop` |
| Undo a pushed commit safely | `git revert <commit-hash>` |
| Inspect visual branch history | `git log --oneline --graph --all` |
| Recover a lost commit reference | `git reflog` |

> Avoid `git push --force` on `main`. Use `git revert` for shared branches.

---

## Final Student Completion Checklist

- [ ] Forked `Pranshmish/Mantastra-Workshop`, cloned fork, and added `upstream`.
- [ ] Ran the app locally and reproduced a real bug using DevTools.
- [ ] Claimed an existing issue OR raised a new Bug Report issue.
- [ ] Created a dedicated branch (`fix/issue-<N>-...`).
- [ ] Used an AI coding assistant with a structured RCTCE prompt and inspected `git diff`.
- [ ] Verified fix locally (zero console errors, syntax/JSON check passed).
- [ ] Committed using Conventional Commits and pushed to `origin`.
- [ ] Opened a Pull Request targeting `Pranshmish/Mantastra-Workshop:main` with `Fixes #<N>`.
- [ ] Handled at least one review comment or checked merge readiness.
- [ ] Deployed your fork on Vercel and verified Preview/Production URL + security headers.

---

## Organizer / Presenter Notes

1. **Before the session:** Enable branch protection on `main` (**Settings -> Branches -> Add rule** -> *Require a pull request before merging*).
2. **Suggested 90-minute pacing:**
   - `00–10 min`: Setup (Fork, clone, `upstream`, run app)
   - `10–25 min`: Issue #1 live demo (full branch -> PR cycle together)
   - `25–45 min`: Issues #2 & #3 using AI + RCTCE prompts
   - `45–60 min`: Issues #4 & #5 debugging + code review
   - `60–75 min`: Raise Your Own Issue (Bonus #7 theme bug) + peer PR review
   - `75–90 min`: Issue #6 Vercel deployment + header verification + wrap-up
3. **Keeping bugs open for everyone:** If teaching multiple students simultaneously, merge only 1 demo PR on stage (or hold merges until the end of the session) so every student still starts from the unfixed `main` branch.
4. **Resetting your local repo between demos:** `git switch main` restores the original starter code anytime.
