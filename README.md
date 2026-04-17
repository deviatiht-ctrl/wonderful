# Greater Works Academy Platform

Modern 2026 minimalist premium web + admin + mobile + API + database schema.

## Structure
- `index.html` public home
- `pages/` other public pages
- `admin/` admin panel
- `student/` student panel
- `teacher/` teacher panel
- `styles/` CSS + design system
- `src/js/` UI + auth scripts
- `api/` FastAPI backend
- `database/` Supabase SQL schema
- `mobile-app/` Flutter app

## Notes
- Admin creates student/teacher accounts in Supabase; students/teachers do not self-register.
- Replace demo credentials in `src/js/auth.js` with real auth integration when wiring to API.

## Delivery Phases
1. Phase 1: Setup Supabase project with the defined schema.
2. Phase 2: Build the Web Frontend (Next.js) focusing on the Immersive Home and Bilingual features.
3. Phase 3: Implement the Admin, Teacher, and Student portals with role-based access control.
4. Phase 4: Develop the FastAPI wrapper for mobile-specific logic.
5. Phase 5: Build the Flutter App using the same API/Database endpoints.
6. Phase 6: Polish UI with Lucide Icons and ensure 2026 design aesthetics.

