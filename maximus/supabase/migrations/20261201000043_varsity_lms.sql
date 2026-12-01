-- =============================================================================
-- NETWORK VARSITY LMS — 0043 schema, RLS and server-side rules
-- Additive only: every object is new and prefixed lms_. Nothing existing is altered
-- except two new rows in public.permissions / public.role_permissions.
-- The older Academy tables (courses, lessons, course_progress) are not touched.
-- =============================================================================

-- ---- Permissions (shared tables, additive rows) -----------------------------
insert into public.permissions (key, description) values
  ('lms_admin',  'Manage Network Varsity: courses, enrolments, sessions, reports'),
  ('lms_review', 'Review Network Varsity assignments and see learner progress')
on conflict (key) do nothing;

insert into public.role_permissions (role_id, permission_key)
select r.id, p.key from public.roles r cross join public.permissions p
where r.key in ('executive_admin', 'super_admin') and p.key in ('lms_admin', 'lms_review')
on conflict do nothing;
insert into public.role_permissions (role_id, permission_key)
select r.id, 'lms_review' from public.roles r where r.key in ('team_leader', 'director')
on conflict do nothing;

-- ---- Catalogue --------------------------------------------------------------
create table public.lms_schools (
  id         uuid primary key default gen_random_uuid(),
  slug       text not null unique check (slug ~ '^[a-z0-9-]+$'),
  prefix     text not null unique,
  name       text not null,
  purpose    text,
  sort_order integer not null default 0
);

create table public.lms_courses (
  id                   uuid primary key default gen_random_uuid(),
  code                 text not null unique check (code ~ '^[A-Z]{2}-[0-9]{3}$'),
  school_id            uuid not null references public.lms_schools (id) on delete restrict,
  title                text not null check (length(trim(title)) between 3 and 160),
  overview             text,
  topics               text[] not null default '{}',
  evidence             text,
  suggested_level      smallint check (suggested_level between 0 and 4),
  level_is_assumption  boolean not null default true,
  estimated_label      text,
  status               text not null default 'draft' check (status in ('draft', 'published')),
  content_label        text not null default 'demo' check (content_label in ('demo', 'approved')),
  approval_pending     boolean not null default false,
  approval_note        text,
  pass_mark            smallint not null default 80 check (pass_mark between 1 and 100),
  prerequisite_codes   text[] not null default '{}',
  owner_name           text,
  review_date          date,
  sort_order           integer not null default 0,
  updated_at           timestamptz not null default now()
);
create index lms_courses_school_idx on public.lms_courses (school_id, sort_order);
create trigger lms_courses_updated_at before update on public.lms_courses
  for each row execute function public.set_updated_at();

create table public.lms_modules (
  id         uuid primary key default gen_random_uuid(),
  course_id  uuid not null references public.lms_courses (id) on delete cascade,
  title      text not null,
  sort_order integer not null default 0
);
create index lms_modules_course_idx on public.lms_modules (course_id, sort_order);

create table public.lms_lessons (
  id                uuid primary key default gen_random_uuid(),
  course_id         uuid not null references public.lms_courses (id) on delete cascade,
  module_id         uuid references public.lms_modules (id) on delete set null,
  title             text not null,
  objectives        text[] not null default '{}',
  notes             text,
  practice_prompt   text,
  required          boolean not null default true,
  -- Media model: attach a provider + url later; the UI shows a placeholder until then.
  video_status      text not null default 'coming_soon' check (video_status in ('coming_soon', 'available')),
  video_provider    text check (video_provider in ('youtube', 'vimeo', 'direct')),
  video_url         text,
  resource_url      text,
  estimated_minutes integer check (estimated_minutes > 0),
  content_label     text not null default 'demo' check (content_label in ('demo', 'approved')),
  sort_order        integer not null default 0,
  check (video_status = 'coming_soon' or video_url is not null)
);
create index lms_lessons_course_idx on public.lms_lessons (course_id, sort_order);

create table public.lms_pathways (
  key        text primary key,
  name       text not null,
  steps      jsonb not null default '[]'::jsonb,
  sort_order integer not null default 0
);

