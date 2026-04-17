/* Admin Module - Greater Works Academy v2.0 */
import { supabase } from './supabase-client.js'
import { showToast, showLoader, hideLoader } from './utils.js'
import { requireAuth } from './auth.js'

export async function initAdminDashboard() {
  const profile = await requireAuth(['admin'])
  if (!profile) return
  
  // KPIs
  await loadAdminKPIs()
  // Recent activity
  await loadRecentActivity()
  // Live classes
  await loadLiveClasses()
}

// Load KPIs
async function loadAdminKPIs() {
  const { data } = await supabase.rpc('admin_kpis')
  // Render cards total students/teachers/payments due etc.
  document.querySelector('.kpi-students').textContent = data.students
  // etc...
}

// Recent admin actions
async function loadRecentActivity() {
  const { data } = await supabase
    .from('audit_logs')
    .select('*')
    .order('created_at', { ascending: false })
    .limit(10)
  // Render table
}

// Live classes overview
async function loadLiveClasses() {
  const { data } = await supabase
    .from('live_classes')
    .select('*, participants(count)')
    .eq('status', 'live')
  // Render active classes
}

// Add student stepper (4 steps)
export function initStudentStepper() {
  // Stepper logic for add student
  // Gen code GWA-2025-XXXX + auth user + profile + students record
}

// Grade batch update for teacher
export async function batchUpdateGrades(classId, subjectId, period, grades) {
  showLoader('.grade-form')
  const { error } = await supabase
    .from('grades')
    .upsert(grades)
  hideLoader('.grade-form')
  if (error) showToast(error.message, 'error')
  else showToast('Notes enregistrées', 'success')
}

export async function createHomework(classSubjectId, homeworkData) {
  const { data, error } = await supabase
    .from('homework')
    .insert(homeworkData)
    .select()
    .single()
  return { data, error }
}

lucide.createIcons()
