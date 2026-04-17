/* Auth Module - Greater Works Academy v2.0 */
import { createClient } from 'https://cdn.jsdelivr.net/npm/@supabase/supabase-js@2/+esm'
import { SUPABASE_URL, SUPABASE_ANON_KEY, supabase } from './supabase-client.js'
import { showToast } from './utils.js'

const client = createClient(SUPABASE_URL, SUPABASE_ANON_KEY)

// Current user profile with role
async function getCurrentProfile() {
  const { data: { user } } = await client.auth.getUser()
  if (!user) return null
  
  const { data, error } = await client
    .from('profiles')
    .select('*, students (*), teachers (*)') // Join dependent tables
    .eq('id', user.id)
    .single()
  
  if (error) {
    showToast('Erreur chargement profil: ' + error.message, 'error')
    return null
  }
  
  return data
}

// Login standard email/password
async function signIn(email, password) {
  showLoader('.login-form')
  const { data, error } = await client.auth.signInWithPassword({
    email,
    password
  })
  
  hideLoader('.login-form')
  
  if (error) {
    showToast('Login échoué: ' + error.message, 'error')
    return null
  }
  
  showToast('Connexion réussie !', 'success')
  return data.user
}

// Student login with access code
async function signInStudent(code, password) {
  const email = `${code.toUpperCase()}@gwa.ht`
  return signIn(email, password)
}

// Logout
async function signOut() {
  const { error } = await client.auth.signOut()
  if (error) {
    showToast('Erreur déconnexion: ' + error.message, 'error')
  } else {
    showToast('Déconnecté avec succès', 'success')
    window.location.href = '/index.html'
  }
}

// Auth guard - protect pages by role
async function requireAuth(allowedRoles) {
  const { data: { session } } = await client.auth.getSession()
  if (!session) {
    window.location.href = '/login.html'
    return false
  }
  
  const profile = await getCurrentProfile()
  if (!profile || !allowedRoles.includes(profile.role)) {
    window.location.href = '/login.html?error=access_denied'
    return false
  }
  
  return profile
}

// Redirect by role after login
async function redirectByRole() {
  const profile = await getCurrentProfile()
  if (!profile) return
  
  switch (profile.role) {
    case 'student':
      window.location.href = '/student/dashboard.html'
      break
    case 'teacher':
      window.location.href = '/teacher/dashboard.html'
      break
    case 'admin':
      window.location.href = '/admin/dashboard.html'
      break
    default:
      window.location.href = '/index.html'
  }
}

// Session guard listener (realtime)
client.auth.onAuthStateChange(async (event, session) => {
  if (event === 'SIGNED_OUT') {
    window.location.href = '/index.html'
  }
  if (event === 'SIGNED_IN') {
    await redirectByRole()
  }
})

// Auto-init current session
document.addEventListener('DOMContentLoaded', async () => {
  const { data: { session } } = await client.auth.getSession()
  if (session && window.location.pathname.includes('/dashboard')) {
    await redirectByRole()
  }
})

export { signIn, signInStudent, signOut, getCurrentProfile, requireAuth, redirectByRole }
