"use client";

import { useActionState } from "react";
import { SubmitButton } from "@/components/ui/submit-button";
import { completeWeekAction, type ActionResult } from "../actions";

export function WeekForm({ week }: { week: number }) {
  const [state, action] = useActionState<ActionResult | null, FormData>(completeWeekAction, null);
  return (
    <form action={action} className="flex flex-col gap-2 sm:flex-row sm:items-end">
      <input type="hidden" name="week" value={week} />
      <div className="flex-1"><label htmlFor={`w-${week}`} className="text-sm font-medium">Evidence for this week</label>
        <input id={`w-${week}`} name="evidence" required minLength={5} maxLength={4000} placeholder="What did you complete or produce?" className="mt-1 h-11 w-full rounded-full border border-border bg-surface px-4 text-[15px]" /></div>
      <SubmitButton size="sm" pendingLabel="Saving">Record week</SubmitButton>
      {state && !state.ok && <p role="alert" className="text-sm text-danger">{state.error}</p>}
    </form>
  );
}
