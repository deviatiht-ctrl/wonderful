-- 05_seed.sql - Données de Test Réalistes
-- Run AFTER 01_schema.sql + 02_rls_policies.sql + 03_functions.sql + 04_triggers.sql

-- ==========================================
-- 1. ANNÉE ACADÉMIQUE
-- ==========================================
INSERT INTO public.academic_years (name, start_date, end_date, is_current) 
VALUES ('2024-2025', '2024-09-02', '2025-07-15', true)
ON CONFLICT (name) DO NOTHING;

-- ==========================================
-- 2. CLASSES RÉALISTES
-- ==========================================
DO $$
DECLARE
  ay_id UUID;
BEGIN
  SELECT id INTO ay_id FROM public.academic_years WHERE name = '2024-2025';
  
  INSERT INTO public.classes (name, level, section, academic_year_id, capacity) VALUES
    ('Pré-Scolaire', 'prescolaire', 'A', ay_id, 25),
    ('1ère Année Fondamentale', 'fondamental1', 'A', ay_id, 35),
    ('2ème Année Fondamentale', 'fondamental1', 'A', ay_id, 35),
    ('3ème Année Fondamentale', 'fondamental2', 'A', ay_id, 35),
    ('4ème Année Fondamentale', 'fondamental2', 'A', ay_id, 35),
    ('5ème Année Fondamentale', 'fondamental3', 'A', ay_id, 35),
    ('6ème Année Fondamentale', 'fondamental3', 'A', ay_id, 35),
    ('7ème Année Fondamentale', 'college', 'A', ay_id, 32),
    ('8ème Année Fondamentale', 'college', 'A', ay_id, 32),
    ('9ème Année Fondamentale', 'college', 'A', ay_id, 30),
    ('Seconde Générale', 'secondaire', 'A', ay_id, 28),
    ('Première Générale', 'secondaire', 'A', ay_id, 26),
    ('Terminale D', 'secondaire', 'A', ay_id, 25),
    ('Terminale B', 'secondaire', 'A', ay_id, 25)
  ON CONFLICT DO NOTHING;
END $$;

-- ==========================================
-- 3. MATIÈRES COMPLÈTES
-- ==========================================
INSERT INTO public.subjects (name, code, coefficient, level, description) VALUES
  ('Mathématiques', 'MATH', 4, 'all', 'Algèbre, géométrie, analyse'),
  ('Français', 'FRAN', 3, 'all', 'Grammaire, littérature, composition'),
  ('Physique-Chimie', 'PHYCHI', 4, 'college', 'Mécanique, optique, chimie'),
  ('Sciences Naturelles', 'SCNAT', 3, 'fondamental', 'Biologie, écologie'),
  ('Philosophie', 'PHILO', 2, 'lycee', 'Logique, éthique, métaphysique'),
  ('Anglais', 'ANGL', 3, 'all', 'Reading, writing, conversation'),
  ('Histoire-Géographie', 'HISTGEO', 2, 'all', 'Histoire d''Haïti, géographie mondiale'),
  ('Éducation Artistique', 'EDART', 1, 'fondamental', 'Dessin, peinture, musique'),
  ('Éducation Physique', 'EDPHYS', 1, 'all', 'Sports, fitness'),
  ('Informatique', 'INFO', 2, 'college', 'Bureautique, programmation base')
ON CONFLICT (code) DO NOTHING;

-- ==========================================
-- 4. CRÉER COMPTES UTILISATEURS (via Supabase Auth Dashboard)
-- ==========================================
-- ⚠️ IMPORTANT: Créer ces comptes dans Supabase > Authentication > Users
-- Ensuite, récupérer leurs UUID et les utiliser ci-dessous

-- Admin
-- Email: admin@gwa.ht | Password: Admin123!
-- Rôle: admin

-- Professeurs
-- Email: jean.baptiste@gwa.ht | Password: Prof123!
-- Email: marie.louis@gwa.ht | Password: Prof123!
-- Email: pierre.dubois@gwa.ht | Password: Prof123!
-- Rôle: teacher

-- Étudiants
-- Email: etudiant1@gwa.ht à etudiant20@gwa.ht | Password: Student123!
-- Rôle: student

-- ==========================================
-- 5. ENSEIGNANTS (après création des comptes Auth)
-- ==========================================
-- ⚠️ Remplacer les UUID ci-dessous par les vrais UUID de Supabase Auth

