// Network Varsity (MAXIMUS learning platform) — public catalogue pages.
// Reads the LMS seed data in src/lms and renders the Learn page sections and one page per course.
// Quiz questions and answer keys are never published here; graded work happens in the app.

import fs from "node:fs";
import path from "node:path";

export function loadLms(root) {
  const read = (f, fb) => {
    try { return JSON.parse(fs.readFileSync(path.join(root, "src/lms", f), "utf8")); } catch { return fb; }
  };
  const lms = {
    schools: read("schools.json", []).sort((a, b) => a.order - b.order),
    courses: read("courses.json", []),
    levels: read("levels.json", []),
    pathways: read("pathways.json", []),
    programme: read("twelve-week.json", { weeks: [] }),
    assessments: read("assessments.json", []),
    certificate: read("certificate-template.json", {}),
    rubric: read("rubric.json", {}),
  };
  lms.byCode = Object.fromEntries(lms.courses.map((c) => [c.code, c]));
  lms.schoolBySlug = Object.fromEntries(lms.schools.map((s, i) => [s.slug, { ...s, idx: i }]));
  lms.assessmentByCode = Object.fromEntries(lms.assessments.map((a) => [a.courseCode, a]));
  lms.lessonTotal = lms.courses.reduce((n, c) => n + (c.modules || []).reduce((m, mod) => m + (mod.lessons || []).length, 0), 0);
  return lms;
}

