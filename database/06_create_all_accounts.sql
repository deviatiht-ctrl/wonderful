-- =====================================================
-- CREATE_ALL_ACCOUNTS.sql - Script Unique pour Tout Créer
-- =====================================================
-- Ce script crée TOUS les comptes, profiles, teachers et students en UNE SEULE FOIS
-- Exécuter dans Supabase SQL Editor après avoir exécuté 01-04

-- ⚠️ IMPORTANT: Ce script suppose que les utilisateurs Auth existent déjà
-- Si vous devez créer les users Auth, utilisez le script Python/JS fourni séparément

-- =====================================================
-- 1. CRÉER TOUS LES PROFILES (Admin + Teachers + Students)
-- =====================================================

-- D'abord, nous devons créer les users dans Auth via dashboard
-- Ensuite ce script lie tout automatiquement

-- =====================================================
-- 2. SCRIPT PYTHON POUR CRÉER USERS AUTH + PROFILES
-- =====================================================
-- Voir le fichier: create_all_users.py

-- =====================================================
-- ALTERNATIVE: Fonction SQL pour créer un user complet
-- =====================================================

CREATE OR REPLACE FUNCTION public.create_user_with_profile(
  p_email TEXT,
  p_password TEXT,
  p_role TEXT,
  p_full_name TEXT,
  p_phone TEXT DEFAULT NULL,
  p_first_name TEXT DEFAULT NULL,
  p_last_name TEXT DEFAULT NULL,
  p_specializations TEXT[] DEFAULT NULL,
  p_class_name TEXT DEFAULT NULL,
  p_date_of_birth DATE DEFAULT NULL,
  p_gender TEXT DEFAULT NULL,
  p_parent_name TEXT DEFAULT NULL,
  p_parent_phone TEXT DEFAULT NULL
)
RETURNS JSON AS $$
DECLARE
  new_user_id UUID;
  v_class_id UUID;
  result JSON;
BEGIN
  -- Créer l'utilisateur dans auth.users (nécessite des permissions spéciales)
  -- Cette méthode ne fonctionne pas directement dans Supabase SQL Editor
  -- Il faut utiliser l'API ou le Dashboard
  
  RAISE EXCEPTION 'Utilisez plutôt le script create_all_users.py ou créez manuellement dans Supabase Dashboard';
  
  RETURN result;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

-- =====================================================
-- VERSION PRATIQUE: Insertion directe si Auth users existent
-- =====================================================

-- Si vous avez déjà créé les users dans Supabase Auth Dashboard,
-- utilisez ce script pour lier tout automatiquement:

DO $$
DECLARE
  admin_id UUID;
  teacher1_id UUID;
  teacher2_id UUID;
  teacher3_id UUID;
  teacher4_id UUID;
  teacher5_id UUID;
  student_ids UUID[];
  class_6eme UUID;
  class_9eme UUID;
  class_terminale UUID;
  ay_id UUID;
  i INTEGER;
