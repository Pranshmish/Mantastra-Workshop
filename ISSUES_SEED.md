# Seed Issues (Issues #1 to #6)

These 6 issues are automatically created on GitHub when you run `scripts/setup-github.ps1`.
They are listed here as a backup reference for organizers and students.

---

## Issue #1 — Fix typo in hero heading and README
- **Labels:** `documentation`, `good first issue`
- **Description:**
  Two spelling mistakes appear in the starter repo:
  1. `index.html` renders `MMMUT RESO Bootcmapp` instead of `MMMUT RESO Bootcamp`.
  2. `README.md` reads `Deployment Using Vercl` instead of `Deployment Using Vercel`.
- **Acceptance Criteria:**
  - Both typos are corrected.
  - No other lines are modified.

---

## Issue #2 — Mobile navbar overflows horizontally on narrow screens
- **Labels:** `bug`, `good first issue`, `css`
- **Description:**
  When the viewport width drops below `640px`, the navigation links in `.nav-links` stay on a single horizontal line (`flex-wrap: nowrap`) and overflow off the screen.
- **Steps to Reproduce:**
  1. Open `index.html` in a browser.
  2. Open DevTools Device Toolbar and select a ~375px wide phone viewport.
  3. Observe horizontal scrolling / clipped navbar items.
- **Acceptance Criteria:**
  - No horizontal overflow at `375px` width.
  - Links remain readable and clickable on both mobile and desktop.

---

## Issue #3 — Event search is case-sensitive and never shows empty state
- **Labels:** `bug`, `javascript`
- **Description:**
  Searching for `git` (lowercase) or `vercel` in the Workshop Tracks search bar returns incorrect/empty results because `renderEvents()` uses case-sensitive `event.title.includes(searchQuery)` and ignores `event.description`. Also, `#events-empty` is never revealed when 0 cards match.
- **Steps to Reproduce:**
  1. Type `git` in the search box -> 0 results even though "Git & GitHub Mastery" exists.
  2. Type `xyz123` -> blank grid instead of the "No matching workshop tracks found" message.
- **Acceptance Criteria:**
  - Search is case-insensitive and matches both `title` and `description` (with `.trim()`).
  - `#events-empty` is shown when filtered count is `0` and hidden otherwise.

---

## Issue #4 — Task Tracker resets on refresh and accepts blank tasks
- **Labels:** `bug`, `javascript`
- **Description:**
  Two bugs affect the Bootcamp Task Tracker:
  1. Adding/toggling/deleting tasks disappears after refreshing the page because `saveTasks()` and `loadTasks()` use different `localStorage` keys (`reso_tasks_v1` vs `reso_tasks`).
  2. Submitting spaces only (e.g., `"   "`) adds an empty task row because `addTask()` does not `.trim()` input.
- **Acceptance Criteria:**
  - Both `saveTasks()` and `loadTasks()` use one shared storage key constant.
  - Blank / whitespace-only submissions are ignored.
  - Tasks persist accurately across page reload.

---

## Issue #5 — Registration form accepts invalid emails and lacks accessibility attributes
- **Labels:** `enhancement`, `accessibility`, `javascript`
- **Description:**
  In `#register-form`:
  1. Email validation only checks `email.length === 0`, allowing invalid strings such as `abc` or `user@`.
  2. `<label>` elements are missing `for="..."` attributes linked to their input `id`s.
  3. `#register-feedback` is missing `role="alert"` / `aria-live="polite"` for screen readers.
- **Acceptance Criteria:**
  - Invalid email formats display a clear error message.
  - Every `<label>` has a matching `for` attribute.
  - Feedback region announces updates accessibly.

---

## Issue #6 — Harden `vercel.json` with security headers and 404 fallback
- **Labels:** `enhancement`, `deployment`, `vercel`
- **Description:**
  `vercel.json` currently only sets `"cleanUrls": true`. Add standard security headers (`X-Content-Type-Options: nosniff`, `X-Frame-Options: DENY`, `Referrer-Policy: strict-origin-when-cross-origin`) and a catch-all rewrite or verify clean routing behavior on Vercel.
- **Acceptance Criteria:**
  - Valid `vercel.json` schema.
  - Deployed Vercel Preview URL returns the configured headers (verifiable in DevTools Network tab).
  - No broken routes or build warnings.
