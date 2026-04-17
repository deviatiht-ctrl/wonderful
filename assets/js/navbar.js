/* Navbar Module - Greater Works Academy v2.0 */
import { setLanguage } from './i18n.js'
import { showToast } from './utils.js'

export function initNavbar() {
  const navbar = document.querySelector('.navbar')
  if (!navbar) return
  
  // Scroll effect
  let scrolled = false
  window.addEventListener('scroll', () => {
    const isScrolled = window.scrollY > 50
    navbar.classList.toggle('scrolled', isScrolled)
  })
  
  // Language switcher
  initLangSwitcher()
  
  // Mobile nav (if present)
  initMobileNav()
}

function initLangSwitcher() {
  const langBtns = document.querySelectorAll('.lang-btn')
  langBtns.forEach(btn => {
    btn.addEventListener('click', () => {
      const lang = btn.dataset.lang
      setLanguage(lang)
    })
  })
}

function initMobileNav() {
  const bottomNavItems = document.querySelectorAll('.bottom-nav-item')
  bottomNavItems.forEach(item => {
    item.addEventListener('click', () => {
      bottomNavItems.forEach(i => i.classList.remove('active'))
      item.classList.add('active')
    })
  })
}

// Navbar search (placeholder)
document.addEventListener('DOMContentLoaded', () => {
  const searchInput = document.querySelector('.navbar-search')
  if (searchInput) {
    searchInput.addEventListener('input', debounce((e) => {
      // Search logic here
    }, 300))
  }
})
