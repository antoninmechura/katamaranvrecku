# Návrh systému: SoulMate Sailing Agent

**Autor návrhu:** Claude Sonnet 4.6  
**Datum:** 2026-07-16  
**Kontext:** Analýza dokumentů v `input/` (2025–2026) + web https://www.plavbastondou.cz/

---

## Co existuje dnes

Z dokumentů vyplývá, že Tonda provozuje **5–7 plaveb ročně** na katamaránu SoulMate (Lagoon 450F) v Řecku (Saronský záliv, Kyklády, Sporády). Pro každou plavbu vznikají tyto dokumenty:

| Dokument | Formát | Obsah |
|----------|--------|-------|
| Pozvánka | Word/PDF | Popis plavby, termín, cena, platební info |
| Crewlist | Word | Officiální formulář řeckých úřadů s pasy posádky |
| Nákupní seznam | Excel | Nákupy potravin a vybavení |
| Kalkulace | Excel | Výpočet nákladů (pronájem, palivo, jídlo, letenky…) |
| Jídelníček | Excel | Plán jídel na týden |

**Současné problémy:**
- Každá pozvánka se tvoří manuálně v Wordu od začátku
- Sdílení přes Google Drive (dlouhé, nesdílné URL; nutnost editovat přístupová práva)
- Crewlist je Excel + Word ručně vyplňován
- Žádná evidence plateb a obsazenosti
- Žádný veřejný web — lidé dostanou PDF e-mailem

---

## Navrhovaná architektura

### Základní princip

```
Vstup (chat s agentem nebo YAML)
    ↓
Agent (Claude API) vygeneruje markdown soubory
    ↓
Git push → GitHub → GitHub Pages (web)
    ↓
Tonda pošle link: https://soulmate.cz/trips/2026-sporady/
```

Každá plavba = jeden markdown soubor. Web se aktualizuje automaticky při každém pushnutí.

---

## Struktura repozitáře

```
boatai/
├── CLAUDE.md                      # Instrukce pro agenta
├── doc/
│   └── navrh.md                   # Tento dokument
│
├── data/
│   └── trips.yaml                 # Master evidence plaveb
│
├── trips/                         # Jedna pozvánka = jeden .md soubor
│   ├── 2025-05-17-saronsky.md
│   ├── 2025-08-02-naphlio.md
│   ├── 2025-08-30-kykladey.md
│   ├── 2025-10-18-sporady.md
│   ├── 2026-05-02-saronsky.md
│   ├── 2026-06-13-mamma-mia.md
│   └── 2026-10-23-rijen.md
│
├── lod/
│   └── soulmate.md                # Statický popis lodi (jednou napsán, recyklován)
│
├── templates/
│   ├── pozvanka.md                # Šablona pozvánky
│   └── crewlist.md                # Šablona crewlistu
│
├── input/                         # Původní soubory (archiv, nemazat)
│   ├── 2025/
│   └── 2026/
│
└── web/                           # MkDocs konfigurace
    ├── mkdocs.yml
    └── docs/
        ├── index.md               # Přehled všech plaveb
        ├── trips/                 # Symlinky nebo kopie z trips/
        └── lod/
```

---

## Datový model (`data/trips.yaml`)

```yaml
trips:
  - id: 2026-06-13-sporady
    nazev: "Mamma Mia – Sporády"
    od: 2026-06-13
    do: 2026-06-27
    destinace: Sporády (Skopelos, Skiathos, Alonissos)
    kapacita: 10
    obsazenost: 4
    stav: otevreno          # otevreno | plno | uzavreno
    cena_kajuta_eur: 1560
    naklady_os_eur: 350
    crew:
      - jmeno: Antonín Měchura
        role: kapitan
        email: amechura@outlook.cz
      - jmeno: ...
        zaloha_zaplacena: true
        zbytek_zaplacen: false
```

---

## Agent: co umí

### 1. Vytvoření nové pozvánky

