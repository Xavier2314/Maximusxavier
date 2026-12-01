import Link from "next/link";
import { notFound } from "next/navigation";
import { ArrowLeft, CircleCheck, PlayCircle } from "lucide-react";
import { DemoBadge } from "@/components/varsity/video-placeholder";
import { buttonClass } from "@/components/ui/button";
import { Card, CardBody, CardHeader } from "@/components/ui/card";
import { Badge, Progress } from "@/components/ui/misc";
import { requireViewer } from "@/lib/auth";
import { createClient } from "@/lib/supabase/server";
import { getCourseByCode, getCourseStatus, getLessons } from "@/lib/varsity/data";
import { LEVEL_NAMES, type Module } from "@/lib/varsity/types";
import { percent, stateLabel } from "@/lib/varsity/progress";
import { CertificateButton, EnrollButton } from "./course-actions";

export async function generateMetadata({ params }: { params: Promise<{ code: string }> }) {
  return { title: (await params).code.toUpperCase() };
}

export default async function CoursePage({ params }: { params: Promise<{ code: string }> }) {
  const { code } = await params;
  const viewer = await requireViewer();
  const course = await getCourseByCode(code);
  if (!course) notFound();
  const supabase = await createClient();
  const [lessons, status, { data: modules }, { data: enr }, { data: reviews }, { data: cert }] = await Promise.all([
    getLessons(course.id), getCourseStatus(course.id),
    supabase.from("lms_modules").select("*").eq("course_id", course.id).order("sort_order").returns<Module[]>(),
    supabase.from("lms_enrollments").select("course_id").eq("user_id", viewer.id).eq("course_id", course.id).maybeSingle(),
    supabase.from("lms_lesson_reviews").select("lesson_id").eq("user_id", viewer.id),
    supabase.from("lms_certificates").select("identifier").eq("course_id", course.id).maybeSingle(),
  ]);
  const enrolled = !!enr;
  const reviewed = new Set((reviews ?? []).map((r) => r.lesson_id as string));
  const req = lessons.filter((l) => l.required);
  const done = req.filter((l) => reviewed.has(l.id)).length;
  const next = req.find((l) => !reviewed.has(l.id)) ?? lessons[0];

  return (
    <>
      <Link href="/varsity" className="mb-4 inline-flex items-center gap-1 text-sm text-fg-muted hover:text-fg"><ArrowLeft className="size-4" aria-hidden /> Network Varsity</Link>
      <div className="grid gap-6 lg:grid-cols-[1fr_340px]">
        <div className="space-y-6">
          <div>
            <p className="text-sm font-semibold text-primary">{course.code}</p>
            <h1 className="mt-1 text-[32px] leading-tight tracking-[-0.03em]">{course.title}</h1>
            <div className="mt-3 flex flex-wrap gap-2">
              {course.content_label === "demo" && <DemoBadge label="Draft / demo content" />}
              {course.suggested_level != null && <Badge>Level {course.suggested_level}: {LEVEL_NAMES[course.suggested_level]}{course.level_is_assumption ? " (suggested)" : ""}</Badge>}
              <Badge>{course.estimated_label}</Badge>
              <Badge>{lessons.length} lessons</Badge>
            </div>
            {course.approval_pending && <p className="mt-3 rounded-xl bg-warning-soft p-3 text-sm text-warning">{course.approval_note}</p>}
          </div>
          <Card>
            <CardHeader title="Learning outcomes" />
            <CardBody className="pt-3"><ul className="list-disc space-y-1.5 pl-5 text-[15px]">{course.topics.map((t) => <li key={t}>Understand and apply: {t}</li>)}</ul></CardBody>
          </Card>
          <Card>
            <CardHeader title="Modules and lessons" />
            <CardBody className="space-y-5 pt-3">
              {(modules ?? []).map((m) => {
                const ls = lessons.filter((l) => l.module_id === m.id);
                if (ls.length === 0) return null;
                return (
                  <section key={m.id}>
                    <h3 className="mb-1 text-sm font-semibold">{m.title}</h3>
                    <ol className="space-y-1">
                      {ls.map((l) => (
                        <li key={l.id}>
                          <Link href={`/varsity/courses/${course.code}/lessons/${l.id}`} className="flex items-center gap-3 rounded-xl px-3 py-2 text-sm hover:bg-surface-muted">
                            {reviewed.has(l.id) ? <CircleCheck className="size-4 shrink-0 text-success" aria-label="Reviewed" /> : <PlayCircle className="size-4 shrink-0 text-fg-subtle" aria-hidden />}
                            <span className="flex-1">{l.title}</span>
                            {l.video_status === "coming_soon" && <span className="text-xs text-fg-subtle">Video soon</span>}
                          </Link>
                        </li>
                      ))}
                    </ol>
                  </section>
                );
              })}
            </CardBody>
          </Card>
          <Card>
            <CardHeader title="Evidence of learning" description="Set in the curriculum." />
            <CardBody className="pt-3 text-[15px]">{course.evidence}</CardBody>
          </Card>
        </div>
        <aside className="space-y-4">
          <Card>
            <CardBody className="space-y-4">
              {status && <p className="text-sm font-medium">{stateLabel(status, enrolled)}</p>}
              <div><div className="mb-1 flex justify-between text-xs text-fg-subtle"><span>Lessons reviewed</span><span>{done} of {req.length}</span></div><Progress value={percent(done, req.length)} tone="green" label="Lessons reviewed" /></div>
              {!enrolled ? <EnrollButton courseId={course.id} /> : next && <Link href={`/varsity/courses/${course.code}/lessons/${next.id}`} className={buttonClass("primary", "md", "w-full")}>{done ? "Continue" : "Start"} learning</Link>}
              <dl className="space-y-2 border-t border-border pt-4 text-sm">
                <div className="flex justify-between"><dt className="text-fg-muted">Course-end quiz</dt><dd>{status?.best_quiz != null ? `Best ${status.best_quiz}% (pass ${course.pass_mark}%)` : `Pass mark ${course.pass_mark}%`}</dd></div>
                <div className="flex justify-between"><dt className="text-fg-muted">Required practical work</dt><dd>{status ? `${status.approved_assignments} of ${status.required_assignments} approved` : "-"}</dd></div>
                <div className="flex justify-between"><dt className="text-fg-muted">Prerequisites</dt><dd>{course.prerequisite_codes.length ? course.prerequisite_codes.join(", ") : "None set"}</dd></div>
              </dl>
              <div className="flex flex-col gap-2">
                <Link href={`/varsity/courses/${course.code}/quiz`} className={buttonClass("outline", "md")}>Course-end quiz</Link>
                <Link href={`/varsity/courses/${course.code}/work`} className={buttonClass("outline", "md")}>Assignments</Link>
                {status?.complete && <CertificateButton courseId={course.id} existing={cert?.identifier ?? null} />}
              </div>
            </CardBody>
          </Card>
          <p className="px-1 text-xs text-fg-subtle">A course completes only when every required lesson is reviewed, the quiz is passed and required practical work is approved. Opening a lesson is not completion.</p>
        </aside>
      </div>
    </>
  );
}
