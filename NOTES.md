# Notes: Cooking, for the Technically Inclined

Working notes for discussion. Nothing here is final.

## Goals

- A dense, short text (20–25 pages max) that gets a technical reader cooking right away.
- Short enough to skim at work.
- "Technical" means abstractions first; a little math where it helps.
- Teaches principles, unlike recipes, which are compiled output with the source thrown away.

## Overall structure

1. **The model** (about 8 pages): the few ideas that explain most of what happens in a pan.
2. **Techniques** (about 8 pages): applications of the model, not separate topics.
3. **Getting started** (about 3 pages): a sequence of first dishes, each teaching one concept.
4. **Reference** (about 5 pages): equipment, storage and safety, tables. Lookup material, so it goes at the back.

## Skimmability

- Open every section with its main claim in one bold sentence (`#claim[...]`). The claims alone should make sense on their own.
- Prefer tables and diagrams to prose (the temperature table, a temperature-gradient diagram).
- End every technique with "how it fails" (`#fails[...]`).
- Cross-reference by section number ("see §2") so ideas are explained once.

## Chapter notes

### Read this first (about 1 page)
- Why recipes don't teach cooking: they're compiled output with the source thrown away.
- What this text is and isn't (no baking).
- How to read it: the bold claims alone give you the gist.
- **The claims, in brief:** about ten bolded one-line claims, one per idea; the whole treatise in miniature. Settle these first; they're the plan for everything after.

### 1. Heat moves inward (about 2 pages)
- **Conduction, convection, radiation:** brief. Why the outside of food cooks well before the middle.
- **Thickness controls time:** time grows with thickness squared (math in a side note). Why gentle heat cooks more evenly.
- **Carryover and resting.**

### 2. Water is the thermostat (about 2.3 pages)
- **The 100 °C ceiling:** wet food stays near 100 °C. Browning needs a dry surface. Explains crowded pans, patting meat dry, crisp fried food, why braises don't burn.
- **Getting past the ceiling: fat.** Oil isn't capped at 100 °C; sets up frying and searing in §5.
- **Moving the ceiling: pressure and altitude.**
  - About 1 bar above atmospheric → boiling point about 120 °C.
  - Collagen-limited braises go from about 3 h to 30–45 min; dried beans go from hours to minutes.
  - Sealed, so little moisture escapes: clearer stocks, no reduction during cooking.
  - Some browning becomes possible at 120 °C. Example (from memory): pressure-cooked caramelized carrot soup in *Modernist Cuisine at Home*, with a little baking soda; pH as a second variable.
  - Reverse case: high altitude lowers the boiling point and slows simmering. Shows the model predicts things.

### 3. What heat does to food (about 2 pages)
- **Proteins:** they tighten and squeeze out water (eggs, fish, meat).
- **Collagen and gelatin:** needs time *and* temperature.
- **Starches:** gelatinization, starch absorbing water.
- **Sugars and browning:** caramelization vs. Maillard reactions; thresholds.
- **The temperature table:** temperature vs. what happens. Probably the most-referenced page.

### 4. Flavor as a control system (about 2 pages)
- **The controls:** salt, acid, fat, sweetness, bitterness, savory (umami).
- **When to add what:** salt penetrates slowly, so add it early. Acid and fresh herbs work instantly, so add them at the end.
- **The feedback loop:** taste, adjust one thing, taste again. How to tell what a dish is missing.

### 5. The techniques (about 6 pages)
Each gets about half a page: what it's for, how it applies the model (cite §1–§4), and how it fails.
- **Searing and sautéing:** high heat, dry surface.
- **Roasting:** hot air; the surface dries over time.
- **Braising and stewing:** wet, slow, collagen. One line: a pressure cooker is a braise with a higher ceiling (see §2).
- **Boiling, simmering, poaching:** heat set by the water.
- **Frying:** oil gets past the water ceiling.
- **Emulsions and pan sauces:** fat and water held together; deglazing to recover the browned bits.
- **Sous vide (optional):** the "control the final temperature directly" case.

### 6. How a dish is put together (about 2 pages)
- **Dishes as patterns:** a base, a main ingredient, a sauce, a finish. Reading a recipe as one instance of a pattern, and changing it.
- **Scheduling:** what can wait and what can't, like a dependency graph.

### 7. A first sequence (about 3 pages)
For each dish: what to notice, what failure looks like, what to vary next time.
- **Eggs:** proteins (§3).
- **Seared chicken thigh with a pan sauce:** searing, browning, emulsions.
- **Roast vegetables:** water and browning (§2).
- **A braise:** collagen, time.
- **Rice or pasta:** starch.
- **Vinaigrette:** emulsion, acid.

### Appendix A. Equipment (about 1.5 pages)
- **What you need:** an instant-read thermometer goes first, as the best debugging tool. Then essentials vs. nice-to-have (pressure cooker in the second group).
- **Pan materials:** heat capacity and conductivity, using §1's language.

### Appendix B. Storage and safety (about 2 pages, short and blunt)
- **The real risk model:** danger zone; risk is growth rate × time, not a hard cutoff.
- **Fridge, freezer, leftovers.**
- **Cross-contamination.**
- **Canning (optional):** low-acid foods need pressure canning; boiling water can't reach spore-killing temperatures (§2).

### Appendix C. Tables (about 1.5 pages)
- Target internal temperatures.
- Salt: dry brine as % of weight.
- Ratios: vinaigrette, rice-to-water, etc.

## Open questions

- **Is chapter 6 worth the space?** It's the most novel part and the hardest to write well. It may be what makes the treatise feel new.
- **Baking:** leave it out, or give it one line ("a different discipline that needs precision; see *Ratio*")? Doing it properly would take half the page budget.
- **How much math:** maybe one or two places (time scales with thickness squared; salt as % of weight), as rules of thumb with the math in a side note.
- **Before writing:** skim Nosrat's *Salt, Fat, Acid, Heat* table of contents and Potter's *Cooking for Geeks* to pin down how this differs.

## Related works (for positioning)

- Deep but huge: McGee *On Food and Cooking* (and the shorter *Keys to Good Cooking*), López-Alt *The Food Lab*, *Modernist Cuisine*.
- Principled but intuition-based: Nosrat *Salt, Fat, Acid, Heat*; Ruhlman *Ratio*; Anderson *How to Cook Without a Book*.
- Technical but scattered: Potter *Cooking for Geeks*; ChefSteps; YouTube (Ethan Chlebowski, Adam Ragusea); Michael Chu's Cooking for Engineers site.
- The gap: a short, dense core model plus a path to start using it right away.
