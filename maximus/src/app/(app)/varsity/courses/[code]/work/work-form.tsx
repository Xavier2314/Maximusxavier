"use client";

import { useActionState } from "react";
import { SubmitButton } from "@/components/ui/submit-button";
import { submitWorkAction, type ActionResult } from "../../../actions";

export function WorkForm({ assignmentId, resubmit }: { assignmentId: string; resubmit: boolean }) {
  const [state, action] = useActionState<ActionResult | null, FormData>(submitWorkAction, null);
  return (
    <form action={action} className="space-y-3">
      <input type="hidden" name="assignmentId" value={assignmentId} />
      <label className="block text-sm font-medium" htmlFor={`b-${assignmentId}`}>{resubmit ? "Your revised response" : "Your response"}</label>
      <textarea id={`b-${assignmentId}`} name="body" rows={6} required minLength={10} maxLength={10000} className="w-full rounded-xl border border-border bg-surface p-3 text-[15px]" />
      {state && !state.ok && <p role="alert" className="text-sm text-danger">{state.error}</p>}
      {state?.ok && <p role="status" className="text-sm text-success">{state.message}</p>}
      <SubmitButton pendingLabel="Submitting">{resubmit ? "Resubmit" : "Submit for review"}</SubmitButton>
    </form>
  );
}
