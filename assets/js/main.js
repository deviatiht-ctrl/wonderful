/* Main Init - Greater Works Academy v2.0 */
import { initLanguage } from './i18n.js'
import { initNavbar } from './navbar.js'
import './utils.js' // Side effects (toast, etc.)

document.addEventListener('DOMContentLoaded', async () => {
  // Lucide icons
  lucide.createIcons()
  
  // Language
  initLanguage()
  
  // Navbar
  initNavbar()
  
  // Page load animation
  document.body.classList.add('page-load')
  requestAnimationFrame(() => document.body.classList.add('animate'))
  
  // Scroll reveal
  initScrollReveal()
  
  // Public page guard (no auth required)
  if (window.location.pathname === '/index.html' || window.location.pathname === '/') {
    initPublicPage()
  }
})

function initScrollReveal() {
  const observer = new IntersectionObserver((entries) => {
    entries.forEach(entry => {
      if (entry.isIntersecting) {
        entry.target.classList.add('visible')
        observer.unobserve(entry.target)
      }
    })
  }, { threshold: 0.1 })
  
  document.querySelectorAll('.scroll-reveal, [data-reveal]').forEach(el => {
    observer.observe(el)
  })
}

async function initPublicPage() {
  // Hero title animation
  const heroTitle = document.querySelector('.hero-title')
  if (heroTitle) {
    heroTitle.classList.add('animate')
  }
  
  // Stats counter (placeholder - replace with real data)
  initStatsCounters()
  
  // Load recent news from Supabase
  await loadPublicAnnouncements()
}

async function initStatsCounters() {
  // Animate stats on scroll (demo numbers)
  const stats = document.querySelectorAll('.stats-number')
  const observer = new IntersectionObserver((entries) => {
    entries.forEach(entry => {
      if (entry.isIntersecting) {
        const target = parseInt(entry.target.dataset.target)
        let current = 0
        const increment = target / 100
        const timer = setInterval(() => {
          current += increment
          entry.target.textContent = Math.floor(current) + (entry.target.dataset.suffix || '')
          if (current >= target) {
            entry.target.textContent = target + (entry.target.dataset.suffix || '')
            clearInterval(timer)
          }
        }, 20)
        observer.unobserve(entry.target)
      }
    })
  })
  
  stats.forEach(stat => observer.observe(stat))
}

async function loadPublicAnnouncements() {
  try {
    // Import supabase dynamically for public pages
    const { supabase } = await import('./supabase-client.js')
    
    const { data, error } = await supabase
      .from('announcements')
      .select('title, content, created_at')
      .eq('visibility', 'public')
      .eq('is_published', true)
      .order('created_at', { ascending: false })
      .limit(3)
    
    if (error) {
      console.warn('Public announcements unavailable:', error)
      // Load static demo
      renderDemoNews()
      return
    }
    
    renderNews(data)
  } catch (e) {
    renderDemoNews()
  }
}

function renderDemoNews() {
  const newsContainer = document.querySelector('.news-container')
  if (!newsContainer) return
  
  newsContainer.innerHTML = `
    <div class="card">
      <h4>Nouvelle inscription ouverte</h4>
      <p>Les inscriptions pour l'année 2025-2026 sont ouvertes pour tous les niveaux.</p>
    </div>
    <div class="card">
      <h4>Réunion parents-professeurs</h4>
      <p>Réunion trimestrielle prévue le 15 novembre à 17h au campus.</p>
    </div>
    <div class="card">
      <h4>Plateforme mise à jour</h4>
      <p>Nouvelles fonctionnalités pour les devoirs et les notes en ligne.</p>
    </div>
  `
  lucide.createIcons()
}

function renderNews(announcements) {
  const container = document.querySelector('.news-container')
  if (!container) return
  
  container.innerHTML = announcements.map(ann => `
    <div class="card">
      <h4>${ann.title}</h4>
      <p>${ann.content?.substring(0,100)}...</p>
      <small>${formatDate(ann.created_at)}</small>
    </div>
  `).join('')
  lucide.createIcons()
}

// Global error handler
window.addEventListener('error', (e) => {
  showToast('Erreur: ' + e.message, 'error')
})
