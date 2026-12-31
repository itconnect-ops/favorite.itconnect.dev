-- Migration: 0034_fill_operating_favicons.sql
-- Description: 아이콘이 비어 있던 운영 사이트 4건에 각 사이트의 실제 아이콘 연결 (2026-12-31 대표 지시)
--   원본 PNG: assets/operating-sites/2026-12-31

do $$
declare
  n integer;
begin
  update public.bookmarks as b
     set favicon_url = v.favicon_url
    from (values
      ('6cca3da7-b5c3-4a63-b946-036a127bb4e2'::uuid, 'https://agent.itconnect.dev/', 'https://jwpceskhyltegqbwlvav.supabase.co/storage/v1/object/public/favicons/operating/2026-12-31/agent-office-f47da6737eab.png'),
      ('6b4bba3b-db61-4efd-a3b6-69c7c2f292db'::uuid, 'https://workflovis.com/', 'https://jwpceskhyltegqbwlvav.supabase.co/storage/v1/object/public/favicons/operating/2026-12-31/workflovis-c409655afcb5.png'),
      ('bab6a8a8-6fd5-435e-9666-748e46da68cf'::uuid, 'https://geo.itconnect.dev/', 'https://jwpceskhyltegqbwlvav.supabase.co/storage/v1/object/public/favicons/operating/2026-12-31/geo-dashboard-7d314babe812.png'),
      ('adefb75a-4227-48bc-92d6-7ff4ebd0a912'::uuid, 'https://prompt.itconnect.dev/', 'https://jwpceskhyltegqbwlvav.supabase.co/storage/v1/object/public/favicons/operating/2026-12-31/prompt-atelier-da9891d2a353.png')
    ) as v(id, url, favicon_url)
   where b.id = v.id and b.url = v.url;
  get diagnostics n = row_count;
  if n <> 4 then raise exception 'expected 4 favicon updates, got %', n; end if;
end $$;