BEGIN
  -- Récupérer l'année académique
  SELECT id INTO ay_id FROM public.academic_years WHERE name = '2024-2025' LIMIT 1;
  
  IF ay_id IS NULL THEN
    RAISE EXCEPTION 'Année académique 2024-2025 non trouvée. Exécuter 01_schema.sql d''abord.';
  END IF;
  
  -- Récupérer les classes
  SELECT id INTO class_6eme FROM public.classes WHERE name = '6ème Année Fondamentale' AND section = 'A' LIMIT 1;
  SELECT id INTO class_9eme FROM public.classes WHERE name = '9ème Année Fondamentale' AND section = 'A' LIMIT 1;
  SELECT id INTO class_terminale FROM public.classes WHERE name = 'Terminale D' AND section = 'A' LIMIT 1;
  
  IF class_6eme IS NULL OR class_9eme IS NULL OR class_terminale IS NULL THEN
    RAISE EXCEPTION 'Classes non trouvées. Exécuter 05_seed.sql d''abord.';
  END IF;
  
  -- ==========================================
  -- CRÉER ADMIN (si le user Auth existe)
  -- ==========================================
  -- Trouver l'ID de admin@gwa.ht dans auth.users
  SELECT id INTO admin_id FROM auth.users WHERE email = 'admin@gwa.ht' LIMIT 1;
  
  IF admin_id IS NOT NULL THEN
    INSERT INTO public.profiles (id, role, full_name, email, phone, is_active)
    VALUES (admin_id, 'admin', 'Administrateur Principal', 'admin@gwa.ht', '+50937000001', true)
    ON CONFLICT (id) DO NOTHING;
    
    RAISE NOTICE '✅ Admin créé: admin@gwa.ht';
  ELSE
    RAISE NOTICE '⚠️  Admin NON créé - Créer d''abord le user auth: admin@gwa.ht';
  END IF;
  
  -- ==========================================
  -- CRÉER 5 PROFESSEURS
  -- ==========================================
  -- Prof 1: Jean Baptiste
  SELECT id INTO teacher1_id FROM auth.users WHERE email = 'jean.baptiste@gwa.ht' LIMIT 1;
  IF teacher1_id IS NOT NULL THEN
    INSERT INTO public.profiles (id, role, full_name, email, phone, is_active)
    VALUES (teacher1_id, 'teacher', 'Jean Baptiste', 'jean.baptiste@gwa.ht', '+50937000002', true)
    ON CONFLICT (id) DO NOTHING;
    
    INSERT INTO public.teachers (profile_id, first_name, last_name, specializations, qualification, hire_date, is_active)
    VALUES (teacher1_id, 'Jean', 'Baptiste', ARRAY['Mathématiques', 'Physique-Chimie'], 'Licence en Mathématiques', '2020-09-01', true)
    ON CONFLICT (profile_id) DO NOTHING;
    
    RAISE NOTICE '✅ Prof créé: jean.baptiste@gwa.ht';
  END IF;
  
  -- Prof 2: Marie Louis
  SELECT id INTO teacher2_id FROM auth.users WHERE email = 'marie.louis@gwa.ht' LIMIT 1;
  IF teacher2_id IS NOT NULL THEN
    INSERT INTO public.profiles (id, role, full_name, email, phone, is_active)
    VALUES (teacher2_id, 'teacher', 'Marie Louis', 'marie.louis@gwa.ht', '+50937000003', true)
    ON CONFLICT (id) DO NOTHING;
    
    INSERT INTO public.teachers (profile_id, first_name, last_name, specializations, qualification, hire_date, is_active)
    VALUES (teacher2_id, 'Marie', 'Louis', ARRAY['Français', 'Philosophie'], 'Master en Lettres Modernes', '2019-09-01', true)
    ON CONFLICT (profile_id) DO NOTHING;
    
    RAISE NOTICE '✅ Prof créé: marie.louis@gwa.ht';
  END IF;
  
  -- Prof 3: Pierre Dubois
  SELECT id INTO teacher3_id FROM auth.users WHERE email = 'pierre.dubois@gwa.ht' LIMIT 1;
  IF teacher3_id IS NOT NULL THEN
    INSERT INTO public.profiles (id, role, full_name, email, phone, is_active)
    VALUES (teacher3_id, 'teacher', 'Pierre Dubois', 'pierre.dubois@gwa.ht', '+50937000004', true)
    ON CONFLICT (id) DO NOTHING;
    
    INSERT INTO public.teachers (profile_id, first_name, last_name, specializations, qualification, hire_date, is_active)
    VALUES (teacher3_id, 'Pierre', 'Dubois', ARRAY['Sciences Naturelles', 'Histoire-Géographie'], 'Doctorat en Biologie', '2021-09-01', true)
    ON CONFLICT (profile_id) DO NOTHING;
    
    RAISE NOTICE '✅ Prof créé: pierre.dubois@gwa.ht';
  END IF;
  
  -- Prof 4: Sophie Michel
  SELECT id INTO teacher4_id FROM auth.users WHERE email = 'sophie.michel@gwa.ht' LIMIT 1;
  IF teacher4_id IS NOT NULL THEN
    INSERT INTO public.profiles (id, role, full_name, email, phone, is_active)
    VALUES (teacher4_id, 'teacher', 'Sophie Michel', 'sophie.michel@gwa.ht', '+50937000005', true)
    ON CONFLICT (id) DO NOTHING;
    
    INSERT INTO public.teachers (profile_id, first_name, last_name, specializations, qualification, hire_date, is_active)
    VALUES (teacher4_id, 'Sophie', 'Michel', ARRAY['Anglais', 'Informatique'], 'Master en Linguistique', '2022-09-01', true)
    ON CONFLICT (profile_id) DO NOTHING;
    
    RAISE NOTICE '✅ Prof créé: sophie.michel@gwa.ht';
  END IF;
  
  -- Prof 5: Jacques Robert
  SELECT id INTO teacher5_id FROM auth.users WHERE email = 'jacques.robert@gwa.ht' LIMIT 1;
  IF teacher5_id IS NOT NULL THEN
    INSERT INTO public.profiles (id, role, full_name, email, phone, is_active)
    VALUES (teacher5_id, 'teacher', 'Jacques Robert', 'jacques.robert@gwa.ht', '+50937000006', true)
    ON CONFLICT (id) DO NOTHING;
    
    INSERT INTO public.teachers (profile_id, first_name, last_name, specializations, qualification, hire_date, is_active)
    VALUES (teacher5_id, 'Jacques', 'Robert', ARRAY['Éducation Artistique', 'Éducation Physique'], 'Licence en Arts', '2023-09-01', true)
    ON CONFLICT (profile_id) DO NOTHING;
    
    RAISE NOTICE '✅ Prof créé: jacques.robert@gwa.ht';
  END IF;
  
  -- ==========================================
  -- CRÉER 20 ÉTUDIANTS
  -- ==========================================
  
  -- 6ème Année (etudiant1-5)
  FOR i IN 1..5 LOOP
    DECLARE
      student_id UUID;
      student_email TEXT;
      v_first_name TEXT;
      v_last_name TEXT;
      v_parent TEXT;
    BEGIN
      student_email := 'etudiant' || i || '@gwa.ht';
      SELECT id INTO student_id FROM auth.users WHERE email = student_email LIMIT 1;
      
      IF student_id IS NOT NULL THEN
        -- Noms réalistes haïtiens
        CASE i
          WHEN 1 THEN v_first_name := 'Marie'; v_last_name := 'Pierre'; v_parent := 'Mme Pierre';
          WHEN 2 THEN v_first_name := 'Jean'; v_last_name := 'Baptiste'; v_parent := 'M. Baptiste';
          WHEN 3 THEN v_first_name := 'Sophie'; v_last_name := 'Louis'; v_parent := 'Mme Louis';
          WHEN 4 THEN v_first_name := 'Pierre'; v_last_name := 'Dubois'; v_parent := 'M. Dubois';
          WHEN 5 THEN v_first_name := 'Marie'; v_last_name := 'Joseph'; v_parent := 'Mme Joseph';
        END CASE;
        
        INSERT INTO public.profiles (id, role, full_name, email, phone, is_active)
        VALUES (student_id, 'student', v_first_name || ' ' || v_last_name, student_email, '+50937000' || LPAD((100 + i)::TEXT, 3, '0'), true)
        ON CONFLICT (id) DO NOTHING;
        
        INSERT INTO public.students (profile_id, class_id, first_name, last_name, date_of_birth, gender, parent_name, parent_phone, status)
        VALUES (student_id, class_6eme, v_first_name, v_last_name, '2012-0' || i || '-15', CASE WHEN i % 2 = 0 THEN 'M' ELSE 'F' END, v_parent, '+50937001' || LPAD((100 + i)::TEXT, 3, '0'), 'active')
        ON CONFLICT (profile_id) DO NOTHING;
        
        RAISE NOTICE '✅ Étudiant créé: % (6ème)', student_email;
      END IF;
    END;
  END LOOP;
  
  -- 9ème Année (etudiant6-10)
  FOR i IN 6..10 LOOP
    DECLARE
      student_id UUID;
      student_email TEXT;
      v_first_name TEXT;
      v_last_name TEXT;
      v_parent TEXT;
    BEGIN
      student_email := 'etudiant' || i || '@gwa.ht';
      SELECT id INTO student_id FROM auth.users WHERE email = student_email LIMIT 1;
      
      IF student_id IS NOT NULL THEN
        CASE i
          WHEN 6 THEN v_first_name := 'Jacques'; v_last_name := 'Michel'; v_parent := 'M. Michel';
          WHEN 7 THEN v_first_name := 'Isabelle'; v_last_name := 'François'; v_parent := 'Mme François';
          WHEN 8 THEN v_first_name := 'Antoine'; v_last_name := 'Bernard'; v_parent := 'M. Bernard';
          WHEN 9 THEN v_first_name := 'Catherine'; v_last_name := 'Thomas'; v_parent := 'Mme Thomas';
          WHEN 10 THEN v_first_name := 'Philippe'; v_last_name := 'Alexandre'; v_parent := 'M. Alexandre';
        END CASE;
        
        INSERT INTO public.profiles (id, role, full_name, email, phone, is_active)
        VALUES (student_id, 'student', v_first_name || ' ' || v_last_name, student_email, '+50937000' || LPAD((100 + i)::TEXT, 3, '0'), true)
        ON CONFLICT (id) DO NOTHING;
        
        INSERT INTO public.students (profile_id, class_id, first_name, last_name, date_of_birth, gender, parent_name, parent_phone, status)
        VALUES (student_id, class_9eme, v_first_name, v_last_name, '2009-0' || (i - 5) || '-20', CASE WHEN i % 2 = 0 THEN 'M' ELSE 'F' END, v_parent, '+50937001' || LPAD((100 + i)::TEXT, 3, '0'), 'active')
        ON CONFLICT (profile_id) DO NOTHING;
        
        RAISE NOTICE '✅ Étudiant créé: % (9ème)', student_email;
      END IF;
    END;
  END LOOP;
  
  -- Terminale D (etudiant11-20)
  FOR i IN 11..20 LOOP
    DECLARE
      student_id UUID;
      student_email TEXT;
      v_first_name TEXT;
      v_last_name TEXT;
      v_parent TEXT;
    BEGIN
      student_email := 'etudiant' || i || '@gwa.ht';
      SELECT id INTO student_id FROM auth.users WHERE email = student_email LIMIT 1;
      
      IF student_id IS NOT NULL THEN
        CASE i
          WHEN 11 THEN v_first_name := 'Gabriel'; v_last_name := 'Saint-Juste'; v_parent := 'M. Saint-Juste';
          WHEN 12 THEN v_first_name := 'Nathalie'; v_last_name := 'Desrosiers'; v_parent := 'Mme Desrosiers';
          WHEN 13 THEN v_first_name := 'Emmanuel'; v_last_name := 'Charles'; v_parent := 'M. Charles';
          WHEN 14 THEN v_first_name := 'Françoise'; v_last_name := 'Lamothe'; v_parent := 'Mme Lamothe';
          WHEN 15 THEN v_first_name := 'Daniel'; v_last_name := 'Dorcély'; v_parent := 'M. Dorcély';
          WHEN 16 THEN v_first_name := 'Patricia'; v_last_name := 'Étienne'; v_parent := 'Mme Étienne';
          WHEN 17 THEN v_first_name := 'Ricardo'; v_last_name := 'Augustin'; v_parent := 'M. Augustin';
          WHEN 18 THEN v_first_name := 'Monique'; v_last_name := 'Raymond'; v_parent := 'Mme Raymond';
          WHEN 19 THEN v_first_name := 'Christophe'; v_last_name := 'Simon'; v_parent := 'M. Simon';
          WHEN 20 THEN v_first_name := 'Angélique'; v_last_name := 'Guillaume'; v_parent := 'Mme Guillaume';
        END CASE;
        
        INSERT INTO public.profiles (id, role, full_name, email, phone, is_active)
        VALUES (student_id, 'student', v_first_name || ' ' || v_last_name, student_email, '+50937000' || LPAD((100 + i)::TEXT, 3, '0'), true)
        ON CONFLICT (id) DO NOTHING;
        
        INSERT INTO public.students (profile_id, class_id, first_name, last_name, date_of_birth, gender, parent_name, parent_phone, status)
        VALUES (student_id, class_terminale, v_first_name, v_last_name, '2006-0' || (i - 10) || '-10', CASE WHEN i % 2 = 0 THEN 'M' ELSE 'F' END, v_parent, '+50937001' || LPAD((100 + i)::TEXT, 3, '0'), 'active')
        ON CONFLICT (profile_id) DO NOTHING;
        
        RAISE NOTICE '✅ Étudiant créé: % (Terminale)', student_email;
      END IF;
    END;
  END LOOP;
  
  RAISE NOTICE '========================================';
  RAISE NOTICE '✅ CRÉATION DES COMPTES TERMINÉE !';
  RAISE NOTICE '========================================';
  
END $$;

-- =====================================================
-- VÉRIFICATION FINALE
-- =====================================================

SELECT 
  'Admins' as type,
  COUNT(*) as count
FROM public.profiles WHERE role = 'admin'
UNION ALL
SELECT 
  'Teachers',
  COUNT(*)
FROM public.profiles WHERE role = 'teacher'
UNION ALL
SELECT 
  'Students',
  COUNT(*)
FROM public.profiles WHERE role = 'student';

-- ✅ Script terminé !
