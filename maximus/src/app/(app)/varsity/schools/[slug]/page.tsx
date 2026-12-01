import Link from "next/link";
import { notFound } from "next/navigation";
import { ArrowLeft } from "lucide-react";
import { DemoBadge } from "@/components/varsity/video-placeholder";
import { Badge, EmptyState, PageHeader, Progress } from "@/components/ui/misc";
import { requireViewer } from "@/lib/auth";
import { createClient } from "@/lib/supabase/server";
import { LEVEL_NAMES, type Course, type Lesson, type School } from "@/lib/varsity/types";
import { percent } from "@/lib/varsity/progress";

export const metadata = { title: "School" };

export default async function SchoolPage({ params, searchParams }: { params: Promise<{ slug: string }>; searchParams: Promise<{ q?: string; level?: string }> }) {
  const [{ slug }, { q = "", level = "" }] = await Promise.all([params, searchParams]);
  const viewer = await requireViewer();
  const supabase = await createClient();
  const { data: school } = await supabase.from("lms_schools").select("*").eq("slug", slug).maybeSingle<School>();
  if (!school) notFound();
  const [{ data: courses }, { data: lessons }, { data: enr }, { data: reviews }] = await Promise.all([
    supabase.from("lms_courses").select("*").eq("school_id", school.id).order("sort_order").returns<Course[]>(),
    supabase.from("lms_lessons").select("id, course_id, required").returns<Pick<Lesson, "id" | "course_id" | "required">[]>(),
    supabase.from("lms_enrollments").select("course_id").eq("user_id", viewer.id),
    supabase.from("lms_lesson_reviews").select("lesson_id").eq("user_id", viewer.id),
  ]);
  const enrolled = new Set((enr ?? []).map((e) => e.course_id as string));
  const reviewed = new Set((reviews ?? []).map((r) => r.lesson_id as string));
  const needle = q.trim().toLowerCase();
  const list = (courses ?? []).filter((c) =>
    (!needle || `${c.code} ${c.title} ${c.topics.join(" ")}`.toLowerCase().includes(needle)) && (!/^[0-4]$/.test(level) || c.suggested_level === Number(level)));

  return (
    <>
      <Link href="/varsity" className="mb-4 inline-flex items-center gap-1 text-sm text-fg-muted hover:text-fg"><ArrowLeft className="size-4" aria-hidden /> Network Varsity</Link>
      <PageHeader title={school.name} description={school.purpose} />
      <form className="mb-6 flex flex-wrap gap-3" role="search">
        <input name="q" defaultValue={q} placeholder="Search courses or topics" aria-label="Search courses" className="h-11 min-w-0 flex-1 rounded-full border border-border bg-surface px-5 text-[15px] sm:max-w-sm" />
        <select name="level" defaultValue={level} aria-label="Filter by level" className="h-11 rounded-full border border-border bg-surface px-4 text-[15px]">
          <option value="">All levels</option>
          {LEVEL_NAMES.map((n, i) => <option key={n} value={i}>Level {i}: {n}</option>)}
        </select>
        <button className="h-11 rounded-full bg-primary px-5 text-[15px] font-semibold text-primary-fg">Filter</button>
      </form>
      {list.length === 0 ? <EmptyState art="tasks" title="No courses match" description="Try a different search or level." /> : (
        <ul className="grid gap-4 sm:grid-cols-2 lg:grid-cols-3">
          {list.map((c) => {
            const req = (lessons ?? []).filter((l) => l.course_id === c.id && l.required);
            const done = req.filter((l) => reviewed.has(l.id)).length;
            return (
              <li key={c.id}>
                <Link href={`/varsity/courses/${c.code}`} className="card flex h-full flex-col p-5 transition-shadow hover:shadow-md">
                  <div className="flex items-center justify-between gap-2"><span className="text-xs font-semibold text-primary">{c.code}</span>{c.content_label === "demo" && <DemoBadge label="Demo" />}</div>
                  <h2 className="mt-2 font-semibold leading-snug">{c.title}</h2>
                  <p className="mt-1 line-clamp-2 flex-1 text-sm text-fg-muted">{c.topics.join("; ")}</p>
                  <p className="mt-3 text-xs text-fg-subtle">{req.length} lessons · {c.estimated_label}</p>
                  <div className="mt-2 flex flex-wrap gap-1.5">
                    {c.suggested_level != null && <Badge tone="neutral">Level {c.suggested_level}{c.level_is_assumption ? " (suggested)" : ""}</Badge>}
                    {c.approval_pending && <Badge tone="amber">Awaiting approval</Badge>}
                    {enrolled.has(c.id) && <Badge tone="green">Enrolled</Badge>}
                  </div>
                  {enrolled.has(c.id) && <Progress value={percent(done, req.length)} tone="green" className="mt-3" label={`${c.code} progress`} />}
                </Link>
              </li>
            );
          })}
        </ul>
      )}
    </>
  );
}
