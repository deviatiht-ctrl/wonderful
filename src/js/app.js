(function () {
  const currentPath = window.location.pathname.split('/').pop();
  document.querySelectorAll('[data-nav]').forEach((link) => {
    if (link.getAttribute('href') === currentPath) {
      link.classList.add('active');
    }
  });

  if (window.lucide) {
    window.lucide.createIcons();
  }

  const reveal = () => {
    document.querySelectorAll('[data-reveal]').forEach((el) => {
      const rect = el.getBoundingClientRect();
      if (rect.top < window.innerHeight - 120) {
        el.classList.add('fade-in');
      }
    });
  };

  window.addEventListener('scroll', reveal);
  reveal();

  const path = window.location.pathname;
  const isAdmin = path.includes('/admin/');
  const isTeacher = path.includes('/teacher/');
  const isStudent = path.includes('/student/');
  if (isAdmin || isTeacher || isStudent) {
    const role = isAdmin ? 'admin' : isTeacher ? 'teacher' : 'student';
    const sessionRaw = localStorage.getItem('gwa_session');
    let sessionRole = null;
    try {
      sessionRole = sessionRaw ? JSON.parse(sessionRaw).role : null;
    } catch (_) {
      sessionRole = null;
    }
    if (!sessionRole || sessionRole !== role) {
      window.location.href = `../pages/login.html?role=${role}`;
    }
  }
})();

