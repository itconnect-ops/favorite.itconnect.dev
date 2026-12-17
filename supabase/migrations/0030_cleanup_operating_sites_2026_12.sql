-- Migration: 0030_cleanup_operating_sites_2026_12.sql
-- Description: '현재 운영 중인 사이트' 정리 (2026-12-17 실접속 점검 기준)
--   삭제 9건 (접속 불가/중복):
--     content.itconnect.dev, itconnect.co.kr, clip.itconnect.dev, video.itconnect.dev (도메인 DNS 없음)
--     landingmaker.biz (Cloudflare 530)
--     ai-mkt-fu.web.app, wanted-914b2.web.app, ai-bot-dots.web.app (Firebase Site Not Found 404)
--     homepage.works (consulting.itconnect.dev 로 자동 이동 -> Axio 항목과 중복)
--   수정 3건 (사이트 현재 내용에 맞춤): consulting.itconnect.dev, b-creator.com, startora.net

begin;

delete from bookmarks
 where url in (
   'https://content.itconnect.dev/',
   'https://itconnect.co.kr/',
   'https://clip.itconnect.dev',
   'https://video.itconnect.dev/',
   'https://landingmaker.biz/',
   'https://ai-mkt-fu.web.app/',
   'https://wanted-914b2.web.app/',
   'https://ai-bot-dots.web.app/',
   'https://homepage.works/'
 );

update bookmarks
   set title = 'AX · FDE 컨설팅',
       description = '기업 데이터를 AI 업무 체계로 설계하는' || chr(10) || 'AX · FDE 컨설팅'
 where url = 'https://consulting.itconnect.dev/';

update bookmarks
   set description = '기업 실무자를 위한' || chr(10) || 'AX·AI 바이브코딩 출강 교육'
 where url = 'https://b-creator.com/';

update bookmarks
   set description = '문서 질문·재무 장부·일정·인사를' || chr(10) || 'AI 비서와 처리하는 워크스페이스'
 where url = 'https://startora.net/';

commit;
