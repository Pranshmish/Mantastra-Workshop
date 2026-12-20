const EVENTS = [
  {
    id: 1,
    title: "Git & GitHub Mastery",
    category: "Git",
    description: "Fork repositories, raise clear issues, branch cleanly, and ship Pull Requests.",
    duration: "45 min",
    level: "Beginner"
  },
  {
    id: 2,
    title: "AI Coding Assistants",
    category: "AI",
    description: "Use IDE copilots and agentic tools safely inside a Git-backed workflow.",
    duration: "35 min",
    level: "Beginner"
  },
  {
    id: 3,
    title: "Structured Prompt Engineering",
    category: "AI",
    description: "Apply the RCTCE framework for accurate debugging, refactoring, and code review.",
    duration: "40 min",
    level: "All Levels"
  },
  {
    id: 4,
    title: "Vercel Deployment Lab",
    category: "Cloud",
    description: "Connect GitHub to Vercel, preview Pull Requests, and configure vercel.json.",
    duration: "30 min",
    level: "Beginner"
  }
];

const DEFAULT_TASKS = [
  { id: 101, text: "Fork the workshop repository and clone it locally", done: false },
  { id: 102, text: "Add upstream remote and sync main branch", done: false },
  { id: 103, text: "Pick a GitHub issue, fix it, and open a PR", done: false }
];

let activeCategory = "All";
let searchQuery = "";

const SAVE_STORAGE_KEY = "reso_tasks_v1";
const LOAD_STORAGE_KEY = "reso_tasks";

let tasks = loadTasks();

function loadTasks() {
  try {
    const raw = localStorage.getItem(LOAD_STORAGE_KEY);
    return raw ? JSON.parse(raw) : [...DEFAULT_TASKS];
  } catch {
    return [...DEFAULT_TASKS];
  }
}

function saveTasks() {
  localStorage.setItem(SAVE_STORAGE_KEY, JSON.stringify(tasks));
}

function renderEvents() {
  const grid = document.getElementById("events-grid");
  const filtered = EVENTS.filter((event) => {
    const matchesCategory = activeCategory === "All" || event.category === activeCategory;
    const matchesQuery = event.title.includes(searchQuery);
    return matchesCategory && matchesQuery;
  });

  grid.innerHTML = filtered
    .map(
      (event) => `
        <article class="card">
          <span class="card-tag">${event.category}</span>
          <h3>${event.title}</h3>
          <p class="muted">${event.description}</p>
          <div class="card-meta">${event.duration} &middot; ${event.level}</div>
        </article>
      `
    )
    .join("");
}

function renderTasks() {
  const list = document.getElementById("task-list");
  const stats = document.getElementById("task-stats");
  const completedCount = tasks.filter((task) => task.done).length;
  stats.textContent = `${completedCount} / ${tasks.length} completed`;

  list.innerHTML = "";
  tasks.forEach((task) => {
    const li = document.createElement("li");
    li.className = `task-item${task.done ? " done" : ""}`;

    const label = document.createElement("label");
    label.className = "task-label";

    const checkbox = document.createElement("input");
    checkbox.type = "checkbox";
    checkbox.checked = task.done;
    checkbox.addEventListener("change", () => toggleTask(task.id));

    const span = document.createElement("span");
    span.className = "task-text";
    span.textContent = task.text;

    const delBtn = document.createElement("button");
    delBtn.className = "task-delete";
    delBtn.type = "button";
    delBtn.textContent = "Delete";
    delBtn.addEventListener("click", () => deleteTask(task.id));

    label.append(checkbox, span);
    li.append(label, delBtn);
    list.append(li);
  });
}

function addTask(text) {
  if (text.length === 0) {
    return;
  }
  tasks.push({ id: Date.now(), text, done: false });
  saveTasks();
  renderTasks();
}

function toggleTask(id) {
  tasks = tasks.map((task) =>
    task.id === id ? { ...task, done: !task.done } : task
  );
  saveTasks();
  renderTasks();
}

function deleteTask(id) {
  tasks = tasks.filter((task) => task.id !== id);
  saveTasks();
  renderTasks();
}

function initEventListeners() {
  const searchInput = document.getElementById("event-search");
  searchInput.addEventListener("input", (e) => {
    searchQuery = e.target.value;
    renderEvents();
  });

  document.querySelectorAll(".pill").forEach((pill) => {
    pill.addEventListener("click", () => {
      document.querySelectorAll(".pill").forEach((p) => p.classList.remove("active"));
      pill.classList.add("active");
      activeCategory = pill.dataset.category;
      renderEvents();
    });
  });

  document.getElementById("task-form").addEventListener("submit", (e) => {
    e.preventDefault();
    const input = document.getElementById("task-input");
    addTask(input.value);
    input.value = "";
  });

  document.getElementById("register-form").addEventListener("submit", (e) => {
    e.preventDefault();
    const name = document.getElementById("reg-name").value.trim();
    const email = document.getElementById("reg-email").value.trim();
    const branch = document.getElementById("reg-branch").value;
    const feedback = document.getElementById("register-feedback");

    if (!name) {
      feedback.textContent = "Please enter your full name.";
      feedback.className = "feedback error";
      return;
    }

    if (email.length === 0) {
      feedback.textContent = "Please enter your college email.";
      feedback.className = "feedback error";
      return;
    }

    if (!branch) {
      feedback.textContent = "Please select your branch.";
      feedback.className = "feedback error";
      return;
    }

    feedback.textContent = `Registered ${name} (${branch})! Confirmation details noted for ${email}.`;
    feedback.className = "feedback success";
    e.target.reset();
  });

  const themeToggle = document.getElementById("theme-toggle");
  themeToggle.addEventListener("click", () => {
    const html = document.documentElement;
    const next = html.getAttribute("data-theme") === "dark" ? "light" : "dark";
    html.setAttribute("data-theme", next);
    themeToggle.textContent = next === "dark" ? "Light Mode" : "Dark Mode";
  });
}

document.getElementById("footer-year").textContent = new Date().getFullYear();
initEventListeners();
renderEvents();
renderTasks();
