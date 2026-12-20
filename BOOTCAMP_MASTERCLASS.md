# MMMUT RESO Bug Hunt — Bootcamp Masterclass Guide

A screen-share-ready, step-by-step tutorial for solving real bugs, raising GitHub Issues, using AI coding assistants with structured prompts, shipping Pull Requests, and deploying on Vercel.

**Repository:** `https://github.com/Pranshmish/Mantastra-Workshop`
**Format:** 60–90 Minute Live Hands-On Bootcamp
**Prerequisites:** Git, VS Code (or Cursor), modern browser, GitHub account, Vercel account (optional for final deploy).

---

## Run of Show (90-Minute Timeline)

| Time | Segment | What Happens |
| :--- | :--- | :--- |
| 00–10 min | Kickoff & Setup | Fork, clone, link `upstream`, run app locally |
| 10–25 min | Live Demo: Issue #1 | Complete first Issue -> Branch -> Commit -> PR cycle together |
| 25–40 min | AI + Prompt Engineering: Issues #2 & #3 | Fix CSS + JS bugs using RCTCE prompts and verify diffs |
| 40–55 min | Deep Debugging: Issues #4 & #5 | Track `localStorage` bug + form validation & accessibility |
| 55–70 min | Raise Your Own Issue + Review/Conflicts | Students spot a new bug, open an Issue, review a peer's PR |
| 70–85 min | Vercel Deployment: Issue #6 | Connect GitHub -> Preview PR URL -> `vercel.json` -> Production |
| 85–90 min | Wrap-Up & Merge Celebration | Merge PRs, auto-close issues, share live URLs |