```
Uživatel: "Vytvoř pozvánku na plavbu do Kyklád, 15.–22. září 2026, cena 1380 EUR za kajutu"
Agent: → vygeneruje trips/2026-09-15-kykladay.md ze šablony
       → zobrazí náhled
       → po schválení pushne na GitHub → web se aktualizuje
       → připraví draft e-mailu s odkazem
```

### 2. Správa crewlistu

```
Uživatel: "Přidej do plavby Sporády Petra Nováka, narozen 12.3.1980, pas AB123456"
Agent: → aktualizuje crewlist v trips/2026-06-13-sporady/crewlist.md
       → zkontroluje, zda je vše vyplněno pro řecký formulář
       → vygeneruje PDF crewlist připravený k podpisu
```

### 3. Kalkulace nákladů

```
Uživatel: "Kolik vyjde Sporády pokud bude 8 lidí?"
Agent: → načte data z trips.yaml + šablonu kalkulace
       → spočítá: pronájem / 8, palivo, jídlo, letenky…
       → zobrazí přehled EUR/os a CZK/os
```

### 4. Přehled obsazenosti

```
Uživatel: "Jaké plavby mám plánované na 2026 a kolik je kde volných míst?"
Agent: → přečte trips.yaml → formátovaný přehled
```

### 5. Sledování plateb

```
Uživatel: "Marek Horák zaplatil zálohu za Sporády"
Agent: → označí v trips.yaml zaloha_zaplacena: true
       → zobrazí zbývající platby pro danou plavbu
```

---

## Webová publikace

**Doporučení: MkDocs Material + GitHub Pages**

- **Proč MkDocs Material:** Elegantní, rychlý, markdown-native, search, mobile-friendly. Výsledek vypadá profesionálně.
- **Proč GitHub Pages:** Zdarma, automatický deploy při `git push`, stabilní URL
- **Alternativa:** Obsidian Publish (~8 USD/měsíc) — pokud nechceš řešit GitHub vůbec

Výsledná URL:
```
https://mechura.github.io/soulmate/              ← přehled plaveb
https://mechura.github.io/soulmate/trips/sporady/ ← konkrétní pozvánka
```

Nebo s vlastní doménou (cca 200 Kč/rok):
```
https://soulmate-sailing.cz/trips/sporady/
```

### Co vidí lidé na webu

Každá pozvánka = jedna stránka s:
- Termín, destinace, volná místa (badge: VOLNO / PLNO)
- Popis trasy a zastávek
- Fotky (z Google Drive embed nebo GitHub)
- Ceník a kalkulace
- Jak se přihlásit (tlačítko mailto nebo WhatsApp link)
- Info o lodi (společná stránka)

---

## Implementační plán (navrhované pořadí)

### Fáze 1 – Základ (teď, bez kódu)
1. Vytvořit strukturu adresářů
2. Převést existující pozvánky do `trips/*.md` (markitdown)
3. Napsat `lod/soulmate.md` (jednou, pak se jen linkuje)
4. Vytvořit šablonu `templates/pozvanka.md`
5. Vytvořit `data/trips.yaml` s evidencí

### Fáze 2 – Web
6. Nainstalovat MkDocs Material
7. Nakonfigurovat `web/mkdocs.yml`
8. Napojit na GitHub Pages (po přidání na GitHub)

### Fáze 3 – Agent
9. Python skript `agent.py` s příkazy: `new-trip`, `crewlist`, `kalkulace`, `publish`
10. Napojení na Claude API (claude-sonnet-4-6)
11. Volitelně: napojení na Gmail pro draft e-mailů

### Fáze 4 – Rozšíření (later)
- Formulář pro přihlášení (Google Forms → automatický update trips.yaml)
- Automatické připomínky plateb (e-mail/WhatsApp)
- Integrace s Revolut API pro ověření plateb

---

---

## Tématické plavby pro chlapy (s Richardem Gonzorem)

### Kontext

