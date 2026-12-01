"use server";

import { revalidatePath } from "next/cache";
import { z } from "zod";
import { createClient } from "@/lib/supabase/server";
import { PROFICIENCY, RUBRIC_CRITERIA } from "@/lib/varsity/types";

export type ActionResult = { ok: true; message?: string; data?: unknown } | { ok: false; error: string };
const uuid = z.string().uuid();
const refresh = () => revalidatePath("/varsity", "layout");

async function authed() {
  const supabase = await createClient();
  const { data: { user } } = await supabase.auth.getUser();
  return { supabase, user };
}

export async function enrollAction(courseId: string): Promise<ActionResult> {
  if (!uuid.safeParse(courseId).success) return { ok: false, error: "Invalid course." };
  const { supabase, user } = await authed();
  if (!user) return { ok: false, error: "Please sign in." };
  const { error } = await supabase.from("lms_enrollments").upsert({ user_id: user.id, course_id: courseId }, { onConflict: "user_id,course_id", ignoreDuplicates: true });
  if (error) return { ok: false, error: "Could not enrol you in this course." };
  refresh();
  return { ok: true };
}

/** "Reviewed" = the learner read the lesson and confirmed it. It does not claim a video was watched. */
export async function reviewLessonAction(lessonId: string, reviewed: boolean): Promise<ActionResult> {
  if (!uuid.safeParse(lessonId).success) return { ok: false, error: "Invalid lesson." };
  const { supabase, user } = await authed();
  if (!user) return { ok: false, error: "Please sign in." };
  const q = reviewed
    ? supabase.from("lms_lesson_reviews").upsert({ user_id: user.id, lesson_id: lessonId }, { onConflict: "user_id,lesson_id", ignoreDuplicates: true })
    : supabase.from("lms_lesson_reviews").delete().eq("user_id", user.id).eq("lesson_id", lessonId);
  const { error } = await q;
  if (error) return { ok: false, error: "Could not save your progress." };
  refresh();
  return { ok: true };
}

export async function submitQuizAction(courseId: string, answers: Record<string, string | boolean>): Promise<ActionResult> {
  if (!uuid.safeParse(courseId).success) return { ok: false, error: "Invalid course." };
  const clean: Record<string, string | boolean> = {};
  for (const [k, v] of Object.entries(answers ?? {})) {
    if (uuid.safeParse(k).success && (typeof v === "boolean" || (typeof v === "string" && v.length <= 4))) clean[k] = v;
  }
  const { supabase, user } = await authed();
  if (!user) return { ok: false, error: "Please sign in." };
  const { data, error } = await supabase.rpc("lms_submit_quiz", { p_course: courseId, p_answers: clean });
  if (error) return { ok: false, error: error.message.includes("no quiz") ? "This course has no quiz yet." : "Could not submit the quiz." };
  refresh();
  return { ok: true, data: Array.isArray(data) ? data[0] : data };
}

const workSchema = z.object({ assignmentId: uuid, body: z.string().trim().min(10, "Write at least a few sentences.").max(10000) });

export async function submitWorkAction(_prev: ActionResult | null, form: FormData): Promise<ActionResult> {
  const parsed = workSchema.safeParse({ assignmentId: form.get("assignmentId"), body: form.get("body") });
  if (!parsed.success) return { ok: false, error: parsed.error.issues[0]?.message ?? "Check your answer." };
  const { supabase, user } = await authed();
  if (!user) return { ok: false, error: "Please sign in." };
  const { data: last } = await supabase.from("lms_submissions").select("attempt_no, status").eq("assignment_id", parsed.data.assignmentId).eq("user_id", user.id).order("attempt_no", { ascending: false }).limit(1).maybeSingle();
  if (last && last.status === "submitted") return { ok: false, error: "Your last submission is still waiting for review." };
  if (last && last.status === "approved") return { ok: false, error: "This work is already approved." };
  const { error } = await supabase.from("lms_submissions").insert({ assignment_id: parsed.data.assignmentId, user_id: user.id, body: parsed.data.body, attempt_no: (last?.attempt_no ?? 0) + 1 });
  if (error) return { ok: false, error: "Could not save your submission." };
  refresh();
  return { ok: true, message: "Submitted. A reviewer will look at it. Submitting is not the same as passing." };
}

