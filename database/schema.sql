-- Greater Works Academy database schema (Supabase Postgres)

create extension if not exists "uuid-ossp";

create table if not exists users (
  id uuid primary key default uuid_generate_v4(),
  user_id uuid references auth.users(id) on delete cascade,
  full_name text not null,
  role text not null check (role in ('admin','teacher','student')),
  email text unique not null,
  created_at timestamptz default now()
);

create table if not exists students (
  id uuid primary key default uuid_generate_v4(),
  user_id uuid references auth.users(id) on delete cascade,
  class_id uuid,
  guardian_email text,
  status text default 'active',
  created_at timestamptz default now()
);

create table if not exists teachers (
  id uuid primary key default uuid_generate_v4(),
  user_id uuid references auth.users(id) on delete cascade,
  specialty text,
  status text default 'active',
  created_at timestamptz default now()
);

create table if not exists classes (
  id uuid primary key default uuid_generate_v4(),
  name text not null,
  schedule text,
  capacity int,
  created_at timestamptz default now()
);

create table if not exists courses (
  id uuid primary key default uuid_generate_v4(),
  title text not null,
  class_id uuid references classes(id) on delete set null,
  teacher_id uuid references teachers(id) on delete set null,
  description text,
  created_at timestamptz default now()
);

create table if not exists assignments (
  id uuid primary key default uuid_generate_v4(),
  title text not null,
  course_id uuid references courses(id) on delete cascade,
  due_date date not null,
  description text,
  created_at timestamptz default now()
);

create table if not exists submissions (
  id uuid primary key default uuid_generate_v4(),
  assignment_id uuid references assignments(id) on delete cascade,
  student_id uuid references students(id) on delete cascade,
  file_url text,
  submitted_at timestamptz default now(),
  status text default 'submitted'
);

create table if not exists grades (
  id uuid primary key default uuid_generate_v4(),
  student_id uuid references students(id) on delete cascade,
  course_id uuid references courses(id) on delete cascade,
  grade numeric(5,2) not null,
  created_at timestamptz default now()
);

create table if not exists school_settings (
  id uuid primary key default uuid_generate_v4(),
  school_email text,
  school_phone text,
  welcome_message text,
  updated_at timestamptz default now()
);

-- RLS
alter table users enable row level security;
alter table students enable row level security;
alter table teachers enable row level security;
alter table classes enable row level security;
alter table courses enable row level security;
alter table assignments enable row level security;
alter table submissions enable row level security;
alter table grades enable row level security;
alter table school_settings enable row level security;

-- Policies (simple role-based; adjust as needed)
create policy "admin full access" on users
  for all using (auth.jwt() ->> 'role' = 'admin')
  with check (auth.jwt() ->> 'role' = 'admin');

create policy "students view self" on students
  for select using (auth.uid() = user_id);

create policy "teachers view self" on teachers
  for select using (auth.uid() = user_id);

create policy "students view grades" on grades
  for select using (auth.uid() = (select user_id from students where students.id = grades.student_id));

create policy "teachers manage grades" on grades
  for all using (auth.jwt() ->> 'role' in ('teacher','admin'))
  with check (auth.jwt() ->> 'role' in ('teacher','admin'));

create policy "read courses" on courses
  for select using (auth.jwt() ->> 'role' in ('admin','teacher','student'));

create policy "admin manage courses" on courses
  for all using (auth.jwt() ->> 'role' = 'admin')
  with check (auth.jwt() ->> 'role' = 'admin');

create policy "assignments read" on assignments
  for select using (auth.jwt() ->> 'role' in ('admin','teacher','student'));

create policy "assignments manage" on assignments
  for all using (auth.jwt() ->> 'role' in ('admin','teacher'))
  with check (auth.jwt() ->> 'role' in ('admin','teacher'));

create policy "submissions manage" on submissions
  for all using (auth.jwt() ->> 'role' in ('admin','teacher','student'))
  with check (auth.jwt() ->> 'role' in ('admin','teacher','student'));

create policy "school settings manage" on school_settings
  for all using (auth.jwt() ->> 'role' = 'admin')
  with check (auth.jwt() ->> 'role' = 'admin');

