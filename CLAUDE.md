# SoulMate Sailing – projekt pro agenta

## Kontext

Tonda Měchura organizuje skupinové plavby v Řecku na katamaránu **SoulMate** (Lagoon 450F).
Provozuje 5–7 plaveb ročně (maj, červen, srpen, říjen). Lodí kotvícím je **Olympic Marina, Lavrion, molo P2**.

Web projektu (zastaralý, ale jako zdroj info): https://www.plavbastondou.cz/

Tento repozitář obsahuje všechna data a nástroje pro správu plaveb:
- Evidence plaveb a posádky
- Generování pozvánek (web)
- Crewlisty pro řecké úřady
- Kalkulace nákladů

## Typy plaveb

Existují čtyři typy plaveb — každý má vlastní šablonu pozvánky a odlišný způsob komunikace:

| Typ | Klíčové slovo v `trips.yaml` | Popis |
|-----|------------------------------|-------|
| Klasická dovolená | `dovolena` | Tonda + přátelé, relax, řecké ostrovy, bez lektora |
| Tématická pro chlapy | `tematicka-chlapy` | Tonda + Richard Gonzor, program pro muže (MOJE SÍLA) |
| Pro páry | `pary` | Tonda + Ivo Janeček, rozvoj vztahu (historicky, nyní neaktivní) |
| Soukromá | `soukroma` | Objednávka lodi na míru |

**Aktuální priorita:** Rozvíjet tématické plavby pro chlapy s Richardem.

## Loď

- Jméno: **SoulMate**
- Typ: Katamarán Lagoon 450F, rok výroby 2018
- Kapacita: 10 osob (4 kajuty + 2 příďové kajutky)
- Charter: https://www.multihull-yachting.com
- Kotviště: Olympic Marina, Lavrion, molo P2

## Tým

### Antonín (Tonda) Měchura – kapitán
- Průvodce, osobní kouč a kapitán lodi
- Motto: „Pomáhám lidem plout správným směrem na moři i v životě."
- E-mail: amechura@outlook.cz | Tel: +420 605 206 526
- Revolut: @antonip8b4 | FIO EUR: CZ94 2010 0000 0023 0220 0859 | FIO CZK: 2002124065/2010

### Richard Gonzor – lektor (tématické plavby pro chlapy)
- Průvodce, mentor, trenér bojových sportů (25+ let)
- Program **MOJE SÍLA** — propojení těla, mysli a duše
- Zaměření: muži, emoční zdraví, životní síla, vnitřní energie
- Web: viz https://www.plavbastondou.cz/richard

### Ivo Janeček – lektor (plavby pro páry, nyní neaktivní)
- Osobní a týmový kouč, firewalking od 1999
- Metody: koučink, holotropní dýchání, šamanismus, hluboká psychoterapie
- Zaměření: páry, mužský a ženský princip, komunikace, sexualita
- Web: viz https://www.plavbastondou.cz/ivo

## Struktura repozitáře

```
boatai/
├── CLAUDE.md          # Tento soubor
├── doc/navrh.md       # Architektonický návrh systému
├── data/trips.yaml    # Evidence všech plaveb (source of truth)
├── trips/             # Markdown pozvánky (jedna na plavbu)
├── lod/               # Statický popis lodi
├── templates/         # Šablony
├── input/             # Původní Word/Excel/PDF soubory (archiv)
└── web/               # MkDocs konfigurace pro GitHub Pages
```

## Jak vytvořit novou plavbu

1. Přidat záznam do `data/trips.yaml`
2. Zkopírovat `templates/pozvanka.md` do `trips/YYYY-MM-DD-nazev.md`
3. Vyplnit šablonu daty z trips.yaml
4. Spustit `mkdocs serve` pro náhled
5. Git push → GitHub Pages se aktualizuje automaticky

## Nabídky a pozvánky (web/offers/)

One-page pozvánky na plavby i soukromé nabídky pro klienty (mimo MkDocs), každá na vlastním Cloudflare Pages projektu.
Postup: skill `nabidka`. Web se přesouvá na Cloudflare, plán a stav: `doc/plan/web-cloudflare.md`.

```
web/offers/
├── _shared/offer.css     # společný design všech nabídek (barvy, sekce, tabulky, galerie)
├── _shared/img/          # společné fotky: Řecko (g-*), život na lodi (b-*), SoulMate
├── deploy.sh             # ./deploy.sh <nabídka> [--dry] → Cloudflare Pages
└── <nabídka>/            # např. 2028-usa (SoulMate), 2028-usa-adel (Adel)
    ├── index.html        # obsah + jen page-specific CSS (pozadí hero/cta)
    ├── img/              # fotky jen této nabídky
    └── .pages-project    # název CF Pages projektu (→ <projekt>.pages.dev)
```

- Sdílené věci odkazuj přes `../_shared/…`; `deploy.sh` je při nasazení zkopíruje do `shared/`
  a zkontroluje, že žádný odkaz nechybí. Opakovaně použitelné fotky patří do `_shared/img/`, ne do nabídky.
- Ke každé nabídce existuje markdown verze v `trips/` a záznam v `data/trips.yaml` (`web:`, `url:`).
  Změnu obsahu dělej v obou.
- SoulMate (plavba jako posádka) a Adel (full service) se na sebe navzájem odkazují boxem „compare".
- Nová nabídka: zkopíruj nejbližší existující složku, smaž nepotřebné `img/`, změň `.pages-project`.

## Klíčové soubory

- `data/trips.yaml` — hlavní evidence plaveb, posádky, plateb
- `lod/soulmate.md` — popis lodi (sdílený mezi pozvánkami)
- `templates/pozvanka.md` — šablona pro nové plavby

## Poznámky

- Záloha za kajutu: 300 EUR/osoba (standardně)
- Zbývající platba: do nástupu na palubu
- Platby: Revolut preferován, možno i FIO EUR nebo FIO CZK
- Pro kurz CZK/EUR: KB Devizy prodej https://www.kb.cz/cs/kurzovni-listek/
- Příjezd: sobota, nákup, vyplutí neděle ráno
- Návrat: pátek odpoledne (15:00), opuštění lodi sobota do 10:00
