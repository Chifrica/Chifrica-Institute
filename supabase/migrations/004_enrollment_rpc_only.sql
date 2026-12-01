drop policy if exists "users insert their own enrollment" on public.enrollments;
drop policy if exists "users update their own enrollment" on public.enrollments;

revoke insert, update, delete on table public.enrollments from anon, authenticated;
revoke all on function public.enroll_in_course(text) from public, anon;
grant execute on function public.enroll_in_course(text) to authenticated;
