# Web plavbastondou.cz → Cloudflare Pages

> Schváleno: 2026-11-12 (Tonda: „Plán je super, souhlasím")
> Navazuje na `doc/web.md` (MkDocs na bthodweb, 2026-07) a `doc/tasks/web-design.md`.

## Zadání

Nabídky na plavby pro příští rok chceme dělat ve formátu, jaký máme na Cloudflare
(one-page HTML jako nabídky USA 2028), protože vypadá výrazně lépe než MkDocs.
Otázka: mít je jen tam, nebo převést na Cloudflare celý web?

## Výchozí stav (2026-11-12)

Web je rozdělený na tři hostingy:

| Co | Kde | Pozn. |
|---|---|---|
| plavbastondou.cz (úvod, loď, místa) | MkDocs na `bthodweb` (nginx, Let's Encrypt) | deploy `publish.sh` |
| Pozvánky podzim 2026 (chlapy, Týden svobody) | **Netlify** (`vyjimecnytyden.netlify.app`) | MkDocs stránky jen přesměrovávají |
| Soukromé nabídky USA 2028 | **Cloudflare Pages** (`soulmate-sail-greece`, `adel-sail-greece`) | `web/offers/deploy.sh` |

DNS domény: **Forpsi** (`ns.forpsi.cz/.it/.net`), A → `31.192.66.72` (bthodweb).
**Žádný MX záznam**, na doméně není e-mail, takže při přepnutí nehrozí výpadek pošty.
Na bthodweb běží i `seminarenamori.cz`, ten zůstává.

## Rozhodnutí

Celý web přesunout na **Cloudflare Pages**, ve dvou fázích. MkDocs opustit, protože je to
nástroj na dokumentaci, ne na prodej plaveb. Jeden design pro web i nabídky
(`web/offers/_shared/offer.css`).

**Proč:** zdarma, CDN, automatické HTTPS, nasazení jedním příkazem, vše v gitu, žádný server
na údržbu, jeden design.

## Plán

### Fáze 1: pozvánky 2027 ve formátu Cloudflare (běží)
- [x] Sdílený design a fotky: `web/offers/_shared/` (CSS, fotky Řecka i SoulMate)
- [x] `web/offers/deploy.sh <nabídka> [--dry]`: kontrola odkazů + nasazení
- [x] Skill `.claude/skills/nabidka/`: postup tvorby nabídky / pozvánky
- [x] Založeny pozvánky 2027 (viz Výsledek)
- [ ] Doplnit trasy, ceny, lodní kasu, typ plavby → nasadit na `*.pages.dev`
- [ ] Na stávajícím webu (MkDocs) odkázat na nové stránky, stejně jako dnes na Netlify

### Fáze 2: celý web na Cloudflare (až na pokyn)
- [ ] Jeden Pages projekt `plavbastondou`: úvod se seznamem plaveb, `/plavby/<id>/`, `/lod/`
      ve stejném designu. Soukromé nabídky pro klienty zůstanou jako samostatné projekty (`noindex`)
- [ ] Převést obsah z Netlify (podzim 2026) a MkDocs (loď, místa)
- [ ] Formuláře (přihláška): Tally nebo Pages Function
- [ ] Doména: přesunout DNS z Forpsi na Cloudflare (zdarma, nutné pro apex `plavbastondou.cz`),
      nebo u Forpsi jen CNAME `www` → `plavbastondou.pages.dev` + přesměrování apexu
- [ ] Po ověření vypnout web na bthodweb (`/var/www/plavbastondou`), `seminarenamori.cz` nechat
- [ ] Vyřadit `publish.sh`, `setup-server.sh`, `web/mkdocs.yml` + `web/docs` (po převodu obsahu)

## Výsledek implementace (2026-11-12)

### Struktura `web/offers/`
- `_shared/offer.css`: společné CSS (dříve ~200 řádků duplicitně v každé nabídce)
- `_shared/img/`: fotky Řecka (`g-*`), života na lodi (`b-*`) a SoulMate (salon, cabin, …)
- `<nabídka>/index.html` + `.pages-project` (+ `img/` jen pro vlastní fotky, např. Adel)
- `deploy.sh`: sestaví dist (`../_shared/` → `shared/`), zkontroluje chybějící soubory, `wrangler pages deploy`

### Nabídky USA 2028 (úpravy)
- SoulMate převzala z Adel: karty o lodi (Pohodlí / Paluba / Člun a hračky), *Food & diets*,
  „transfer rádi zařídíme", úvodní věta pro nováčky
- Vzájemný odkaz SoulMate ↔ Adel (box `.compare`) na webu i v md
- **Nenasazeno**, čeká na pokyn

### Pozvánky 2027 (založeny, k doladění)

| Plavba | Web | Md | CF projekt |
|---|---|---|---|
| 15.–29. 5. 2027 Lavrion → Kyklády → Rhodos | `web/offers/2027-05-15-lavrion-rhodos/` | `trips/2027-05-15-lavrion-rhodos.md` | `plavba-lavrion-rhodos-2027` |
| 12.–26. 6. 2027 Rhodos → Lavrion | `web/offers/2027-06-12-rhodos-lavrion/` | `trips/2027-06-12-rhodos-lavrion.md` | `plavba-rhodos-lavrion-2027` |

- Česky, tykání, kapitán Tonda + posádka, harmonogram, přihláška, dobré vědět (lety tam/zpět z různých letišť)
- Obě se navzájem odkazují („chceš jet i cestu tam / zpět?")
- Záznamy v `data/trips.yaml` (sekce 2027)

**Zbývá doplnit:** trasy (Tonda dodá), ceny kajuty a příďové kajutky, lodní kasa za 2 týdny,
vzdálenost v nm, typ plavby (zatím `dovolena`), fotky z Kyklád a Rhodu (místa zatím obecná),
co dělá loď mezi 29. 5. a 12. 6. na Rhodu.
