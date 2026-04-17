# 🔐 Comptes de Test - Greater Works Academy

## 📋 Instructions

1. **Créer ces comptes dans Supabase Dashboard** → Authentication → Users → Add User
2. **Utiliser les emails et mots de passe ci-dessous**
3. **Après création, copier les UUID** pour les insérer dans la base de données

---

## 👨‍💼 ADMINISTRATEUR (1 compte)

| Email | Mot de passe | Rôle | UUID (à copier) |
|-------|-------------|------|----------------|
| `admin@gwa.ht` | `Admin@2024!` | admin | `_______________________________` |

**Permissions complètes :**
- ✅ Gestion des étudiants, professeurs, classes
- ✅ Configuration système
- ✅ Accès financier
- ✅ Toutes les données

---

## 👨‍🏫 PROFESSEURS (5 comptes)

| Email | Mot de passe | Rôle | Spécialités | UUID (à copier) |
|-------|-------------|------|------------|----------------|
| `jean.baptiste@gwa.ht` | `Prof@2024!` | teacher | Mathématiques, Physique-Chimie | `_______________________________` |
| `marie.louis@gwa.ht` | `Prof@2024!` | teacher | Français, Philosophie | `_______________________________` |
| `pierre.dubois@gwa.ht` | `Prof@2024!` | teacher | Sciences Naturelles, Histoire-Géo | `_______________________________` |
| `sophie.michel@gwa.ht` | `Prof@2024!` | teacher | Anglais, Informatique | `_______________________________` |
| `jacques.robert@gwa.ht` | `Prof@2024!` | teacher | Éducation Artistique, Éducation Physique | `_______________________________` |

**Permissions :**
- ✅ Voir ses classes assignées
- ✅ Créer/modifier cours et devoirs
- ✅ Noter les étudiants de ses classes
- ✅ Gérer les présences

---

## 🎓 ÉTUDIANTS (20 comptes)

### 6ème Année Fondamentale (5 étudiants)

| Email | Mot de passe | Prénom | Nom | Code Étudiant |
|-------|-------------|--------|-----|---------------|
| `etudiant1@gwa.ht` | `Student@2024!` | Marie | Pierre | GWA-2025-0001 |
| `etudiant2@gwa.ht` | `Student@2024!` | Jean | Baptiste | GWA-2025-0002 |
| `etudiant3@gwa.ht` | `Student@2024!` | Sophie | Louis | GWA-2025-0003 |
| `etudiant4@gwa.ht` | `Student@2024!` | Pierre | Dubois | GWA-2025-0004 |
| `etudiant5@gwa.ht` | `Student@2024!` | Marie | Joseph | GWA-2025-0005 |

### 9ème Année Fondamentale (5 étudiants)

| Email | Mot de passe | Prénom | Nom | Code Étudiant |
|-------|-------------|--------|-----|---------------|
| `etudiant6@gwa.ht` | `Student@2024!` | Jacques | Michel | GWA-2025-0006 |
| `etudiant7@gwa.ht` | `Student@2024!` | Isabelle | François | GWA-2025-0007 |
| `etudiant8@gwa.ht` | `Student@2024!` | Antoine | Bernard | GWA-2025-0008 |
| `etudiant9@gwa.ht` | `Student@2024!` | Catherine | Thomas | GWA-2025-0009 |
| `etudiant10@gwa.ht` | `Student@2024!` | Philippe | Alexandre | GWA-2025-0010 |

### Terminale D (10 étudiants)

| Email | Mot de passe | Prénom | Nom | Code Étudiant |
|-------|-------------|--------|-----|---------------|
| `etudiant11@gwa.ht` | `Student@2024!` | Gabriel | Saint-Juste | GWA-2025-0011 |
| `etudiant12@gwa.ht` | `Student@2024!` | Nathalie | Desrosiers | GWA-2025-0012 |
| `etudiant13@gwa.ht` | `Student@2024!` | Emmanuel | Charles | GWA-2025-0013 |
| `etudiant14@gwa.ht` | `Student@2024!` | Françoise | Lamothe | GWA-2025-0014 |
| `etudiant15@gwa.ht` | `Student@2024!` | Daniel | Dorcély | GWA-2025-0015 |
| `etudiant16@gwa.ht` | `Student@2024!` | Patricia | Étienne | GWA-2025-0016 |
| `etudiant17@gwa.ht` | `Student@2024!` | Ricardo | Augustin | GWA-2025-0017 |
| `etudiant18@gwa.ht` | `Student@2024!` | Monique | Raymond | GWA-2025-0018 |
| `etudiant19@gwa.ht` | `Student@2024!` | Christophe | Simon | GWA-2025-0019 |
| `etudiant20@gwa.ht` | `Student@2024!` | Angélique | Guillaume | GWA-2025-0020 |

**Permissions :**
- ✅ Voir ses cours et devoirs
- ✅ Soumettre des devoirs
- ✅ Voir ses notes
- ✅ Voir son emploi du temps
- ✅ Voir ses présences

---

## 🔧 Étapes de Configuration

### Étape 1 : Créer les comptes dans Supabase

1. Aller sur https://app.supabase.com
2. Sélectionner votre projet
3. Cliquer sur **Authentication** → **Users**
4. Cliquer sur **Add user** → **Create new user**
5. Pour chaque compte :
   - Email : `admin@gwa.ht` (ou autre)
   - Password : `Admin@2024!` (ou autre)
   - Auto Confirm User : ✅ **Cocher cette case**
   - Cliquer **Create user**