Web plavbastondou.cz ukazuje, že projekt má historicky tři linie:
1. **Plavba s Tondou** — přátelé, relax (stále aktivní)
2. **Plavba s Richardem – Cesta šamana** — osobní rozvoj pro muže i ženy (zastaralé, neoferujeme)
3. **Plavba s Ivem – Pro páry** — práce se vztahem (neaktivní)

Nová linie: **Tématické plavby pro chlapy** — Tonda + Richard, cíleně pro muže.

### Proč je to jiný produkt než klasická dovolená

| | Klasická plavba | Tématická pro chlapy |
|--|----------------|----------------------|
| Cílová skupina | Kdokoliv | Muži |
| Program | Moře, zátoky, taverny | Moře + ranní ritual + workshop |
| Komunikace | „Pojďte si odpočinout" | „Vypni, dobij, srovnej si hlavu" |
| Kapacita | 8–10 lidí | 6–8 (záměrně menší) |
| Cena | Pronájem + náklady | Pronájem + náklady + honorář lektora |
| Šablona | `templates/pozvanka.md` | `templates/pozvanka-chlapy.md` |

### Cenový model pro tématické plavby

Richard dostává honorář nad rámec ceny lodi. Doporučené řešení:
- Tonda fakturuje loď a náklady standardně
- Richard fakturuje svůj lektor fee zvlášť (nebo Tonda zahrne do celkové ceny a Richardovi pošle jeho část)
- **Odhad přirážky za lektora:** 200–400 EUR/os (závisí na domluvě s Richardem)

### Návrhy témat pro první sezónu

| Téma | Obsah | Poznámka |
|------|-------|----------|
| **MOJE SÍLA** | Richardův program — tělo, mysl, duše | Přirozený start, Richard ho zná |
| **Mužský kruh na moři** | Sdílení, rituál, příroda jako zrcadlo | Bez pomůcek, čistě atmosféra |
| **Přerod** | Pro muže ve zlomovém životním období (50+) | Spojit s Krétou nebo Dodekanezy |
| **Detox a pohyb** | Půst/lehká strava + ranní trénink s Richardem | Pro muže co chtějí fyzickou složku |

### Co musí mít pozvánka pro chlapy (vs. klasická)

- Jasně říct, že to **není seminář ani workshop** — to lidi odradí
- Říct to jazykem chlapů: „vypni", „přestaneš řešit blbosti", „parta, se kterou se dá mluvit"
- Zdůraznit moře jako prostředí — ne jako dopravu na workshop
- Nezahlcovat detaily programu — „uvidíš až tam" funguje lépe než rozpis každé hodiny

### Distribuce a marketing pro tématické plavby

Na rozdíl od klasické plavby (Tondova síť přátel) je třeba oslovit nové lidi:
- Richardova síť (lidé z programu MOJE SÍLA, jeho sociální sítě)
- Specifická URL: `/trips/chlapy/` nebo `/pro-chlapy/`
- Tón: kratší, razantnější, bez omlouvání
- Vhodné kanály: Instagram (Richard), e-mailový seznam, osobní doporučení

---

## Otevřené otázky pro Tondu

1. **Doména:** Chceš vlastní doménu (soulmate-sailing.cz nebo plavbastondou.cz) nebo ti stačí github.io URL?
2. **Soukromí:** Mají být pozvánky veřejné (kdokoliv s odkazem) nebo chceš nějakou ochranu heslem?
3. **Crewlist:** Chceš generovat PDF crewlist přímo z dat, nebo stačí mít data v markdown a PDF generovat ručně?
4. **Platby:** Chceš evidovat platby jen v YAML souboru, nebo napojit na Revolut/FIO API?
5. **Fotky:** Odkud budou pocházet? Google Drive embed nebo uploadovat do repozitáře?
6. **Richard:** Jaký bude honorář lektora? Fakturuje si sám, nebo přes tebe?
7. **Termíny s Richardem:** Kdy chcete první plavbu pro chlapy? Máte domluvený termín?
8. **plavbastondou.cz:** Chceš starý web zachovat, přesměrovat na nový, nebo ho smazat?
