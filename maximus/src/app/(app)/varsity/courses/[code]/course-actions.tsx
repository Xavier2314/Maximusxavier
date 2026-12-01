"use client";

import { useRouter } from "next/navigation";
import { useState, useTransition } from "react";
import { Award } from "lucide-react";
import { Button } from "@/components/ui/button";
import { enrollAction, issueCertificateAction } from "../../actions";

export function EnrollButton({ courseId }: { courseId: string }) {
  const router = useRouter();
  const [pending, start] = useTransition();
  const [err, setErr] = useState<string | null>(null);
  return (
    <div>
      <Button className="w-full" disabled={pending} onClick={() => start(async () => { const r = await enrollAction(courseId); if (!r.ok) setErr(r.error); else router.refresh(); })}>Enrol in this course</Button>
      {err && <p role="alert" className="mt-2 text-sm text-danger">{err}</p>}
    </div>
  );
}

export function CertificateButton({ courseId, existing }: { courseId: string; existing: string | null }) {
  const router = useRouter();
  const [pending, start] = useTransition();
  const [err, setErr] = useState<string | null>(null);
  if (existing) return <Button variant="lime" onClick={() => router.push("/varsity/certificates")}><Award className="size-4" aria-hidden /> View certificate</Button>;
  return (
    <div>
      <Button variant="lime" className="w-full" disabled={pending} onClick={() => start(async () => { const r = await issueCertificateAction(courseId); if (!r.ok) setErr(r.error); else router.push("/varsity/certificates"); })}><Award className="size-4" aria-hidden /> Get certificate</Button>
      {err && <p role="alert" className="mt-2 text-sm text-danger">{err}</p>}
    </div>
  );
}
