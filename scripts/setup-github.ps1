param(
  [string]$RepoName = "mmmut-reso-bug-hunt",
  [ValidateSet("public", "private")]
  [string]$Visibility = "public"
)

$ErrorActionPreference = "Stop"

if (-not (Get-Command gh -ErrorAction SilentlyContinue)) {
  Write-Error "GitHub CLI (gh) is not installed. Install with: winget install --id GitHub.cli -e"
  exit 1
}

gh auth status | Out-Null
if ($LASTEXITCODE -ne 0) {
  Write-Error "Not authenticated with GitHub CLI. Run: gh auth login"
  exit 1
}

Write-Host "Creating GitHub repo '$RepoName' ($Visibility) and pushing main..."
gh repo create $RepoName "--$Visibility" --source=. --remote=origin --push

$labels = @(
  @{ name = "good first issue"; color = "7057ff"; desc = "Great starter issue for students" },
  @{ name = "bug";              color = "d73a4a"; desc = "Something is broken" },
  @{ name = "documentation";    color = "0075ca"; desc = "Improvements to docs or copy" },
  @{ name = "css";              color = "e99695"; desc = "Styling and responsive layout" },
  @{ name = "javascript";       color = "f9d0c4"; desc = "Client-side logic and state" },
  @{ name = "enhancement";      color = "a2eeef"; desc = "Improvement or new capability" },
  @{ name = "accessibility";    color = "0e8a16"; desc = "A11y improvements" },
  @{ name = "deployment";       color = "5319e7"; desc = "Hosting and build config" },
  @{ name = "vercel";           color = "000000"; desc = "Vercel configuration" }
)

foreach ($lbl in $labels) {
  gh label create $lbl.name --color $lbl.color --description $lbl.desc --force | Out-Null
}

$issues = @(
  @{
    title  = "Fix typo in hero heading and README"
    labels = "documentation,good first issue"
    body   = @"
### Bug Description
Two spelling mistakes appear in the starter repo:
1. ``index.html`` renders ``MMMUT RESO Bootcmapp`` instead of ``MMMUT RESO Bootcamp``.
2. ``README.md`` reads ``Deployment Using Vercl`` instead of ``Deployment Using Vercel``.

### Acceptance Criteria
- [ ] Both typos are corrected.
- [ ] No unrelated lines are modified.
"@
  },
  @{
    title  = "Mobile navbar overflows horizontally on narrow screens"
    labels = "bug,good first issue,css"
    body   = @"
### Bug Description
When the viewport width drops below ``640px``, ``.nav-links`` stays on one horizontal line (``flex-wrap: nowrap``) and overflows off the screen.

### Steps to Reproduce
1. Open ``index.html`` in a browser.
2. Open DevTools Device Toolbar at ``375px`` width.
3. Observe horizontal scrolling / clipped navbar links.

### Acceptance Criteria
- [ ] No horizontal overflow at ``375px`` width.
- [ ] Links remain readable and clickable on mobile and desktop.
"@
  },
  @{
    title  = "Event search is case-sensitive and never shows empty state"
    labels = "bug,javascript"
    body   = @"
### Bug Description
Searching for ``git`` (lowercase) or ``vercel`` returns no results because ``renderEvents()`` uses case-sensitive ``event.title.includes(searchQuery)`` and ignores ``event.description``. Also, ``#events-empty`` is never shown when 0 cards match.

### Steps to Reproduce
1. Type ``git`` in the search box -> 0 results even though "Git & GitHub Mastery" exists.
2. Type ``xyz123`` -> blank grid instead of the empty-state message.

### Acceptance Criteria
- [ ] Search is case-insensitive and checks both ``title`` and ``description`` (with ``.trim()``).
- [ ] ``#events-empty`` is visible when 0 events match and hidden otherwise.
"@
  },
  @{
    title  = "Task Tracker resets on refresh and accepts blank tasks"
    labels = "bug,javascript"
    body   = @"
### Bug Description
Two bugs affect the Bootcamp Task Tracker:
1. Adding, toggling, or deleting tasks disappears on page reload because ``saveTasks()`` and ``loadTasks()`` use mismatched ``localStorage`` keys (``reso_tasks_v1`` vs ``reso_tasks``).
2. Submitting spaces only adds a blank task row because ``addTask()`` does not ``.trim()`` input.

### Acceptance Criteria
- [ ] Both ``saveTasks()`` and ``loadTasks()`` share one key constant.
- [ ] Blank / whitespace-only submissions are ignored.
- [ ] Tasks persist accurately across page reload.
"@
  },
  @{
    title  = "Registration form accepts invalid emails and lacks accessibility attributes"
    labels = "enhancement,accessibility,javascript"
    body   = @"
### Bug Description
In ``#register-form``:
1. Email validation only checks ``email.length === 0``, allowing invalid strings like ``abc`` or ``user@``.
2. ``<label>`` elements lack ``for="..."`` attributes linked to input ``id``s.
3. ``#register-feedback`` is missing ``role="alert"`` / ``aria-live="polite"``.

### Acceptance Criteria
- [ ] Invalid email formats display a clear error message.
- [ ] Every ``<label>`` has a matching ``for`` attribute.
- [ ] Feedback region announces updates accessibly.
"@
  },
  @{
    title  = "Harden vercel.json with security headers and 404 fallback"
    labels = "enhancement,deployment,vercel"
    body   = @"
### Description
``vercel.json`` currently only sets ``"cleanUrls": true``. Add standard security headers (``X-Content-Type-Options: nosniff``, ``X-Frame-Options: DENY``, ``Referrer-Policy: strict-origin-when-cross-origin``) and a fallback rewrite or verify clean routing on Vercel.

### Acceptance Criteria
- [ ] Valid ``vercel.json`` configuration.
- [ ] Preview URL returns the configured headers (verify in DevTools Network tab).
- [ ] No broken routes or deployment warnings.
"@
  }
)

foreach ($issue in $issues) {
  Write-Host "Creating issue: $($issue.title)"
  gh issue create --title $issue.title --label $issue.labels --body $issue.body | Out-Null
}

Write-Host "Done! Repo and 6 issues created."
gh repo view --web
