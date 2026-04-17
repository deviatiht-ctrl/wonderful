-- 02_rls_policies.sql - Row Level Security
-- Enable RLS on all tables

ALTER TABLE public.profiles ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.students ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.teachers ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.grades ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.homework ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.homework_submissions ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.courses ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.attendance ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.live_classes ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.messages ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.announcements ENABLE ROW LEVEL SECURITY;

-- Helper function current role
CREATE OR REPLACE FUNCTION public.current_user_role()
RETURNS TEXT AS $$
BEGIN
  RETURN (SELECT role FROM public.profiles WHERE id = auth.uid());
EXCEPTION WHEN NO_DATA_FOUND THEN
  RETURN NULL;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

-- ADMIN: full access everywhere
CREATE POLICY admin_full_access_profiles ON public.profiles
FOR ALL TO authenticated USING (public.current_user_role() = 'admin');

CREATE POLICY admin_full_access_students ON public.students
FOR ALL TO authenticated USING (public.current_user_role() = 'admin');

CREATE POLICY admin_full_access_grades ON public.grades
FOR ALL TO authenticated USING (public.current_user_role() = 'admin');

-- STUDENT: own data only
CREATE POLICY student_profiles ON public.profiles
FOR ALL TO authenticated USING (id = auth.uid());

CREATE POLICY student_own_grades ON public.grades
FOR SELECT TO authenticated USING (
  student_id IN (
    SELECT id FROM public.students WHERE profile_id = auth.uid()
  )
);

CREATE POLICY student_class_homework ON public.homework
FOR SELECT TO authenticated USING (
  class_subject_id IN (
    SELECT cs.id FROM public.class_subjects cs
    JOIN public.students s ON s.class_id = cs.class_id
    WHERE s.profile_id = auth.uid()
  )
);

CREATE POLICY student_own_submissions ON public.homework_submissions
FOR ALL TO authenticated USING (
  student_id IN (
    SELECT id FROM public.students WHERE profile_id = auth.uid()
  )
);

CREATE POLICY student_live_classes ON public.live_classes
FOR SELECT TO authenticated USING (
  class_subject_id IN (
    SELECT cs.id FROM public.class_subjects cs
    JOIN public.students s ON s.class_id = cs.class_id
    WHERE s.profile_id = auth.uid()
  )
);

-- TEACHER: own classes only
CREATE POLICY teacher_own_subjects ON public.class_subjects
FOR ALL TO authenticated USING (
  teacher_id IN (
    SELECT id FROM public.teachers WHERE profile_id = auth.uid()
  )
);

CREATE POLICY teacher_class_courses ON public.courses
FOR ALL TO authenticated USING (
  class_subject_id IN (
    SELECT id FROM public.class_subjects 
    WHERE teacher_id IN (
      SELECT id FROM public.teachers WHERE profile_id = auth.uid()
    )
  )
);

CREATE POLICY teacher_class_grades ON public.grades
FOR ALL TO authenticated USING (
  class_subject_id IN (
    SELECT id FROM public.class_subjects 
    WHERE teacher_id IN (
      SELECT id FROM public.teachers WHERE profile_id = auth.uid()
    )
  )
);

-- ANNOUNCEMENTS: public + role-based
CREATE POLICY public_announcements ON public.announcements
FOR SELECT TO anon USING (visibility = 'public' AND is_published = true);

CREATE POLICY authenticated_announcements ON public.announcements
FOR SELECT TO authenticated USING (
  visibility = 'public' OR 
  (visibility = 'internal' AND public.current_user_role() IS NOT NULL)
);

-- MESSAGES: sender/receiver only
CREATE POLICY message_sender_receiver ON public.messages
FOR ALL TO authenticated USING (
  from_id = auth.uid() OR to_id = auth.uid()
);

-- ✅ RLS policies activated for all roles !
