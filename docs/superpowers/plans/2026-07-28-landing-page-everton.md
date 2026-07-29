# Landing Page Everton Sousa Gonçalves — Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Landing page estática de portfólio (dark, hero gradiente laranja) para Everton Sousa Gonçalves com 9 vídeos motion em destaque e 12 vídeos comuns em grid, pronta para deploy estático.

**Architecture:** Página única em HTML/CSS/JS puro na pasta `site/` (pasta de deploy). Vídeos originais extraídos para `originals/`, comprimidos via ffmpeg (baixado como build estático portátil) para `site/videos/` com posters em `site/posters/`. JS mínimo: IntersectionObserver para autoplay dos motion, lightbox `<dialog>` para reprodução com som.

**Tech Stack:** HTML5, CSS3, JS vanilla, ffmpeg (build estático gyan.dev), fonte Inter (Google Fonts).

## Global Constraints

- Spec: `docs/superpowers/specs/2026-07-28-landing-page-everton-design.md` (fonte de verdade).
- **Nenhum título de vídeo visível na página** — cards mostram só vídeo/poster.
- Paleta/typo/componentes conforme `DESIGN.md` da raiz (bg `#0A0A0A`, accent `#FF6B1A`, gradiente hero `#FF6B1A→#E8432E→#7A1F1F`, pills brancos, cantos arredondados generosos).
- Todos `<video>` da página com `preload="none"` (exceto hero: `preload="metadata"`), `playsinline`, `poster`.
- Compressão: H.264 CRF 28, menor lado ≤720px, AAC 96k, `+faststart`. Hero: sem áudio, menor lado ≤540px, CRF 30.
- Contatos: WhatsApp `https://wa.me/5521995141682`, Instagram `https://www.instagram.com/l3iks/`, e-mail `evertonsousa00seven@gmail.com`.
- Copy em pt-BR, primeira pessoa, frases curtas.
- Sem repositório git inicializado — passos de commit omitidos (usuário não pediu git).
- Respeitar `prefers-reduced-motion` (sem autoplay quando ativo).

---

### Task 1: Setup — extrair zips e obter ffmpeg

**Files:**
- Create: `originals/Motion/*.mp4` (9), `originals/Videos comuns/*` (12) — extraídos dos zips da raiz
- Create: `<scratchpad>/tools/ffmpeg/**` (build estático)

**Interfaces:**
- Produces: caminho de `ffmpeg.exe` utilizável; vídeos originais em `originals/`.

- [ ] **Step 1: Extrair os dois zips para `originals/`**

```powershell
Add-Type -AssemblyName System.IO.Compression.FileSystem
New-Item -ItemType Directory -Force C:\landing-page-vt\originals | Out-Null
[System.IO.Compression.ZipFile]::ExtractToDirectory('C:\landing-page-vt\Motion -20260729T001607Z-1-001.zip', 'C:\landing-page-vt\originals')
[System.IO.Compression.ZipFile]::ExtractToDirectory('C:\landing-page-vt\Vídeos comuns-20260729T001615Z-1-001.zip', 'C:\landing-page-vt\originals')
```

Verificar: `Get-ChildItem -Recurse C:\landing-page-vt\originals | Measure-Object` → 21 arquivos.

- [ ] **Step 2: Baixar ffmpeg essentials (gyan.dev) para o scratchpad e extrair**

```powershell
$tools = "<scratchpad>\tools"
New-Item -ItemType Directory -Force $tools | Out-Null
curl.exe -L -o "$tools\ffmpeg.zip" https://www.gyan.dev/ffmpeg/builds/ffmpeg-release-essentials.zip
[System.IO.Compression.ZipFile]::ExtractToDirectory("$tools\ffmpeg.zip", "$tools\ffmpeg")
Get-ChildItem -Recurse "$tools\ffmpeg" -Filter ffmpeg.exe | Select-Object -First 1 -ExpandProperty FullName
```

