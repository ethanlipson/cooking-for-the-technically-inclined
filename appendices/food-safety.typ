#import "../style.typ": *

= Food Safety and Preservation <app-food-safety>

The main risk factor for food spoilage is bacterial growth. They multiply exponentially, so their appearance can seem sudden. But it's important to understand their growth is continuous, so we essentially have a bacterial "budget" which is slowly exhausted, and we can cut the spend rate with a few factors in our control.

/ Water content: Bacteria grow fastest in aqueous, high-protein environments, so foods like soups, stews, and stocks are at the highest risk. On the other hand, dried foods like raisins and jerky can stay in the pantry for months. More generally, most foods in the pantry are just ones without water, like flour and salt. Encasing foods in fat was historically also a method for preservation.

/ Acidity: Under pH 4.6, most bacteria can't reproduce. This is why pickled foods can last longer in the fridge, like pink pickled onions.

/ Temperature: Bacteria grow fastest in the $40 en 140 degree$F range. Cooling down a large body of water can take hours since water has a high specific heat, so if you need to be particularly cautious about food safety, you should split it into multiple smaller vessels to increase the surface area available for cooling.

/ Salt or sugar: High concentrations of either cause water to move by osmosis across bacteria's membranes, killing them. This is why cured meat and jams are shelf-stable.

/ Canning: After sealing, canning plants heat the contents for long enough to guarantee a 12-log reduction in botulism spores. They reduce cooking time by placing the cans in a high-pressure cooking environment, just like a home pressure cooker (@sec-pressure-cooking). Note that acidic foods like tomatoes and pickles don't need as much heat and time since the acidic environment already inhibits bacterial growth, so their fresh flavor and texture are better preserved.

  All canned food has been cooked and can safely be eaten from the can. Some danger signs of spoiled canned food include, but are not limited to:
  - Dents around the seam
  - Bulging due to gas buildup from bacteria
  - Holes in the can

== Safe Temperatures

Killing bacteria with heat isn't just about temperature, it's about temperature integrated over time. In particular, to achieve a 7-log reduction (the USDA standard), we need

$ integral_(t_0)^(t_1) log_10(r(T(t))) dif t <= -7 $

at each point where bacteria may be present, where $T(t)$ is the temperature at time $t$ and $r(T)$ is the fraction of bacteria that survive one unit of time at temperature $T$. $165 degree$F achieves this reduction instantly, while $160 degree$F achieves it in about 15 seconds. When accounting for carryover cooking, we can usually pull at $155 degree$F or even $150 degree$F for larger cuts.

Bacteria are typically only present on the surface of red meat, so it's ok to cook steaks to medium rare. Since ground meat has the outside now on the inside, it should be thoroughly cooked. Poultry also can have bacteria inside, so it should be fully cooked too.

#figure(
  table(
    columns: 3,
    align: left,
    stroke: none,
    inset: (x: 6pt, y: 4pt),
    table.hline(),
    table.header([*Food*], [*Bacteria location*], [*Safe when*]),
    table.hline(stroke: 0.5pt),
    [Whole cuts of beef, lamb], [Surface only], [Surface is seared; any doneness inside],
    [Pork], [Mostly surface], [$140 en 145 degree$F],
    [Ground meat], [Throughout], [$160 degree$F, or medium rare if freshly ground at home and cooked right away],
    [Poultry], [Throughout], [$165 degree$F, or about $150 degree$F held for a few minutes],
    table.hline(),
  ),
  caption: [When meat is safe to eat.],
) <tbl-safe-temps>
