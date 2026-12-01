import { notFound } from "next/navigation";
import { Card, CardBody, CardHeader } from "@/components/ui/card";
import { PageHeader, StatCard } from "@/components/ui/misc";
import { requireViewer } from "@/lib/auth";
import { createClient } from "@/lib/supabase/server";

export const metadata = { title: "Varsity analytics" };
type Analytics = { enrolled_learners: number; enrolments: number; certificates: number; review_queue: number; quiz_attempts: number; pass_rate: number | null;
  by_school: { school: string; courses: number; enrolments: number; attempts: number; passes: number }[] };

export default async function VarsityAdmin() {
  const viewer = await requireViewer();
  if (!viewer.can("lms_admin")) notFound();
  const supabase = await createClient();
  const { data } = await supabase.rpc("lms_analytics");
  const a = data as Analytics | null;
  return (
    <>
      <PageHeader title="Varsity analytics" description="Calculated from learner records. With no learners yet, every figure is zero. Nothing here is seeded." />
      {!a ? <Card><CardBody>Analytics are not available.</CardBody></Card> : (
        <>
          <div className="mb-6 grid gap-4 sm:grid-cols-2 lg:grid-cols-3">
            <StatCard label="Enrolled learners" value={a.enrolled_learners} hint={`${a.enrolments} enrolments`} />
            <StatCard label="Quiz pass rate" value={a.pass_rate == null ? "No attempts" : `${a.pass_rate}%`} hint={`${a.quiz_attempts} attempts`} />
            <StatCard label="Review queue" value={a.review_queue} hint="Submissions waiting" />
            <StatCard label="Certificates issued" value={a.certificates} />
          </div>
          <Card>
            <CardHeader title="By school" />
            <CardBody className="overflow-x-auto pt-3">
              <table className="w-full text-sm"><thead><tr className="text-left text-fg-muted"><th className="py-2 pr-4 font-medium">School</th><th className="pr-4 font-medium">Courses</th><th className="pr-4 font-medium">Enrolments</th><th className="pr-4 font-medium">Quiz attempts</th><th className="font-medium">Passes</th></tr></thead>
                <tbody>{a.by_school.map((s) => <tr key={s.school} className="border-t border-border"><td className="py-2 pr-4">{s.school}</td><td className="pr-4 tabular-nums">{s.courses}</td><td className="pr-4 tabular-nums">{s.enrolments}</td><td className="pr-4 tabular-nums">{s.attempts}</td><td className="tabular-nums">{s.passes}</td></tr>)}</tbody></table>
            </CardBody>
          </Card>
        </>
      )}
    </>
  );
}
