#!/usr/bin/env python3
"""
create_all_users.py - Script pour créer TOUS les comptes Supabase automatiquement
Exécuter UNE SEULE FOIS après avoir configuré la database

Installation des dépendances:
pip install supabase python-dotenv

Utilisation:
python create_all_users.py
"""

import os
from supabase import create_client, Client
from dotenv import load_dotenv

# Charger les variables d'environnement
load_dotenv()

SUPABASE_URL = os.getenv("SUPABASE_URL")
SUPABASE_SERVICE_KEY = os.getenv("SUPABASE_SERVICE_ROLE_KEY")  # IMPORTANT: Utiliser la SERVICE KEY!

if not SUPABASE_URL or not SUPABASE_SERVICE_KEY:
    print("❌ Erreur: SUPABASE_URL et SUPABASE_SERVICE_ROLE_KEY requis dans .env")
    print("💡 Créez un fichier .env avec:")
    print("   SUPABASE_URL=https://votre-projet.supabase.co")
    print("   SUPABASE_SERVICE_ROLE_KEY=votre-service-role-key")
    exit(1)

# Initialiser le client Supabase avec la SERVICE KEY (admin)
supabase: Client = create_client(SUPABASE_URL, SUPABASE_SERVICE_KEY)

# ==========================================
# DÉFINITION DE TOUS LES COMPTES
# ==========================================

ADMIN_ACCOUNTS = [
    {
        "email": "admin@gwa.ht",
        "password": "Admin@2024!",
        "full_name": "Administrateur Principal",
        "phone": "+50937000001"
    }
]

TEACHER_ACCOUNTS = [
    {
        "email": "jean.baptiste@gwa.ht",
        "password": "Prof@2024!",
        "first_name": "Jean",
        "last_name": "Baptiste",
        "full_name": "Jean Baptiste",
        "phone": "+50937000002",
        "specializations": ["Mathématiques", "Physique-Chimie"],
        "qualification": "Licence en Mathématiques",
        "hire_date": "2020-09-01"
    },
    {
        "email": "marie.louis@gwa.ht",
        "password": "Prof@2024!",
        "first_name": "Marie",
        "last_name": "Louis",
        "full_name": "Marie Louis",
        "phone": "+50937000003",
        "specializations": ["Français", "Philosophie"],
        "qualification": "Master en Lettres Modernes",
        "hire_date": "2019-09-01"
    },
    {
        "email": "pierre.dubois@gwa.ht",
        "password": "Prof@2024!",
        "first_name": "Pierre",
        "last_name": "Dubois",
        "full_name": "Pierre Dubois",
        "phone": "+50937000004",
        "specializations": ["Sciences Naturelles", "Histoire-Géographie"],
        "qualification": "Doctorat en Biologie",
        "hire_date": "2021-09-01"
    },
    {
        "email": "sophie.michel@gwa.ht",
        "password": "Prof@2024!",
        "first_name": "Sophie",
        "last_name": "Michel",
        "full_name": "Sophie Michel",
        "phone": "+50937000005",
        "specializations": ["Anglais", "Informatique"],
        "qualification": "Master en Linguistique",
        "hire_date": "2022-09-01"
    },
    {
        "email": "jacques.robert@gwa.ht",
        "password": "Prof@2024!",
        "first_name": "Jacques",
        "last_name": "Robert",
        "full_name": "Jacques Robert",
        "phone": "+50937000006",
        "specializations": ["Éducation Artistique", "Éducation Physique"],
        "qualification": "Licence en Arts",
        "hire_date": "2023-09-01"
    }
]

