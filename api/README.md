# GWA FastAPI

## Run
1. Copy `.env.example` to `.env` and fill Supabase keys.
2. Install deps: `pip install -r requirements.txt`
3. Start: `uvicorn main:app --reload --port 8000`

## Auth
- `/auth/login` uses Supabase auth
- `/auth/create-user` requires admin JWT with role=admin

All protected routes require `Authorization: Bearer <jwt>`

