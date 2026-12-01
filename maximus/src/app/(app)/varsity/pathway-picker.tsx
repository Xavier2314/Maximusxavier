"use client";

import { useRouter } from "next/navigation";
import { useTransition } from "react";
import { setPathwayAction } from "./actions";

export function PathwayPicker({ pathways, current }: { pathways: { key: string; name: string }[]; current: string | null }) {
  const router = useRouter();
  const [pending, start] = useTransition();
  return (
    <select aria-label="Choose your primary pathway" disabled={pending} value={current ?? ""}
      onChange={(e) => e.target.value && start(async () => { await setPathwayAction(e.target.value); router.refresh(); })}
      className="mt-1 w-full rounded-lg border border-border bg-surface px-2 py-1 text-sm">
      <option value="">Choose pathway</option>
      {pathways.map((p) => <option key={p.key} value={p.key}>{p.name}</option>)}
    </select>
  );
}
