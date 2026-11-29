# Notes: Cooking, for the Technically Inclined

Working notes for discussion. Nothing here is final.

## Goals

- A dense, short text (20–25 pages max) that gets a technical reader cooking right away.
- Short enough to skim at work.
- "Technical" means abstractions first; a little math where it helps.
- Teaches principles, unlike recipes, which are compiled output with the source thrown away.

## Current structure

As of 2026-11-29. The book is about 18 pages before the appendices.

1. **Why You Should Read This** (`00.typ`)
2. **Browning and Water** (`01.typ`): Maillard reaction, managing water content (boil it off, don't let it accumulate, preheat, dry the food), fond and deglazing.
3. **Heat and Its Effects** (`02.typ`): heat flow, carryover, monitoring internal temperature; proteins and toughness, collagen, tenderness and grain (slicing, velveting, mallets).
4. **Salt, Flavor, and Spices** (`03.typ`): salt, the other controls (acid, fat, sweetness, umami, herbs and spices), flavoring by iteration.
5. **Heating Techniques** (`04.typ`): searing and sautéing, roasting (pan roasting, broiling), braising and stewing (pressure cooking), boiling (simmering, steaming), frying.
6. **Construction of a Dish** (`05.typ`): common structures, balance and contrast, sauces (pan sauces, thickening, emulsions), finishing.
7. **Sample Recipes** (`06.typ`): post-service pasta, Swedish meatballs, mac and cheese, coq au vin, beef and broccoli, vegetable soup. Not literal recipes, just meant to inspire; italic notes call out the lesson in each.

### Appendices (headings only so far)
- A. Equipment (`appendices/equipment.typ`)
- B. Food Safety (`appendices/food-safety.typ`): target temperature tables, medium-rare burgers.
- C. Flavorings by Cuisine (`appendices/flavorings.typ`): acids, fats, herbs and spices per cuisine.
- D. Cuts of Meat (`appendices/cuts.typ`): tables of cuts by tenderness, fattiness, and best methods.
- E. Pan Sauces (`appendices/pan-sauces.typ`)

## Still to do

- Chapter 7 intro: say these aren't literal recipes, just inspiration.
- Write the five appendices; nothing cites Equipment yet (the steamer basket link in chapter 5 could).
- Captions: most figures still say "TODO caption."
- Missing links: Adam Ragusea deep-frying video, steamer basket (ch. 5); pan-sauce "see TODO" in Common Structures and the glaze defatting footnote (ch. 6).
- Typos: "amd" (ch. 3), "voltatile" (ch. 4), "achievde", "coooler" (ch. 5), "liek", "moecule", "incporate" (ch. 6).
- Velveting amount: ch. 3 says 1/4 tsp per lb, the beef and broccoli recipe uses 1/2 tsp per lb.
- Possible cross-references from the recipe notes to the sections they draw on (e.g. `@sec-tenderness-and-grain`, `@sec-thickening`).

## Ideas from the original plan not yet used

- Time grows with thickness squared (math in a side note).
- Pressure and altitude move the boiling point; altitude slows simmering.
- Starch gelatinization; caramelization vs. Maillard; a temperature-vs-what-happens table.
- Sous vide.
- Scheduling a meal like a dependency graph.
- Storage, leftovers, cross-contamination, canning (could go in Food Safety).
- Pan materials, heat capacity and conductivity (could go in Equipment).
- Tables: dry brine as % of weight, ratios (vinaigrette, rice-to-water).
- `#claim` and `#fails` exist in `style.typ` but no chapter uses them.

## Open questions

- **Baking:** leave it out, or give it one line ("a different discipline that needs precision; see *Ratio*")? Doing it properly would take half the page budget.
- **How much math:** maybe one or two places (time scales with thickness squared; salt as % of weight), as rules of thumb with the math in a side note.
- **Before writing:** skim Nosrat's *Salt, Fat, Acid, Heat* table of contents and Potter's *Cooking for Geeks* to pin down how this differs.

## Related works (for positioning)

- Deep but huge: McGee *On Food and Cooking* (and the shorter *Keys to Good Cooking*), López-Alt *The Food Lab*, *Modernist Cuisine*.
- Principled but intuition-based: Nosrat *Salt, Fat, Acid, Heat*; Ruhlman *Ratio*; Anderson *How to Cook Without a Book*.
- Technical but scattered: Potter *Cooking for Geeks*; ChefSteps; YouTube (Ethan Chlebowski, Adam Ragusea); Michael Chu's Cooking for Engineers site.
- The gap: a short, dense core model plus a path to start using it right away.
