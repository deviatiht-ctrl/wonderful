-- 04_triggers.sql - Automatic Triggers

-- Auto-update updated_at
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
  NEW.updated_at = NOW();
  RETURN NEW;
END;
$$ language 'plpgsql';

-- Apply to all tables with updated_at
DO $$
DECLARE
  table_rec RECORD;
BEGIN
  FOR table_rec IN 
    SELECT tablename FROM pg_tables 
    WHERE tablename IN ('profiles', 'courses') 
  LOOP
    EXECUTE 'CREATE TRIGGER update_' || table_rec.tablename || '_updated_at BEFORE UPDATE ON public.' || table_rec.tablename || ' FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();';
  END LOOP;
END $$;

-- Auto-generate student code on insert
CREATE OR REPLACE FUNCTION generate_student_code()
RETURNS TRIGGER AS $$
DECLARE
  new_code TEXT;
  year_suffix TEXT;
  seq_num INT;
BEGIN
  year_suffix := EXTRACT(YEAR FROM NOW())::TEXT;
  
  SELECT COALESCE(MAX(CAST(SUBSTRING(student_code FROM 9) AS INT)), 0) + 1 INTO seq_num
  FROM public.students 
  WHERE student_code LIKE 'GWA-' || year_suffix || '-%';
  
  new_code := 'GWA-' || year_suffix || '-' || LPAD(seq_num::TEXT, 4, '0');
  
  NEW.student_code := new_code;
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trigger_student_code 
  BEFORE INSERT ON public.students 
  FOR EACH ROW EXECUTE FUNCTION generate_student_code();

-- Auto-mark late submissions
CREATE OR REPLACE FUNCTION check_late_submissions()
RETURNS TRIGGER AS $$
BEGIN
  IF NEW.submitted_at > (SELECT due_date FROM public.homework WHERE id = NEW.homework_id) THEN
    NEW.status := 'late';
  END IF;
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trigger_late_submission
  BEFORE INSERT OR UPDATE ON public.homework_submissions
  FOR EACH ROW EXECUTE FUNCTION check_late_submissions();

-- ✅ Triggers automatiques créés (updated_at, student_code, late submissions)
