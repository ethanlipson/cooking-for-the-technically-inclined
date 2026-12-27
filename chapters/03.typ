#import "../style.typ": *

= Salt, Flavor, and Spices

A solid handle on flavor lets you completely transform a dish, and herbs, spices, salt, fat, and acid are your most easily accessible levers.

== How Flavor Moves <sec-flavor-movement>

=== Diffusion

Diffusion is the tendency of molecules to slowly spread out. It both moves flavor molecules into food and lets them migrate out of food into the surrounding water. Its rate is proportional to the concentration gradient; in other words, molecules will always move to equalize a flavor imbalance, and they'll move faster if the difference is greater.

The relevant parameters are:

/ Temperature: Temperature both moves particles faster and "lubricates" their interaction, letting them slide past each other. Overall, the diffusion rate in water (and thus, in almost all foods) increases by about $350%$ (4.5#sym.times) from room temperature to boiling.

/ Concentration: Flavor migration speed grows with concentration gradient strength. If you double the amount of salt in your marinade, you'll double the salt that moves into your food.

/ Distance: Diffusion time grows with thickness squared.#footnote[We can understand this by modeling the behavior of a particle as a random walk. The Central Limit Theorem tells us that, if we model the movement of a particle as a bunch of forward vs. backward steps, then its typical distance at time $t$ will be proportional to $sqrt(t)$. Reparametrizing, to reach distance $d$ we must wait a time proportional to $d^2$.] In particular, food cut twice as thick will take four times as long to uniformly season.

/ Surface area: Especially since most flavorings only reach the surface, absorption is essentially proportional to surface area. This is why when marinating or velveting, you should slice the food thinly beforehand.

/ Solubility: Many flavors more readily dissolve in either water or fat. For example, capsaicin (which creates the spiciness sensation) is fat-soluble and hydrophobic, which is why chili oil is a thing. Further, water-based spicy rubs don't work as well as oil-based ones do.#footnote[Hot sauce, an aqueous solution of capsaicin, still works because our tongues detect it in low concentrations.]

#note[
  Diffusive flux is governed by _Fick's law_:

  $ J = -D (dif c)/(dif x) $

  where $D$ is diffusion coefficient, $c$ is concentration, and $x$ is distance. The diffusion coefficient is in turn governed by the _Stokes-Einstein equation_:

  $ D = (k_"B" T) / (6 pi eta r) $

  - $T$ is absolute temperature in kelvins. Raising water from room temperature to boiling gives a $(373 thin upright(K))/(294 thin upright(K)) approx 1.27$#sym.times change in diffusion coefficient directly due to temperature.
  - Heat reduces viscosity $eta$, which accounts for most of the change. Room temperature to boiling reduces water's viscosity from $1.00$ to $0.28$ mPa $dot$ s, leading to a further 3.5#sym.times change in diffusion coefficient.
  - $r$ is molecule radius in meters. Large $r$ increases drag.
]

#wrap-fig(
  [#figure(
    image("../images/cucumbers-brine.jpg", width: 2.2in, height: 1.47in, fit: "cover"),
    caption: [Salted cucumbers sitting in water that salt drew out of them.],
  ) <fig-cucumbers-brine>],
)[
  === Osmosis <sec-osmosis>

  Most water in foods is inside cells, but their membranes don't let dissolved particles past, so water instead migrates out of the cells to neutralize the concentration gradient. For the purposes of cooking, only salt and sugar induce osmosis, and salt much more strongly. Note that osmosis can occur both into and out of cells, since they're very slightly salty by default.
]

== Flavor Controls <sec-controls>

/ Salt: Salt is widely misunderstood; it doesn't just make food salty, it makes it taste more intense. In fact, the primary deficiency of most home-cooked food is undersalting, which is great because it's easy to remedy!

  #figure(
    table(
      columns: 3,
      align: left,
      stroke: none,
      inset: (x: 6pt, y: 4pt),
      table.hline(),
      table.header([*Goal*], [*When to salt*], [*Why*]),
      table.hline(stroke: 0.5pt),
      [Crisp vegetables], [Right before serving], [No time to draw water out],
      [Drained, pliable vegetables], [Ahead, then drain], [Water leaves before plating],
      [Softened vegetables], [Early], [Speeds up sweating],
      [Dry-brined meat], [45+ min ahead (overnight is best)], [Seasons inside; surface dries],
      [Unbrined meat], [Right before cooking], [No time for water to reach the surface],
      table.hline(),
    ),
    caption: [When to salt.],
  ) <tbl-when-to-salt>

  Salt will draw moisture out of meat initially, but over hours the saltwater formed by the new surface water will be reabsorbed and loosen the protein structure, holding more water in the interior. This is called _dry brining_ and is a common technique for keeping chicken breast juicy. Since surface water is undesirable for browning meat, this means you should either salt immediately before cooking or at least 45 minutes beforehand, dabbing off any surface water in any case.

  For vegetables, even a little salt will draw out moisture and make them go limp, which may or may not be intended. To undo limpness after sitting in the fridge for a while, place vegetables in a bowl of unsalted water. Since the interior of each vegetable has some salt, the surrounding water will be absorbed and restore crispness.

