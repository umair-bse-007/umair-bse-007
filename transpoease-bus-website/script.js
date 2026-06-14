// Mobile nav toggle
const navToggle = document.getElementById("navToggle");
const nav = document.getElementById("nav");

navToggle.addEventListener("click", () => {
  const open = nav.classList.toggle("is-open");
  navToggle.classList.toggle("is-open", open);
  navToggle.setAttribute("aria-expanded", String(open));
});

// Close menu after clicking a link (mobile)
nav.querySelectorAll(".nav__link").forEach((link) => {
  link.addEventListener("click", () => {
    nav.classList.remove("is-open");
    navToggle.classList.remove("is-open");
    navToggle.setAttribute("aria-expanded", "false");
  });
});

// Current year in footer
document.getElementById("year").textContent = new Date().getFullYear();

// Contact form (front-end validation + feedback)
const form = document.getElementById("contactForm");
if (form) {
  const note = document.getElementById("formNote");
  form.addEventListener("submit", (e) => {
    e.preventDefault();
    const name = form.name.value.trim();
    const email = form.email.value.trim();
    const message = form.message.value.trim();
    const emailOk = /^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email);

    if (!name || !emailOk || !message) {
      note.textContent = "Please fill in all fields with a valid email.";
      note.className = "form-note is-error";
      return;
    }
    note.textContent = `Thanks, ${name}! Your message has been sent — we'll be in touch shortly.`;
    note.className = "form-note is-success";
    form.reset();
  });
}

// Highlight active nav link while scrolling
const sections = document.querySelectorAll("section[id]");
const navLinks = document.querySelectorAll(".nav__link");
const setActive = () => {
  const y = window.scrollY + 120;
  let current = "";
  sections.forEach((sec) => {
    if (y >= sec.offsetTop) current = sec.id;
  });
  navLinks.forEach((link) => {
    link.classList.toggle("is-active", link.getAttribute("href") === `#${current}`);
  });
};
window.addEventListener("scroll", setActive, { passive: true });
setActive();