create table public.lms_levels (
  level       smallint primary key check (level between 0 and 4),
  name        text not null,
  for_whom    text,
  capability  text,
  evidence    text
);

create table public.lms_foundation_weeks (
  week                smallint primary key check (week between 1 and 12),
  theme               text not null,
  summary             text not null,
  linked_course_codes text[] not null default '{}'
);

-- ---- Assessments ------------------------------------------------------------
create table public.lms_questions (
  id         uuid primary key default gen_random_uuid(),
  course_id  uuid not null references public.lms_courses (id) on delete cascade,
  qtype      text not null check (qtype in ('multiple_choice', 'true_false', 'scenario')),
  prompt     text not null,
  options    jsonb,   -- [{id, text}] for multiple_choice / scenario; null for true_false
  sort_order integer not null default 0
);
create index lms_questions_course_idx on public.lms_questions (course_id, sort_order);

-- Answer keys live apart so learners can never select them.
create table public.lms_question_keys (
  question_id uuid primary key references public.lms_questions (id) on delete cascade,
  correct     jsonb not null,  -- "a" for option questions, true/false for true_false
  explanation text
);

create table public.lms_quiz_attempts (
  id            uuid primary key default gen_random_uuid(),
  user_id       uuid not null references public.profiles (id) on delete cascade,
  course_id     uuid not null references public.lms_courses (id) on delete cascade,
  attempt_no    integer not null,
  answers       jsonb not null,
  score_percent numeric(5,1) not null,
  pass_mark     smallint not null,
  passed        boolean not null,
  feedback      jsonb not null default '[]'::jsonb,
  submitted_at  timestamptz not null default now(),
  unique (user_id, course_id, attempt_no)
);
create index lms_quiz_attempts_user_idx on public.lms_quiz_attempts (user_id, course_id);

create table public.lms_assignments (
  id           uuid primary key default gen_random_uuid(),
  course_id    uuid not null references public.lms_courses (id) on delete cascade,
  kind         text not null check (kind in ('short_response', 'reflection', 'practical')),
  title        text not null,
  instructions text not null,
  required     boolean not null default false,
  sort_order   integer not null default 0
);
create index lms_assignments_course_idx on public.lms_assignments (course_id, sort_order);

create table public.lms_submissions (
  id            uuid primary key default gen_random_uuid(),
  assignment_id uuid not null references public.lms_assignments (id) on delete cascade,
  user_id       uuid not null references public.profiles (id) on delete cascade default auth.uid(),
  attempt_no    integer not null default 1,
  body          text not null check (length(trim(body)) between 10 and 10000),
  status        text not null default 'submitted' check (status in ('submitted', 'approved', 'needs_revision')),
  rubric        jsonb,      -- {understanding, practical_execution, professionalism, reflection} each Beginning|Developing|Competent|Strong
  feedback      text,
  reviewer_id   uuid references public.profiles (id) on delete set null,
  reviewed_at   timestamptz,
  submitted_at  timestamptz not null default now(),
  unique (assignment_id, user_id, attempt_no)
);
create index lms_submissions_user_idx on public.lms_submissions (user_id);
create index lms_submissions_queue_idx on public.lms_submissions (status, submitted_at);

-- ---- Learner state ----------------------------------------------------------
create table public.lms_learner_profiles (
  user_id      uuid primary key references public.profiles (id) on delete cascade default auth.uid(),
  pathway_key  text references public.lms_pathways (key),
  level        smallint not null default 0 check (level between 0 and 4),
  updated_at   timestamptz not null default now()
);

create table public.lms_enrollments (
  user_id      uuid not null references public.profiles (id) on delete cascade default auth.uid(),
  course_id    uuid not null references public.lms_courses (id) on delete cascade,
  enrolled_at  timestamptz not null default now(),
  primary key (user_id, course_id)
);

-- "Reviewed" means the learner read the lesson and confirmed it. It is not video watching.
create table public.lms_lesson_reviews (
  user_id     uuid not null references public.profiles (id) on delete cascade default auth.uid(),
  lesson_id   uuid not null references public.lms_lessons (id) on delete cascade,
  reviewed_at timestamptz not null default now(),
  primary key (user_id, lesson_id)
);

