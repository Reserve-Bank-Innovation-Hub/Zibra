// SPDX-License-Identifier: Apache-2.0
"use strict";

// Plain HTML/JS front end for the parity routes documented in web/server.zig
// and in the Feature map at the bottom of index.html. No frameworks, no build.

const $ = id => document.getElementById(id);

const state = {
  files: [],
  patterns: [],
  checks: [],
  options: { predefined_checks: true, line_numbers: true, theme: "dark" },
  current: null,
  view: "context",
  activeCheck: null,
  lastQuery: null,
  matches: [],
  index: -1,
  advisories: [],
};

function setStatus(text, isError) {
  const el = $("status");
  el.textContent = text;
  el.style.color = isError ? "#fca5a5" : "";
}

async function api(url, options = {}) {
  const response = await fetch(url, options);
  const data = await response.json().catch(() => ({}));
  if (!response.ok || data.error) {
    throw new Error(data.error || ("HTTP " + response.status));
  }
  return data;
}

function postJSON(url, body) {
  return api(url, {
    method: "POST",
    headers: { "content-type": "application/json" },
    body: JSON.stringify(body),
  });
}

// ------------------------------------------------------------------- files

function renderFiles() {
  const list = $("files");
  list.innerHTML = "";
  $("file-count").textContent = state.files.length ? "(" + state.files.length + ")" : "";
  for (const file of state.files) {
    const item = document.createElement("li");
    item.className = "entry" + (file.name === state.current ? " current" : "");
    item.dataset.name = file.name;
    const name = document.createElement("span");
    name.className = "entry-name";
    name.textContent = file.name;
    const meta = document.createElement("span");
    meta.className = "entry-meta";
    meta.textContent = file.language + " · " + file.lines + " lines · " + file.origin;
    item.append(name, meta);
    item.addEventListener("click", () => selectFile(file.name));
    list.append(item);
  }
}

async function refreshFiles() {
  const data = await api("/api/files");
  state.files = data.files;
  renderFiles();
}

async function refreshHistory() {
  const data = await api("/api/history");
  const list = $("history");
  list.innerHTML = "";
  for (const command of data.history.slice(-50)) {
    const item = document.createElement("li");
    item.textContent = command;
    list.append(item);
  }
}

async function selectFile(name, line) {
  try {
    const query = new URLSearchParams({ name });
    if (line) query.set("line", String(line));
    const data = await api("/api/source?" + query.toString());
    state.current = data.name;
    renderSource(data, line);
    renderAdvisories(data.advisories);
    renderFiles();
    setStatus("loaded " + data.name);
  } catch (error) {
    setStatus(error.message, true);
  }
}

function renderSource(data, line) {
  $("source-title").textContent = data.path ? data.name + " — " + data.path : data.name;
  const container = $("source");
  container.innerHTML = "";
  container.classList.toggle("hide-numbers", !state.options.line_numbers);
  for (const row of data.lines) {
    const div = document.createElement("div");
    div.className = "line";
    div.dataset.line = row.number;
    if (line === row.number) div.classList.add("hit");
    const number = document.createElement("span");
    number.className = "num";
    number.textContent = row.number;
    const code = document.createElement("span");
    code.className = "code";
    code.textContent = row.text.length ? row.text : " ";
    div.append(number, code);
    div.addEventListener("click", () => jumpTo(row.number));
    container.append(div);
  }
  if (line) jumpTo(line);
}

function jumpTo(number) {
  const container = $("source");
  for (const div of container.querySelectorAll(".line.hit")) div.classList.remove("hit");
  const target = container.querySelector('.line[data-line="' + number + '"]');
  if (!target) return;
  target.classList.add("hit");
  target.scrollIntoView({ block: "center" });
}

// ----------------------------------------------------------------- results

function renderMatches() {
  const list = $("matches");
  list.innerHTML = "";
  state.index = state.matches.length ? 0 : -1;
  for (const match of state.matches) {
    const item = document.createElement("li");
    item.className = "entry";
    const where = document.createElement("span");
    where.className = "entry-name";
    where.textContent = "line " + match.line +
      (match.end_line !== match.line ? ".." + match.end_line : "");
    const what = document.createElement("span");
    what.className = "entry-meta";
    what.textContent = (match.kind && match.kind !== "match" ? match.kind : "") +
      (match.message ? " " + match.message : "");
    item.append(where, what);
    item.addEventListener("click", () => showMatch(state.matches.indexOf(match)));
    list.append(item);
  }
  updatePosition();
  if (state.index >= 0) showMatch(0);
}

function updatePosition() {
  $("position").textContent = (state.index + 1) + " / " + state.matches.length;
}

