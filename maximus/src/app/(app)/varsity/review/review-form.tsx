"use client";

import { useActionState } from "react";
import { SubmitButton } from "@/components/ui/submit-button";
import { PROFICIENCY, RUBRIC_CRITERIA } from "@/lib/varsity/types";
import { reviewSubmissionAction, type ActionResult } from "../actions";

export function ReviewForm({ submissionId }: { submissionId: string }) {
  const [state, action] = useActionState<ActionResult | null, FormData>(reviewSubmissionAction, null);
  return (
    <form action={action} className="space-y-3">
      <input type="hidden" name="submissionId" value={submissionId} />
      <div className="grid gap-3 sm:grid-cols-2">
        {RUBRIC_CRITERIA.map((c) => (
          <label key={c.key} className="text-sm font-medium">{c.label}
            <select name={c.key} required defaultValue="" className="mt-1 h-11 w-full rounded-xl border border-border bg-surface px-3 text-[15px] font-normal">
              <option value="" disabled>Rate</option>{PROFICIENCY.map((p) => <option key={p}>{p}</option>)}
            </select>
          </label>
        ))}
      </div>
      <label className="block text-sm font-medium">Feedback<textarea name="feedback" rows={3} maxLength={4000} className="mt-1 w-full rounded-xl border border-border bg-surface p-3 text-[15px] font-normal" /></label>
      {state && !state.ok && <p role="alert" className="text-sm text-danger">{state.error}</p>}
      {state?.ok && <p role="status" className="text-sm text-success">{state.message}</p>}
      <div className="flex gap-2">
        <SubmitButton name="status" value="approved" variant="success" pendingLabel="Saving">Approve</SubmitButton>
        <SubmitButton name="status" value="needs_revision" variant="outline" pendingLabel="Saving">Return for revision</SubmitButton>
      </div>
    </form>
  );
}