STUDENT_ACCOUNTS = [
    # 6ème Année (5 étudiants)
    {"email": "etudiant1@gwa.ht", "first_name": "Marie", "last_name": "Pierre", "class": "6ème Année Fondamentale", "dob": "2012-05-15", "gender": "F", "parent": "Mme Pierre"},
    {"email": "etudiant2@gwa.ht", "first_name": "Jean", "last_name": "Baptiste", "class": "6ème Année Fondamentale", "dob": "2012-08-20", "gender": "M", "parent": "M. Baptiste"},
    {"email": "etudiant3@gwa.ht", "first_name": "Sophie", "last_name": "Louis", "class": "6ème Année Fondamentale", "dob": "2012-03-10", "gender": "F", "parent": "Mme Louis"},
    {"email": "etudiant4@gwa.ht", "first_name": "Pierre", "last_name": "Dubois", "class": "6ème Année Fondamentale", "dob": "2012-11-05", "gender": "M", "parent": "M. Dubois"},
    {"email": "etudiant5@gwa.ht", "first_name": "Marie", "last_name": "Joseph", "class": "6ème Année Fondamentale", "dob": "2012-07-22", "gender": "F", "parent": "Mme Joseph"},
    
    # 9ème Année (5 étudiants)
    {"email": "etudiant6@gwa.ht", "first_name": "Jacques", "last_name": "Michel", "class": "9ème Année Fondamentale", "dob": "2009-01-18", "gender": "M", "parent": "M. Michel"},
    {"email": "etudiant7@gwa.ht", "first_name": "Isabelle", "last_name": "François", "class": "9ème Année Fondamentale", "dob": "2009-04-25", "gender": "F", "parent": "Mme François"},
    {"email": "etudiant8@gwa.ht", "first_name": "Antoine", "last_name": "Bernard", "class": "9ème Année Fondamentale", "dob": "2009-09-12", "gender": "M", "parent": "M. Bernard"},
    {"email": "etudiant9@gwa.ht", "first_name": "Catherine", "last_name": "Thomas", "class": "9ème Année Fondamentale", "dob": "2009-06-30", "gender": "F", "parent": "Mme Thomas"},
    {"email": "etudiant10@gwa.ht", "first_name": "Philippe", "last_name": "Alexandre", "class": "9ème Année Fondamentale", "dob": "2009-12-08", "gender": "M", "parent": "M. Alexandre"},
    
    # Terminale D (10 étudiants)
    {"email": "etudiant11@gwa.ht", "first_name": "Gabriel", "last_name": "Saint-Juste", "class": "Terminale D", "dob": "2006-02-14", "gender": "M", "parent": "M. Saint-Juste"},
    {"email": "etudiant12@gwa.ht", "first_name": "Nathalie", "last_name": "Desrosiers", "class": "Terminale D", "dob": "2006-05-20", "gender": "F", "parent": "Mme Desrosiers"},
    {"email": "etudiant13@gwa.ht", "first_name": "Emmanuel", "last_name": "Charles", "class": "Terminale D", "dob": "2006-08-10", "gender": "M", "parent": "M. Charles"},
    {"email": "etudiant14@gwa.ht", "first_name": "Françoise", "last_name": "Lamothe", "class": "Terminale D", "dob": "2006-11-25", "gender": "F", "parent": "Mme Lamothe"},
    {"email": "etudiant15@gwa.ht", "first_name": "Daniel", "last_name": "Dorcély", "class": "Terminale D", "dob": "2006-03-18", "gender": "M", "parent": "M. Dorcély"},
    {"email": "etudiant16@gwa.ht", "first_name": "Patricia", "last_name": "Étienne", "class": "Terminale D", "dob": "2006-07-22", "gender": "F", "parent": "Mme Étienne"},
    {"email": "etudiant17@gwa.ht", "first_name": "Ricardo", "last_name": "Augustin", "class": "Terminale D", "dob": "2006-09-30", "gender": "M", "parent": "M. Augustin"},
    {"email": "etudiant18@gwa.ht", "first_name": "Monique", "last_name": "Raymond", "class": "Terminale D", "dob": "2006-12-05", "gender": "F", "parent": "Mme Raymond"},
    {"email": "etudiant19@gwa.ht", "first_name": "Christophe", "last_name": "Simon", "class": "Terminale D", "dob": "2006-04-15", "gender": "M", "parent": "M. Simon"},
    {"email": "etudiant20@gwa.ht", "first_name": "Angélique", "last_name": "Guillaume", "class": "Terminale D", "dob": "2006-10-28", "gender": "F", "parent": "Mme Guillaume"},
]

# ==========================================
# FONCTIONS DE CRÉATION
# ==========================================

def get_class_id(class_name):
    """Récupérer l'ID d'une classe par son nom"""
    try:
        response = supabase.table("classes").select("id").eq("name", class_name).limit(1).execute()
        if response.data:
            return response.data[0]["id"]
        return None
    except Exception as e:
        print(f"   ⚠️  Erreur récupération classe {class_name}: {e}")
        return None

def create_auth_user(email, password):
    """Créer un utilisateur dans Supabase Auth"""
    try:
        user = supabase.auth.admin.create_user({
            "email": email,
            "password": password,
            "email_confirm": True  # Auto-confirmer l'email
        })
        return user.user.id
    except Exception as e:
        if "already been registered" in str(e):
            print(f"   ⏭️  User déjà existe: {email}")
            # Récupérer l'ID existant
            try:
                users = supabase.auth.admin.list_users()
                for u in users.users:
                    if u.email == email:
                        return u.id
            except:
                pass
            return None
        else:
            print(f"   ❌ Erreur création user {email}: {e}")
            return None

def create_profile(user_id, role, full_name, email, phone):
    """Créer un profile"""
    try:
        supabase.table("profiles").upsert({
            "id": user_id,
            "role": role,
            "full_name": full_name,
            "email": email,
            "phone": phone,
            "is_active": True
        }).execute()
        return True
    except Exception as e:
        print(f"   ❌ Erreur profile {email}: {e}")
        return False