-- INSERT INTO public.teachers (profile_id, first_name, last_name, specializations, qualification, hire_date) VALUES
--   ('UUID-JEAN-BAPTISTE', 'Jean', 'Baptiste', ARRAY['Mathématiques', 'Physique-Chimie'], 'Licence en Mathématiques', '2020-09-01'),
--   ('UUID-MARIE-LOUIS', 'Marie', 'Louis', ARRAY['Français', 'Philosophie'], 'Master en Lettres', '2019-09-01'),
--   ('UUID-PIERRE-DUBOIS', 'Pierre', 'Dubois', ARRAY['Sciences Naturelles', 'Histoire-Géographie'], 'Doctorat en Biologie', '2021-09-01');

-- ==========================================
-- 6. ASSIGNATION MATIÈRES AUX CLASSES
-- ==========================================
DO $$
DECLARE
  class_6eme UUID;
  class_9eme UUID;
  class_terminale UUID;
  subj_math UUID;
  subj_francais UUID;
  subj_physique UUID;
  subj_sciences UUID;
  subj_philo UUID;
  subj_anglais UUID;
  subj_histoire UUID;
  ay_id UUID;
BEGIN
  -- Récupérer IDs
  SELECT id INTO ay_id FROM public.academic_years WHERE name = '2024-2025';
  SELECT id INTO class_6eme FROM public.classes WHERE name = '6ème Année Fondamentale' LIMIT 1;
  SELECT id INTO class_9eme FROM public.classes WHERE name = '9ème Année Fondamentale' LIMIT 1;
  SELECT id INTO class_terminale FROM public.classes WHERE name = 'Terminale D' LIMIT 1;
  
  SELECT id INTO subj_math FROM public.subjects WHERE code = 'MATH';
  SELECT id INTO subj_francais FROM public.subjects WHERE code = 'FRAN';
  SELECT id INTO subj_physique FROM public.subjects WHERE code = 'PHYCHI';
  SELECT id INTO subj_sciences FROM public.subjects WHERE code = 'SCNAT';
  SELECT id INTO subj_philo FROM public.subjects WHERE code = 'PHILO';
  SELECT id INTO subj_anglais FROM public.subjects WHERE code = 'ANGL';
  SELECT id INTO subj_histoire FROM public.subjects WHERE code = 'HISTGEO';
  
  -- 6ème Année
  INSERT INTO public.class_subjects (class_id, subject_id, teacher_id, academic_year_id, hours_per_week) VALUES
    (class_6eme, subj_math, NULL, ay_id, 5),
    (class_6eme, subj_francais, NULL, ay_id, 5),
    (class_6eme, subj_sciences, NULL, ay_id, 3),
    (class_6eme, subj_anglais, NULL, ay_id, 3),
    (class_6eme, subj_histoire, NULL, ay_id, 2)
  ON CONFLICT DO NOTHING;
  
  -- 9ème Année
  INSERT INTO public.class_subjects (class_id, subject_id, teacher_id, academic_year_id, hours_per_week) VALUES
    (class_9eme, subj_math, NULL, ay_id, 4),
    (class_9eme, subj_francais, NULL, ay_id, 4),
    (class_9eme, subj_physique, NULL, ay_id, 3),
    (class_9eme, subj_sciences, NULL, ay_id, 3),
    (class_9eme, subj_anglais, NULL, ay_id, 3),
    (class_9eme, subj_histoire, NULL, ay_id, 2)
  ON CONFLICT DO NOTHING;
  
  -- Terminale D
  INSERT INTO public.class_subjects (class_id, subject_id, teacher_id, academic_year_id, hours_per_week) VALUES
    (class_terminale, subj_math, NULL, ay_id, 6),
    (class_terminale, subj_francais, NULL, ay_id, 3),
    (class_terminale, subj_physique, NULL, ay_id, 5),
    (class_terminale, subj_philo, NULL, ay_id, 2),
    (class_terminale, subj_anglais, NULL, ay_id, 3),
    (class_terminale, subj_histoire, NULL, ay_id, 2)
  ON CONFLICT DO NOTHING;
END $$;

-- ==========================================
-- 7. EXEMPLES DE COURS
-- ==========================================
DO $$
DECLARE
  cs_id UUID;
