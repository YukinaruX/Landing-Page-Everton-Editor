# Spec — Landing Page: Everton Sousa Gonçalves

Data: 2026-07-28 · Status: aprovada pelo usuário

## Objetivo

Landing page de portfólio (página única, dark) para Everton Sousa Gonçalves, editor de vídeo e motion designer. Baseada visualmente no template "Folioblox" (`Free_Dark_Website_Template_Built_in_Framer.jpg`) e no `DESIGN.md` da raiz do projeto (paleta, tipografia, componentes — o DESIGN.md é a fonte de verdade visual). Publicação: web pública (Vercel/Netlify, deploy estático).

## Stack

- HTML/CSS/JS puro, sem build: `index.html`, `styles.css`, `script.js`.
- Fonte: Inter (Google Fonts).
- Vídeos comprimidos com ffmpeg (H.264 720p) em `videos/`; capas jpg em `posters/`.
- Originais (zips e extraídos) ficam fora da pasta publicada (`site/` é a pasta de deploy).

## Estrutura da página

1. **Header** — logo texto "Everton Sousa" (bold, esquerda); nav "Início · Motion · Vídeos · Contato" (âncoras, branco 65% → 100% hover); botão pill branco "Entre em contato" com ícone circular laranja de seta → WhatsApp.
2. **Hero** — card com cantos arredondados grandes e gradiente laranja→vermelho (`#FF6B1A → #E8432E → #7A1F1F`). Label "Olá, eu sou" + H1 em 2 linhas "Editor de Vídeo & Motion Designer". Texto de apoio curto à direita. Vídeo motion em loop, mudo, sem controles, atrás do gradiente (blend/overlay para manter legibilidade). Base do card: badges `#01 Motion Design · #02 Edição de Vídeo · #03 Conteúdo para Redes · #04 Identidade Visual` (número laranja, label branco).
3. **Faixa de credibilidade** — substitui o "Trusted by": `+20 projetos entregues · Motion & Edição · Entrega rápida`, texto branco 70%, separadores de borda 1px rgba(255,255,255,0.08).
4. **Seção Motion (destaque, id `motion`)** — label laranja "Motion Design" + H2 "Animações que dão vida à sua marca". 9 vídeos motion: os 2 primeiros em cards grandes (linha de 2 colunas largas), demais em grid 2 colunas. Autoplay mudo em loop quando visíveis (IntersectionObserver); clique abre lightbox com som.
5. **Seção Vídeos (id `videos`)** — grid 3 colunas (como a referência), 12 vídeos comuns, proporção retrato, capa estática (poster); clique abre lightbox com som.
6. **Contato (id `contato`) / rodapé** — H2 "Vamos criar algo juntos"; botão pill WhatsApp; links Instagram e e-mail; rodapé mínimo "Everton Sousa Gonçalves · 2026".

## Contatos (reais)

- WhatsApp: `https://wa.me/5521995141682`
- Instagram: `https://www.instagram.com/l3iks/`
- E-mail: `evertonsousa00seven@gmail.com`

## Vídeos

Motion (9): Draxz mior, Introdução 2, Part 1 motion, Kira verso 1, Refrão Maki, Biolink(1), hakari, Portfólio, Portfólio_1.
Comuns (12): São joão, Bruna miraj v6, Kali, Rodrigo vídeo 01 finalizado, Rutra 3, Bruna Deus mimimi, Kali competição de lacre, Rutra 4, Kátia processo alteração, Bruna Ryoriii, Drink com sua advogada, Boxeee.

Regras:
- **Sem títulos visíveis**: os cards de vídeo não exibem nome/título nenhum — só o vídeo/poster. Nomes de arquivo servem apenas para organização interna.
- Compressão: H.264, CRF ~28, máx 720p (menor lado), áudio AAC 96k. Hero: versão extra leve, sem áudio.
- Nomes de arquivo sanitizados (sem espaços/acentos): ex. `refrao-maki.mp4`.
- Poster: frame extraído (~1s) de cada vídeo, jpg.
- Todos os `<video>` com `preload="none"`, `poster`, `playsinline`; autoplay só nos motion visíveis e no hero (muted).
- Lightbox único: `<dialog>` com `<video controls>`, fecha em Esc/clique fora, pausa ao fechar.

## Comportamento / responsivo

- Desktop: container ~1200px, padding lateral generoso. Mobile (<768px): grids em 1 coluna, H1 ~40px, nav reduzida (só logo + CTA).
- Sem frameworks JS; JS apenas para IntersectionObserver (autoplay/lazy), lightbox e scroll suave.
- Cantos arredondados generosos, sem sombras pesadas, laranja com moderação (conforme DESIGN.md).

## Critérios de sucesso

- Página abre rápido (nenhum vídeo baixa antes de interação/visibilidade; peso inicial ≪ 2 MB além dos posters).
- Visual claramente derivado da referência: hero gradiente quente + seções pretas, tipografia grande, pills brancos.
- Todos os 21 vídeos reproduzem com som via lightbox; motion autoplay mudo funciona.
- Funciona ao abrir `index.html` servido estaticamente (sem build).