Verificar: `& <caminho>\ffmpeg.exe -version` imprime versão.

### Task 2: Comprimir vídeos e gerar posters

**Files:**
- Create: `tools/compress.ps1`
- Create: `site/videos/*.mp4` (21 + `hero.mp4`), `site/posters/*.jpg` (21 + `hero.jpg`)

**Interfaces:**
- Consumes: `ffmpeg.exe` (Task 1), `originals/`.
- Produces: nomes sanitizados usados pelo HTML (Task 3): motion `m-draxz, m-introducao-2, m-part-1, m-kira, m-refrao-maki, m-biolink, m-hakari, m-portfolio, m-portfolio-1`; comuns `c-sao-joao, c-bruna-miraj, c-kali, c-rodrigo, c-rutra-3, c-bruna-deus, c-kali-lacre, c-rutra-4, c-katia, c-bruna-ryoriii, c-drink, c-boxe`; e `hero.mp4`/`hero.jpg` (derivado de `hakari.mp4`, sem áudio).

- [ ] **Step 1: Escrever `tools/compress.ps1`**

```powershell
param([Parameter(Mandatory)][string]$Ffmpeg)
$ErrorActionPreference = 'Stop'
$root = 'C:\landing-page-vt'
$map = @(
  @{ in = "$root\originals\Motion \Draxz mior.mp4";                        out = 'm-draxz' },
  @{ in = "$root\originals\Motion \Introdução 2.mp4";                      out = 'm-introducao-2' },
  @{ in = "$root\originals\Motion \Part 1 motion.mp4";                     out = 'm-part-1' },
  @{ in = "$root\originals\Motion \Kira verso 1.mp4";                      out = 'm-kira' },
  @{ in = "$root\originals\Motion \Refrão Maki.mp4";                       out = 'm-refrao-maki' },
  @{ in = "$root\originals\Motion \Biolink(1).mp4";                        out = 'm-biolink' },
  @{ in = "$root\originals\Motion \hakari.mp4";                            out = 'm-hakari' },
  @{ in = "$root\originals\Motion \Portfólio.mp4";                         out = 'm-portfolio' },
  @{ in = "$root\originals\Motion \Portfólio_1.mp4";                       out = 'm-portfolio-1' },
  @{ in = "$root\originals\Vídeos comuns\=São joão.mp4";                   out = 'c-sao-joao' },
  @{ in = "$root\originals\Vídeos comuns\Bruna miraj v6.mp4";              out = 'c-bruna-miraj' },
  @{ in = "$root\originals\Vídeos comuns\Kali .mov";                       out = 'c-kali' },
  @{ in = "$root\originals\Vídeos comuns\Rodrigo vídeo 01 finalizado.mp4"; out = 'c-rodrigo' },
  @{ in = "$root\originals\Vídeos comuns\Rutra 3.mp4";                     out = 'c-rutra-3' },
  @{ in = "$root\originals\Vídeos comuns\Bruna Deus mimimi.mp4";           out = 'c-bruna-deus' },
  @{ in = "$root\originals\Vídeos comuns\Kali competição de lacre.mp4";    out = 'c-kali-lacre' },
  @{ in = "$root\originals\Vídeos comuns\Rutra 4.mp4";                     out = 'c-rutra-4' },
  @{ in = "$root\originals\Vídeos comuns\Kátia processo alteração.mp4";    out = 'c-katia' },
  @{ in = "$root\originals\Vídeos comuns\Bruna Ryoriii.mp4";               out = 'c-bruna-ryoriii' },
  @{ in = "$root\originals\Vídeos comuns\Drink com sua advogada.mp4";      out = 'c-drink' },
  @{ in = "$root\originals\Vídeos comuns\Boxeee.mp4";                      out = 'c-boxe' }
)
New-Item -ItemType Directory -Force "$root\site\videos", "$root\site\posters" | Out-Null
# menor lado <=720, nunca aumenta, dimensões pares
$scale720 = "scale=ceil(iw*min(1\,720/min(iw\,ih))/2)*2:ceil(ih*min(1\,720/min(iw\,ih))/2)*2"
$scale540 = "scale=ceil(iw*min(1\,540/min(iw\,ih))/2)*2:ceil(ih*min(1\,540/min(iw\,ih))/2)*2"
foreach ($m in $map) {
  $dst = "$root\site\videos\$($m.out).mp4"
  if (-not (Test-Path $dst)) {
    & $Ffmpeg -y -hide_banner -loglevel error -i $m.in -vf $scale720 -c:v libx264 -crf 28 -preset medium -pix_fmt yuv420p -c:a aac -b:a 96k -movflags +faststart $dst
    if ($LASTEXITCODE -ne 0) { throw "ffmpeg falhou: $($m.in)" }
  }
  & $Ffmpeg -y -hide_banner -loglevel error -ss 1 -i $dst -frames:v 1 -q:v 4 "$root\site\posters\$($m.out).jpg"
  Write-Output "OK $($m.out)"
}
# hero: hakari sem áudio, 540p, crf 30
& $Ffmpeg -y -hide_banner -loglevel error -i "$root\originals\Motion \hakari.mp4" -vf $scale540 -an -c:v libx264 -crf 30 -preset medium -pix_fmt yuv420p -movflags +faststart "$root\site\videos\hero.mp4"
& $Ffmpeg -y -hide_banner -loglevel error -ss 1 -i "$root\site\videos\hero.mp4" -frames:v 1 -q:v 4 "$root\site\posters\hero.jpg"
Write-Output "OK hero"
```

