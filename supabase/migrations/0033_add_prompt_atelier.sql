-- Migration: 0033_add_prompt_atelier.sql
-- Description: '현재 운영 중인 사이트'에 프롬프트 보관함 1건 추가 (2026-12-31 대표 지시, 허브 3.07)
--   https://prompt.itconnect.dev/ (로그인 필요). 이미 있으면 아무것도 바꾸지 않는다.

do $$
declare
  v_category_id uuid;
begin
  select id into v_category_id from public.categories where name = '현재 운영 중인 사이트';
  if v_category_id is null then
    raise exception 'category not found';
  end if;

  if not exists (
    select 1 from public.bookmarks
     where normalized_url = public.normalize_bookmark_url_v1('https://prompt.itconnect.dev/')
  ) then
    insert into public.bookmarks (category_id, title, url, description, tags, favicon_url, is_pinned, sort_order, source)
    select v_category_id, 'Prompt Atelier · 프롬프트 보관함', 'https://prompt.itconnect.dev/',
           '실제 결과가 붙은 프롬프트 모음' || chr(10) || '로그인 필요', '{}'::text[], null, false,
           coalesce(max(sort_order), 0) + 1, 'manual'
      from public.bookmarks where category_id = v_category_id;
  end if;
end $$;