BEGIN
  -- Cours pour 6ème - Math
  SELECT id INTO cs_id FROM public.class_subjects 
  WHERE class_id = (SELECT id FROM public.classes WHERE name = '6ème Année Fondamentale' LIMIT 1)
  AND subject_id = (SELECT id FROM public.subjects WHERE code = 'MATH')
  LIMIT 1;
  
  IF cs_id IS NOT NULL THEN
    INSERT INTO public.courses (class_subject_id, title, description, content_text, course_type, is_published, published_at) VALUES
      (cs_id, 'Introduction aux Équations', 'Apprendre à résoudre des équations du premier degré', 'Une équation est une égalité contenant une inconnue...', 'lesson', true, NOW()),
      (cs_id, 'Exercices Équations', '20 exercices pratiques sur les équations', 'Résoudre: 1) 2x + 3 = 7  2) 5x - 2 = 3x + 4...', 'exercise', true, NOW()),
      (cs_id, 'Les Fractions', 'Opérations avec les fractions', 'Addition, soustraction, multiplication de fractions...', 'lesson', true, NOW())
    ON CONFLICT DO NOTHING;
  END IF;
  
  -- Cours pour Terminale - Physique
  SELECT id INTO cs_id FROM public.class_subjects 
  WHERE class_id = (SELECT id FROM public.classes WHERE name = 'Terminale D' LIMIT 1)
  AND subject_id = (SELECT id FROM public.subjects WHERE code = 'PHYCHI')
  LIMIT 1;
  
  IF cs_id IS NOT NULL THEN
    INSERT INTO public.courses (class_subject_id, title, description, content_text, course_type, is_published, published_at) VALUES
      (cs_id, 'Mécanique Newtonienne', 'Les lois de Newton et applications', 'Première loi: Principe d''inertie...', 'lesson', true, NOW()),
      (cs_id, 'Exercices Mécanique', 'Problèmes de mécanique', 'Un objet de masse m=2kg...', 'exercise', true, NOW())
    ON CONFLICT DO NOTHING;
  END IF;
END $$;

-- ==========================================
-- 8. DEVOIRS
-- ==========================================
DO $$
DECLARE
  cs_id UUID;
BEGIN
  -- Devoirs 6ème - Math
  SELECT id INTO cs_id FROM public.class_subjects 
  WHERE class_id = (SELECT id FROM public.classes WHERE name = '6ème Année Fondamentale' LIMIT 1)
  AND subject_id = (SELECT id FROM public.subjects WHERE code = 'MATH')
  LIMIT 1;
  
  IF cs_id IS NOT NULL THEN
    INSERT INTO public.homework (class_subject_id, title, description, instructions, due_date, max_points, homework_type) VALUES
      (cs_id, 'Exercices Équations Chapitre 3', 'Résoudre les équations du 1er degré', 'Résoudre les 15 exercices de la page 45. Montrer toutes les étapes.', NOW() + INTERVAL '5 days', 20, 'daily'),
      (cs_id, 'Projet: Mathématiques dans la Vie', 'Application pratique des équations', 'Trouver 3 exemples concrets d''utilisation d''équations dans la vie quotidienne.', NOW() + INTERVAL '14 days', 50, 'project')
    ON CONFLICT DO NOTHING;
  END IF;
END $$;

-- ==========================================
-- 9. ANNONCES PUBLIQUES
-- ==========================================
INSERT INTO public.announcements (title, content, audience, is_pinned, is_published, visibility, expires_at) VALUES
  ('🎓 Inscriptions 2025-2026 Ouvertes', 'Les inscriptions pour la prochaine année académique sont ouvertes pour tous les niveaux, du Pré-Scolaire à la Terminale. Documents requis: acte de naissance, photos, bulletin précédent.', ARRAY['all'], true, true, 'public', '2025-08-31'),
  ('📅 Réunion Parents-Professeurs', 'Réunion trimestrielle le samedi 15 novembre 2024 de 9h à 12h. Rencontre avec les enseignants pour discuter des progrès de vos enfants.', ARRAY['all'], true, true, 'public', '2024-11-20'),
  ('🏆 Excellences Académiques', 'Félicitations à nos étudiants de Terminale pour leurs excellents résultats aux examens d''État! 95% de taux de réussite!', ARRAY['all'], false, true, 'public', '2025-01-01'),
  ('💻 Nouveaux Cours d''Informatique', 'Nous lançons des cours d''initiation à la programmation pour les élèves de 7ème à 9ème année. Inscription au bureau administratif.', ARRAY['all'], false, true, 'public', '2025-02-01');

-- ==========================================
-- 10. CONFIGURATION SYSTÈME
-- ==========================================
INSERT INTO public.system_settings (key, value, description) VALUES
  ('school_motto', '"Scientia est Potentia - Le Savoir est le Pouvoir"', 'Devise de l''école'),
  ('school_colors', '{"primary": "#0D2E6E", "secondary": "#C9922A", "accent": "#FAFAF8"}', 'Couleurs officielles'),
  ('grading_scale', '{"min": 0, "max": 100, "passing": 60, "excellent": 90}', 'Barème de notation'),
  ('tuition_fee', '{"prescolaire": 50000, "fondamental": 75000, "secondaire": 100000, "currency": "HTG"}', 'Frais de scolarité par année')
ON CONFLICT (key) DO NOTHING;

-- ✅ Données de test réalistes insérées avec succès !
-- ⚠️ N'oubliez pas de créer les comptes utilisateurs dans Supabase Auth Dashboard
