# Design sustav: "Skicirka"

Topli papir, tehnička mreža, odvažna tipografija i šarene bilješke pisane rukom, kao da je netko olovkom i flomasterom šarao po nacrtu.

**Inspiracija:** [Illoca na Awwwardsu](https://www.awwwards.com/sites/illoca) ([live stranica](https://illoca.unseen.co/), Unseen Studio). Preuzimamo atmosferu i principe, a ne njihov logo, tekstove, ilustracije ni komercijalne fontove.

| Od Illoce zadržavamo | Mijenjamo i dodajemo |
|---|---|
| krem papir s mrežom | jaču mrežu s "marginom" kao u bilježnici |
| kobaltno plavu kao glavnu boju | paletu od 6 flomaster boja |
| veliki, zbijeni grotesk naslov | rukom pisane akcente i škrabotine posvuda (ali s mjerom) |
| male mono oznake i gumbe | gumbe koji izgledaju zalijepljeno i "pritisnu se" |
| sitne rukom pisane bilješke uz naslov | strelice, zaokruživanja, podcrtavanja koja se iscrtavaju na scroll |
| ilustracije s rasterom (halftone) | duotone ilustracije u više kombinacija boja |

---

## 1. Principi

1. **Nacrt + šara.** Podloga je uredna (mreža, poravnanja, mono oznake). Kaos dolazi samo iz rukom crtanog sloja.
2. **Papir, ne ekran.** Nema čiste bijele ni čiste crne. Površine imaju zrno.
3. **Jedna sekcija, jedan glavni flomaster.** Boja ima puno na stranici, ali najviše 1 glavna + 1 pomoćna po ekranu.
4. **Ništa nije savršeno ravno.** Naljepnice i bilješke rotirane su od -4° do 4°. Tekst za čitanje je uvijek ravan.
5. **Šara ima posao.** Svaka strelica nešto pokazuje, svaki krug nešto ističe.

---

## 2. Boje

### Papir i tinta

| Token | Hex | Upotreba |
|---|---|---|
| `--paper` | `#FDF4E1` | glavna pozadina |
| `--paper-deep` | `#EADFC9` | sekcije s mrežom, kartice u pozadini |
| `--paper-card` | `#FFFBF3` | kartice, navigacija |
| `--grid` | `#D9CBAE` | linije mreže |
| `--ink` | `#2B2A2E` | tekst, naslovi |
| `--graphite` | `#5C5A60` | sporedni tekst, olovka |

### Brend

| Token | Hex | Upotreba |
|---|---|---|
| `--cobalt` | `#3B60C5` | glavna boja, linkovi, ilustracije |
| `--cobalt-deep` | `#1F356E` | tamne sekcije, footer, primarni gumb |

### Flomasteri

| Token | Hex | Ime | Najbolje za |
|---|---|---|---|
| `--tomato` | `#F0603A` | Rajčica | strelice, CTA detalji, ispravci |
| `--sun` | `#FFC933` | Marker žuta | highlighter, zvjezdice |
| `--grass` | `#2FA66A` | Trava | kvačice, "novo", uspjeh |
| `--bubblegum` | `#FF7EB6` | Žvaka | naljepnice, srca, zabavni akcenti |
| `--grape` | `#7B52D3` | Grožđe | zaokruživanja, AI značajke |
| `--sky` | `#59C3E8` | Nebo | selotejp, pozadine kartica |

### Pravila kontrasta

- Tekst za čitanje: samo `--ink`, `--graphite` ili `--cobalt-deep` na papiru, odnosno `--paper` na `--cobalt-deep`.
- `--cobalt` na `--paper` smije za linkove i tekst. `--paper` na `--cobalt` smije za tekst i gumbe.
- `--grape` na `--paper` smije za rukom pisane bilješke i tekst.
- Na `--paper-deep` su `--cobalt` i `--grape` samo za veliki tekst (od 24 px, ili od 19 px podebljano).
- `--sky` na `--cobalt` služi samo za ukrase, ne za tekst.
- `--tomato`, `--sun`, `--grass`, `--bubblegum` i `--sky` **nisu za sitan tekst na papiru**. Koriste se za crte, ispune i podloge ispod `--ink` teksta.
- Na `--cobalt-deep` za bilješke koristi `--sun`, `--bubblegum` ili `--sky`.

### Kombinacije po sekcijama

| Sekcija | Pozadina | Glavni flomaster | Pomoćni |
|---|---|---|---|
| Hero | `--paper-deep` + mreža | `--tomato` | `--cobalt` |
| Značajka 1 | `--paper` | `--grape` | `--sun` |
| Značajka 2 | `--paper-deep` | `--grass` | `--tomato` |
| Priča / pismo | `--cobalt-deep` | `--sun` | `--bubblegum` |
| Cijene | `--paper` + mreža | `--sun` | `--grass` |
| Footer | `--cobalt` | `--paper` (kreda) | `--sky` |

---

## 3. Tipografija

Svi fontovi su besplatni na Google Fonts i odabrani tako da podrže hrvatske znakove (č, ć, đ, š, ž).

| Uloga | Font | Zamjena za (original) | Kada |
|---|---|---|---|
| Display | **Schibsted Grotesk** 500–700 | F37 Analog | naslovi |
| Tekst | **Instrument Sans** 400–600 | Graphik | odlomci |
| Oznake | **Geist Mono** 400–600 | Geist Mono | navigacija, gumbi, brojevi |
| Kemijska | **Caveat** 500–700 | Architect Pro | bilješke uz naslove |
| Flomaster | **Caveat Brush** | — | kratki uzvici, 1–4 riječi |
| Olovka | **Shadows Into Light Two** | — | komentari na margini, potpisi |

```html
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Schibsted+Grotesk:wght@500;700&family=Instrument+Sans:wght@400;500;600&family=Geist+Mono:wght@400;500;600&family=Caveat:wght@500;700&family=Caveat+Brush&family=Shadows+Into+Light+Two&display=swap" rel="stylesheet">
```

### Ljestvica

| Token | Veličina | Line-height | Tracking |
|---|---|---|---|
| `--fs-hero` | `clamp(3.5rem, 9vw, 9rem)` | 0.9 | -0.02em |
| `--fs-h2` | `clamp(2.75rem, 6vw, 6rem)` | 0.92 | -0.015em |
| `--fs-h3` | `1.5rem` | 1.05 | -0.02em |
| `--fs-body` | `1.0625rem` | 1.5 | -0.01em |
| `--fs-label` | `0.75rem` | 1 | -0.02em |
| `--fs-note` | `clamp(1.25rem, 2vw, 1.75rem)` | 1.05 | 0 |

**Pravila za rukopis:** nikad za odlomke, nikad manje od 18 px, najviše ~8 riječi po bilješci, rotacija -6° do 6°.

---

## 4. CSS tokeni

```css
:root {
  --paper: #FDF4E1;
  --paper-deep: #EADFC9;
  --paper-card: #FFFBF3;
  --grid: #D9CBAE;
  --ink: #2B2A2E;
  --graphite: #5C5A60;

  --cobalt: #3B60C5;
  --cobalt-deep: #1F356E;

  --tomato: #F0603A;
  --sun: #FFC933;
  --grass: #2FA66A;
  --bubblegum: #FF7EB6;
  --grape: #7B52D3;
  --sky: #59C3E8;

  --font-display: "Schibsted Grotesk", system-ui, sans-serif;
  --font-body: "Instrument Sans", system-ui, sans-serif;
  --font-mono: "Geist Mono", ui-monospace, monospace;
  --font-pen: "Caveat", cursive;
  --font-marker: "Caveat Brush", cursive;
  --font-pencil: "Shadows Into Light Two", cursive;

  --fs-hero: clamp(3.5rem, 9vw, 9rem);
  --fs-h2: clamp(2.75rem, 6vw, 6rem);
  --fs-h3: 1.5rem;
  --fs-body: 1.0625rem;
  --fs-label: 0.75rem;
  --fs-note: clamp(1.25rem, 2vw, 1.75rem);

  --space-1: 0.25rem;
  --space-2: 0.5rem;
  --space-3: 1rem;
  --space-4: 1.5rem;
  --space-5: 2.5rem;
  --space-6: 4rem;
  --space-7: 7rem;
  --space-8: 11rem;

  --radius-sm: 3px;
  --radius-md: 6px;
  --shadow-paper: 6px 6px 0 rgb(43 42 46 / 0.12);
  --border-thin: 1px solid rgb(43 42 46 / 0.28);

  --grid-size: 30px;
  --ease-out: cubic-bezier(0.22, 1, 0.36, 1);
  --ease-boing: cubic-bezier(0.34, 1.56, 0.64, 1);
}

body {
  background: var(--paper);
  color: var(--ink);
  font: 400 var(--fs-body)/1.5 var(--font-body);
}

h1, h2, h3 {
  font-family: var(--font-display);
  font-weight: 500;
  text-wrap: balance;
}
h1 { font-size: var(--fs-hero); line-height: 0.9;  letter-spacing: -0.02em; }
h2 { font-size: var(--fs-h2);   line-height: 0.92; letter-spacing: -0.015em; }
h3 { font-size: var(--fs-h3);   line-height: 1.05; letter-spacing: -0.02em; }
```

---

## 5. Teksture

### Mreža (milimetarski papir)

```css
.grid-paper {
  background-color: var(--paper-deep);
  background-image:
    linear-gradient(to right,  var(--grid) 1px, transparent 1px),
    linear-gradient(to bottom, rgb(217 203 174 / 0.5) 1px, transparent 1px);
  background-size: var(--grid-size) var(--grid-size);
}

/* crvena margina kao u bilježnici */
.grid-paper--margin { position: relative; }
.grid-paper--margin::before {
  content: "";
  position: absolute;
  inset: 0 auto 0 clamp(1rem, 6vw, 6rem);
  width: 2px;
  background: var(--tomato);
  opacity: 0.45;
}
```

### Zrno papira

```css
.grain::after {
  content: "";
  position: fixed;
  inset: 0;
  z-index: 100;
  pointer-events: none;
  opacity: 0.18;
  mix-blend-mode: multiply;
  background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='200' height='200'%3E%3Cfilter id='n'%3E%3CfeTurbulence type='fractalNoise' baseFrequency='.85' numOctaves='3' stitchTiles='stitch'/%3E%3CfeColorMatrix type='saturate' values='0'/%3E%3C/filter%3E%3Crect width='100%25' height='100%25' filter='url(%23n)'/%3E%3C/svg%3E");
}
```

---

### Točkasta ploča (whiteboard)

Radna ploča u aplikaciji koristi **točkice umjesto crta**. Mreža s crtama ostaje samo za marketinške stranice.

```css
.board {
  background-color: var(--paper);
  background-image: radial-gradient(circle, #BFAF8E 1.4px, transparent 1.9px);
  background-size: 24px 24px;
}
```

Crtež ide na prozirni `<canvas>` iznad pozadine, pa gumica ne briše točkice.

---

## 6. Scribbles (rukom crtani sloj)

Ovo je ono po čemu se dizajn razlikuje od originala.

### 6.1 Tri alata

| Alat | Debljina | Izgled | Boje |
|---|---|---|---|
| **Olovka** | 1.5–2 px | zrnata, blijeđa, može dvostruki potez | `--graphite` |
| **Kemijska** | 2.5–3 px | glatka, puna | `--cobalt`, `--grape`, `--ink` |
| **Flomaster** | 7–14 px | debeo, okrugli vrhovi, preklapa se | `--tomato`, `--sun`, `--grass`, `--bubblegum` |

### 6.2 Filteri (ubaciti jednom, na vrh `<body>`)

```html
<svg width="0" height="0" style="position:absolute" aria-hidden="true">
  <!-- olovka: drhtava i zrnata crta -->
  <filter id="pencil" x="-10%" y="-20%" width="120%" height="140%">
    <feTurbulence type="fractalNoise" baseFrequency="0.8" numOctaves="2" seed="3" result="noise"/>
    <feDisplacementMap in="SourceGraphic" in2="noise" scale="3"/>
  </filter>
  <!-- flomaster: blago neravan rub -->
  <filter id="marker" x="-10%" y="-20%" width="120%" height="140%">
    <feTurbulence type="fractalNoise" baseFrequency="0.05" numOctaves="2" seed="8" result="noise"/>
    <feDisplacementMap in="SourceGraphic" in2="noise" scale="4"/>
  </filter>
</svg>
```

### 6.3 Osnovne klase

```css
.scribble {
  display: block;
  overflow: visible;
  fill: none;
  stroke: var(--c, var(--tomato));
  stroke-linecap: round;
  stroke-linejoin: round;
  pointer-events: none;
}
.scribble--pencil { stroke-width: 1.8; filter: url(#pencil); --c: var(--graphite); opacity: 0.85; }
.scribble--pen    { stroke-width: 2.8; }
.scribble--marker { stroke-width: 9;   filter: url(#marker); }

/* iscrtavanje: svaka <path> mora imati pathLength="1" */
.draw path {
  stroke-dasharray: 1 1;
  stroke-dashoffset: 1;
  opacity: 0;
  transition:
    stroke-dashoffset 0.9s var(--ease-out) var(--delay, 0s),
    opacity 0s linear var(--delay, 0s);
}
.draw.is-visible path { stroke-dashoffset: 0; opacity: 1; }

@media (prefers-reduced-motion: reduce) {
  .draw path { stroke-dashoffset: 0; opacity: 1; transition: none; }
}
```

```js
const io = new IntersectionObserver((entries) => {
  for (const e of entries) {
    if (!e.isIntersecting) continue;
    e.target.classList.add("is-visible");
    io.unobserve(e.target);
  }
}, { threshold: 0.6 });

document.querySelectorAll(".draw").forEach((el) => io.observe(el));
```

### 6.4 Biblioteka šara

```html
<!-- 1. valovito podcrtavanje -->
<svg class="scribble scribble--marker draw" viewBox="0 0 300 30" width="300" aria-hidden="true">
  <path pathLength="1" d="M6 20 C 50 8, 92 26, 140 16 S 232 8, 294 17"/>
</svg>

<!-- 2. dvostruko podcrtavanje olovkom -->
<svg class="scribble scribble--pencil draw" viewBox="0 0 300 30" width="300" aria-hidden="true">
  <path pathLength="1" d="M5 12 C 90 7, 200 9, 295 6"/>
  <path pathLength="1" d="M22 22 C 110 17, 190 21, 278 16" style="--delay:.35s"/>
</svg>

<!-- 3. zaokruživanje riječi -->
<svg class="scribble scribble--pen draw" style="--c:var(--grape)" viewBox="0 0 240 100" width="240" aria-hidden="true">
  <path pathLength="1" d="M168 14 C 98 2, 14 18, 10 52 C 6 88, 98 96, 160 88 C 220 80, 242 52, 222 30 C 202 9, 134 6, 78 18"/>
</svg>

<!-- 4. strelica s petljom -->
<svg class="scribble scribble--pen draw" viewBox="0 0 160 100" width="160" aria-hidden="true">
  <path pathLength="1" d="M8 20 C 40 4, 86 14, 82 44 C 78 70, 48 56, 64 40 C 86 20, 122 44, 142 78"/>
  <path pathLength="1" d="M122 72 L 143 80 L 146 57" style="--delay:.7s"/>
</svg>

<!-- 5. zvjezdica / bljesak -->
<svg class="scribble scribble--pen draw" style="--c:var(--sun)" viewBox="0 0 60 60" width="60" aria-hidden="true">
  <path pathLength="1" d="M30 5 C 31 20, 33 26, 55 30 C 35 33, 32 38, 30 55 C 27 38, 24 33, 5 30 C 24 27, 28 22, 30 5"/>
</svg>

<!-- 6. kvačica -->
<svg class="scribble scribble--marker draw" style="--c:var(--grass)" viewBox="0 0 60 50" width="48" aria-hidden="true">
  <path pathLength="1" d="M7 27 C 14 31, 18 36, 22 42 C 30 26, 40 15, 54 6"/>
</svg>

<!-- 7. srce -->
<svg class="scribble scribble--pen draw" style="--c:var(--bubblegum)" viewBox="0 0 70 60" width="56" aria-hidden="true">
  <path pathLength="1" d="M35 52 C 6 34, 4 10, 20 8 C 30 7, 35 16, 35 21 C 37 11, 46 5, 55 9 C 70 18, 60 38, 31 55"/>
</svg>

<!-- 8. žvrljotina (prekrižena riječ) -->
<svg class="scribble scribble--pen draw" viewBox="0 0 200 40" width="200" aria-hidden="true">
  <path pathLength="1" d="M5 24 L 60 12 L 40 30 L 112 12 L 90 31 L 160 13 L 142 28 L 196 17"/>
</svg>

<!-- 9. spirala -->
<svg class="scribble scribble--pencil draw" viewBox="0 0 80 80" width="72" aria-hidden="true">
  <path pathLength="1" d="M40 40 C 46 36, 48 48, 38 48 C 26 47, 27 28, 43 28 C 62 29, 61 59, 37 59 C 12 58, 13 18, 45 16 C 70 16, 76 42, 68 56"/>
</svg>
```

### 6.5 Highlighter iza teksta

```css
.hl {
  --c: var(--sun);
  background: linear-gradient(104deg,
    transparent 0.5%, var(--c) 2.5%,
    var(--c) 96%, transparent 99%)
    0 70% / 100% 62% no-repeat;
  padding: 0 0.2em;
  box-decoration-break: clone;
  -webkit-box-decoration-break: clone;
}
.hl--pink  { --c: rgb(255 126 182 / 0.55); }
.hl--sky   { --c: rgb(89 195 232 / 0.55); }
.hl--grass { --c: rgb(47 166 106 / 0.35); }
```

### 6.6 Rukom pisana bilješka

```css
.note {
  font: 700 var(--fs-note)/1.05 var(--font-pen);
  color: var(--c, var(--cobalt));
  rotate: var(--r, -4deg);
  display: inline-block;
}
.note--marker { font-family: var(--font-marker); font-weight: 400; }
.note--pencil { font-family: var(--font-pencil); font-weight: 400; --c: var(--graphite); }
```

### 6.7 Doziranje

- Po ekranu: **najviše 5 šara**, od toga najviše 2 flomasterske.
- Šara ne smije prekriti tekst za čitanje ni gumb.
- Uvijek `aria-hidden="true"` na ukrasima. Ako bilješka nosi informaciju, mora biti pravi tekst.
- Ne ponavljati istu šaru dvaput jednu do druge. Zrcaliti ili rotirati.
- Na mobitelu sakriti margin bilješke i ostaviti 2–3 šare po ekranu.

---

## 7. Layout

- **Grid:** 12 stupaca, razmak 24 px, maksimalna širina 1440 px, vanjski rub `clamp(1rem, 3vw, 2.5rem)`.
- **Mobitel (< 768 px):** 4 stupca, razmak 16 px.
- **Vertikalni ritam:** između sekcija `--space-7` do `--space-8`.
- **Margine su za šaranje:** vanjski stupci ostaju većinom prazni za bilješke i strelice.
- **Kutovi ekrana:** sitne mono oznake (koordinate gore lijevo, e-mail gore desno).
- **Prijelazi sekcija:** sljedeća sekcija klizi preko prethodne, ponekad ukoso (2–4°) ili s rubom poderanog papira.

---

## 8. Komponente

### 8.1 Navigacija

Mala lebdeća "kartica" centrirana na vrhu, s pomaknutom sjenom.

```css
.nav {
  position: fixed; top: var(--space-3); left: 50%; translate: -50% 0;
  display: flex; align-items: center; gap: var(--space-4);
  padding: var(--space-2) var(--space-2) var(--space-2) var(--space-3);
  background: var(--paper-card);
  border: var(--border-thin);
  border-radius: var(--radius-sm);
  box-shadow: var(--shadow-paper);
  font: 500 var(--fs-label) var(--font-mono);
  white-space: nowrap;
  z-index: 50;
}
.nav a { color: inherit; text-decoration: none; }
.nav a:not(.btn):hover { text-decoration: underline wavy var(--tomato); text-underline-offset: 6px; }
```

Na mobitelu: logo, CTA i "Menu"; linkovi idu u izbornik preko cijelog ekrana, napisani velikim `--font-marker`.

### 8.2 Gumbi

```css
.btn {
  display: inline-flex; align-items: center; gap: var(--space-2);
  padding: 0.85rem 1.25rem;
  font: 600 var(--fs-label) var(--font-mono);
  color: var(--paper); background: var(--cobalt-deep);
  border: 1.5px solid var(--ink);
  border-radius: var(--radius-sm);
  box-shadow: 4px 4px 0 var(--c, var(--tomato));
  cursor: pointer;
  transition: translate 0.15s var(--ease-out), box-shadow 0.15s var(--ease-out);
}
.btn:hover  { translate: -2px -2px; box-shadow: 6px 6px 0 var(--c, var(--tomato)); }
.btn:active { translate: 4px 4px;   box-shadow: 0 0 0 var(--c, var(--tomato)); }
.btn:focus-visible { outline: 3px dashed var(--grape); outline-offset: 5px; }

.btn--ghost { background: var(--paper-card); color: var(--ink); --c: var(--sun); }
```

### 8.3 Kartica sa selotejpom

```css
.card {
  position: relative;
  padding: var(--space-5) var(--space-4) var(--space-4);
  background: var(--paper-card);
  border: var(--border-thin);
  border-radius: var(--radius-md);
  box-shadow: var(--shadow-paper);
  rotate: var(--r, 0deg);
  transition: rotate 0.35s var(--ease-boing), translate 0.35s var(--ease-boing);
}
.card::before {
  content: "";
  position: absolute; top: -12px; left: 50%;
  width: 96px; height: 26px;
  translate: -50% 0; rotate: -3deg;
  background: var(--tape, var(--sky));
  opacity: 0.7;
}
.card:hover { rotate: 0deg; translate: 0 -4px; }
```

Za red od tri kartice: `--r` = `-1.5deg`, `0.5deg`, `1.5deg`; `--tape` = `--sky`, `--bubblegum`, `--sun`.

### 8.4 Naljepnica (badge)

```css
.sticker {
  display: inline-block;
  padding: 0.35em 0.8em;
  font: 400 1.25rem/1 var(--font-marker);
  color: var(--ink);
  background: var(--c, var(--sun));
  border: 2px solid var(--ink);
  border-radius: 255px 15px 225px 15px / 15px 225px 15px 255px; /* rukom crtan rub */
  rotate: var(--r, -5deg);
}
```

### 8.5 Naslov značajke

```
01  ── mono broj
Skice, prevedene!   ── .note (Caveat), boja sekcije
Pametna skica       ── h2, jedna riječ zaokružena šarom #3
[ Pogledaj demo ]   ── .btn
```

### 8.6 Cijene

- Tri kartice na mreži, srednja istaknuta naljepnicom "najbolji izbor!" i strelicom #4.
- Stavke popisa imaju kvačicu #6 umjesto točke.
- Cijena u `--font-display`, jedinica u `--font-mono`.

### 8.7 FAQ

Redovi odvojeni olovkom crtanom linijom. Umjesto `+` stoji rukom crtani plus koji se rotira u `×`. Koristiti `<details>` i `<summary>`.

### 8.8 Footer

Pozadina `--cobalt`, linijski (wireframe) crtež kao "kreda" i golemo ime brenda u `--cobalt-deep`, odrezano donjim rubom. Linkovi u `--paper`, naslovi stupaca u mono fontu na `--cobalt-deep` pločici sa `--sky` tekstom.

---

## 9. Ilustracije i slike

- **Duotone s rasterom:** dvije boje po ilustraciji (npr. `--cobalt` + `--paper-deep`, `--grape` + `--bubblegum`, `--cobalt-deep` + `--sun`).
- Plošne sjene, oštri rubovi, vidljivo zrno ili točkasti raster.
- Teme: radni stol, nacrti, tlocrti, izometrijski objekti, ruke koje crtaju.
- Preko ilustracija idu šare i bilješke koje komentiraju detalje.

---

## 10. Animacije

| Efekt | Trajanje | Detalj |
|---|---|---|
| Iscrtavanje šare | 0.9 s | kad uđe u vidno polje, nakon naslova (`--delay: .3s`) |
| "Disanje" crteža | 0.6 s loop | izmjena 2–3 `seed` vrijednosti filtera, samo na 1 elementu |
| Hover na kartici | 0.35 s | ispravi se i digne, `--ease-boing` |
| Ulaz naslova | 0.8 s | red po red odozdo |
| Scroll scene | vezano uz scroll | ilustracija se širi s okvira na cijeli ekran |
| Tekst gumba | 0.3 s | tekst se zarola prema gore, kopija dolazi odozdo |

Uz `prefers-reduced-motion` sve šare su odmah iscrtane i nema petlji ni scroll scena.

---

### Razmišljanje: Rubikova kocka od točkica

Dok virtualni učenik "razmišlja", prikazuje se jednobojna kocka od točkica. Radni primjer je klasa `DotCube` u [prototip.html](prototip.html).

| Svojstvo | Vrijednost |
|---|---|
| Građa | 6 strana × 9 točkica |
| Boje | samo svijetle točke `#F4F4F5` na `#2F2F31`; dubina se vidi iz veličine i prozirnosti |
| Okretanje cijele kocke | stalna rotacija oko okomite osi uz blago njihanje |
| Potezi | slojevi se okreću za 90°, 0.34 s po potezu |
| "Rješavanje" | 7 nasumičnih poteza, zatim isti potezi unatrag |
| Veličina | 76 px u oblačiću, 40 px kao avatar |
| Mirovanje | avatar se samo polako vrti, bez poteza |
| Smanjeno kretanje | kocka stoji; ostaje tekst što se radi |

Uz kocku uvijek ide kratak tekst, npr. "tražim temelj u grafu znanja…".

---

## 11. Primjer: hero

```html
<section class="grid-paper grid-paper--margin hero">
  <p class="note note--pencil" style="--r:-8deg">za one koji crtaju</p>

  <h1>
    Ideje brže od
    <span class="hero__word">
      olovke
      <svg class="scribble scribble--marker draw" viewBox="0 0 300 30" aria-hidden="true">
        <path pathLength="1" style="--delay:.4s" d="M6 20 C 50 8, 92 26, 140 16 S 232 8, 294 17"/>
      </svg>
    </span>
  </h1>

  <p class="note" style="--c:var(--grape); --r:5deg">(i od flomastera!)</p>
  <p>Skiciraj, <span class="hl">označi</span> i pretvori u plan.</p>
  <a class="btn" href="#">Isprobaj besplatno</a>
</section>
```

```css
.hero {
  min-height: 100svh;
  display: grid; place-content: center; justify-items: center;
  gap: var(--space-4);
  padding: var(--space-8) var(--space-4) var(--space-7);
  text-align: center;
}
.hero h1 { max-width: 11ch; margin: 0; }
.hero__word { position: relative; display: inline-block; }
.hero__word .scribble { position: absolute; left: 0; top: 88%; width: 100%; }
```

---

## 12. Da / Ne

| Da | Ne |
|---|---|
| krem papir i tamna tinta | `#FFFFFF` pozadina i `#000000` tekst |
| šare koje nešto pokazuju | šare kao tapeta |
| 1 + 1 flomaster po ekranu | svih 6 boja odjednom |
| oštri kutovi i pomaknute sjene | mekane zamućene sjene i veliki radijusi |
| rukopis za kratke bilješke | rukopis za odlomke i forme |
| gradijent samo za highlighter i mrežu | "AI" ljubičasti gradijenti |

---

## 13. Prompt za AI alate

> Izradi landing stranicu prema `design.md`: topli krem papir s mrežom, kobaltno plava kao glavna boja, veliki grotesk naslovi, male mono oznake, te šareni rukom crtani SVG elementi (olovka, kemijska, flomaster) koji se iscrtavaju na scroll. Koristi isključivo tokene i komponente iz dokumenta. Najviše 5 šara po ekranu.
