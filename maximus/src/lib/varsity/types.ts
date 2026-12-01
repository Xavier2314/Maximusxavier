export type School = { id: string; slug: string; prefix: string; name: string; purpose: string | null; sort_order: number };
export type Course = {
  id: string; code: string; school_id: string; title: string; overview: string | null; topics: string[]; evidence: string | null;
  suggested_level: number | null; level_is_assumption: boolean; estimated_label: string | null; status: string; content_label: "demo" | "approved";
  approval_pending: boolean; approval_note: string | null; pass_mark: number; prerequisite_codes: string[];
};
export type Module = { id: string; course_id: string; title: string; sort_order: number };
export type Lesson = {
  id: string; course_id: string; module_id: string | null; title: string; objectives: string[]; notes: string | null; practice_prompt: string | null;
  required: boolean; video_status: "coming_soon" | "available"; video_provider: "youtube" | "vimeo" | "direct" | null; video_url: string | null;
  resource_url: string | null; estimated_minutes: number | null; content_label: string; sort_order: number;
};
export type Question = { id: string; qtype: "multiple_choice" | "true_false" | "scenario"; prompt: string; options: { id: string; text: string }[] | null; sort_order: number };
export type Assignment = { id: string; course_id: string; kind: "short_response" | "reflection" | "practical"; title: string; instructions: string; required: boolean; sort_order: number };
export type Submission = { id: string; assignment_id: string; attempt_no: number; body: string; status: "submitted" | "approved" | "needs_revision"; rubric: Record<string, string> | null; feedback: string | null; submitted_at: string };
export type Attempt = { id: string; course_id: string; attempt_no: number; score_percent: number; pass_mark: number; passed: boolean; submitted_at: string; feedback: { question_id: string; correct: boolean; explanation: string | null }[] };
export type CourseStatus = { required_lessons: number; reviewed_lessons: number; best_quiz: number | null; quiz_passed: boolean; required_assignments: number; approved_assignments: number; complete: boolean };

export const LEVEL_NAMES = ["Orientation & Readiness", "Foundation", "Practitioner", "Advanced Builder", "Leadership & Facilitation"] as const;
export const RUBRIC_CRITERIA = [
  { key: "understanding", label: "Understanding" },
  { key: "practical_execution", label: "Practical execution" },
  { key: "professionalism", label: "Professionalism" },
  { key: "reflection", label: "Reflection" },
] as const;
export const PROFICIENCY = ["Beginning", "Developing", "Competent", "Strong"] as const;