create table public.lms_week_progress (
  user_id      uuid not null references public.profiles (id) on delete cascade default auth.uid(),
  week         smallint not null references public.lms_foundation_weeks (week),
  evidence     text check (length(evidence) <= 4000),
  completed_at timestamptz not null default now(),
  primary key (user_id, week)
);

create table public.lms_certificates (
  id         uuid primary key default gen_random_uuid(),
  user_id    uuid not null references public.profiles (id) on delete cascade,
  course_id  uuid not null references public.lms_courses (id) on delete cascade,
  identifier text not null unique,
  is_demo    boolean not null default true,
  issued_at  timestamptz not null default now(),
  unique (user_id, course_id)
);

-- ---- Live sessions and mentorship ------------------------------------------
create table public.lms_sessions (
  id            uuid primary key default gen_random_uuid(),
  title         text not null,
  course_id     uuid references public.lms_courses (id) on delete set null,
  trainer_name  text,
  starts_at     timestamptz not null,
  duration_min  integer not null default 60 check (duration_min > 0),
  mode          text not null default 'online' check (mode in ('online', 'in_person')),
  meeting_url   text,
  recording_url text,
  is_demo       boolean not null default false
);
create index lms_sessions_start_idx on public.lms_sessions (starts_at);

create table public.lms_session_attendance (
  session_id uuid not null references public.lms_sessions (id) on delete cascade,
  user_id    uuid not null references public.profiles (id) on delete cascade default auth.uid(),
  status     text not null default 'registered' check (status in ('registered', 'attended', 'absent')),
  primary key (session_id, user_id)
);

create table public.lms_mentorships (
  id         uuid primary key default gen_random_uuid(),
  mentor_id  uuid not null references public.profiles (id) on delete cascade,
  learner_id uuid not null references public.profiles (id) on delete cascade,
  goals      text,
  created_at timestamptz not null default now(),
  unique (mentor_id, learner_id),
  check (mentor_id <> learner_id)
);

create table public.lms_mentor_notes (
  id            uuid primary key default gen_random_uuid(),
  mentorship_id uuid not null references public.lms_mentorships (id) on delete cascade,
  author_id     uuid not null references public.profiles (id) on delete cascade default auth.uid(),
  note          text not null,
  action_item   text,
  shared        boolean not null default false, -- private to the mentor unless shared with the learner
  created_at    timestamptz not null default now()
);

-- ---- Access helpers (answer only about auth.uid()) --------------------------
create or replace function public.lms_is_admin() returns boolean
language sql stable security definer set search_path = public as $$ select public.has_permission('lms_admin') $$;
create or replace function public.lms_is_reviewer() returns boolean
language sql stable security definer set search_path = public as $$
  select public.has_permission('lms_review') or public.has_permission('lms_admin') $$;
create or replace function public.lms_is_mentor_of(p_learner uuid) returns boolean
language sql stable security definer set search_path = public as $$
  select exists (select 1 from public.lms_mentorships m where m.mentor_id = auth.uid() and m.learner_id = p_learner) $$;

-- ---- Row level security -----------------------------------------------------
alter table public.lms_schools            enable row level security;
alter table public.lms_courses            enable row level security;
alter table public.lms_modules            enable row level security;
alter table public.lms_lessons            enable row level security;
alter table public.lms_pathways           enable row level security;
alter table public.lms_levels             enable row level security;
alter table public.lms_foundation_weeks   enable row level security;
alter table public.lms_questions          enable row level security;
alter table public.lms_question_keys      enable row level security;
alter table public.lms_quiz_attempts      enable row level security;
alter table public.lms_assignments        enable row level security;
alter table public.lms_submissions        enable row level security;
alter table public.lms_learner_profiles   enable row level security;
alter table public.lms_enrollments        enable row level security;
alter table public.lms_lesson_reviews     enable row level security;
alter table public.lms_week_progress      enable row level security;
alter table public.lms_certificates       enable row level security;
alter table public.lms_sessions           enable row level security;
alter table public.lms_session_attendance enable row level security;
alter table public.lms_mentorships        enable row level security;
alter table public.lms_mentor_notes       enable row level security;

