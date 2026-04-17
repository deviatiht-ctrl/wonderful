-- 01_schema.sql - Greater Works Academy Complete Schema
-- Run this in your Supabase SQL Editor

-- Enable UUID extension
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- PROFILES (extension auth.users)
CREATE TABLE IF NOT EXISTS public.profiles (
  id UUID REFERENCES auth.users(id) ON DELETE CASCADE PRIMARY KEY,
  role TEXT NOT NULL CHECK (role IN ('admin','teacher','student')),
  full_name TEXT NOT NULL,
  email TEXT,
  phone TEXT,
  avatar_url TEXT,
  access_code TEXT UNIQUE,
  is_active BOOLEAN DEFAULT true,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- ACADEMIC_YEARS
CREATE TABLE IF NOT EXISTS public.academic_years (
  id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
  name TEXT UNIQUE NOT NULL,
  start_date DATE NOT NULL,
  end_date DATE NOT NULL,
  is_current BOOLEAN DEFAULT false,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- CLASSES
CREATE TABLE IF NOT EXISTS public.classes (
  id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
  name TEXT NOT NULL,
  level TEXT NOT NULL,
  section TEXT,
  academic_year_id UUID REFERENCES public.academic_years(id),
  capacity INT DEFAULT 35,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- STUDENTS
CREATE TABLE IF NOT EXISTS public.students (
  id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
  profile_id UUID REFERENCES public.profiles(id) UNIQUE NOT NULL,
  class_id UUID REFERENCES public.classes(id),
  student_code TEXT UNIQUE NOT NULL,
  first_name TEXT NOT NULL,
  last_name TEXT NOT NULL,
  date_of_birth DATE,
  gender TEXT CHECK(gender IN ('M','F')),
  address TEXT,
  parent_name TEXT,
  parent_phone TEXT,
  parent_email TEXT,
  enrollment_date DATE DEFAULT CURRENT_DATE,
  status TEXT DEFAULT 'active' CHECK(status IN ('active','inactive','graduated')),
  photo_url TEXT,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- TEACHERS
CREATE TABLE IF NOT EXISTS public.teachers (
  id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
  profile_id UUID REFERENCES public.profiles(id) UNIQUE NOT NULL,
  first_name TEXT NOT NULL,
  last_name TEXT NOT NULL,
  specializations TEXT[],
  qualification TEXT,
  hire_date DATE DEFAULT CURRENT_DATE,
  is_active BOOLEAN DEFAULT true,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- SUBJECTS
CREATE TABLE IF NOT EXISTS public.subjects (
  id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
  name TEXT NOT NULL,
  code TEXT UNIQUE NOT NULL,
  coefficient INT DEFAULT 1,
  level TEXT,
  description TEXT
);

-- CLASS_SUBJECTS (pivot)
CREATE TABLE IF NOT EXISTS public.class_subjects (
  id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
  class_id UUID REFERENCES public.classes(id) NOT NULL,
  subject_id UUID REFERENCES public.subjects(id) NOT NULL,
  teacher_id UUID REFERENCES public.teachers(id),
  academic_year_id UUID REFERENCES public.academic_years(id),
  hours_per_week INT DEFAULT 3,
  UNIQUE(class_id, subject_id, academic_year_id)
);

-- COURSES
CREATE TABLE IF NOT EXISTS public.courses (
  id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
  class_subject_id UUID REFERENCES public.class_subjects(id) NOT NULL,
  title TEXT NOT NULL,
  description TEXT,
  content_text TEXT,
  file_url TEXT,
  video_url TEXT,
  course_type TEXT CHECK(course_type IN ('lesson','exercise','document','video')) DEFAULT 'lesson',
  is_published BOOLEAN DEFAULT false,
  published_at TIMESTAMPTZ,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- HOMEWORK
CREATE TABLE IF NOT EXISTS public.homework (
  id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
  class_subject_id UUID REFERENCES public.class_subjects(id) NOT NULL,
  title TEXT NOT NULL,
  description TEXT NOT NULL,
  instructions TEXT,
  due_date TIMESTAMPTZ NOT NULL,
  max_points INT DEFAULT 100,
  file_url TEXT,
  homework_type TEXT CHECK(homework_type IN ('daily','weekly','project')) DEFAULT 'daily',
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- HOMEWORK_SUBMISSIONS
CREATE TABLE IF NOT EXISTS public.homework_submissions (
  id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
  homework_id UUID REFERENCES public.homework(id) NOT NULL,
  student_id UUID REFERENCES public.students(id) NOT NULL,
  content_text TEXT,
  file_url TEXT,
  submitted_at TIMESTAMPTZ DEFAULT NOW(),
  score INT,
  feedback TEXT,
  graded_at TIMESTAMPTZ,
  graded_by UUID REFERENCES public.profiles(id),
  status TEXT DEFAULT 'submitted' CHECK(status IN ('submitted','graded','late','missing')),
  UNIQUE(homework_id, student_id)
);

-- GRADES
CREATE TABLE IF NOT EXISTS public.grades (
  id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
  student_id UUID REFERENCES public.students(id) NOT NULL,
  class_subject_id UUID REFERENCES public.class_subjects(id) NOT NULL,
  period TEXT NOT NULL CHECK(period IN ('T1','T2','T3','Annuel')),
  academic_year_id UUID REFERENCES public.academic_years(id) NOT NULL,
  score DECIMAL(5,2) NOT NULL CHECK(score >= 0 AND score <= 100),
  grade_type TEXT DEFAULT 'exam' CHECK(grade_type IN ('exam','quiz','project','participation')),
  comment TEXT,
  recorded_by UUID REFERENCES public.profiles(id),
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- ATTENDANCE
CREATE TABLE IF NOT EXISTS public.attendance (
  id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
  student_id UUID REFERENCES public.students(id) NOT NULL,
  class_subject_id UUID REFERENCES public.class_subjects(id),
  class_id UUID REFERENCES public.classes(id),
  attendance_date DATE NOT NULL DEFAULT CURRENT_DATE,
  status TEXT CHECK(status IN ('present','absent','late','excused')) NOT NULL,
  note TEXT,
  session_type TEXT DEFAULT 'regular' CHECK(session_type IN ('regular','online')),
  live_class_id UUID,
  recorded_by UUID REFERENCES public.profiles(id),
  created_at TIMESTAMPTZ DEFAULT NOW(),
  UNIQUE(student_id, attendance_date, class_subject_id)
);

-- SCHEDULES
CREATE TABLE IF NOT EXISTS public.schedules (
  id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
  class_subject_id UUID REFERENCES public.class_subjects(id) NOT NULL,
  day_of_week INT NOT NULL CHECK(day_of_week BETWEEN 1 AND 6),
  start_time TIME NOT NULL,
  end_time TIME NOT NULL,
  room TEXT,
  academic_year_id UUID REFERENCES public.academic_years(id)
);

-- LIVE_CLASSES
CREATE TABLE IF NOT EXISTS public.live_classes (
  id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
  class_subject_id UUID REFERENCES public.class_subjects(id) NOT NULL,
  title TEXT NOT NULL,
  description TEXT,
  scheduled_at TIMESTAMPTZ,
  started_at TIMESTAMPTZ,
  ended_at TIMESTAMPTZ,
  status TEXT DEFAULT 'scheduled' CHECK(status IN ('scheduled','live','ended','cancelled')),
  meeting_url TEXT,
  meeting_type TEXT DEFAULT 'internal' CHECK(meeting_type IN ('internal','zoom','google_meet','jitsi')),
  max_participants INT DEFAULT 50,
  created_by UUID REFERENCES public.profiles(id),
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- LIVE_CLASS_PARTICIPANTS
CREATE TABLE IF NOT EXISTS public.live_class_participants (
  id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
  live_class_id UUID REFERENCES public.live_classes(id) NOT NULL,
  student_id UUID REFERENCES public.students(id) NOT NULL,
  joined_at TIMESTAMPTZ DEFAULT NOW(),
  left_at TIMESTAMPTZ,
  UNIQUE(live_class_id, student_id)
);

-- ANNOUNCEMENTS
CREATE TABLE IF NOT EXISTS public.announcements (
  id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
  title TEXT NOT NULL,
  content TEXT NOT NULL,
  audience TEXT[] DEFAULT ARRAY['all'],
  class_ids UUID[],
  is_pinned BOOLEAN DEFAULT false,
  is_published BOOLEAN DEFAULT true,
  visibility TEXT DEFAULT 'internal' CHECK(visibility IN ('public','internal')),
  created_by UUID REFERENCES public.profiles(id),
  created_at TIMESTAMPTZ DEFAULT NOW(),
  expires_at TIMESTAMPTZ
);

-- MESSAGES
CREATE TABLE IF NOT EXISTS public.messages (
  id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
  from_id UUID REFERENCES public.profiles(id) NOT NULL,
  to_id UUID REFERENCES public.profiles(id) NOT NULL,
  subject TEXT,
  body TEXT NOT NULL,
  is_read BOOLEAN DEFAULT false,
  parent_id UUID REFERENCES public.messages(id),
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- PAYMENTS
CREATE TABLE IF NOT EXISTS public.payments (
  id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
  student_id UUID REFERENCES public.students(id) NOT NULL,
  amount DECIMAL(10,2) NOT NULL,
  currency TEXT DEFAULT 'HTG',
  payment_type TEXT CHECK(payment_type IN ('tuition','registration','exam','activity','other')),
  period TEXT,
  academic_year_id UUID REFERENCES public.academic_years(id),
  status TEXT DEFAULT 'pending' CHECK(status IN ('pending','paid','partial','overdue')),
  payment_date DATE,
  receipt_url TEXT,
  notes TEXT,
  recorded_by UUID REFERENCES public.profiles(id),
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- SYSTEM_SETTINGS
CREATE TABLE IF NOT EXISTS public.system_settings (
  key TEXT PRIMARY KEY,
  value JSONB,
  description TEXT,
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

INSERT INTO public.system_settings (key, value, description) VALUES
  ('school_name', '"Greater Works Academy"', 'Nom officiel'),
  ('school_address', '"Rue J. Roumain #26, Delmas 33, Port-au-Prince, Haïti"', 'Adresse complète'),
  ('school_phone', '"+50937000026"', 'Téléphone principal'),
  ('school_email', '"info@greaterworksacademy.ht"', 'Email institutionnel'),
  ('current_academic_year', '"2024-2025"', 'Année en cours') ON CONFLICT (key) DO NOTHING;

-- Indexes for performance
CREATE INDEX idx_students_profile ON public.students(profile_id);
CREATE INDEX idx_grades_student_period ON public.grades(student_id, period);
CREATE INDEX idx_homework_class_subject ON public.homework(class_subject_id);
CREATE INDEX idx_announcements_published ON public.announcements(is_published, created_at);
CREATE INDEX idx_attendance_student_date ON public.attendance(student_id, attendance_date);

-- Seed data académique de base
INSERT INTO public.academic_years (name, start_date, end_date, is_current) 
VALUES ('2024-2025', '2024-09-02', '2025-07-15', true) ON CONFLICT DO NOTHING;

INSERT INTO public.subjects (name, code, coefficient, level) VALUES
  ('Mathématiques', 'MATH', 3, 'all'),
  ('Français', 'FRAN', 3, 'all'),
  ('Sciences Naturelles', 'SCNAT', 2, 'fondamental'),
  ('Physique-Chimie', 'PHYCHI', 3, 'college'),
  ('Philosophie', 'PHILO', 2, 'lycee') ON CONFLICT (code) DO NOTHING;

-- ✅ Schema Greater Works Academy complet créé !
