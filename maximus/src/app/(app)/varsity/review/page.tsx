import { notFound } from "next/navigation";
import { Card, CardBody, CardHeader } from "@/components/ui/card";
import { Badge, EmptyState, PageHeader } from "@/components/ui/misc";
import { requireViewer } from "@/lib/auth";
import { createClient } from "@/lib/supabase/server";
import type { Submission } from "@/lib/varsity/types";
import { ReviewForm } from "./review-form";

export const metadata = { title: "Varsity review queue" };

export default async function ReviewPage() {
  const viewer = await requireViewer();
  if (!viewer.can("lms_review") && !viewer.can("lms_admin")) notFound();
  const supabase = await createClient();
  const { data: subs } = await supabase.from("lms_submissions").select("*").eq("status", "submitted").neq("user_id", viewer.id).order("submitted_at").limit(50).returns<(Submission & { user_id: string })[]>();
  const aIds = [...new Set((subs ?? []).map((s) => s.assignment_id))];
  const uIds = [...new Set((subs ?? []).map((s) => s.user_id))];
  const [{ data: as }, { data: people }] = await Promise.all([
    aIds.length ? supabase.from("lms_assignments").select("id, title, instructions, course_id").in("id", aIds) : Promise.resolve({ data: [] }),
    uIds.length ? supabase.from("profiles").select("id, full_name").in("id", uIds) : Promise.resolve({ data: [] }),
  ]);
  const cIds = [...new Set((as ?? []).map((a) => a.course_id as string))];
  const { data: cs } = cIds.length ? await supabase.from("lms_courses").select("id, code").in("id", cIds) : { data: [] };
  const aMap = new Map((as ?? []).map((a) => [a.id as string, a]));
  const cMap = new Map((cs ?? []).map((c) => [c.id as string, c.code as string]));
  const pMap = new Map((people ?? []).map((p) => [p.id as string, p.full_name as string]));
  return (
    <>
      <PageHeader title="Varsity review queue" description="Rate each piece against the rubric. You cannot review your own work." />
      {(subs ?? []).length === 0 ? <EmptyState art="tasks" title="Nothing waiting for review" /> : (
        <div className="space-y-5">
          {(subs ?? []).map((s) => {
            const a = aMap.get(s.assignment_id);
            return (
              <Card key={s.id}>
                <CardHeader title={`${cMap.get(a?.course_id as string) ?? ""} · ${a?.title ?? ""}`} description={`${pMap.get(s.user_id) ?? "Learner"} · attempt ${s.attempt_no} · ${new Date(s.submitted_at).toLocaleString("en-NG")}`} action={<Badge tone="amber">Awaiting review</Badge>} />
                <CardBody className="space-y-4">
                  <p className="text-sm text-fg-muted">{a?.instructions as string}</p>
                  <p className="whitespace-pre-line rounded-xl bg-surface-muted p-4 text-[15px]">{s.body}</p>
                  <ReviewForm submissionId={s.id} />
                </CardBody>
              </Card>
            );
          })}
        </div>
      )}
    </>
  );
}
