#import "../style.typ": *
#import "../figures/diagrams.typ": *

= Heating Techniques

Now that you understand the basics, it's time to cover all the ways we can actually apply heat to food.

== Searing and Sautéing

#wrap-fig(
  [#figure(
    image("../images/chicken-thighs-pan.jpg", width: 2.2in, height: 1.47in, fit: "cover"),
    caption: [Crispy-skin chicken thigh achieved by searing one side.],
  ) <fig-chicken-thighs>],
  align: right,
)[
  Both of these use medium to high heat with the goal of developing browned flavor. Searing is when you have a few large pieces and want to get a thorough crust. Sautéing is when you brown many smaller pieces of food and stir regularly.

  == Roasting

  Roasting keeps the oven at a high temperature, typically $375 en 450 degree$F depending on thickness and desired doneness. For a large bird like a turkey, you would want around $375 degree$F so the inside can cook thoroughly before the outside is overcooked (see @sec-heat-flow). For Brussels sprouts or sliced carrots, $425 degree$F might make more sense.
]

=== Pan Roasting and Reverse Searing <sec-pan-roasting>

#wrap-fig(
  [#figure(
    image("../images/tenderloin-crust.jpg", width: 2.2in, height: 1.47in, fit: "cover"),
    caption: [Reverse seared tenderloin. Notice the uniform doneness.],
  ) <fig-pan-roast>],
  align: left,
)[
  Pan roasting is a hybrid technique for achieving a crust on thick pieces of meat while still evenly cooking the interior. You begin by searing for a few minutes to develop the crust, then finish in the oven at roasting temperatures. Reverse searing is the same but backwards: develop uniform doneness in the oven, then quickly finish the crust by searing.
]

=== Broiling

#figure(
  kind: image,
  photo-pair(
    "../images/mac-and-cheese-broiled.jpg",
    [Mac and cheese],
    "../images/ground-beef-broiled.jpg",
    [Ground beef],
  ),
  caption: [Browning under the broiler.],
) <fig-broiling>

The broiler is the top heating element of your oven. It can get really hot ($550 en 600 degree$F) and heats from the top down, so you can get a crunchy browned top on food like lasagna. It also works for browning lots of meat if you can't be bothered to sear in batches.

== Braising and Stewing

#wrap-fig(
  [#figure(
    image("../images/beef-stew.jpg", width: 2.2in, height: 1.47in, fit: "cover"),
    caption: [Beef stew braised until the meat is tender.],
  ) <fig-stew>],
  align: left,
)[
  These are the "low and slow" techniques used to soften tough cuts of meat as discussed in @sec-collagen. They both involve keeping the food in an environment of simmering/boiling water for a few hours.
  - Stews are fully or nearly fully surrounded by water.
  - Braises only have water coming partly up the sides, with steam keeping everything wet and preventing burning.
  They're dead simple to pull off with basically no timing required, but they can take 4+ hours. The meat is usually seared or broiled first to develop flavor, but this is optional if you can't be bothered. Recall that water inhibits browning (see @sec-maillard), but leaving the top exposed for an oven braise can let the top brown a bit.

  === Pressure Cooking <sec-pressure-cooking>

  The idea with pressure cooking is that by sealing in steam from boiling water, we can increase the pressure and thus temperature by Gay-Lussac's law. Reaction rate increases with temperature via the Arrhenius equation, so even a modest increase in temperature can really speed up braising. For instance, a 15 psi pressure cooker can speed up braising, stock making, or bean cooking by 4#sym.times! This is in many cases preferable to stewing, but you don't get any surface browning and you may need to separately reduce the liquid afterwards.
]

== Boiling

Boiling is really the classic cooking method, but it doesn't get the respect it deserves. Dumping a bunch of vegetables in boiling water can make a delicious soup, and it's a lost art.

#note[Boiling in an acidic solution will slow down the softening of vegetables.]

=== Boiling vs. Simmering

You need to take your heat down to simmer water, but this doesn't mean it's much cooler. Simmering water is usually around $200 en 205 degree$F, whereas boiling water is at $212 degree$F. The extra power goes towards converting water into steam, which doesn't affect your cooking at all; in fact, it can hurt it if you don't want to lose water over a several-hours cook, which is why recipes for long-cooked stews advise simmering over boiling.

Pasta boxes instruct you to boil rather than simmer since the introduction of the pasta cools the water somewhat, and you want to get back up to temperature quickly.

=== Steaming

#wrap-fig(
  [#figure(
    image("../images/steamed-broccoli.jpg", width: 2.2in, height: 1.47in, fit: "cover"),
    caption: [Steamed broccoli is bright green and crisp, not soggy.],
  ) <fig-steamed-broccoli>],
  align: left,
)[
  Boiling can leach flavor and nutrients from vegetables (see @sec-flavor-movement), so these days I prefer steaming. It keeps vegetables crisp and brightly colored, so there's really no downside. You can get one of those adjustable steamer baskets, but I've been fine without one.

  == Frying

  A classic for a reason, frying works because oil can get way hotter than the temperatures required for Maillard browning.
]

#wrap-fig(
  [#figure(
    image("../images/chicken-shallow-fry.jpg", width: 2.2in, height: 1.47in, fit: "cover"),
    caption: [Shallow-frying chicken in a cast-iron skillet.],
  ) <fig-shallow-fry>],
  align: right,
)[
  - Pan frying and shallow frying use a small amount of oil before dropping in the food, leveraging displacement to bring the oil up the side. This saves oil and space, but can drop oil temperature and slow frying, leading to oilier, soggier food.
  - Deep frying takes the opposite approach by using so much oil that the temperature is stable in the face of new food. The large volume of oil also allows convection created by bubbles to constantly circulate new, hot oil around the food's surface.
]

I generally advise against deep frying at home for convenience reasons. Adam Ragusea has #link("https://www.youtube.com/watch?v=E9IsNRpZyEc")[a great video on it].

== Microwaving <sec-microwaving>

Microwaves (that is, the literal waves) bounce around the inside of the chamber and will be absorbed into the surface $1 en 2$ cm of your food. They're most readily absorbed by water, but they can also heat oil, proteins, ceramics, and lots of other stuff.

=== Even Heating

Due to the reflecting boundary conditions, microwaves will form standing waves leading to hot and cold spots in your food. If you want to heat your food without intervention, you'll need to rely on diffusion to even out the heat. You can achieve this by using the _cook power_ setting: by setting it to 50% with a lengthened cook time, it'll alternate between full power and zero cooking with a 50% split. Of course, other percentages work; I usually just find 50% sufficient.

Ice also absorbs microwaves much less readily than water, so be careful thawing frozen leftovers. Once a little ice melts you'll get hot spots at those melted points. You should use low power for this too.

=== Superheating

Water doesn't automatically boil at $212 degree$F unless it has a nucleation site at which to form steam bubbles. In a smooth cup, microwaved water will climb past its boiling point, and once disturbed will form large bubbles which rapidly explode and spray water everywhere. Now imagine this with butter (about #box[$16 en 18$%] water) and you've got a bad time on your hands.

To avoid this, don't microwave liquids longer than necessary if they're in a smooth container.
