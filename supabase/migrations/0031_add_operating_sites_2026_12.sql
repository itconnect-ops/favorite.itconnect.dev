-- Migration: 0031_add_operating_sites_2026_12.sql
-- Description: '현재 운영 중인 사이트'에 3건 추가 (2026-12-17 실접속 확인, 허브 현황표 기준)
--   1. AI 아이디어 지형도: 옛 주소 wanted-914b2.web.app(404) -> 새 호스팅 itconnect-wanted.web.app
--   2. Workflovis: https://workflovis.com/ (허브 1.05, 운영공개)
--   3. GEO Dashboard: https://geo.itconnect.dev/ (허브 3.05, 운영로그인)

do $$
declare
  v_category_id uuid;
  v_order integer;
  r record;
begin
  select id into v_category_id from public.categories where name = '현재 운영 중인 사이트';
  if v_category_id is null then
    raise exception 'category not found';
  end if;
  select coalesce(max(sort_order), 0) into v_order from public.bookmarks where category_id = v_category_id;

  for r in
    select * from (values
      ('AI 아이디어 지형도', 'https://itconnect-wanted.web.app/', '원티드 AI Championship 2026 공개 과제의 주제, 키워드, 투표 반응과 서비스 아이디어를 탐색할 수 있는 사이트입니다.'),
      ('Workflovis', 'https://workflovis.com/', 'AI 코딩을 위한 7단계' || chr(10) || '설계 문서·워크플로우 플랫폼'),
      ('GEO Dashboard · AI 검색 노출 측정', 'https://geo.itconnect.dev/', 'AI 검색 엔진의 사이트 언급·인용 측정 · 로그인 필요')
    ) as t(title, url, description)
  loop
    if not exists (select 1 from public.bookmarks where normalized_url = public.normalize_bookmark_url_v1(r.url)) then
      v_order := v_order + 1;
      insert into public.bookmarks (category_id, title, url, description, tags, favicon_url, is_pinned, sort_order, source)
      values (v_category_id, r.title, r.url, r.description, '{}'::text[], null, false, v_order, 'manual');
    end if;
  end loop;
end $$;
