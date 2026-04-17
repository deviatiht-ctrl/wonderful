# 🚀 Créer Tous les Comptes en UNE SEULE COMMANDE

## 📋 Méthode 1: Script Python (RECOMMANDÉ - Automatique)

### Étape 1: Installer les dépendances

```bash
cd database
pip install supabase python-dotenv
```

### Étape 2: Configurer le fichier .env

```bash
# Copier le fichier exemple
cp .env.example .env

# Éditer .env et ajouter vos clés Supabase
```

**Où trouver vos clés Supabase :**
1. Aller sur https://app.supabase.com
2. Sélectionner votre projet
3. Aller dans **Settings** (⚙️) → **API**
4. Copier :
   - **Project URL** → `SUPABASE_URL`
   - **service_role key** (secret!) → `SUPABASE_SERVICE_ROLE_KEY`

### Étape 3: Exécuter le script

```bash
python create_all_users.py
```

**✨ C'est tout ! Le script va créer automatiquement :**
- ✅ 1 compte Admin
- ✅ 5 comptes Professeurs
- ✅ 20 comptes Étudiants
- ✅ Tous les profiles dans la base de données
- ✅ Tous les teachers et students liés

### Résultat attendu :

```
============================================================
🎓 GREATER WORKS ACADEMY - CRÉATION DES COMPTES
============================================================

👨‍💼 CRÉATION DE L'ADMINISTRATEUR...
   📧 admin@gwa.ht
   ✅ Admin créé avec succès!

👨‍🏫 CRÉATION DES PROFESSEURS...
   📧 jean.baptiste@gwa.ht
   ✅ Prof créé: Jean Baptiste
   📧 marie.louis@gwa.ht
   ✅ Prof créé: Marie Louis
   ... (5 profs au total)

🎓 CRÉATION DES ÉTUDIANTS...
   📧 etudiant1@gwa.ht (6ème Année Fondamentale)
   ✅ Marie Pierre - 6ème Année Fondamentale
   ... (20 étudiants au total)

============================================================
✅ CRÉATION TERMINÉE !
============================================================
   👨‍💼 Admins: 1
   👨‍🏫 Professeurs: 5
   🎓 Étudiants: 20/20
```

---

## 📋 Méthode 2: SQL (Semi-automatique)

Si vous ne voulez pas utiliser Python, vous pouvez utiliser le fichier SQL :

### Étape 1: Créer les users dans Supabase Dashboard

Aller sur **Authentication** → **Users** → **Add user** et créer manuellement les 26 users.

### Étape 2: Exécuter le script SQL

```sql
-- Dans Supabase SQL Editor, exécuter :
06_create_all_accounts.sql
```

Ce script va automatiquement :
- ✅ Lier les users Auth aux profiles
- ✅ Créer les teachers avec spécialisations
- ✅ Créer les students avec classes
- ✅ Afficher un résumé

---

## 🔐 Identifiants après création

### Admin
- **Email:** admin@gwa.ht
- **Mot de passe:** Admin@2024!

### Professeurs (5)
- **Emails:** jean.baptiste@gwa.ht, marie.louis@gwa.ht, etc.
- **Mot de passe:** Prof@2024! (pour tous)

### Étudiants (20)
- **Emails:** etudiant1@gwa.ht à etudiant20@gwa.ht
- **Mot de passe:** Student@2024! (pour tous)

---

## 🧪 Tester le login

Après création des comptes :

1. Ouvrir : http://localhost:8080/pages/login.html
2. Sélectionner un rôle (Élève/Professeur/Admin)
3. Entrer l'email et mot de passe
4. Cliquer "Se connecter"

---

## ❌ Problèmes courants

### Erreur: "SUPABASE_SERVICE_ROLE_KEY requis"
**Solution:** Créer le fichier `.env` avec la SERVICE ROLE KEY (pas l'anon key!)

### Erreur: "relation 'profiles' does not exist"
**Solution:** Exécuter `01_schema.sql` d'abord

### Erreur: "duplicate key value violates unique constraint"
**Solution:** Les comptes existent déjà, c'est normal! Le script les ignorera.

### Erreur: "Classe non trouvée"
**Solution:** Exécuter `05_seed.sql` d'abord pour créer les classes

---

## 🗑️ Tout supprimer et recommencer

Si vous voulez recommencer from scratch :

```sql
-- Dans Supabase SQL Editor :

-- Supprimer tous les users Auth (via Dashboard)
-- Supprimer les données
DELETE FROM public.students;
DELETE FROM public.teachers;
DELETE FROM public.profiles;

-- Puis relancer le script
```

---

**🎉 Une fois les comptes créés, votre plateforme est prête !**
