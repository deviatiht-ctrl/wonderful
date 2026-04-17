"""Greater Works Academy API - FastAPI Backend"""

from fastapi import FastAPI, Depends, HTTPException, status
from fastapi.security import OAuth2PasswordBearer
from fastapi.middleware.cors import CORSMiddleware
from fastapi.encoders import jsonable_encoder
from pydantic import BaseModel
from typing import List, Optional
import supabase
from contextlib import asynccontextmanager
import os

app = FastAPI(
  title="GWA API v2.0",
  description="Backend API école Greater Works Academy",
  version="2.0.0"
)

app.add_middleware(
  CORSMiddleware,
  allow_origins=["*"],  # Update for production
  allow_credentials=True,
  allow_methods=["*"],
  allow_headers=["*"]
)

# Supabase
client = supabase.create_client(
  os.getenv("SUPABASE_URL"),
  os.getenv("SUPABASE_SERVICE_KEY")
)

oauth2_scheme = OAuth2PasswordBearer(tokenUrl="auth/login")

class UserBase(BaseModel):
  email: str
  full_name: str

class StudentCreate(BaseModel):
  first_name: str
  last_name: str
  class_id: str
  parent_phone: str

# Dependency
async def get_current_user(token: str = Depends(oauth2_scheme)):
  # Decode JWT from Supabase
  return {"user_id": "uuid-from-jwt"}

@app.get("/")
async def root():
  return {"message": "GWA API v2.0 ready"}

@app.post("/students")
async def create_student(student: StudentCreate, user = Depends(get_current_user)):
  if user.get("role") != "admin":
    raise HTTPException(status_code=403, detail="Admin only")
  
  # Generate code, create auth user, profile, student
  data = {
    "student_code": f"GWA-{2025}-{len(student.first_name)}001",
    "profile": {"role": "student", "full_name": f"{student.first_name} {student.last_name}"}
  }
  
  return {"success": True, "data": data}

@app.get("/students/me/dashboard")
async def student_dashboard(user = Depends(get_current_user)):
  # Grades avg, homework count, next class
  return {
    "courses": 12,
    "homework_pending": 3,
    "avg_grade": 14.5,
    "next_class": "Maths 16h30"
  }

if __name__ == "__main__":
  import uvicorn
  uvicorn.run(app, host="0.0.0.0", port=8000)