-- Catalogue: everyone signed in reads published content; LMS admins read and write everything.
create policy lms_schools_read  on public.lms_schools  for select to authenticated using (true);
create policy lms_schools_write on public.lms_schools  for all to authenticated using (public.lms_is_admin()) with check (public.lms_is_admin());
create policy lms_courses_read  on public.lms_courses  for select to authenticated using (status = 'published' or public.lms_is_admin());
create policy lms_courses_write on public.lms_courses  for all to authenticated using (public.lms_is_admin()) with check (public.lms_is_admin());
create policy lms_modules_read  on public.lms_modules  for select to authenticated
  using (exists (select 1 from public.lms_courses c where c.id = course_id and (c.status = 'published' or public.lms_is_admin())));
create policy lms_modules_write on public.lms_modules  for all to authenticated using (public.lms_is_admin()) with check (public.lms_is_admin());
create policy lms_lessons_read  on public.lms_lessons  for select to authenticated
  using (exists (select 1 from public.lms_courses c where c.id = course_id and (c.status = 'published' or public.lms_is_admin())));
create policy lms_lessons_write on public.lms_lessons  for all to authenticated using (public.lms_is_admin()) with check (public.lms_is_admin());
create policy lms_pathways_read on public.lms_pathways for select to authenticated using (true);
create policy lms_pathways_write on public.lms_pathways for all to authenticated using (public.lms_is_admin()) with check (public.lms_is_admin());
create policy lms_levels_read   on public.lms_levels   for select to authenticated using (true);
create policy lms_levels_write  on public.lms_levels   for all to authenticated using (public.lms_is_admin()) with check (public.lms_is_admin());
create policy lms_weeks_read    on public.lms_foundation_weeks for select to authenticated using (true);
create policy lms_weeks_write   on public.lms_foundation_weeks for all to authenticated using (public.lms_is_admin()) with check (public.lms_is_admin());
create policy lms_assign_read   on public.lms_assignments for select to authenticated
  using (exists (select 1 from public.lms_courses c where c.id = course_id and (c.status = 'published' or public.lms_is_admin())));
create policy lms_assign_write  on public.lms_assignments for all to authenticated using (public.lms_is_admin()) with check (public.lms_is_admin());

-- Questions are readable (no answers); keys are admin-only. Learners get feedback only from lms_submit_quiz().
create policy lms_questions_read  on public.lms_questions for select to authenticated
  using (exists (select 1 from public.lms_courses c where c.id = course_id and (c.status = 'published' or public.lms_is_admin())));
create policy lms_questions_write on public.lms_questions for all to authenticated using (public.lms_is_admin()) with check (public.lms_is_admin());
create policy lms_keys_admin      on public.lms_question_keys for all to authenticated using (public.lms_is_admin()) with check (public.lms_is_admin());

-- Learner records: own rows, plus reviewers and admins. Other learners never see them.
create policy lms_attempts_read on public.lms_quiz_attempts for select to authenticated
  using (user_id = auth.uid() or public.lms_is_reviewer());
-- no insert/update/delete policy: attempts are created only by lms_submit_quiz()

create policy lms_sub_read   on public.lms_submissions for select to authenticated
  using (user_id = auth.uid() or public.lms_is_reviewer());
create policy lms_sub_insert on public.lms_submissions for insert to authenticated
  with check (user_id = auth.uid() and status = 'submitted' and rubric is null and feedback is null and reviewer_id is null);
-- review happens only through lms_review_submission()

create policy lms_lp_read   on public.lms_learner_profiles for select to authenticated using (user_id = auth.uid() or public.lms_is_reviewer());
create policy lms_lp_write  on public.lms_learner_profiles for insert to authenticated with check (user_id = auth.uid() and level = 0);
create policy lms_lp_update on public.lms_learner_profiles for update to authenticated using (user_id = auth.uid()) with check (user_id = auth.uid());

