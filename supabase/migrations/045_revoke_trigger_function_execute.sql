-- Security advisor follow-up: enforce_profiles_role_studio_immutability() is a
-- SECURITY DEFINER *trigger* function that was still EXECUTE-able by anon and
-- authenticated, which makes it callable as /rest/v1/rpc/... for no benefit.
--
-- Revoking is safe: Postgres checks EXECUTE on a trigger function only at
-- CREATE TRIGGER time, never when the trigger fires, so the trigger on
-- public.profiles keeps working. service_role/postgres keep EXECUTE.
--
-- Deliberately NOT changed (the advisor flags these, but they are intended):
--   * is_studio_member / is_studio_manager / has_studio_permission -- called
--     from RLS policies; they only read auth.uid(), so they can only ever tell
--     a caller about their own membership. Revoking EXECUTE would break
--     policy evaluation for the roles that run the queries.
--   * increment_gallery_view / increment_gallery_download /
--     toggle_gallery_media_favorite -- called by anonymous client gallery
--     links; each is scoped by the unguessable share_token (the favourite
--     toggle also requires allow_favorites). The view/download counters are
--     unauthenticated by design; a token holder can inflate counts, nothing more.
REVOKE ALL ON FUNCTION public.enforce_profiles_role_studio_immutability()
  FROM PUBLIC, anon, authenticated;
