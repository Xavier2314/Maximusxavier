import Link from "next/link";
import { notFound } from "next/navigation";
import { ArrowLeft } from "lucide-react";
import { Card, CardBody, CardHeader } from "@/components/ui/card";
import { Badge, PageHeader } from "@/components/ui/misc";
import { requireViewer } from "@/lib/auth";
import { createClient } from "@/lib/supabase/server";
import { getCourseByCode } from "@/lib/varsity/data";
import { RUBRIC_CRITERIA, type Assignment, type Submission } from "@/lib/varsity/types";
import { WorkForm } from "./work-form";

export const metadata = { title: "Assignments" };
const STATUS = { submitted: ["amber", "Awaiting review"], approved: ["green", "Approved"], needs_revision: ["red", "Needs revision"] } as const;

export default async function WorkPage({ params }: { params: Promise<{ code: string }> }) {
  const { code } = await params;
  const viewer = await requireViewer();
  const course = await getCourseByCode(code);
  if (!course) notFound();
  const supabase = await createClient();
  const { data: assignments } = await supabase.from("lms_assignments").select("*").eq("course_id", course.id).order("sort_order").returns<Assignment[]>();
  const ids = (assignments ?? []).map((a) => a.id);
  const { data: subs } = ids.length ? await supabase.from("lms_submissions").select("*").eq("user_id", viewer.id).in("assignment_id", ids).order("attempt_no", { ascending: false }).returns<Submission[]>() : { data: [] as Submission[] };

  return (
    <>
      <Link href={`/varsity/courses/${course.code}`} className="mb-4 inline-flex items-center gap-1 text-sm text-fg-muted hover:text-fg"><ArrowLeft className="size-4" aria-hidden /> {course.code} {course.title}</Link>
      <PageHeader title="Assignments" description="Submitting work is not the same as passing it. A reviewer rates each piece against the rubric, and you can resubmit if it needs revision. Text responses only; file upload is not enabled in this build." />
      <div className="space-y-6">
        {(assignments ?? []).map((a) => {
          const mine = (subs ?? []).filter((s) => s.assignment_id === a.id);
          const last = mine[0];
          return (
            <Card key={a.id}>
              <CardHeader title={a.title} description={a.kind === "practical" ? "Practical assignment" : a.kind === "reflection" ? "Reflection" : "Short response"}
                action={a.required ? <Badge tone="blue">Required</Badge> : <Badge>Optional</Badge>} />
              <CardBody className="space-y-4">
                <p className="text-[15px]">{a.instructions}</p>
                {last ? (
                  <div className="space-y-2">
                    {mine.map((s) => (
                      <div key={s.id} className="rounded-xl bg-surface-muted p-4 text-sm">
                        <div className="flex items-center justify-between gap-2"><span className="font-medium">Attempt {s.attempt_no} · {new Date(s.submitted_at).toLocaleString("en-NG", { dateStyle: "medium", timeStyle: "short" })}</span><Badge tone={STATUS[s.status][0]}>{STATUS[s.status][1]}</Badge></div>
                        <p className="mt-2 whitespace-pre-line text-fg-muted">{s.body}</p>
                        {s.rubric && <dl className="mt-3 grid gap-1 sm:grid-cols-2">{RUBRIC_CRITERIA.map((c) => <div key={c.key} className="flex justify-between gap-2"><dt className="text-fg-subtle">{c.label}</dt><dd className="font-medium">{s.rubric?.[c.key]}</dd></div>)}</dl>}
                        {s.feedback && <p className="mt-2"><span className="font-medium">Feedback:</span> {s.feedback}</p>}
                      </div>
                    ))}
                  </div>
                ) : null}
                {(!last || last.status === "needs_revision") && <WorkForm assignmentId={a.id} resubmit={!!last} />}
              </CardBody>
            </Card>
          );
        })}
      </div>
    </>
  );
}