Nota: os nomes de pasta dentro dos zips terminam com espaço (`Motion `) — confirmar após extração e ajustar o `$map` se necessário.

- [ ] **Step 2: Executar e verificar**

Run: `powershell -File C:\landing-page-vt\tools\compress.ps1 -Ffmpeg <caminho ffmpeg.exe>` (rodar em background; ~21 vídeos, vários minutos).
Verificar: 22 mp4 em `site/videos/`, 22 jpg em `site/posters/`, total de `site/videos` idealmente < 300 MB. Registrar proporção (vertical/horizontal) dos vídeos via posters para conferir o grid.

### Task 3: `site/index.html`

**Files:**
- Create: `site/index.html`

**Interfaces:**
- Consumes: nomes de arquivo da Task 2.
- Produces: classes/ids consumidos por CSS e JS: `.site-header .logo .site-nav .btn-pill .hero-card .hero-video .hero-overlay .hero-content .hero-badges .cred .section .eyebrow .section-head .grid-motion .grid-common .card .card-motion .card-common .play-hint .contact .lightbox`; ids `inicio motion videos contato lightbox`; atributo `data-video` nos cards; vídeos motion com `data-src`.

- [ ] **Step 1: Escrever o HTML completo**

Estrutura (sem títulos de vídeo em card nenhum):

