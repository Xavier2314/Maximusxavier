import { embedUrl } from "@/lib/academy";
import type { Lesson } from "./types";

/** What the lesson player should show. Placeholder until a real URL is attached; reviewing text is never counted as watching. */
export function lessonMedia(l: Pick<Lesson, "video_status" | "video_url">): { kind: "placeholder" } | { kind: "iframe" | "video"; src: string } {
  if (l.video_status !== "available" || !l.video_url) return { kind: "placeholder" };
  const e = embedUrl(l.video_url);
  return e ?? { kind: "placeholder" };
}
