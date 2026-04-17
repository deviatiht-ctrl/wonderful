-- 03_functions.sql - PostgreSQL Functions

-- Calculate student average by period
CREATE OR REPLACE FUNCTION public.student_average(
  p_student_id UUID,
  p_period TEXT,
  p_academic_year TEXT DEFAULT '2024-2025'
)
RETURNS DECIMAL(4,2) AS $$
DECLARE
  avg_score DECIMAL(4,2);
BEGIN
  SELECT COALESCE(AVG(score), 0)
  INTO avg_score
  FROM public.grades g
  JOIN public.academic_years ay ON g.academic_year_id = ay.id
  WHERE g.student_id = p_student_id 
    AND g.period = p_period 
    AND ay.name = p_academic_year;
  
  RETURN avg_score;
END;
$$ LANGUAGE plpgsql;

-- Get student class schedule
CREATE OR REPLACE FUNCTION public.student_schedule(p_student_id UUID)
RETURNS TABLE (
  day INT,
  time_slot TEXT,
  subject TEXT,
  teacher TEXT,
  room TEXT
) AS $$
BEGIN
  RETURN QUERY
  SELECT 
    s.day_of_week as day,
    s.start_time || '-' || s.end_time as time_slot,
    sub.name as subject,
    p.full_name as teacher,
    s.room
  FROM public.students st
  JOIN public.classes c ON st.class_id = c.id
  JOIN public.class_subjects cs ON c.id = cs.class_id
  JOIN public.subjects sub ON cs.subject_id = sub.id
  JOIN public.profiles p ON cs.teacher_id = (SELECT profile_id FROM public.teachers WHERE id = cs.teacher_id)
  JOIN public.schedules s ON cs.id = s.class_subject_id
  WHERE st.id = p_student_id
  ORDER BY s.day_of_week, s.start_time;
END;
$$ LANGUAGE plpgsql;

-- Recent homework for class
CREATE OR REPLACE FUNCTION public.recent_homework(p_class_id UUID, days_back INT DEFAULT 7)
RETURNS TABLE (
  id UUID,
  title TEXT,
  due_date TIMESTAMPTZ,
  subject TEXT,
  teacher TEXT
) AS $$
BEGIN
  RETURN QUERY
  SELECT 
    h.id, h.title, h.due_date,
    sub.name as subject,
    p.full_name as teacher
  FROM public.homework h
  JOIN public.class_subjects cs ON h.class_subject_id = cs.id
  JOIN public.subjects sub ON cs.subject_id = sub.id
  JOIN public.classes c ON cs.class_id = c.id
  JOIN public.teachers t ON cs.teacher_id = t.id
  JOIN public.profiles p ON t.profile_id = p.id
  WHERE c.id = p_class_id 
    AND h.due_date > NOW() - (days_back || ' days')::interval
  ORDER BY h.due_date;
END;
$$ LANGUAGE plpgsql;

-- Teacher class stats
CREATE OR REPLACE FUNCTION public.teacher_stats(p_teacher_id UUID)
RETURNS TABLE (
  class_name TEXT,
  student_count INT,
  avg_grade DECIMAL(4,2)
) AS $$
BEGIN
  RETURN QUERY
  SELECT 
    c.name,
    COUNT(st.id),
    COALESCE(AVG(g.score), 0)
  FROM public.teachers t
  JOIN public.class_subjects cs ON t.id = cs.teacher_id
  JOIN public.classes c ON cs.class_id = c.id
  LEFT JOIN public.students st ON c.id = st.class_id
  LEFT JOIN public.grades g ON st.id = g.student_id AND cs.id = g.class_subject_id
  WHERE t.id = p_teacher_id
  GROUP BY c.id, c.name;
END;
$$ LANGUAGE plpgsql;

-- ✅ 4 fonctions PostgreSQL créées (moyenne, emploi temps, devoirs récents, stats prof)
