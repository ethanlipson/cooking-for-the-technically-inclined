#import "../style.typ": *
#import "../figures/diagrams.typ": *

= Sample Recipes

These recipes are intentionally imprecise because they're not procedures to follow. Rather, they each illustrate techniques discussed in this text. Every measurement here can and should be eyeballed.

== Post-Service Pasta <sec-recipe-pasta>

#adapted-from("Adam Byatt", "https://www.youtube.com/watch?v=ApSjvI6vFf4")

Boil pasta in just enough water until maybe 2 minutes before al dente. Meanwhile, fry some anchovies, sliced garlic, and sliced peppers in olive oil, crushing the anchovies into a paste. Add the finished pasta to the pan along with a little bit of pasta water at a time, repeatedly adding more until the pasta is done.

_The pasta sheds starch which emulsifies the oil and water to form a creamy sauce (see @sec-emulsions)._

== Swedish Meatballs

Soak \~60~g bread crumbs in as much milk as they will absorb after 5 minutes, about \~150~ml. Combine with half a pound each of beef and pork mince, half a tsp each of salt, nutmeg, allspice, white pepper, and ground caraway, and optionally some sautéed onion.

_I recommend panko bread crumbs for basically everything. They're more absorbent so you need less_.

_You can test the meatball mix for seasoning by microwaving a small piece._

Form into roughly 30~g balls on a baking sheet, then brown in a $450 degree$F oven for about 10 minutes or until cooked through and browned outside. Scrape off the fond (this may require adding some water), then pour all the fat, juices, and dissolved fond into a pan and boil off the water. Make a roux, then stir in cream and simmer for a few minutes to thicken. Stir in $1 en 2$~tsp each of oyster sauce and soy sauce. Adjust with salt, nutmeg, allspice, and white pepper.

_We use high heat when roasting since the balls are small, so we don't have much time to brown the outside before the inside is cooked (see @sec-heat-flow)_.

== Silky Mac and Cheese <sec-recipe-mac>

#adapted-from("Adam Ragusea", "https://www.youtube.com/watch?v=KcM_MZoJWOo")

Boil pasta to your desired doneness. Meanwhile, combine a quarter cup milk, 2 tbsp butter, 1~tsp sodium citrate, and about 1 cup of whatever grated cheeses you want (gruyère, smoked gouda, sharp cheddar, and pecorino are all great options) into a saucepan over medium-low heat. Stir constantly so the cheese doesn't split, and it should emulsify. Toss in the finished pasta.

_Once combined, the sodium citrate frees up casein which stops the cheese from splitting (see @sec-emulsions). You can buy it on Amazon for super cheap, and it's also found in Kraft Singles._

To achieve a crispy top, you can either toast some breadcrumbs in butter or put the mac and cheese under the broiler.

#figure(
  kind: image,
  photo-row(
    height: 2in,
    ("../images/post-service-pasta.jpg", [Post-service pasta]),
    ("../images/swedish-meatballs.jpg", [Swedish meatballs]),
    ("../images/mac-and-cheese-citrate.jpg", [Mac and cheese]),
  ),
  caption: [Sample recipes from Sections #ref(<sec-recipe-pasta>, supplement: none)#sym.dash.en#ref(<sec-recipe-mac>, supplement: none).],
) <fig-recipes-1>

== Coq au Vin, Simplified <sec-recipe-coq>

#adapted-from("Adam Ragusea", "https://www.youtube.com/watch?v=Lloo1Ksr3ms")

Cut 12~oz slab bacon into lardons and fry on medium heat for about 20~min or until crispy. Remove the lardons, then dust $6 en 8$ chicken thighs with flour and fry in the bacon fat until golden brown. Deglaze with equal parts red wine and broth, return lardons, and add some chopped dried mushrooms and 1-2 tsp herbes de Provence. Simmer for about 45~min or until the chicken is tender. Toss in some frozen pre-peeled pearl onions maybe 10 minutes before you're done so they can thaw and soften. Optionally tear over some tarragon or marjoram, then serve with egg noodles.

