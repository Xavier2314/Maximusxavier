/** Pure rules, mirrored in SQL (lms_submit_quiz / lms_course_status). Used for display only; the database is the authority. */
export const DEFAULT_PASS_MARK = 80;

export function percent(done: number, total: number): number {
  return total > 0 ? Math.round((done / total) * 100) : 0;
}

export function passed(scorePercent: number, passMark = DEFAULT_PASS_MARK): boolean {
  return scorePercent >= passMark;
}

export function stateLabel(s: { complete: boolean; reviewed_lessons: number; required_lessons: number; quiz_passed: boolean; required_assignments: number; approved_assignments: number }, enrolled: boolean): string {
  if (s.complete) return "Completed";
  if (!enrolled && s.reviewed_lessons === 0) return "Not started";
  if (s.reviewed_lessons >= s.required_lessons && s.quiz_passed && s.approved_assignments < s.required_assignments) return "Awaiting review";
  return "In progress";
}