create policy lms_enr_read   on public.lms_enrollments for select to authenticated using (user_id = auth.uid() or public.lms_is_reviewer());
create policy lms_enr_insert on public.lms_enrollments for insert to authenticated
  with check (user_id = auth.uid() and exists (select 1 from public.lms_courses c where c.id = course_id and c.status = 'published'));
create policy lms_enr_delete on public.lms_enrollments for delete to authenticated using (user_id = auth.uid());

create policy lms_rev_read   on public.lms_lesson_reviews for select to authenticated using (user_id = auth.uid() or public.lms_is_reviewer());
create policy lms_rev_insert on public.lms_lesson_reviews for insert to authenticated
  with check (user_id = auth.uid() and exists (select 1 from public.lms_lessons l join public.lms_courses c on c.id = l.course_id where l.id = lesson_id and c.status = 'published'));
create policy lms_rev_delete on public.lms_lesson_reviews for delete to authenticated using (user_id = auth.uid());

create policy lms_wp_read   on public.lms_week_progress for select to authenticated using (user_id = auth.uid() or public.lms_is_reviewer());
create policy lms_wp_insert on public.lms_week_progress for insert to authenticated with check (user_id = auth.uid());
create policy lms_wp_delete on public.lms_week_progress for delete to authenticated using (user_id = auth.uid());

create policy lms_cert_read on public.lms_certificates for select to authenticated using (user_id = auth.uid() or public.lms_is_admin());
-- no write policy: certificates are issued only by lms_issue_certificate()

create policy lms_sess_read  on public.lms_sessions for select to authenticated using (true);
create policy lms_sess_write on public.lms_sessions for all to authenticated using (public.lms_is_admin()) with check (public.lms_is_admin());
create policy lms_att_read   on public.lms_session_attendance for select to authenticated using (user_id = auth.uid() or public.lms_is_reviewer());
create policy lms_att_insert on public.lms_session_attendance for insert to authenticated with check (user_id = auth.uid() and status = 'registered');
create policy lms_att_delete on public.lms_session_attendance for delete to authenticated using (user_id = auth.uid() and status = 'registered');
create policy lms_att_admin  on public.lms_session_attendance for update to authenticated using (public.lms_is_admin()) with check (public.lms_is_admin());

create policy lms_mentor_read  on public.lms_mentorships for select to authenticated
  using (mentor_id = auth.uid() or learner_id = auth.uid() or public.lms_is_admin());
create policy lms_mentor_write on public.lms_mentorships for all to authenticated using (public.lms_is_admin()) with check (public.lms_is_admin());
create policy lms_notes_read   on public.lms_mentor_notes for select to authenticated
  using (author_id = auth.uid()
         or exists (select 1 from public.lms_mentorships m where m.id = mentorship_id and m.learner_id = auth.uid() and shared));
create policy lms_notes_insert on public.lms_mentor_notes for insert to authenticated
  with check (author_id = auth.uid() and exists (select 1 from public.lms_mentorships m where m.id = mentorship_id and (m.mentor_id = auth.uid() or m.learner_id = auth.uid())));

-- ---- Server-side rules ------------------------------------------------------

-- Grades a course-end quiz. Objective answers are compared with keys the caller cannot read.
create or replace function public.lms_submit_quiz(p_course uuid, p_answers jsonb)
returns table (attempt_id uuid, attempt_no integer, score_percent numeric, passed boolean, pass_mark smallint, feedback jsonb)
language plpgsql security definer set search_path = public as $$
declare
  v_uid uuid := auth.uid();
  v_pass smallint;
  v_total integer := 0;
  v_ok integer := 0;
  v_fb jsonb := '[]'::jsonb;
  v_no integer;
  v_pct numeric(5,1);
  v_id uuid;
  q record;
  v_given jsonb;
  v_right boolean;
