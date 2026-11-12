---
name: nabidka
description: Vytvoř nebo uprav webovou nabídku / pozvánku na plavbu (one-page HTML v designu web/offers, nasazení na Cloudflare Pages). Použij při zadání „udělej nabídku", „pozvánka na plavbu", „nová plavba na příští rok", „nabídka pro klienta", „uprav nabídku" nebo „nasaď nabídku".
---

# Nabídka / pozvánka na plavbu

Výstupem je **one-page HTML stránka** ve společném designu (`web/offers/_shared/offer.css`),
markdown verze v `trips/` a záznam v `data/trips.yaml`. Vzorem jsou hotové nabídky:

| Vzor | Kdy z něj vycházet |
|---|---|
| `web/offers/2028-usa/` | plavba jako posádka na SoulMate (Tonda kapitán), kompletní sekce vč. harmonogramu, rezervace, Good to know |
| `web/offers/2027-05-15-lavrion-rhodos/` | **česká veřejná pozvánka** (tykání, kapitán Tonda + posádka, 2 týdny, jednosměrná) |
| `web/offers/2028-usa-adel/` | full service na jiné lodi (posádka 3 lidi, cena za loď), galerie lodi, 3 karty posádky |

Nikdy nezačínej od nuly: zkopíruj bližší vzor a přepiš obsah.

## 1. Zadání — zjisti, než začneš psát

Co chybí v zadání, dohledej v `data/trips.yaml`, `CLAUDE.md`, `lod/`; teprve pak se zeptej (jednou, souhrnně):

