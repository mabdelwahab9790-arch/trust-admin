-- اختصار لكل مصدر تمويل، ورقم السلفة بيبدأ بيه (مثال CONT-2026-001)
alter table public.loan_sources add column if not exists code text;
update public.loan_sources s set code=c.code from (values
  ('كارت بنك مصر','BM'),('كارت بنك ساييب','SAIB'),('كونتاكت','CONT'),
  ('فاليو','VAL'),('أمان','AMAN'),('محمد عبد الوهاب','M.A.WAHAB')) c(name,code)
where s.name=c.name;
-- إعادة ترقيم السلف المتسجلة: مسلسل لكل مصدر في كل سنة بترتيب التاريخ
update public.loans l set no=x.new_no from (
  select l2.id, s.code||'-'||extract(year from l2.d)||'-'||lpad((row_number() over (partition by s.code, extract(year from l2.d) order by l2.d, l2.created_at))::text,3,'0') new_no
  from public.loans l2 join public.loan_sources s on s.id=l2.source_id where s.code is not null) x
where l.id=x.id;
