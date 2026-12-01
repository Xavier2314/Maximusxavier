-- Network Varsity: 62 courses and their lessons, from the LMS seed (website/src/lms).
-- Lesson notes and quiz questions are DRAFT/DEMO content to be replaced by trainers.
-- Courses awaiting official approval (company, product, compensation) are 'coming_soon'.
insert into public.courses (slug, category, title, description, level, status, sort_order) values ('bf-001', 'nv_business_foundation'::public.course_category, 'Network Varsity Orientation', 'BF-001 · Network Varsity Orientation (BF-001). Topics: Platform navigation; learning rules; support channels; course structure; learner expectations. Evidence: Complete an orientation checklist and platform navigation task.', 'beginner', 'published'::public.course_status, 0) on conflict (slug) do update set category = excluded.category, title = excluded.title, description = excluded.description, level = excluded.level, status = excluded.status, sort_order = excluded.sort_order, updated_at = now();
delete from public.lessons where course_id = (select id from public.courses where slug = 'bf-001');
insert into public.lessons (course_id, title, content, duration_minutes, sort_order) values
  ((select id from public.courses where slug = 'bf-001'), 'Platform navigation', '## Module 1: Platform navigation; Learning rules

**What you''ll learn**

- Describe and apply: Platform navigation.

this lesson covers ''Platform navigation'' as listed in the BF-001 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''Platform navigation'' applies to your own situation.

Training video coming soon.', null, 1),
  ((select id from public.courses where slug = 'bf-001'), 'Learning rules', '## Module 1: Platform navigation; Learning rules

**What you''ll learn**

- Describe and apply: learning rules.

this lesson covers ''learning rules'' as listed in the BF-001 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''learning rules'' applies to your own situation.

Training video coming soon.', null, 2),
  ((select id from public.courses where slug = 'bf-001'), 'Support channels', '## Module 2: Support channels; Course structure

**What you''ll learn**

- Describe and apply: support channels.

this lesson covers ''support channels'' as listed in the BF-001 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''support channels'' applies to your own situation.

Training video coming soon.', null, 3),
  ((select id from public.courses where slug = 'bf-001'), 'Course structure', '## Module 2: Support channels; Course structure

**What you''ll learn**

- Describe and apply: course structure.

this lesson covers ''course structure'' as listed in the BF-001 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''course structure'' applies to your own situation.

Training video coming soon.', null, 4),
  ((select id from public.courses where slug = 'bf-001'), 'Learner expectations', '## Module 3: Learner expectations

**What you''ll learn**

- Describe and apply: learner expectations.

this lesson covers ''learner expectations'' as listed in the BF-001 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''learner expectations'' applies to your own situation.

Training video coming soon.', null, 5),
  ((select id from public.courses where slug = 'bf-001'), 'Course check-in & practical task', '## Course check-in

**Knowledge check** — 5 questions, pass mark 80%. Your trainer will run this with you.

**Short response**

In your own words, explain how two topics from BF-001 connect, using an example from your own situation.

**Reflection**

What was most useful in BF-001, what is still unclear, and what is your next action?

**Practical task**

Complete an orientation checklist and platform navigation task.

Share your written work and practical task with your trainer or team leader for review.', null, 6);
insert into public.courses (slug, category, title, description, level, status, sort_order) values ('bf-002', 'nv_business_foundation'::public.course_category, 'Understanding the 2-in-1 Business Model', 'BF-002 · Understanding the 2-in-1 Business Model (BF-002). Topics: Freelancing and network marketing; differences in activities and revenue models; how the pathways can complement one another; realistic expectations. Evidence: Explain both pathways and map a personal learning objective.', 'beginner', 'published'::public.course_status, 1) on conflict (slug) do update set category = excluded.category, title = excluded.title, description = excluded.description, level = excluded.level, status = excluded.status, sort_order = excluded.sort_order, updated_at = now();
delete from public.lessons where course_id = (select id from public.courses where slug = 'bf-002');
insert into public.lessons (course_id, title, content, duration_minutes, sort_order) values
  ((select id from public.courses where slug = 'bf-002'), 'Freelancing and network marketing', '## Module 1: Freelancing and network marketing; Differences in activities and revenue models

**What you''ll learn**

- Describe and apply: Freelancing and network marketing.

this lesson covers ''Freelancing and network marketing'' as listed in the BF-002 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''Freelancing and network marketing'' applies to your own situation.

Training video coming soon.', null, 1),
  ((select id from public.courses where slug = 'bf-002'), 'Differences in activities and revenue models', '## Module 1: Freelancing and network marketing; Differences in activities and revenue models

**What you''ll learn**

- Describe and apply: differences in activities and revenue models.

this lesson covers ''differences in activities and revenue models'' as listed in the BF-002 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''differences in activities and revenue models'' applies to your own situation.

Training video coming soon.', null, 2),
  ((select id from public.courses where slug = 'bf-002'), 'How the pathways can complement one another', '## Module 2: How the pathways can complement one another; Realistic expectations

**What you''ll learn**

- Describe and apply: how the pathways can complement one another.

this lesson covers ''how the pathways can complement one another'' as listed in the BF-002 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''how the pathways can complement one another'' applies to your own situation.

Training video coming soon.', null, 3),
  ((select id from public.courses where slug = 'bf-002'), 'Realistic expectations', '## Module 2: How the pathways can complement one another; Realistic expectations

**What you''ll learn**

- Describe and apply: realistic expectations.

this lesson covers ''realistic expectations'' as listed in the BF-002 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''realistic expectations'' applies to your own situation.

Training video coming soon.', null, 4),
  ((select id from public.courses where slug = 'bf-002'), 'Course check-in & practical task', '## Course check-in

**Knowledge check** — 5 questions, pass mark 80%. Your trainer will run this with you.

**Short response**

In your own words, explain how two topics from BF-002 connect, using an example from your own situation.

**Reflection**

What was most useful in BF-002, what is still unclear, and what is your next action?

**Practical task**

Explain both pathways and map a personal learning objective.

Share your written work and practical task with your trainer or team leader for review.', null, 5);
insert into public.courses (slug, category, title, description, level, status, sort_order) values ('bf-003', 'nv_business_foundation'::public.course_category, 'Business Fundamentals & the ESBI Quadrant', 'BF-003 · Business Fundamentals & the ESBI Quadrant (BF-003). Topics: Employment, self-employment, business ownership and investing as a learning framework; risks and responsibilities of each. Evidence: Complete a personal business-model reflection.', 'beginner', 'published'::public.course_status, 2) on conflict (slug) do update set category = excluded.category, title = excluded.title, description = excluded.description, level = excluded.level, status = excluded.status, sort_order = excluded.sort_order, updated_at = now();
delete from public.lessons where course_id = (select id from public.courses where slug = 'bf-003');
insert into public.lessons (course_id, title, content, duration_minutes, sort_order) values
  ((select id from public.courses where slug = 'bf-003'), 'Employment, self-employment, business ownership and investing as a learning framework', '## Module 1: Employment, self-employment, business ownership and investing as a learning framework; Risks and responsibilit

**What you''ll learn**

- Describe and apply: Employment, self-employment, business ownership and investing as a learning framework.

this lesson covers ''Employment, self-employment, business ownership and investing as a learning framework'' as listed in the BF-003 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''Employment, self-employment, business ownership and investing as a learning framework'' applies to your own situation.

Training video coming soon.', null, 1),
  ((select id from public.courses where slug = 'bf-003'), 'Risks and responsibilities of each', '## Module 1: Employment, self-employment, business ownership and investing as a learning framework; Risks and responsibilit

**What you''ll learn**

- Describe and apply: risks and responsibilities of each.

this lesson covers ''risks and responsibilities of each'' as listed in the BF-003 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''risks and responsibilities of each'' applies to your own situation.

Training video coming soon.', null, 2),
  ((select id from public.courses where slug = 'bf-003'), 'Course check-in & practical task', '## Course check-in

**Knowledge check** — 5 questions, pass mark 80%. Your trainer will run this with you.

**Short response**

In your own words, explain how two topics from BF-003 connect, using an example from your own situation.

**Reflection**

What was most useful in BF-003, what is still unclear, and what is your next action?

**Practical task**

Complete a personal business-model reflection.

Share your written work and practical task with your trainer or team leader for review.', null, 3);
insert into public.courses (slug, category, title, description, level, status, sort_order) values ('bf-004', 'nv_business_foundation'::public.course_category, 'Company, Product & Service Knowledge', 'BF-004 · Company, Product & Service Knowledge (BF-004). Topics: Company background using approved materials; product range; intended use; customer needs; product information boundaries; where to find official updates. Evidence: Product knowledge assessment using approved company sources.', 'beginner', 'coming_soon'::public.course_status, 3) on conflict (slug) do update set category = excluded.category, title = excluded.title, description = excluded.description, level = excluded.level, status = excluded.status, sort_order = excluded.sort_order, updated_at = now();
delete from public.lessons where course_id = (select id from public.courses where slug = 'bf-004');
insert into public.lessons (course_id, title, content, duration_minutes, sort_order) values
  ((select id from public.courses where slug = 'bf-004'), 'Company background using approved materials', '## Module 1: Company background using approved materials; Product range

**What you''ll learn**

- Describe and apply: Company background using approved materials.

this lesson covers ''Company background using approved materials'' as listed in the BF-004 curriculum. Trainer-authored content to replace this text. Company, product or compensation facts must come only from approved official materials.

**Practice**

Write 3 to 5 sentences showing how ''Company background using approved materials'' applies to your own situation.

Training video coming soon.', null, 1),
  ((select id from public.courses where slug = 'bf-004'), 'Product range', '## Module 1: Company background using approved materials; Product range

**What you''ll learn**

- Describe and apply: product range.

this lesson covers ''product range'' as listed in the BF-004 curriculum. Trainer-authored content to replace this text. Company, product or compensation facts must come only from approved official materials.

**Practice**

Write 3 to 5 sentences showing how ''product range'' applies to your own situation.

Training video coming soon.', null, 2),
  ((select id from public.courses where slug = 'bf-004'), 'Intended use', '## Module 2: Intended use; Customer needs

**What you''ll learn**

- Describe and apply: intended use.

this lesson covers ''intended use'' as listed in the BF-004 curriculum. Trainer-authored content to replace this text. Company, product or compensation facts must come only from approved official materials.

**Practice**

Write 3 to 5 sentences showing how ''intended use'' applies to your own situation.

Training video coming soon.', null, 3),
  ((select id from public.courses where slug = 'bf-004'), 'Customer needs', '## Module 2: Intended use; Customer needs

**What you''ll learn**

- Describe and apply: customer needs.

this lesson covers ''customer needs'' as listed in the BF-004 curriculum. Trainer-authored content to replace this text. Company, product or compensation facts must come only from approved official materials.

**Practice**

Write 3 to 5 sentences showing how ''customer needs'' applies to your own situation.

Training video coming soon.', null, 4),
  ((select id from public.courses where slug = 'bf-004'), 'Product information boundaries', '## Module 3: Product information boundaries; Where to find official updates

**What you''ll learn**

- Describe and apply: product information boundaries.

this lesson covers ''product information boundaries'' as listed in the BF-004 curriculum. Trainer-authored content to replace this text. Company, product or compensation facts must come only from approved official materials.

**Practice**

Write 3 to 5 sentences showing how ''product information boundaries'' applies to your own situation.

Training video coming soon.', null, 5),
  ((select id from public.courses where slug = 'bf-004'), 'Where to find official updates', '## Module 3: Product information boundaries; Where to find official updates

**What you''ll learn**

- Describe and apply: where to find official updates.

this lesson covers ''where to find official updates'' as listed in the BF-004 curriculum. Trainer-authored content to replace this text. Company, product or compensation facts must come only from approved official materials.

**Practice**

Write 3 to 5 sentences showing how ''where to find official updates'' applies to your own situation.

Training video coming soon.', null, 6),
  ((select id from public.courses where slug = 'bf-004'), 'Course check-in & practical task', '## Course check-in

**Knowledge check** — 5 questions, pass mark 80%. Your trainer will run this with you.

**Short response**

In your own words, explain how two topics from BF-004 connect, using an example from your own situation.

**Reflection**

What was most useful in BF-004, what is still unclear, and what is your next action?

**Practical task**

Product knowledge assessment using approved company sources.

Share your written work and practical task with your trainer or team leader for review.', null, 7);
insert into public.courses (slug, category, title, description, level, status, sort_order) values ('bf-005', 'nv_business_foundation'::public.course_category, 'Compensation Plan Literacy', 'BF-005 · Compensation Plan Literacy (BF-005). Topics: How to read official plan documents; terminology; qualifications; commissions and conditions; common misunderstandings; no guaranteed-income claims. Evidence: Explain the plan using an approved case study.', 'beginner', 'coming_soon'::public.course_status, 4) on conflict (slug) do update set category = excluded.category, title = excluded.title, description = excluded.description, level = excluded.level, status = excluded.status, sort_order = excluded.sort_order, updated_at = now();
delete from public.lessons where course_id = (select id from public.courses where slug = 'bf-005');
insert into public.lessons (course_id, title, content, duration_minutes, sort_order) values
  ((select id from public.courses where slug = 'bf-005'), 'How to read official plan documents', '## Module 1: How to read official plan documents; Terminology

**What you''ll learn**

- Describe and apply: How to read official plan documents.

this lesson covers ''How to read official plan documents'' as listed in the BF-005 curriculum. Trainer-authored content to replace this text. Company, product or compensation facts must come only from approved official materials.

**Practice**

Write 3 to 5 sentences showing how ''How to read official plan documents'' applies to your own situation.

Training video coming soon.', null, 1),
  ((select id from public.courses where slug = 'bf-005'), 'Terminology', '## Module 1: How to read official plan documents; Terminology

**What you''ll learn**

- Describe and apply: terminology.

this lesson covers ''terminology'' as listed in the BF-005 curriculum. Trainer-authored content to replace this text. Company, product or compensation facts must come only from approved official materials.

**Practice**

Write 3 to 5 sentences showing how ''terminology'' applies to your own situation.

Training video coming soon.', null, 2),
  ((select id from public.courses where slug = 'bf-005'), 'Qualifications', '## Module 2: Qualifications; Commissions and conditions

**What you''ll learn**

- Describe and apply: qualifications.

this lesson covers ''qualifications'' as listed in the BF-005 curriculum. Trainer-authored content to replace this text. Company, product or compensation facts must come only from approved official materials.

**Practice**

Write 3 to 5 sentences showing how ''qualifications'' applies to your own situation.

Training video coming soon.', null, 3),
  ((select id from public.courses where slug = 'bf-005'), 'Commissions and conditions', '## Module 2: Qualifications; Commissions and conditions

**What you''ll learn**

- Describe and apply: commissions and conditions.

this lesson covers ''commissions and conditions'' as listed in the BF-005 curriculum. Trainer-authored content to replace this text. Company, product or compensation facts must come only from approved official materials.

**Practice**

Write 3 to 5 sentences showing how ''commissions and conditions'' applies to your own situation.

Training video coming soon.', null, 4),
  ((select id from public.courses where slug = 'bf-005'), 'Common misunderstandings', '## Module 3: Common misunderstandings; No guaranteed-income claims

**What you''ll learn**

- Describe and apply: common misunderstandings.

this lesson covers ''common misunderstandings'' as listed in the BF-005 curriculum. Trainer-authored content to replace this text. Company, product or compensation facts must come only from approved official materials.

**Practice**

Write 3 to 5 sentences showing how ''common misunderstandings'' applies to your own situation.

Training video coming soon.', null, 5),
  ((select id from public.courses where slug = 'bf-005'), 'No guaranteed-income claims', '## Module 3: Common misunderstandings; No guaranteed-income claims

**What you''ll learn**

- Describe and apply: no guaranteed-income claims.

this lesson covers ''no guaranteed-income claims'' as listed in the BF-005 curriculum. Trainer-authored content to replace this text. Company, product or compensation facts must come only from approved official materials.

**Practice**

Write 3 to 5 sentences showing how ''no guaranteed-income claims'' applies to your own situation.

Training video coming soon.', null, 6),
  ((select id from public.courses where slug = 'bf-005'), 'Course check-in & practical task', '## Course check-in

**Knowledge check** — 5 questions, pass mark 80%. Your trainer will run this with you.

**Short response**

In your own words, explain how two topics from BF-005 connect, using an example from your own situation.

**Reflection**

What was most useful in BF-005, what is still unclear, and what is your next action?

**Practical task**

Explain the plan using an approved case study.

Share your written work and practical task with your trainer or team leader for review.', null, 7);
insert into public.courses (slug, category, title, description, level, status, sort_order) values ('bf-006', 'nv_business_foundation'::public.course_category, 'Professional Conduct, Ethics & Compliance', 'BF-006 · Professional Conduct, Ethics & Compliance (BF-006). Topics: Truthful representation; consent; privacy; respectful communication; platform rules; product and income-claim boundaries; escalation routes. Evidence: Review scenarios and identify compliant responses.', 'beginner', 'published'::public.course_status, 5) on conflict (slug) do update set category = excluded.category, title = excluded.title, description = excluded.description, level = excluded.level, status = excluded.status, sort_order = excluded.sort_order, updated_at = now();
delete from public.lessons where course_id = (select id from public.courses where slug = 'bf-006');
insert into public.lessons (course_id, title, content, duration_minutes, sort_order) values
  ((select id from public.courses where slug = 'bf-006'), 'Truthful representation', '## Module 1: Truthful representation; Consent

**What you''ll learn**

- Describe and apply: Truthful representation.

this lesson covers ''Truthful representation'' as listed in the BF-006 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''Truthful representation'' applies to your own situation.

Training video coming soon.', null, 1),
  ((select id from public.courses where slug = 'bf-006'), 'Consent', '## Module 1: Truthful representation; Consent

**What you''ll learn**

- Describe and apply: consent.

this lesson covers ''consent'' as listed in the BF-006 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''consent'' applies to your own situation.

Training video coming soon.', null, 2),
  ((select id from public.courses where slug = 'bf-006'), 'Privacy', '## Module 2: Privacy; Respectful communication

**What you''ll learn**

- Describe and apply: privacy.

this lesson covers ''privacy'' as listed in the BF-006 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''privacy'' applies to your own situation.

Training video coming soon.', null, 3),
  ((select id from public.courses where slug = 'bf-006'), 'Respectful communication', '## Module 2: Privacy; Respectful communication

**What you''ll learn**

- Describe and apply: respectful communication.

this lesson covers ''respectful communication'' as listed in the BF-006 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''respectful communication'' applies to your own situation.

Training video coming soon.', null, 4),
  ((select id from public.courses where slug = 'bf-006'), 'Platform rules', '## Module 3: Platform rules; Product and income-claim boundaries

**What you''ll learn**

- Describe and apply: platform rules.

this lesson covers ''platform rules'' as listed in the BF-006 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''platform rules'' applies to your own situation.

Training video coming soon.', null, 5),
  ((select id from public.courses where slug = 'bf-006'), 'Product and income-claim boundaries', '## Module 3: Platform rules; Product and income-claim boundaries

**What you''ll learn**

- Describe and apply: product and income-claim boundaries.

this lesson covers ''product and income-claim boundaries'' as listed in the BF-006 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''product and income-claim boundaries'' applies to your own situation.

Training video coming soon.', null, 6),
  ((select id from public.courses where slug = 'bf-006'), 'Escalation routes', '## Module 4: Escalation routes

**What you''ll learn**

- Describe and apply: escalation routes.

this lesson covers ''escalation routes'' as listed in the BF-006 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''escalation routes'' applies to your own situation.

Training video coming soon.', null, 7),
  ((select id from public.courses where slug = 'bf-006'), 'Course check-in & practical task', '## Course check-in

**Knowledge check** — 5 questions, pass mark 80%. Your trainer will run this with you.

**Short response**

In your own words, explain how two topics from BF-006 connect, using an example from your own situation.

**Reflection**

What was most useful in BF-006, what is still unclear, and what is your next action?

**Practical task**

Review scenarios and identify compliant responses.

Share your written work and practical task with your trainer or team leader for review.', null, 8);
insert into public.courses (slug, category, title, description, level, status, sort_order) values ('fd-101', 'nv_freelancing_digital_career'::public.course_category, 'Introduction to Freelancing', 'FD-101 · Introduction to Freelancing (FD-101). Topics: Freelance work models; services versus employment; client expectations; advantages, limitations and responsibilities. Evidence: Create a personal freelancing readiness statement.', 'beginner', 'published'::public.course_status, 106) on conflict (slug) do update set category = excluded.category, title = excluded.title, description = excluded.description, level = excluded.level, status = excluded.status, sort_order = excluded.sort_order, updated_at = now();
delete from public.lessons where course_id = (select id from public.courses where slug = 'fd-101');
insert into public.lessons (course_id, title, content, duration_minutes, sort_order) values
  ((select id from public.courses where slug = 'fd-101'), 'Freelance work models', '## Module 1: Freelance work models; Services versus employment

**What you''ll learn**

- Describe and apply: Freelance work models.

this lesson covers ''Freelance work models'' as listed in the FD-101 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''Freelance work models'' applies to your own situation.

Training video coming soon.', null, 1),
  ((select id from public.courses where slug = 'fd-101'), 'Services versus employment', '## Module 1: Freelance work models; Services versus employment

**What you''ll learn**

- Describe and apply: services versus employment.

this lesson covers ''services versus employment'' as listed in the FD-101 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''services versus employment'' applies to your own situation.

Training video coming soon.', null, 2),
  ((select id from public.courses where slug = 'fd-101'), 'Client expectations', '## Module 2: Client expectations; Advantages, limitations and responsibilities

**What you''ll learn**

- Describe and apply: client expectations.

this lesson covers ''client expectations'' as listed in the FD-101 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''client expectations'' applies to your own situation.

Training video coming soon.', null, 3),
  ((select id from public.courses where slug = 'fd-101'), 'Advantages, limitations and responsibilities', '## Module 2: Client expectations; Advantages, limitations and responsibilities

**What you''ll learn**

- Describe and apply: advantages, limitations and responsibilities.

this lesson covers ''advantages, limitations and responsibilities'' as listed in the FD-101 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''advantages, limitations and responsibilities'' applies to your own situation.

Training video coming soon.', null, 4),
  ((select id from public.courses where slug = 'fd-101'), 'Course check-in & practical task', '## Course check-in

**Knowledge check** — 5 questions, pass mark 80%. Your trainer will run this with you.

**Short response**

In your own words, explain how two topics from FD-101 connect, using an example from your own situation.

**Reflection**

What was most useful in FD-101, what is still unclear, and what is your next action?

**Practical task**

Create a personal freelancing readiness statement.

Share your written work and practical task with your trainer or team leader for review.', null, 5);
insert into public.courses (slug, category, title, description, level, status, sort_order) values ('fd-102', 'nv_freelancing_digital_career'::public.course_category, 'Choosing a Marketable Skill', 'FD-102 · Choosing a Marketable Skill (FD-102). Topics: Strengths and interests; market research; skill demand; learning effort; selecting a realistic starting niche. Evidence: Submit a skill-selection rationale.', 'beginner', 'published'::public.course_status, 107) on conflict (slug) do update set category = excluded.category, title = excluded.title, description = excluded.description, level = excluded.level, status = excluded.status, sort_order = excluded.sort_order, updated_at = now();
delete from public.lessons where course_id = (select id from public.courses where slug = 'fd-102');
insert into public.lessons (course_id, title, content, duration_minutes, sort_order) values
  ((select id from public.courses where slug = 'fd-102'), 'Strengths and interests', '## Module 1: Strengths and interests; Market research

**What you''ll learn**

- Describe and apply: Strengths and interests.

this lesson covers ''Strengths and interests'' as listed in the FD-102 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''Strengths and interests'' applies to your own situation.

Training video coming soon.', null, 1),
  ((select id from public.courses where slug = 'fd-102'), 'Market research', '## Module 1: Strengths and interests; Market research

**What you''ll learn**

- Describe and apply: market research.

this lesson covers ''market research'' as listed in the FD-102 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''market research'' applies to your own situation.

Training video coming soon.', null, 2),
  ((select id from public.courses where slug = 'fd-102'), 'Skill demand', '## Module 2: Skill demand; Learning effort

**What you''ll learn**

- Describe and apply: skill demand.

this lesson covers ''skill demand'' as listed in the FD-102 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''skill demand'' applies to your own situation.

Training video coming soon.', null, 3),
  ((select id from public.courses where slug = 'fd-102'), 'Learning effort', '## Module 2: Skill demand; Learning effort

**What you''ll learn**

- Describe and apply: learning effort.

this lesson covers ''learning effort'' as listed in the FD-102 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''learning effort'' applies to your own situation.

Training video coming soon.', null, 4),
  ((select id from public.courses where slug = 'fd-102'), 'Selecting a realistic starting niche', '## Module 3: Selecting a realistic starting niche

**What you''ll learn**

- Describe and apply: selecting a realistic starting niche.

this lesson covers ''selecting a realistic starting niche'' as listed in the FD-102 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''selecting a realistic starting niche'' applies to your own situation.

Training video coming soon.', null, 5),
  ((select id from public.courses where slug = 'fd-102'), 'Course check-in & practical task', '## Course check-in

**Knowledge check** — 5 questions, pass mark 80%. Your trainer will run this with you.

**Short response**

In your own words, explain how two topics from FD-102 connect, using an example from your own situation.

**Reflection**

What was most useful in FD-102, what is still unclear, and what is your next action?

**Practical task**

Submit a skill-selection rationale.

Share your written work and practical task with your trainer or team leader for review.', null, 6);
insert into public.courses (slug, category, title, description, level, status, sort_order) values ('fd-103', 'nv_freelancing_digital_career'::public.course_category, 'Freelance Platforms & Marketplace Literacy', 'FD-103 · Freelance Platforms & Marketplace Literacy (FD-103). Topics: Fiverr, Upwork and other relevant platforms; platform rules; profiles; service listings; fees; safe communication. Evidence: Compare two platforms and outline a compliant profile.', 'beginner', 'published'::public.course_status, 108) on conflict (slug) do update set category = excluded.category, title = excluded.title, description = excluded.description, level = excluded.level, status = excluded.status, sort_order = excluded.sort_order, updated_at = now();
delete from public.lessons where course_id = (select id from public.courses where slug = 'fd-103');
insert into public.lessons (course_id, title, content, duration_minutes, sort_order) values
  ((select id from public.courses where slug = 'fd-103'), 'Fiverr, Upwork and other relevant platforms', '## Module 1: Fiverr, Upwork and other relevant platforms; Platform rules

**What you''ll learn**

- Describe and apply: Fiverr, Upwork and other relevant platforms.

this lesson covers ''Fiverr, Upwork and other relevant platforms'' as listed in the FD-103 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''Fiverr, Upwork and other relevant platforms'' applies to your own situation.

Training video coming soon.', null, 1),
  ((select id from public.courses where slug = 'fd-103'), 'Platform rules', '## Module 1: Fiverr, Upwork and other relevant platforms; Platform rules

**What you''ll learn**

- Describe and apply: platform rules.

this lesson covers ''platform rules'' as listed in the FD-103 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''platform rules'' applies to your own situation.

Training video coming soon.', null, 2),
  ((select id from public.courses where slug = 'fd-103'), 'Profiles', '## Module 2: Profiles; Service listings

**What you''ll learn**

- Describe and apply: profiles.

this lesson covers ''profiles'' as listed in the FD-103 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''profiles'' applies to your own situation.

Training video coming soon.', null, 3),
  ((select id from public.courses where slug = 'fd-103'), 'Service listings', '## Module 2: Profiles; Service listings

**What you''ll learn**

- Describe and apply: service listings.

this lesson covers ''service listings'' as listed in the FD-103 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''service listings'' applies to your own situation.

Training video coming soon.', null, 4),
  ((select id from public.courses where slug = 'fd-103'), 'Fees', '## Module 3: Fees; Safe communication

**What you''ll learn**

- Describe and apply: fees.

this lesson covers ''fees'' as listed in the FD-103 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''fees'' applies to your own situation.

Training video coming soon.', null, 5),
  ((select id from public.courses where slug = 'fd-103'), 'Safe communication', '## Module 3: Fees; Safe communication

**What you''ll learn**

- Describe and apply: safe communication.

this lesson covers ''safe communication'' as listed in the FD-103 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''safe communication'' applies to your own situation.

Training video coming soon.', null, 6),
  ((select id from public.courses where slug = 'fd-103'), 'Course check-in & practical task', '## Course check-in

**Knowledge check** — 5 questions, pass mark 80%. Your trainer will run this with you.

**Short response**

In your own words, explain how two topics from FD-103 connect, using an example from your own situation.

**Reflection**

What was most useful in FD-103, what is still unclear, and what is your next action?

**Practical task**

Compare two platforms and outline a compliant profile.

Share your written work and practical task with your trainer or team leader for review.', null, 7);
insert into public.courses (slug, category, title, description, level, status, sort_order) values ('fd-104', 'nv_freelancing_digital_career'::public.course_category, 'Professional Profile & Portfolio', 'FD-104 · Professional Profile & Portfolio (FD-104). Topics: Positioning; profile headline and summary; service descriptions; work samples; case studies; portfolio ethics. Evidence: Publish or draft a complete professional profile and portfolio plan.', 'beginner', 'published'::public.course_status, 109) on conflict (slug) do update set category = excluded.category, title = excluded.title, description = excluded.description, level = excluded.level, status = excluded.status, sort_order = excluded.sort_order, updated_at = now();
delete from public.lessons where course_id = (select id from public.courses where slug = 'fd-104');
insert into public.lessons (course_id, title, content, duration_minutes, sort_order) values
  ((select id from public.courses where slug = 'fd-104'), 'Positioning', '## Module 1: Positioning; Profile headline and summary

**What you''ll learn**

- Describe and apply: Positioning.

this lesson covers ''Positioning'' as listed in the FD-104 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''Positioning'' applies to your own situation.

Training video coming soon.', null, 1),
  ((select id from public.courses where slug = 'fd-104'), 'Profile headline and summary', '## Module 1: Positioning; Profile headline and summary

**What you''ll learn**

- Describe and apply: profile headline and summary.

this lesson covers ''profile headline and summary'' as listed in the FD-104 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''profile headline and summary'' applies to your own situation.

Training video coming soon.', null, 2),
  ((select id from public.courses where slug = 'fd-104'), 'Service descriptions', '## Module 2: Service descriptions; Work samples

**What you''ll learn**

- Describe and apply: service descriptions.

this lesson covers ''service descriptions'' as listed in the FD-104 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''service descriptions'' applies to your own situation.

Training video coming soon.', null, 3),
  ((select id from public.courses where slug = 'fd-104'), 'Work samples', '## Module 2: Service descriptions; Work samples

**What you''ll learn**

- Describe and apply: work samples.

this lesson covers ''work samples'' as listed in the FD-104 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''work samples'' applies to your own situation.

Training video coming soon.', null, 4),
  ((select id from public.courses where slug = 'fd-104'), 'Case studies', '## Module 3: Case studies; Portfolio ethics

**What you''ll learn**

- Describe and apply: case studies.

this lesson covers ''case studies'' as listed in the FD-104 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''case studies'' applies to your own situation.

Training video coming soon.', null, 5),
  ((select id from public.courses where slug = 'fd-104'), 'Portfolio ethics', '## Module 3: Case studies; Portfolio ethics

**What you''ll learn**

- Describe and apply: portfolio ethics.

this lesson covers ''portfolio ethics'' as listed in the FD-104 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''portfolio ethics'' applies to your own situation.

Training video coming soon.', null, 6),
  ((select id from public.courses where slug = 'fd-104'), 'Course check-in & practical task', '## Course check-in

**Knowledge check** — 5 questions, pass mark 80%. Your trainer will run this with you.

**Short response**

In your own words, explain how two topics from FD-104 connect, using an example from your own situation.

**Reflection**

What was most useful in FD-104, what is still unclear, and what is your next action?

**Practical task**

Publish or draft a complete professional profile and portfolio plan.

Share your written work and practical task with your trainer or team leader for review.', null, 7);
insert into public.courses (slug, category, title, description, level, status, sort_order) values ('fd-105', 'nv_freelancing_digital_career'::public.course_category, 'Finding and Researching Opportunities', 'FD-105 · Finding and Researching Opportunities (FD-105). Topics: Job-board research; Google Maps and public business research; social platforms; niche research; qualification of leads; privacy and anti-spam principles. Evidence: Build a researched opportunity list with relevance notes.', 'intermediate', 'published'::public.course_status, 110) on conflict (slug) do update set category = excluded.category, title = excluded.title, description = excluded.description, level = excluded.level, status = excluded.status, sort_order = excluded.sort_order, updated_at = now();
delete from public.lessons where course_id = (select id from public.courses where slug = 'fd-105');
insert into public.lessons (course_id, title, content, duration_minutes, sort_order) values
  ((select id from public.courses where slug = 'fd-105'), 'Job-board research', '## Module 1: Job-board research; Google Maps and public business research

**What you''ll learn**

- Describe and apply: Job-board research.

this lesson covers ''Job-board research'' as listed in the FD-105 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''Job-board research'' applies to your own situation.

Training video coming soon.', null, 1),
  ((select id from public.courses where slug = 'fd-105'), 'Google Maps and public business research', '## Module 1: Job-board research; Google Maps and public business research

**What you''ll learn**

- Describe and apply: Google Maps and public business research.

this lesson covers ''Google Maps and public business research'' as listed in the FD-105 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''Google Maps and public business research'' applies to your own situation.

Training video coming soon.', null, 2),
  ((select id from public.courses where slug = 'fd-105'), 'Social platforms', '## Module 2: Social platforms; Niche research

**What you''ll learn**

- Describe and apply: social platforms.

this lesson covers ''social platforms'' as listed in the FD-105 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''social platforms'' applies to your own situation.

Training video coming soon.', null, 3),
  ((select id from public.courses where slug = 'fd-105'), 'Niche research', '## Module 2: Social platforms; Niche research

**What you''ll learn**

- Describe and apply: niche research.

this lesson covers ''niche research'' as listed in the FD-105 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''niche research'' applies to your own situation.

Training video coming soon.', null, 4),
  ((select id from public.courses where slug = 'fd-105'), 'Qualification of leads', '## Module 3: Qualification of leads; Privacy and anti-spam principles

**What you''ll learn**

- Describe and apply: qualification of leads.

this lesson covers ''qualification of leads'' as listed in the FD-105 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''qualification of leads'' applies to your own situation.

Training video coming soon.', null, 5),
  ((select id from public.courses where slug = 'fd-105'), 'Privacy and anti-spam principles', '## Module 3: Qualification of leads; Privacy and anti-spam principles

**What you''ll learn**

- Describe and apply: privacy and anti-spam principles.

this lesson covers ''privacy and anti-spam principles'' as listed in the FD-105 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''privacy and anti-spam principles'' applies to your own situation.

Training video coming soon.', null, 6),
  ((select id from public.courses where slug = 'fd-105'), 'Course check-in & practical task', '## Course check-in

**Knowledge check** — 5 questions, pass mark 80%. Your trainer will run this with you.

**Short response**

In your own words, explain how two topics from FD-105 connect, using an example from your own situation.

**Reflection**

What was most useful in FD-105, what is still unclear, and what is your next action?

**Practical task**

Build a researched opportunity list with relevance notes.

Share your written work and practical task with your trainer or team leader for review.', null, 7);
insert into public.courses (slug, category, title, description, level, status, sort_order) values ('fd-106', 'nv_freelancing_digital_career'::public.course_category, 'Proposal Writing & Client Communication', 'FD-106 · Proposal Writing & Client Communication (FD-106). Topics: Understanding briefs; tailoring proposals; asking clarifying questions; setting expectations; professional follow-up. Evidence: Write and peer-review two tailored proposals.', 'intermediate', 'published'::public.course_status, 111) on conflict (slug) do update set category = excluded.category, title = excluded.title, description = excluded.description, level = excluded.level, status = excluded.status, sort_order = excluded.sort_order, updated_at = now();
delete from public.lessons where course_id = (select id from public.courses where slug = 'fd-106');
insert into public.lessons (course_id, title, content, duration_minutes, sort_order) values
  ((select id from public.courses where slug = 'fd-106'), 'Understanding briefs', '## Module 1: Understanding briefs; Tailoring proposals

**What you''ll learn**

- Describe and apply: Understanding briefs.

this lesson covers ''Understanding briefs'' as listed in the FD-106 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''Understanding briefs'' applies to your own situation.

Training video coming soon.', null, 1),
  ((select id from public.courses where slug = 'fd-106'), 'Tailoring proposals', '## Module 1: Understanding briefs; Tailoring proposals

**What you''ll learn**

- Describe and apply: tailoring proposals.

this lesson covers ''tailoring proposals'' as listed in the FD-106 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''tailoring proposals'' applies to your own situation.

Training video coming soon.', null, 2),
  ((select id from public.courses where slug = 'fd-106'), 'Asking clarifying questions', '## Module 2: Asking clarifying questions; Setting expectations

**What you''ll learn**

- Describe and apply: asking clarifying questions.

this lesson covers ''asking clarifying questions'' as listed in the FD-106 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''asking clarifying questions'' applies to your own situation.

Training video coming soon.', null, 3),
  ((select id from public.courses where slug = 'fd-106'), 'Setting expectations', '## Module 2: Asking clarifying questions; Setting expectations

**What you''ll learn**

- Describe and apply: setting expectations.

this lesson covers ''setting expectations'' as listed in the FD-106 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''setting expectations'' applies to your own situation.

Training video coming soon.', null, 4),
  ((select id from public.courses where slug = 'fd-106'), 'Professional follow-up', '## Module 3: Professional follow-up

**What you''ll learn**

- Describe and apply: professional follow-up.

this lesson covers ''professional follow-up'' as listed in the FD-106 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''professional follow-up'' applies to your own situation.

Training video coming soon.', null, 5),
  ((select id from public.courses where slug = 'fd-106'), 'Course check-in & practical task', '## Course check-in

**Knowledge check** — 5 questions, pass mark 80%. Your trainer will run this with you.

**Short response**

In your own words, explain how two topics from FD-106 connect, using an example from your own situation.

**Reflection**

What was most useful in FD-106, what is still unclear, and what is your next action?

**Practical task**

Write and peer-review two tailored proposals.

Share your written work and practical task with your trainer or team leader for review.', null, 6);
insert into public.courses (slug, category, title, description, level, status, sort_order) values ('fd-107', 'nv_freelancing_digital_career'::public.course_category, 'Project Delivery & Client Experience', 'FD-107 · Project Delivery & Client Experience (FD-107). Topics: Scoping; milestones; deadlines; revisions; quality assurance; handover; documentation; feedback and repeat work. Evidence: Complete a simulated client project and handover.', 'intermediate', 'published'::public.course_status, 112) on conflict (slug) do update set category = excluded.category, title = excluded.title, description = excluded.description, level = excluded.level, status = excluded.status, sort_order = excluded.sort_order, updated_at = now();
delete from public.lessons where course_id = (select id from public.courses where slug = 'fd-107');
insert into public.lessons (course_id, title, content, duration_minutes, sort_order) values
  ((select id from public.courses where slug = 'fd-107'), 'Scoping', '## Module 1: Scoping; Milestones

**What you''ll learn**

- Describe and apply: Scoping.

this lesson covers ''Scoping'' as listed in the FD-107 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''Scoping'' applies to your own situation.

Training video coming soon.', null, 1),
  ((select id from public.courses where slug = 'fd-107'), 'Milestones', '## Module 1: Scoping; Milestones

**What you''ll learn**

- Describe and apply: milestones.

this lesson covers ''milestones'' as listed in the FD-107 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''milestones'' applies to your own situation.

Training video coming soon.', null, 2),
  ((select id from public.courses where slug = 'fd-107'), 'Deadlines', '## Module 2: Deadlines; Revisions

**What you''ll learn**

- Describe and apply: deadlines.

this lesson covers ''deadlines'' as listed in the FD-107 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''deadlines'' applies to your own situation.

Training video coming soon.', null, 3),
  ((select id from public.courses where slug = 'fd-107'), 'Revisions', '## Module 2: Deadlines; Revisions

**What you''ll learn**

- Describe and apply: revisions.

this lesson covers ''revisions'' as listed in the FD-107 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''revisions'' applies to your own situation.

Training video coming soon.', null, 4),
  ((select id from public.courses where slug = 'fd-107'), 'Quality assurance', '## Module 3: Quality assurance; Handover

**What you''ll learn**

- Describe and apply: quality assurance.

this lesson covers ''quality assurance'' as listed in the FD-107 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''quality assurance'' applies to your own situation.

Training video coming soon.', null, 5),
  ((select id from public.courses where slug = 'fd-107'), 'Handover', '## Module 3: Quality assurance; Handover

**What you''ll learn**

- Describe and apply: handover.

this lesson covers ''handover'' as listed in the FD-107 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''handover'' applies to your own situation.

Training video coming soon.', null, 6),
  ((select id from public.courses where slug = 'fd-107'), 'Documentation', '## Module 4: Documentation; Feedback and repeat work

**What you''ll learn**

- Describe and apply: documentation.

this lesson covers ''documentation'' as listed in the FD-107 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''documentation'' applies to your own situation.

Training video coming soon.', null, 7),
  ((select id from public.courses where slug = 'fd-107'), 'Feedback and repeat work', '## Module 4: Documentation; Feedback and repeat work

**What you''ll learn**

- Describe and apply: feedback and repeat work.

this lesson covers ''feedback and repeat work'' as listed in the FD-107 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''feedback and repeat work'' applies to your own situation.

Training video coming soon.', null, 8),
  ((select id from public.courses where slug = 'fd-107'), 'Course check-in & practical task', '## Course check-in

**Knowledge check** — 5 questions, pass mark 80%. Your trainer will run this with you.

**Short response**

In your own words, explain how two topics from FD-107 connect, using an example from your own situation.

**Reflection**

What was most useful in FD-107, what is still unclear, and what is your next action?

**Practical task**

Complete a simulated client project and handover.

Share your written work and practical task with your trainer or team leader for review.', null, 9);
insert into public.courses (slug, category, title, description, level, status, sort_order) values ('fd-108', 'nv_freelancing_digital_career'::public.course_category, 'Freelance Business Operations', 'FD-108 · Freelance Business Operations (FD-108). Topics: Pricing; time estimation; contracts and scope; invoices; records; client pipeline; capacity and professional development. Evidence: Create a simple service operations plan.', 'intermediate', 'published'::public.course_status, 113) on conflict (slug) do update set category = excluded.category, title = excluded.title, description = excluded.description, level = excluded.level, status = excluded.status, sort_order = excluded.sort_order, updated_at = now();
delete from public.lessons where course_id = (select id from public.courses where slug = 'fd-108');
insert into public.lessons (course_id, title, content, duration_minutes, sort_order) values
  ((select id from public.courses where slug = 'fd-108'), 'Pricing', '## Module 1: Pricing; Time estimation

**What you''ll learn**

- Describe and apply: Pricing.

this lesson covers ''Pricing'' as listed in the FD-108 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''Pricing'' applies to your own situation.

Training video coming soon.', null, 1),
  ((select id from public.courses where slug = 'fd-108'), 'Time estimation', '## Module 1: Pricing; Time estimation

**What you''ll learn**

- Describe and apply: time estimation.

this lesson covers ''time estimation'' as listed in the FD-108 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''time estimation'' applies to your own situation.

Training video coming soon.', null, 2),
  ((select id from public.courses where slug = 'fd-108'), 'Contracts and scope', '## Module 2: Contracts and scope; Invoices

**What you''ll learn**

- Describe and apply: contracts and scope.

this lesson covers ''contracts and scope'' as listed in the FD-108 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''contracts and scope'' applies to your own situation.

Training video coming soon.', null, 3),
  ((select id from public.courses where slug = 'fd-108'), 'Invoices', '## Module 2: Contracts and scope; Invoices

**What you''ll learn**

- Describe and apply: invoices.

this lesson covers ''invoices'' as listed in the FD-108 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''invoices'' applies to your own situation.

Training video coming soon.', null, 4),
  ((select id from public.courses where slug = 'fd-108'), 'Records', '## Module 3: Records; Client pipeline

**What you''ll learn**

- Describe and apply: records.

this lesson covers ''records'' as listed in the FD-108 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''records'' applies to your own situation.

Training video coming soon.', null, 5),
  ((select id from public.courses where slug = 'fd-108'), 'Client pipeline', '## Module 3: Records; Client pipeline

**What you''ll learn**

- Describe and apply: client pipeline.

this lesson covers ''client pipeline'' as listed in the FD-108 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''client pipeline'' applies to your own situation.

Training video coming soon.', null, 6),
  ((select id from public.courses where slug = 'fd-108'), 'Capacity and professional development', '## Module 4: Capacity and professional development

**What you''ll learn**

- Describe and apply: capacity and professional development.

this lesson covers ''capacity and professional development'' as listed in the FD-108 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''capacity and professional development'' applies to your own situation.

Training video coming soon.', null, 7),
  ((select id from public.courses where slug = 'fd-108'), 'Course check-in & practical task', '## Course check-in

**Knowledge check** — 5 questions, pass mark 80%. Your trainer will run this with you.

**Short response**

In your own words, explain how two topics from FD-108 connect, using an example from your own situation.

**Reflection**

What was most useful in FD-108, what is still unclear, and what is your next action?

**Practical task**

Create a simple service operations plan.

Share your written work and practical task with your trainer or team leader for review.', null, 8);
insert into public.courses (slug, category, title, description, level, status, sort_order) values ('dt-201', 'nv_digital_skills_technology'::public.course_category, 'Digital Productivity & Workplace Tools', 'DT-201 · Digital Productivity & Workplace Tools (DT-201). Topics: File management; cloud documents; spreadsheets; calendars; collaboration; online safety; professional digital habits. Evidence: Complete a productivity workflow exercise.', 'beginner', 'published'::public.course_status, 214) on conflict (slug) do update set category = excluded.category, title = excluded.title, description = excluded.description, level = excluded.level, status = excluded.status, sort_order = excluded.sort_order, updated_at = now();
delete from public.lessons where course_id = (select id from public.courses where slug = 'dt-201');
insert into public.lessons (course_id, title, content, duration_minutes, sort_order) values
  ((select id from public.courses where slug = 'dt-201'), 'File management', '## Module 1: File management; Cloud documents

**What you''ll learn**

- Describe and apply: File management.

this lesson covers ''File management'' as listed in the DT-201 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''File management'' applies to your own situation.

Training video coming soon.', null, 1),
  ((select id from public.courses where slug = 'dt-201'), 'Cloud documents', '## Module 1: File management; Cloud documents

**What you''ll learn**

- Describe and apply: cloud documents.

this lesson covers ''cloud documents'' as listed in the DT-201 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''cloud documents'' applies to your own situation.

Training video coming soon.', null, 2),
  ((select id from public.courses where slug = 'dt-201'), 'Spreadsheets', '## Module 2: Spreadsheets; Calendars

**What you''ll learn**

- Describe and apply: spreadsheets.

this lesson covers ''spreadsheets'' as listed in the DT-201 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''spreadsheets'' applies to your own situation.

Training video coming soon.', null, 3),
  ((select id from public.courses where slug = 'dt-201'), 'Calendars', '## Module 2: Spreadsheets; Calendars

**What you''ll learn**

- Describe and apply: calendars.

this lesson covers ''calendars'' as listed in the DT-201 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''calendars'' applies to your own situation.

Training video coming soon.', null, 4),
  ((select id from public.courses where slug = 'dt-201'), 'Collaboration', '## Module 3: Collaboration; Online safety

**What you''ll learn**

- Describe and apply: collaboration.

this lesson covers ''collaboration'' as listed in the DT-201 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''collaboration'' applies to your own situation.

Training video coming soon.', null, 5),
  ((select id from public.courses where slug = 'dt-201'), 'Online safety', '## Module 3: Collaboration; Online safety

**What you''ll learn**

- Describe and apply: online safety.

this lesson covers ''online safety'' as listed in the DT-201 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''online safety'' applies to your own situation.

Training video coming soon.', null, 6),
  ((select id from public.courses where slug = 'dt-201'), 'Professional digital habits', '## Module 4: Professional digital habits

**What you''ll learn**

- Describe and apply: professional digital habits.

this lesson covers ''professional digital habits'' as listed in the DT-201 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''professional digital habits'' applies to your own situation.

Training video coming soon.', null, 7),
  ((select id from public.courses where slug = 'dt-201'), 'Course check-in & practical task', '## Course check-in

**Knowledge check** — 5 questions, pass mark 80%. Your trainer will run this with you.

**Short response**

In your own words, explain how two topics from DT-201 connect, using an example from your own situation.

**Reflection**

What was most useful in DT-201, what is still unclear, and what is your next action?

**Practical task**

Complete a productivity workflow exercise.

Share your written work and practical task with your trainer or team leader for review.', null, 8);
insert into public.courses (slug, category, title, description, level, status, sort_order) values ('dt-202', 'nv_digital_skills_technology'::public.course_category, 'Email Marketing', 'DT-202 · Email Marketing (DT-202). Topics: Audience and list basics; permission-based marketing; segmentation; campaign planning; copy; deliverability fundamentals; reporting. Evidence: Build a sample email campaign using a test list.', 'beginner', 'published'::public.course_status, 215) on conflict (slug) do update set category = excluded.category, title = excluded.title, description = excluded.description, level = excluded.level, status = excluded.status, sort_order = excluded.sort_order, updated_at = now();
delete from public.lessons where course_id = (select id from public.courses where slug = 'dt-202');
insert into public.lessons (course_id, title, content, duration_minutes, sort_order) values
  ((select id from public.courses where slug = 'dt-202'), 'Audience and list basics', '## Module 1: Audience and list basics; Permission-based marketing

**What you''ll learn**

- Describe and apply: Audience and list basics.

this lesson covers ''Audience and list basics'' as listed in the DT-202 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''Audience and list basics'' applies to your own situation.

Training video coming soon.', null, 1),
  ((select id from public.courses where slug = 'dt-202'), 'Permission-based marketing', '## Module 1: Audience and list basics; Permission-based marketing

**What you''ll learn**

- Describe and apply: permission-based marketing.

this lesson covers ''permission-based marketing'' as listed in the DT-202 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''permission-based marketing'' applies to your own situation.

Training video coming soon.', null, 2),
  ((select id from public.courses where slug = 'dt-202'), 'Segmentation', '## Module 2: Segmentation; Campaign planning

**What you''ll learn**

- Describe and apply: segmentation.

this lesson covers ''segmentation'' as listed in the DT-202 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''segmentation'' applies to your own situation.

Training video coming soon.', null, 3),
  ((select id from public.courses where slug = 'dt-202'), 'Campaign planning', '## Module 2: Segmentation; Campaign planning

**What you''ll learn**

- Describe and apply: campaign planning.

this lesson covers ''campaign planning'' as listed in the DT-202 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''campaign planning'' applies to your own situation.

Training video coming soon.', null, 4),
  ((select id from public.courses where slug = 'dt-202'), 'Copy', '## Module 3: Copy; Deliverability fundamentals

**What you''ll learn**

- Describe and apply: copy.

this lesson covers ''copy'' as listed in the DT-202 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''copy'' applies to your own situation.

Training video coming soon.', null, 5),
  ((select id from public.courses where slug = 'dt-202'), 'Deliverability fundamentals', '## Module 3: Copy; Deliverability fundamentals

**What you''ll learn**

- Describe and apply: deliverability fundamentals.

this lesson covers ''deliverability fundamentals'' as listed in the DT-202 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''deliverability fundamentals'' applies to your own situation.

Training video coming soon.', null, 6),
  ((select id from public.courses where slug = 'dt-202'), 'Reporting', '## Module 4: Reporting

**What you''ll learn**

- Describe and apply: reporting.

this lesson covers ''reporting'' as listed in the DT-202 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''reporting'' applies to your own situation.

Training video coming soon.', null, 7),
  ((select id from public.courses where slug = 'dt-202'), 'Course check-in & practical task', '## Course check-in

**Knowledge check** — 5 questions, pass mark 80%. Your trainer will run this with you.

**Short response**

In your own words, explain how two topics from DT-202 connect, using an example from your own situation.

**Reflection**

What was most useful in DT-202, what is still unclear, and what is your next action?

**Practical task**

Build a sample email campaign using a test list.

Share your written work and practical task with your trainer or team leader for review.', null, 8);
insert into public.courses (slug, category, title, description, level, status, sort_order) values ('dt-203', 'nv_digital_skills_technology'::public.course_category, 'Website Design Fundamentals', 'DT-203 · Website Design Fundamentals (DT-203). Topics: Website purpose; structure; user journeys; responsive design; content; basic SEO; accessibility; publishing and maintenance. Evidence: Create a multi-page sample website or prototype.', 'intermediate', 'published'::public.course_status, 216) on conflict (slug) do update set category = excluded.category, title = excluded.title, description = excluded.description, level = excluded.level, status = excluded.status, sort_order = excluded.sort_order, updated_at = now();
delete from public.lessons where course_id = (select id from public.courses where slug = 'dt-203');
insert into public.lessons (course_id, title, content, duration_minutes, sort_order) values
  ((select id from public.courses where slug = 'dt-203'), 'Website purpose', '## Module 1: Website purpose; Structure

**What you''ll learn**

- Describe and apply: Website purpose.

this lesson covers ''Website purpose'' as listed in the DT-203 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''Website purpose'' applies to your own situation.

Training video coming soon.', null, 1),
  ((select id from public.courses where slug = 'dt-203'), 'Structure', '## Module 1: Website purpose; Structure

**What you''ll learn**

- Describe and apply: structure.

this lesson covers ''structure'' as listed in the DT-203 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''structure'' applies to your own situation.

Training video coming soon.', null, 2),
  ((select id from public.courses where slug = 'dt-203'), 'User journeys', '## Module 2: User journeys; Responsive design

**What you''ll learn**

- Describe and apply: user journeys.

this lesson covers ''user journeys'' as listed in the DT-203 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''user journeys'' applies to your own situation.

Training video coming soon.', null, 3),
  ((select id from public.courses where slug = 'dt-203'), 'Responsive design', '## Module 2: User journeys; Responsive design

**What you''ll learn**

- Describe and apply: responsive design.

this lesson covers ''responsive design'' as listed in the DT-203 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''responsive design'' applies to your own situation.

Training video coming soon.', null, 4),
  ((select id from public.courses where slug = 'dt-203'), 'Content', '## Module 3: Content; Basic SEO

**What you''ll learn**

- Describe and apply: content.

this lesson covers ''content'' as listed in the DT-203 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''content'' applies to your own situation.

Training video coming soon.', null, 5),
  ((select id from public.courses where slug = 'dt-203'), 'Basic SEO', '## Module 3: Content; Basic SEO

**What you''ll learn**

- Describe and apply: basic SEO.

this lesson covers ''basic SEO'' as listed in the DT-203 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''basic SEO'' applies to your own situation.

Training video coming soon.', null, 6),
  ((select id from public.courses where slug = 'dt-203'), 'Accessibility', '## Module 4: Accessibility; Publishing and maintenance

**What you''ll learn**

- Describe and apply: accessibility.

this lesson covers ''accessibility'' as listed in the DT-203 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''accessibility'' applies to your own situation.

Training video coming soon.', null, 7),
  ((select id from public.courses where slug = 'dt-203'), 'Publishing and maintenance', '## Module 4: Accessibility; Publishing and maintenance

**What you''ll learn**

- Describe and apply: publishing and maintenance.

this lesson covers ''publishing and maintenance'' as listed in the DT-203 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''publishing and maintenance'' applies to your own situation.

Training video coming soon.', null, 8),
  ((select id from public.courses where slug = 'dt-203'), 'Course check-in & practical task', '## Course check-in

**Knowledge check** — 5 questions, pass mark 80%. Your trainer will run this with you.

**Short response**

In your own words, explain how two topics from DT-203 connect, using an example from your own situation.

**Reflection**

What was most useful in DT-203, what is still unclear, and what is your next action?

**Practical task**

Create a multi-page sample website or prototype.

Share your written work and practical task with your trainer or team leader for review.', null, 9);
insert into public.courses (slug, category, title, description, level, status, sort_order) values ('dt-204', 'nv_digital_skills_technology'::public.course_category, 'Landing Pages & Conversion Funnels', 'DT-204 · Landing Pages & Conversion Funnels (DT-204). Topics: Offer clarity; page structure; calls to action; forms; thank-you pages; tracking concepts; testing and improvement. Evidence: Build and explain a simple lead-generation funnel.', 'intermediate', 'published'::public.course_status, 217) on conflict (slug) do update set category = excluded.category, title = excluded.title, description = excluded.description, level = excluded.level, status = excluded.status, sort_order = excluded.sort_order, updated_at = now();
delete from public.lessons where course_id = (select id from public.courses where slug = 'dt-204');
insert into public.lessons (course_id, title, content, duration_minutes, sort_order) values
  ((select id from public.courses where slug = 'dt-204'), 'Offer clarity', '## Module 1: Offer clarity; Page structure

**What you''ll learn**

- Describe and apply: Offer clarity.

this lesson covers ''Offer clarity'' as listed in the DT-204 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''Offer clarity'' applies to your own situation.

Training video coming soon.', null, 1),
  ((select id from public.courses where slug = 'dt-204'), 'Page structure', '## Module 1: Offer clarity; Page structure

**What you''ll learn**

- Describe and apply: page structure.

this lesson covers ''page structure'' as listed in the DT-204 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''page structure'' applies to your own situation.

Training video coming soon.', null, 2),
  ((select id from public.courses where slug = 'dt-204'), 'Calls to action', '## Module 2: Calls to action; Forms

**What you''ll learn**

- Describe and apply: calls to action.

this lesson covers ''calls to action'' as listed in the DT-204 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''calls to action'' applies to your own situation.

Training video coming soon.', null, 3),
  ((select id from public.courses where slug = 'dt-204'), 'Forms', '## Module 2: Calls to action; Forms

**What you''ll learn**

- Describe and apply: forms.

this lesson covers ''forms'' as listed in the DT-204 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''forms'' applies to your own situation.

Training video coming soon.', null, 4),
  ((select id from public.courses where slug = 'dt-204'), 'Thank-you pages', '## Module 3: Thank-you pages; Tracking concepts

**What you''ll learn**

- Describe and apply: thank-you pages.

this lesson covers ''thank-you pages'' as listed in the DT-204 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''thank-you pages'' applies to your own situation.

Training video coming soon.', null, 5),
  ((select id from public.courses where slug = 'dt-204'), 'Tracking concepts', '## Module 3: Thank-you pages; Tracking concepts

**What you''ll learn**

- Describe and apply: tracking concepts.

this lesson covers ''tracking concepts'' as listed in the DT-204 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''tracking concepts'' applies to your own situation.

Training video coming soon.', null, 6),
  ((select id from public.courses where slug = 'dt-204'), 'Testing and improvement', '## Module 4: Testing and improvement

**What you''ll learn**

- Describe and apply: testing and improvement.

this lesson covers ''testing and improvement'' as listed in the DT-204 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''testing and improvement'' applies to your own situation.

Training video coming soon.', null, 7),
  ((select id from public.courses where slug = 'dt-204'), 'Course check-in & practical task', '## Course check-in

**Knowledge check** — 5 questions, pass mark 80%. Your trainer will run this with you.

**Short response**

In your own words, explain how two topics from DT-204 connect, using an example from your own situation.

**Reflection**

What was most useful in DT-204, what is still unclear, and what is your next action?

**Practical task**

Build and explain a simple lead-generation funnel.

Share your written work and practical task with your trainer or team leader for review.', null, 8);
insert into public.courses (slug, category, title, description, level, status, sort_order) values ('dt-205', 'nv_digital_skills_technology'::public.course_category, 'CRM Setup & Management', 'DT-205 · CRM Setup & Management (DT-205). Topics: Contact records; pipelines; stages; tasks; notes; permissions; data hygiene; reporting. Evidence: Configure a sample CRM pipeline and demonstrate its use.', 'intermediate', 'published'::public.course_status, 218) on conflict (slug) do update set category = excluded.category, title = excluded.title, description = excluded.description, level = excluded.level, status = excluded.status, sort_order = excluded.sort_order, updated_at = now();
delete from public.lessons where course_id = (select id from public.courses where slug = 'dt-205');
insert into public.lessons (course_id, title, content, duration_minutes, sort_order) values
  ((select id from public.courses where slug = 'dt-205'), 'Contact records', '## Module 1: Contact records; Pipelines

**What you''ll learn**

- Describe and apply: Contact records.

this lesson covers ''Contact records'' as listed in the DT-205 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''Contact records'' applies to your own situation.

Training video coming soon.', null, 1),
  ((select id from public.courses where slug = 'dt-205'), 'Pipelines', '## Module 1: Contact records; Pipelines

**What you''ll learn**

- Describe and apply: pipelines.

this lesson covers ''pipelines'' as listed in the DT-205 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''pipelines'' applies to your own situation.

Training video coming soon.', null, 2),
  ((select id from public.courses where slug = 'dt-205'), 'Stages', '## Module 2: Stages; Tasks

**What you''ll learn**

- Describe and apply: stages.

this lesson covers ''stages'' as listed in the DT-205 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''stages'' applies to your own situation.

Training video coming soon.', null, 3),
  ((select id from public.courses where slug = 'dt-205'), 'Tasks', '## Module 2: Stages; Tasks

**What you''ll learn**

- Describe and apply: tasks.

this lesson covers ''tasks'' as listed in the DT-205 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''tasks'' applies to your own situation.

Training video coming soon.', null, 4),
  ((select id from public.courses where slug = 'dt-205'), 'Notes', '## Module 3: Notes; Permissions

**What you''ll learn**

- Describe and apply: notes.

this lesson covers ''notes'' as listed in the DT-205 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''notes'' applies to your own situation.

Training video coming soon.', null, 5),
  ((select id from public.courses where slug = 'dt-205'), 'Permissions', '## Module 3: Notes; Permissions

**What you''ll learn**

- Describe and apply: permissions.

this lesson covers ''permissions'' as listed in the DT-205 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''permissions'' applies to your own situation.

Training video coming soon.', null, 6),
  ((select id from public.courses where slug = 'dt-205'), 'Data hygiene', '## Module 4: Data hygiene; Reporting

**What you''ll learn**

- Describe and apply: data hygiene.

this lesson covers ''data hygiene'' as listed in the DT-205 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''data hygiene'' applies to your own situation.

Training video coming soon.', null, 7),
  ((select id from public.courses where slug = 'dt-205'), 'Reporting', '## Module 4: Data hygiene; Reporting

**What you''ll learn**

- Describe and apply: reporting.

this lesson covers ''reporting'' as listed in the DT-205 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''reporting'' applies to your own situation.

Training video coming soon.', null, 8),
  ((select id from public.courses where slug = 'dt-205'), 'Course check-in & practical task', '## Course check-in

**Knowledge check** — 5 questions, pass mark 80%. Your trainer will run this with you.

**Short response**

In your own words, explain how two topics from DT-205 connect, using an example from your own situation.

**Reflection**

What was most useful in DT-205, what is still unclear, and what is your next action?

**Practical task**

Configure a sample CRM pipeline and demonstrate its use.

Share your written work and practical task with your trainer or team leader for review.', null, 9);
insert into public.courses (slug, category, title, description, level, status, sort_order) values ('dt-206', 'nv_digital_skills_technology'::public.course_category, 'Business Automation Fundamentals', 'DT-206 · Business Automation Fundamentals (DT-206). Topics: Process mapping; triggers; actions; conditions; data mapping; error handling; testing; documentation. Evidence: Map and build a basic automation in a sandbox.', 'intermediate', 'published'::public.course_status, 219) on conflict (slug) do update set category = excluded.category, title = excluded.title, description = excluded.description, level = excluded.level, status = excluded.status, sort_order = excluded.sort_order, updated_at = now();
delete from public.lessons where course_id = (select id from public.courses where slug = 'dt-206');
insert into public.lessons (course_id, title, content, duration_minutes, sort_order) values
  ((select id from public.courses where slug = 'dt-206'), 'Process mapping', '## Module 1: Process mapping; Triggers

**What you''ll learn**

- Describe and apply: Process mapping.

this lesson covers ''Process mapping'' as listed in the DT-206 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''Process mapping'' applies to your own situation.

Training video coming soon.', null, 1),
  ((select id from public.courses where slug = 'dt-206'), 'Triggers', '## Module 1: Process mapping; Triggers

**What you''ll learn**

- Describe and apply: triggers.

this lesson covers ''triggers'' as listed in the DT-206 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''triggers'' applies to your own situation.

Training video coming soon.', null, 2),
  ((select id from public.courses where slug = 'dt-206'), 'Actions', '## Module 2: Actions; Conditions

**What you''ll learn**

- Describe and apply: actions.

this lesson covers ''actions'' as listed in the DT-206 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''actions'' applies to your own situation.

Training video coming soon.', null, 3),
  ((select id from public.courses where slug = 'dt-206'), 'Conditions', '## Module 2: Actions; Conditions

**What you''ll learn**

- Describe and apply: conditions.

this lesson covers ''conditions'' as listed in the DT-206 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''conditions'' applies to your own situation.

Training video coming soon.', null, 4),
  ((select id from public.courses where slug = 'dt-206'), 'Data mapping', '## Module 3: Data mapping; Error handling

**What you''ll learn**

- Describe and apply: data mapping.

this lesson covers ''data mapping'' as listed in the DT-206 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''data mapping'' applies to your own situation.

Training video coming soon.', null, 5),
  ((select id from public.courses where slug = 'dt-206'), 'Error handling', '## Module 3: Data mapping; Error handling

**What you''ll learn**

- Describe and apply: error handling.

this lesson covers ''error handling'' as listed in the DT-206 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''error handling'' applies to your own situation.

Training video coming soon.', null, 6),
  ((select id from public.courses where slug = 'dt-206'), 'Testing', '## Module 4: Testing; Documentation

**What you''ll learn**

- Describe and apply: testing.

this lesson covers ''testing'' as listed in the DT-206 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''testing'' applies to your own situation.

Training video coming soon.', null, 7),
  ((select id from public.courses where slug = 'dt-206'), 'Documentation', '## Module 4: Testing; Documentation

**What you''ll learn**

- Describe and apply: documentation.

this lesson covers ''documentation'' as listed in the DT-206 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''documentation'' applies to your own situation.

Training video coming soon.', null, 8),
  ((select id from public.courses where slug = 'dt-206'), 'Course check-in & practical task', '## Course check-in

**Knowledge check** — 5 questions, pass mark 80%. Your trainer will run this with you.

**Short response**

In your own words, explain how two topics from DT-206 connect, using an example from your own situation.

**Reflection**

What was most useful in DT-206, what is still unclear, and what is your next action?

**Practical task**

Map and build a basic automation in a sandbox.

Share your written work and practical task with your trainer or team leader for review.', null, 9);
insert into public.courses (slug, category, title, description, level, status, sort_order) values ('dt-207', 'nv_digital_skills_technology'::public.course_category, 'Make.com Practical Automation', 'DT-207 · Make.com Practical Automation (DT-207). Topics: Scenarios; modules; routers; filters; iterators; webhooks; APIs at an introductory level; error handling; scheduling. Evidence: Build, test and document a working scenario.', 'intermediate', 'published'::public.course_status, 220) on conflict (slug) do update set category = excluded.category, title = excluded.title, description = excluded.description, level = excluded.level, status = excluded.status, sort_order = excluded.sort_order, updated_at = now();
delete from public.lessons where course_id = (select id from public.courses where slug = 'dt-207');
insert into public.lessons (course_id, title, content, duration_minutes, sort_order) values
  ((select id from public.courses where slug = 'dt-207'), 'Scenarios', '## Module 1: Scenarios; Modules

**What you''ll learn**

- Describe and apply: Scenarios.

this lesson covers ''Scenarios'' as listed in the DT-207 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''Scenarios'' applies to your own situation.

Training video coming soon.', null, 1),
  ((select id from public.courses where slug = 'dt-207'), 'Modules', '## Module 1: Scenarios; Modules

**What you''ll learn**

- Describe and apply: modules.

this lesson covers ''modules'' as listed in the DT-207 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''modules'' applies to your own situation.

Training video coming soon.', null, 2),
  ((select id from public.courses where slug = 'dt-207'), 'Routers', '## Module 2: Routers; Filters

**What you''ll learn**

- Describe and apply: routers.

this lesson covers ''routers'' as listed in the DT-207 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''routers'' applies to your own situation.

Training video coming soon.', null, 3),
  ((select id from public.courses where slug = 'dt-207'), 'Filters', '## Module 2: Routers; Filters

**What you''ll learn**

- Describe and apply: filters.

this lesson covers ''filters'' as listed in the DT-207 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''filters'' applies to your own situation.

Training video coming soon.', null, 4),
  ((select id from public.courses where slug = 'dt-207'), 'Iterators', '## Module 3: Iterators; Webhooks

**What you''ll learn**

- Describe and apply: iterators.

this lesson covers ''iterators'' as listed in the DT-207 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''iterators'' applies to your own situation.

Training video coming soon.', null, 5),
  ((select id from public.courses where slug = 'dt-207'), 'Webhooks', '## Module 3: Iterators; Webhooks

**What you''ll learn**

- Describe and apply: webhooks.

this lesson covers ''webhooks'' as listed in the DT-207 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''webhooks'' applies to your own situation.

Training video coming soon.', null, 6),
  ((select id from public.courses where slug = 'dt-207'), 'APIs at an introductory level', '## Module 4: APIs at an introductory level; Error handling

**What you''ll learn**

- Describe and apply: APIs at an introductory level.

this lesson covers ''APIs at an introductory level'' as listed in the DT-207 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''APIs at an introductory level'' applies to your own situation.

Training video coming soon.', null, 7),
  ((select id from public.courses where slug = 'dt-207'), 'Error handling', '## Module 4: APIs at an introductory level; Error handling

**What you''ll learn**

- Describe and apply: error handling.

this lesson covers ''error handling'' as listed in the DT-207 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''error handling'' applies to your own situation.

Training video coming soon.', null, 8),
  ((select id from public.courses where slug = 'dt-207'), 'Scheduling', '## Module 5: Scheduling

**What you''ll learn**

- Describe and apply: scheduling.

this lesson covers ''scheduling'' as listed in the DT-207 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''scheduling'' applies to your own situation.

Training video coming soon.', null, 9),
  ((select id from public.courses where slug = 'dt-207'), 'Course check-in & practical task', '## Course check-in

**Knowledge check** — 5 questions, pass mark 80%. Your trainer will run this with you.

**Short response**

In your own words, explain how two topics from DT-207 connect, using an example from your own situation.

**Reflection**

What was most useful in DT-207, what is still unclear, and what is your next action?

**Practical task**

Build, test and document a working scenario.

Share your written work and practical task with your trainer or team leader for review.', null, 10);
insert into public.courses (slug, category, title, description, level, status, sort_order) values ('dt-208', 'nv_digital_skills_technology'::public.course_category, 'AI Tools for Business Productivity', 'DT-208 · AI Tools for Business Productivity (DT-208). Topics: Prompting; research assistance; content support; workflow design; verification; privacy; limitations and responsible use. Evidence: Create a documented AI-assisted workflow with human review.', 'intermediate', 'published'::public.course_status, 221) on conflict (slug) do update set category = excluded.category, title = excluded.title, description = excluded.description, level = excluded.level, status = excluded.status, sort_order = excluded.sort_order, updated_at = now();
delete from public.lessons where course_id = (select id from public.courses where slug = 'dt-208');
insert into public.lessons (course_id, title, content, duration_minutes, sort_order) values
  ((select id from public.courses where slug = 'dt-208'), 'Prompting', '## Module 1: Prompting; Research assistance

**What you''ll learn**

- Describe and apply: Prompting.

this lesson covers ''Prompting'' as listed in the DT-208 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''Prompting'' applies to your own situation.

Training video coming soon.', null, 1),
  ((select id from public.courses where slug = 'dt-208'), 'Research assistance', '## Module 1: Prompting; Research assistance

**What you''ll learn**

- Describe and apply: research assistance.

this lesson covers ''research assistance'' as listed in the DT-208 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''research assistance'' applies to your own situation.

Training video coming soon.', null, 2),
  ((select id from public.courses where slug = 'dt-208'), 'Content support', '## Module 2: Content support; Workflow design

**What you''ll learn**

- Describe and apply: content support.

this lesson covers ''content support'' as listed in the DT-208 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''content support'' applies to your own situation.

Training video coming soon.', null, 3),
  ((select id from public.courses where slug = 'dt-208'), 'Workflow design', '## Module 2: Content support; Workflow design

**What you''ll learn**

- Describe and apply: workflow design.

this lesson covers ''workflow design'' as listed in the DT-208 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''workflow design'' applies to your own situation.

Training video coming soon.', null, 4),
  ((select id from public.courses where slug = 'dt-208'), 'Verification', '## Module 3: Verification; Privacy

**What you''ll learn**

- Describe and apply: verification.

this lesson covers ''verification'' as listed in the DT-208 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''verification'' applies to your own situation.

Training video coming soon.', null, 5),
  ((select id from public.courses where slug = 'dt-208'), 'Privacy', '## Module 3: Verification; Privacy

**What you''ll learn**

- Describe and apply: privacy.

this lesson covers ''privacy'' as listed in the DT-208 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''privacy'' applies to your own situation.

Training video coming soon.', null, 6),
  ((select id from public.courses where slug = 'dt-208'), 'Limitations and responsible use', '## Module 4: Limitations and responsible use

**What you''ll learn**

- Describe and apply: limitations and responsible use.

this lesson covers ''limitations and responsible use'' as listed in the DT-208 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''limitations and responsible use'' applies to your own situation.

Training video coming soon.', null, 7),
  ((select id from public.courses where slug = 'dt-208'), 'Course check-in & practical task', '## Course check-in

**Knowledge check** — 5 questions, pass mark 80%. Your trainer will run this with you.

**Short response**

In your own words, explain how two topics from DT-208 connect, using an example from your own situation.

**Reflection**

What was most useful in DT-208, what is still unclear, and what is your next action?

**Practical task**

Create a documented AI-assisted workflow with human review.

Share your written work and practical task with your trainer or team leader for review.', null, 8);
insert into public.courses (slug, category, title, description, level, status, sort_order) values ('dt-209', 'nv_digital_skills_technology'::public.course_category, 'Digital Marketing Fundamentals', 'DT-209 · Digital Marketing Fundamentals (DT-209). Topics: Audience; positioning; content; channels; campaign goals; basic analytics; ethical advertising. Evidence: Develop a sample digital marketing plan.', 'intermediate', 'published'::public.course_status, 222) on conflict (slug) do update set category = excluded.category, title = excluded.title, description = excluded.description, level = excluded.level, status = excluded.status, sort_order = excluded.sort_order, updated_at = now();
delete from public.lessons where course_id = (select id from public.courses where slug = 'dt-209');
insert into public.lessons (course_id, title, content, duration_minutes, sort_order) values
  ((select id from public.courses where slug = 'dt-209'), 'Audience', '## Module 1: Audience; Positioning

**What you''ll learn**

- Describe and apply: Audience.

this lesson covers ''Audience'' as listed in the DT-209 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''Audience'' applies to your own situation.

Training video coming soon.', null, 1),
  ((select id from public.courses where slug = 'dt-209'), 'Positioning', '## Module 1: Audience; Positioning

**What you''ll learn**

- Describe and apply: positioning.

this lesson covers ''positioning'' as listed in the DT-209 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''positioning'' applies to your own situation.

Training video coming soon.', null, 2),
  ((select id from public.courses where slug = 'dt-209'), 'Content', '## Module 2: Content; Channels

**What you''ll learn**

- Describe and apply: content.

this lesson covers ''content'' as listed in the DT-209 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''content'' applies to your own situation.

Training video coming soon.', null, 3),
  ((select id from public.courses where slug = 'dt-209'), 'Channels', '## Module 2: Content; Channels

**What you''ll learn**

- Describe and apply: channels.

this lesson covers ''channels'' as listed in the DT-209 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''channels'' applies to your own situation.

Training video coming soon.', null, 4),
  ((select id from public.courses where slug = 'dt-209'), 'Campaign goals', '## Module 3: Campaign goals; Basic analytics

**What you''ll learn**

- Describe and apply: campaign goals.

this lesson covers ''campaign goals'' as listed in the DT-209 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''campaign goals'' applies to your own situation.

Training video coming soon.', null, 5),
  ((select id from public.courses where slug = 'dt-209'), 'Basic analytics', '## Module 3: Campaign goals; Basic analytics

**What you''ll learn**

- Describe and apply: basic analytics.

this lesson covers ''basic analytics'' as listed in the DT-209 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''basic analytics'' applies to your own situation.

Training video coming soon.', null, 6),
  ((select id from public.courses where slug = 'dt-209'), 'Ethical advertising', '## Module 4: Ethical advertising

**What you''ll learn**

- Describe and apply: ethical advertising.

this lesson covers ''ethical advertising'' as listed in the DT-209 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''ethical advertising'' applies to your own situation.

Training video coming soon.', null, 7),
  ((select id from public.courses where slug = 'dt-209'), 'Course check-in & practical task', '## Course check-in

**Knowledge check** — 5 questions, pass mark 80%. Your trainer will run this with you.

**Short response**

In your own words, explain how two topics from DT-209 connect, using an example from your own situation.

**Reflection**

What was most useful in DT-209, what is still unclear, and what is your next action?

**Practical task**

Develop a sample digital marketing plan.

Share your written work and practical task with your trainer or team leader for review.', null, 8);
insert into public.courses (slug, category, title, description, level, status, sort_order) values ('dt-210', 'nv_digital_skills_technology'::public.course_category, 'Project Management for Digital Work', 'DT-210 · Project Management for Digital Work (DT-210). Topics: Requirements; tasks; timelines; ownership; risks; communication; project boards; handover. Evidence: Create and manage a small project plan.', 'intermediate', 'published'::public.course_status, 223) on conflict (slug) do update set category = excluded.category, title = excluded.title, description = excluded.description, level = excluded.level, status = excluded.status, sort_order = excluded.sort_order, updated_at = now();
delete from public.lessons where course_id = (select id from public.courses where slug = 'dt-210');
insert into public.lessons (course_id, title, content, duration_minutes, sort_order) values
  ((select id from public.courses where slug = 'dt-210'), 'Requirements', '## Module 1: Requirements; Tasks

**What you''ll learn**

- Describe and apply: Requirements.

this lesson covers ''Requirements'' as listed in the DT-210 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''Requirements'' applies to your own situation.

Training video coming soon.', null, 1),
  ((select id from public.courses where slug = 'dt-210'), 'Tasks', '## Module 1: Requirements; Tasks

**What you''ll learn**

- Describe and apply: tasks.

this lesson covers ''tasks'' as listed in the DT-210 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''tasks'' applies to your own situation.

Training video coming soon.', null, 2),
  ((select id from public.courses where slug = 'dt-210'), 'Timelines', '## Module 2: Timelines; Ownership

**What you''ll learn**

- Describe and apply: timelines.

this lesson covers ''timelines'' as listed in the DT-210 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''timelines'' applies to your own situation.

Training video coming soon.', null, 3),
  ((select id from public.courses where slug = 'dt-210'), 'Ownership', '## Module 2: Timelines; Ownership

**What you''ll learn**

- Describe and apply: ownership.

this lesson covers ''ownership'' as listed in the DT-210 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''ownership'' applies to your own situation.

Training video coming soon.', null, 4),
  ((select id from public.courses where slug = 'dt-210'), 'Risks', '## Module 3: Risks; Communication

**What you''ll learn**

- Describe and apply: risks.

this lesson covers ''risks'' as listed in the DT-210 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''risks'' applies to your own situation.

Training video coming soon.', null, 5),
  ((select id from public.courses where slug = 'dt-210'), 'Communication', '## Module 3: Risks; Communication

**What you''ll learn**

- Describe and apply: communication.

this lesson covers ''communication'' as listed in the DT-210 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''communication'' applies to your own situation.

Training video coming soon.', null, 6),
  ((select id from public.courses where slug = 'dt-210'), 'Project boards', '## Module 4: Project boards; Handover

**What you''ll learn**

- Describe and apply: project boards.

this lesson covers ''project boards'' as listed in the DT-210 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''project boards'' applies to your own situation.

Training video coming soon.', null, 7),
  ((select id from public.courses where slug = 'dt-210'), 'Handover', '## Module 4: Project boards; Handover

**What you''ll learn**

- Describe and apply: handover.

this lesson covers ''handover'' as listed in the DT-210 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''handover'' applies to your own situation.

Training video coming soon.', null, 8),
  ((select id from public.courses where slug = 'dt-210'), 'Course check-in & practical task', '## Course check-in

**Knowledge check** — 5 questions, pass mark 80%. Your trainer will run this with you.

**Short response**

In your own words, explain how two topics from DT-210 connect, using an example from your own situation.

**Reflection**

What was most useful in DT-210, what is still unclear, and what is your next action?

**Practical task**

Create and manage a small project plan.

Share your written work and practical task with your trainer or team leader for review.', null, 9);
insert into public.courses (slug, category, title, description, level, status, sort_order) values ('dt-211', 'nv_digital_skills_technology'::public.course_category, 'Specialization Studio & Portfolio Project', 'DT-211 · Specialization Studio & Portfolio Project (DT-211). Topics: Learner selects a track such as email marketing, web design, CRM, automation, funnels or digital marketing. Evidence: Deliver a portfolio-ready project with process notes.', 'advanced', 'published'::public.course_status, 224) on conflict (slug) do update set category = excluded.category, title = excluded.title, description = excluded.description, level = excluded.level, status = excluded.status, sort_order = excluded.sort_order, updated_at = now();
delete from public.lessons where course_id = (select id from public.courses where slug = 'dt-211');
insert into public.lessons (course_id, title, content, duration_minutes, sort_order) values
  ((select id from public.courses where slug = 'dt-211'), 'Learner selects a track such as email marketing, web design, CRM, automation, funnels or digital marketing', '## Module 1: Learner selects a track such as email marketing, web design, CRM, automation, funnels or digital marketing

**What you''ll learn**

- Describe and apply: Learner selects a track such as email marketing, web design, CRM, automation, funnels or digital marketing.

this lesson covers ''Learner selects a track such as email marketing, web design, CRM, automation, funnels or digital marketing'' as listed in the DT-211 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''Learner selects a track such as email marketing, web design, CRM, automation, funnels or digital marketing'' applies to your own situation.

Training video coming soon.', null, 1),
  ((select id from public.courses where slug = 'dt-211'), 'Course check-in & practical task', '## Course check-in

**Knowledge check** — 5 questions, pass mark 80%. Your trainer will run this with you.

**Short response**

In your own words, explain how two topics from DT-211 connect, using an example from your own situation.

**Reflection**

What was most useful in DT-211, what is still unclear, and what is your next action?

**Practical task**

Deliver a portfolio-ready project with process notes.

Share your written work and practical task with your trainer or team leader for review.', null, 2);
insert into public.courses (slug, category, title, description, level, status, sort_order) values ('nm-301', 'nv_network_marketing'::public.course_category, 'Network Marketing Foundations', 'NM-301 · Network Marketing Foundations (NM-301). Topics: Business model; customer and distributor roles; product-led approach; terminology; responsibilities and realistic expectations. Evidence: Explain the model and identify customer value.', 'beginner', 'published'::public.course_status, 325) on conflict (slug) do update set category = excluded.category, title = excluded.title, description = excluded.description, level = excluded.level, status = excluded.status, sort_order = excluded.sort_order, updated_at = now();
delete from public.lessons where course_id = (select id from public.courses where slug = 'nm-301');
insert into public.lessons (course_id, title, content, duration_minutes, sort_order) values
  ((select id from public.courses where slug = 'nm-301'), 'Business model', '## Module 1: Business model; Customer and distributor roles

**What you''ll learn**

- Describe and apply: Business model.

this lesson covers ''Business model'' as listed in the NM-301 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''Business model'' applies to your own situation.

Training video coming soon.', null, 1),
  ((select id from public.courses where slug = 'nm-301'), 'Customer and distributor roles', '## Module 1: Business model; Customer and distributor roles

**What you''ll learn**

- Describe and apply: customer and distributor roles.

this lesson covers ''customer and distributor roles'' as listed in the NM-301 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''customer and distributor roles'' applies to your own situation.

Training video coming soon.', null, 2),
  ((select id from public.courses where slug = 'nm-301'), 'Product-led approach', '## Module 2: Product-led approach; Terminology

**What you''ll learn**

- Describe and apply: product-led approach.

this lesson covers ''product-led approach'' as listed in the NM-301 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''product-led approach'' applies to your own situation.

Training video coming soon.', null, 3),
  ((select id from public.courses where slug = 'nm-301'), 'Terminology', '## Module 2: Product-led approach; Terminology

**What you''ll learn**

- Describe and apply: terminology.

this lesson covers ''terminology'' as listed in the NM-301 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''terminology'' applies to your own situation.

Training video coming soon.', null, 4),
  ((select id from public.courses where slug = 'nm-301'), 'Responsibilities and realistic expectations', '## Module 3: Responsibilities and realistic expectations

**What you''ll learn**

- Describe and apply: responsibilities and realistic expectations.

this lesson covers ''responsibilities and realistic expectations'' as listed in the NM-301 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''responsibilities and realistic expectations'' applies to your own situation.

Training video coming soon.', null, 5),
  ((select id from public.courses where slug = 'nm-301'), 'Course check-in & practical task', '## Course check-in

**Knowledge check** — 5 questions, pass mark 80%. Your trainer will run this with you.

**Short response**

In your own words, explain how two topics from NM-301 connect, using an example from your own situation.

**Reflection**

What was most useful in NM-301, what is still unclear, and what is your next action?

**Practical task**

Explain the model and identify customer value.

Share your written work and practical task with your trainer or team leader for review.', null, 6);
insert into public.courses (slug, category, title, description, level, status, sort_order) values ('nm-302', 'nv_network_marketing'::public.course_category, 'Product Knowledge & Customer Education', 'NM-302 · Product Knowledge & Customer Education (NM-302). Topics: Product features based on official information; appropriate use; customer needs; accurate explanations; referral to qualified professionals where relevant. Evidence: Deliver a factual product-education presentation.', 'beginner', 'coming_soon'::public.course_status, 326) on conflict (slug) do update set category = excluded.category, title = excluded.title, description = excluded.description, level = excluded.level, status = excluded.status, sort_order = excluded.sort_order, updated_at = now();
delete from public.lessons where course_id = (select id from public.courses where slug = 'nm-302');
insert into public.lessons (course_id, title, content, duration_minutes, sort_order) values
  ((select id from public.courses where slug = 'nm-302'), 'Product features based on official information', '## Module 1: Product features based on official information; Appropriate use

**What you''ll learn**

- Describe and apply: Product features based on official information.

this lesson covers ''Product features based on official information'' as listed in the NM-302 curriculum. Trainer-authored content to replace this text. Company, product or compensation facts must come only from approved official materials.

**Practice**

Write 3 to 5 sentences showing how ''Product features based on official information'' applies to your own situation.

Training video coming soon.', null, 1),
  ((select id from public.courses where slug = 'nm-302'), 'Appropriate use', '## Module 1: Product features based on official information; Appropriate use

**What you''ll learn**

- Describe and apply: appropriate use.

this lesson covers ''appropriate use'' as listed in the NM-302 curriculum. Trainer-authored content to replace this text. Company, product or compensation facts must come only from approved official materials.

**Practice**

Write 3 to 5 sentences showing how ''appropriate use'' applies to your own situation.

Training video coming soon.', null, 2),
  ((select id from public.courses where slug = 'nm-302'), 'Customer needs', '## Module 2: Customer needs; Accurate explanations

**What you''ll learn**

- Describe and apply: customer needs.

this lesson covers ''customer needs'' as listed in the NM-302 curriculum. Trainer-authored content to replace this text. Company, product or compensation facts must come only from approved official materials.

**Practice**

Write 3 to 5 sentences showing how ''customer needs'' applies to your own situation.

Training video coming soon.', null, 3),
  ((select id from public.courses where slug = 'nm-302'), 'Accurate explanations', '## Module 2: Customer needs; Accurate explanations

**What you''ll learn**

- Describe and apply: accurate explanations.

this lesson covers ''accurate explanations'' as listed in the NM-302 curriculum. Trainer-authored content to replace this text. Company, product or compensation facts must come only from approved official materials.

**Practice**

Write 3 to 5 sentences showing how ''accurate explanations'' applies to your own situation.

Training video coming soon.', null, 4),
  ((select id from public.courses where slug = 'nm-302'), 'Referral to qualified professionals where relevant', '## Module 3: Referral to qualified professionals where relevant

**What you''ll learn**

- Describe and apply: referral to qualified professionals where relevant.

this lesson covers ''referral to qualified professionals where relevant'' as listed in the NM-302 curriculum. Trainer-authored content to replace this text. Company, product or compensation facts must come only from approved official materials.

**Practice**

Write 3 to 5 sentences showing how ''referral to qualified professionals where relevant'' applies to your own situation.

Training video coming soon.', null, 5),
  ((select id from public.courses where slug = 'nm-302'), 'Course check-in & practical task', '## Course check-in

**Knowledge check** — 5 questions, pass mark 80%. Your trainer will run this with you.

**Short response**

In your own words, explain how two topics from NM-302 connect, using an example from your own situation.

**Reflection**

What was most useful in NM-302, what is still unclear, and what is your next action?

**Practical task**

Deliver a factual product-education presentation.

Share your written work and practical task with your trainer or team leader for review.', null, 6);
insert into public.courses (slug, category, title, description, level, status, sort_order) values ('nm-303', 'nv_network_marketing'::public.course_category, 'Understanding the Official Compensation Plan', 'NM-303 · Understanding the Official Compensation Plan (NM-303). Topics: Plan structure; definitions; qualification rules; examples; costs; conditions; what is and is not guaranteed. Evidence: Complete a compensation-plan literacy exercise.', 'beginner', 'coming_soon'::public.course_status, 327) on conflict (slug) do update set category = excluded.category, title = excluded.title, description = excluded.description, level = excluded.level, status = excluded.status, sort_order = excluded.sort_order, updated_at = now();
delete from public.lessons where course_id = (select id from public.courses where slug = 'nm-303');
insert into public.lessons (course_id, title, content, duration_minutes, sort_order) values
  ((select id from public.courses where slug = 'nm-303'), 'Plan structure', '## Module 1: Plan structure; Definitions

**What you''ll learn**

- Describe and apply: Plan structure.

this lesson covers ''Plan structure'' as listed in the NM-303 curriculum. Trainer-authored content to replace this text. Company, product or compensation facts must come only from approved official materials.

**Practice**

Write 3 to 5 sentences showing how ''Plan structure'' applies to your own situation.

Training video coming soon.', null, 1),
  ((select id from public.courses where slug = 'nm-303'), 'Definitions', '## Module 1: Plan structure; Definitions

**What you''ll learn**

- Describe and apply: definitions.

this lesson covers ''definitions'' as listed in the NM-303 curriculum. Trainer-authored content to replace this text. Company, product or compensation facts must come only from approved official materials.

**Practice**

Write 3 to 5 sentences showing how ''definitions'' applies to your own situation.

Training video coming soon.', null, 2),
  ((select id from public.courses where slug = 'nm-303'), 'Qualification rules', '## Module 2: Qualification rules; Examples

**What you''ll learn**

- Describe and apply: qualification rules.

this lesson covers ''qualification rules'' as listed in the NM-303 curriculum. Trainer-authored content to replace this text. Company, product or compensation facts must come only from approved official materials.

**Practice**

Write 3 to 5 sentences showing how ''qualification rules'' applies to your own situation.

Training video coming soon.', null, 3),
  ((select id from public.courses where slug = 'nm-303'), 'Examples', '## Module 2: Qualification rules; Examples

**What you''ll learn**

- Describe and apply: examples.

this lesson covers ''examples'' as listed in the NM-303 curriculum. Trainer-authored content to replace this text. Company, product or compensation facts must come only from approved official materials.

**Practice**

Write 3 to 5 sentences showing how ''examples'' applies to your own situation.

Training video coming soon.', null, 4),
  ((select id from public.courses where slug = 'nm-303'), 'Costs', '## Module 3: Costs; Conditions

**What you''ll learn**

- Describe and apply: costs.

this lesson covers ''costs'' as listed in the NM-303 curriculum. Trainer-authored content to replace this text. Company, product or compensation facts must come only from approved official materials.

**Practice**

Write 3 to 5 sentences showing how ''costs'' applies to your own situation.

Training video coming soon.', null, 5),
  ((select id from public.courses where slug = 'nm-303'), 'Conditions', '## Module 3: Costs; Conditions

**What you''ll learn**

- Describe and apply: conditions.

this lesson covers ''conditions'' as listed in the NM-303 curriculum. Trainer-authored content to replace this text. Company, product or compensation facts must come only from approved official materials.

**Practice**

Write 3 to 5 sentences showing how ''conditions'' applies to your own situation.

Training video coming soon.', null, 6),
  ((select id from public.courses where slug = 'nm-303'), 'What is and is not guaranteed', '## Module 4: What is and is not guaranteed

**What you''ll learn**

- Describe and apply: what is and is not guaranteed.

this lesson covers ''what is and is not guaranteed'' as listed in the NM-303 curriculum. Trainer-authored content to replace this text. Company, product or compensation facts must come only from approved official materials.

**Practice**

Write 3 to 5 sentences showing how ''what is and is not guaranteed'' applies to your own situation.

Training video coming soon.', null, 7),
  ((select id from public.courses where slug = 'nm-303'), 'Course check-in & practical task', '## Course check-in

**Knowledge check** — 5 questions, pass mark 80%. Your trainer will run this with you.

**Short response**

In your own words, explain how two topics from NM-303 connect, using an example from your own situation.

**Reflection**

What was most useful in NM-303, what is still unclear, and what is your next action?

**Practical task**

Complete a compensation-plan literacy exercise.

Share your written work and practical task with your trainer or team leader for review.', null, 8);
insert into public.courses (slug, category, title, description, level, status, sort_order) values ('nm-304', 'nv_network_marketing'::public.course_category, 'Prospecting & Relationship Building', 'NM-304 · Prospecting & Relationship Building (NM-304). Topics: Identifying appropriate contacts; permission; listening; needs discovery; respectful outreach; avoiding pressure. Evidence: Prepare a prospecting plan and role-play a conversation.', 'intermediate', 'published'::public.course_status, 328) on conflict (slug) do update set category = excluded.category, title = excluded.title, description = excluded.description, level = excluded.level, status = excluded.status, sort_order = excluded.sort_order, updated_at = now();
delete from public.lessons where course_id = (select id from public.courses where slug = 'nm-304');
insert into public.lessons (course_id, title, content, duration_minutes, sort_order) values
  ((select id from public.courses where slug = 'nm-304'), 'Identifying appropriate contacts', '## Module 1: Identifying appropriate contacts; Permission

**What you''ll learn**

- Describe and apply: Identifying appropriate contacts.

this lesson covers ''Identifying appropriate contacts'' as listed in the NM-304 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''Identifying appropriate contacts'' applies to your own situation.

Training video coming soon.', null, 1),
  ((select id from public.courses where slug = 'nm-304'), 'Permission', '## Module 1: Identifying appropriate contacts; Permission

**What you''ll learn**

- Describe and apply: permission.

this lesson covers ''permission'' as listed in the NM-304 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''permission'' applies to your own situation.

Training video coming soon.', null, 2),
  ((select id from public.courses where slug = 'nm-304'), 'Listening', '## Module 2: Listening; Needs discovery

**What you''ll learn**

- Describe and apply: listening.

this lesson covers ''listening'' as listed in the NM-304 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''listening'' applies to your own situation.

Training video coming soon.', null, 3),
  ((select id from public.courses where slug = 'nm-304'), 'Needs discovery', '## Module 2: Listening; Needs discovery

**What you''ll learn**

- Describe and apply: needs discovery.

this lesson covers ''needs discovery'' as listed in the NM-304 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''needs discovery'' applies to your own situation.

Training video coming soon.', null, 4),
  ((select id from public.courses where slug = 'nm-304'), 'Respectful outreach', '## Module 3: Respectful outreach; Avoiding pressure

**What you''ll learn**

- Describe and apply: respectful outreach.

this lesson covers ''respectful outreach'' as listed in the NM-304 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''respectful outreach'' applies to your own situation.

Training video coming soon.', null, 5),
  ((select id from public.courses where slug = 'nm-304'), 'Avoiding pressure', '## Module 3: Respectful outreach; Avoiding pressure

**What you''ll learn**

- Describe and apply: avoiding pressure.

this lesson covers ''avoiding pressure'' as listed in the NM-304 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''avoiding pressure'' applies to your own situation.

Training video coming soon.', null, 6),
  ((select id from public.courses where slug = 'nm-304'), 'Course check-in & practical task', '## Course check-in

**Knowledge check** — 5 questions, pass mark 80%. Your trainer will run this with you.

**Short response**

In your own words, explain how two topics from NM-304 connect, using an example from your own situation.

**Reflection**

What was most useful in NM-304, what is still unclear, and what is your next action?

**Practical task**

Prepare a prospecting plan and role-play a conversation.

Share your written work and practical task with your trainer or team leader for review.', null, 7);
insert into public.courses (slug, category, title, description, level, status, sort_order) values ('nm-305', 'nv_network_marketing'::public.course_category, 'Business Presentation Skills', 'NM-305 · Business Presentation Skills (NM-305). Topics: Structuring a presentation; explaining products and opportunity accurately; asking questions; adapting to audience. Evidence: Deliver a practice presentation and receive feedback.', 'intermediate', 'published'::public.course_status, 329) on conflict (slug) do update set category = excluded.category, title = excluded.title, description = excluded.description, level = excluded.level, status = excluded.status, sort_order = excluded.sort_order, updated_at = now();
delete from public.lessons where course_id = (select id from public.courses where slug = 'nm-305');
insert into public.lessons (course_id, title, content, duration_minutes, sort_order) values
  ((select id from public.courses where slug = 'nm-305'), 'Structuring a presentation', '## Module 1: Structuring a presentation; Explaining products and opportunity accurately

**What you''ll learn**

- Describe and apply: Structuring a presentation.

this lesson covers ''Structuring a presentation'' as listed in the NM-305 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''Structuring a presentation'' applies to your own situation.

Training video coming soon.', null, 1),
  ((select id from public.courses where slug = 'nm-305'), 'Explaining products and opportunity accurately', '## Module 1: Structuring a presentation; Explaining products and opportunity accurately

**What you''ll learn**

- Describe and apply: explaining products and opportunity accurately.

this lesson covers ''explaining products and opportunity accurately'' as listed in the NM-305 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''explaining products and opportunity accurately'' applies to your own situation.

Training video coming soon.', null, 2),
  ((select id from public.courses where slug = 'nm-305'), 'Asking questions', '## Module 2: Asking questions; Adapting to audience

**What you''ll learn**

- Describe and apply: asking questions.

this lesson covers ''asking questions'' as listed in the NM-305 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''asking questions'' applies to your own situation.

Training video coming soon.', null, 3),
  ((select id from public.courses where slug = 'nm-305'), 'Adapting to audience', '## Module 2: Asking questions; Adapting to audience

**What you''ll learn**

- Describe and apply: adapting to audience.

this lesson covers ''adapting to audience'' as listed in the NM-305 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''adapting to audience'' applies to your own situation.

Training video coming soon.', null, 4),
  ((select id from public.courses where slug = 'nm-305'), 'Course check-in & practical task', '## Course check-in

**Knowledge check** — 5 questions, pass mark 80%. Your trainer will run this with you.

**Short response**

In your own words, explain how two topics from NM-305 connect, using an example from your own situation.

**Reflection**

What was most useful in NM-305, what is still unclear, and what is your next action?

**Practical task**

Deliver a practice presentation and receive feedback.

Share your written work and practical task with your trainer or team leader for review.', null, 5);
insert into public.courses (slug, category, title, description, level, status, sort_order) values ('nm-306', 'nv_network_marketing'::public.course_category, 'Follow-up & Objection Handling', 'NM-306 · Follow-up & Objection Handling (NM-306). Topics: Understanding questions; listening; responding with facts; knowing when not to push; follow-up timing; respecting a no. Evidence: Complete objection-response role-plays.', 'intermediate', 'published'::public.course_status, 330) on conflict (slug) do update set category = excluded.category, title = excluded.title, description = excluded.description, level = excluded.level, status = excluded.status, sort_order = excluded.sort_order, updated_at = now();
delete from public.lessons where course_id = (select id from public.courses where slug = 'nm-306');
insert into public.lessons (course_id, title, content, duration_minutes, sort_order) values
  ((select id from public.courses where slug = 'nm-306'), 'Understanding questions', '## Module 1: Understanding questions; Listening

**What you''ll learn**

- Describe and apply: Understanding questions.

this lesson covers ''Understanding questions'' as listed in the NM-306 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''Understanding questions'' applies to your own situation.

Training video coming soon.', null, 1),
  ((select id from public.courses where slug = 'nm-306'), 'Listening', '## Module 1: Understanding questions; Listening

**What you''ll learn**

- Describe and apply: listening.

this lesson covers ''listening'' as listed in the NM-306 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''listening'' applies to your own situation.

Training video coming soon.', null, 2),
  ((select id from public.courses where slug = 'nm-306'), 'Responding with facts', '## Module 2: Responding with facts; Knowing when not to push

**What you''ll learn**

- Describe and apply: responding with facts.

this lesson covers ''responding with facts'' as listed in the NM-306 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''responding with facts'' applies to your own situation.

Training video coming soon.', null, 3),
  ((select id from public.courses where slug = 'nm-306'), 'Knowing when not to push', '## Module 2: Responding with facts; Knowing when not to push

**What you''ll learn**

- Describe and apply: knowing when not to push.

this lesson covers ''knowing when not to push'' as listed in the NM-306 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''knowing when not to push'' applies to your own situation.

Training video coming soon.', null, 4),
  ((select id from public.courses where slug = 'nm-306'), 'Follow-up timing', '## Module 3: Follow-up timing; Respecting a no

**What you''ll learn**

- Describe and apply: follow-up timing.

this lesson covers ''follow-up timing'' as listed in the NM-306 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''follow-up timing'' applies to your own situation.

Training video coming soon.', null, 5),
  ((select id from public.courses where slug = 'nm-306'), 'Respecting a no', '## Module 3: Follow-up timing; Respecting a no

**What you''ll learn**

- Describe and apply: respecting a no.

this lesson covers ''respecting a no'' as listed in the NM-306 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''respecting a no'' applies to your own situation.

Training video coming soon.', null, 6),
  ((select id from public.courses where slug = 'nm-306'), 'Course check-in & practical task', '## Course check-in

**Knowledge check** — 5 questions, pass mark 80%. Your trainer will run this with you.

**Short response**

In your own words, explain how two topics from NM-306 connect, using an example from your own situation.

**Reflection**

What was most useful in NM-306, what is still unclear, and what is your next action?

**Practical task**

Complete objection-response role-plays.

Share your written work and practical task with your trainer or team leader for review.', null, 7);
insert into public.courses (slug, category, title, description, level, status, sort_order) values ('nm-307', 'nv_network_marketing'::public.course_category, 'Customer Service, Retention & Referrals', 'NM-307 · Customer Service, Retention & Referrals (NM-307). Topics: Onboarding customers; service; feedback; complaint escalation; repeat-customer relationships; referrals with consent. Evidence: Create a customer-care follow-up sequence.', 'intermediate', 'published'::public.course_status, 331) on conflict (slug) do update set category = excluded.category, title = excluded.title, description = excluded.description, level = excluded.level, status = excluded.status, sort_order = excluded.sort_order, updated_at = now();
delete from public.lessons where course_id = (select id from public.courses where slug = 'nm-307');
insert into public.lessons (course_id, title, content, duration_minutes, sort_order) values
  ((select id from public.courses where slug = 'nm-307'), 'Onboarding customers', '## Module 1: Onboarding customers; Service

**What you''ll learn**

- Describe and apply: Onboarding customers.

this lesson covers ''Onboarding customers'' as listed in the NM-307 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''Onboarding customers'' applies to your own situation.

Training video coming soon.', null, 1),
  ((select id from public.courses where slug = 'nm-307'), 'Service', '## Module 1: Onboarding customers; Service

**What you''ll learn**

- Describe and apply: service.

this lesson covers ''service'' as listed in the NM-307 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''service'' applies to your own situation.

Training video coming soon.', null, 2),
  ((select id from public.courses where slug = 'nm-307'), 'Feedback', '## Module 2: Feedback; Complaint escalation

**What you''ll learn**

- Describe and apply: feedback.

this lesson covers ''feedback'' as listed in the NM-307 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''feedback'' applies to your own situation.

Training video coming soon.', null, 3),
  ((select id from public.courses where slug = 'nm-307'), 'Complaint escalation', '## Module 2: Feedback; Complaint escalation

**What you''ll learn**

- Describe and apply: complaint escalation.

this lesson covers ''complaint escalation'' as listed in the NM-307 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''complaint escalation'' applies to your own situation.

Training video coming soon.', null, 4),
  ((select id from public.courses where slug = 'nm-307'), 'Repeat-customer relationships', '## Module 3: Repeat-customer relationships; Referrals with consent

**What you''ll learn**

- Describe and apply: repeat-customer relationships.

this lesson covers ''repeat-customer relationships'' as listed in the NM-307 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''repeat-customer relationships'' applies to your own situation.

Training video coming soon.', null, 5),
  ((select id from public.courses where slug = 'nm-307'), 'Referrals with consent', '## Module 3: Repeat-customer relationships; Referrals with consent

**What you''ll learn**

- Describe and apply: referrals with consent.

this lesson covers ''referrals with consent'' as listed in the NM-307 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''referrals with consent'' applies to your own situation.

Training video coming soon.', null, 6),
  ((select id from public.courses where slug = 'nm-307'), 'Course check-in & practical task', '## Course check-in

**Knowledge check** — 5 questions, pass mark 80%. Your trainer will run this with you.

**Short response**

In your own words, explain how two topics from NM-307 connect, using an example from your own situation.

**Reflection**

What was most useful in NM-307, what is still unclear, and what is your next action?

**Practical task**

Create a customer-care follow-up sequence.

Share your written work and practical task with your trainer or team leader for review.', null, 7);
insert into public.courses (slug, category, title, description, level, status, sort_order) values ('nm-308', 'nv_network_marketing'::public.course_category, 'Team Onboarding & Duplication', 'NM-308 · Team Onboarding & Duplication (NM-308). Topics: New-member orientation; first steps; access to approved resources; coaching; simple repeatable processes; avoiding unsupported promises. Evidence: Build a new-member onboarding checklist.', 'intermediate', 'published'::public.course_status, 332) on conflict (slug) do update set category = excluded.category, title = excluded.title, description = excluded.description, level = excluded.level, status = excluded.status, sort_order = excluded.sort_order, updated_at = now();
delete from public.lessons where course_id = (select id from public.courses where slug = 'nm-308');
insert into public.lessons (course_id, title, content, duration_minutes, sort_order) values
  ((select id from public.courses where slug = 'nm-308'), 'New-member orientation', '## Module 1: New-member orientation; First steps

**What you''ll learn**

- Describe and apply: New-member orientation.

this lesson covers ''New-member orientation'' as listed in the NM-308 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''New-member orientation'' applies to your own situation.

Training video coming soon.', null, 1),
  ((select id from public.courses where slug = 'nm-308'), 'First steps', '## Module 1: New-member orientation; First steps

**What you''ll learn**

- Describe and apply: first steps.

this lesson covers ''first steps'' as listed in the NM-308 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''first steps'' applies to your own situation.

Training video coming soon.', null, 2),
  ((select id from public.courses where slug = 'nm-308'), 'Access to approved resources', '## Module 2: Access to approved resources; Coaching

**What you''ll learn**

- Describe and apply: access to approved resources.

this lesson covers ''access to approved resources'' as listed in the NM-308 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''access to approved resources'' applies to your own situation.

Training video coming soon.', null, 3),
  ((select id from public.courses where slug = 'nm-308'), 'Coaching', '## Module 2: Access to approved resources; Coaching

**What you''ll learn**

- Describe and apply: coaching.

this lesson covers ''coaching'' as listed in the NM-308 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''coaching'' applies to your own situation.

Training video coming soon.', null, 4),
  ((select id from public.courses where slug = 'nm-308'), 'Simple repeatable processes', '## Module 3: Simple repeatable processes; Avoiding unsupported promises

**What you''ll learn**

- Describe and apply: simple repeatable processes.

this lesson covers ''simple repeatable processes'' as listed in the NM-308 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''simple repeatable processes'' applies to your own situation.

Training video coming soon.', null, 5),
  ((select id from public.courses where slug = 'nm-308'), 'Avoiding unsupported promises', '## Module 3: Simple repeatable processes; Avoiding unsupported promises

**What you''ll learn**

- Describe and apply: avoiding unsupported promises.

this lesson covers ''avoiding unsupported promises'' as listed in the NM-308 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''avoiding unsupported promises'' applies to your own situation.

Training video coming soon.', null, 6),
  ((select id from public.courses where slug = 'nm-308'), 'Course check-in & practical task', '## Course check-in

**Knowledge check** — 5 questions, pass mark 80%. Your trainer will run this with you.

**Short response**

In your own words, explain how two topics from NM-308 connect, using an example from your own situation.

**Reflection**

What was most useful in NM-308, what is still unclear, and what is your next action?

**Practical task**

Build a new-member onboarding checklist.

Share your written work and practical task with your trainer or team leader for review.', null, 7);
insert into public.courses (slug, category, title, description, level, status, sort_order) values ('nm-309', 'nv_network_marketing'::public.course_category, 'Field Practice & Activity Review', 'NM-309 · Field Practice & Activity Review (NM-309). Topics: Planning activities; recording learning; reviewing conversations; identifying improvements; balancing activity with customer value. Evidence: Submit a reflective field-practice report.', 'intermediate', 'published'::public.course_status, 333) on conflict (slug) do update set category = excluded.category, title = excluded.title, description = excluded.description, level = excluded.level, status = excluded.status, sort_order = excluded.sort_order, updated_at = now();
delete from public.lessons where course_id = (select id from public.courses where slug = 'nm-309');
insert into public.lessons (course_id, title, content, duration_minutes, sort_order) values
  ((select id from public.courses where slug = 'nm-309'), 'Planning activities', '## Module 1: Planning activities; Recording learning

**What you''ll learn**

- Describe and apply: Planning activities.

this lesson covers ''Planning activities'' as listed in the NM-309 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''Planning activities'' applies to your own situation.

Training video coming soon.', null, 1),
  ((select id from public.courses where slug = 'nm-309'), 'Recording learning', '## Module 1: Planning activities; Recording learning

**What you''ll learn**

- Describe and apply: recording learning.

this lesson covers ''recording learning'' as listed in the NM-309 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''recording learning'' applies to your own situation.

Training video coming soon.', null, 2),
  ((select id from public.courses where slug = 'nm-309'), 'Reviewing conversations', '## Module 2: Reviewing conversations; Identifying improvements

**What you''ll learn**

- Describe and apply: reviewing conversations.

this lesson covers ''reviewing conversations'' as listed in the NM-309 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''reviewing conversations'' applies to your own situation.

Training video coming soon.', null, 3),
  ((select id from public.courses where slug = 'nm-309'), 'Identifying improvements', '## Module 2: Reviewing conversations; Identifying improvements

**What you''ll learn**

- Describe and apply: identifying improvements.

this lesson covers ''identifying improvements'' as listed in the NM-309 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''identifying improvements'' applies to your own situation.

Training video coming soon.', null, 4),
  ((select id from public.courses where slug = 'nm-309'), 'Balancing activity with customer value', '## Module 3: Balancing activity with customer value

**What you''ll learn**

- Describe and apply: balancing activity with customer value.

this lesson covers ''balancing activity with customer value'' as listed in the NM-309 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''balancing activity with customer value'' applies to your own situation.

Training video coming soon.', null, 5),
  ((select id from public.courses where slug = 'nm-309'), 'Course check-in & practical task', '## Course check-in

**Knowledge check** — 5 questions, pass mark 80%. Your trainer will run this with you.

**Short response**

In your own words, explain how two topics from NM-309 connect, using an example from your own situation.

**Reflection**

What was most useful in NM-309, what is still unclear, and what is your next action?

**Practical task**

Submit a reflective field-practice report.

Share your written work and practical task with your trainer or team leader for review.', null, 6);
insert into public.courses (slug, category, title, description, level, status, sort_order) values ('mf-401', 'nv_monetization_financial_intelligence'::public.course_category, 'Understanding Income Models', 'MF-401 · Understanding Income Models (MF-401). Topics: Service income; sales revenue; commissions; recurring versus variable income; gross versus net; uncertainty and risk. Evidence: Classify example income and expense scenarios.', 'beginner', 'published'::public.course_status, 434) on conflict (slug) do update set category = excluded.category, title = excluded.title, description = excluded.description, level = excluded.level, status = excluded.status, sort_order = excluded.sort_order, updated_at = now();
delete from public.lessons where course_id = (select id from public.courses where slug = 'mf-401');
insert into public.lessons (course_id, title, content, duration_minutes, sort_order) values
  ((select id from public.courses where slug = 'mf-401'), 'Service income', '## Module 1: Service income; Sales revenue

**What you''ll learn**

- Describe and apply: Service income.

this lesson covers ''Service income'' as listed in the MF-401 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''Service income'' applies to your own situation.

Training video coming soon.', null, 1),
  ((select id from public.courses where slug = 'mf-401'), 'Sales revenue', '## Module 1: Service income; Sales revenue

**What you''ll learn**

- Describe and apply: sales revenue.

this lesson covers ''sales revenue'' as listed in the MF-401 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''sales revenue'' applies to your own situation.

Training video coming soon.', null, 2),
  ((select id from public.courses where slug = 'mf-401'), 'Commissions', '## Module 2: Commissions; Recurring versus variable income

**What you''ll learn**

- Describe and apply: commissions.

this lesson covers ''commissions'' as listed in the MF-401 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''commissions'' applies to your own situation.

Training video coming soon.', null, 3),
  ((select id from public.courses where slug = 'mf-401'), 'Recurring versus variable income', '## Module 2: Commissions; Recurring versus variable income

**What you''ll learn**

- Describe and apply: recurring versus variable income.

this lesson covers ''recurring versus variable income'' as listed in the MF-401 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''recurring versus variable income'' applies to your own situation.

Training video coming soon.', null, 4),
  ((select id from public.courses where slug = 'mf-401'), 'Gross versus net', '## Module 3: Gross versus net; Uncertainty and risk

**What you''ll learn**

- Describe and apply: gross versus net.

this lesson covers ''gross versus net'' as listed in the MF-401 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''gross versus net'' applies to your own situation.

Training video coming soon.', null, 5),
  ((select id from public.courses where slug = 'mf-401'), 'Uncertainty and risk', '## Module 3: Gross versus net; Uncertainty and risk

**What you''ll learn**

- Describe and apply: uncertainty and risk.

this lesson covers ''uncertainty and risk'' as listed in the MF-401 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''uncertainty and risk'' applies to your own situation.

Training video coming soon.', null, 6),
  ((select id from public.courses where slug = 'mf-401'), 'Course check-in & practical task', '## Course check-in

**Knowledge check** — 5 questions, pass mark 80%. Your trainer will run this with you.

**Short response**

In your own words, explain how two topics from MF-401 connect, using an example from your own situation.

**Reflection**

What was most useful in MF-401, what is still unclear, and what is your next action?

**Practical task**

Classify example income and expense scenarios.

Share your written work and practical task with your trainer or team leader for review.', null, 7);
insert into public.courses (slug, category, title, description, level, status, sort_order) values ('mf-402', 'nv_monetization_financial_intelligence'::public.course_category, 'Pricing & Packaging Services', 'MF-402 · Pricing & Packaging Services (MF-402). Topics: Scope; value; time; costs; packages; revisions; payment terms; avoiding unsustainable pricing. Evidence: Create a sample service package and pricing rationale.', 'beginner', 'published'::public.course_status, 435) on conflict (slug) do update set category = excluded.category, title = excluded.title, description = excluded.description, level = excluded.level, status = excluded.status, sort_order = excluded.sort_order, updated_at = now();
delete from public.lessons where course_id = (select id from public.courses where slug = 'mf-402');
insert into public.lessons (course_id, title, content, duration_minutes, sort_order) values
  ((select id from public.courses where slug = 'mf-402'), 'Scope', '## Module 1: Scope; Value

**What you''ll learn**

- Describe and apply: Scope.

this lesson covers ''Scope'' as listed in the MF-402 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''Scope'' applies to your own situation.

Training video coming soon.', null, 1),
  ((select id from public.courses where slug = 'mf-402'), 'Value', '## Module 1: Scope; Value

**What you''ll learn**

- Describe and apply: value.

this lesson covers ''value'' as listed in the MF-402 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''value'' applies to your own situation.

Training video coming soon.', null, 2),
  ((select id from public.courses where slug = 'mf-402'), 'Time', '## Module 2: Time; Costs

**What you''ll learn**

- Describe and apply: time.

this lesson covers ''time'' as listed in the MF-402 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''time'' applies to your own situation.

Training video coming soon.', null, 3),
  ((select id from public.courses where slug = 'mf-402'), 'Costs', '## Module 2: Time; Costs

**What you''ll learn**

- Describe and apply: costs.

this lesson covers ''costs'' as listed in the MF-402 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''costs'' applies to your own situation.

Training video coming soon.', null, 4),
  ((select id from public.courses where slug = 'mf-402'), 'Packages', '## Module 3: Packages; Revisions

**What you''ll learn**

- Describe and apply: packages.

this lesson covers ''packages'' as listed in the MF-402 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''packages'' applies to your own situation.

Training video coming soon.', null, 5),
  ((select id from public.courses where slug = 'mf-402'), 'Revisions', '## Module 3: Packages; Revisions

**What you''ll learn**

- Describe and apply: revisions.

this lesson covers ''revisions'' as listed in the MF-402 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''revisions'' applies to your own situation.

Training video coming soon.', null, 6),
  ((select id from public.courses where slug = 'mf-402'), 'Payment terms', '## Module 4: Payment terms; Avoiding unsustainable pricing

**What you''ll learn**

- Describe and apply: payment terms.

this lesson covers ''payment terms'' as listed in the MF-402 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''payment terms'' applies to your own situation.

Training video coming soon.', null, 7),
  ((select id from public.courses where slug = 'mf-402'), 'Avoiding unsustainable pricing', '## Module 4: Payment terms; Avoiding unsustainable pricing

**What you''ll learn**

- Describe and apply: avoiding unsustainable pricing.

this lesson covers ''avoiding unsustainable pricing'' as listed in the MF-402 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''avoiding unsustainable pricing'' applies to your own situation.

Training video coming soon.', null, 8),
  ((select id from public.courses where slug = 'mf-402'), 'Course check-in & practical task', '## Course check-in

**Knowledge check** — 5 questions, pass mark 80%. Your trainer will run this with you.

**Short response**

In your own words, explain how two topics from MF-402 connect, using an example from your own situation.

**Reflection**

What was most useful in MF-402, what is still unclear, and what is your next action?

**Practical task**

Create a sample service package and pricing rationale.

Share your written work and practical task with your trainer or team leader for review.', null, 9);
insert into public.courses (slug, category, title, description, level, status, sort_order) values ('mf-403', 'nv_monetization_financial_intelligence'::public.course_category, 'Client Acquisition & Sales Process', 'MF-403 · Client Acquisition & Sales Process (MF-403). Topics: Lead qualification; outreach; discovery; proposals; negotiation; closing; onboarding; retention. Evidence: Map a complete client acquisition process.', 'intermediate', 'published'::public.course_status, 436) on conflict (slug) do update set category = excluded.category, title = excluded.title, description = excluded.description, level = excluded.level, status = excluded.status, sort_order = excluded.sort_order, updated_at = now();
delete from public.lessons where course_id = (select id from public.courses where slug = 'mf-403');
insert into public.lessons (course_id, title, content, duration_minutes, sort_order) values
  ((select id from public.courses where slug = 'mf-403'), 'Lead qualification', '## Module 1: Lead qualification; Outreach

**What you''ll learn**

- Describe and apply: Lead qualification.

this lesson covers ''Lead qualification'' as listed in the MF-403 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''Lead qualification'' applies to your own situation.

Training video coming soon.', null, 1),
  ((select id from public.courses where slug = 'mf-403'), 'Outreach', '## Module 1: Lead qualification; Outreach

**What you''ll learn**

- Describe and apply: outreach.

this lesson covers ''outreach'' as listed in the MF-403 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''outreach'' applies to your own situation.

Training video coming soon.', null, 2),
  ((select id from public.courses where slug = 'mf-403'), 'Discovery', '## Module 2: Discovery; Proposals

**What you''ll learn**

- Describe and apply: discovery.

this lesson covers ''discovery'' as listed in the MF-403 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''discovery'' applies to your own situation.

Training video coming soon.', null, 3),
  ((select id from public.courses where slug = 'mf-403'), 'Proposals', '## Module 2: Discovery; Proposals

**What you''ll learn**

- Describe and apply: proposals.

this lesson covers ''proposals'' as listed in the MF-403 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''proposals'' applies to your own situation.

Training video coming soon.', null, 4),
  ((select id from public.courses where slug = 'mf-403'), 'Negotiation', '## Module 3: Negotiation; Closing

**What you''ll learn**

- Describe and apply: negotiation.

this lesson covers ''negotiation'' as listed in the MF-403 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''negotiation'' applies to your own situation.

Training video coming soon.', null, 5),
  ((select id from public.courses where slug = 'mf-403'), 'Closing', '## Module 3: Negotiation; Closing

**What you''ll learn**

- Describe and apply: closing.

this lesson covers ''closing'' as listed in the MF-403 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''closing'' applies to your own situation.

Training video coming soon.', null, 6),
  ((select id from public.courses where slug = 'mf-403'), 'Onboarding', '## Module 4: Onboarding; Retention

**What you''ll learn**

- Describe and apply: onboarding.

this lesson covers ''onboarding'' as listed in the MF-403 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''onboarding'' applies to your own situation.

Training video coming soon.', null, 7),
  ((select id from public.courses where slug = 'mf-403'), 'Retention', '## Module 4: Onboarding; Retention

**What you''ll learn**

- Describe and apply: retention.

this lesson covers ''retention'' as listed in the MF-403 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''retention'' applies to your own situation.

Training video coming soon.', null, 8),
  ((select id from public.courses where slug = 'mf-403'), 'Course check-in & practical task', '## Course check-in

**Knowledge check** — 5 questions, pass mark 80%. Your trainer will run this with you.

**Short response**

In your own words, explain how two topics from MF-403 connect, using an example from your own situation.

**Reflection**

What was most useful in MF-403, what is still unclear, and what is your next action?

**Practical task**

Map a complete client acquisition process.

Share your written work and practical task with your trainer or team leader for review.', null, 9);
insert into public.courses (slug, category, title, description, level, status, sort_order) values ('mf-404', 'nv_monetization_financial_intelligence'::public.course_category, 'Personal Budgeting & Cash Flow', 'MF-404 · Personal Budgeting & Cash Flow (MF-404). Topics: Income planning; needs and wants; spending plan; emergency savings concepts; cash-flow tracking. Evidence: Prepare a monthly sample budget.', 'intermediate', 'published'::public.course_status, 437) on conflict (slug) do update set category = excluded.category, title = excluded.title, description = excluded.description, level = excluded.level, status = excluded.status, sort_order = excluded.sort_order, updated_at = now();
delete from public.lessons where course_id = (select id from public.courses where slug = 'mf-404');
insert into public.lessons (course_id, title, content, duration_minutes, sort_order) values
  ((select id from public.courses where slug = 'mf-404'), 'Income planning', '## Module 1: Income planning; Needs and wants

**What you''ll learn**

- Describe and apply: Income planning.

this lesson covers ''Income planning'' as listed in the MF-404 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''Income planning'' applies to your own situation.

Training video coming soon.', null, 1),
  ((select id from public.courses where slug = 'mf-404'), 'Needs and wants', '## Module 1: Income planning; Needs and wants

**What you''ll learn**

- Describe and apply: needs and wants.

this lesson covers ''needs and wants'' as listed in the MF-404 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''needs and wants'' applies to your own situation.

Training video coming soon.', null, 2),
  ((select id from public.courses where slug = 'mf-404'), 'Spending plan', '## Module 2: Spending plan; Emergency savings concepts

**What you''ll learn**

- Describe and apply: spending plan.

this lesson covers ''spending plan'' as listed in the MF-404 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''spending plan'' applies to your own situation.

Training video coming soon.', null, 3),
  ((select id from public.courses where slug = 'mf-404'), 'Emergency savings concepts', '## Module 2: Spending plan; Emergency savings concepts

**What you''ll learn**

- Describe and apply: emergency savings concepts.

this lesson covers ''emergency savings concepts'' as listed in the MF-404 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''emergency savings concepts'' applies to your own situation.

Training video coming soon.', null, 4),
  ((select id from public.courses where slug = 'mf-404'), 'Cash-flow tracking', '## Module 3: Cash-flow tracking

**What you''ll learn**

- Describe and apply: cash-flow tracking.

this lesson covers ''cash-flow tracking'' as listed in the MF-404 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''cash-flow tracking'' applies to your own situation.

Training video coming soon.', null, 5),
  ((select id from public.courses where slug = 'mf-404'), 'Course check-in & practical task', '## Course check-in

**Knowledge check** — 5 questions, pass mark 80%. Your trainer will run this with you.

**Short response**

In your own words, explain how two topics from MF-404 connect, using an example from your own situation.

**Reflection**

What was most useful in MF-404, what is still unclear, and what is your next action?

**Practical task**

Prepare a monthly sample budget.

Share your written work and practical task with your trainer or team leader for review.', null, 6);
insert into public.courses (slug, category, title, description, level, status, sort_order) values ('mf-405', 'nv_monetization_financial_intelligence'::public.course_category, 'Business Finance & Record Keeping', 'MF-405 · Business Finance & Record Keeping (MF-405). Topics: Revenue; expenses; invoices; receipts; bookkeeping basics; separating personal and business transactions. Evidence: Create a sample income-and-expense register.', 'intermediate', 'published'::public.course_status, 438) on conflict (slug) do update set category = excluded.category, title = excluded.title, description = excluded.description, level = excluded.level, status = excluded.status, sort_order = excluded.sort_order, updated_at = now();
delete from public.lessons where course_id = (select id from public.courses where slug = 'mf-405');
insert into public.lessons (course_id, title, content, duration_minutes, sort_order) values
  ((select id from public.courses where slug = 'mf-405'), 'Revenue', '## Module 1: Revenue; Expenses

**What you''ll learn**

- Describe and apply: Revenue.

this lesson covers ''Revenue'' as listed in the MF-405 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''Revenue'' applies to your own situation.

Training video coming soon.', null, 1),
  ((select id from public.courses where slug = 'mf-405'), 'Expenses', '## Module 1: Revenue; Expenses

**What you''ll learn**

- Describe and apply: expenses.

this lesson covers ''expenses'' as listed in the MF-405 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''expenses'' applies to your own situation.

Training video coming soon.', null, 2),
  ((select id from public.courses where slug = 'mf-405'), 'Invoices', '## Module 2: Invoices; Receipts

**What you''ll learn**

- Describe and apply: invoices.

this lesson covers ''invoices'' as listed in the MF-405 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''invoices'' applies to your own situation.

Training video coming soon.', null, 3),
  ((select id from public.courses where slug = 'mf-405'), 'Receipts', '## Module 2: Invoices; Receipts

**What you''ll learn**

- Describe and apply: receipts.

this lesson covers ''receipts'' as listed in the MF-405 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''receipts'' applies to your own situation.

Training video coming soon.', null, 4),
  ((select id from public.courses where slug = 'mf-405'), 'Bookkeeping basics', '## Module 3: Bookkeeping basics; Separating personal and business transactions

**What you''ll learn**

- Describe and apply: bookkeeping basics.

this lesson covers ''bookkeeping basics'' as listed in the MF-405 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''bookkeeping basics'' applies to your own situation.

Training video coming soon.', null, 5),
  ((select id from public.courses where slug = 'mf-405'), 'Separating personal and business transactions', '## Module 3: Bookkeeping basics; Separating personal and business transactions

**What you''ll learn**

- Describe and apply: separating personal and business transactions.

this lesson covers ''separating personal and business transactions'' as listed in the MF-405 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''separating personal and business transactions'' applies to your own situation.

Training video coming soon.', null, 6),
  ((select id from public.courses where slug = 'mf-405'), 'Course check-in & practical task', '## Course check-in

**Knowledge check** — 5 questions, pass mark 80%. Your trainer will run this with you.

**Short response**

In your own words, explain how two topics from MF-405 connect, using an example from your own situation.

**Reflection**

What was most useful in MF-405, what is still unclear, and what is your next action?

**Practical task**

Create a sample income-and-expense register.

Share your written work and practical task with your trainer or team leader for review.', null, 7);
insert into public.courses (slug, category, title, description, level, status, sort_order) values ('mf-406', 'nv_monetization_financial_intelligence'::public.course_category, 'Subscriptions, Tools & Business Costs', 'MF-406 · Subscriptions, Tools & Business Costs (MF-406). Topics: Evaluating software; trial periods; recurring payments; cancellation; return on cost; affordability. Evidence: Audit a sample tools budget and recommend priorities.', 'advanced', 'published'::public.course_status, 439) on conflict (slug) do update set category = excluded.category, title = excluded.title, description = excluded.description, level = excluded.level, status = excluded.status, sort_order = excluded.sort_order, updated_at = now();
delete from public.lessons where course_id = (select id from public.courses where slug = 'mf-406');
insert into public.lessons (course_id, title, content, duration_minutes, sort_order) values
  ((select id from public.courses where slug = 'mf-406'), 'Evaluating software', '## Module 1: Evaluating software; Trial periods

**What you''ll learn**

- Describe and apply: Evaluating software.

this lesson covers ''Evaluating software'' as listed in the MF-406 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''Evaluating software'' applies to your own situation.

Training video coming soon.', null, 1),
  ((select id from public.courses where slug = 'mf-406'), 'Trial periods', '## Module 1: Evaluating software; Trial periods

**What you''ll learn**

- Describe and apply: trial periods.

this lesson covers ''trial periods'' as listed in the MF-406 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''trial periods'' applies to your own situation.

Training video coming soon.', null, 2),
  ((select id from public.courses where slug = 'mf-406'), 'Recurring payments', '## Module 2: Recurring payments; Cancellation

**What you''ll learn**

- Describe and apply: recurring payments.

this lesson covers ''recurring payments'' as listed in the MF-406 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''recurring payments'' applies to your own situation.

Training video coming soon.', null, 3),
  ((select id from public.courses where slug = 'mf-406'), 'Cancellation', '## Module 2: Recurring payments; Cancellation

**What you''ll learn**

- Describe and apply: cancellation.

this lesson covers ''cancellation'' as listed in the MF-406 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''cancellation'' applies to your own situation.

Training video coming soon.', null, 4),
  ((select id from public.courses where slug = 'mf-406'), 'Return on cost', '## Module 3: Return on cost; Affordability

**What you''ll learn**

- Describe and apply: return on cost.

this lesson covers ''return on cost'' as listed in the MF-406 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''return on cost'' applies to your own situation.

Training video coming soon.', null, 5),
  ((select id from public.courses where slug = 'mf-406'), 'Affordability', '## Module 3: Return on cost; Affordability

**What you''ll learn**

- Describe and apply: affordability.

this lesson covers ''affordability'' as listed in the MF-406 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''affordability'' applies to your own situation.

Training video coming soon.', null, 6),
  ((select id from public.courses where slug = 'mf-406'), 'Course check-in & practical task', '## Course check-in

**Knowledge check** — 5 questions, pass mark 80%. Your trainer will run this with you.

**Short response**

In your own words, explain how two topics from MF-406 connect, using an example from your own situation.

**Reflection**

What was most useful in MF-406, what is still unclear, and what is your next action?

**Practical task**

Audit a sample tools budget and recommend priorities.

Share your written work and practical task with your trainer or team leader for review.', null, 7);
insert into public.courses (slug, category, title, description, level, status, sort_order) values ('mf-407', 'nv_monetization_financial_intelligence'::public.course_category, 'Savings, Reinvestment & Financial Decisions', 'MF-407 · Savings, Reinvestment & Financial Decisions (MF-407). Topics: Short- and long-term goals; risk; diversification concepts; reinvestment trade-offs; avoiding debt pressure and unrealistic returns. Evidence: Create a personal financial learning and goals plan.', 'advanced', 'published'::public.course_status, 440) on conflict (slug) do update set category = excluded.category, title = excluded.title, description = excluded.description, level = excluded.level, status = excluded.status, sort_order = excluded.sort_order, updated_at = now();
delete from public.lessons where course_id = (select id from public.courses where slug = 'mf-407');
insert into public.lessons (course_id, title, content, duration_minutes, sort_order) values
  ((select id from public.courses where slug = 'mf-407'), 'Short- and long-term goals', '## Module 1: Short- and long-term goals; Risk

**What you''ll learn**

- Describe and apply: Short- and long-term goals.

this lesson covers ''Short- and long-term goals'' as listed in the MF-407 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''Short- and long-term goals'' applies to your own situation.

Training video coming soon.', null, 1),
  ((select id from public.courses where slug = 'mf-407'), 'Risk', '## Module 1: Short- and long-term goals; Risk

**What you''ll learn**

- Describe and apply: risk.

this lesson covers ''risk'' as listed in the MF-407 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''risk'' applies to your own situation.

Training video coming soon.', null, 2),
  ((select id from public.courses where slug = 'mf-407'), 'Diversification concepts', '## Module 2: Diversification concepts; Reinvestment trade-offs

**What you''ll learn**

- Describe and apply: diversification concepts.

this lesson covers ''diversification concepts'' as listed in the MF-407 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''diversification concepts'' applies to your own situation.

Training video coming soon.', null, 3),
  ((select id from public.courses where slug = 'mf-407'), 'Reinvestment trade-offs', '## Module 2: Diversification concepts; Reinvestment trade-offs

**What you''ll learn**

- Describe and apply: reinvestment trade-offs.

this lesson covers ''reinvestment trade-offs'' as listed in the MF-407 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''reinvestment trade-offs'' applies to your own situation.

Training video coming soon.', null, 4),
  ((select id from public.courses where slug = 'mf-407'), 'Avoiding debt pressure and unrealistic returns', '## Module 3: Avoiding debt pressure and unrealistic returns

**What you''ll learn**

- Describe and apply: avoiding debt pressure and unrealistic returns.

this lesson covers ''avoiding debt pressure and unrealistic returns'' as listed in the MF-407 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''avoiding debt pressure and unrealistic returns'' applies to your own situation.

Training video coming soon.', null, 5),
  ((select id from public.courses where slug = 'mf-407'), 'Course check-in & practical task', '## Course check-in

**Knowledge check** — 5 questions, pass mark 80%. Your trainer will run this with you.

**Short response**

In your own words, explain how two topics from MF-407 connect, using an example from your own situation.

**Reflection**

What was most useful in MF-407, what is still unclear, and what is your next action?

**Practical task**

Create a personal financial learning and goals plan.

Share your written work and practical task with your trainer or team leader for review.', null, 6);
insert into public.courses (slug, category, title, description, level, status, sort_order) values ('ld-501', 'nv_leadership_team_development'::public.course_category, 'Leadership Foundations', 'LD-501 · Leadership Foundations (LD-501). Topics: Responsibility; example-setting; service; trust; consistency; decision-making. Evidence: Complete a leadership self-assessment.', 'intermediate', 'published'::public.course_status, 541) on conflict (slug) do update set category = excluded.category, title = excluded.title, description = excluded.description, level = excluded.level, status = excluded.status, sort_order = excluded.sort_order, updated_at = now();
delete from public.lessons where course_id = (select id from public.courses where slug = 'ld-501');
insert into public.lessons (course_id, title, content, duration_minutes, sort_order) values
  ((select id from public.courses where slug = 'ld-501'), 'Responsibility', '## Module 1: Responsibility; Example-setting

**What you''ll learn**

- Describe and apply: Responsibility.

this lesson covers ''Responsibility'' as listed in the LD-501 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''Responsibility'' applies to your own situation.

Training video coming soon.', null, 1),
  ((select id from public.courses where slug = 'ld-501'), 'Example-setting', '## Module 1: Responsibility; Example-setting

**What you''ll learn**

- Describe and apply: example-setting.

this lesson covers ''example-setting'' as listed in the LD-501 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''example-setting'' applies to your own situation.

Training video coming soon.', null, 2),
  ((select id from public.courses where slug = 'ld-501'), 'Service', '## Module 2: Service; Trust

**What you''ll learn**

- Describe and apply: service.

this lesson covers ''service'' as listed in the LD-501 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''service'' applies to your own situation.

Training video coming soon.', null, 3),
  ((select id from public.courses where slug = 'ld-501'), 'Trust', '## Module 2: Service; Trust

**What you''ll learn**

- Describe and apply: trust.

this lesson covers ''trust'' as listed in the LD-501 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''trust'' applies to your own situation.

Training video coming soon.', null, 4),
  ((select id from public.courses where slug = 'ld-501'), 'Consistency', '## Module 3: Consistency; Decision-making

**What you''ll learn**

- Describe and apply: consistency.

this lesson covers ''consistency'' as listed in the LD-501 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''consistency'' applies to your own situation.

Training video coming soon.', null, 5),
  ((select id from public.courses where slug = 'ld-501'), 'Decision-making', '## Module 3: Consistency; Decision-making

**What you''ll learn**

- Describe and apply: decision-making.

this lesson covers ''decision-making'' as listed in the LD-501 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''decision-making'' applies to your own situation.

Training video coming soon.', null, 6),
  ((select id from public.courses where slug = 'ld-501'), 'Course check-in & practical task', '## Course check-in

**Knowledge check** — 5 questions, pass mark 80%. Your trainer will run this with you.

**Short response**

In your own words, explain how two topics from LD-501 connect, using an example from your own situation.

**Reflection**

What was most useful in LD-501, what is still unclear, and what is your next action?

**Practical task**

Complete a leadership self-assessment.

Share your written work and practical task with your trainer or team leader for review.', null, 7);
insert into public.courses (slug, category, title, description, level, status, sort_order) values ('ld-502', 'nv_leadership_team_development'::public.course_category, 'Communication & Influence', 'LD-502 · Communication & Influence (LD-502). Topics: Listening; clarity; feedback; meeting communication; presenting ideas; respectful influence. Evidence: Facilitate a short practice discussion.', 'intermediate', 'published'::public.course_status, 542) on conflict (slug) do update set category = excluded.category, title = excluded.title, description = excluded.description, level = excluded.level, status = excluded.status, sort_order = excluded.sort_order, updated_at = now();
delete from public.lessons where course_id = (select id from public.courses where slug = 'ld-502');
insert into public.lessons (course_id, title, content, duration_minutes, sort_order) values
  ((select id from public.courses where slug = 'ld-502'), 'Listening', '## Module 1: Listening; Clarity

**What you''ll learn**

- Describe and apply: Listening.

this lesson covers ''Listening'' as listed in the LD-502 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''Listening'' applies to your own situation.

Training video coming soon.', null, 1),
  ((select id from public.courses where slug = 'ld-502'), 'Clarity', '## Module 1: Listening; Clarity

**What you''ll learn**

- Describe and apply: clarity.

this lesson covers ''clarity'' as listed in the LD-502 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''clarity'' applies to your own situation.

Training video coming soon.', null, 2),
  ((select id from public.courses where slug = 'ld-502'), 'Feedback', '## Module 2: Feedback; Meeting communication

**What you''ll learn**

- Describe and apply: feedback.

this lesson covers ''feedback'' as listed in the LD-502 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''feedback'' applies to your own situation.

Training video coming soon.', null, 3),
  ((select id from public.courses where slug = 'ld-502'), 'Meeting communication', '## Module 2: Feedback; Meeting communication

**What you''ll learn**

- Describe and apply: meeting communication.

this lesson covers ''meeting communication'' as listed in the LD-502 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''meeting communication'' applies to your own situation.

Training video coming soon.', null, 4),
  ((select id from public.courses where slug = 'ld-502'), 'Presenting ideas', '## Module 3: Presenting ideas; Respectful influence

**What you''ll learn**

- Describe and apply: presenting ideas.

this lesson covers ''presenting ideas'' as listed in the LD-502 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''presenting ideas'' applies to your own situation.

Training video coming soon.', null, 5),
  ((select id from public.courses where slug = 'ld-502'), 'Respectful influence', '## Module 3: Presenting ideas; Respectful influence

**What you''ll learn**

- Describe and apply: respectful influence.

this lesson covers ''respectful influence'' as listed in the LD-502 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''respectful influence'' applies to your own situation.

Training video coming soon.', null, 6),
  ((select id from public.courses where slug = 'ld-502'), 'Course check-in & practical task', '## Course check-in

**Knowledge check** — 5 questions, pass mark 80%. Your trainer will run this with you.

**Short response**

In your own words, explain how two topics from LD-502 connect, using an example from your own situation.

**Reflection**

What was most useful in LD-502, what is still unclear, and what is your next action?

**Practical task**

Facilitate a short practice discussion.

Share your written work and practical task with your trainer or team leader for review.', null, 7);
insert into public.courses (slug, category, title, description, level, status, sort_order) values ('ld-503', 'nv_leadership_team_development'::public.course_category, 'Coaching & Mentorship', 'LD-503 · Coaching & Mentorship (LD-503). Topics: Questions; goal setting; action plans; boundaries; follow-up; referral and escalation. Evidence: Conduct a supervised practice coaching session.', 'advanced', 'published'::public.course_status, 543) on conflict (slug) do update set category = excluded.category, title = excluded.title, description = excluded.description, level = excluded.level, status = excluded.status, sort_order = excluded.sort_order, updated_at = now();
delete from public.lessons where course_id = (select id from public.courses where slug = 'ld-503');
insert into public.lessons (course_id, title, content, duration_minutes, sort_order) values
  ((select id from public.courses where slug = 'ld-503'), 'Questions', '## Module 1: Questions; Goal setting

**What you''ll learn**

- Describe and apply: Questions.

this lesson covers ''Questions'' as listed in the LD-503 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''Questions'' applies to your own situation.

Training video coming soon.', null, 1),
  ((select id from public.courses where slug = 'ld-503'), 'Goal setting', '## Module 1: Questions; Goal setting

**What you''ll learn**

- Describe and apply: goal setting.

this lesson covers ''goal setting'' as listed in the LD-503 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''goal setting'' applies to your own situation.

Training video coming soon.', null, 2),
  ((select id from public.courses where slug = 'ld-503'), 'Action plans', '## Module 2: Action plans; Boundaries

**What you''ll learn**

- Describe and apply: action plans.

this lesson covers ''action plans'' as listed in the LD-503 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''action plans'' applies to your own situation.

Training video coming soon.', null, 3),
  ((select id from public.courses where slug = 'ld-503'), 'Boundaries', '## Module 2: Action plans; Boundaries

**What you''ll learn**

- Describe and apply: boundaries.

this lesson covers ''boundaries'' as listed in the LD-503 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''boundaries'' applies to your own situation.

Training video coming soon.', null, 4),
  ((select id from public.courses where slug = 'ld-503'), 'Follow-up', '## Module 3: Follow-up; Referral and escalation

**What you''ll learn**

- Describe and apply: follow-up.

this lesson covers ''follow-up'' as listed in the LD-503 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''follow-up'' applies to your own situation.

Training video coming soon.', null, 5),
  ((select id from public.courses where slug = 'ld-503'), 'Referral and escalation', '## Module 3: Follow-up; Referral and escalation

**What you''ll learn**

- Describe and apply: referral and escalation.

this lesson covers ''referral and escalation'' as listed in the LD-503 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''referral and escalation'' applies to your own situation.

Training video coming soon.', null, 6),
  ((select id from public.courses where slug = 'ld-503'), 'Course check-in & practical task', '## Course check-in

**Knowledge check** — 5 questions, pass mark 80%. Your trainer will run this with you.

**Short response**

In your own words, explain how two topics from LD-503 connect, using an example from your own situation.

**Reflection**

What was most useful in LD-503, what is still unclear, and what is your next action?

**Practical task**

Conduct a supervised practice coaching session.

Share your written work and practical task with your trainer or team leader for review.', null, 7);
insert into public.courses (slug, category, title, description, level, status, sort_order) values ('ld-504', 'nv_leadership_team_development'::public.course_category, 'Team Management & Accountability', 'LD-504 · Team Management & Accountability (LD-504). Topics: Team roles; expectations; check-ins; performance conversations; recognition; support. Evidence: Create a team operating rhythm.', 'advanced', 'published'::public.course_status, 544) on conflict (slug) do update set category = excluded.category, title = excluded.title, description = excluded.description, level = excluded.level, status = excluded.status, sort_order = excluded.sort_order, updated_at = now();
delete from public.lessons where course_id = (select id from public.courses where slug = 'ld-504');
insert into public.lessons (course_id, title, content, duration_minutes, sort_order) values
  ((select id from public.courses where slug = 'ld-504'), 'Team roles', '## Module 1: Team roles; Expectations

**What you''ll learn**

- Describe and apply: Team roles.

this lesson covers ''Team roles'' as listed in the LD-504 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''Team roles'' applies to your own situation.

Training video coming soon.', null, 1),
  ((select id from public.courses where slug = 'ld-504'), 'Expectations', '## Module 1: Team roles; Expectations

**What you''ll learn**

- Describe and apply: expectations.

this lesson covers ''expectations'' as listed in the LD-504 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''expectations'' applies to your own situation.

Training video coming soon.', null, 2),
  ((select id from public.courses where slug = 'ld-504'), 'Check-ins', '## Module 2: Check-ins; Performance conversations

**What you''ll learn**

- Describe and apply: check-ins.

this lesson covers ''check-ins'' as listed in the LD-504 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''check-ins'' applies to your own situation.

Training video coming soon.', null, 3),
  ((select id from public.courses where slug = 'ld-504'), 'Performance conversations', '## Module 2: Check-ins; Performance conversations

**What you''ll learn**

- Describe and apply: performance conversations.

this lesson covers ''performance conversations'' as listed in the LD-504 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''performance conversations'' applies to your own situation.

Training video coming soon.', null, 4),
  ((select id from public.courses where slug = 'ld-504'), 'Recognition', '## Module 3: Recognition; Support

**What you''ll learn**

- Describe and apply: recognition.

this lesson covers ''recognition'' as listed in the LD-504 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''recognition'' applies to your own situation.

Training video coming soon.', null, 5),
  ((select id from public.courses where slug = 'ld-504'), 'Support', '## Module 3: Recognition; Support

**What you''ll learn**

- Describe and apply: support.

this lesson covers ''support'' as listed in the LD-504 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''support'' applies to your own situation.

Training video coming soon.', null, 6),
  ((select id from public.courses where slug = 'ld-504'), 'Course check-in & practical task', '## Course check-in

**Knowledge check** — 5 questions, pass mark 80%. Your trainer will run this with you.

**Short response**

In your own words, explain how two topics from LD-504 connect, using an example from your own situation.

**Reflection**

What was most useful in LD-504, what is still unclear, and what is your next action?

**Practical task**

Create a team operating rhythm.

Share your written work and practical task with your trainer or team leader for review.', null, 7);
insert into public.courses (slug, category, title, description, level, status, sort_order) values ('ld-505', 'nv_leadership_team_development'::public.course_category, 'Training & Facilitation Skills', 'LD-505 · Training & Facilitation Skills (LD-505). Topics: Lesson planning; learning outcomes; demonstrations; learner engagement; inclusive facilitation; feedback. Evidence: Deliver a short training session for observation.', 'advanced', 'published'::public.course_status, 545) on conflict (slug) do update set category = excluded.category, title = excluded.title, description = excluded.description, level = excluded.level, status = excluded.status, sort_order = excluded.sort_order, updated_at = now();
delete from public.lessons where course_id = (select id from public.courses where slug = 'ld-505');
insert into public.lessons (course_id, title, content, duration_minutes, sort_order) values
  ((select id from public.courses where slug = 'ld-505'), 'Lesson planning', '## Module 1: Lesson planning; Learning outcomes

**What you''ll learn**

- Describe and apply: Lesson planning.

this lesson covers ''Lesson planning'' as listed in the LD-505 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''Lesson planning'' applies to your own situation.

Training video coming soon.', null, 1),
  ((select id from public.courses where slug = 'ld-505'), 'Learning outcomes', '## Module 1: Lesson planning; Learning outcomes

**What you''ll learn**

- Describe and apply: learning outcomes.

this lesson covers ''learning outcomes'' as listed in the LD-505 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''learning outcomes'' applies to your own situation.

Training video coming soon.', null, 2),
  ((select id from public.courses where slug = 'ld-505'), 'Demonstrations', '## Module 2: Demonstrations; Learner engagement

**What you''ll learn**

- Describe and apply: demonstrations.

this lesson covers ''demonstrations'' as listed in the LD-505 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''demonstrations'' applies to your own situation.

Training video coming soon.', null, 3),
  ((select id from public.courses where slug = 'ld-505'), 'Learner engagement', '## Module 2: Demonstrations; Learner engagement

**What you''ll learn**

- Describe and apply: learner engagement.

this lesson covers ''learner engagement'' as listed in the LD-505 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''learner engagement'' applies to your own situation.

Training video coming soon.', null, 4),
  ((select id from public.courses where slug = 'ld-505'), 'Inclusive facilitation', '## Module 3: Inclusive facilitation; Feedback

**What you''ll learn**

- Describe and apply: inclusive facilitation.

this lesson covers ''inclusive facilitation'' as listed in the LD-505 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''inclusive facilitation'' applies to your own situation.

Training video coming soon.', null, 5),
  ((select id from public.courses where slug = 'ld-505'), 'Feedback', '## Module 3: Inclusive facilitation; Feedback

**What you''ll learn**

- Describe and apply: feedback.

this lesson covers ''feedback'' as listed in the LD-505 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''feedback'' applies to your own situation.

Training video coming soon.', null, 6),
  ((select id from public.courses where slug = 'ld-505'), 'Course check-in & practical task', '## Course check-in

**Knowledge check** — 5 questions, pass mark 80%. Your trainer will run this with you.

**Short response**

In your own words, explain how two topics from LD-505 connect, using an example from your own situation.

**Reflection**

What was most useful in LD-505, what is still unclear, and what is your next action?

**Practical task**

Deliver a short training session for observation.

Share your written work and practical task with your trainer or team leader for review.', null, 7);
insert into public.courses (slug, category, title, description, level, status, sort_order) values ('ld-506', 'nv_leadership_team_development'::public.course_category, 'Conflict Management & Problem Solving', 'LD-506 · Conflict Management & Problem Solving (LD-506). Topics: Understanding conflict; neutral language; listening; options; documentation; escalation. Evidence: Work through a case study.', 'advanced', 'published'::public.course_status, 546) on conflict (slug) do update set category = excluded.category, title = excluded.title, description = excluded.description, level = excluded.level, status = excluded.status, sort_order = excluded.sort_order, updated_at = now();
delete from public.lessons where course_id = (select id from public.courses where slug = 'ld-506');
insert into public.lessons (course_id, title, content, duration_minutes, sort_order) values
  ((select id from public.courses where slug = 'ld-506'), 'Understanding conflict', '## Module 1: Understanding conflict; Neutral language

**What you''ll learn**

- Describe and apply: Understanding conflict.

this lesson covers ''Understanding conflict'' as listed in the LD-506 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''Understanding conflict'' applies to your own situation.

Training video coming soon.', null, 1),
  ((select id from public.courses where slug = 'ld-506'), 'Neutral language', '## Module 1: Understanding conflict; Neutral language

**What you''ll learn**

- Describe and apply: neutral language.

this lesson covers ''neutral language'' as listed in the LD-506 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''neutral language'' applies to your own situation.

Training video coming soon.', null, 2),
  ((select id from public.courses where slug = 'ld-506'), 'Listening', '## Module 2: Listening; Options

**What you''ll learn**

- Describe and apply: listening.

this lesson covers ''listening'' as listed in the LD-506 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''listening'' applies to your own situation.

Training video coming soon.', null, 3),
  ((select id from public.courses where slug = 'ld-506'), 'Options', '## Module 2: Listening; Options

**What you''ll learn**

- Describe and apply: options.

this lesson covers ''options'' as listed in the LD-506 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''options'' applies to your own situation.

Training video coming soon.', null, 4),
  ((select id from public.courses where slug = 'ld-506'), 'Documentation', '## Module 3: Documentation; Escalation

**What you''ll learn**

- Describe and apply: documentation.

this lesson covers ''documentation'' as listed in the LD-506 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''documentation'' applies to your own situation.

Training video coming soon.', null, 5),
  ((select id from public.courses where slug = 'ld-506'), 'Escalation', '## Module 3: Documentation; Escalation

**What you''ll learn**

- Describe and apply: escalation.

this lesson covers ''escalation'' as listed in the LD-506 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''escalation'' applies to your own situation.

Training video coming soon.', null, 6),
  ((select id from public.courses where slug = 'ld-506'), 'Course check-in & practical task', '## Course check-in

**Knowledge check** — 5 questions, pass mark 80%. Your trainer will run this with you.

**Short response**

In your own words, explain how two topics from LD-506 connect, using an example from your own situation.

**Reflection**

What was most useful in LD-506, what is still unclear, and what is your next action?

**Practical task**

Work through a case study.

Share your written work and practical task with your trainer or team leader for review.', null, 7);
insert into public.courses (slug, category, title, description, level, status, sort_order) values ('ld-507', 'nv_leadership_team_development'::public.course_category, 'Developing Future Leaders', 'LD-507 · Developing Future Leaders (LD-507). Topics: Delegation; succession; identifying strengths; mentoring; creating opportunities to practise leadership. Evidence: Submit a leadership development plan for a team member.', 'advanced', 'published'::public.course_status, 547) on conflict (slug) do update set category = excluded.category, title = excluded.title, description = excluded.description, level = excluded.level, status = excluded.status, sort_order = excluded.sort_order, updated_at = now();
delete from public.lessons where course_id = (select id from public.courses where slug = 'ld-507');
insert into public.lessons (course_id, title, content, duration_minutes, sort_order) values
  ((select id from public.courses where slug = 'ld-507'), 'Delegation', '## Module 1: Delegation; Succession

**What you''ll learn**

- Describe and apply: Delegation.

this lesson covers ''Delegation'' as listed in the LD-507 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''Delegation'' applies to your own situation.

Training video coming soon.', null, 1),
  ((select id from public.courses where slug = 'ld-507'), 'Succession', '## Module 1: Delegation; Succession

**What you''ll learn**

- Describe and apply: succession.

this lesson covers ''succession'' as listed in the LD-507 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''succession'' applies to your own situation.

Training video coming soon.', null, 2),
  ((select id from public.courses where slug = 'ld-507'), 'Identifying strengths', '## Module 2: Identifying strengths; Mentoring

**What you''ll learn**

- Describe and apply: identifying strengths.

this lesson covers ''identifying strengths'' as listed in the LD-507 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''identifying strengths'' applies to your own situation.

Training video coming soon.', null, 3),
  ((select id from public.courses where slug = 'ld-507'), 'Mentoring', '## Module 2: Identifying strengths; Mentoring

**What you''ll learn**

- Describe and apply: mentoring.

this lesson covers ''mentoring'' as listed in the LD-507 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''mentoring'' applies to your own situation.

Training video coming soon.', null, 4),
  ((select id from public.courses where slug = 'ld-507'), 'Creating opportunities to practise leadership', '## Module 3: Creating opportunities to practise leadership

**What you''ll learn**

- Describe and apply: creating opportunities to practise leadership.

this lesson covers ''creating opportunities to practise leadership'' as listed in the LD-507 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''creating opportunities to practise leadership'' applies to your own situation.

Training video coming soon.', null, 5),
  ((select id from public.courses where slug = 'ld-507'), 'Course check-in & practical task', '## Course check-in

**Knowledge check** — 5 questions, pass mark 80%. Your trainer will run this with you.

**Short response**

In your own words, explain how two topics from LD-507 connect, using an example from your own situation.

**Reflection**

What was most useful in LD-507, what is still unclear, and what is your next action?

**Practical task**

Submit a leadership development plan for a team member.

Share your written work and practical task with your trainer or team leader for review.', null, 6);
insert into public.courses (slug, category, title, description, level, status, sort_order) values ('pd-601', 'nv_personal_development_productivity'::public.course_category, 'Personal Vision, Values & Goals', 'PD-601 · Personal Vision, Values & Goals (PD-601). Topics: Values; purpose; short- and long-term goals; translating goals into actions. Evidence: Create a personal development plan.', 'beginner', 'published'::public.course_status, 648) on conflict (slug) do update set category = excluded.category, title = excluded.title, description = excluded.description, level = excluded.level, status = excluded.status, sort_order = excluded.sort_order, updated_at = now();
delete from public.lessons where course_id = (select id from public.courses where slug = 'pd-601');
insert into public.lessons (course_id, title, content, duration_minutes, sort_order) values
  ((select id from public.courses where slug = 'pd-601'), 'Values', '## Module 1: Values; Purpose

**What you''ll learn**

- Describe and apply: Values.

this lesson covers ''Values'' as listed in the PD-601 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''Values'' applies to your own situation.

Training video coming soon.', null, 1),
  ((select id from public.courses where slug = 'pd-601'), 'Purpose', '## Module 1: Values; Purpose

**What you''ll learn**

- Describe and apply: purpose.

this lesson covers ''purpose'' as listed in the PD-601 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''purpose'' applies to your own situation.

Training video coming soon.', null, 2),
  ((select id from public.courses where slug = 'pd-601'), 'Short- and long-term goals', '## Module 2: Short- and long-term goals; Translating goals into actions

**What you''ll learn**

- Describe and apply: short- and long-term goals.

this lesson covers ''short- and long-term goals'' as listed in the PD-601 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''short- and long-term goals'' applies to your own situation.

Training video coming soon.', null, 3),
  ((select id from public.courses where slug = 'pd-601'), 'Translating goals into actions', '## Module 2: Short- and long-term goals; Translating goals into actions

**What you''ll learn**

- Describe and apply: translating goals into actions.

this lesson covers ''translating goals into actions'' as listed in the PD-601 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''translating goals into actions'' applies to your own situation.

Training video coming soon.', null, 4),
  ((select id from public.courses where slug = 'pd-601'), 'Course check-in & practical task', '## Course check-in

**Knowledge check** — 5 questions, pass mark 80%. Your trainer will run this with you.

**Short response**

In your own words, explain how two topics from PD-601 connect, using an example from your own situation.

**Reflection**

What was most useful in PD-601, what is still unclear, and what is your next action?

**Practical task**

Create a personal development plan.

Share your written work and practical task with your trainer or team leader for review.', null, 5);
insert into public.courses (slug, category, title, description, level, status, sort_order) values ('pd-602', 'nv_personal_development_productivity'::public.course_category, 'Discipline, Consistency & Habit Design', 'PD-602 · Discipline, Consistency & Habit Design (PD-602). Topics: Habit cues; realistic routines; tracking; recovery after interruptions; accountability. Evidence: Run a two-week habit experiment and reflect.', 'beginner', 'published'::public.course_status, 649) on conflict (slug) do update set category = excluded.category, title = excluded.title, description = excluded.description, level = excluded.level, status = excluded.status, sort_order = excluded.sort_order, updated_at = now();
delete from public.lessons where course_id = (select id from public.courses where slug = 'pd-602');
insert into public.lessons (course_id, title, content, duration_minutes, sort_order) values
  ((select id from public.courses where slug = 'pd-602'), 'Habit cues', '## Module 1: Habit cues; Realistic routines

**What you''ll learn**

- Describe and apply: Habit cues.

this lesson covers ''Habit cues'' as listed in the PD-602 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''Habit cues'' applies to your own situation.

Training video coming soon.', null, 1),
  ((select id from public.courses where slug = 'pd-602'), 'Realistic routines', '## Module 1: Habit cues; Realistic routines

**What you''ll learn**

- Describe and apply: realistic routines.

this lesson covers ''realistic routines'' as listed in the PD-602 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''realistic routines'' applies to your own situation.

Training video coming soon.', null, 2),
  ((select id from public.courses where slug = 'pd-602'), 'Tracking', '## Module 2: Tracking; Recovery after interruptions

**What you''ll learn**

- Describe and apply: tracking.

this lesson covers ''tracking'' as listed in the PD-602 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''tracking'' applies to your own situation.

Training video coming soon.', null, 3),
  ((select id from public.courses where slug = 'pd-602'), 'Recovery after interruptions', '## Module 2: Tracking; Recovery after interruptions

**What you''ll learn**

- Describe and apply: recovery after interruptions.

this lesson covers ''recovery after interruptions'' as listed in the PD-602 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''recovery after interruptions'' applies to your own situation.

Training video coming soon.', null, 4),
  ((select id from public.courses where slug = 'pd-602'), 'Accountability', '## Module 3: Accountability

**What you''ll learn**

- Describe and apply: accountability.

this lesson covers ''accountability'' as listed in the PD-602 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''accountability'' applies to your own situation.

Training video coming soon.', null, 5),
  ((select id from public.courses where slug = 'pd-602'), 'Course check-in & practical task', '## Course check-in

**Knowledge check** — 5 questions, pass mark 80%. Your trainer will run this with you.

**Short response**

In your own words, explain how two topics from PD-602 connect, using an example from your own situation.

**Reflection**

What was most useful in PD-602, what is still unclear, and what is your next action?

**Practical task**

Run a two-week habit experiment and reflect.

Share your written work and practical task with your trainer or team leader for review.', null, 6);
insert into public.courses (slug, category, title, description, level, status, sort_order) values ('pd-603', 'nv_personal_development_productivity'::public.course_category, 'Time & Priority Management', 'PD-603 · Time & Priority Management (PD-603). Topics: Prioritization; calendars; weekly planning; focused work; balancing learning and responsibilities. Evidence: Submit a realistic weekly schedule.', 'intermediate', 'published'::public.course_status, 650) on conflict (slug) do update set category = excluded.category, title = excluded.title, description = excluded.description, level = excluded.level, status = excluded.status, sort_order = excluded.sort_order, updated_at = now();
delete from public.lessons where course_id = (select id from public.courses where slug = 'pd-603');
insert into public.lessons (course_id, title, content, duration_minutes, sort_order) values
  ((select id from public.courses where slug = 'pd-603'), 'Prioritization', '## Module 1: Prioritization; Calendars

**What you''ll learn**

- Describe and apply: Prioritization.

this lesson covers ''Prioritization'' as listed in the PD-603 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''Prioritization'' applies to your own situation.

Training video coming soon.', null, 1),
  ((select id from public.courses where slug = 'pd-603'), 'Calendars', '## Module 1: Prioritization; Calendars

**What you''ll learn**

- Describe and apply: calendars.

this lesson covers ''calendars'' as listed in the PD-603 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''calendars'' applies to your own situation.

Training video coming soon.', null, 2),
  ((select id from public.courses where slug = 'pd-603'), 'Weekly planning', '## Module 2: Weekly planning; Focused work

**What you''ll learn**

- Describe and apply: weekly planning.

this lesson covers ''weekly planning'' as listed in the PD-603 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''weekly planning'' applies to your own situation.

Training video coming soon.', null, 3),
  ((select id from public.courses where slug = 'pd-603'), 'Focused work', '## Module 2: Weekly planning; Focused work

**What you''ll learn**

- Describe and apply: focused work.

this lesson covers ''focused work'' as listed in the PD-603 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''focused work'' applies to your own situation.

Training video coming soon.', null, 4),
  ((select id from public.courses where slug = 'pd-603'), 'Balancing learning and responsibilities', '## Module 3: Balancing learning and responsibilities

**What you''ll learn**

- Describe and apply: balancing learning and responsibilities.

this lesson covers ''balancing learning and responsibilities'' as listed in the PD-603 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''balancing learning and responsibilities'' applies to your own situation.

Training video coming soon.', null, 5),
  ((select id from public.courses where slug = 'pd-603'), 'Course check-in & practical task', '## Course check-in

**Knowledge check** — 5 questions, pass mark 80%. Your trainer will run this with you.

**Short response**

In your own words, explain how two topics from PD-603 connect, using an example from your own situation.

**Reflection**

What was most useful in PD-603, what is still unclear, and what is your next action?

**Practical task**

Submit a realistic weekly schedule.

Share your written work and practical task with your trainer or team leader for review.', null, 6);
insert into public.courses (slug, category, title, description, level, status, sort_order) values ('pd-604', 'nv_personal_development_productivity'::public.course_category, 'Learning How to Learn', 'PD-604 · Learning How to Learn (PD-604). Topics: Note-taking; active recall; practice; feedback; reflection; applying lessons. Evidence: Create a personal learning system.', 'intermediate', 'published'::public.course_status, 651) on conflict (slug) do update set category = excluded.category, title = excluded.title, description = excluded.description, level = excluded.level, status = excluded.status, sort_order = excluded.sort_order, updated_at = now();
delete from public.lessons where course_id = (select id from public.courses where slug = 'pd-604');
insert into public.lessons (course_id, title, content, duration_minutes, sort_order) values
  ((select id from public.courses where slug = 'pd-604'), 'Note-taking', '## Module 1: Note-taking; Active recall

**What you''ll learn**

- Describe and apply: Note-taking.

this lesson covers ''Note-taking'' as listed in the PD-604 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''Note-taking'' applies to your own situation.

Training video coming soon.', null, 1),
  ((select id from public.courses where slug = 'pd-604'), 'Active recall', '## Module 1: Note-taking; Active recall

**What you''ll learn**

- Describe and apply: active recall.

this lesson covers ''active recall'' as listed in the PD-604 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''active recall'' applies to your own situation.

Training video coming soon.', null, 2),
  ((select id from public.courses where slug = 'pd-604'), 'Practice', '## Module 2: Practice; Feedback

**What you''ll learn**

- Describe and apply: practice.

this lesson covers ''practice'' as listed in the PD-604 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''practice'' applies to your own situation.

Training video coming soon.', null, 3),
  ((select id from public.courses where slug = 'pd-604'), 'Feedback', '## Module 2: Practice; Feedback

**What you''ll learn**

- Describe and apply: feedback.

this lesson covers ''feedback'' as listed in the PD-604 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''feedback'' applies to your own situation.

Training video coming soon.', null, 4),
  ((select id from public.courses where slug = 'pd-604'), 'Reflection', '## Module 3: Reflection; Applying lessons

**What you''ll learn**

- Describe and apply: reflection.

this lesson covers ''reflection'' as listed in the PD-604 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''reflection'' applies to your own situation.

Training video coming soon.', null, 5),
  ((select id from public.courses where slug = 'pd-604'), 'Applying lessons', '## Module 3: Reflection; Applying lessons

**What you''ll learn**

- Describe and apply: applying lessons.

this lesson covers ''applying lessons'' as listed in the PD-604 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''applying lessons'' applies to your own situation.

Training video coming soon.', null, 6),
  ((select id from public.courses where slug = 'pd-604'), 'Course check-in & practical task', '## Course check-in

**Knowledge check** — 5 questions, pass mark 80%. Your trainer will run this with you.

**Short response**

In your own words, explain how two topics from PD-604 connect, using an example from your own situation.

**Reflection**

What was most useful in PD-604, what is still unclear, and what is your next action?

**Practical task**

Create a personal learning system.

Share your written work and practical task with your trainer or team leader for review.', null, 7);
insert into public.courses (slug, category, title, description, level, status, sort_order) values ('pd-605', 'nv_personal_development_productivity'::public.course_category, 'Confidence & Professional Communication', 'PD-605 · Confidence & Professional Communication (PD-605). Topics: Self-awareness; clear writing; speaking; listening; receiving feedback; professional presence. Evidence: Complete a communication practice task.', 'intermediate', 'published'::public.course_status, 652) on conflict (slug) do update set category = excluded.category, title = excluded.title, description = excluded.description, level = excluded.level, status = excluded.status, sort_order = excluded.sort_order, updated_at = now();
delete from public.lessons where course_id = (select id from public.courses where slug = 'pd-605');
insert into public.lessons (course_id, title, content, duration_minutes, sort_order) values
  ((select id from public.courses where slug = 'pd-605'), 'Self-awareness', '## Module 1: Self-awareness; Clear writing

**What you''ll learn**

- Describe and apply: Self-awareness.

this lesson covers ''Self-awareness'' as listed in the PD-605 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''Self-awareness'' applies to your own situation.

Training video coming soon.', null, 1),
  ((select id from public.courses where slug = 'pd-605'), 'Clear writing', '## Module 1: Self-awareness; Clear writing

**What you''ll learn**

- Describe and apply: clear writing.

this lesson covers ''clear writing'' as listed in the PD-605 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''clear writing'' applies to your own situation.

Training video coming soon.', null, 2),
  ((select id from public.courses where slug = 'pd-605'), 'Speaking', '## Module 2: Speaking; Listening

**What you''ll learn**

- Describe and apply: speaking.

this lesson covers ''speaking'' as listed in the PD-605 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''speaking'' applies to your own situation.

Training video coming soon.', null, 3),
  ((select id from public.courses where slug = 'pd-605'), 'Listening', '## Module 2: Speaking; Listening

**What you''ll learn**

- Describe and apply: listening.

this lesson covers ''listening'' as listed in the PD-605 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''listening'' applies to your own situation.

Training video coming soon.', null, 4),
  ((select id from public.courses where slug = 'pd-605'), 'Receiving feedback', '## Module 3: Receiving feedback; Professional presence

**What you''ll learn**

- Describe and apply: receiving feedback.

this lesson covers ''receiving feedback'' as listed in the PD-605 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''receiving feedback'' applies to your own situation.

Training video coming soon.', null, 5),
  ((select id from public.courses where slug = 'pd-605'), 'Professional presence', '## Module 3: Receiving feedback; Professional presence

**What you''ll learn**

- Describe and apply: professional presence.

this lesson covers ''professional presence'' as listed in the PD-605 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''professional presence'' applies to your own situation.

Training video coming soon.', null, 6),
  ((select id from public.courses where slug = 'pd-605'), 'Course check-in & practical task', '## Course check-in

**Knowledge check** — 5 questions, pass mark 80%. Your trainer will run this with you.

**Short response**

In your own words, explain how two topics from PD-605 connect, using an example from your own situation.

**Reflection**

What was most useful in PD-605, what is still unclear, and what is your next action?

**Practical task**

Complete a communication practice task.

Share your written work and practical task with your trainer or team leader for review.', null, 7);
insert into public.courses (slug, category, title, description, level, status, sort_order) values ('pd-606', 'nv_personal_development_productivity'::public.course_category, 'Resilience & Adaptability', 'PD-606 · Resilience & Adaptability (PD-606). Topics: Responding to setbacks; reviewing assumptions; asking for support; adapting plans. Evidence: Write a structured reflection on a learning challenge.', 'advanced', 'published'::public.course_status, 653) on conflict (slug) do update set category = excluded.category, title = excluded.title, description = excluded.description, level = excluded.level, status = excluded.status, sort_order = excluded.sort_order, updated_at = now();
delete from public.lessons where course_id = (select id from public.courses where slug = 'pd-606');
insert into public.lessons (course_id, title, content, duration_minutes, sort_order) values
  ((select id from public.courses where slug = 'pd-606'), 'Responding to setbacks', '## Module 1: Responding to setbacks; Reviewing assumptions

**What you''ll learn**

- Describe and apply: Responding to setbacks.

this lesson covers ''Responding to setbacks'' as listed in the PD-606 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''Responding to setbacks'' applies to your own situation.

Training video coming soon.', null, 1),
  ((select id from public.courses where slug = 'pd-606'), 'Reviewing assumptions', '## Module 1: Responding to setbacks; Reviewing assumptions

**What you''ll learn**

- Describe and apply: reviewing assumptions.

this lesson covers ''reviewing assumptions'' as listed in the PD-606 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''reviewing assumptions'' applies to your own situation.

Training video coming soon.', null, 2),
  ((select id from public.courses where slug = 'pd-606'), 'Asking for support', '## Module 2: Asking for support; Adapting plans

**What you''ll learn**

- Describe and apply: asking for support.

this lesson covers ''asking for support'' as listed in the PD-606 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''asking for support'' applies to your own situation.

Training video coming soon.', null, 3),
  ((select id from public.courses where slug = 'pd-606'), 'Adapting plans', '## Module 2: Asking for support; Adapting plans

**What you''ll learn**

- Describe and apply: adapting plans.

this lesson covers ''adapting plans'' as listed in the PD-606 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''adapting plans'' applies to your own situation.

Training video coming soon.', null, 4),
  ((select id from public.courses where slug = 'pd-606'), 'Course check-in & practical task', '## Course check-in

**Knowledge check** — 5 questions, pass mark 80%. Your trainer will run this with you.

**Short response**

In your own words, explain how two topics from PD-606 connect, using an example from your own situation.

**Reflection**

What was most useful in PD-606, what is still unclear, and what is your next action?

**Practical task**

Write a structured reflection on a learning challenge.

Share your written work and practical task with your trainer or team leader for review.', null, 5);
insert into public.courses (slug, category, title, description, level, status, sort_order) values ('pd-607', 'nv_personal_development_productivity'::public.course_category, 'Reading & Knowledge Application', 'PD-607 · Reading & Knowledge Application (PD-607). Topics: Reading plans; extracting key ideas; evaluating sources; translating ideas into action. Evidence: Submit a book or resource review with an application plan.', 'advanced', 'published'::public.course_status, 654) on conflict (slug) do update set category = excluded.category, title = excluded.title, description = excluded.description, level = excluded.level, status = excluded.status, sort_order = excluded.sort_order, updated_at = now();
delete from public.lessons where course_id = (select id from public.courses where slug = 'pd-607');
insert into public.lessons (course_id, title, content, duration_minutes, sort_order) values
  ((select id from public.courses where slug = 'pd-607'), 'Reading plans', '## Module 1: Reading plans; Extracting key ideas

**What you''ll learn**

- Describe and apply: Reading plans.

this lesson covers ''Reading plans'' as listed in the PD-607 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''Reading plans'' applies to your own situation.

Training video coming soon.', null, 1),
  ((select id from public.courses where slug = 'pd-607'), 'Extracting key ideas', '## Module 1: Reading plans; Extracting key ideas

**What you''ll learn**

- Describe and apply: extracting key ideas.

this lesson covers ''extracting key ideas'' as listed in the PD-607 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''extracting key ideas'' applies to your own situation.

Training video coming soon.', null, 2),
  ((select id from public.courses where slug = 'pd-607'), 'Evaluating sources', '## Module 2: Evaluating sources; Translating ideas into action

**What you''ll learn**

- Describe and apply: evaluating sources.

this lesson covers ''evaluating sources'' as listed in the PD-607 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''evaluating sources'' applies to your own situation.

Training video coming soon.', null, 3),
  ((select id from public.courses where slug = 'pd-607'), 'Translating ideas into action', '## Module 2: Evaluating sources; Translating ideas into action

**What you''ll learn**

- Describe and apply: translating ideas into action.

this lesson covers ''translating ideas into action'' as listed in the PD-607 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''translating ideas into action'' applies to your own situation.

Training video coming soon.', null, 4),
  ((select id from public.courses where slug = 'pd-607'), 'Course check-in & practical task', '## Course check-in

**Knowledge check** — 5 questions, pass mark 80%. Your trainer will run this with you.

**Short response**

In your own words, explain how two topics from PD-607 connect, using an example from your own situation.

**Reflection**

What was most useful in PD-607, what is still unclear, and what is your next action?

**Practical task**

Submit a book or resource review with an application plan.

Share your written work and practical task with your trainer or team leader for review.', null, 5);
insert into public.courses (slug, category, title, description, level, status, sort_order) values ('be-701', 'nv_business_systems_entrepreneurship'::public.course_category, 'Entrepreneurship & Opportunity Identification', 'BE-701 · Entrepreneurship & Opportunity Identification (BE-701). Topics: Customer problems; value propositions; market research; testing assumptions; business models. Evidence: Prepare a simple opportunity assessment.', 'beginner', 'published'::public.course_status, 755) on conflict (slug) do update set category = excluded.category, title = excluded.title, description = excluded.description, level = excluded.level, status = excluded.status, sort_order = excluded.sort_order, updated_at = now();
delete from public.lessons where course_id = (select id from public.courses where slug = 'be-701');
insert into public.lessons (course_id, title, content, duration_minutes, sort_order) values
  ((select id from public.courses where slug = 'be-701'), 'Customer problems', '## Module 1: Customer problems; Value propositions

**What you''ll learn**

- Describe and apply: Customer problems.

this lesson covers ''Customer problems'' as listed in the BE-701 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''Customer problems'' applies to your own situation.

Training video coming soon.', null, 1),
  ((select id from public.courses where slug = 'be-701'), 'Value propositions', '## Module 1: Customer problems; Value propositions

**What you''ll learn**

- Describe and apply: value propositions.

this lesson covers ''value propositions'' as listed in the BE-701 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''value propositions'' applies to your own situation.

Training video coming soon.', null, 2),
  ((select id from public.courses where slug = 'be-701'), 'Market research', '## Module 2: Market research; Testing assumptions

**What you''ll learn**

- Describe and apply: market research.

this lesson covers ''market research'' as listed in the BE-701 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''market research'' applies to your own situation.

Training video coming soon.', null, 3),
  ((select id from public.courses where slug = 'be-701'), 'Testing assumptions', '## Module 2: Market research; Testing assumptions

**What you''ll learn**

- Describe and apply: testing assumptions.

this lesson covers ''testing assumptions'' as listed in the BE-701 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''testing assumptions'' applies to your own situation.

Training video coming soon.', null, 4),
  ((select id from public.courses where slug = 'be-701'), 'Business models', '## Module 3: Business models

**What you''ll learn**

- Describe and apply: business models.

this lesson covers ''business models'' as listed in the BE-701 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''business models'' applies to your own situation.

Training video coming soon.', null, 5),
  ((select id from public.courses where slug = 'be-701'), 'Course check-in & practical task', '## Course check-in

**Knowledge check** — 5 questions, pass mark 80%. Your trainer will run this with you.

**Short response**

In your own words, explain how two topics from BE-701 connect, using an example from your own situation.

**Reflection**

What was most useful in BE-701, what is still unclear, and what is your next action?

**Practical task**

Prepare a simple opportunity assessment.

Share your written work and practical task with your trainer or team leader for review.', null, 6);
insert into public.courses (slug, category, title, description, level, status, sort_order) values ('be-702', 'nv_business_systems_entrepreneurship'::public.course_category, 'Business Planning & Strategy', 'BE-702 · Business Planning & Strategy (BE-702). Topics: Objectives; target audience; offers; resources; milestones; risks; review cycles. Evidence: Create a one-page business plan.', 'beginner', 'published'::public.course_status, 756) on conflict (slug) do update set category = excluded.category, title = excluded.title, description = excluded.description, level = excluded.level, status = excluded.status, sort_order = excluded.sort_order, updated_at = now();
delete from public.lessons where course_id = (select id from public.courses where slug = 'be-702');
insert into public.lessons (course_id, title, content, duration_minutes, sort_order) values
  ((select id from public.courses where slug = 'be-702'), 'Objectives', '## Module 1: Objectives; Target audience

**What you''ll learn**

- Describe and apply: Objectives.

this lesson covers ''Objectives'' as listed in the BE-702 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''Objectives'' applies to your own situation.

Training video coming soon.', null, 1),
  ((select id from public.courses where slug = 'be-702'), 'Target audience', '## Module 1: Objectives; Target audience

**What you''ll learn**

- Describe and apply: target audience.

this lesson covers ''target audience'' as listed in the BE-702 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''target audience'' applies to your own situation.

Training video coming soon.', null, 2),
  ((select id from public.courses where slug = 'be-702'), 'Offers', '## Module 2: Offers; Resources

**What you''ll learn**

- Describe and apply: offers.

this lesson covers ''offers'' as listed in the BE-702 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''offers'' applies to your own situation.

Training video coming soon.', null, 3),
  ((select id from public.courses where slug = 'be-702'), 'Resources', '## Module 2: Offers; Resources

**What you''ll learn**

- Describe and apply: resources.

this lesson covers ''resources'' as listed in the BE-702 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''resources'' applies to your own situation.

Training video coming soon.', null, 4),
  ((select id from public.courses where slug = 'be-702'), 'Milestones', '## Module 3: Milestones; Risks

**What you''ll learn**

- Describe and apply: milestones.

this lesson covers ''milestones'' as listed in the BE-702 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''milestones'' applies to your own situation.

Training video coming soon.', null, 5),
  ((select id from public.courses where slug = 'be-702'), 'Risks', '## Module 3: Milestones; Risks

**What you''ll learn**

- Describe and apply: risks.

this lesson covers ''risks'' as listed in the BE-702 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''risks'' applies to your own situation.

Training video coming soon.', null, 6),
  ((select id from public.courses where slug = 'be-702'), 'Review cycles', '## Module 4: Review cycles

**What you''ll learn**

- Describe and apply: review cycles.

this lesson covers ''review cycles'' as listed in the BE-702 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''review cycles'' applies to your own situation.

Training video coming soon.', null, 7),
  ((select id from public.courses where slug = 'be-702'), 'Course check-in & practical task', '## Course check-in

**Knowledge check** — 5 questions, pass mark 80%. Your trainer will run this with you.

**Short response**

In your own words, explain how two topics from BE-702 connect, using an example from your own situation.

**Reflection**

What was most useful in BE-702, what is still unclear, and what is your next action?

**Practical task**

Create a one-page business plan.

Share your written work and practical task with your trainer or team leader for review.', null, 8);
insert into public.courses (slug, category, title, description, level, status, sort_order) values ('be-703', 'nv_business_systems_entrepreneurship'::public.course_category, 'Process Design & Standard Operating Procedures', 'BE-703 · Process Design & Standard Operating Procedures (BE-703). Topics: Process mapping; roles; checklists; quality standards; documentation; continuous improvement. Evidence: Document one repeatable process.', 'intermediate', 'published'::public.course_status, 757) on conflict (slug) do update set category = excluded.category, title = excluded.title, description = excluded.description, level = excluded.level, status = excluded.status, sort_order = excluded.sort_order, updated_at = now();
delete from public.lessons where course_id = (select id from public.courses where slug = 'be-703');
insert into public.lessons (course_id, title, content, duration_minutes, sort_order) values
  ((select id from public.courses where slug = 'be-703'), 'Process mapping', '## Module 1: Process mapping; Roles

**What you''ll learn**

- Describe and apply: Process mapping.

this lesson covers ''Process mapping'' as listed in the BE-703 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''Process mapping'' applies to your own situation.

Training video coming soon.', null, 1),
  ((select id from public.courses where slug = 'be-703'), 'Roles', '## Module 1: Process mapping; Roles

**What you''ll learn**

- Describe and apply: roles.

this lesson covers ''roles'' as listed in the BE-703 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''roles'' applies to your own situation.

Training video coming soon.', null, 2),
  ((select id from public.courses where slug = 'be-703'), 'Checklists', '## Module 2: Checklists; Quality standards

**What you''ll learn**

- Describe and apply: checklists.

this lesson covers ''checklists'' as listed in the BE-703 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''checklists'' applies to your own situation.

Training video coming soon.', null, 3),
  ((select id from public.courses where slug = 'be-703'), 'Quality standards', '## Module 2: Checklists; Quality standards

**What you''ll learn**

- Describe and apply: quality standards.

this lesson covers ''quality standards'' as listed in the BE-703 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''quality standards'' applies to your own situation.

Training video coming soon.', null, 4),
  ((select id from public.courses where slug = 'be-703'), 'Documentation', '## Module 3: Documentation; Continuous improvement

**What you''ll learn**

- Describe and apply: documentation.

this lesson covers ''documentation'' as listed in the BE-703 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''documentation'' applies to your own situation.

Training video coming soon.', null, 5),
  ((select id from public.courses where slug = 'be-703'), 'Continuous improvement', '## Module 3: Documentation; Continuous improvement

**What you''ll learn**

- Describe and apply: continuous improvement.

this lesson covers ''continuous improvement'' as listed in the BE-703 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''continuous improvement'' applies to your own situation.

Training video coming soon.', null, 6),
  ((select id from public.courses where slug = 'be-703'), 'Course check-in & practical task', '## Course check-in

**Knowledge check** — 5 questions, pass mark 80%. Your trainer will run this with you.

**Short response**

In your own words, explain how two topics from BE-703 connect, using an example from your own situation.

**Reflection**

What was most useful in BE-703, what is still unclear, and what is your next action?

**Practical task**

Document one repeatable process.

Share your written work and practical task with your trainer or team leader for review.', null, 7);
insert into public.courses (slug, category, title, description, level, status, sort_order) values ('be-704', 'nv_business_systems_entrepreneurship'::public.course_category, 'Customer & Pipeline Management', 'BE-704 · Customer & Pipeline Management (BE-704). Topics: Lead stages; customer records; follow-up tasks; service history; data quality; reporting. Evidence: Design a simple customer pipeline.', 'intermediate', 'published'::public.course_status, 758) on conflict (slug) do update set category = excluded.category, title = excluded.title, description = excluded.description, level = excluded.level, status = excluded.status, sort_order = excluded.sort_order, updated_at = now();
delete from public.lessons where course_id = (select id from public.courses where slug = 'be-704');
insert into public.lessons (course_id, title, content, duration_minutes, sort_order) values
  ((select id from public.courses where slug = 'be-704'), 'Lead stages', '## Module 1: Lead stages; Customer records

**What you''ll learn**

- Describe and apply: Lead stages.

this lesson covers ''Lead stages'' as listed in the BE-704 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''Lead stages'' applies to your own situation.

Training video coming soon.', null, 1),
  ((select id from public.courses where slug = 'be-704'), 'Customer records', '## Module 1: Lead stages; Customer records

**What you''ll learn**

- Describe and apply: customer records.

this lesson covers ''customer records'' as listed in the BE-704 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''customer records'' applies to your own situation.

Training video coming soon.', null, 2),
  ((select id from public.courses where slug = 'be-704'), 'Follow-up tasks', '## Module 2: Follow-up tasks; Service history

**What you''ll learn**

- Describe and apply: follow-up tasks.

this lesson covers ''follow-up tasks'' as listed in the BE-704 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''follow-up tasks'' applies to your own situation.

Training video coming soon.', null, 3),
  ((select id from public.courses where slug = 'be-704'), 'Service history', '## Module 2: Follow-up tasks; Service history

**What you''ll learn**

- Describe and apply: service history.

this lesson covers ''service history'' as listed in the BE-704 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''service history'' applies to your own situation.

Training video coming soon.', null, 4),
  ((select id from public.courses where slug = 'be-704'), 'Data quality', '## Module 3: Data quality; Reporting

**What you''ll learn**

- Describe and apply: data quality.

this lesson covers ''data quality'' as listed in the BE-704 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''data quality'' applies to your own situation.

Training video coming soon.', null, 5),
  ((select id from public.courses where slug = 'be-704'), 'Reporting', '## Module 3: Data quality; Reporting

**What you''ll learn**

- Describe and apply: reporting.

this lesson covers ''reporting'' as listed in the BE-704 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''reporting'' applies to your own situation.

Training video coming soon.', null, 6),
  ((select id from public.courses where slug = 'be-704'), 'Course check-in & practical task', '## Course check-in

**Knowledge check** — 5 questions, pass mark 80%. Your trainer will run this with you.

**Short response**

In your own words, explain how two topics from BE-704 connect, using an example from your own situation.

**Reflection**

What was most useful in BE-704, what is still unclear, and what is your next action?

**Practical task**

Design a simple customer pipeline.

Share your written work and practical task with your trainer or team leader for review.', null, 7);
insert into public.courses (slug, category, title, description, level, status, sort_order) values ('be-705', 'nv_business_systems_entrepreneurship'::public.course_category, 'Performance Measurement & Review', 'BE-705 · Performance Measurement & Review (BE-705). Topics: Useful indicators; activity versus outcomes; dashboards; review meetings; improvement actions. Evidence: Build a basic monthly performance review.', 'intermediate', 'published'::public.course_status, 759) on conflict (slug) do update set category = excluded.category, title = excluded.title, description = excluded.description, level = excluded.level, status = excluded.status, sort_order = excluded.sort_order, updated_at = now();
delete from public.lessons where course_id = (select id from public.courses where slug = 'be-705');
insert into public.lessons (course_id, title, content, duration_minutes, sort_order) values
  ((select id from public.courses where slug = 'be-705'), 'Useful indicators', '## Module 1: Useful indicators; Activity versus outcomes

**What you''ll learn**

- Describe and apply: Useful indicators.

this lesson covers ''Useful indicators'' as listed in the BE-705 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''Useful indicators'' applies to your own situation.

Training video coming soon.', null, 1),
  ((select id from public.courses where slug = 'be-705'), 'Activity versus outcomes', '## Module 1: Useful indicators; Activity versus outcomes

**What you''ll learn**

- Describe and apply: activity versus outcomes.

this lesson covers ''activity versus outcomes'' as listed in the BE-705 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''activity versus outcomes'' applies to your own situation.

Training video coming soon.', null, 2),
  ((select id from public.courses where slug = 'be-705'), 'Dashboards', '## Module 2: Dashboards; Review meetings

**What you''ll learn**

- Describe and apply: dashboards.

this lesson covers ''dashboards'' as listed in the BE-705 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''dashboards'' applies to your own situation.

Training video coming soon.', null, 3),
  ((select id from public.courses where slug = 'be-705'), 'Review meetings', '## Module 2: Dashboards; Review meetings

**What you''ll learn**

- Describe and apply: review meetings.

this lesson covers ''review meetings'' as listed in the BE-705 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''review meetings'' applies to your own situation.

Training video coming soon.', null, 4),
  ((select id from public.courses where slug = 'be-705'), 'Improvement actions', '## Module 3: Improvement actions

**What you''ll learn**

- Describe and apply: improvement actions.

this lesson covers ''improvement actions'' as listed in the BE-705 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''improvement actions'' applies to your own situation.

Training video coming soon.', null, 5),
  ((select id from public.courses where slug = 'be-705'), 'Course check-in & practical task', '## Course check-in

**Knowledge check** — 5 questions, pass mark 80%. Your trainer will run this with you.

**Short response**

In your own words, explain how two topics from BE-705 connect, using an example from your own situation.

**Reflection**

What was most useful in BE-705, what is still unclear, and what is your next action?

**Practical task**

Build a basic monthly performance review.

Share your written work and practical task with your trainer or team leader for review.', null, 6);
insert into public.courses (slug, category, title, description, level, status, sort_order) values ('be-706', 'nv_business_systems_entrepreneurship'::public.course_category, 'Business Risk, Privacy & Digital Security', 'BE-706 · Business Risk, Privacy & Digital Security (BE-706). Topics: Data protection; access control; passwords; scams; platform terms; record retention; incident reporting. Evidence: Complete a business safety checklist.', 'advanced', 'published'::public.course_status, 760) on conflict (slug) do update set category = excluded.category, title = excluded.title, description = excluded.description, level = excluded.level, status = excluded.status, sort_order = excluded.sort_order, updated_at = now();
delete from public.lessons where course_id = (select id from public.courses where slug = 'be-706');
insert into public.lessons (course_id, title, content, duration_minutes, sort_order) values
  ((select id from public.courses where slug = 'be-706'), 'Data protection', '## Module 1: Data protection; Access control

**What you''ll learn**

- Describe and apply: Data protection.

this lesson covers ''Data protection'' as listed in the BE-706 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''Data protection'' applies to your own situation.

Training video coming soon.', null, 1),
  ((select id from public.courses where slug = 'be-706'), 'Access control', '## Module 1: Data protection; Access control

**What you''ll learn**

- Describe and apply: access control.

this lesson covers ''access control'' as listed in the BE-706 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''access control'' applies to your own situation.

Training video coming soon.', null, 2),
  ((select id from public.courses where slug = 'be-706'), 'Passwords', '## Module 2: Passwords; Scams

**What you''ll learn**

- Describe and apply: passwords.

this lesson covers ''passwords'' as listed in the BE-706 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''passwords'' applies to your own situation.

Training video coming soon.', null, 3),
  ((select id from public.courses where slug = 'be-706'), 'Scams', '## Module 2: Passwords; Scams

**What you''ll learn**

- Describe and apply: scams.

this lesson covers ''scams'' as listed in the BE-706 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''scams'' applies to your own situation.

Training video coming soon.', null, 4),
  ((select id from public.courses where slug = 'be-706'), 'Platform terms', '## Module 3: Platform terms; Record retention

**What you''ll learn**

- Describe and apply: platform terms.

this lesson covers ''platform terms'' as listed in the BE-706 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''platform terms'' applies to your own situation.

Training video coming soon.', null, 5),
  ((select id from public.courses where slug = 'be-706'), 'Record retention', '## Module 3: Platform terms; Record retention

**What you''ll learn**

- Describe and apply: record retention.

this lesson covers ''record retention'' as listed in the BE-706 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''record retention'' applies to your own situation.

Training video coming soon.', null, 6),
  ((select id from public.courses where slug = 'be-706'), 'Incident reporting', '## Module 4: Incident reporting

**What you''ll learn**

- Describe and apply: incident reporting.

this lesson covers ''incident reporting'' as listed in the BE-706 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''incident reporting'' applies to your own situation.

Training video coming soon.', null, 7),
  ((select id from public.courses where slug = 'be-706'), 'Course check-in & practical task', '## Course check-in

**Knowledge check** — 5 questions, pass mark 80%. Your trainer will run this with you.

**Short response**

In your own words, explain how two topics from BE-706 connect, using an example from your own situation.

**Reflection**

What was most useful in BE-706, what is still unclear, and what is your next action?

**Practical task**

Complete a business safety checklist.

Share your written work and practical task with your trainer or team leader for review.', null, 8);
insert into public.courses (slug, category, title, description, level, status, sort_order) values ('be-707', 'nv_business_systems_entrepreneurship'::public.course_category, 'Scaling, Systems & Continuous Improvement', 'BE-707 · Scaling, Systems & Continuous Improvement (BE-707). Topics: Capacity; delegation; standardization; quality; feedback loops; sustainable growth. Evidence: Present a business process improvement project.', 'advanced', 'published'::public.course_status, 761) on conflict (slug) do update set category = excluded.category, title = excluded.title, description = excluded.description, level = excluded.level, status = excluded.status, sort_order = excluded.sort_order, updated_at = now();
delete from public.lessons where course_id = (select id from public.courses where slug = 'be-707');
insert into public.lessons (course_id, title, content, duration_minutes, sort_order) values
  ((select id from public.courses where slug = 'be-707'), 'Capacity', '## Module 1: Capacity; Delegation

**What you''ll learn**

- Describe and apply: Capacity.

this lesson covers ''Capacity'' as listed in the BE-707 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''Capacity'' applies to your own situation.

Training video coming soon.', null, 1),
  ((select id from public.courses where slug = 'be-707'), 'Delegation', '## Module 1: Capacity; Delegation

**What you''ll learn**

- Describe and apply: delegation.

this lesson covers ''delegation'' as listed in the BE-707 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''delegation'' applies to your own situation.

Training video coming soon.', null, 2),
  ((select id from public.courses where slug = 'be-707'), 'Standardization', '## Module 2: Standardization; Quality

**What you''ll learn**

- Describe and apply: standardization.

this lesson covers ''standardization'' as listed in the BE-707 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''standardization'' applies to your own situation.

Training video coming soon.', null, 3),
  ((select id from public.courses where slug = 'be-707'), 'Quality', '## Module 2: Standardization; Quality

**What you''ll learn**

- Describe and apply: quality.

this lesson covers ''quality'' as listed in the BE-707 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''quality'' applies to your own situation.

Training video coming soon.', null, 4),
  ((select id from public.courses where slug = 'be-707'), 'Feedback loops', '## Module 3: Feedback loops; Sustainable growth

**What you''ll learn**

- Describe and apply: feedback loops.

this lesson covers ''feedback loops'' as listed in the BE-707 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''feedback loops'' applies to your own situation.

Training video coming soon.', null, 5),
  ((select id from public.courses where slug = 'be-707'), 'Sustainable growth', '## Module 3: Feedback loops; Sustainable growth

**What you''ll learn**

- Describe and apply: sustainable growth.

this lesson covers ''sustainable growth'' as listed in the BE-707 curriculum. Trainer-authored content to replace this text.

**Practice**

Write 3 to 5 sentences showing how ''sustainable growth'' applies to your own situation.

Training video coming soon.', null, 6),
  ((select id from public.courses where slug = 'be-707'), 'Course check-in & practical task', '## Course check-in

**Knowledge check** — 5 questions, pass mark 80%. Your trainer will run this with you.

**Short response**

In your own words, explain how two topics from BE-707 connect, using an example from your own situation.

**Reflection**

What was most useful in BE-707, what is still unclear, and what is your next action?

**Practical task**

Present a business process improvement project.

Share your written work and practical task with your trainer or team leader for review.', null, 7);
