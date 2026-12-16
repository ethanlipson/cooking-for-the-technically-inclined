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
  Adding salt immediately initiates two molecular processes: _osmosis_ and _diffusion_.

  - Osmosis is the tendency of water to neutralize concentration gradients, so salting the outside of an ingredient will pull water outward to dilute down the salt.
  - Diffusion is the tendency of molecules (here, salt) to slowly spread out. In this case, spreading out means working their way into food.
    - All flavorings do this, but salt diffuses way, way faster than others since it's so small.
]

#todo[Intro line for this section. Then: diffusion works in both directions (into food for salt and marinades, out of food for stock and boiled vegetables); more surface area and higher temperatures speed it up. Optionally: like heat in @sec-heat-flow, the time grows with thickness squared.]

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
