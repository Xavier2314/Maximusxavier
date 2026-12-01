import { Award } from "lucide-react";
import { Card, CardBody } from "@/components/ui/card";
import { Badge, EmptyState, PageHeader } from "@/components/ui/misc";
import { requireViewer } from "@/lib/auth";
import { createClient } from "@/lib/supabase/server";

export const metadata = { title: "Certificates" };

export default async function CertificatesPage() {
  const viewer = await requireViewer();
  const supabase = await createClient();
  const { data: certs } = await supabase.from("lms_certificates").select("id, identifier, is_demo, issued_at, course_id").eq("user_id", viewer.id).order("issued_at", { ascending: false });
  const ids = (certs ?? []).map((c) => c.course_id as string);
  const { data: courses } = ids.length ? await supabase.from("lms_courses").select("id, code, title").in("id", ids) : { data: [] };
  const course = new Map((courses ?? []).map((c) => [c.id as string, c]));
  return (
    <>
      <PageHeader title="Certificates" description="A certificate names the exact course you completed. It is not a professional licence and does not promise any business result." />
      {(certs ?? []).length === 0 ? <EmptyState art="tasks" title="No certificates yet" description="You earn one when every required lesson is reviewed, the quiz is passed and required practical work is approved." /> : (
        <div className="grid gap-6 md:grid-cols-2">
          {(certs ?? []).map((c) => {
            const co = course.get(c.course_id as string);
            return (
              <Card key={c.id as string} className="overflow-hidden"><CardBody className="border-4 border-double border-primary/30 p-8 text-center">
                <Award className="mx-auto size-10 text-primary" aria-hidden />
                <p className="mt-3 text-xs font-semibold uppercase tracking-widest text-fg-subtle">Network Varsity · Certificate of completion</p>
                <p className="mt-4 text-sm text-fg-muted">Awarded to</p>
                <p className="text-2xl font-semibold tracking-tight">{viewer.profile.full_name}</p>
                <p className="mt-4 text-sm text-fg-muted">for completing</p>
                <p className="text-lg font-semibold">{co?.code} · {co?.title}</p>
                <p className="mt-4 text-sm text-fg-muted">{new Date(c.issued_at as string).toLocaleDateString("en-NG", { dateStyle: "long" })}</p>
                <p className="mt-3 font-mono text-sm">ID {c.identifier as string}</p>
                <div className="mt-3 flex flex-wrap justify-center gap-2"><Badge tone="green">Verified in Network Varsity</Badge>{c.is_demo && <Badge tone="amber">Demonstration, not accredited</Badge>}</div>
              </CardBody></Card>
            );
          })}
        </div>
      )}
    </>
  );
}