function showMatch(index) {
  if (index < 0 || index >= state.matches.length) return;
  state.index = index;
  const match = state.matches[index];
  updatePosition();
  const items = $("matches").querySelectorAll(".entry");
  items.forEach((item, at) => item.classList.toggle("current", at === index));
  if (match.file && match.file !== state.current) {
    selectFile(match.file, match.line);
  } else if (match.line > 0) {
    jumpTo(match.line);
  }
}

function stepMatch(delta) {
  if (!state.matches.length) return;
  const next = (state.index + delta + state.matches.length) % state.matches.length;
  showMatch(next);
}

function renderResult(data) {
  $("result-text").textContent = data.text || "(no output)";
  $("count").textContent = data.matches.length ? "(" + data.matches.length + ")" : "";
  state.matches = data.matches || [];
  renderMatches();
  renderAdvisories(data.advisories);
  setStatus("ok · " + data.kind + " · " + data.view + " · " + state.matches.length + " match(es)");
}

// Advisories come from src/lang/advisory.zig through the core. They are shown
// next to the results and never filter, hide or re-rank a match.
function renderAdvisories(list) {
  const banner = $("advisory-banner");
  const text = $("advisory-text");
  const advisories = Array.isArray(list) ? list : [];
  state.advisories = advisories;
  text.innerHTML = "";
  banner.hidden = advisories.length === 0;
  for (const advisory of advisories) {
    const line = document.createElement("div");
    line.className = "advisory";
    const label = document.createElement("strong");
    label.textContent = advisory.label.replace(/-/g, " ");
    const detail = document.createElement("span");
    const affects = advisory.affects && advisory.affects.length
      ? " (rulesets: " + advisory.affects.join(", ") + ")"
      : "";
    detail.textContent = " — " + advisory.detail + affects;
    line.append(label, detail);
    text.append(line);
  }
}

async function analyze(spec, view) {
  if (!state.current) {
    setStatus("open a file first", true);
    return;
  }
  const body = Object.assign({ file: state.current, view: view || state.view }, spec);
  setStatus("analyzing…");
  try {
    const data = await postJSON("/api/analyze", body);
    state.lastQuery = { spec, view: body.view };
    renderResult(data);
    refreshHistory();
  } catch (error) {
    setStatus(error.message, true);
  }
}

// ------------------------------------------------------------------ checks

function renderChecks() {
  const container = $("checks");
  container.innerHTML = "";
  container.hidden = !state.options.predefined_checks;
  for (const check of state.checks) {
    const button = document.createElement("button");
    button.className = "check" + (state.activeCheck === check.id ? " active" : "");
    button.textContent = check.label;
    button.title = check.detail;
    button.addEventListener("click", () => {
      state.activeCheck = check.id;
      renderChecks();
      analyze({ check: check.id, query: $("query-name").value.trim() });
    });
    container.append(button);
  }
}

function runQuery() {
  const value = $("query-name").value.trim();
  if (state.activeCheck) {
    analyze({ check: state.activeCheck, query: value });
  } else if (value) {
    analyze({ pattern: value });
  } else {
    setStatus("pick a check or type a pattern", true);
  }
}

// ---------------------------------------------------------------- patterns

function renderPatterns() {
  const list = $("pattern-list");
  list.innerHTML = "";
  $("pattern-count").textContent = state.patterns.length ? "(" + state.patterns.length + ")" : "";
  for (const set of state.patterns) {
    const item = document.createElement("li");
    item.className = "entry";
    const name = document.createElement("span");
    name.className = "entry-name";
    name.textContent = set.name;
    const meta = document.createElement("span");
    meta.className = "entry-meta";
    meta.textContent = (set.title || set.name) +
      (set.pattern ? " · " + set.pattern : " · " + set.origin);
    item.append(name, meta);
    item.addEventListener("click", () => analyze({ set: set.name }));
    list.append(item);
  }
}

async function refreshPatterns() {
  const data = await api("/api/patterns");
  state.patterns = data.patterns;
  renderPatterns();
}

// ----------------------------------------------------------------- options

function applyOptions() {
  document.documentElement.dataset.theme = state.options.theme;
  $("opt-predefined").checked = state.options.predefined_checks;
  $("opt-lines").checked = state.options.line_numbers;
  $("opt-theme").value = state.options.theme;
  $("source").classList.toggle("hide-numbers", !state.options.line_numbers);
  $("checks").hidden = !state.options.predefined_checks;
}

async function refreshOptions() {
  state.options = await api("/api/options");
  applyOptions();
}

async function updateOptions(patch) {
  try {
    state.options = await postJSON("/api/options", patch);
    applyOptions();
    renderChecks();
  } catch (error) {
    setStatus(error.message, true);
  }
}

// -------------------------------------------------------------------- init

