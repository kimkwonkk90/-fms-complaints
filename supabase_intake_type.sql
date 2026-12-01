-- =====================================================================
-- 접수유형(민원 / 하자 / CJ하자) 컬럼 추가
-- 사용법: Supabase 대시보드 > SQL Editor 에 전체 붙여넣고 [Run].
-- =====================================================================

-- 관리자가 상세 화면에서 지정하는 접수유형.
-- 공개 뷰(public_complaints)에는 넣지 않아 관리자 화면에서만 보인다.
alter table public.complaints add column if not exists intake_type text
  check (intake_type in ('complaint', 'defect', 'cj_defect'));
