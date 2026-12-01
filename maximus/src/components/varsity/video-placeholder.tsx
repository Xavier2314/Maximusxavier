import { PlayCircle } from "lucide-react";

/** Shown wherever a lesson has no video yet. Never a stand-in link. Attach a URL in the lesson record to replace it. */
export function VideoPlaceholder({ title }: { title: string }) {
  return (
    <div className="relative grid aspect-video place-items-center overflow-hidden bg-brand-navy text-white" role="img" aria-label={`Training video coming soon for ${title}`}>
      <div className="absolute inset-0 opacity-30 [background:radial-gradient(circle_at_30%_20%,var(--brand-blue),transparent_55%),radial-gradient(circle_at_80%_90%,var(--brand-lime),transparent_45%)]" aria-hidden />
      <div className="relative px-6 text-center">
        <PlayCircle className="mx-auto size-12 text-brand-lime" aria-hidden />
        <p className="mt-3 text-lg font-semibold tracking-tight">Training Video Coming Soon</p>
        <p className="mx-auto mt-1 max-w-sm text-sm text-white/70">The recorded lesson is not available yet. Use the notes and practice below, and mark this lesson reviewed when you have read it.</p>
      </div>
    </div>
  );
}

export function DemoBadge({ label = "Demo content" }: { label?: string }) {
  return <span className="inline-flex items-center rounded-full bg-warning-soft px-2.5 py-0.5 text-xs font-medium text-warning">{label}</span>;
}
