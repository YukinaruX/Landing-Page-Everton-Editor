const reduceMotion = matchMedia('(prefers-reduced-motion: reduce)').matches;

if (!reduceMotion) {
  const io = new IntersectionObserver((entries) => {
    for (const entry of entries) {
      const video = entry.target;
      if (entry.isIntersecting) {
        if (!video.src) video.src = video.dataset.src;
        video.play().catch(() => {});
      } else {
        video.pause();
      }
    }
  }, { rootMargin: '120px', threshold: 0.2 });
  document.querySelectorAll('.card-motion video[data-src]').forEach((v) => io.observe(v));
} else {
  const hero = document.querySelector('.hero-video');
  if (hero) { hero.removeAttribute('autoplay'); hero.pause(); }
}

const lightbox = document.getElementById('lightbox');
const lightboxVideo = lightbox.querySelector('video');

function openLightbox(src) {
  lightboxVideo.src = src;
  lightbox.showModal();
  lightboxVideo.play().catch(() => {});
}

function closeLightbox() {
  lightboxVideo.pause();
  lightboxVideo.removeAttribute('src');
  lightboxVideo.load();
  if (lightbox.open) lightbox.close();
}

document.querySelectorAll('[data-video]').forEach((card) => {
  card.addEventListener('click', () => openLightbox(card.dataset.video));
  card.addEventListener('keydown', (e) => {
    if (e.key === 'Enter' || e.key === ' ') {
      e.preventDefault();
      openLightbox(card.dataset.video);
    }
  });
});

lightbox.querySelector('.lightbox-close').addEventListener('click', closeLightbox);

/* ---------- Cursor customizado (desktop) ---------- */

const finePointer = matchMedia('(pointer: fine)').matches;

if (finePointer && !reduceMotion) {
  const root = document.documentElement;
  root.classList.add('custom-cursor');

  const dot = document.createElement('div');
  dot.className = 'cursor-dot';
  dot.innerHTML = '<span></span>';

  const ring = document.createElement('div');
  ring.className = 'cursor-ring';
  ring.innerHTML = '<span><svg viewBox="0 0 24 24" fill="currentColor" aria-hidden="true"><path d="M8 5v14l11-7z"/></svg></span>';

  document.body.append(ring, dot);

  let mx = innerWidth / 2, my = innerHeight / 2;
  let rx = mx, ry = my;

  addEventListener('mousemove', (e) => {
    mx = e.clientX;
    my = e.clientY;
    root.classList.add('cursor-active');
  }, { passive: true });

  document.addEventListener('mouseleave', () => root.classList.remove('cursor-active'));

  (function follow() {
    rx += (mx - rx) * 0.16;
    ry += (my - ry) * 0.16;
    dot.style.transform = `translate(${mx}px, ${my}px)`;
    ring.style.transform = `translate(${rx}px, ${ry}px)`;
    requestAnimationFrame(follow);
  })();

  document.addEventListener('mouseover', (e) => {
    const play = e.target.closest('[data-video]');
    const link = !play && e.target.closest('a, button');
    ring.classList.toggle('is-play', !!play);
    dot.classList.toggle('is-play', !!play);
    ring.classList.toggle('is-link', !!link);
    dot.classList.toggle('is-link', !!link);
  });

  /* Botões pill com leve atração magnética */
  document.querySelectorAll('.btn-pill').forEach((btn) => {
    btn.addEventListener('mousemove', (e) => {
      const r = btn.getBoundingClientRect();
      const dx = (e.clientX - (r.left + r.width / 2)) / r.width;
      const dy = (e.clientY - (r.top + r.height / 2)) / r.height;
      btn.style.transform = `translate(${dx * 8}px, ${dy * 6}px) scale(1.04)`;
    });
    btn.addEventListener('mouseleave', () => { btn.style.transform = ''; });
  });
}
lightbox.addEventListener('click', (e) => { if (e.target === lightbox) closeLightbox(); });
lightbox.addEventListener('cancel', () => {
  lightboxVideo.pause();
  lightboxVideo.removeAttribute('src');
});
