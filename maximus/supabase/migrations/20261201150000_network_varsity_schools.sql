-- Network Varsity: one Academy category per school.
-- Added in their own migration because new enum values cannot be used in the same transaction.
alter type public.course_category add value if not exists 'nv_business_foundation';
alter type public.course_category add value if not exists 'nv_freelancing_digital_career';
alter type public.course_category add value if not exists 'nv_digital_skills_technology';
alter type public.course_category add value if not exists 'nv_network_marketing';
alter type public.course_category add value if not exists 'nv_monetization_financial_intelligence';
alter type public.course_category add value if not exists 'nv_leadership_team_development';
alter type public.course_category add value if not exists 'nv_personal_development_productivity';
alter type public.course_category add value if not exists 'nv_business_systems_entrepreneurship';
