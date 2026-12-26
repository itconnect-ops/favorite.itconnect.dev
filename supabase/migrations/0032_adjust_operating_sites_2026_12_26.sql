-- Migration: 0032_adjust_operating_sites_2026_12_26.sql
-- Description: '현재 운영 중인 사이트' 조정 (2026-12-26 대표 지시): 삭제 7건, 수정 2건

do $$
declare
  n integer;
begin
  delete from public.bookmarks
   where (id, url) in (
     ('1bf29424-c969-4d4e-9c0d-b425b0eae823'::uuid, 'https://thebeige.kr/'),
     ('25fca79f-a2bc-4bf1-a0e4-2365f867150e'::uuid, 'https://musinsa-contents.itconnect.dev/login'),
     ('3671c59f-d56d-449b-b997-18bdb20eaa9d'::uuid, 'https://musinsa-invoice.itconnect.dev/login'),
     ('0f9ebb7b-f0d6-488d-bdf6-7d4899c672a9'::uuid, 'https://itconnect-showcase.web.app/'),
     ('19fa638f-d1cf-41b6-9b04-49a7b6a49ede'::uuid, 'https://itconnect-agentic-dev.web.app/'),
     ('d4b86bfc-67c1-4cf4-ae71-d1619e7e8662'::uuid, 'https://hub.itconnect.dev/'),
     ('89d7e5a9-7a9f-4470-8908-94a2bd0b8d10'::uuid, 'https://itconnect-wanted.web.app/')
   );
  get diagnostics n = row_count;
  if n <> 7 then raise exception 'expected 7 deletes, got %', n; end if;

  update public.bookmarks
     set title = 'AI Agent 업무 대시보드',
         url = 'https://agent.itconnect.dev/',
         description = 'AI 에이전트 업무 현황을' || chr(10) || '한곳에서 보는 대시보드',
         favicon_url = null
   where id = '6cca3da7-b5c3-4a63-b946-036a127bb4e2' and url = 'https://itconnect-pixel-office.web.app/';
  get diagnostics n = row_count;
  if n <> 1 then raise exception 'agent update: got %', n; end if;

  update public.bookmarks
     set title = 'GEO 분석 플랫폼'
   where id = 'bab6a8a8-6fd5-435e-9666-748e46da68cf' and url = 'https://geo.itconnect.dev/';
  get diagnostics n = row_count;
  if n <> 1 then raise exception 'geo update: got %', n; end if;
end $$;
