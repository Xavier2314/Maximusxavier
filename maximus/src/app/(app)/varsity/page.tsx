import Link from "next/link";
import { ArrowRight, Award, CalendarDays, ClipboardList, GraduationCap } from "lucide-react";
import { DemoBadge } from "@/components/varsity/video-placeholder";
import { buttonClass } from "@/components/ui/button";
import { Card, CardBody, CardHeader } from "@/components/ui/card";
import { Badge, EmptyState, PageHeader, Progress, StatCard } from "@/components/ui/misc";
import { requireViewer } from "@/lib/auth";
import { createClient } from "@/lib/supabase/server";
import { LEVEL_NAMES, type Assignment, type Course, type Lesson, type School } from "@/lib/varsity/types";
import { percent } from "@/lib/varsity/progress";
import { PathwayPicker } from "./pathway-picker";

export const metadata = { title: "Network Varsity" };

export default async function VarsityHome() {
  const viewer = await requireViewer();
  const supabase = await createClient();
  const [{ data: schools }, { data: courses }, { data: enr }, { data: lessons }, { data: reviews }, { data: profile }, { data: pathways }, { data: subs }, { data: assignments }, { data: sessions }, { data: certs }] = await Promise.all([
    supabase.from("lms_schools").select("*").order("sort_order").returns<School[]>(),
    supabase.from("lms_courses").select("id, code, title, school_id, content_label").order("sort_order").returns<Pick<Course, "id" | "code" | "title" | "school_id" | "content_label">[]>(),
    supabase.from("lms_enrollments").select("course_id").eq("user_id", viewer.id),
    supabase.from("lms_lessons").select("id, course_id, title, required, sort_order").order("sort_order").returns<Pick<Lesson, "id" | "course_id" | "title" | "required" | "sort_order">[]>(),
    supabase.from("lms_lesson_reviews").select("lesson_id").eq("user_id", viewer.id),
    supabase.from("lms_learner_profiles").select("pathway_key, level").eq("user_id", viewer.id).maybeSingle(),
    supabase.from("lms_pathways").select("key, name").order("sort_order"),
    supabase.from("lms_submissions").select("assignment_id, status, attempt_no").eq("user_id", viewer.id),
    supabase.from("lms_assignments").select("id, course_id, title, kind, required").eq("required", true).returns<Pick<Assignment, "id" | "course_id" | "title" | "kind" | "required">[]>(),
    supabase.from("lms_sessions").select("id, title, starts_at, mode, is_demo").gte("starts_at", new Date().toISOString()).order("starts_at").limit(3),
    supabase.from("lms_certificates").select("id, identifier, is_demo, course_id"),
  ]);

  const enrolled = new Set((enr ?? []).map((e) => e.course_id as string));
  const reviewed = new Set((reviews ?? []).map((r) => r.lesson_id as string));
  const byCourse = (id: string) => (lessons ?? []).filter((l) => l.course_id === id && l.required);
  const mine = (courses ?? []).filter((c) => enrolled.has(c.id)).map((c) => {
    const ls = byCourse(c.id);
    const done = ls.filter((l) => reviewed.has(l.id)).length;
    const next = ls.find((l) => !reviewed.has(l.id));
    return { ...c, total: ls.length, done, pct: percent(done, ls.length), next };
  });
  const resume = mine.find((c) => c.next);
  const totalL = mine.reduce((a, c) => a + c.total, 0);
  const doneL = mine.reduce((a, c) => a + c.done, 0);
  const latestByAssignment = new Map<string, string>();
  for (const s of [...(subs ?? [])].sort((a, b) => a.attempt_no - b.attempt_no)) latestByAssignment.set(s.assignment_id as string, s.status as string);
  const pending = (assignments ?? []).filter((a) => enrolled.has(a.course_id) && latestByAssignment.get(a.id) !== "approved");
  const level = (profile?.level as number | undefined) ?? 0;
  const pathwayName = (pathways ?? []).find((p) => p.key === profile?.pathway_key)?.name;
  const courseOf = (id: string) => (courses ?? []).find((c) => c.id === id);

  return (
    <>
      <PageHeader eyebrow="Learn, Develop, Earn, Build, Lead" title="Network Varsity"
        description="Competency-based learning across eight schools. Your progress counts reviewed lessons, passed quizzes and approved practical work."
        action={<Link href="/varsity/foundation" className={buttonClass("outline", "md")}>12-week foundation</Link>} />

      <div className="mb-6 grid gap-4 sm:grid-cols-2 lg:grid-cols-4">
        <StatCard label="Level" value={`Level ${level}`} hint={LEVEL_NAMES[level]} />
        <StatCard label="Pathway" value={pathwayName ?? "Not chosen"} hint={<PathwayPicker pathways={(pathways ?? []) as { key: string; name: string }[]} current={profile?.pathway_key ?? null} />} />
        <StatCard label="Lessons reviewed" value={`${doneL} of ${totalL}`} hint={totalL ? `${percent(doneL, totalL)}% of your enrolled courses` : "Enrol in a course to start"} />
        <StatCard label="Certificates" value={(certs ?? []).length} hint={(certs ?? []).some((c) => c.is_demo) ? "Demonstration certificates" : undefined} />
      </div>

      <Card className="mb-6">
        <CardHeader title="Continue learning" />
        <CardBody>
          {resume && resume.next ? (
            <div className="flex flex-col gap-4 sm:flex-row sm:items-center sm:justify-between">
              <div className="min-w-0">
                <p className="text-xs font-medium text-primary">{resume.code}</p>
                <p className="font-medium">{resume.title}</p>
                <p className="text-sm text-fg-muted">Next lesson: {resume.next.title}</p>
                <Progress value={resume.pct} tone="green" className="mt-3 max-w-sm" label={`${resume.code} progress`} />
              </div>
              <Link href={`/varsity/courses/${resume.code}/lessons/${resume.next.id}`} className={buttonClass("primary", "md")}>Resume <ArrowRight className="size-4" aria-hidden /></Link>
            </div>
          ) : <EmptyState art="tasks" title="Nothing in progress" description="Pick a school below and enrol in a course." className="py-4" />}
        </CardBody>
      </Card>

      <div className="mb-8 grid gap-4 lg:grid-cols-3">
        <Card>
          <CardHeader title="Pending work" action={<ClipboardList className="size-5 text-fg-subtle" aria-hidden />} />
          <CardBody className="space-y-2 pt-3">
            {pending.length === 0 ? <p className="text-sm text-fg-muted">No required assignments waiting.</p> : pending.slice(0, 5).map((a) => {
              const c = courseOf(a.course_id);
              const st = latestByAssignment.get(a.id);
              return (
                <Link key={a.id} href={`/varsity/courses/${c?.code}/work`} className="flex items-center justify-between gap-2 rounded-xl px-3 py-2 text-sm hover:bg-surface-muted">
                  <span className="min-w-0 truncate">{c?.code} · {a.title}</span>
                  <Badge tone={st === "submitted" ? "amber" : st === "needs_revision" ? "red" : "neutral"}>{st === "submitted" ? "In review" : st === "needs_revision" ? "Revise" : "To do"}</Badge>
                </Link>
              );
            })}
          </CardBody>
        </Card>
        <Card>
          <CardHeader title="Upcoming sessions" action={<CalendarDays className="size-5 text-fg-subtle" aria-hidden />} />
          <CardBody className="space-y-2 pt-3">
            {(sessions ?? []).length === 0 ? <p className="text-sm text-fg-muted">No sessions scheduled.</p> : (sessions ?? []).map((s) => (
              <div key={s.id as string} className="rounded-xl px-3 py-2 text-sm">
                <p className="font-medium">{s.title as string}</p>
                <p className="text-fg-muted"><time dateTime={s.starts_at as string}>{new Date(s.starts_at as string).toLocaleString("en-NG", { dateStyle: "medium", timeStyle: "short" })}</time> · {s.mode === "online" ? "Online" : "In person"}</p>
              </div>
            ))}
            <Link href="/varsity/sessions" className="inline-block px-3 text-sm font-medium text-primary hover:underline">All sessions</Link>
          </CardBody>
        </Card>
        <Card>
          <CardHeader title="Results and certificates" action={<Award className="size-5 text-fg-subtle" aria-hidden />} />
          <CardBody className="pt-3 text-sm">
            <p className="text-fg-muted">Certificates appear only after a course meets every completion rule.</p>
            <Link href="/varsity/certificates" className="mt-2 inline-block font-medium text-primary hover:underline">View certificates</Link>
            <p className="mt-3 text-fg-muted">Announcements are on the <Link href="/announcements" className="text-primary hover:underline">Announcements</Link> page.</p>
          </CardBody>
        </Card>
      </div>

      <h2 className="mb-3 text-lg font-semibold tracking-tight">The eight schools</h2>
      <div className="grid gap-4 sm:grid-cols-2 lg:grid-cols-4">
        {(schools ?? []).map((s) => {
          const n = (courses ?? []).filter((c) => c.school_id === s.id).length;
          return (
            <Link key={s.id} href={`/varsity/schools/${s.slug}`} className="card group flex flex-col p-5 transition-shadow hover:shadow-md">
              <GraduationCap className="size-6 text-primary" aria-hidden />
              <h3 className="mt-3 font-semibold leading-snug">{s.name}</h3>
              <p className="mt-1 line-clamp-3 flex-1 text-sm text-fg-muted">{s.purpose}</p>
              <p className="mt-3 text-xs text-fg-subtle">{n} courses</p>
            </Link>
          );
        })}
      </div>
      {(courses ?? []).some((c) => c.content_label === "demo") && <p className="mt-6"><DemoBadge label="Draft / demo course content, to be replaced by approved material" /></p>}
    </>
  );
}