function wire() {
  $("open").addEventListener("click", async () => {
    const path = $("open-path").value.trim();
    if (!path) return;
    setStatus("opening…");
    try {
      const file = await postJSON("/api/files/open", { path });
      await refreshFiles();
      await selectFile(file.name);
      refreshHistory();
    } catch (error) {
      setStatus(error.message, true);
    }
  });

  $("upload").addEventListener("change", async event => {
    const file = event.target.files[0];
    if (!file) return;
    setStatus("uploading…");
    try {
      const source = await file.text();
      const added = await postJSON("/api/files", { name: file.name, source, origin: "uploaded" });
      await refreshFiles();
      await selectFile(added.name);
      refreshHistory();
    } catch (error) {
      setStatus(error.message, true);
    }
  });

  $("paste").addEventListener("click", async () => {
    const name = $("paste-name").value.trim();
    const source = $("paste-source").value;
    if (!name || !source) {
      setStatus("a pasted file needs a name and a body", true);
      return;
    }
    try {
      const added = await postJSON("/api/files", { name, source, origin: "pasted" });
      await refreshFiles();
      await selectFile(added.name);
      refreshHistory();
    } catch (error) {
      setStatus(error.message, true);
    }
  });

  $("run").addEventListener("click", runQuery);
  $("query-name").addEventListener("keydown", event => {
    if (event.key === "Enter") runQuery();
  });
  $("clear").addEventListener("click", () => {
    state.matches = [];
    state.index = -1;
    state.lastQuery = null;
    $("result-text").textContent = "";
    $("matches").innerHTML = "";
    $("count").textContent = "";
    updatePosition();
    setStatus("ready");
  });
  $("prev").addEventListener("click", () => stepMatch(-1));
  $("next").addEventListener("click", () => stepMatch(1));
  $("advisory-dismiss").addEventListener("click", () => {
    $("advisory-banner").hidden = true;
  });

  for (const button of $("views").querySelectorAll("button")) {
    button.addEventListener("click", () => {
      for (const other of $("views").querySelectorAll("button")) {
        other.classList.toggle("active", other === button);
      }
      state.view = button.dataset.view;
      if (state.lastQuery) analyze(state.lastQuery.spec, state.view);
    });
  }

  $("define-pattern").addEventListener("click", async () => {
    const name = $("pattern-name").value.trim();
    const pattern = $("pattern-pattern").value.trim();
    const title = $("pattern-title").value.trim();
    if (!name || !pattern) {
      setStatus("a pattern set needs a name and a pattern", true);
      return;
    }
    try {
      const data = await postJSON("/api/patterns", { name, pattern, title });
      $("result-text").textContent = data.text;
      await refreshPatterns();
      refreshHistory();
      setStatus("defined set " + name);
    } catch (error) {
      setStatus(error.message, true);
    }
  });

  $("load-patterns").addEventListener("click", async () => {
    const file = $("pattern-file").files[0];
    try {
      const text = file ? await file.text() : $("pattern-text").value;
      const data = await postJSON("/api/patterns/load", { text });
      await refreshPatterns();
      refreshHistory();
      setStatus("loaded " + data.loaded + " pattern line(s)");
    } catch (error) {
      setStatus(error.message, true);
    }
  });

  $("apply-op").addEventListener("click", async () => {
    const target = $("set-target").value.trim();
    const lhs = $("set-lhs").value.trim();
    const rhs = $("set-rhs").value.trim();
    if (!target || !lhs || !rhs) {
      setStatus("set operations need target, lhs and rhs", true);
      return;
    }
    try {
      const data = await postJSON("/api/patterns/apply", {
        target, lhs, rhs, op: $("set-op").value,
      });
      $("result-text").textContent = data.text;
      await refreshPatterns();
      refreshHistory();
      setStatus("applied " + $("set-op").value + " into " + target);
    } catch (error) {
      setStatus(error.message, true);
    }
  });

  $("opt-predefined").addEventListener("change", event => {
    updateOptions({ predefined_checks: event.target.checked });
  });
  $("opt-lines").addEventListener("change", event => {
    updateOptions({ line_numbers: event.target.checked });
  });
  $("opt-theme").addEventListener("change", event => {
    updateOptions({ theme: event.target.value });
  });
}

async function init() {
  wire();
  try {
    const docs = await api("/api/docs");
    $("doc-manual").href = docs.manual;
    $("doc-tutorial").href = docs.tutorial;
    $("doc-icobra").href = docs.icobra;
    const checks = await api("/api/checks");
    state.checks = checks.checks;
    await refreshOptions();
    renderChecks();
    await refreshFiles();
    await refreshPatterns();
    await refreshHistory();
    const current = state.files.find(file => file.current) || state.files[0];
    if (current) selectFile(current.name);
    setStatus("ready");
  } catch (error) {
    setStatus(error.message, true);
  }
}

init();
