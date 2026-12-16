#import "../style.typ": *

= Salt, Flavor, and Spices

A solid handle on flavor lets you completely transform a dish, and herbs, spices, salt, fat, and acid are your most easily accessible levers. Salt in particular is widely misunderstood; it doesn't just make food salty, it makes it taste more intense. In fact, the primary deficiency of most home-cooked food is undersalting, which is great because it's easy to remedy!

== How Flavor Moves <sec-flavor-movement>

#wrap-fig(
  [#figure(
    image("../images/cucumbers-brine.jpg", width: 2.2in, height: 1.47in, fit: "cover"),
    caption: [Salted cucumbers sitting in water that salt drew out of them.],
  ) <fig-cucumbers-brine>],
)[
  In the presence of water, all flavor molecules undergo two physical processes: _osmosis_ and _diffusion_.

  - Osmosis is the tendency of water to neutralize concentration gradients, so flavoring the outside of an ingredient will pull water outward to dilute it.
  - Diffusion is the tendency of molecules to slowly spread out. It both moves flavor molecules into food and lets them migrate out of food into the surrounding water.
]

#todo[Opener: diffusion moves dissolved molecules; osmosis moves water. Osmosis: the pull scales with the number of dissolved particles, so only salt and sugar (added by the spoonful) pull meaningful water. Examples: cucumbers, sweating onions, sugar on fruit.]

#todo[Fick's law: flux $prop$ $D$ $times$ concentration gradient. Flavor moves faster when it's more mobile ($D$, below) and when it's more concentrated.]

Diffusion rate is governed by the _Stokes-Einstein equation_:

$ D = (k_B T) / (6 pi eta r) $

The relevant parameters are:

/ Temperature: $T$ is absolute temperature in Kelvin. Raising water from room temperature to boiling gives a change of $373/294 - 1 = 26.8%$ increase in diffusion rate directly due to temperature.
  - Heat reduces viscosity $eta$, which accounts for most of the change. Room temperature to boiling reduces water's viscosity from $1.00$ to $0.28$ mPa $dot$ s, leading to a further $250%$ increase in diffusion rate.
  - Overall, the diffusion rate in water (and thus, in almost all foods) increases by about $350%$ (4.5x) from room temperature to boiling.

  #todo[Fridge is about 1.7$times$ slower than room temperature. Gentle next to chemical reactions, which speed up roughly 100$times$ over the same range.]

/ Molecule size: $r$ is molecule radius in meters. Salt and sugar are tiny and can move a few millimeters per hour. Most other flavor molecules are way too big to move anywhere beyond the surface. This is why marinades only flavor the very outside of meat.

  #todo[Rewrite: $D prop 1 slash r$ and radius grows only with the cube root of mass, so size is a weak effect (8$times$ heavier is only 2$times$ slower). Salt beats sugar somewhat; most aromatics aren't dramatically bigger. Move "few millimeters per hour" and the marinade claim to Distance and the payoff.]

/ Distance: #todo[Penetration depth grows with $sqrt(D t)$, so time grows with distance squared: salt goes a millimeter or two in an hour but only about a centimeter in a day. Halving thickness cuts time 4$times$.]

  Especially since most flavorings only reach the surface, absorption is essentially proportional to surface area. This is why when marinating or velveting, you should thinly slice the marinatee beforehand.

/ Concentration: #todo[From Fick's law. Salt is used at high concentration (strong gradient); aromatics are present in tiny amounts (weak gradient).]

/ Solubility: #todo[Water-soluble molecules (salt, sugar, acid, glutamate) travel through food; fat-soluble aromatics (garlic, herbs, many spices) don't travel through watery meat. Optionally point to blooming in oil under Fat in @sec-other-controls.]

#todo[Payoff: salt wins on every lever (water-soluble, concentrated, small), most other flavors lose on concentration and solubility, not size. So season the inside with salt or salty liquids (soy, fish sauce), treat aromatics as surface flavor or sauce, and cut thinner rather than marinate longer.]

== Salt <sec-salt>

For vegetables, even a little salt will draw out moisture and make them go limp, which may or may not be desirable. Salt also draws out moisture from meat, but the water (with the newly added salt) is eventually reabsorbed after a few hours, so the meat stays juicy.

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
    [Drained, pliable vegetables], [Ahead, then drain], [Water leaves before the dish],
    [Softened vegetables], [Early], [Speeds up sweating],
    [Brined meat], [45+ min ahead (overnight is best)], [Seasons inside; surface dries],
    [Unbrined meat], [Right before cooking], [No time for water to reach the surface],
    table.hline(),
  ),
  caption: [When to salt.],
) <tbl-when-to-salt>

== The Other Controls <sec-other-controls>

/ Acid: Acid is criminally underutilized by home cooks. Dishes that taste flat often just need a hit of acid. The best options depend on cuisine, but the most commonly used options are vinegars and citrus. I emphasize that your goal isn't necessarily to add acid until the food literally tastes sour; just add it a few drops at a time until the food feels more "alive".

  Some acidic solutions come with volatile aromas that you may need to cook off for a minute, like balsamic vinegar.

/ Fat: Fat is responsible for making dishes feel more rich and hearty. Many fats carry flavors of their own, but they can also serve as a vehicle for fat-soluble flavors. Blooming spices and herbs in oil for just a minute or two can impart their flavor into the oil, and sometimes release flavors that would otherwise be imperceptible.

/ Sweetness: This one is pretty easy to control by just adding sugar. A nutritionally insignificant amount can go a long way, like just a tablespoon in a big pot of tomato sauce. Sweetness can also neutralize bitterness.

/ Umami: Most people haven't tasted isolated umami, so it's tough to identify. Pure MSG itself just tastes like sour salt. The strongest sources of umami I've identified, in order, are chicken fond, bottarga, and parmesan cheese. Sample one of these and try to ignore any distinct chickeny/fishy/cheesy notes. It really is a sensation distinct from aroma or the other flavors, best described in English as "savory".

/ Herbs and Spices: Herbs and spices can entirely change the profile of a dish. In the words of Adam Ragusea, if you can't travel, cook! Spices will take you there.

== Flavoring by Iteration

I strongly encourage all home cooks to get into the habit of repeatedly tasting and adjusting their dishes. A roast is one thing, but there's no excuse for underseasoning a soup or stew when you can easily homogenize by stirring.

#figure(
  table(
    columns: 2,
    align: left,
    stroke: none,
    inset: (x: 6pt, y: 4pt),
    table.hline(),
    table.header([*If it tastes…*], [*Try adding*]),
    table.hline(stroke: 0.5pt),
    [Flat, bland], [Salt],
    [Dull, heavy, greasy], [Acid],
    [Too sour or harsh], [Fat, or a little sweetness],
    [Too sweet], [Acid],
    [Bitter], [Sweetness],
    [Thin, one-note], [Umami (soy sauce, parmesan, tomato paste)],
    [Too salty], [More of the base (dilute)],
    table.hline(),
  ),
  caption: [Diagnosing a dish.],
) <tbl-diagnose>
