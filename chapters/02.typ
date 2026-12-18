#import "../style.typ": *
#import "../figures/diagrams.typ": *

= Heat and Its Effects

== Heat Flow <sec-heat-flow>

When you apply heat to any food, it travels from surface to core. Depending on the scale and temperature, this can create a visible _temperature gradient_:

#figure(
  placement: none, // Pinned: the sentence above ends in a colon that introduces it.
  image("../images/steak-gradient.jpg", width: 70%),
  caption: [A rare ribeye cut open: a thin grey band under the crust, shading to red at the center.],
) <fig-steak-gradient>

A medium rare steak is nontrivial to achieve because we have two competing objectives, a seared crust and a pink center. Luckily, we also have two free variables, burner level and time, so we can reliably achieve the desired doneness with proper technique.

- To achieve a *rare* steak, use *high heat*. This will quickly form a crust before there's time for the center to cook much.
- To achieve a *well-done* steak, use *lower heat* (maybe medium). This will allow time for the center to cook before the outer crust burns.

For intermediate donenesses, adjust the temperature as needed. Flipping regularly also makes heat flow more even and predictable, so it's strongly encouraged.

#note[Thin steaks ($<= 2$ cm) require very high heat to get a crust while keeping the center medium rare, which may not be possible for a weak stove. Conversely, thick steaks ($>= 5$ cm) require more even heat than a pan can provide, so you're better off pan-roasting, reverse searing, or sous viding (see @sec-pan-roasting).]

=== Carryover Cooking

_Carryover cooking_ is the phenomenon whereby a food's center continues to cook and increase in temperature since the hotter surface is continuing to transfer heat to it. In a sense, the center doesn't immediately "know" that cooking has stopped.

The upshot is that if you're aiming for a given target temperature, you'll need to cut the heat a few degrees earlier. For a $3 en 4$ cm steak this might be, say, $5 degree$F below target. For something thick like a turkey breast, you might need to pull $10 degree$F below.

=== Monitoring Internal Temperature

For cooks of all levels, I strongly recommend getting an instant read thermometer. The offerings from Thermoworks can't be beat, and their support is excellent. If a food thermometer is unavailable, a few manual techniques can work:

- Poke the meat before any cooking to get a baseline feel for squishiness. Rare feels mostly similar and medium rare is still squishy but bounces back, with firmness increasing with doneness.
- Steak will begin pushing out juices as it approaches medium rare. See the guidance on medium rare burgers in @app-food-safety.

Internal temperature follows an S-curve with a steep gradient around the usual targets, so watch closely as you approach.

#figure(
  s-curve(),
  caption: [Center temperature of a steak over time. The slow initial rise followed by a sharp climb may catch the chef of a would-be medium rare steak off guard.],
) <fig-s-curve>

Food safety guidance around temperature can be found in @app-food-safety.

== Proteins and Toughness

Muscle proteins tighten when cooked, squeezing out water as mentioned in @sec-water. This is the main concern of doneness: overcooking a steak squeezes out all the water, leading to a dry meal.

=== Collagen <sec-collagen>

Collagen is the protein responsible for making cheap cuts of meat tough (specific cuts can be found in @app-cuts). Starting around $180 en 200 degree$F, collagen begins denaturing into gelatin, which is not at all tough and instead gives a glossy appearance and sticky, lip-smacking texture to sauces.

Collagen takes hours to turn into gelatin, so steak cuts are chosen to have relatively little present. Cuts with lots of collagen are called _stewing cuts_.

=== Tenderness and Grain <sec-tenderness-and-grain>

Tenderness is almost always desirable in proteins. For collagen-rich stewing cuts, this just comes from braising. For tough cuts which won't be braised, we have other ways to ensure tenderness.

/ Slicing against the grain: Meat is muscle, and muscle is composed of long fibers. The lateral connections between those fibers aren't that tough, but the fibers themselves are, which makes them hard to chew. If you slice your meat against its grain, you shorten the muscle fibers and make for easy chewing.

/ Velveting: Marinate sliced or ground beef with 1/4 tsp of baking soda per pound of ground beef. This will keep the beef tender and juicy even when cooked, and also speeds up browning. This technique is commonly used in Chinese cooking.

/ Meat mallets: Hammering with a spiked meat mallet can tear long muscle fibers, assisting tenderization.
