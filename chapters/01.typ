#import "../style.typ": *
#import "../figures/diagrams.typ": *

= Browning and Water

Browning is an essential component of flavor. It separates beautifully crusted steaks from sad grey ones. Indeed, many recipes begin with the step of browning vegetables and possibly meat.

#figure(
  kind: image,
  photo-pair(
    "../images/steak-grey.jpg", [Grey],
    "../images/steak-seared.jpg", [Browned],
  ),
  caption: [Two steaks: one with no crust to speak of, one deeply browned.],
) <fig-steaks>

== The Maillard Reaction

The _Maillard Reaction_ describes a family of chemical reactions on amino acids found in plenty of foods including vegetables, meat, rice, et cetera; basically, all foods. It only occurs starting around $250 degree$ F, and any kindergarten readers may recall that water boils at $212 degree$ F, leading to our first "theorem" so to speak:

#theorem[Water inhibits browning.] <thm-water>

This is extremely important to understand and affects nearly every meal you make. When cooking resources tell you to pat your steaks dry, boil off water, or remove excess marinade, it's because of this concern. If proper care for the above isn't taken, though you may be left with a good meal, it will be substantially less flavorful.

Crucially, note that oil and fat stay liquid past $212 degree$ F and enhances browning, so there's no need to worry about their presence.

== Managing Water Content

The primary vector for water to enter your cooking environment is in the food itself: most foods are mostly water, with steak at \~75% and onions at \~89%. Cells will contract and expel water once heated, slowing browning. Broadly, we have two solutions:

=== Cook for long enough that the expelled water boils off, allowing browning to resume

The first option is usually fine when you have a lot pf particular matter to brown, like diced vegetables or ground meat

#figure(
  kind: image,
  photo-pair(
    "../images/ground-beef-wet.jpg", [Still wet: grey],
    "../images/ground-beef-browning.jpg", [Water mostly gone: browning],
  ),
  caption: [Ground beef at two stages. It releases a lot of water, and browning only starts once that water is gone.],
) <fig-ground-beef>

=== Cook with enough heat that water cannot accumulate enough to halt browning

This can be tricker but is necessary for foods which shouldn't be overcooked, like chicken breast. Each burner on your stove can output some maximum power, and there's some maximum amount of water that burner can boil away per unit time. If the outpour from your food is too fast, the pan will become overwhelmed, leading to our next theorem:

#theorem[Don't Crowd the Pan.] <thm-crowding>

#figure(
  kind: image,
  photo-pair(
    "../images/beef-spaced.jpg", [Spaced: the surface stays dry and browns],
    "../images/beef-crowded-cftm.png", [Crowded: grey meat steaming in its own juices],
  ),
  caption: [Browning stew meat. Give each piece room, and work in batches if you have to.],
) <fig-crowding>