*(For a 60-minute session: run Issue #1 live, let students pick one of Issues #2–#4, skip #5 to take-home, and finish with #6 on Vercel.)*

---

## Part 0: One-Time Setup (Do This First)

### 1. Fork the Workshop Repository
1. Open the organizer's `Pranshmish/Mantastra-Workshop` repository on GitHub.
2. Click **Fork** (top right) -> **Create fork**.

### 2. Clone Your Fork & Link `upstream`
Replace `<your-username>` and `<org-or-owner>` with actual GitHub handles:

```bash
git clone https://github.com/<your-username>/Mantastra-Workshop.git
cd Mantastra-Workshop
git remote add upstream https://github.com/Pranshmish/Mantastra-Workshop.git
git remote -v
```

You should see:
- `origin` -> your fork
- `upstream` -> organizer's original repository

### 3. Confirm Git Identity
```bash
git config --global user.name "Your Name"
git config --global user.email "you@example.com"
```

### 4. Run the App Locally
- **Fastest:** Double-click `index.html` to open it in your browser.
- **Recommended:** Run a local server in the repo folder:
  ```bash
  npx serve .
  ```
  *(Or use the VS Code **Live Server** extension.)*

### 5. Sync Helper (Run Before Every New Issue)
```bash
git switch main
git fetch upstream
git merge upstream/main
git push origin main
```

---

## Part 1: Issue #1 — Your First Bug Fix & Pull Request

**Goal:** Fix two typos (`Bootcmapp` in `index.html` and `Vercl` in `README.md`) and ship your very first PR.
**Skills:** Branching, `git diff`, Conventional Commits, Pull Request with `Fixes #1`.

### Step 1: Claim the Issue
Open **Issues -> #1** on GitHub and leave a short comment:
> "I'd like to work on this issue."

### Step 2: Create a Branch
```bash
git switch -c fix/issue-1-typos
```

### Step 3: Fix Both Typos
- In `index.html`, change:
  ```html
  <h1>MMMUT RESO Bootcmapp</h1>
  ```
  to:
  ```html
  <h1>MMMUT RESO Bootcamp</h1>
  ```
- In `README.md`, change:
  ```markdown
  4. **Deployment Using Vercl**
  ```
  to:
  ```markdown
  4. **Deployment Using Vercel**
  ```

### Step 4: Inspect, Commit & Push
```bash
git diff
git add index.html README.md
git commit -m "docs: fix typos in hero title and README (#1)"
git push -u origin fix/issue-1-typos
```

### Step 5: Open Your First Pull Request
1. On GitHub, click **Compare & pull request**.
2. Verify **base repository** = original repo (`main`), **head repository** = your fork (`fix/issue-1-typos`).
3. Fill in the PR template and make sure it contains:
   ```markdown
   Fixes #1
   ```
4. Click **Create pull request**.

**Checkpoint:** Once merged, Issue #1 closes automatically.

---

## Part 2: Issue #2 — Fix Mobile Navbar Overflow (CSS + RCTCE Prompt)

**Goal:** Eliminate horizontal scrolling on narrow (`375px`) screens.
**Skills:** Browser DevTools responsive testing, driving an AI assistant with a structured prompt.

### Step 1: Reproduce the Bug
1. Open the app in Chrome/Edge.
2. Press `F12` -> click the **Toggle Device Toolbar** icon (`Ctrl+Shift+M`).
3. Set width to `375px` and scroll sideways—notice `.nav-links` overflows off the right edge.

### Step 2: Create a Branch
```bash
git switch main && git pull upstream main
git switch -c fix/issue-2-mobile-navbar
```

### Step 3: Use This RCTCE Prompt in Your AI Coding Assistant
```text
Role: Senior frontend CSS engineer.
Context: In styles.css, .navbar uses display: flex and .nav-links has flex-wrap: nowrap; white-space: nowrap; gap: 32px;. At 375px viewport width, the navbar overflows horizontally.
Task: Add a minimal responsive CSS fix so the navbar fits cleanly without horizontal scrolling on screens <= 640px.
Constraints: Do not modify index.html or app.js. Keep desktop styling unchanged. No new libraries.
Expected Format: Only the minimal CSS diff and a 2-bullet explanation.
```

### Step 4: Apply & Verify Fix
Expected CSS addition at the bottom of `styles.css` (inside `@media (max-width: 640px)`):
```css
@media (max-width: 640px) {
  .navbar {
    flex-wrap: wrap;
    gap: 12px;
  }

  .nav-links {
    flex-wrap: wrap;
    gap: 14px;
    width: 100%;
    order: 3;
  }
}
```
Reload at `375px`, `768px`, and `1280px` widths. Confirm zero horizontal scroll.

### Step 5: Commit, Push & Raise PR
```bash
git diff
git add styles.css
git commit -m "fix: prevent navbar horizontal overflow on mobile (#2)"
git push -u origin fix/issue-2-mobile-navbar
```
Open a PR with `Fixes #2` and attach a **before/after screenshot** from DevTools.

---

## Part 3: Issue #3 — Case-Insensitive Search & Empty State (JS Debugging)

**Goal:** Make track search case-insensitive, search descriptions too, and display `#events-empty` when nothing matches.
**Skills:** Reproducing JS behavior, Debugging Prompt template, checking DOM state.

### Step 1: Reproduce the Bug
1. Type `git` (lowercase) in the search box -> 0 cards appear!
2. Type `xyz123` -> blank space instead of `"No matching workshop tracks found."`

### Step 2: Branch
```bash
git switch main && git pull upstream main
git switch -c fix/issue-3-event-search
```

### Step 3: Debugging Prompt for AI
```text
Context: Vanilla JS app (app.js). renderEvents() filters EVENTS using event.title.includes(searchQuery). There is an existing <p id="events-empty" class="empty-state hidden"> element in index.html.
Goal: Typing "git" or "vercel" should match title OR description case-insensitively (trimmed). When 0 events match, remove the "hidden" class from #events-empty; otherwise add it back.
Actual behavior: Case-sensitive title-only search; empty-state element never shows.
Task: Show only the updated renderEvents() function and explain the change briefly.
```

### Step 4: Verify the Fix
Key lines inside `renderEvents()` in `app.js`:
```js
const normalizedQuery = searchQuery.trim().toLowerCase();
const filtered = EVENTS.filter((event) => {
  const matchesCategory = activeCategory === "All" || event.category === activeCategory;
  const matchesQuery =
    event.title.toLowerCase().includes(normalizedQuery) ||
    event.description.toLowerCase().includes(normalizedQuery);
  return matchesCategory && matchesQuery;
});

const emptyState = document.getElementById("events-empty");
emptyState.classList.toggle("hidden", filtered.length > 0);
```
Test all 4 cases:
- `"git"` -> matches "Git & GitHub Mastery"
- `"vercel"` -> matches "Vercel Deployment Lab" (from title & description)
- `"   "` -> shows all tracks in active category
- `"xyz123"` -> reveals `#events-empty`

### Step 5: Commit, Push & Raise PR
```bash
git add app.js
git commit -m "fix: make event search case-insensitive and toggle empty state (#3)"
git push -u origin fix/issue-3-event-search
```
Open a PR with `Fixes #3`.

---

## Part 4: Issue #4 — Task Tracker Persistence & Blank Input Bug

**Goal:** Fix tasks disappearing after page reload and stop whitespace-only tasks from being added.
**Skills:** Root-cause debugging with DevTools Application tab (`localStorage`).

### Step 1: Reproduce the Bug
1. Add a new task `"Finish Issue 4"` and refresh (`F5`) -> the task vanishes!
2. Type `"   "` (spaces only) and click **Add Task** -> an empty task row appears!
3. Open DevTools -> **Application -> Local Storage** and notice data is saved under `reso_tasks_v1`, while the app tries to read `reso_tasks`!

### Step 2: Branch
```bash
git switch main && git pull upstream main
git switch -c fix/issue-4-task-persistence
```

### Step 3: Prompt Your AI Assistant (or Fix Directly)
```text
Role: JavaScript debugging assistant.
Context: In app.js, tasks are saved to localStorage with SAVE_STORAGE_KEY = "reso_tasks_v1" and loaded with LOAD_STORAGE_KEY = "reso_tasks". Also addTask(text) only checks text.length === 0.
Task: Unify both into a single STORAGE_KEY constant and trim input before validating/storing in addTask().
Constraints: Minimal change only. Do not rewrite renderTasks().
Expected Format: Updated lines and a 2-step manual test checklist.
```

### Step 4: Verify the Fix
1. Replace the two constants with one:
   ```js
   const STORAGE_KEY = "reso_tasks_v1";
   ```
   Use `STORAGE_KEY` inside both `loadTasks()` and `saveTasks()`.
2. Trim input in `addTask(text)`:
   ```js
   function addTask(text) {
     const trimmed = text.trim();
     if (!trimmed) {
       return;
     }
     tasks.push({ id: Date.now(), text: trimmed, done: false });
     saveTasks();
     renderTasks();
   }
   ```
3. Reload the browser after adding, completing, and deleting tasks -> state persists. Submitting spaces does nothing.

### Step 5: Commit, Push & Raise PR
```bash
git add app.js
git commit -m "fix: persist tasks under one key and reject blank tasks (#4)"
git push -u origin fix/issue-4-task-persistence
```
Open a PR with `Fixes #4`.

---

## Part 5: Issue #5 — Email Validation & Accessibility (Code Review Prompt)

**Goal:** Reject invalid emails and make the registration form accessible.
**Skills:** Running an AI **Code Review** prompt for bugs & accessibility (a11y).

### Step 1: Reproduce the Bug
1. Enter Name = `"Riya"`, Email = `"not-an-email"`, Branch = `"CSE"` -> form accepts it!
2. Click the `"Full Name"` text label -> the input does not focus (missing `for="..."`).

### Step 2: Branch
```bash
git switch main && git pull upstream main
git switch -c fix/issue-5-form-validation-a11y
```

### Step 3: Code Review Prompt
```text
Review #register-form in index.html and its submit handler in app.js for:
1. Weak email validation
2. Missing label-to-input associations
3. Missing screen-reader live region attributes on #register-feedback
Constraints: Keep plain HTML/JS (no libraries). Return only the minimal patch for index.html and app.js.
```

### Step 4: Apply & Verify Fix
- In `index.html`, link each `<label>` and add live region attributes:
  ```html
  <label for="reg-name">Full Name</label>
  <label for="reg-email">College Email</label>
  <label for="reg-branch">Branch &amp; Year</label>
  <label for="reg-track">Preferred Track</label>
  ...
  <div id="register-feedback" class="feedback" role="alert" aria-live="polite"></div>
  ```
- In `app.js`, validate email format:
  ```js
  const emailPattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
  if (!emailPattern.test(email)) {
    feedback.textContent = "Please enter a valid email address.";
    feedback.className = "feedback error";
    return;
  }
  ```
Test with `""`, `"abc"`, `"test@"`, and `"riya@mmmut.ac.in"`. Click each label to confirm focus jumps to its input.

### Step 5: Commit, Push & Raise PR
```bash
git add index.html app.js
git commit -m "feat: validate email format and improve form accessibility (#5)"
git push -u origin fix/issue-5-form-validation-a11y
```
Open a PR with `Fixes #5`.

---

## Part 6: Raise Your Own Issue! (Live Student Challenge)

Now practice **spotting a real bug yourself** and opening an Issue:

> **Hint:** Click **Light Mode**, then refresh the browser (`F5`). What happens?

1. Go to **Issues -> New Issue -> Bug Report**.
2. Fill in Description, Steps to Reproduce, Expected Behavior, Actual Behavior, and Environment.
3. Submit the Issue and note its number (e.g., `#7`).
4. Extra credit: create `fix/issue-7-persist-theme`, save the theme in `localStorage`, and submit a PR with `Fixes #7`!

*(Look for any other UX or CSS improvements you spot too—like footer links, keyboard shortcuts, or contrast tweaks!)*

---

## Part 7: Handling Code Review & Merge Conflicts

### Updating a PR After Review Feedback
Do **not** close and open a new PR. Just edit on the **same branch**, commit, and push:
```bash
git add <updated-file>
git commit -m "refactor: address review feedback"
git push
```
Your existing PR updates automatically.

### Resolving a PR That Is Behind `main` / Has Conflicts
```bash
git fetch upstream
git switch <your-branch-name>
git merge upstream/main
```
If Git reports a conflict:
1. Open the conflicted file and remove `<<<<<<<`, `=======`, `>>>>>>>` markers, keeping the correct combined code.
2. Stage, commit, and push:
   ```bash
   git add <resolved-file>
   git commit -m "fix: resolve merge conflict with upstream main"
   git push
   ```

---

## Part 8: Issue #6 — Deploy & Harden on Vercel

**Goal:** Deploy the repo live, configure `vercel.json` security headers, verify the Preview URL, and ship to Production.

### Step 1: Connect GitHub to Vercel
1. Log in to [vercel.com](https://vercel.com) with GitHub.
2. Click **Add New -> Project** and import your `Mantastra-Workshop` fork.
3. Settings (auto-detected):
   - **Framework Preset:** `Other`
   - **Root Directory:** `./`
   - **Build Command:** *(leave empty)*
   - **Output Directory:** *(leave empty / `.`)*
4. Click **Deploy** -> wait ~15 seconds for your live `https://<project>.vercel.app` URL.

### Step 2: Branch & Harden `vercel.json`
```bash
git switch main && git pull upstream main
git switch -c feat/issue-6-vercel-headers
```

Update `vercel.json`:
```json
{
  "cleanUrls": true,
  "headers": [
    {
      "source": "/(.*)",
      "headers": [
        { "key": "X-Content-Type-Options", "value": "nosniff" },
        { "key": "X-Frame-Options", "value": "DENY" },
        { "key": "Referrer-Policy", "value": "strict-origin-when-cross-origin" }
      ]
    }
  ]
}
```

### Step 3: Commit, Push & Check the Preview URL
```bash
git add vercel.json
git commit -m "chore: add security headers in vercel.json (#6)"
git push -u origin feat/issue-6-vercel-headers
```
1. Open a Pull Request with `Fixes #6`.
2. Notice the **Vercel bot comment** inside your PR with a unique **Preview URL**.
3. Open the Preview URL -> press `F12` -> **Network** tab -> reload -> click the document request -> check **Response Headers** for:
   - `x-content-type-options: nosniff`
   - `x-frame-options: DENY`
   - `referrer-policy: strict-origin-when-cross-origin`
4. Merge the PR -> Vercel automatically redeploys **Production**.

---

## Organizer Quick-Start (For Creating the Repo & Issues)

To publish this repo to GitHub and auto-create Issues #1–#6 with labels:

1. Install & authenticate GitHub CLI once:
   ```powershell
   winget install --id GitHub.cli -e
   gh auth login
   ```
2. From inside `mmmut-reso-bug-hunt/`, run:
   ```powershell
   .\scripts\setup-github.ps1 -Repo "Pranshmish/Mantastra-Workshop"
   ```
3. Recommended GitHub Repo Settings after creation:
   - **Settings -> Branches -> Add branch protection rule** for `main`: enable *Require a pull request before merging*.
   - **Issues** tab: verify all 6 issues and labels appear cleanly (backup list in `ISSUES_SEED.md`).
