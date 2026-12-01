import Link from "next/link";
import { notFound } from "next/navigation";
import { ArrowLeft } from "lucide-react";
import { Card, CardBody, CardHeader } from "@/components/ui/card";
import { Badge, PageHeader } from "@/components/ui/misc";
import { requireViewer } from "@/lib/auth";
import { createClient } from "@/lib/supabase/server";
import { getCourseByCode } from "@/lib/varsity/data";
import type { Attempt, Question } from "@/lib/varsity/types";
import { QuizForm } from "./quiz-form";

export const metadata = { title: "Course-end quiz" };

export default async function QuizPage({ params }: { params: Promise<{ code: string }> }) {
  const { code } = await params;
  const viewer = await requireViewer();
  const course = await getCourseByCode(code);
  if (!course) notFound();
  const supabase = await createClient();
  const [{ data: questions }, { data: attempts }] = await Promise.all([
    supabase.from("lms_questions").select("id, qtype, prompt, options, sort_order").eq("course_id", course.id).order("sort_order").returns<Question[]>(),
    supabase.from("lms_quiz_attempts").select("*").eq("user_id", viewer.id).eq("course_id", course.id).order("attempt_no", { ascending: false }).returns<Attempt[]>(),
  ]);
  const qs = questions ?? [];
  return (
    <>
      <Link href={`/varsity/courses/${course.code}`} className="mb-4 inline-flex items-center gap-1 text-sm text-fg-muted hover:text-fg"><ArrowLeft className="size-4" aria-hidden /> {course.code} {course.title}</Link>
      <PageHeader title="Course-end quiz" description={`Pass mark ${course.pass_mark}%. You can retake it. Questions are draft/demo and will be replaced by trainer-written ones.`} />
      <div className="grid gap-6 lg:grid-cols-[1fr_320px]">
        <div>{qs.length === 0 ? <Card><CardBody>This course has no quiz yet.</CardBody></Card> : <QuizForm courseId={course.id} questions={qs} passMark={course.pass_mark} />}</div>
        <Card>
          <CardHeader title="Attempt history" />
          <CardBody className="space-y-2 pt-3">
            {(attempts ?? []).length === 0 ? <p className="text-sm text-fg-muted">No attempts yet.</p> : (attempts ?? []).map((a) => (
              <div key={a.id} className="flex items-center justify-between rounded-xl bg-surface-muted px-3 py-2 text-sm">
                <span>Attempt {a.attempt_no} · {new Date(a.submitted_at).toLocaleDateString("en-NG", { dateStyle: "medium" })}</span>
                <span className="flex items-center gap-2 tabular-nums">{a.score_percent}% <Badge tone={a.passed ? "green" : "red"}>{a.passed ? "Passed" : "Not yet"}</Badge></span>
              </div>
            ))}
          </CardBody>
        </Card>
      </div>
    </>
  );
}