begin
  if v_uid is null then raise exception 'not signed in'; end if;
  select c.pass_mark into v_pass from lms_courses c where c.id = p_course and c.status = 'published';
  if v_pass is null then raise exception 'course not available'; end if;
  if jsonb_typeof(p_answers) <> 'object' then raise exception 'answers must be an object'; end if;

  for q in
    select qu.id, qu.qtype, k.correct, k.explanation
    from lms_questions qu join lms_question_keys k on k.question_id = qu.id
    where qu.course_id = p_course order by qu.sort_order
  loop
    v_total := v_total + 1;
    v_given := p_answers -> q.id::text;
    v_right := v_given is not null and v_given = q.correct;
    if v_right then v_ok := v_ok + 1; end if;
    v_fb := v_fb || jsonb_build_array(jsonb_build_object('question_id', q.id, 'correct', v_right, 'explanation', q.explanation));
  end loop;
  if v_total = 0 then raise exception 'this course has no quiz yet'; end if;

  v_pct := round((v_ok::numeric / v_total) * 100, 1);
  select coalesce(max(a.attempt_no), 0) + 1 into v_no from lms_quiz_attempts a where a.user_id = v_uid and a.course_id = p_course;
  insert into lms_quiz_attempts (user_id, course_id, attempt_no, answers, score_percent, pass_mark, passed, feedback)
  values (v_uid, p_course, v_no, p_answers, v_pct, v_pass, v_pct >= v_pass, v_fb)
  returning id into v_id;
  insert into lms_enrollments (user_id, course_id) values (v_uid, p_course) on conflict do nothing;

  return query select v_id, v_no, v_pct, v_pct >= v_pass, v_pass, v_fb;
end $$;

-- A reviewer approves or returns a learner's work with rubric ratings.
create or replace function public.lms_review_submission(p_submission uuid, p_status text, p_rubric jsonb, p_feedback text)
returns void language plpgsql security definer set search_path = public as $$
begin
  if not public.lms_is_reviewer() then raise exception 'not allowed'; end if;
  if p_status not in ('approved', 'needs_revision') then raise exception 'bad status'; end if;
  update lms_submissions s
     set status = p_status, rubric = p_rubric, feedback = p_feedback, reviewer_id = auth.uid(), reviewed_at = now()
   where s.id = p_submission and s.user_id <> auth.uid();   -- nobody reviews their own work
  if not found then raise exception 'submission not found or not reviewable'; end if;
  perform public.write_audit('lms.review', 'lms_submissions', p_submission::text, jsonb_build_object('status', p_status));
end $$;

-- Completion: required lessons reviewed, quiz passed, every required assignment's latest attempt approved.
create or replace function public.lms_course_status(p_course uuid, p_user uuid default auth.uid())
returns table (required_lessons integer, reviewed_lessons integer, best_quiz numeric, quiz_passed boolean,
               required_assignments integer, approved_assignments integer, complete boolean)
language plpgsql stable security definer set search_path = public as $$
declare
  v_pass smallint; v_rl integer; v_rv integer; v_best numeric; v_ra integer; v_aa integer;
begin
  if p_user <> auth.uid() and not public.lms_is_reviewer() then raise exception 'not allowed'; end if;
  select c.pass_mark into v_pass from lms_courses c where c.id = p_course;
  select count(*) into v_rl from lms_lessons l where l.course_id = p_course and l.required;
  select count(*) into v_rv from lms_lessons l join lms_lesson_reviews r on r.lesson_id = l.id and r.user_id = p_user
    where l.course_id = p_course and l.required;
  select max(a.score_percent) into v_best from lms_quiz_attempts a where a.user_id = p_user and a.course_id = p_course;
  select count(*) into v_ra from lms_assignments a where a.course_id = p_course and a.required;
  select count(*) into v_aa from lms_assignments a where a.course_id = p_course and a.required
    and (select s.status from lms_submissions s where s.assignment_id = a.id and s.user_id = p_user
         order by s.attempt_no desc limit 1) = 'approved';
  return query select v_rl, v_rv, v_best, coalesce(v_best >= v_pass, false), v_ra, v_aa,
    (v_rl > 0 and v_rv >= v_rl and coalesce(v_best >= v_pass, false) and v_aa >= v_ra);
end $$;