/ Acid: Acid is criminally underutilized by home cooks. Dishes that taste flat often just need a hit of acid. The best options depend on cuisine, but the most commonly used options are vinegars and citrus. I emphasize that your goal isn't necessarily to add acid until the food literally tastes sour; just add it a few drops at a time until the food feels more "alive".

  Some acidic solutions come with volatile aromas that you may need to cook off for a minute, like balsamic vinegar.

/ Fat: Fat is responsible for making dishes feel more rich and hearty. Many fats carry flavors of their own, but they can also serve as a vehicle for fat-soluble flavors. Blooming spices and herbs in oil for just a minute or two can impart their flavor into the oil, and sometimes release flavors that would otherwise be imperceptible.

/ Sweetness: This one is pretty easy to control by just adding sugar. A nutritionally insignificant amount can go a long way, like just a tablespoon in a big pot of tomato sauce. Sweetness can also neutralize bitterness.

/ Umami: Most people haven't tasted isolated umami, so it's tough to identify. Pure MSG itself just tastes like sour salt. The strongest sources of umami I've identified, in descending order, are chicken fond, Doritos, bottarga, and parmesan cheese. Sample one of these and try to ignore any distinct chickeny/cheesy/fishy notes, and in particular focus on the tingling sensation on your tongue. It really is a sensation distinct from aroma or the other flavors, best described in English as "savory".

/ Herbs and Spices: Herbs and spices can entirely change the profile of a dish. In the words of Adam Ragusea, if you can't travel, cook! Spices will take you there.

== Perception <sec-perception>

Perception of flavor is relative. In a strongly flavored dish, adding a small amount of an ingredient may not make a difference, even if you could clearly taste it alone. More generally, _Weber's law_ tells us that the JND (just-noticeable difference) of some stimulus $I$ is roughly proportional to its current presence:

$ Delta I = k I $

where $k$ is the _Weber fraction_, something small like maybe 0.1. In other words, you can hear a whisper in a silent room, but you need to shout at a rock concert to be understood. Two related effects matter for cooking:

- Strong aromas will mask weak ones. For example, adding a few tbsp of chicken broth to a tomato sauce or coconut curry just isn't going to do anything.
- After repeatedly tasting your food, you may lose your grip on how others will perceive it. I've absolutely oversalted pasta after tasting it a bunch of times, since I had become accustomed to the existing salt level. To avoid this, try making your corrections big enough to notice, rather than many incremental ones; if you taste after every tiny adjustment, you'll never notice a difference. If your palate feels tired, sip some water or ask someone else to taste.

== Flavoring by Iteration

I strongly encourage all home cooks to get into the habit of repeatedly tasting and adjusting their dishes. A roast is one thing, but there's no excuse for underseasoning a soup or stew when you can easily homogenize by stirring.

#figure(
  table(
    columns: 3,
    align: left,
    stroke: none,
    inset: (x: 6pt, y: 4pt),
    table.hline(),
    table.header([*If it tastes…*], [*Try*], [*Example remedy*]),
    table.hline(stroke: 0.5pt),
    [Flat, bland], [Salt], [Salt, soy sauce, fish sauce, parmesan],
    [Dull, heavy, greasy], [Acid], [Lemon or lime, vinegar, wine, pickles],
    [Too sour or harsh], [Fat, or a little sweetness], [Butter, cream, olive oil; sugar, honey],
    [Too sweet], [Acid], [As above],
    [Bitter], [Sweetness], [Sugar, honey, mirin, maple syrup],
    [Too salty], [Dilute or diffuse], [Water, low-sodium stock, more of other unsalted ingredients (e.g. vegetables)],
    table.hline(),
  ),
  caption: [Diagnosing a dish.],
) <tbl-diagnose>

#note[If you oversalt something, you can either let it sit in, or continue cooking it in, unsalted water. The salt will diffuse out (see @sec-flavor-movement). Useful for pasta and beans!]

I can't come up with a rule for when to add umami, because my criterion for whether to add it to savory dishes is essentially "yes". Also, though the flavor profile of salty/sour/sweet/rich is universal, the ingredients embodying these characteristics vary widely across cultures, so the example remedies in @tbl-diagnose aren't even close to hard rules.