def create_teacher(profile_id, first_name, last_name, specializations, qualification, hire_date):
    """Créer un teacher"""
    try:
        supabase.table("teachers").upsert({
            "profile_id": profile_id,
            "first_name": first_name,
            "last_name": last_name,
            "specializations": specializations,
            "qualification": qualification,
            "hire_date": hire_date,
            "is_active": True
        }).execute()
        return True
    except Exception as e:
        print(f"   ❌ Erreur teacher {profile_id}: {e}")
        return False

def create_student(profile_id, class_id, first_name, last_name, dob, gender, parent_name, parent_phone):
    """Créer un student"""
    try:
        supabase.table("students").upsert({
            "profile_id": profile_id,
            "class_id": class_id,
            "first_name": first_name,
            "last_name": last_name,
            "date_of_birth": dob,
            "gender": gender,
            "parent_name": parent_name,
            "parent_phone": parent_phone,
            "status": "active"
        }).execute()
        return True
    except Exception as e:
        print(f"   ❌ Erreur student {profile_id}: {e}")
        return False

# ==========================================
# SCRIPT PRINCIPAL
# ==========================================

def main():
    print("=" * 60)
    print("🎓 GREATER WORKS ACADEMY - CRÉATION DES COMPTES")
    print("=" * 60)
    print()
    
    # 1. CRÉER ADMIN
    print("👨‍💼 CRÉATION DE L'ADMINISTRATEUR...")
    for admin in ADMIN_ACCOUNTS:
        print(f"   📧 {admin['email']}")
        user_id = create_auth_user(admin["email"], admin["password"])
        if user_id:
            if create_profile(user_id, "admin", admin["full_name"], admin["email"], admin["phone"]):
                print(f"   ✅ Admin créé avec succès!")
    print()
    
    # 2. CRÉER PROFESSEURS
    print("👨‍🏫 CRÉATION DES PROFESSEURS...")
    for teacher in TEACHER_ACCOUNTS:
        print(f"   📧 {teacher['email']}")
        user_id = create_auth_user(teacher["email"], teacher["password"])
        if user_id:
            if create_profile(user_id, "teacher", teacher["full_name"], teacher["email"], teacher["phone"]):
                if create_teacher(
                    user_id, 
                    teacher["first_name"], 
                    teacher["last_name"],
                    teacher["specializations"],
                    teacher["qualification"],
                    teacher["hire_date"]
                ):
                    print(f"   ✅ Prof créé: {teacher['first_name']} {teacher['last_name']}")
    print()
    
    # 3. CRÉER ÉTUDIANTS
    print("🎓 CRÉATION DES ÉTUDIANTS...")
    students_created = 0
    for student in STUDENT_ACCOUNTS:
        email = student["email"]
        password = "Student@2024!"
        
        print(f"   📧 {email} ({student['class']})")
        
        # Créer Auth User
        user_id = create_auth_user(email, password)
        if not user_id:
            continue
        
        # Créer Profile
        if not create_profile(user_id, "student", f"{student['first_name']} {student['last_name']}", email, f"+50937000{students_created:03d}"):
            continue
        
        # Récupérer class_id
        class_id = get_class_id(student["class"])
        if not class_id:
            print(f"   ⚠️  Classe non trouvée: {student['class']}")
            continue
        
        # Créer Student
        if create_student(
            user_id,
            class_id,
            student["first_name"],
            student["last_name"],
            student["dob"],
            student["gender"],
            student["parent"],
            f"+50937001{students_created:03d}"
        ):
            students_created += 1
            print(f"   ✅ {student['first_name']} {student['last_name']} - {student['class']}")
    print()
    
    # 4. RÉSUMÉ
    print("=" * 60)
    print("✅ CRÉATION TERMINÉE !")
    print("=" * 60)
    print(f"   👨‍💼 Admins: {len(ADMIN_ACCOUNTS)}")
    print(f"   👨‍🏫 Professeurs: {len(TEACHER_ACCOUNTS)}")
    print(f"   🎓 Étudiants: {students_created}/{len(STUDENT_ACCOUNTS)}")
    print()
    print("🔐 IDENTIFIANTS:")
    print("   Admin: admin@gwa.ht / Admin@2024!")
    print("   Profs: jean.baptiste@gwa.ht / Prof@2024! (etc.)")
    print("   Students: etudiant1@gwa.ht / Student@2024! (etc.)")
    print()
    print("🌐 TESTER LE LOGIN:")
    print("   http://localhost:8080/pages/login.html")
    print("=" * 60)

if __name__ == "__main__":
    main()
