# Notes: Cooking, for the Technically Inclined

Working notes for discussion. Nothing here is final.

## Goals

- A dense, short text (20–25 pages max) that gets a technical reader cooking right away.
- Short enough to skim at work.
- "Technical" means abstractions first; a little math where it helps.
- Teaches principles, unlike recipes, which are compiled output with the source thrown away.

## Current structure

As of 2026-12-05. 24 pages in total: about 18 for the chapters, 6 for the appendices and image credits.

1. **Why You Should Read This** (`00.typ`)
2. **Browning and Water** (`01.typ`): Maillard reaction, managing water content (boil it off, don't let it accumulate, preheat, dry the food), fond and deglazing.
3. **Heat and Its Effects** (`02.typ`): heat flow, carryover, monitoring internal temperature; proteins and toughness, collagen, tenderness and grain (slicing, velveting, mallets).
4. **Salt, Flavor, and Spices** (`03.typ`): salt, the other controls (acid, fat, sweetness, umami, herbs and spices), flavoring by iteration.
5. **Heating Techniques** (`04.typ`): searing and sautéing, roasting (pan roasting, broiling), braising and stewing (pressure cooking), boiling (simmering, steaming), frying.
6. **Construction of a Dish** (`05.typ`): common structures, balance and contrast, sauces (pan sauces with a variations table, thickening, emulsions), finishing.
7. **Sample Recipes** (`06.typ`): post-service pasta, Swedish meatballs, mac and cheese, coq au vin, beef and broccoli, vegetable soup. Not literal recipes, just meant to inspire; italic notes call out the lesson in each.

### Appendices
- A. Equipment and Ingredients (`appendices/equipment.typ`): pots and pans in buying order, tools, ingredients to stock (bullet groups that flow like text, ordered by how often they're needed).
- B. Food Safety and Preservation (`appendices/food-safety.typ`): what slows bacterial growth (water, acidity, temperature, salt or sugar, canning); safe temperatures as time and temperature, with a table of where bacteria are and when meat is safe.
- C. Cuts of Meat (`appendices/cuts.typ`): a map of equivalent cuts across beef, pork, and lamb; per-animal grids (fatty, sear, roast, low and slow) for beef, pork, lamb, chicken and turkey, duck and goose.
- D. Further Reading (`appendices/further-reading.typ`): theory and technique; recipes you can trust.
- Image Credits (end of `main.typ`): generated from `images/credits.yaml`; lists every third-party photo with its license and any changes.

## Layout and tooling

- **Figures float.** Image figures use `placement: auto`, so they move to the top or bottom of a page instead of leaving gaps. Pending floats are placed before each chapter. Two figures are pinned with `placement: none` (2.1, under its chapter heading; 7.2, last in its chapter) because floating moved them across a chapter boundary.
- **Wrapped photos.** `wrap-fig` in `style.typ` puts a photo beside its text using the `meander` package (Ch5 and Figure 4.1). Wrapped photos are cropped to 3:2 in Typst (`fit: "cover"`), not in the files. A wrapped passage can't break across pages, so the helper only wraps when the passage fits on the current page; otherwise it sets the text normally and floats the photo.
- **Ranges:** write temperature ranges as `$180 en 200 degree$F`; a bare `-` in math is a minus sign.
- **Image credits:** every image needs an entry in `images/credits.yaml` (`scripts/check-credits.sh` checks). Record any crop or edit under `modified`; CC licenses require noting changes.

## What goes in (and what doesn't)

Leave something out if the reader would know to ask about it *and* an average answer (from an LLM or the package) is good enough. Keep it if it's a model, the author's own judgment, something people get wrong without realizing, or a table that reveals a pattern.

Dropped under this rule: a pan sauces appendix (replaced by the variations table in ch. 6), flavorings by cuisine, and a miscellaneous appendix (knife cuts, brining, rice, egg times).

## Still to do

- Chapter 7 intro: say these aren't literal recipes, just inspiration.
- C.1 map: the caption doesn't say each row is the same part of the animal; the flat iron note says "shoulder" while the table says "chuck". Maybe a lead-in sentence.
- Further Reading: Chris Young, Kenji, *Salt, Fat, Acid, Heat*, and Lagerstrom have no description yet.
- Captions written as placeholders (by Claude) for nine figures; reword as you like.
- Steamer basket link is an Amazon search; swap in a specific product if you have one.
- Possible cross-references from the recipe notes to the sections they draw on (e.g. `@sec-tenderness-and-grain`, `@sec-thickening`).

## Ideas from the original plan not yet used

- Time grows with thickness squared (math in a side note).
- Pressure and altitude move the boiling point; altitude slows simmering.
- Starch gelatinization; caramelization vs. Maillard.
- Sous vide.
- Scheduling a meal like a dependency graph.
- Leftovers and cross-contamination (could go in Food Safety).
- Pan materials, heat capacity and conductivity (could go in Equipment).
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
