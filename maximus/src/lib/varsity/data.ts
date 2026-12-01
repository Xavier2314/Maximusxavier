import "server-only";
import { createClient } from "@/lib/supabase/server";
import type { Course, CourseStatus, Lesson, School } from "./types";

export async function getSchools() {
  const supabase = await createClient();
  const { data } = await supabase.from("lms_schools").select("*").order("sort_order").returns<School[]>();
  return data ?? [];
}

export async function getCourseByCode(code: string) {
  const supabase = await createClient();
  const { data } = await supabase.from("lms_courses").select("*").eq("code", code.toUpperCase()).maybeSingle<Course>();
  return data;
}

/** Per-course completion state for one learner, from the database rule (lms_course_status). */
export async function getCourseStatus(courseId: string): Promise<CourseStatus | null> {
  const supabase = await createClient();
  const { data } = await supabase.rpc("lms_course_status", { p_course: courseId });
  const row = Array.isArray(data) ? data[0] : data;
  return (row as CourseStatus | null) ?? null;
}

export async function getLessons(courseId: string) {
  const supabase = await createClient();
  const { data } = await supabase.from("lms_lessons").select("*").eq("course_id", courseId).order("sort_order").returns<Lesson[]>();
  return data ?? [];
}
