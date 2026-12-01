"use client";

import { useRouter } from "next/navigation";
import { useTransition } from "react";
import { CircleCheck } from "lucide-react";
import { Button } from "@/components/ui/button";
import { reviewLessonAction } from "../../../../actions";

export function ReviewButton({ lessonId, done, nextHref }: { lessonId: string; done: boolean; nextHref: string }) {
  const router = useRouter();
  const [pending, start] = useTransition();
  return (
    <Button variant={done ? "outline" : "success"} disabled={pending}
      onClick={() => start(async () => { await reviewLessonAction(lessonId, !done); if (!done) router.push(nextHref); else router.refresh(); })}>
      <CircleCheck className="size-4" aria-hidden /> {done ? "Reviewed. Mark as not reviewed" : "Mark as reviewed"}
    </Button>
  );
}
