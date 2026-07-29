# DESIGN.md — Landing Page

Referência: template "Folioblox" (dark, Framer).

## 1. Conceito

Landing page dark, editorial, com um hero em destaque com gradiente quente (laranja/vermelho) contrastando com seções pretas puras. Tipografia grande e confiante, muito espaço em branco (negativo), navegação minimalista.

## 2. Paleta de Cores

```css
--bg-primary: #0A0A0A;      /* preto de fundo das seções */
--bg-secondary: #141414;    /* preto levemente elevado (cards) */

--gradient-hero-start: #FF6B1A; /* laranja */
--gradient-hero-mid:   #E8432E; /* vermelho-laranja */
--gradient-hero-end:   #7A1F1F; /* vermelho escuro/marrom */

--text-primary: #FFFFFF;
--text-secondary: rgba(255,255,255,0.65);
--text-muted: rgba(255,255,255,0.45);

--accent: #FF6B1A;          /* laranja usado em botões, tags, destaques */
--surface-pill: #FFFFFF;    /* fundo branco dos botões pill */
--surface-pill-text: #0A0A0A;
```

Regra: o gradiente quente é usado **apenas** no bloco de hero (imagem de fundo). O resto do site é preto sólido com detalhes em laranja usados com moderação (badges, links ativos, ícone de botão).

## 3. Tipografia

- Fonte: sans-serif geométrica/grotesk (ex: Inter, General Sans, Neue Montreal).
- Hierarquia:
  - **Display / H1**: 56–72px, bold (700–800), line-height ~1.05, tracking levemente negativo.
  - **H2 (títulos de seção)**: 32–40px, bold.
  - **Body**: 15–16px, regular, cor `--text-secondary`.
  - **Small/label** (ex: "Hey, I'm a", "#01 Brand Strategy"): 12–13px, uppercase ou sentence case, `--text-muted`, letter-spacing levemente aberto.
- Números/tags (`#01`, `#02`) em laranja, peso medium, pequenos.

## 4. Layout & Grid

- Container centralizado, max-width ~1200px, padding lateral generoso (80–120px desktop, 24px mobile).
- Hero: split assimétrico — texto à esquerda/topo, imagem grande (retrato) ocupando o centro-direita, sangrando até a borda do card.
- Seções empilhadas verticalmente com respiro grande entre elas (120–160px).
- Cards de imagem (portfolio/projetos) em grid de 3 colunas, cantos arredondados (16–20px), imagens em preto e branco para contraste com o resto colorido.

## 5. Componentes

**Header / Nav**
- Logo à esquerda (texto simples, bold).
- Links de nav centralizados/à direita, texto pequeno, cor branca 65% opacidade, hover 100%.
- Botão CTA em pill branco à extrema direita, texto preto + ícone de seta circular laranja.

**Botões**
- Primário: pill totalmente arredondado, fundo branco, texto preto, ícone circular laranja com seta embutido à direita.
- Sem botão secundário com borda — a hierarquia é feita por tamanho/posição, não por variantes.

**Badges/Tags numeradas**
- Formato `#01`, `#02` em laranja + label abaixo em branco. Usado para listar serviços/skills no hero.

**Logos de marcas ("Trusted by")**
- Faixa horizontal, ícone + nome, texto branco 70%, espaçados uniformemente, separador sutil de seção (borda 1px `rgba(255,255,255,0.08)`).

**Cards de imagem**
- Fundo levemente cinza claro por trás da imagem, cantos arredondados grandes, imagens em preto e branco, proporção retrato.

## 6. Estilo Visual Geral

- Cantos arredondados generosos em quase tudo (imagens, botões, cards): 16–999px (pill).
- Sem sombras pesadas — profundidade vem do contraste preto/branco e do gradiente do hero.
- Ícones minimalistas, line-based, sempre dentro de círculos pequenos.
- Uso de preto-e-branco (fotografia) como contraponto ao gradiente colorido do hero — cria hierarquia visual clara entre "seção de impacto" e "seção de conteúdo".
- Espaçamento é o protagonista: muito breathing room, poucos elementos por seção, texto curto e direto.

## 7. Tom & Copy

- Frases curtas, diretas, em primeira pessoa ("Hey, I'm a...", "Let's build something meaningful together").
- Headlines com quebra de linha proposital (2 linhas), peso bold forte.
- Microcopy de apoio em cinza claro, tom confiante e simples.