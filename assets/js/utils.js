/* Utils - Greater Works Academy v2.0 */

let toastTimeout

// Toast notifications
export function showToast(message, type = 'success') {
  // Remove existing toast
  hideToast()
  
  const toast = document.createElement('div')
  toast.className = `toast toast-${type}`
  toast.innerHTML = `
    <i data-lucide="${type === 'success' ? 'check-circle' : type === 'error' ? 'x-circle' : 'alert-triangle'}"></i>
    ${message}
  `
  
  toast.style.animationDelay = '0s'
  document.body.appendChild(toast)
  
  // Create icons
  lucide.createIcons()
  
  // Show animation
  requestAnimationFrame(() => toast.classList.add('show'))
  
  toastTimeout = setTimeout(() => hideToast(), 4000)
}

// Hide toast
export function hideToast() {
  const toast = document.querySelector('.toast')
  if (toast) {
    toast.classList.remove('show')
    setTimeout(() => toast.remove(), 250)
  }
  if (toastTimeout) clearTimeout(toastTimeout)
}

// Loader
export function showLoader(selector) {
  const el = document.querySelector(selector)
  if (!el) return
  
  el.innerHTML += `
    <div class="spinner ml-2 inline-block"></div>
  `
}

export function hideLoader(selector) {
  const el = document.querySelector(selector)
  if (!el) return
  
  const spinner = el.querySelector('.spinner')
  if (spinner) spinner.remove()
}

// Format utils
export function formatDate(date, locale = 'fr-HT') {
  return new Intl.DateTimeFormat(locale, {
    weekday: 'long',
    year: 'numeric',
    month: 'long',
    day: 'numeric',
    hour: '2-digit',
    minute: '2-digit'
  }).format(new Date(date))
}

export function formatScore(score) {
  if (score === null || score === undefined) return 'N/A'
  const letter = score >= 90 ? 'A+' : score >= 80 ? 'A' : score >= 70 ? 'B+' : score >= 60 ? 'B' : score >= 50 ? 'C' : 'F'
  return `${Math.round(score)}/100 (${letter})`
}

export function generateCode(prefix, index) {
  return `${prefix}${new Date().getFullYear()}-${String(index).padStart(4, '0')}`
}

export function debounce(fn, delay) {
  let timeout
  return (...args) => {
    clearTimeout(timeout)
    timeout = setTimeout(() => fn(...args), delay)
  }
}

// Confirm dialog (no native confirm)
export async function confirmDialog(message) {
  // Create modal
  const modal = document.createElement('div')
  modal.className = 'modal-overlay'
  modal.innerHTML = `
    <div class="modal-container p-6">
      <h3 class="text-lg font-semibold mb-4">Confirmation</h3>
      <p class="text-gray-600 mb-6">${message}</p>
      <div class="flex gap-3 justify-end">
        <button class="btn btn-outline px-6 py-2" onclick="this.closest('.modal-overlay').remove()">Annuler</button>
        <button class="btn btn-danger px-6 py-2" id="confirm-btn">Confirmer</button>
      </div>
    </div>
  `
  
  document.body.appendChild(modal)
  
  return new Promise(resolve => {
    const confirmBtn = modal.querySelector('#confirm-btn')
    const overlay = modal.querySelector('.modal-overlay')
    
    confirmBtn.onclick = () => {
      modal.remove()
      resolve(true)
    }
    
    overlay.onclick = (e) => {
      if (e.target === overlay) {
        modal.remove()
        resolve(false)
      }
    }
  })
}