- **Typ plavby** (`dovolena` / `tematicka-chlapy` / `pary` / `soukroma`) — určuje tón a posádku
- **Termín(y)** sobota–sobota, **destinace / trasa**, **loď** (SoulMate nebo jiná)
- **Cílovka a jazyk**: veřejná česká pozvánka (`lang="cs"`, tykání, „Ahóoj") vs. soukromá nabídka pro klienta (často EN, `noindex`)
- **Ceny**: cena kajuty / os., kitty (náklady na os.), záloha (standardně 300 €/os.), sleva příďových kajut (30 %)
- **Lektor** (Richard – MOJE SÍLA u `tematicka-chlapy`) a jeho role

Ceny, které nejsou potvrzené, piš jako `doplnit` (třída `td.tbc`) — **nikdy si je nevymýšlej**.

## 2. Struktura stránky

Pořadí sekcí (vynech, co nedává smysl, ale drž pořadí):

1. `header.hero` — tag (typ · rok), H1 s `<em>`, jedna věta, `hero-meta` (Kdy / Kde / Odkud), tlačítko na ceník
2. `section.intro` — „The idea": velká věta + 2–3 odstavce + fotka 4:5
3. `section.greece` — Proč Řecko: fakta, pás panoramat (`.strip`), 5 míst (`.places`) — fotky z `_shared/img/`
4. `section.crew` — posádka (`.crew-grid`, u 3 lidí `.crew-grid.three`), společná fotka `.team`
5. Den na lodi (`.day-grid`, 4 kroky) + mozaika fotek ze života (`.mosaic`, `.pano-wide`)
6. `.banner` — citát
7. `section.routes` — trasy (`.route-grid`, badge „nejlepší v červnu" atd.)
8. Loď — `.specs` (4 čísla), galerie (`.boat-grid`, u větší galerie `.boat-grid.adel`), 3 karty `.gtk-grid` (Comfort / Deck / Dinghy & toys)
9. `section.pricing#pricing` — tabulka termínů, `.bow` (příďové kajuty), `.incl-grid` (v ceně / kitty / není v ceně), `.compare` (odkaz na alternativní variantu)
10. Harmonogram (`.timeline`) + rezervace (`.steps`) v `.two`
11. `section.gtk` — Good to know (6 položek: doklady, vstup, zavazadla, zkušenosti, jídlo & diety, počasí)
12. `section.cta#contact` — mail + WhatsApp, podpis; `footer`

Typové rozdíly:
- **tematicka-chlapy**: posádka Tonda + Richard, program MOJE SÍLA (ranní cvičení na přídi, kruhy, téma týdne), vzor `templates/pozvanka-chlapy.md`
- **dovolena**: Tonda + přátelé, relax, bez lektora, vzor `templates/pozvanka.md`
- **soukroma**: loď pro skupinu na míru, cena za loď nebo za os. dle dohody

## 3. Design a soubory

- `index.html` obsahuje jen `<link rel="stylesheet" href="../_shared/offer.css">` a malý `<style>` s pozadím `.hero` a `.cta`. **Nové CSS** přidávej do `_shared/offer.css` jen když je obecně použitelné; jinak do stránky.
- Sdílené fotky: `../_shared/img/` — Řecko (`g-*`), život na lodi (`b-*`), SoulMate (salon, cabin, soulmate-ext, bay, freedom, tonda-sunset, crew = Tonda & Richard). Fotky použitelné i jinde → `_shared/img/`, jednorázové (jiná loď, klient) → `<nabídka>/img/`.
- Fotky zmenši před uložením: delší strana max 1800 px (panoramata šířka ~2200), JPEG ~200–400 kB:
  `sips -Z 1800 -s formatOptions 80 vstup.jpeg --out img/nazev.jpg`. Zdroj: `input/images/` (mimo git), Google Drive galerie (odkaz v `lod/soulmate.md`).
- Každá `<img>`: smysluplný `alt`, `loading="lazy"` (kromě hero).
- `<meta name="robots" content="noindex, nofollow">` u soukromých nabídek; u veřejných pozvánek ho vynech.
- Složka nabídky má `.pages-project` s názvem Cloudflare Pages projektu.

## 4. Data — drž v souladu

- `data/trips.yaml`: záznam s `id`, `nazev`, `typ`, `od`, `destinace`, `kapacita`, `stav`, ceny, `pozvanka: trips/<id>.md`, `web: web/offers/<id>`, `url:` (po nasazení).
- `trips/<id>.md`: markdown verze stejného obsahu (pro e-mail / WhatsApp). Změna obsahu = změna v HTML **i** md.
- Varianty téže nabídky (např. posádka vs. full service) se navzájem odkazují boxem `.compare` v obou HTML i md.

## 5. Kontrola před předáním

Projdi a výsledek napiš uživateli:

- [ ] Fakta o lodi jen z `lod/soulmate.md`, `lod/soulmate-manual.md` nebo zdroje v zadání — nic nedomýšlet (vybavení, rozměry, rok)
- [ ] Ceny sedí s `trips.yaml`; nepotvrzené = `doplnit`; žádné „doplnit" nezůstalo nechtěně ve veřejné verzi
- [ ] Termíny jsou sobota–sobota, dny v týdnu sedí s kalendářem daného roku
- [ ] Kontakt: amechura@outlook.cz, +420 605 206 526, WhatsApp `https://wa.me/420605206526`; platební údaje (IBAN) **nepatří** na web — posílají se s potvrzením rezervace
- [ ] `./deploy.sh <nabídka> --dry` projde (kontroluje chybějící soubory)
- [ ] Screenshot (headless Chrome) — zkontroluj hero, ceník, mobil:
  `"/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" --headless=new --hide-scrollbars --window-size=1280,9000 --screenshot=<scratchpad>/s.png file://$PWD/<nabídka>/index.html`
  Mobil: headless Chrome neumí okno užší než ~500 px (text pak falešně přetéká). Stránku vlož do
  `<iframe style="width:390px;height:2400px">` v pomocném HTML ve scratchpadu a vyfoť to (`--allow-file-access-from-files`).

## 6. Nasazení

Nasazuje se **až po výslovném souhlasu** uživatele (stránka je hned veřejně dostupná):

```bash
cd web/offers && ./deploy.sh <nabídka>
```

Nový projekt: `.pages-project` s novým názvem — první `wrangler pages deploy` ho založí (zeptá se na produkční větev → `main`).
Po nasazení zapiš `url:` do `trips.yaml` a commitni (`/git`).