```html
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Everton Sousa Gonçalves — Editor de Vídeo & Motion Designer</title>
<meta name="description" content="Portfólio de Everton Sousa Gonçalves: motion design e edição de vídeo que prendem a atenção do primeiro ao último segundo.">
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;700;800&display=swap" rel="stylesheet">
<link rel="stylesheet" href="styles.css">

<header class="site-header">
  <a class="logo" href="#inicio">Everton Sousa</a>
  <nav class="site-nav" aria-label="Principal">
    <a href="#inicio">Início</a><a href="#motion">Motion</a><a href="#videos">Vídeos</a><a href="#contato">Contato</a>
  </nav>
  <a class="btn-pill" href="https://wa.me/5521995141682" target="_blank" rel="noopener">Entre em contato<span class="btn-icon" aria-hidden="true">→</span></a>
</header>

<main>
  <section class="hero" id="inicio">
    <div class="hero-card">
      <video class="hero-video" autoplay muted loop playsinline preload="metadata" poster="posters/hero.jpg" src="videos/hero.mp4"></video>
      <div class="hero-overlay" aria-hidden="true"></div>
      <div class="hero-content">
        <div class="hero-top">
          <div>
            <p class="hero-eyebrow">Olá, eu sou Everton Sousa Gonçalves</p>
            <h1>Editor de Vídeo<br>&amp; Motion Designer</h1>
          </div>
          <div class="hero-aside">
            <p class="hero-thesis">Um bom vídeo decide tudo nos primeiros segundos.</p>
            <p class="hero-sub">Eu edito para prender a atenção até o fim — do corte ao movimento.</p>
          </div>
        </div>
        <ul class="hero-badges">
          <li><span>#01</span>Motion Design</li>
          <li><span>#02</span>Edição de Vídeo</li>
          <li><span>#03</span>Conteúdo para Redes</li>
          <li><span>#04</span>Identidade Visual</li>
        </ul>
      </div>
    </div>
  </section>

  <section class="cred">
    <p class="cred-label">O que você leva</p>
    <ul class="cred-items">
      <li><strong>+20</strong><span>projetos entregues</span></li>
      <li><strong>Motion + edição</strong><span>no mesmo editor</span></li>
      <li><strong>Entrega rápida</strong><span>sem perder o capricho</span></li>
    </ul>
  </section>

  <section class="section" id="motion">
    <header class="section-head">
      <div>
        <p class="eyebrow">Motion Design</p>
        <h2>Animações que dão<br>vida à sua marca</h2>
      </div>
      <p class="section-note">Toque em qualquer vídeo para assistir com som.</p>
    </header>
    <div class="grid grid-motion">
      <!-- 9 cards; os 2 primeiros com classe extra card-wide -->
      <figure class="card card-motion card-wide" data-video="videos/m-hakari.mp4" tabindex="0" role="button" aria-label="Assistir vídeo de motion design">
        <video muted loop playsinline preload="none" poster="posters/m-hakari.jpg" data-src="videos/m-hakari.mp4"></video>
        <span class="play-hint" aria-hidden="true"><svg viewBox="0 0 24 24" width="18" height="18" fill="currentColor"><path d="M8 5v14l11-7z"/></svg></span>
      </figure>
      <!-- idem para: m-introducao-2 (card-wide), m-draxz, m-part-1, m-kira, m-refrao-maki, m-biolink, m-portfolio, m-portfolio-1 -->
    </div>
  </section>

  <section class="section" id="videos">
    <header class="section-head">
      <div>
        <p class="eyebrow">Edição de Vídeo</p>
        <h2>Histórias bem contadas,<br>corte a corte</h2>
      </div>
      <p class="section-note">Trabalhos de edição para clientes e redes sociais.</p>
    </header>
    <div class="grid grid-common">
      <figure class="card card-common" data-video="videos/c-sao-joao.mp4" tabindex="0" role="button" aria-label="Assistir vídeo">
        <img src="posters/c-sao-joao.jpg" alt="" loading="lazy">
        <span class="play-hint" aria-hidden="true"><svg viewBox="0 0 24 24" width="18" height="18" fill="currentColor"><path d="M8 5v14l11-7z"/></svg></span>
      </figure>
      <!-- idem para os outros 11: c-bruna-miraj, c-kali, c-rodrigo, c-rutra-3, c-bruna-deus, c-kali-lacre, c-rutra-4, c-katia, c-bruna-ryoriii, c-drink, c-boxe -->
    </div>
  </section>

  <section class="section contact" id="contato">
    <p class="eyebrow">Contato</p>
    <h2>Vamos criar algo juntos</h2>
    <p class="contact-sub">Me chama no WhatsApp e me conta o que você precisa — respondo rápido.</p>
    <a class="btn-pill btn-big" href="https://wa.me/5521995141682" target="_blank" rel="noopener">Chamar no WhatsApp<span class="btn-icon" aria-hidden="true">→</span></a>
    <p class="contact-links">
      <a href="https://www.instagram.com/l3iks/" target="_blank" rel="noopener">@l3iks</a>
      <span>·</span>
      <a href="mailto:evertonsousa00seven@gmail.com">evertonsousa00seven@gmail.com</a>
    </p>
  </section>
</main>

<footer class="site-footer">
  <span>Everton Sousa Gonçalves</span><span>Editor de Vídeo &amp; Motion Designer · 2026</span>
</footer>

<dialog class="lightbox" id="lightbox">
  <button class="lightbox-close" aria-label="Fechar">×</button>
  <video controls playsinline preload="metadata"></video>
</dialog>
<script src="script.js"></script>
```

