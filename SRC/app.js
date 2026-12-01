(function (global) {
  "use strict";

  const STORAGE_KEY = "simple-todo-app.tasks";

  function generateId() {
    if (global.crypto && typeof global.crypto.randomUUID === "function") {
      return global.crypto.randomUUID();
    }
    return Date.now().toString(36) + "-" + Math.random().toString(36).slice(2, 9);
  }

  function loadTasks(storage) {
    if (!storage) return [];
    try {
      const raw = storage.getItem(STORAGE_KEY);
      if (!raw) return [];
      const parsed = JSON.parse(raw);
      if (!Array.isArray(parsed)) return [];
      return parsed.filter(
        (item) =>
          item &&
          typeof item.id === "string" &&
          typeof item.text === "string" &&
          typeof item.completed === "boolean"
      );
    } catch {
      return [];
    }
  }

  function saveTasks(storage, tasks) {
    if (!storage) return;
    try {
      storage.setItem(STORAGE_KEY, JSON.stringify(tasks));
    } catch {
      // Ignore quota or privacy-mode storage errors so UI remains usable.
    }
  }

  function addTask(tasks, text) {
    const trimmed = String(text || "").trim();
    if (!trimmed) return tasks;
    const next = {
      id: generateId(),
      text: trimmed,
      completed: false,
      createdAt: Date.now()
    };
    return [next, ...tasks];
  }

  function toggleTask(tasks, id) {
    return tasks.map((task) =>
      task.id === id ? { ...task, completed: !task.completed } : task
    );
  }

  function editTask(tasks, id, newText) {
    const trimmed = String(newText || "").trim();
    if (!trimmed) return tasks;
    return tasks.map((task) =>
      task.id === id ? { ...task, text: trimmed } : task
    );
  }

  function deleteTask(tasks, id) {
    return tasks.filter((task) => task.id !== id);
  }

  function clearCompleted(tasks) {
    return tasks.filter((task) => !task.completed);
  }

  function filterTasks(tasks, filter) {
    if (filter === "active") return tasks.filter((t) => !t.completed);
    if (filter === "completed") return tasks.filter((t) => t.completed);
    return tasks;
  }

  const TodoLogic = {
    STORAGE_KEY,
    loadTasks,
    saveTasks,
    addTask,
    toggleTask,
    editTask,
    deleteTask,
    clearCompleted,
    filterTasks
  };

  if (typeof module !== "undefined" && module.exports) {
    module.exports = TodoLogic;
  }

  if (typeof document === "undefined") {
    return;
  }

  const form = document.getElementById("todo-form");
  const input = document.getElementById("todo-input");
  const listEl = document.getElementById("todo-list");
  const emptyEl = document.getElementById("empty-state");
  const itemsLeftEl = document.getElementById("items-left");
  const clearBtn = document.getElementById("clear-completed");
  const filterBtns = Array.from(document.querySelectorAll(".filter-btn"));
  const dateLabelEl = document.getElementById("date-label");

  const storage = (() => {
    try {
      return global.localStorage;
    } catch {
      return null;
    }
  })();

  let tasks = loadTasks(storage);
  let activeFilter = "all";
  let editingId = null;

  if (dateLabelEl) {
    dateLabelEl.textContent = new Date().toLocaleDateString(undefined, {
      weekday: "long",
      month: "short",
      day: "numeric"
    });
  }

  function updateAndRender(nextTasks) {
    tasks = nextTasks;
    saveTasks(storage, tasks);
    render();
  }

  function getEmptyMessage() {
    if (activeFilter === "active") {
      return tasks.length === 0
        ? "No tasks yet. Add one above!"
        : "All tasks are completed.";
    }
    if (activeFilter === "completed") {
      return "No completed tasks yet.";
    }
    return "No tasks yet. Add one above!";
  }

  function createTaskElement(task) {
    const li = document.createElement("li");
    li.className = "todo-item" + (task.completed ? " is-completed" : "");
    li.dataset.id = task.id;

    const checkbox = document.createElement("input");
    checkbox.type = "checkbox";
    checkbox.className = "todo-checkbox";
    checkbox.checked = task.completed;
    checkbox.setAttribute("aria-label", `Mark "${task.text}" as ${task.completed ? "incomplete" : "complete"}`);
    checkbox.addEventListener("change", () => {
      updateAndRender(toggleTask(tasks, task.id));
    });
    li.appendChild(checkbox);

    if (editingId === task.id) {
      const editInput = document.createElement("input");
      editInput.type = "text";
      editInput.className = "todo-edit-input";
      editInput.value = task.text;
      editInput.maxLength = 200;
      editInput.setAttribute("aria-label", "Edit task");

      let settled = false;
      const commit = () => {
        if (settled) return;
        settled = true;
        editingId = null;
        updateAndRender(editTask(tasks, task.id, editInput.value));
      };
      const cancel = () => {
        if (settled) return;
        settled = true;
        editingId = null;
        render();
      };

      editInput.addEventListener("keydown", (event) => {
        if (event.key === "Enter") {
          event.preventDefault();
          commit();
        } else if (event.key === "Escape") {
          event.preventDefault();
          cancel();
        }
      });
      editInput.addEventListener("blur", commit);

      li.appendChild(editInput);
      queueMicrotask(() => {
        editInput.focus();
        editInput.setSelectionRange(editInput.value.length, editInput.value.length);
      });
      return li;
    }

    const span = document.createElement("span");
    span.className = "todo-text";
    span.textContent = task.text;
    span.title = "Double-click to edit";
    span.addEventListener("dblclick", () => {
      editingId = task.id;
      render();
    });
    li.appendChild(span);

    const actions = document.createElement("div");
    actions.className = "todo-actions";

    const editBtn = document.createElement("button");
    editBtn.type = "button";
    editBtn.className = "icon-btn";
    editBtn.textContent = "Edit";
    editBtn.setAttribute("aria-label", `Edit "${task.text}"`);
    editBtn.addEventListener("click", () => {
      editingId = task.id;
      render();
    });

    const deleteBtn = document.createElement("button");
    deleteBtn.type = "button";
    deleteBtn.className = "icon-btn is-delete";
    deleteBtn.textContent = "Delete";
    deleteBtn.setAttribute("aria-label", `Delete "${task.text}"`);
    deleteBtn.addEventListener("click", () => {
      updateAndRender(deleteTask(tasks, task.id));
    });

    actions.appendChild(editBtn);
    actions.appendChild(deleteBtn);
    li.appendChild(actions);

    return li;
  }

  function render() {
    const activeCount = tasks.filter((t) => !t.completed).length;
    const completedCount = tasks.length - activeCount;

    itemsLeftEl.textContent = `${activeCount} left`;
    clearBtn.hidden = completedCount === 0;

    filterBtns.forEach((btn) => {
      const isActive = btn.dataset.filter === activeFilter;
      btn.classList.toggle("is-active", isActive);
      btn.setAttribute("aria-selected", String(isActive));
    });

    const visibleTasks = filterTasks(tasks, activeFilter);
    listEl.textContent = "";

    if (visibleTasks.length === 0) {
      emptyEl.textContent = getEmptyMessage();
      emptyEl.hidden = false;
    } else {
      emptyEl.hidden = true;
      const fragment = document.createDocumentFragment();
      visibleTasks.forEach((task) => {
        fragment.appendChild(createTaskElement(task));
      });
      listEl.appendChild(fragment);
    }
  }

  form.addEventListener("submit", (event) => {
    event.preventDefault();
    const text = input.value;
    if (!text.trim()) {
      input.focus();
      return;
    }
    input.value = "";
    editingId = null;
    updateAndRender(addTask(tasks, text));
    input.focus();
  });

  filterBtns.forEach((btn) => {
    btn.addEventListener("click", () => {
      activeFilter = btn.dataset.filter || "all";
      editingId = null;
      render();
    });
  });

  clearBtn.addEventListener("click", () => {
    editingId = null;
    updateAndRender(clearCompleted(tasks));
  });

  render();
})(typeof window !== "undefined" ? window : globalThis);
