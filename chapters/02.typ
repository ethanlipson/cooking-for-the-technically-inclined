#import "../style.typ": *
#import "../figures/diagrams.typ": *

= Heat and Its Effects

== Heat Flow <sec-heat-flow>

When you apply heat to any food, it travels from surface to core. Depending on the scale and temperature, this can create a visible _temperature gradient_ (see @fig-steak-gradient).

A medium rare steak is nontrivial to achieve because we have two competing objectives, a seared crust and a pink center. Luckily, we also have two free variables, burner level and time, so we can reliably achieve the desired doneness with proper technique.

Given some desired level of browning on the exterior of any food:
- To achieve a *rarer* interior, use *high heat*. This will quickly form a crust before there's time for the center to cook much.
- To achieve a more *well-done* interior, use *lower heat* (maybe medium). This will allow time for the center to cook before the outer crust burns.

For intermediate donenesses, adjust the temperature as needed. Flipping/rotating regularly also makes heat flow more even and predictable, so it's strongly encouraged.

#wrap-fig(
  [#figure(
    image("../images/steak-gradient.jpg", width: 3.3in),
    caption: [A rare steak cut open: a thin grey band under the crust, shading to red at the center.],
  ) <fig-steak-gradient>],
  width: 3.3in,
)[
  === Thickness

  Thickness also enters the equation. Greater thickness gives us more time to brown the outside before the interior is done to our liking, so we need to use lower heat. Conversely, achieving a medium-rare interior on a thin ($<= 2$ cm) steak requires really high heat, which many stoves simply can't output.

  In general, heat diffusion time is proportional to thickness squared (see @sec-flavor-movement for more details), so for thick steaks or roasts ($>= 5$ cm) you might want to go for a more controlled cooking method like pan-roasting (see @sec-pan-roasting). In particular, a steak twice as thick takes four times as long to cook.
]

=== Carryover Cooking

_Carryover cooking_ is the phenomenon whereby a food's center continues to cook and increase in temperature since the hotter surface is continuing to transfer heat inwards. In a sense, the center doesn't immediately "know" that cooking has stopped.

The upshot is that if you're aiming for a given target temperature, you'll need to cut the heat a few degrees earlier. For a $3 en 4$ cm steak this might be, say, $10 degree$F below target, but this depends on the relevant thickness and thermal properties.

=== Monitoring Internal Temperature

For cooks of all levels, I strongly recommend getting an instant read thermometer. The offerings from ThermoWorks can't be beat, and their support is excellent. If a food thermometer is unavailable, a few manual techniques can work:

- Poke the meat before any cooking to get a baseline feel for squishiness. Rare feels mostly similar to baseline and medium rare is still squishy but bounces back, with firmness increasing with doneness.
- Steak will begin pushing out juices as it approaches medium rare. See the guidance on medium rare burgers in @app-food-safety.

Internal temperature follows an S-curve with a steep gradient around the usual targets, so watch closely as you approach.

#figure(
  s-curve(),
  caption: [Center temperature of a steak over time. The slow initial rise followed by a sharp climb may catch the chef of a would-be medium rare steak off guard.],
) <fig-s-curve>

Food safety guidance around temperature can be found in @app-food-safety.

== Proteins and Toughness <sec-proteins>

Muscle proteins tighten when cooked, squeezing out water as mentioned in @sec-water. This is the main concern of doneness: overcooking a steak squeezes out all the water, leading to a dry meal.

=== Collagen <sec-collagen>

Collagen is the protein responsible for making cheap cuts of meat tough (specific cuts can be found in @app-cuts). Starting around $160 degree$F, collagen begins converting into gelatin, which is not at all tough and instead gives a glossy appearance and sticky, lip-smacking texture to sauces.

Collagen takes hours to turn into gelatin, so steak cuts are chosen to have relatively little present. Cuts with lots of collagen are called _stewing cuts_.

=== Tenderness and Grain <sec-tenderness-and-grain>

Tenderness is almost always desirable in proteins. For collagen-rich stewing cuts, this just comes from braising. For tough cuts which won't be braised, we have other ways to ensure tenderness.

/ Slicing against the grain: Meat is muscle, and muscle is composed of long fibers. The lateral connections between those fibers aren't that tough, but the fibers themselves are, which makes them hard to chew. If you slice your meat against its grain, you shorten the muscle fibers and make for easy chewing.

/ Velveting: Marinate sliced or ground beef with 1/4 tsp of baking soda per pound of ground beef. This will keep the beef tender and juicy even when cooked, and also speeds up browning. This technique is commonly used in Chinese cooking.

/ Meat mallets: Hammering with a spiked meat mallet can tear long muscle fibers, assisting tenderization.
