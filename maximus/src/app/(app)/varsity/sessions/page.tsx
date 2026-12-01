import { PageHeader, Badge, EmptyState } from "@/components/ui/misc";
import { Card, CardBody } from "@/components/ui/card";
import { requireViewer } from "@/lib/auth";
import { createClient } from "@/lib/supabase/server";
import { SessionToggle } from "./session-toggle";

export const metadata = { title: "Live sessions" };

export default async function SessionsPage() {
  const viewer = await requireViewer();
  const supabase = await createClient();
  const [{ data: sessions }, { data: mine }, { data: courses }] = await Promise.all([
    supabase.from("lms_sessions").select("*").order("starts_at"),
    supabase.from("lms_session_attendance").select("session_id, status").eq("user_id", viewer.id),
    supabase.from("lms_courses").select("id, code"),
  ]);
  const att = new Map((mine ?? []).map((m) => [m.session_id as string, m.status as string]));
  const code = new Map((courses ?? []).map((c) => [c.id as string, c.code as string]));
  const now = Date.now();
  const upcoming = (sessions ?? []).filter((s) => new Date(s.starts_at as string).getTime() >= now);
  const past = (sessions ?? []).filter((s) => new Date(s.starts_at as string).getTime() < now).reverse();
  const row = (s: NonNullable<typeof sessions>[number], isPast: boolean) => (
    <Card key={s.id as string}><CardBody className="flex flex-col gap-3 sm:flex-row sm:items-center sm:justify-between">
      <div>
        <div className="flex flex-wrap items-center gap-2"><h2 className="font-semibold">{s.title as string}</h2>{s.is_demo && <Badge tone="amber">Demo event</Badge>}</div>
        <p className="mt-1 text-sm text-fg-muted">
          <time dateTime={s.starts_at as string}>{new Date(s.starts_at as string).toLocaleString(undefined, { dateStyle: "full", timeStyle: "short" })}</time> (your local time) · {s.duration_min as number} min · {s.mode === "online" ? "Online" : "In person"}{s.course_id ? ` · ${code.get(s.course_id as string)}` : ""}{s.trainer_name ? ` · ${s.trainer_name as string}` : ""}
        </p>
        {s.meeting_url && !isPast && <a href={s.meeting_url as string} target="_blank" rel="noreferrer" className="mt-1 inline-block text-sm font-medium text-primary hover:underline">Join link</a>}
        {isPast && <p className="mt-1 text-sm text-fg-subtle">{s.recording_url ? <a className="text-primary hover:underline" href={s.recording_url as string}>Recording</a> : "Recording not available yet"}</p>}
      </div>
      {isPast ? <Badge>{att.get(s.id as string) === "attended" ? "Attended" : att.get(s.id as string) ?? "Not registered"}</Badge> : <SessionToggle sessionId={s.id as string} registered={att.has(s.id as string)} />}
    </CardBody></Card>
  );
  return (
    <>
      <PageHeader title="Live sessions" description="Times show in your own timezone. Events marked Demo are examples, not real meetings." />
      <h2 className="mb-3 text-lg font-semibold">Upcoming</h2>
      <div className="space-y-3">{upcoming.length === 0 ? <EmptyState art="tasks" title="No upcoming sessions" /> : upcoming.map((s) => row(s, false))}</div>
      {past.length > 0 && <><h2 className="mb-3 mt-8 text-lg font-semibold">Past</h2><div className="space-y-3">{past.map((s) => row(s, true))}</div></>}
    </>
  );
}
