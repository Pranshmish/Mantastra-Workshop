# Complete Solved Tutorial: MMMUT RESO Workshop (`Pranshmish/Mantastra-Workshop`)

An end-to-end, battle-tested walkthrough covering the **entire workshop lifecycle**—from forking the repo and solving all 6 real GitHub Issues (with actual verified `git diff`s and commit hashes), to raising Pull Requests, reviewing/merging without conflicts, and deploying with security headers on Vercel.

> **Live Starter Repo:** `main` on [Pranshmish/Mantastra-Workshop](https://github.com/Pranshmish/Mantastra-Workshop) keeps all 6 bugs open so students can solve them hands-on. Every solution below was tested on its own branch, merged together into `solution/all-verified` with **zero merge conflicts**, and verified automatically (`ALL_6_ISSUES_VERIFIED_OK`).

---

## Complete Workflow Overview

```text
Open Issue (#N)
  -> Fork Repo & Link upstream
  -> Sync main (git fetch upstream && git merge upstream/main)
  -> Create Branch (fix/issue-N-short-name)
  -> Reproduce Bug in Browser
  -> Ask AI Assistant with Structured RCTCE Prompt
  -> Apply Minimal Fix & Test
  -> Inspect git diff
  -> Commit (Conventional Commits) & Push Branch
  -> Open Pull Request with "Fixes #N"
  -> Review & Check Vercel Preview URL
  -> Merge PR (Issue #N Auto-Closes)
  -> Sync main & Delete Merged Branch
```

---

## Verified Solution Branches (Local Repo)

| Issue | Live GitHub Link | Local Branch | Verified Commit | Files Changed |
| :--- | :--- | :--- | :--- | :--- |
| #1 | [Issue #1](https://github.com/Pranshmish/Mantastra-Workshop/issues/1) | `fix/issue-1-typos` | `9b67d21` | `index.html`, `README.md` |
| #2 | [Issue #2](https://github.com/Pranshmish/Mantastra-Workshop/issues/2) | `fix/issue-2-mobile-navbar` | `e3b00aa` | `styles.css` |
| #3 | [Issue #3](https://github.com/Pranshmish/Mantastra-Workshop/issues/3) | `fix/issue-3-event-search` | `55b6417` | `app.js` |
| #4 | [Issue #4](https://github.com/Pranshmish/Mantastra-Workshop/issues/4) | `fix/issue-4-task-persistence` | `f9cdc19` | `app.js` |
| #5 | [Issue #5](https://github.com/Pranshmish/Mantastra-Workshop/issues/5) | `fix/issue-5-form-validation-a11y` | `ed12923` | `index.html`, `app.js` |
| #6 | [Issue #6](https://github.com/Pranshmish/Mantastra-Workshop/issues/6) | `fix/issue-6-vercel-headers` | `6195a51` | `vercel.json` |
| All | Combined verification branch | `solution/all-verified` | `5069db0` | All 6 merged cleanly |

---

## Creating Issues (Full Process)

### A. How Students Raise a New Bug Issue
1. Search the [Issues tab](https://github.com/Pranshmish/Mantastra-Workshop/issues) first to avoid duplicates.
2. Click **New Issue -> Bug Report** (powered by `.github/ISSUE_TEMPLATE/bug_report.yml`).
3. Fill in:
   - **Title:** short summary (e.g., `[Bug]: Dark/Light theme resets on page reload`)
   - **Bug Description:** what is broken
   - **Steps to Reproduce:** exact numbered steps
   - **Expected vs. Actual Behavior:** include exact error text or screenshots
   - **Environment:** OS and browser
4. Pick labels (`bug`, `good first issue`, `css`, `javascript`, `enhancement`, `accessibility`, `deployment`, `vercel`, or `documentation`).
5. Click **Create**. To fix an existing issue, comment to claim it before creating a branch.

### B. How Organizers Seed Labels & Workshop Issues
1. **Labels created on the repo:** `good first issue` (`#7057ff`), `bug` (`#d73a4a`), `documentation` (`#0075ca`), `css` (`#e99695`), `javascript` (`#f9d0c4`), `enhancement` (`#a2eeef`), `accessibility` (`#0e8a16`), `deployment` (`#5319e7`), `vercel` (`#000000`).
2. **Creating issues via GitHub CLI (`gh`):**
   ```bash
   gh auth login
   gh issue create --repo <owner>/<repo> --title "<title>" --label "bug,javascript" --body "<description>"
   ```
3. **Or via the GitHub UI:** Use the **Issues -> New Issue -> Bug Report** template (`.github/ISSUE_TEMPLATE/bug_report.yml`) to add each issue directly.
4. **Branch protection (recommended before the session):** Go to **Settings -> Branches -> Add rule** for `main` and enable *Require a pull request before merging*.

---

## Phase 0: One-Time Student Setup

1. Open [https://github.com/Pranshmish/Mantastra-Workshop](https://github.com/Pranshmish/Mantastra-Workshop) and click **Fork -> Create fork**.
2. Clone your fork and link the original repo as `upstream`:
   ```bash
   git clone https://github.com/<your-username>/Mantastra-Workshop.git
   cd Mantastra-Workshop
   git remote add upstream https://github.com/Pranshmish/Mantastra-Workshop.git
   git remote -v
   ```
3. Verify your Git identity:
   ```bash
   git config --global user.name "Your Name"
   git config --global user.email "you@example.com"
   ```
4. Start the app locally (double-click `index.html`, or run `npx serve .`).
5. **Before every new issue**, sync `main`:
   ```bash
   git switch main
   git fetch upstream
   git merge upstream/main
   git push origin main
   ```

---

## Issue #1 — Fix Typo in Hero Heading and README

- **Link:** [Issue #1](https://github.com/Pranshmish/Mantastra-Workshop/issues/1)
- **Labels:** `documentation`, `good first issue`
- **Branch:** `fix/issue-1-typos`

### 1. Reproduce
- Hero title displays `MMMUT RESO Bootcmapp` instead of `MMMUT RESO Bootcamp`.
- `README.md` line 7 reads `Deployment Using Vercl` instead of `Deployment Using Vercel`.

### 2. Branch
```bash
git switch main
git switch -c fix/issue-1-typos
```

### 3. Actual Verified Diff (`9b67d21`)
```diff
diff --git a/README.md b/README.md
--- a/README.md
+++ b/README.md
@@ -4,7 +4,7 @@ A hands-on web app used in the **MMMUT RESO Workshop** to practice:
 1. **Git & GitHub** — Forking, raising Issues, branching, fixing bugs, and opening Pull Requests
 2. **AI-Powered Coding Assistants** — Using copilots and IDE chat safely with Git
 3. **Prompt Engineering** — Applying the RCTCE structured framework for accurate fixes
-4. **Deployment Using Vercl** — Connecting GitHub, Preview URLs, and `vercel.json` configuration
+4. **Deployment Using Vercel** — Connecting GitHub, Preview URLs, and `vercel.json` configuration
 
diff --git a/index.html b/index.html
--- a/index.html
+++ b/index.html
@@ -30,7 +30,7 @@
     <section class="hero container">
       <p class="eyebrow">Hands-On Developer Workshop</p>
-      <h1>MMMUT RESO Bootcmapp</h1>
+      <h1>MMMUT RESO Bootcamp</h1>
```

### 4. Verify, Commit, Push & Raise PR
```bash
git diff
git add index.html README.md
git commit -m "docs: fix typos in hero heading and README (#1)"
git push -u origin fix/issue-1-typos
```
- **PR Title:** `docs: fix typos in hero heading and README`
- **PR Body:**
  ```markdown
  Fixes #1

  Corrected `Bootcmapp` -> `Bootcamp` in `index.html` and `Vercl` -> `Vercel` in `README.md`.

  ### How to Test
  - Refresh `index.html` and confirm the hero heading reads `MMMUT RESO Bootcamp`.
  - Check `README.md` step 4 reads `Deployment Using Vercel`.
  ```

---

## Issue #2 — Mobile Navbar Overflows Horizontally on Narrow Screens

- **Link:** [Issue #2](https://github.com/Pranshmish/Mantastra-Workshop/issues/2)
- **Labels:** `bug`, `good first issue`, `css`
- **Branch:** `fix/issue-2-mobile-navbar`

### 1. Reproduce
1. Open DevTools (`F12`) -> Device Toolbar (`Ctrl+Shift+M`).
2. Set width to `375px` -> `.nav-links` (`flex-wrap: nowrap; white-space: nowrap; gap: 32px;`) pushes past the viewport edge.

### 2. Branch & AI Prompt (RCTCE)
```bash
git switch main
git switch -c fix/issue-2-mobile-navbar
```
```text
Role: Senior frontend CSS engineer.
Context: In styles.css, .navbar uses display: flex and .nav-links has flex-wrap: nowrap; white-space: nowrap; gap: 32px;. At 375px width, the navbar overflows horizontally.
Task: Add a minimal responsive CSS fix for screens <= 640px so links wrap cleanly with no horizontal scroll.
Constraints: Do not modify index.html or app.js. Keep desktop layout unchanged. No libraries.
Expected Format: Only the minimal CSS diff and a 2-bullet explanation.
```

### 3. Actual Verified Diff (`e3b00aa`)
```diff
diff --git a/styles.css b/styles.css
--- a/styles.css
+++ b/styles.css
@@ -412,3 +412,17 @@ select:focus {
   flex-wrap: wrap;
   font-size: 0.9rem;
 }
+
+@media (max-width: 640px) {
+  .navbar {
+    flex-wrap: wrap;
+    gap: 12px;
+  }
+
+  .nav-links {
+    flex-wrap: wrap;
+    gap: 14px;
+    width: 100%;
+    order: 3;
+  }
+}
```

### 4. Verify, Commit, Push & Raise PR
- Test at `375px` (zero horizontal scroll, brand + toggle on row 1, nav links wrapped neatly below) and `1280px` (unchanged single-row navbar).
```bash
git add styles.css
git commit -m "fix: prevent navbar horizontal overflow on mobile (#2)"
git push -u origin fix/issue-2-mobile-navbar
```
- **PR Body:** Include `Fixes #2` + before/after mobile screenshots.

---

## Issue #3 — Event Search Is Case-Sensitive and Never Shows Empty State

- **Link:** [Issue #3](https://github.com/Pranshmish/Mantastra-Workshop/issues/3)
- **Labels:** `bug`, `javascript`
- **Branch:** `fix/issue-3-event-search`

### 1. Reproduce
1. Type `git` -> 0 results even though "Git & GitHub Mastery" exists.
2. Type `xyz123` -> blank grid; `#events-empty` stays hidden.

### 2. Branch & AI Debugging Prompt
```bash
git switch main
git switch -c fix/issue-3-event-search
```
```text
Context: Vanilla JS app (app.js). renderEvents() filters EVENTS using event.title.includes(searchQuery). An element <p id="events-empty" class="empty-state hidden"> exists in index.html.
Goal: Search should be case-insensitive, trimmed, and match both title and description. Show #events-empty when filtered.length === 0, hide it otherwise.
Actual behavior: Case-sensitive title-only search and empty-state element never toggles.
Task: Show only the minimal diff for renderEvents().
```

### 3. Actual Verified Diff (`55b6417`)
```diff
diff --git a/app.js b/app.js
--- a/app.js
+++ b/app.js
@@ -62,12 +62,18 @@ function saveTasks() {
 
 function renderEvents() {
   const grid = document.getElementById("events-grid");
+  const emptyState = document.getElementById("events-empty");
+  const normalizedQuery = searchQuery.trim().toLowerCase();
   const filtered = EVENTS.filter((event) => {
     const matchesCategory = activeCategory === "All" || event.category === activeCategory;
-    const matchesQuery = event.title.includes(searchQuery);
+    const matchesQuery =
+      event.title.toLowerCase().includes(normalizedQuery) ||
+      event.description.toLowerCase().includes(normalizedQuery);
     return matchesCategory && matchesQuery;
   });
 
+  emptyState.classList.toggle("hidden", filtered.length > 0);
+
   grid.innerHTML = filtered
```

### 4. Automated Verification Result
- `"git"` -> matched `Git & GitHub Mastery`, `#events-empty` remained hidden.
- `"preview pull requests"` -> matched `Vercel Deployment Lab` via description.
- `"xyz123"` -> `#events-empty` became visible (`hidden` class removed).

### 5. Commit, Push & Raise PR
```bash
node --check app.js
git add app.js
git commit -m "fix: make event search case-insensitive and toggle empty state (#3)"
git push -u origin fix/issue-3-event-search
```
- **PR Body:** Include `Fixes #3`.

---

## Issue #4 — Task Tracker Resets on Refresh and Accepts Blank Tasks

- **Link:** [Issue #4](https://github.com/Pranshmish/Mantastra-Workshop/issues/4)
- **Labels:** `bug`, `javascript`
- **Branch:** `fix/issue-4-task-persistence`

### 1. Reproduce
1. Add a task, refresh (`F5`) -> disappears! DevTools -> **Application -> Local Storage** shows key `reso_tasks_v1`, while `loadTasks()` reads `reso_tasks`.
2. Submit `"   "` (spaces only) -> creates a blank task row.

### 2. Branch & AI Prompt
```bash
git switch main
git switch -c fix/issue-4-task-persistence
```
```text
Role: JavaScript debugging assistant.
Context: In app.js, saveTasks() writes to SAVE_STORAGE_KEY = "reso_tasks_v1" while loadTasks() reads LOAD_STORAGE_KEY = "reso_tasks". Also addTask(text) only checks text.length === 0.
Task: Unify both into one STORAGE_KEY constant and trim input before validating/storing in addTask().
Constraints: Minimal change only. Do not modify renderTasks().
Expected Format: Only the minimal diff.
```

### 3. Actual Verified Diff (`f9cdc19`)
```diff
diff --git a/app.js b/app.js
--- a/app.js
+++ b/app.js
@@ -42,14 +42,13 @@ const DEFAULT_TASKS = [
 let activeCategory = "All";
 let searchQuery = "";
 
-const SAVE_STORAGE_KEY = "reso_tasks_v1";
-const LOAD_STORAGE_KEY = "reso_tasks";
+const STORAGE_KEY = "reso_tasks_v1";
 
 let tasks = loadTasks();
 
 function loadTasks() {
   try {
-    const raw = localStorage.getItem(LOAD_STORAGE_KEY);
+    const raw = localStorage.getItem(STORAGE_KEY);
     return raw ? JSON.parse(raw) : [...DEFAULT_TASKS];
   } catch {
     return [...DEFAULT_TASKS];
@@ -57,7 +56,7 @@ function loadTasks() {
 }
 
 function saveTasks() {
-  localStorage.setItem(SAVE_STORAGE_KEY, JSON.stringify(tasks));
+  localStorage.setItem(STORAGE_KEY, JSON.stringify(tasks));
 }
@@ -118,10 +117,11 @@ function renderTasks() {
 }
 
 function addTask(text) {
-  if (text.length === 0) {
+  const trimmed = text.trim();
+  if (!trimmed) {
     return;
   }
-  tasks.push({ id: Date.now(), text, done: false });
+  tasks.push({ id: Date.now(), text: trimmed, done: false });
   saveTasks();
   renderTasks();
 }
```

### 4. Automated Verification Result
- `"   "` ignored (task count stayed at `3`).
- `"  Verify Issue 4  "` stored as trimmed `"Verify Issue 4"` under `reso_tasks_v1`.
- Fresh reload context loaded all `4` tasks.

### 5. Commit, Push & Raise PR
```bash
node --check app.js
git add app.js
git commit -m "fix: persist tasks under one key and reject blank tasks (#4)"
git push -u origin fix/issue-4-task-persistence
```
- **PR Body:** Include `Fixes #4`.

---

## Issue #5 — Registration Form Accepts Invalid Emails and Lacks Accessibility Attributes

- **Link:** [Issue #5](https://github.com/Pranshmish/Mantastra-Workshop/issues/5)
- **Labels:** `enhancement`, `accessibility`, `javascript`
- **Branch:** `fix/issue-5-form-validation-a11y`

### 1. Reproduce
1. Submit `email = "not-an-email"` -> form accepts it!
2. Click `"Full Name"` label -> input does not focus.
3. `#register-feedback` has no `role="alert"` or `aria-live="polite"`.

### 2. Branch & AI Code Review Prompt
```bash
git switch main
git switch -c fix/issue-5-form-validation-a11y
```
```text
Review #register-form in index.html and its submit handler in app.js for:
1. Weak email validation
2. Missing label[for] associations
3. Missing role="alert" / aria-live="polite" on #register-feedback
Constraints: Plain HTML/JS only, no libraries, minimal diff.
```

### 3. Actual Verified Diff (`ed12923`)
```diff
diff --git a/app.js b/app.js
--- a/app.js
+++ b/app.js
@@ -176,8 +176,9 @@ function initEventListeners() {
       return;
     }
 
-    if (email.length === 0) {
-      feedback.textContent = "Please enter your college email.";
+    const emailPattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
+    if (!emailPattern.test(email)) {
+      feedback.textContent = "Please enter a valid email address.";
       feedback.className = "feedback error";
       return;
     }
diff --git a/index.html b/index.html
--- a/index.html
+++ b/index.html
@@ -98,18 +98,18 @@
         <form id="register-form" novalidate>
           <div class="form-row">
             <div class="form-field">
-              <label>Full Name</label>
+              <label for="reg-name">Full Name</label>
               <input id="reg-name" name="name" type="text" placeholder="Aarav Sharma" />
             </div>
             <div class="form-field">
-              <label>College Email</label>
+              <label for="reg-email">College Email</label>
               <input id="reg-email" name="email" type="email" placeholder="aarav@mmmut.ac.in" />
             </div>
           </div>
 
           <div class="form-row">
             <div class="form-field">
-              <label>Branch &amp; Year</label>
+              <label for="reg-branch">Branch &amp; Year</label>
               <select id="reg-branch" name="branch">
...
             <div class="form-field">
-              <label>Preferred Track</label>
+              <label for="reg-track">Preferred Track</label>
               <select id="reg-track" name="track">
...
           <button class="btn btn-primary" type="submit">Submit Registration</button>
-          <div id="register-feedback" class="feedback"></div>
+          <div id="register-feedback" class="feedback" role="alert" aria-live="polite"></div>
```

### 4. Automated Verification Result
- All 4 labels match their input `id` via `for`.
- `#register-feedback` has `role="alert" aria-live="polite"`.
- `"not-an-email"` returned error state and did not reset the form.
- `"riya@mmmut.ac.in"` returned success state and reset the form.

### 5. Commit, Push & Raise PR
```bash
node --check app.js
git add index.html app.js
git commit -m "feat: validate email format and improve form accessibility (#5)"
git push -u origin fix/issue-5-form-validation-a11y
```
- **PR Body:** Include `Fixes #5`.

---

## Issue #6 — Harden `vercel.json` with Security Headers and Deploy

- **Link:** [Issue #6](https://github.com/Pranshmish/Mantastra-Workshop/issues/6)
- **Labels:** `enhancement`, `deployment`, `vercel`
- **Branch:** `fix/issue-6-vercel-headers`

### 1. Branch
```bash
git switch main
git switch -c fix/issue-6-vercel-headers
```

### 2. Actual Verified Diff (`6195a51`)
```diff
diff --git a/vercel.json b/vercel.json
--- a/vercel.json
+++ b/vercel.json
@@ -1,3 +1,13 @@
 {
-  "cleanUrls": true
+  "cleanUrls": true,
+  "headers": [
+    {
+      "source": "/(.*)",
+      "headers": [
+        { "key": "X-Content-Type-Options", "value": "nosniff" },
+        { "key": "X-Frame-Options", "value": "DENY" },
+        { "key": "Referrer-Policy", "value": "strict-origin-when-cross-origin" }
+      ]
+    }
+  ]
 }
```

### 3. Validate JSON, Commit, Push & Raise PR
```bash
# PowerShell JSON syntax check
Get-Content vercel.json -Raw | ConvertFrom-Json | Out-Null

git add vercel.json
git commit -m "chore: add security headers in vercel.json (#6)"
git push -u origin fix/issue-6-vercel-headers
```
- **PR Body:** Include `Fixes #6`.

### 4. Deploy & Verify Live on Vercel
1. Connect your fork on [vercel.com](https://vercel.com) -> **Add New -> Project** (Framework: `Other`, Root: `./`, Build/Output: empty) -> **Deploy**.
2. Open the **Vercel Preview URL** generated automatically on the PR.
3. Verify the 3 headers in DevTools **Network** tab or terminal:
   ```bash
   curl -I https://<your-preview-url>.vercel.app
   ```
   Confirm response includes:
   - `x-content-type-options: nosniff`
   - `x-frame-options: DENY`
   - `referrer-policy: strict-origin-when-cross-origin`
4. Merge the PR -> Vercel automatically deploys **Production**.

---

## Proof: All 6 PR Branches Merge Cleanly (Zero Conflicts)

```text
*   5069db0 merge: integrate fix/issue-6-vercel-headers
|\
| * 6195a51 chore: add security headers in vercel.json (#6)
* |   2189f42 merge: integrate fix/issue-5-form-validation-a11y
|\ \
| * | ed12923 feat: validate email format and improve form accessibility (#5)
| |/
* |   23e72f2 merge: integrate fix/issue-4-task-persistence
|\ \
| * | f9cdc19 fix: persist tasks under one key and reject blank tasks (#4)
| |/
* |   e17130a merge: integrate fix/issue-3-event-search
|\ \
| * | 55b6417 fix: make event search case-insensitive and toggle empty state (#3)
| |/
* |   47f39f8 merge: integrate fix/issue-2-mobile-navbar
|\ \
| * | e3b00aa fix: prevent navbar horizontal overflow on mobile (#2)
| |/
* |   1230e95 merge: integrate fix/issue-1-typos
|\ \
| |/
|/|
| * 9b67d21 docs: fix typos in hero heading and README (#1)
|/
* 0e42a69 chore: point docs, navbar link, and setup script to Pranshmish/Mantastra-Workshop
* a87fa1e chore: initial MMMUT RESO bug-hunt starter app and masterclass guide
```

All 6 branches merged cleanly with **no conflicts** and passed the Node.js verification suite (`ALL_6_ISSUES_VERIFIED_OK`).

---

## Bonus Challenge: Raise & Solve Your Own Issue (#7)

Ask students to click **Light Mode**, then refresh (`F5`). The theme resets to **Dark Mode**!
1. Open a new **Bug Report** issue via **Issues -> New Issue**.
2. Create `fix/issue-7-persist-theme`.
3. Save `localStorage.setItem("reso_theme", next)` on toggle and restore it on page load (updating `#theme-toggle` button text accordingly).
4. Submit a PR with `Fixes #7`.

---

## Code Review & Conflict Quick Guide

- **Responding to review comments:** Edit on the **same branch**, commit, and `git push`. The open PR updates automatically.
- **Syncing a PR that falls behind `main`:**
  ```bash
  git fetch upstream
  git switch <your-fix-branch>
  git merge upstream/main
  # resolve any <<<<<<< / ======= / >>>>>>> markers, then:
  git add <file>
  git commit -m "fix: sync branch with upstream main"
  git push
  ```
- **Cleaning up after your PR is merged:**
  ```bash
  git switch main
  git pull upstream main
  git push origin main
  git branch -d <your-fix-branch>
  ```

---

## Organizer Live-Stage Commands

To inspect any solved branch locally right before showing it on screen:
```bash
cd "c:\Users\ASUS\Desktop\Mantrastra\mmmut-reso-bug-hunt"
git switch fix/issue-1-typos      # preview Issue #1 solution
git switch solution/all-verified  # preview all 6 solved together
git switch main                   # return to unfixed starter app
```
*(Do not push the `fix/issue-*` or `solution/all-verified` branches to `origin/main` before the workshop finishes, or students won't have bugs left to solve.)*