_If you can't find slab bacon, use salt pork instead. Don't adjust salt until the end, since tons of salt will diffuse out of the pork (see @sec-flavor-movement). If you can't find salt pork, just use regular bacon._

_The flour coating from the chicken thighs tastes great when fried and also forms a roux with the bacon fat (see @sec-thickening)._

_Chicken breasts would not work for this recipe, since they would dry out (see @sec-collagen)._

== Chinese-American Beef and Broccoli

#adapted-from(
  "J. Kenji López-Alt, Serious Eats",
  "https://www.seriouseats.com/chinese-american-beef-and-broccoli-with-oyster-sauce-recipe",
)

Thinly slice 1~lb lean beef against the grain, then marinate for 30~min with 1/4~tsp of baking soda and 2~tbsp each soy sauce and shaoxing wine (see @sec-tenderness-and-grain).

Meanwhile, mix 1/4 cup each soy sauce, oyster sauce, and shaoxing wine, 1/3 cup chicken stock, 1~tbsp sugar, 1~tsp sesame oil, and 2~tsp corn starch. Disperse the corn starch in a bit of the chicken stock before mixing.

Pat beef dry, then sauté on the highest heat for 2~min or until almost all pink is gone and some browning has developed. Sauté 1~lb broccoli florets until there's some charring. Fry off 2~tsp each finely chopped garlic and ginger for 1~min until fragrant, then return the beef and broccoli to the pan. Stir in the sauce and adjust flavorings.

_Oyster sauce and shaoxing wine are critical for achieving the classic Chinese-American restaurant flavor._

_When sautéing the beef, let it sit for the first minute so it can develop some crust. Brown in batches to get more browning (see @sec-water)._

== Vegetable Soup <sec-recipe-soup>

#adapted-from("Adam Ragusea", "https://www.youtube.com/watch?v=21ofoREnXbM")

French an onion and medium-dice a carrot, then boil them in a quart of water for maybe 20 minutes. Cut an heirloom tomato or a handful of cherry tomatoes into large chunks, then throw them in for an additional 10 minutes. Pour in a few glugs of white wine (maybe 1 cup), then cut up a leafy green like chard and throw it in. Finish with salt and some fresh herb, and if the white wine didn't contribute enough acidity, some fresh lemon juice too. Serve with olive oil at the table.

_This is an extremely broad recipe archetype. Everything can be changed. The only important constant is the presence of some form of onion, since it creates a delicious broth._

_We add the wine late since acid slows down the softening of vegetables._

#figure(
  kind: image,
  placement: none, // Pinned; floating could drop it below the next heading or into Appendix A.
  photo-row(
    height: 2in,
    ("../images/coq-au-vin.jpg", [Coq au vin]),
    ("../images/beef-and-broccoli.jpg", [Beef and broccoli]),
    ("../images/vegetable-soup.jpg", [Vegetable soup]),
  ),
  caption: [Sample recipes from Sections #ref(<sec-recipe-coq>, supplement: none)#sym.dash.en#ref(<sec-recipe-soup>, supplement: none).],
) <fig-recipes-2>

== Pressure Cooker Chicken Stock

#adapted-from("Chris Young", "https://chrisyoungcooks.com/pressure-roast-chicken-stock/")

In a pressure cooker, sauté a carrot and half an onion in oil/schmaltz on medium high until the onion just starts to brown, then toss in two roughly chopped garlic cloves for maybe 30~s (they shouldn't brown). Make a little well and squeeze in \~1~tbsp tomato paste, stirring constantly in the well until the fond turns brick red. Immediately deglaze with 2 quarts of water (see @sec-fond), then add a shredded rotisserie chicken. Pressure cook on high for 1 hour with a natural release. Strain out the solids, pushing them through a sieve to extract all the broth, then defat after chilling overnight.

_The pressure cooking speeds up the extraction of chicken and vegetable flavor into the water by 4#sym.times (see @sec-pressure-cooking)._

_Shredding the chicken increases surface area and therefore the rate of diffusion (see @sec-flavor-movement)._

_The tomato paste and browned chicken skin contribute umami (see @sec-controls)._
