const demoUsers = {
  admin: { username: 'admin.gwa', password: 'GWA@2026', role: 'admin' },
  teacher: { username: 'teacher.gwa', password: 'Teach@2026', role: 'teacher' },
  student: { username: 'student.gwa', password: 'Study@2026', role: 'student' }
};

function mockLogin(username, password) {
  const entry = Object.values(demoUsers).find((u) => u.username === username && u.password === password);
  if (!entry) return null;
  return { token: 'demo-token', role: entry.role, username: entry.username };
}

function handleAuthForm(formId, redirectMap) {
  const form = document.getElementById(formId);
  if (!form) return;
  form.addEventListener('submit', (event) => {
    event.preventDefault();
    const username = form.querySelector('input[name="username"]').value.trim();
    const password = form.querySelector('input[name="password"]').value.trim();
    const result = mockLogin(username, password);
    const message = form.querySelector('[data-message]');
    if (!result) {
      message.textContent = 'Connexion échouée. Vérifiez vos identifiants.';
      message.style.color = 'var(--danger)';
      return;
    }
    localStorage.setItem('gwa_session', JSON.stringify(result));
    window.location.href = redirectMap[result.role] || 'index.html';
  });
}

const roleLabels = {
  student: 'Espace Élève',
  teacher: 'Espace Enseignant',
  admin: 'Administration',
  parent: 'Contact Administration'
};

const roleParam = new URLSearchParams(window.location.search).get('role');
if (roleParam && roleLabels[roleParam]) {
  const roleTarget = document.getElementById('roleTarget');
  const loginLead = document.getElementById('loginLead');
  if (roleTarget) roleTarget.textContent = roleLabels[roleParam];
  if (loginLead) {
    loginLead.textContent = `Connexion requise pour accéder à ${roleLabels[roleParam]}.`;
  }
}

handleAuthForm('loginForm', {
  admin: '../admin/index.html',
  teacher: '../teacher/index.html',
  student: '../student/index.html'
});

