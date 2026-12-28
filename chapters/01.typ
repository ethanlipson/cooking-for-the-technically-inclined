#import "../style.typ": *
#import "../figures/diagrams.typ": *

= Browning and Water

Browning is an essential component of flavor. It separates beautifully crusted steaks from sad grey ones. Indeed, many recipes begin with the step of browning vegetables and possibly meat.

#figure(
  kind: image,
  placement: none, // Floating could lift it above the chapter heading.
  photo-pair(
    "../images/steak-grey.jpg",
    [Grey],
    "../images/steak-seared.jpg",
    [Browned],
  ),
  caption: [Two steaks: one with no crust to speak of, one deeply browned.],
) <fig-steaks>

== The Maillard Reaction <sec-maillard>

The _Maillard reaction_ describes a family of chemical reactions between amino acids and sugars found in plenty of foods including vegetables, meat, rice, etc.; basically, all foods. They occur starting around $250 degree$F, but any kindergarten readers may recall that water boils at $212 degree$F. Thus, _water can't get hotter than $212 degree$F_, which means *water inhibits browning*.

This is extremely important to understand and affects nearly every meal you make. When cooking resources tell you to pat your steaks dry, boil off water, or remove excess marinade, it's because of this concern. If proper care for the above isn't taken, though you may be left with a good meal, it will be substantially less flavorful.

Crucially, note that oil and fat stay liquid past $212 degree$F and enhance browning, so there's no need to worry about their presence.

== Managing Water Content <sec-water>

The primary vector for water to enter your cooking environment is in the food itself: most foods are mostly water, with steak at \~75% and onions at \~89%. Cells will contract and expel water once heated, slowing browning. We have a few solutions:

#figure(
  kind: image,
  photo-pair(
    "../images/ground-beef-wet.jpg",
    [Still wet: grey],
    "../images/ground-beef-browning.jpg",
    [Water mostly gone: browning],
  ),
  caption: [Ground beef before and after the water is evaporated. It only starts browning once the water is gone.],
) <fig-ground-beef>

#wrap-fig(
  [#figure(
    image("../images/ground-beef-broiled.jpg", width: 2.2in, height: 1.65in, fit: "cover"),
    caption: [A big batch of ground beef browned in the oven.],
  ) <fig-oven-browning>],
)[
  / Boil off the water: The first option is to cook for long enough that the food stops releasing water and the remainder boils off. This is usually fine when you have a lot of particulate matter to brown, like diced vegetables or ground meat.

    The beef in @fig-oven-browning was 4~lb raw, baked at $325 degree$F convection#footnote[Convection encourages even browning, so we can get more everywhere before the darkest parts burn.] for about an hour, though instead of timing I just checked on it every $15 en 20$~min. The low temperature allowed boiling off the water before the top was fully browned, so that more surface area could be browned.
]

/ Don't let water accumulate: Here, the strategy is to cook hot enough that water can't accumulate and browning never stops. This can be trickier but is necessary for foods which shouldn't be overcooked, like chicken breast. Each burner on your stove can output some maximum power, and there's some maximum amount of water that burner can boil away per unit time. If the outpour from your food is too fast, the pan will become overwhelmed. This is what's meant by *crowding the pan*.

  To avoid crowding the pan, you may need to cook in batches. It can be tedious, and you'll need to calibrate to the limits of your stove, but it's worth it. It's worth noting that unless you're cooking something like a steak where the meat is the centerpiece, you don't need complete browning. Partial browning is sufficient.

  #note[When browning in batches, your fond may burn before you finish. You should repeatedly deglaze and store the fond solution on the side, then add it back in later. See the next section for more detail.]

  You may also consider browning under the broiler, which scales much better than browning in batches. It's best suited for large pieces since, with less surface area, they'll release less water early on. That lack of water allows early browning.

#figure(
  kind: image,
  photo-pair(
    "../images/beef-spaced.jpg",
    [Spaced: the surface stays dry and browns],
    "../images/beef-crowded.jpg",
    [Crowded: grey meat steaming/boiling in its own juices],
  ),
  caption: [Browning stew meat. Give each piece room, and work in batches if you have to.],
) <fig-crowding>

/ Preheat the pan: Preheating for a couple minutes ensures your food starts getting a good sear right away, even on a strong stove. It can boil off enough extra water and create enough extra browning to make a substantial difference. For weak stoves, it's absolutely necessary for getting a good crust.

  #note[The equilibrium temperature for an empty pan on heat is way higher than that of one with food in it (see @fig-pan-temp). Don't preheat your pan for too long.]

#figure(
  pan-temp(),
  placement: bottom, // Bottom of the page, so it doesn't stack under the crowding photos at the top.
  caption: [Pan temperature over time. The equilibrium with food in the pan is lower than without.],
) <fig-pan-temp>

/ Water on the food: Your ingredients may also be watery before even being introduced to the pan, so you should always pat down with paper towels just before searing. Salt draws out moisture through osmosis (see @sec-osmosis), so you should also only salt just before searing lest a coating of water develop (after a few hours, the saltwater will be reabsorbed; see @tbl-when-to-salt).

== Fond and Deglazing <sec-fond>

If you're not using nonstick, browning food will leave a rough brown substance on the base of your pan called _fond_, which is just concentrated browned flavor. Instead of washing it off, you generally want to preserve it to flavor your dish.

#figure(
  kind: image,
  photo-pair(
    "../images/fond.jpg",
    [Fond left behind after browning],
    "../images/deglazing.jpg",
    [Deglazing: liquid lifts the fond off the pan],
  ),
  caption: [Fond, and what to do with it.],
) <fig-fond> You can _deglaze_ fond by adding some water-based liquid, e.g. wine, stock, fruit juice, or water itself. You can also scrape the bottom of the pan to release and dissolve it, but if the water will be there for a while like in a stew, this is unnecessary.

Fond can get really dark and still not be burnt. Use your nose to identify burning.

=== Avoiding Burnt Fond

Exposed fond can blacken quickly on high heat and will develop an acrid bitter flavor that pollutes your entire dish.

#block(breakable: false)[
  You can manage fond in danger of burning:
  - Browning can be slowed by covering the patch with whatever you're searing, since the food is cool relative to the burner.
  - If your fond is going to burn but you want more browning, you can deglaze and store the solution to the side for later use.
  - Consider physically moving the pan so that at-risk areas are away from the burner.
]

#note[If some fond has already burnt but the rest is fine, you can wield a wet paper towel ball between tongs and rub it on the patch.]
