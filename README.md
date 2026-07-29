# Everton Sousa Gonçalves — Portfólio

Landing page de portfólio de **edição de vídeo e motion design**. Site estático, sem frameworks e sem build — HTML, CSS e JavaScript puros.

> 🔗 **Ao vivo:** [landing-page-everton-editor-6nvp.vercel.app](https://landing-page-everton-editor-6nvp.vercel.app/)

## Estrutura

```
├── site/               # O site publicado (raiz do deploy)
│   ├── index.html
│   ├── styles.css
│   ├── script.js
│   ├── favicon.png
│   ├── img/            # Avatar do navbar e ícones
│   ├── posters/        # Capas .jpg dos vídeos (carregam antes do player)
│   └── videos/         # Vídeos comprimidos para web (~137 MB no total)
└── originals/          # Arquivos-fonte em alta (~1,2 GB) — não publicar
    ├── Motion/
    └── Vídeos comuns/
```

## Destaques

- **Vídeos otimizados** — originais comprimidos com ffmpeg para H.264 720p (`yuv420p`), de ~1,2 GB para ~137 MB, com posters para carregamento rápido.
- **Lazy loading** — os vídeos de motion só carregam quando entram na tela (IntersectionObserver); os demais abrem sob demanda num lightbox (`<dialog>` nativo).
- **Cursor customizado** — no desktop, ponto + anel que segue o mouse; sobre os cards de vídeo o anel vira um botão de play.
- **Micro-interações** — efeito shine periódico nos CTAs e atração magnética nos botões.
- **Acessível** — navegação por teclado nos cards, `prefers-reduced-motion` respeitado (desliga animações e cursor customizado).

## Rodar localmente

Qualquer servidor estático apontando para `site/` funciona:

```bash
npx serve -l 8123 site
# ou
python -m http.server 8123 --directory site
```

Depois abra `http://localhost:8123`.

## Deploy (Vercel)

O deploy publica apenas a pasta `site/`. No painel do Vercel, configure **Root Directory** como `site` (framework preset: *Other*, sem build command). A pasta `originals/` não deve subir — são os arquivos-fonte em alta resolução.

## Contato

- Instagram: [@everton_dbl](https://www.instagram.com/everton_dbl/)
- E-mail: evertonsousa00seven@gmail.com
- WhatsApp: [wa.me/5521995141682](https://wa.me/5521995141682)