-- Issues a certificate only when the course is genuinely complete.
create or replace function public.lms_issue_certificate(p_course uuid)
returns text language plpgsql security definer set search_path = public as $$
declare v_uid uuid := auth.uid(); v_ident text; v_done boolean; v_demo boolean;
begin
  if v_uid is null then raise exception 'not signed in'; end if;
  select s.complete into v_done from public.lms_course_status(p_course, v_uid) s;
  if not coalesce(v_done, false) then raise exception 'course not complete'; end if;
  select identifier into v_ident from lms_certificates where user_id = v_uid and course_id = p_course;
  if v_ident is not null then return v_ident; end if;
  select (c.content_label = 'demo') into v_demo from lms_courses c where c.id = p_course;
  v_ident := 'NV-' || upper(substr(md5(gen_random_uuid()::text), 1, 10));
  insert into lms_certificates (user_id, course_id, identifier, is_demo) values (v_uid, p_course, v_ident, coalesce(v_demo, true));
  return v_ident;
end $$;

-- Verifies a certificate identifier without exposing anything beyond the minimum.
create or replace function public.lms_verify_certificate(p_identifier text)
returns table (valid boolean, learner text, course_code text, course_title text, issued_at timestamptz, is_demo boolean)
language sql stable security definer set search_path = public as $$
  select true, p.full_name, c.code, c.title, ce.issued_at, ce.is_demo
  from lms_certificates ce join lms_courses c on c.id = ce.course_id join profiles p on p.id = ce.user_id
  where ce.identifier = upper(trim(p_identifier))
$$;

-- Aggregate analytics for admins, calculated from data (no per-learner detail).
create or replace function public.lms_analytics()
returns jsonb language plpgsql stable security definer set search_path = public as $$
declare r jsonb;
begin
  if not public.lms_is_admin() then raise exception 'not allowed'; end if;
  select jsonb_build_object(
    'enrolled_learners', (select count(distinct user_id) from lms_enrollments),
    'enrolments',        (select count(*) from lms_enrollments),
    'certificates',      (select count(*) from lms_certificates),
    'review_queue',      (select count(*) from lms_submissions where status = 'submitted'),
    'quiz_attempts',     (select count(*) from lms_quiz_attempts),
    'pass_rate',         (select case when count(*) = 0 then null else round(100.0 * count(*) filter (where passed) / count(*), 1) end from lms_quiz_attempts),
    'by_school', coalesce((
      select jsonb_agg(jsonb_build_object('school', s.name, 'courses', s.n,
             'enrolments', coalesce(e.n, 0), 'attempts', coalesce(a.n, 0), 'passes', coalesce(a.p, 0)) order by s.sort_order)
      from (select sc.id, sc.name, sc.sort_order, count(c.id) n from lms_schools sc left join lms_courses c on c.school_id = sc.id group by sc.id) s
      left join (select c.school_id, count(*) n from lms_enrollments en join lms_courses c on c.id = en.course_id group by 1) e on e.school_id = s.id
      left join (select c.school_id, count(*) n, count(*) filter (where qa.passed) p from lms_quiz_attempts qa join lms_courses c on c.id = qa.course_id group by 1) a on a.school_id = s.id
    ), '[]'::jsonb)
  ) into r;
  return r;
end $$;

-- Function access: signed-in users only.
revoke execute on function public.lms_submit_quiz(uuid, jsonb), public.lms_review_submission(uuid, text, jsonb, text),
  public.lms_course_status(uuid, uuid), public.lms_issue_certificate(uuid), public.lms_verify_certificate(text),
  public.lms_analytics(), public.lms_is_admin(), public.lms_is_reviewer(), public.lms_is_mentor_of(uuid) from public, anon;
grant execute on function public.lms_submit_quiz(uuid, jsonb), public.lms_review_submission(uuid, text, jsonb, text),
  public.lms_course_status(uuid, uuid), public.lms_issue_certificate(uuid), public.lms_verify_certificate(text),
  public.lms_analytics(), public.lms_is_admin(), public.lms_is_reviewer(), public.lms_is_mentor_of(uuid) to authenticated;

-- Table grants: learners cannot write attempts, certificates or keys directly.
revoke insert, update, delete on public.lms_quiz_attempts, public.lms_certificates from authenticated, anon;
revoke all on public.lms_question_keys from anon;
revoke update on public.lms_submissions from authenticated, anon;