### Étape 2 : Récupérer les UUID

Après création de chaque compte, copier l'UUID affiché dans la liste des utilisateurs.

### Étape 3 : Insérer dans la base de données

Exécuter ces requêtes SQL dans Supabase SQL Editor :

```sql
-- ADMIN
INSERT INTO public.profiles (id, role, full_name, email, phone, is_active) VALUES
  ('UUID-ADMIN-ICI', 'admin', 'Administrateur Principal', 'admin@gwa.ht', '+50937000001', true);

-- PROFESSEURS
INSERT INTO public.profiles (id, role, full_name, email, phone, is_active) VALUES
  ('UUID-JEAN-ICI', 'teacher', 'Jean Baptiste', 'jean.baptiste@gwa.ht', '+50937000002', true),
  ('UUID-MARIE-ICI', 'teacher', 'Marie Louis', 'marie.louis@gwa.ht', '+50937000003', true),
  ('UUID-PIERRE-ICI', 'teacher', 'Pierre Dubois', 'pierre.dubois@gwa.ht', '+50937000004', true),
  ('UUID-SOPHIE-ICI', 'teacher', 'Sophie Michel', 'sophie.michel@gwa.ht', '+50937000005', true),
  ('UUID-JACQUES-ICI', 'teacher', 'Jacques Robert', 'jacques.robert@gwa.ht', '+50937000006', true);

INSERT INTO public.teachers (profile_id, first_name, last_name, specializations, qualification, hire_date, is_active) VALUES
  ('UUID-JEAN-ICI', 'Jean', 'Baptiste', ARRAY['Mathématiques', 'Physique-Chimie'], 'Licence en Mathématiques', '2020-09-01', true),
  ('UUID-MARIE-ICI', 'Marie', 'Louis', ARRAY['Français', 'Philosophie'], 'Master en Lettres Modernes', '2019-09-01', true),
  ('UUID-PIERRE-ICI', 'Pierre', 'Dubois', ARRAY['Sciences Naturelles', 'Histoire-Géographie'], 'Doctorat en Biologie', '2021-09-01', true),
  ('UUID-SOPHIE-ICI', 'Sophie', 'Michel', ARRAY['Anglais', 'Informatique'], 'Master en Linguistique', '2022-09-01', true),
  ('UUID-JACQUES-ICI', 'Jacques', 'Robert', ARRAY['Éducation Artistique', 'Éducation Physique'], 'Licence en Arts', '2023-09-01', true);

-- ÉTUDIANTS (exemple pour 6ème - répéter pour tous)
INSERT INTO public.profiles (id, role, full_name, email, phone, is_active) VALUES
  ('UUID-ETU1-ICI', 'student', 'Marie Pierre', 'etudiant1@gwa.ht', '+50937000101', true),
  ('UUID-ETU2-ICI', 'student', 'Jean Baptiste', 'etudiant2@gwa.ht', '+50937000102', true)
  -- ... continuer pour tous les étudiants

INSERT INTO public.students (profile_id, class_id, first_name, last_name, date_of_birth, gender, parent_name, parent_phone, status) VALUES
  ('UUID-ETU1-ICI', (SELECT id FROM public.classes WHERE name = '6ème Année Fondamentale' LIMIT 1), 'Marie', 'Pierre', '2012-05-15', 'F', 'Mme Pierre', '+50937001001', 'active'),
  ('UUID-ETU2-ICI', (SELECT id FROM public.classes WHERE name = '6ème Année Fondamentale' LIMIT 1), 'Jean', 'Baptiste', '2012-08-20', 'M', 'M. Baptiste', '+50937001002', 'active')
  -- ... continuer pour tous les étudiants
```

---

## 🎯 Accès Rapide aux Dashboards

Après configuration, accéder aux dashboards :

- **Admin** : `http://localhost:8080/admin/dashboard.html`
- **Professeur** : `http://localhost:8080/teacher/dashboard.html`
- **Étudiant** : `http://localhost:8080/student/dashboard.html`
- **Login** : `http://localhost:8080/pages/login.html`

---

## 📝 Notes Importantes

⚠️ **Sécurité :**
- Ces mots de passe sont UNIQUEMENT pour le développement/test
- **JAMAIS** utiliser ces mots de passe en production
- Changer tous les mots de passe avant la mise en production

🔄 **Reset :**
- Pour recommencer, supprimer tous les utilisateurs dans Supabase Auth
- Supprimer les données des tables
- Réexécuter les fichiers SQL dans l'ordre

📧 **Emails réels :**
- Les emails ne fonctionnent pas vraiment (pas de serveur mail configuré)
- Utiliser uniquement pour le login sur la plateforme

---

## ✅ Checklist de Configuration

- [ ] Créer 1 compte admin dans Supabase Auth
- [ ] Créer 5 comptes professeurs dans Supabase Auth
- [ ] Créer 20 comptes étudiants dans Supabase Auth
- [ ] Copier tous les UUID
- [ ] Insérer profiles pour admin
- [ ] Insérer profiles + teachers pour professeurs
- [ ] Insérer profiles + students pour étudiants
- [ ] Tester le login avec chaque type de compte
- [ ] Vérifier les permissions RLS

---

**🎉 Une fois tout configuré, votre plateforme sera prête pour les tests !**
