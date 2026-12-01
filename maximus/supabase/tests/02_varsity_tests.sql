-- LOCAL TESTING ONLY. Network Varsity LMS rules: grading, completion, privacy, roles.
-- Run after all migrations (see supabase/tests/run.sh). Every check raises on failure.
\set ON_ERROR_STOP on

create or replace function pg_temp.act_as(p_user uuid) returns void language plpgsql as $$
begin
  if p_user is null then
    perform set_config('request.jwt.claim.sub', '', false); execute 'reset role';
  else
    perform set_config('request.jwt.claim.sub', p_user::text, false); execute 'set role authenticated';
  end if;
end $$;
create or replace function pg_temp.expect_error(p_sql text, p_label text) returns void language plpgsql as $$
begin
  begin execute p_sql; exception when others then raise notice 'PASS (blocked): %', p_label; return; end;
  raise exception 'FAIL: % — should have been blocked', p_label;
end $$;
create or replace function pg_temp.expect_zero_rows(p_sql text, p_label text) returns void language plpgsql as $$
declare n bigint;
begin
  begin execute p_sql; get diagnostics n = row_count; exception when others then raise notice 'PASS (blocked): %', p_label; return; end;
  if n <> 0 then raise exception 'FAIL: % — changed % rows', p_label, n; end if;
  raise notice 'PASS (no rows affected): %', p_label;
end $$;
create or replace function pg_temp.check(p_ok boolean, p_label text) returns void language plpgsql as $$
begin
  if not coalesce(p_ok, false) then raise exception 'FAIL: %', p_label; end if;
  raise notice 'PASS: %', p_label;
end $$;

insert into auth.users (id, email, raw_user_meta_data) values
  ('00000000-0000-0000-0000-0000000000a0', 'v-admin@test.dev',   '{"full_name":"Vera Admin"}'),
  ('00000000-0000-0000-0000-0000000000a2', 'v-leader@test.dev',  '{"full_name":"Vic Leader"}'),
  ('00000000-0000-0000-0000-0000000000a3', 'v-learnerA@test.dev','{"full_name":"Lena Learner"}'),
  ('00000000-0000-0000-0000-0000000000a4', 'v-learnerB@test.dev','{"full_name":"Liam Learner"}');
select public.bootstrap_super_admin('v-admin@test.dev');
insert into public.user_roles (user_id, role_id)
select '00000000-0000-0000-0000-0000000000a2', id from public.roles where key = 'team_leader';

-- Catalogue counts
select pg_temp.check((select count(*) from lms_schools) = 8, '8 schools');
select pg_temp.check((select count(*) from lms_courses) = 62, '62 courses');
select pg_temp.check((select count(*) from lms_courses where code ~ '^(BF|FD|DT|NM|MF|LD|PD|BE)-[0-9]{3}$') = 62, 'all codes well formed');
select pg_temp.check((select count(*) from lms_foundation_weeks) = 12, '12 foundation weeks');
select pg_temp.check((select count(*) from lms_lessons where video_url is not null) = 0, 'no invented video URLs');

-- Choose a course; build answer sets from keys (superuser) before acting as a learner.
create temp table t_course as select id, code, pass_mark from lms_courses where code = 'BF-002';
create temp table t_key as
  select q.id::text qid, k.correct from lms_questions q join lms_question_keys k on k.question_id = q.id
  where q.course_id = (select id from t_course) order by q.sort_order;
grant select on t_course, t_key to authenticated;

select pg_temp.check((select count(*) from t_key) = 5, 'quiz has 5 questions');

-- Answer keys are invisible to learners
select pg_temp.act_as('00000000-0000-0000-0000-0000000000a3');
select pg_temp.check((select count(*) from lms_question_keys) = 0, 'learner cannot read answer keys');
select pg_temp.check((select count(*) from lms_courses) = 62, 'learner reads published courses');
select pg_temp.expect_zero_rows($$update lms_courses set pass_mark = 1$$, 'learner cannot edit courses');
select pg_temp.expect_error($$insert into lms_quiz_attempts (user_id, course_id, attempt_no, answers, score_percent, pass_mark, passed) select auth.uid(), id, 1, '{}', 100, 80, true from t_course$$, 'learner cannot forge a quiz attempt');
select pg_temp.expect_error($$select * from lms_analytics()$$, 'learner cannot read analytics');

-- Grading threshold: 3/5 fails, 4/5 passes (80% inclusive), 5/5 passes
do $$
declare ans jsonb; r record; n int; c uuid := (select id from t_course);
begin
  select jsonb_object_agg(qid, correct) into ans from (select qid, correct from t_key) x;  -- learner cannot read keys; this reads the granted temp copy
  -- wrong on two of five
  select jsonb_object_agg(qid, case when rn <= 2 then to_jsonb('zz'::text) else correct end) into ans
    from (select qid, correct, row_number() over () rn from t_key) x;
  select * into r from lms_submit_quiz(c, ans);
  perform pg_temp.check(r.score_percent = 60 and not r.passed, '3/5 = 60% fails');
  select jsonb_object_agg(qid, case when rn = 1 then to_jsonb('zz'::text) else correct end) into ans
    from (select qid, correct, row_number() over () rn from t_key) x;
  select * into r from lms_submit_quiz(c, ans);
  perform pg_temp.check(r.score_percent = 80 and r.passed and r.attempt_no = 2, '4/5 = 80% passes, retake counted');
  select jsonb_object_agg(qid, correct) into ans from t_key;
  select * into r from lms_submit_quiz(c, ans);
  perform pg_temp.check(r.score_percent = 100 and r.passed and r.attempt_no = 3, '5/5 = 100% passes');
  select count(*) into n from lms_quiz_attempts;
  perform pg_temp.check(n = 3, 'attempt history kept');