- [ ] **Step 2: Verificar** — abrir o arquivo e conferir: 9 cards motion (2 `card-wide`), 12 cards comuns, zero texto de título de vídeo, todos os `data-video` apontando para arquivos existentes de `site/videos/`.

### Task 4: `site/styles.css`

**Files:**
- Create: `site/styles.css`

**Interfaces:**
- Consumes: classes da Task 3; tokens do `DESIGN.md`.

- [ ] **Step 1: Escrever o CSS completo** — tokens em `:root` exatamente como no DESIGN.md; header fixo simples sobre fundo preto; hero card com `border-radius` 28px, gradiente como overlay sobre o vídeo (`mix-blend`/rgba em camadas para manter legibilidade), badges na base; `.grid-motion` 2 colunas (card-wide = linha própria em 16/9, demais 16/9), `.grid-common` 3 colunas com `aspect-ratio: 9/16` e `object-fit: cover`; pills brancos com ícone circular laranja; hover sutil (scale 1.02 no card, opacity no play-hint); breakpoints 900px/640px colapsando grids; `@media (prefers-reduced-motion: reduce)` desliga transitions; foco visível (`:focus-visible` outline laranja). Ajustar aspect-ratio dos cards motion conforme proporção real registrada na Task 2.

- [ ] **Step 2: Verificar** — conferir contraste (texto branco sobre gradiente com camada escura suficiente) e que nenhum seletor de seção conflita com `.contact`/`.cred` (especificidade plana, uma classe por regra).

### Task 5: `site/script.js`

**Files:**
- Create: `site/script.js`

**Interfaces:**
- Consumes: `.card-motion video[data-src]`, `[data-video]`, `#lightbox`.

- [ ] **Step 1: Escrever o JS**

```js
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
  document.querySelector('.hero-video')?.removeAttribute('autoplay');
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
    if (e.key === 'Enter' || e.key === ' ') { e.preventDefault(); openLightbox(card.dataset.video); }
  });
});
lightbox.querySelector('.lightbox-close').addEventListener('click', closeLightbox);
lightbox.addEventListener('click', (e) => { if (e.target === lightbox) closeLightbox(); });
lightbox.addEventListener('cancel', closeLightbox);
```

- [ ] **Step 2: Verificar** — sem erros de console ao carregar.

### Task 6: Verificação no navegador

**Files:** nenhum novo.

- [ ] **Step 1: Servir `site/`** — `python -m http.server 4173 --directory C:\landing-page-vt\site` (se python indisponível, `npx http-server`; checar disponibilidade na hora), em background.
- [ ] **Step 2: Verificar no Chrome** (tools claude-in-chrome): abrir `http://localhost:4173`, screenshot do hero, da seção motion e do grid comum; testar clique num card (lightbox com som/controles, Esc fecha); testar viewport mobile (~390px). Conferir console sem erros e network sem vídeo baixado antes de interação (além de hero + posters).
- [ ] **Step 3: Ajustes finais de polish** conforme screenshots (espaçamentos, contraste, aspect-ratio dos cards motion) e reportar ao usuário com instruções de deploy (arrastar `site/` no Netlify/Vercel).
