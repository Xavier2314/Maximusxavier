import Link from "next/link";
import { CircleCheck } from "lucide-react";
import { Card, CardBody } from "@/components/ui/card";
import { Badge, PageHeader, Progress } from "@/components/ui/misc";
import { requireViewer } from "@/lib/auth";
import { createClient } from "@/lib/supabase/server";
import { percent } from "@/lib/varsity/progress";
import { WeekForm } from "./week-form";

export const metadata = { title: "12-week foundation" };

export default async function FoundationPage() {
  const viewer = await requireViewer();
  const supabase = await createClient();
  const [{ data: weeks }, { data: done }, { data: courses }] = await Promise.all([
    supabase.from("lms_foundation_weeks").select("*").order("week"),
    supabase.from("lms_week_progress").select("week, evidence").eq("user_id", viewer.id),
    supabase.from("lms_courses").select("code, title"),
  ]);
  const doneMap = new Map((done ?? []).map((d) => [d.week as number, d.evidence as string | null]));
  const title = new Map((courses ?? []).map((c) => [c.code as string, c.title as string]));
  const next = (weeks ?? []).find((w) => !doneMap.has(w.week as number));
  return (
    <>
      <PageHeader title="12-week common foundation" description="An entry programme, not a replacement for the full schools. Weeks are not time-locked: work through them at your own pace. Course links per week are a suggested mapping that an administrator can change." />
      <Card className="mb-6"><CardBody>
        <div className="mb-1 flex justify-between text-sm"><span className="text-fg-muted">Weeks recorded</span><span className="tabular-nums">{doneMap.size} of 12</span></div>
        <Progress value={percent(doneMap.size, 12)} tone="green" label="Foundation progress" />
        {next && <p className="mt-3 text-sm">Next: <strong>Week {next.week as number}, {next.theme as string}</strong></p>}
      </CardBody></Card>
      <ol className="space-y-4">
        {(weeks ?? []).map((w) => {
          const n = w.week as number;
          const isDone = doneMap.has(n);
          const codes = (w.linked_course_codes as string[]) ?? [];
          return (
            <li key={n}>
              <Card><CardBody className="space-y-3">
                <div className="flex items-start justify-between gap-3">
                  <div><p className="text-xs font-semibold text-primary">Week {n}</p><h2 className="text-lg font-semibold tracking-tight">{w.theme as string}</h2></div>
                  {isDone ? <Badge tone="green"><CircleCheck className="size-3.5" aria-hidden /> Recorded</Badge> : n === next?.week ? <Badge tone="blue">Up next</Badge> : <Badge>Open</Badge>}
                </div>
                <p className="text-[15px] text-fg-muted">{w.summary as string}</p>
                {codes.length > 0 && <p className="text-sm">Linked courses: {codes.map((c, i) => <span key={c}>{i > 0 && ", "}<Link href={`/varsity/courses/${c}`} className="text-primary hover:underline">{c} {title.get(c)}</Link></span>)}</p>}
                {isDone ? <p className="rounded-xl bg-surface-muted p-3 text-sm"><span className="font-medium">Your evidence:</span> {doneMap.get(n)}</p> : <WeekForm week={n} />}
              </CardBody></Card>
            </li>
          );
        })}
      </ol>
    </>
  );
}
