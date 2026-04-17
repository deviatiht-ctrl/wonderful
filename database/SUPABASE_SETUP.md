# ⚙️ Configuration Supabase - OBLIGATOIRE

## 🔥 Étape 1: Désactiver la confirmation email

Par défaut, Supabase exige que les utilisateurs confirment leur email. Pour le développement :

### Dans Supabase Dashboard :

1. **Aller à** : https://app.supabase.com
2. **Sélectionner votre projet**
3. **Cliquer sur** : ⚙️ **Settings** (en bas à gauche)
4. **Cliquer sur** : **Auth** dans le menu
5. **Descendre à** : **Email Auth**
6. **DÉCOCHER** : ✅ **Enable email confirmations**
7. **Cliquer** : **Save**

⚠️ **C'est OBLIGatoire sinon le script Python ne pourra pas connecter les users automatiquement !**

---

## 🔑 Étape 2: Activer le Service Role Key

Le script Python utilise la **SERVICE ROLE KEY** pour créer des utilisateurs.

### Vérifier que c'est activé :

1. **Aller à** : ⚙️ **Settings** → **API**
2. **Section** : **Project API keys**
3. **Vérifier** : La clé `service_role` existe
4. **Copier** : Cette clé dans votre fichier `.env`

⚠️ **NE JAMAIS utiliser cette clé dans le code frontend (HTML/JS) !**

---

## 📧 Étape 3: Configurer les templates d'email (Optionnel)

Si vous voulez activer la confirmation email plus tard :

1. **Aller à** : ⚙️ **Settings** → **Auth** → **Email Templates**
2. **Modifier** : Le template "Confirm signup"
3. **Personnaliser** : Avec le logo et les couleurs de Greater Works Academy

---

## 🔒 Étape 4: Configurer les providers d'authentification

### Email/Password (Déjà activé par défaut)

✅ Email et mot de passe sont déjà activés

### Google OAuth (Optionnel - Pour plus tard)

1. **Aller à** : ⚙️ **Settings** → **Auth** → **Providers**
2. **Cliquer sur** : **Google**
3. **Activer** : Toggle ON
4. **Configurer** : OAuth credentials depuis Google Cloud Console

---

## 🗄️ Étape 5: Vérifier que la database est prête

### Exécuter les fichiers SQL dans l'ordre :

Dans **Supabase SQL Editor** :

```
1. ✅ 01_schema.sql       - Créer les tables
2. ✅ 02_rls_policies.sql - Sécurité RLS
3. ✅ 03_functions.sql    - Fonctions
4. ✅ 04_triggers.sql     - Triggers
5. ✅ 05_seed.sql         - Données de test
```

### Vérifier que tout est créé :

```sql
-- Dans SQL Editor, exécuter :
SELECT table_name 
FROM information_schema.tables 
WHERE table_schema = 'public'
ORDER BY table_name;
```

Vous devriez voir 18 tables.

---

## 🚀 Étape 6: Créer les comptes utilisateurs

### Option A: Script Python (RECOMMANDÉ)

```bash
cd database
python create_all_users.py
```

**Le script va :**
- ✅ Créer 26 comptes dans Supabase Auth
- ✅ Créer les profiles dans la database
- ✅ Lier teachers et students
- ✅ Afficher un résumé

### Option B: Manuellement dans le Dashboard

1. **Aller à** : **Authentication** → **Users**
2. **Cliquer sur** : **Add user** → **Create new user**
3. **Remplir** : Email et mot de passe
4. **COCHER** : ✅ **Auto Confirm User** (IMPORTANT!)
5. **Créer** : Les 26 comptes un par un

---

## ✅ Étape 7: Tester la connexion

### 1. Tester avec le script Python

```bash
python create_all_users.py
```

Résultat attendu :
```
✅ Admin créé avec succès!
✅ Prof créé: Jean Baptiste
✅ Marie Pierre - 6ème Année Fondamentale
...
✅ CRÉATION TERMINÉE !
```

### 2. Tester le login sur le site

1. **Ouvrir** : http://localhost:8080/pages/login.html
2. **Sélectionner** : Un rôle (Élève/Professeur/Admin)
3. **Entrer** : 
   - Admin: `admin@gwa.ht` / `Admin@2024!`
   - Prof: `jean.baptiste@gwa.ht` / `Prof@2024!`
   - Student: `etudiant1@gwa.ht` / `Student@2024!`
4. **Cliquer** : **Se connecter**

### 3. Vérifier dans Supabase

1. **Aller à** : **Authentication** → **Users**
2. **Vous devriez voir** : 26 utilisateurs
3. **Aller à** : **Table Editor** → **profiles**
4. **Vous devriez voir** : 26 profiles avec rôles

---

## ❌ Problèmes courants

### Erreur: "Email not confirmed"

**Cause**: La confirmation email est activée

**Solution**:
1. ⚙️ Settings → Auth → Email Auth
2. DÉCOCHER "Enable email confirmations"
3. Save
4. Supprimer les users créés
5. Relancer le script Python

---

### Erreur: "Invalid API key"

**Cause**: Mauvaise clé dans .env

**Solution**:
1. ⚙️ Settings → API
2. Copier la **service_role** key (pas l'anon key!)
3. Mettre à jour le fichier `.env`
4. Relancer le script

---

### Erreur: "relation does not exist"

**Cause**: Les tables SQL ne sont pas créées

**Solution**:
1. Exécuter `01_schema.sql` dans SQL Editor
2. Puis `02_rls_policies.sql`
3. Puis `03_functions.sql`
4. Puis `04_triggers.sql`
5. Puis `05_seed.sql`
6. Enfin relancer le script Python

---

### Erreur: "duplicate key"

**Cause**: Les comptes existent déjà

**Solution**:
- C'est normal ! Le script va les ignorer
- Pour recommencer from scratch, supprimer tous les users dans Auth Dashboard

---

## 🔐 Sécurité pour la Production

⚠️ **AVANT de mettre en production :**

1. **Réactiver** la confirmation email
2. **Changer** tous les mots de passe par défaut
3. **Utiliser** des mots de passe forts
4. **Activer** 2FA (Two-Factor Authentication)
5. **NE JAMAIS** exposer la SERVICE ROLE KEY dans le frontend
6. **Configurer** les rate limits
7. **Activer** les logs d'audit

---

## 📞 Besoin d'aide ?

Si vous rencontrez des problèmes :

1. Vérifier la console dans le navigateur (F12)
2. Vérifier les logs dans Supabase Dashboard
3. Vérifier que tous les fichiers SQL ont été exécutés
4. Vérifier le fichier `.env` a les bonnes clés

---

**✅ Une fois ces étapes complétées, votre plateforme est prête !**