export const esc = (s) => String(s ?? "").replace(/[&<>"']/g, (c) => ({ "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;", "'": "&#39;" })[c]);
const clean = (s) => String(s ?? "").replace(/^DRAFT\s*\/\s*DEMO\s*(overview|note)?\s*:\s*/i, "").replace(/\.\.+/g, ".").trim();
export const courseFile = (code) => `course-${String(code).toLowerCase()}.html`;
const SCHOOL_ICON = { BF: "flag", FD: "laptop", DT: "layers", NM: "users", MF: "chart", LD: "compass", PD: "sprout", BE: "briefcase" };
const levelName = (lms, n) => (lms.levels.find((l) => l.level === n) || {}).name || `Level ${n}`;
const courseLink = (lms, code) => {
  const c = lms.byCode[code];
  return c ? `<a class="lms-code" href="${courseFile(code)}" title="${esc(c.title)}">${esc(code)}</a>` : `<span class="lms-code">${esc(code)}</span>`;
};

function badges(lms, c) {
  const out = [`<span class="lms-badge">${esc(levelName(lms, c.suggestedLevel))}</span>`];
  if (c.approvalPending) out.push(`<span class="lms-badge lms-badge--warn">Awaiting approval</span>`);
  else if (c.status === "draft") out.push(`<span class="lms-badge lms-badge--draft">Draft content</span>`);
  return out.join("");
}

/* ------------------------------------------------------------ Learn page sections */
export function renderLmsToken(lms, name, icon) {
  switch (name) {
    case "stats":
      return `<div class="lms-stats" data-stagger>
        <div><b>${lms.schools.length}</b><span>Schools</span></div>
        <div><b>${lms.courses.length}</b><span>Courses</span></div>
        <div><b>${lms.lessonTotal}</b><span>Lessons</span></div>
        <div><b>${(lms.programme.weeks || []).length}</b><span>Week starter programme</span></div>
      </div>`;

    case "schools":
      return `<div class="lms-schools" data-stagger>${lms.schools
        .map((s, i) => `<a class="lms-school sc-${i % 8}" href="#catalogue" data-school-jump="${esc(s.slug)}" data-cursor="Courses">
          <span class="lms-school__ic">${icon(SCHOOL_ICON[s.prefix] || "book")}</span>
          <span class="lms-school__n">${esc(s.prefix)}</span>
          <h3>${esc(s.name)}</h3>
          <p>${esc(s.purpose)}</p>
          <span class="lms-school__count">${s.courseCodes.length} courses ${icon("arrow")}</span>
        </a>`).join("")}</div>`;

    case "levels":
      return `<ol class="lms-levels" data-stagger>${lms.levels
        .map((l) => `<li><span class="lms-levels__n">${l.level}</span><div><h3>${esc(l.name)}</h3><p class="lms-levels__who">${esc(l.forWhom)}</p><p>${esc(l.capability)}</p><p class="lms-levels__next"><b>To move up:</b> ${esc(l.evidenceToProgress)}</p></div></li>`)
        .join("")}</ol>`;

    case "pathways":
      return `<div class="lms-paths">${lms.pathways
        .map((p, i) => `<details class="lms-path" data-smooth${i === 0 ? " open" : ""}>
          <summary><span class="lms-path__n">0${i + 1}</span><span class="lms-path__t">${esc(p.name)}</span><span class="dev-item__plus" aria-hidden="true">${icon("plus")}</span></summary>
          <div class="lms-path__body"><ol>${p.steps
            .map((st) => `<li><span class="lms-path__step">${st.order}</span><span>${esc(st.label)}</span><span class="lms-path__codes">${(st.courseCodes || []).map((c) => courseLink(lms, c)).join(" ")}</span></li>`)
            .join("")}</ol></div>
        </details>`).join("")}</div>`;

    case "weeks":
      return `<div class="lms-weeks" data-stagger>${(lms.programme.weeks || [])
        .map((w) => `<article class="lms-week"><p class="lms-week__n">Week ${w.week}</p><h3>${esc(w.theme)}</h3><p>${esc(w.coreLearningAndEvidence)}</p><p class="lms-week__codes">${(w.linkedCourseCodes || []).map((c) => courseLink(lms, c)).join(" ")}</p></article>`)
        .join("")}</div>`;

    case "catalogue": {
      const chips = [`<button type="button" class="lms-chip is-on" data-filter-school="">All schools</button>`]
        .concat(lms.schools.map((s) => `<button type="button" class="lms-chip" data-filter-school="${esc(s.slug)}">${esc(s.name)}</button>`)).join("");
      const levels = [`<option value="">All levels</option>`].concat(lms.levels.map((l) => `<option value="${l.level}">${l.level} · ${esc(l.name)}</option>`)).join("");
      const cards = lms.courses.map((c) => {
        const s = lms.schoolBySlug[c.schoolSlug] || { idx: 0, name: "" };
        const lessons = (c.modules || []).reduce((n, m) => n + (m.lessons || []).length, 0);
        const hay = [c.code, c.title, s.name, ...(c.topics || [])].join(" ").toLowerCase();
        return `<a class="lms-course sc-${s.idx % 8}" href="${courseFile(c.code)}" data-course data-school="${esc(c.schoolSlug)}" data-level="${c.suggestedLevel}" data-q="${esc(hay)}">
          <span class="lms-course__top"><span class="lms-code">${esc(c.code)}</span>${badges(lms, c)}</span>
          <h3>${esc(c.title)}</h3>
          <p>${esc((c.topics || []).slice(0, 4).join(" · "))}</p>
          <span class="lms-course__foot"><span>${lessons} lessons · ${esc(s.name)}</span>${icon("arrow-up-right")}</span>
        </a>`;
      }).join("");
      return `<div class="lms-filter" data-lms-filter>
          <div class="lms-filter__row">
            <label class="lms-search"><span class="sr-only">Search courses</span>${icon("search")}<input type="search" placeholder="Search 62 courses, e.g. pricing, Canva, coaching" data-filter-q autocomplete="off"></label>
            <label class="lms-select"><span class="sr-only">Filter by level</span><select data-filter-level>${levels}</select></label>
          </div>
          <div class="lms-chips" role="group" aria-label="Filter by school">${chips}</div>
          <p class="lms-count" aria-live="polite"><span data-filter-count>${lms.courses.length}</span> courses</p>
        </div>
        <div class="lms-grid" data-lms-grid>${cards}</div>
        <p class="lms-empty" data-lms-none hidden>No courses match. Try another word or clear the filters.</p>`;
    }
    default:
      return "";
  }
}

/* --------------------------------------------------------------------- Course page */
export function renderCoursePage(lms, c, icon, appUrl) {
  const s = lms.schoolBySlug[c.schoolSlug] || { idx: 0, name: "", slug: "" };
  const a = lms.assessmentByCode[c.code];
  const lessons = (c.modules || []).reduce((n, m) => n + (m.lessons || []).length, 0);
  const siblings = (s.courseCodes || []).map((code) => lms.byCode[code]).filter(Boolean);
  const i = siblings.findIndex((x) => x.code === c.code);
  const prev = siblings[i - 1], next = siblings[i + 1];
  const start = appUrl
    ? `<a class="btn btn--lime" href="${esc(appUrl)}" target="_blank" rel="noopener" data-magnetic><span>Start this course</span>${icon("arrow-up-right")}</a>`
    : `<a class="btn btn--lime" href="contact.html" data-magnetic><span>Ask to join this course</span>${icon("arrow")}</a>`;

  const approval = c.approvalPending
    ? `<div class="lms-alert" role="note">${icon("shield")}<div><b>Awaiting official approval.</b> ${esc(c.approvalNote || "This course covers company, product or compensation content that hasn't been approved yet.")}</div></div>`
    : "";

  const modules = (c.modules || []).map((m, mi) => `<details class="lms-module" data-smooth${mi === 0 ? " open" : ""}>
      <summary><span class="lms-module__n">${String(m.order).padStart(2, "0")}</span><span class="lms-module__t">${esc(String(m.title).replace(/^Module \d+:\s*/i, ""))}</span><span class="lms-module__c">${(m.lessons || []).length} lessons</span><span class="dev-item__plus" aria-hidden="true">${icon("plus")}</span></summary>
      <ol class="lms-lessons">${(m.lessons || []).map((l) => `<li>
        <span class="lms-lessons__ic">${icon(l.video && l.video.url ? "mic" : "book")}</span>
        <div><b>${esc(l.title)}</b>${(l.objectives || []).length ? `<p>${esc(clean(l.objectives[0]))}</p>` : ""}</div>
        <span class="lms-lessons__v">${l.video && l.video.url ? "Video" : "Video coming soon"}</span>
      </li>`).join("")}</ol>
    </details>`).join("");

  const assess = a ? `<div class="lms-assess" data-stagger>
      <div><span>${icon("check")}</span><h4>Knowledge check</h4><p>${(a.courseEndQuiz?.questions || []).length} questions · pass mark ${a.courseEndQuiz?.passMarkPercent ?? 80}%${a.courseEndQuiz?.retakesAllowed ? " · retakes allowed" : ""}</p></div>
      <div><span>${icon("message")}</span><h4>Short response</h4><p>${esc(clean(a.shortResponse?.prompt || "A short written answer, reviewed by a trainer."))}</p></div>
      <div><span>${icon("eye")}</span><h4>Reflection</h4><p>${esc(clean(a.reflection?.prompt || "Reflect on what you learned and how you'll use it."))}</p></div>
      <div><span>${icon("briefcase")}</span><h4>Practical task</h4><p>${esc(clean(c.evidenceOfLearning || a.practicalAssignment?.instructions || ""))}</p></div>
    </div>` : "";

  const cert = lms.certificate || {};
  return `
<section class="phero lms-hero sc-${s.idx % 8}" aria-labelledby="ph-h">
  <div class="phero__mark" aria-hidden="true">{{logo:mark:mono}}</div>
  <div class="wrap phero__inner">
    <p class="phero__crumb" data-phero-in><a href="learn.html">Learn</a><i></i><a href="learn.html#catalogue">${esc(s.name)}</a></p>
    <p class="lms-hero__code" data-phero-in><span class="lms-code lms-code--lg">${esc(c.code)}</span>${badges(lms, c)}</p>
    <h1 id="ph-h" class="phero__title lms-hero__title" data-phero-title>${esc(c.title)}</h1>
    <div class="phero__foot">
      <p class="lead" data-phero-in>${esc(clean(c.overview))}</p>
    </div>
    <ul class="lms-facts" data-phero-in>
      <li>${icon("layers")}<span><b>${(c.modules || []).length}</b> modules</span></li>
      <li>${icon("book")}<span><b>${lessons}</b> lessons</span></li>
      <li>${icon("clock")}<span>${esc(String(c.estimatedDurationLabel || "Self-paced").replace(/^Estimate:\s*/i, "").replace(/\s*\(demo estimate\)/i, ""))}</span></li>
      <li>${icon("ladder")}<span>Level ${c.suggestedLevel}: ${esc(levelName(lms, c.suggestedLevel))}</span></li>
    </ul>
    <div class="btn-row mt-m" data-phero-in>${start}<a class="btn btn--ghost" href="learn.html#catalogue" data-magnetic><span>All courses</span>${icon("arrow-up-right")}</a></div>
  </div>
</section>

<section class="section" aria-labelledby="learn-h">
  <div class="wrap">
    ${approval}
    <div class="grid-2" style="align-items:start">
      <div>
        <p class="eyebrow">What you'll learn</p>
        <h2 id="learn-h" class="h2" data-split>By the end of this course.</h2>
        <ul class="feature__list" data-stagger>${(c.learningOutcomes || []).map((o) => `<li>${icon("check")} ${esc(clean(o))}</li>`).join("")}</ul>
      </div>
      <div>
        <p class="eyebrow">Topics</p>
        <div class="chip-row" data-stagger>${(c.topics || []).map((t) => `<span class="chip">${icon("spark")} ${esc(t.charAt(0).toUpperCase() + t.slice(1))}</span>`).join("")}</div>
        <div class="flow-sum mt-m" data-fade><span style="display:block;font-size:.72rem;letter-spacing:.2em;text-transform:uppercase;opacity:.7;margin-bottom:8px">How you show you've learned it</span>${esc(clean(c.evidenceOfLearning))}</div>
      </div>
    </div>
  </div>
</section>

<section class="section mist" aria-labelledby="mods-h">
  <div class="wrap">
    <div class="sec-head sec-head--split">
      <div><p class="eyebrow">Course content</p><h2 id="mods-h" class="h2" data-split>${(c.modules || []).length} modules, ${lessons} lessons.</h2></div>
      <p class="simple" data-fade>Each lesson has notes, a short practice task and (soon) a video. You work through them in the MAXIMUS app at your own pace.</p>
    </div>
    <div class="lms-modules">${modules}</div>
  </div>
</section>

<section class="section dark" aria-labelledby="as-h">
  <div class="wrap">
    <div class="sec-head sec-head--split">
      <div><p class="eyebrow">How you're assessed</p><h2 id="as-h" class="h2" data-split>Four ways to show <span class="hl-g">you've got it.</span></h2></div>
      <p class="simple" data-fade>The knowledge check is marked automatically. A trainer reviews your written work and practical task.</p>
    </div>
    ${assess}
    <div class="lms-cert mt-m" data-fade>${icon("trophy")}<div><h3 class="h4">Certificate of completion</h3><p>${esc(cert.eligibility || "Issued when you complete the required lessons and assessments.")}</p><p class="lms-cert__small">${esc(cert.disclaimer || "")}</p></div></div>
  </div>
</section>

<section class="section section--tight" aria-label="More in this school">
  <div class="wrap">
    <div class="lms-pn">
      ${prev ? `<a href="${courseFile(prev.code)}" class="lms-pn__a">${icon("arrow")}<span><small>Previous in ${esc(s.name)}</small>${esc(prev.code)} · ${esc(prev.title)}</span></a>` : "<span></span>"}
      ${next ? `<a href="${courseFile(next.code)}" class="lms-pn__a lms-pn__a--next"><span><small>Next in ${esc(s.name)}</small>${esc(next.code)} · ${esc(next.title)}</span>${icon("arrow")}</a>` : "<span></span>"}
    </div>
  </div>
</section>

<section class="cta" aria-labelledby="cta-h">
  <div class="cta__bg" aria-hidden="true"></div>
  <div class="cta__rings" aria-hidden="true"><span></span><span></span><span></span></div>
  <div class="wrap">
    <div class="cta__mark">{{logo:mark:mono}}</div>
    <h2 id="cta-h" class="cta__title">Ready to <span class="accent">start?</span></h2>
    <p>Courses run inside the MAXIMUS app, where your progress, assessments and certificate are saved.</p>
    <div class="btn-row">${start}</div>
  </div>
</section>`;
}
