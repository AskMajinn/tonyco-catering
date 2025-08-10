// Mobile menu toggle + current year
const navToggle = document.getElementById('navToggle');
const mobileMenu = document.getElementById('mobileMenu');
if (navToggle && mobileMenu) {
  navToggle.addEventListener('click', () => {
    const open = mobileMenu.classList.toggle('hidden') === false;
    navToggle.setAttribute('aria-expanded', String(open));
  });
}
const y = document.getElementById('year');
if (y) y.textContent = new Date().getFullYear();
