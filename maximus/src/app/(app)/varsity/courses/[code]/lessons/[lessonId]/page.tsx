import Link from "next/link";
import { notFound } from "next/navigation";
import { ArrowLeft, ArrowRight, CircleCheck, Clock, ExternalLink, PlayCircle } from "lucide-react";
import { DemoBadge, VideoPlaceholder } from "@/components/varsity/video-placeholder";
import { buttonClass } from "@/components/ui/button";
import { Card, CardBody } from "@/components/ui/card";
import { Progress } from "@/components/ui/misc";
import { requireViewer } from "@/lib/auth";
import { createClient } from "@/lib/supabase/server";
import { getCourseByCode, getLessons } from "@/lib/varsity/data";
import { percent } from "@/lib/varsity/progress";
import { lessonMedia } from "@/lib/varsity/video";
import { cn } from "@/lib/utils";
import { ReviewButton } from "./review-button";

export const metadata = { title: "Lesson" };

export default async function LessonPage({ params }: { params: Promise<{ code: string; lessonId: string }> }) {
  const { code, lessonId } = await params;
  const viewer = await requireViewer();
  const course = await getCourseByCode(code);
  if (!course) notFound();
  const supabase = await createClient();
  const [lessons, { data: reviews }] = await Promise.all([getLessons(course.id), supabase.from("lms_lesson_reviews").select("lesson_id").eq("user_id", viewer.id)]);
  const i = lessons.findIndex((l) => l.id === lessonId);
  if (i < 0) notFound();
  const lesson = lessons[i];
  const prev = lessons[i - 1], next = lessons[i + 1];
  const reviewed = new Set((reviews ?? []).map((r) => r.lesson_id as string));
  const req = lessons.filter((l) => l.required);
  const pct = percent(req.filter((l) => reviewed.has(l.id)).length, req.length);
  const media = lessonMedia(lesson);
  const href = (id: string) => `/varsity/courses/${course.code}/lessons/${id}`;

  return (
    <>
      <Link href={`/varsity/courses/${course.code}`} className="mb-4 inline-flex items-center gap-1 text-sm text-fg-muted hover:text-fg"><ArrowLeft className="size-4" aria-hidden /> {course.code} {course.title}</Link>
      <div className="grid gap-6 lg:grid-cols-[1fr_320px]">
        <Card className="overflow-hidden">
          {media.kind === "placeholder" ? <VideoPlaceholder title={lesson.title} /> : (
            <div className="aspect-video bg-black">
              {media.kind === "iframe" ? <iframe src={media.src} title={lesson.title} className="size-full" allow="encrypted-media; picture-in-picture; fullscreen" loading="lazy" /> : <video src={media.src} controls className="size-full" preload="metadata" />}
            </div>
          )}
          <CardBody className="sm:p-8">
            <p className="text-xs font-medium text-primary">{course.code} · Lesson {i + 1} of {lessons.length}</p>
            <h1 className="mt-1 text-2xl font-semibold tracking-tight">{lesson.title}</h1>
            <div className="mt-2 flex flex-wrap items-center gap-3 text-sm text-fg-subtle">
              {lesson.estimated_minutes && <span className="flex items-center gap-1"><Clock className="size-3.5" aria-hidden /> {lesson.estimated_minutes} min</span>}
              {lesson.content_label === "demo" && <DemoBadge label="Draft / demo notes" />}
            </div>
            {lesson.objectives.length > 0 && <section className="mt-6"><h2 className="text-sm font-semibold">Objectives</h2><ul className="mt-1 list-disc space-y-1 pl-5 text-[15px]">{lesson.objectives.map((o) => <li key={o}>{o}</li>)}</ul></section>}
            <section className="mt-6"><h2 className="text-sm font-semibold">Notes</h2><p className="mt-1 whitespace-pre-line text-[15px] leading-relaxed text-fg-muted">{lesson.notes ?? "No notes yet."}</p></section>
            {lesson.practice_prompt && <section className="mt-6 rounded-2xl bg-surface-muted p-4"><h2 className="text-sm font-semibold">Practice</h2><p className="mt-1 text-[15px]">{lesson.practice_prompt}</p><Link href={`/varsity/courses/${course.code}/work`} className="mt-2 inline-block text-sm font-medium text-primary hover:underline">Go to assignments</Link></section>}
            {lesson.resource_url && <a href={lesson.resource_url} target="_blank" rel="noreferrer" className="mt-6 inline-flex items-center gap-1.5 text-sm font-medium text-primary hover:underline"><ExternalLink className="size-4" aria-hidden /> Resources</a>}
            <div className="mt-8 flex flex-wrap items-center gap-3 border-t border-border pt-6">
              <ReviewButton lessonId={lesson.id} done={reviewed.has(lesson.id)} nextHref={next ? href(next.id) : `/varsity/courses/${course.code}`} />
              {prev && <Link href={href(prev.id)} className={buttonClass("ghost", "md")}><ArrowLeft className="size-4" aria-hidden /> Previous</Link>}
              {next && <Link href={href(next.id)} className={buttonClass("ghost", "md")}>Next <ArrowRight className="size-4" aria-hidden /></Link>}
            </div>
            <p className="mt-3 text-xs text-fg-subtle">Marking a lesson reviewed means you read it. It does not mean a video was watched.</p>
          </CardBody>
        </Card>
        <aside>
          <Card>
            <CardBody><p className="font-semibold">{course.title}</p><div className="mt-3"><div className="mb-1 flex justify-between text-xs text-fg-subtle"><span>Reviewed</span><span>{pct}%</span></div><Progress value={pct} tone="green" label="Lessons reviewed" /></div></CardBody>
            <ol className="border-t border-border p-2">
              {lessons.map((l, n) => (
                <li key={l.id}>
                  <Link href={href(l.id)} aria-current={l.id === lesson.id ? "step" : undefined} className={cn("flex items-center gap-3 rounded-xl px-3 py-2.5 text-sm", l.id === lesson.id ? "bg-primary-soft font-medium text-primary" : "hover:bg-surface-muted")}>
                    {reviewed.has(l.id) ? <CircleCheck className="size-4 shrink-0 text-success" aria-label="Reviewed" /> : <PlayCircle className="size-4 shrink-0 text-fg-subtle" aria-hidden />}
                    <span className="flex-1">{n + 1}. {l.title}</span>
                  </Link>
                </li>
              ))}
            </ol>
          </Card>
        </aside>
      </div>
    </>
  );
}
