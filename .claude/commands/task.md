Zahaj nový blok práce (task). Parametr za příkazem je název nebo popis úkolu.

## Postup

1. Z názvu úkolu vytvoř krátký slug (lowercase, pomlčky, bez diakritiky, max 4 slova).
   Soubor: `doc/tasks/[slug].md`
   Pokud soubor již existuje, pokračuj v něm (nepřepisuj).

2. Založ (nebo otevři) soubor a zapiš hlavičku:
   ```
   # Task: [název úkolu]
   Datum: [dnešní datum]
   Status: in-progress

   ## Zadání
   [přesné znění úkolu]

   ## Log
   ```

3. Během práce průběžně zapisuj do sekce `## Log`:
   - každý významný krok, rozhodnutí nebo zjištění
   - výsledky testů a příkazy se stručným výstupem
   - překážky a jak jsi je vyřešil

4. Po dokončení (nebo na konci sezení) doplň:
   ```
   ## Výsledek
   [co bylo hotovo, co zůstalo otevřeno]

   Status: done   ← nebo: partial / blocked
   ```

5. Nepřepisuj starší záznamy v Logu — jen přidávej na konec.

## Název souboru
Pokud není název úkolu zadán, použij `doc/tasks/task-[YYYY-MM-DD].md`.