const reviewSchema = z.object({
  submissionId: uuid, status: z.enum(["approved", "needs_revision"]), feedback: z.string().trim().max(4000).default(""),
});

export async function reviewSubmissionAction(_prev: ActionResult | null, form: FormData): Promise<ActionResult> {
  const parsed = reviewSchema.safeParse({ submissionId: form.get("submissionId"), status: form.get("status"), feedback: form.get("feedback") ?? "" });
  if (!parsed.success) return { ok: false, error: "Check the form." };
  const rubric: Record<string, string> = {};
  for (const c of RUBRIC_CRITERIA) {
    const v = String(form.get(c.key) ?? "");
    if (!(PROFICIENCY as readonly string[]).includes(v)) return { ok: false, error: `Rate ${c.label}.` };
    rubric[c.key] = v;
  }
  const { supabase, user } = await authed();
  if (!user) return { ok: false, error: "Please sign in." };
  const { error } = await supabase.rpc("lms_review_submission", { p_submission: parsed.data.submissionId, p_status: parsed.data.status, p_rubric: rubric, p_feedback: parsed.data.feedback });
  if (error) return { ok: false, error: "You cannot review this submission." };
  refresh();
  return { ok: true, message: "Review saved." };
}

export async function issueCertificateAction(courseId: string): Promise<ActionResult> {
  if (!uuid.safeParse(courseId).success) return { ok: false, error: "Invalid course." };
  const { supabase, user } = await authed();
  if (!user) return { ok: false, error: "Please sign in." };
  const { data, error } = await supabase.rpc("lms_issue_certificate", { p_course: courseId });
  if (error) return { ok: false, error: "This course is not complete yet." };
  refresh();
  return { ok: true, data };
}

export async function sessionRegisterAction(sessionId: string, register: boolean): Promise<ActionResult> {
  if (!uuid.safeParse(sessionId).success) return { ok: false, error: "Invalid session." };
  const { supabase, user } = await authed();
  if (!user) return { ok: false, error: "Please sign in." };
  const q = register
    ? supabase.from("lms_session_attendance").upsert({ session_id: sessionId, user_id: user.id, status: "registered" }, { onConflict: "session_id,user_id", ignoreDuplicates: true })
    : supabase.from("lms_session_attendance").delete().eq("session_id", sessionId).eq("user_id", user.id).eq("status", "registered");
  const { error } = await q;
  if (error) return { ok: false, error: "Could not update your registration." };
  refresh();
  return { ok: true };
}

const weekSchema = z.object({ week: z.coerce.number().int().min(1).max(12), evidence: z.string().trim().min(5, "Add a line of evidence.").max(4000) });

export async function completeWeekAction(_prev: ActionResult | null, form: FormData): Promise<ActionResult> {
  const parsed = weekSchema.safeParse({ week: form.get("week"), evidence: form.get("evidence") });
  if (!parsed.success) return { ok: false, error: parsed.error.issues[0]?.message ?? "Check your answer." };
  const { supabase, user } = await authed();
  if (!user) return { ok: false, error: "Please sign in." };
  const { error } = await supabase.from("lms_week_progress").upsert({ user_id: user.id, week: parsed.data.week, evidence: parsed.data.evidence }, { onConflict: "user_id,week" });
  if (error) return { ok: false, error: "Could not save this week." };
  refresh();
  return { ok: true, message: "Week recorded." };
}

export async function setPathwayAction(key: string): Promise<ActionResult> {
  if (!/^[a-z_]{3,40}$/.test(key)) return { ok: false, error: "Invalid pathway." };
  const { supabase, user } = await authed();
  if (!user) return { ok: false, error: "Please sign in." };
  const { data: existing } = await supabase.from("lms_learner_profiles").select("user_id").eq("user_id", user.id).maybeSingle();
  const { error } = existing
    ? await supabase.from("lms_learner_profiles").update({ pathway_key: key }).eq("user_id", user.id)
    : await supabase.from("lms_learner_profiles").insert({ user_id: user.id, pathway_key: key, level: 0 });
  if (error) return { ok: false, error: "Could not save your pathway." };
  refresh();
  return { ok: true };
}
