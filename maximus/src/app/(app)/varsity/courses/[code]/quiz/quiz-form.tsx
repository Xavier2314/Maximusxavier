"use client";

import { useRouter } from "next/navigation";
import { useState, useTransition } from "react";
import { Button } from "@/components/ui/button";
import { Card, CardBody } from "@/components/ui/card";
import type { Question } from "@/lib/varsity/types";
import { submitQuizAction } from "../../../actions";

type Result = { score_percent: number; passed: boolean; attempt_no: number; pass_mark: number; feedback: { question_id: string; correct: boolean; explanation: string | null }[] };

export function QuizForm({ courseId, questions, passMark }: { courseId: string; questions: Question[]; passMark: number }) {
  const router = useRouter();
  const [answers, setAnswers] = useState<Record<string, string | boolean>>({});
  const [result, setResult] = useState<Result | null>(null);
  const [error, setError] = useState<string | null>(null);
  const [pending, start] = useTransition();
  const answered = Object.keys(answers).length;

  if (result) {
    return (
      <div className="space-y-4">
        <Card><CardBody>
          <p className="text-3xl font-semibold tabular-nums">{result.score_percent}%</p>
          <p className={result.passed ? "mt-1 font-medium text-success" : "mt-1 font-medium text-danger"}>{result.passed ? `Passed (pass mark ${passMark}%)` : `Not yet. You need ${passMark}%. Review the feedback and retake.`}</p>
          <p className="mt-1 text-sm text-fg-muted">Passing the quiz is one requirement. The course also needs every required lesson reviewed and required practical work approved.</p>
        </CardBody></Card>
        {questions.map((q, i) => {
          const f = result.feedback.find((x) => x.question_id === q.id);
          return <Card key={q.id}><CardBody><p className="text-sm font-medium">{i + 1}. {q.prompt}</p><p className={f?.correct ? "mt-1 text-sm text-success" : "mt-1 text-sm text-danger"}>{f?.correct ? "Correct" : "Incorrect"}</p>{f?.explanation && <p className="mt-1 text-sm text-fg-muted">{f.explanation}</p>}</CardBody></Card>;
        })}
        <Button onClick={() => { setResult(null); setAnswers({}); router.refresh(); }}>{result.passed ? "Try again" : "Retake the quiz"}</Button>
      </div>
    );
  }

  return (
    <form className="space-y-4" onSubmit={(e) => {
      e.preventDefault(); setError(null);
      start(async () => {
        const r = await submitQuizAction(courseId, answers);
        if (!r.ok) setError(r.error); else { setResult(r.data as Result); router.refresh(); }
      });
    }}>
      {questions.map((q, i) => (
        <Card key={q.id}><CardBody>
          <fieldset>
            <legend className="text-[15px] font-medium">{i + 1}. {q.prompt}</legend>
            <div className="mt-3 space-y-2">
              {(q.qtype === "true_false" ? [{ id: "true", text: "True" }, { id: "false", text: "False" }] : q.options ?? []).map((o) => {
                const value: string | boolean = q.qtype === "true_false" ? o.id === "true" : o.id;
                const checked = answers[q.id] === value;
                return (
                  <label key={o.id} className={`flex cursor-pointer items-start gap-3 rounded-xl border px-4 py-3 text-[15px] ${checked ? "border-primary bg-primary-soft" : "border-border hover:bg-surface-muted"}`}>
                    <input type="radio" name={q.id} className="mt-1" checked={checked} onChange={() => setAnswers((a) => ({ ...a, [q.id]: value }))} />
                    <span>{o.text}</span>
                  </label>
                );
              })}
            </div>
          </fieldset>
        </CardBody></Card>
      ))}
      {error && <p role="alert" className="text-sm text-danger">{error}</p>}
      <Button type="submit" disabled={pending || answered < questions.length}>{pending ? "Submitting" : `Submit answers (${answered}/${questions.length})`}</Button>
    </form>
  );
}