end $$;

-- Privacy: learner B cannot see learner A's records
select pg_temp.act_as('00000000-0000-0000-0000-0000000000a4');
select pg_temp.check((select count(*) from lms_quiz_attempts) = 0, 'other learner cannot read my attempts');
select pg_temp.check((select count(*) from lms_enrollments) = 0, 'other learner cannot read my enrolments');

-- Completion is not reached by quiz alone, lessons or submissions alone
select pg_temp.act_as('00000000-0000-0000-0000-0000000000a3');
select pg_temp.check(not (select complete from lms_course_status((select id from t_course))), 'quiz alone does not complete the course');
insert into lms_lesson_reviews (lesson_id) select id from lms_lessons where course_id = (select id from t_course) and required;
select pg_temp.check(not (select complete from lms_course_status((select id from t_course))), 'lessons + quiz without approved practical work is not complete');
select pg_temp.expect_error($$select lms_issue_certificate((select id from t_course))$$, 'no certificate before completion');

-- Learner cannot self-approve
select pg_temp.expect_error($$insert into lms_submissions (assignment_id, body, status) select id, 'my practical work text', 'approved' from lms_assignments where course_id = (select id from t_course) and required$$, 'cannot insert an approved submission');
insert into lms_submissions (assignment_id, body) select id, 'My practical evidence for this course goes here.' from lms_assignments where course_id = (select id from t_course) and required;
select pg_temp.check(not (select complete from lms_course_status((select id from t_course))), 'submitting practical work is not passing it');
select pg_temp.expect_error($$update lms_submissions set status = 'approved'$$, 'cannot update own submission status');
select pg_temp.expect_error($$select lms_review_submission((select id from lms_submissions limit 1), 'approved', '{}', 'ok')$$, 'learner cannot call review');

-- Reviewer can return then approve; resubmission as attempt 2
select pg_temp.act_as('00000000-0000-0000-0000-0000000000a2');
select pg_temp.check((select count(*) from lms_submissions) = 1, 'reviewer sees the review queue');
select lms_review_submission((select id from lms_submissions limit 1), 'needs_revision',
  '{"understanding":"Developing","practical_execution":"Developing","professionalism":"Competent","reflection":"Beginning"}', 'Add a specific next step.');
select pg_temp.act_as('00000000-0000-0000-0000-0000000000a3');
select pg_temp.check((select status from lms_submissions order by attempt_no limit 1) = 'needs_revision', 'learner sees returned work');
insert into lms_submissions (assignment_id, attempt_no, body)
  select assignment_id, 2, 'Revised practical evidence with a clear next step included.' from lms_submissions limit 1;
select pg_temp.check(not (select complete from lms_course_status((select id from t_course))), 'pending resubmission is not complete');
select pg_temp.act_as('00000000-0000-0000-0000-0000000000a2');
select lms_review_submission((select id from lms_submissions where attempt_no = 2), 'approved',
  '{"understanding":"Competent","practical_execution":"Competent","professionalism":"Strong","reflection":"Competent"}', 'Well done.');

-- Now complete: certificate issues once, is verifiable, and is private
select pg_temp.act_as('00000000-0000-0000-0000-0000000000a3');
select pg_temp.check((select complete from lms_course_status((select id from t_course))), 'lessons + quiz + approved practical = complete');
create temp table t_cert as select lms_issue_certificate((select id from t_course)) ident;
grant select on t_cert to authenticated;
select pg_temp.check((select ident from t_cert) = lms_issue_certificate((select id from t_course)), 'certificate issued once');
select pg_temp.check((select is_demo from lms_certificates limit 1), 'certificate from demo content is labelled demo');
select pg_temp.check((select valid and learner = 'Lena Learner' from lms_verify_certificate((select ident from t_cert))), 'certificate verifies');
select pg_temp.act_as('00000000-0000-0000-0000-0000000000a4');
select pg_temp.check((select count(*) from lms_certificates) = 0, 'other learner cannot read my certificate');
select pg_temp.expect_error($$insert into lms_certificates (user_id, course_id, identifier) select auth.uid(), id, 'NV-FAKE' from t_course$$, 'cannot insert a certificate directly');

-- Admin analytics and mentor note privacy
select pg_temp.act_as('00000000-0000-0000-0000-0000000000a0');
select pg_temp.check((lms_analytics() ->> 'certificates')::int = 1, 'admin analytics computed from data');
insert into lms_mentorships (mentor_id, learner_id, goals) values ('00000000-0000-0000-0000-0000000000a2', '00000000-0000-0000-0000-0000000000a3', 'Finish Foundation');
select pg_temp.act_as('00000000-0000-0000-0000-0000000000a2');
insert into lms_mentor_notes (mentorship_id, note, shared) select id, 'Private mentor observation', false from lms_mentorships;
insert into lms_mentor_notes (mentorship_id, note, shared) select id, 'Shared action item', true from lms_mentorships;
select pg_temp.act_as('00000000-0000-0000-0000-0000000000a3');
select pg_temp.check((select count(*) from lms_mentor_notes) = 1, 'learner sees only shared mentor notes');
select pg_temp.act_as(null);
select 'ALL VARSITY TESTS PASSED' as result;
