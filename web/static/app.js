// SPDX-License-Identifier: Apache-2.0
"use strict";

const statusEl = document.getElementById("status");
const listEl = document.getElementById("list");
const countEl = document.getElementById("count");
const sourceEl = document.getElementById("source");
const pathEl = document.getElementById("path");
const languageEl = document.getElementById("language");
const modeEl = document.getElementById("mode");

function setStatus(text, isError) {
  statusEl.textContent = text;
  statusEl.style.color = isError ? "#fca5a5" : "";
}

async function postReview(language, mode, source, path) {
  setStatus("reviewing…");
  const body = { language, mode, source, path: path || null };
  const response = await fetch("/api/review", {
    method: "POST",
    headers: { "content-type": "application/json" },
    body: JSON.stringify(body),
  });
  const data = await response.json().catch(() => ({}));
  if (!response.ok || data.error) {
    setStatus((data.error || ("HTTP " + response.status)), true);
    render([]);
    return;
  }
  setStatus("ok");
  render(data.findings || []);
}

function render(findings) {
  listEl.innerHTML = "";
  countEl.textContent = findings.length ? "(" + findings.length + ")" : "";
  if (findings.length === 0) {
    const li = document.createElement("li");
    li.textContent = "No findings.";
    listEl.appendChild(li);
    return;
  }
  for (const f of findings) {
    const li = document.createElement("li");
    const badge = document.createElement("span");
    const category = f.category || "other";
    badge.className = "badge " + category;
    badge.textContent = category;
    const line = document.createElement("span");
    line.className = "finding-line";
    line.textContent = "line " + (f.line + 1) + (f.rule ? " · " + f.rule : "");
    const message = document.createTextNode(" " + (f.message || ""));
    li.appendChild(badge);
    li.appendChild(line);
    li.appendChild(message);
    listEl.appendChild(li);
  }
}

document.getElementById("review").addEventListener("click", () => {
  let source = sourceEl.value;
  const path = pathEl.value.trim();
  if (path) {
    // Prefer the loaded file path; the source box is a fallback.
  }
  if (!source && path) {
    source = "@file:" + path;
  }
  postReview(languageEl.value, modeEl.value, source, path);
});

document.getElementById("load").addEventListener("click", async () => {
  const path = pathEl.value.trim();
  if (!path) return;
  setStatus("loading…");
  const response = await fetch("/api/load?path=" + encodeURIComponent(path));
  const data = await response.json().catch(() => ({}));
  if (!response.ok || data.error) {
    setStatus((data.error || ("HTTP " + response.status)), true);
    return;
  }
  sourceEl.value = data.source;
  languageEl.value = data.language || "c";
  setStatus("loaded " + path);
});