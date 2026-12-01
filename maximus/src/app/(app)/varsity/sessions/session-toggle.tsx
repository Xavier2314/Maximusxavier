"use client";

import { useRouter } from "next/navigation";
import { useTransition } from "react";
import { Button } from "@/components/ui/button";
import { sessionRegisterAction } from "../actions";

export function SessionToggle({ sessionId, registered }: { sessionId: string; registered: boolean }) {
  const router = useRouter();
  const [pending, start] = useTransition();
  return <Button variant={registered ? "outline" : "primary"} size="sm" disabled={pending} onClick={() => start(async () => { await sessionRegisterAction(sessionId, !registered); router.refresh(); })}>{registered ? "Registered. Cancel" : "Register"}</Button>;
}
