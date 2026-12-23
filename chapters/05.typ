#import "../style.typ": *
#import "../figures/diagrams.typ": *

= Construction of a Dish

Almost all dishes presented in restaurants, cookbooks, or videos follow some structure which may or may not be apparent right away. Understanding the structure of dishes you enjoy will give you the freedom to improvise with the ingredients already in your home and take recipes as merely inspiration rather than a set of commandments to be followed.

To be absolutely clear, I'm not declaring any of these structures as boring or derivative. Nearly everything I cook falls into one of these categories. A chef has tremendous flexibility to design a dish within this framework.

== Common Structures

Here, I present the most typical dish structures. You should understand each component individually so that you can mix and match as you like.

/ Protein, Vegetable, and Starch: This one is by far the most common. It's what allows recipe Substacks to churn out articles twice a week. It consists of
  - Some piece(s) of meat or fish, almost always seared, possibly pan roasted
  - Vegetables, usually either roasted, steamed, or sautéed
  - Starch, like rice, potatoes, or pasta

  Sometimes one of the last two bullets is omitted, and I recommend doing so at home if you're pressed for time or cognitive bandwidth. You might also pair with a pan sauce (see @sec-pan-sauces).

/ Saucy Dish with Starch: This is an easy one to fall back on when you just don't have the energy to cook. Rice and beans is probably the most famous, but spaghetti and meatballs, curries, and stews all fall under this class.

#figure(
  kind: image,
  photo-row(
    ("../images/plate-salmon.jpg", [Protein, vegetable, and starch]),
    ("../images/curry-rice.jpg", [Saucy dish with starch]),
  ),
  caption: [Common dish structures.],
) <fig-structures-1>

/ Stir-Fry: Protein and vegetables cooked over high heat, usually with some kind of sauce. The sauce may be light enough so that you don't immediately notice it, like in Pad Thai, but it's almost always there.

/ Soups and Stews: Another easy one: just put a bunch of stuff in a pot and boil it for a while. Whether it's more of a soup or a stew depends on how much water there is relative to other ingredients, as well as on the thickness of the liquid.

/ Salads and Bowls: Salads might seem sort of kitchen sink, but there can be a good deal of thought that goes into them. One must consider the protein, the heaviness of the dressing, whether the vegetables go together, and whether the combination of ingredients actually looks appetizing.

#figure(
  kind: image,
  photo-row(
    ("../images/stir-fry.jpg", [Stir-fry]),
    ("../images/noodle-soup.jpg", [Soup]),
    ("../images/salad-bowl.jpg", [Salad]),
  ),
  caption: [More common dish structures.],
) <fig-structures-2>

== Balance and Contrast <sec-balance>

Thinking about balance and contrast might sound like an artisanal culinary school concern, but it's not hard to address and can really make dishes more enjoyable. Restaurant food can be so good largely because the designers of each dish put some thought into this.

/ Richness vs. Brightness: This is an easy one. Food that's too heavy (fatty or oily) needs some acidity to cut through the richness. I keep a jar of pink pickled onions, possibly my favorite condiment, for this exact purpose. This can go the other way too: I'll drizzle some olive oil over soups with no richness.

/ Texture: As Mitch Hedberg said, rice is great when you want to eat ten thousand of something. Nothing is quite like it, which is why I think it contributes to its status as the most common starch. More generally, dishes where everything is soft can feel boring. Adding some croutons to soup, for example, adds crunch to an otherwise uniform meal.

/ Temperature: Temperature is often overlooked and the biggest reason why DoorDash meals are lower quality than what you get at the restaurant. It's harder to achieve in home cooking since there are fewer opportunities for it, but things as small as a dollop of refrigerated crème fraîche on soup or chilling a salad in the fridge create variety.

/ Fresh vs. Cooked: Related to but distinct from the rich vs. bright dichotomy, long-cooked dishes can lose some freshness. As an example, try tomatoes straight from the can vs. after simmering for twenty minutes.#footnote[Canned tomatoes are still cooked (see @app-food-safety), just not much.] Some raw scallions/ginger or fresh herbs can wake up a long-simmered stew.

/ Color and Presentation: As tired as I am of hearing "you eat with your eyes first", it really is true. Green lentils in a red tomato sauce look unappetizing, and that has a highly nontrivial effect on your enjoyment of the food. This is related to the freshness point above, since fresh food is typically brighter and higher saturation (in the sense of the HSL color space).

== Sauces

=== Pan sauces <sec-pan-sauces>

A _pan sauce_ is one that comes together quickly while your seared meat is resting after removal from the pan, typically incorporating the leftover fond. They almost always follow this procedure:
- Remove meat and drain off some fat if there's a lot.
- Sauté brunoised shallots, along with any other flavorings like capers or anchovies.
- Deglaze the meat fond with wine or some other alcohol, then reduce to _au sec_ (a glaze).
- Add broth or some other flavorful liquid, and reduce.
- Finish with butter, fresh herbs, and acidity. The butter should be stirred in off the heat so it doesn't split.

#figure(
  table(
    columns: 5,
    align: left,
    stroke: none,
    inset: (x: 6pt, y: 4pt),
    table.hline(),
    table.header([*Sauce*], [*Aromatic*], [*Deglaze*], [*Liquid*], [*Finish*]),
    table.hline(stroke: 0.5pt),
    [White wine and herb], [Shallot], [White wine], [Chicken stock], [Butter, parsley or tarragon, lemon],
    [Red wine], [Shallot], [Red wine], [Beef stock], [Butter, thyme],
    [Mustard cream], [Shallot], [White wine], [Cream], [Dijon mustard, chives],
    [Lemon caper], [Garlic], [White wine], [Chicken stock], [Butter, capers, lemon, parsley],
    [Peppercorn], [Shallot], [Brandy], [Beef stock, cream], [Cracked black pepper, butter],
    table.hline(),
  ),
  caption: [Pan sauce variations.],
)

=== Thickening <sec-thickening>

There are a few options for thickening sauces:

/ Reduction: Just boil out most of the water. If you don't have any other substantial thickeners in your sauce, this gives you a _glaze_. It's commonly used with the strained liquid from a braise. Note that glazes can't support fat, so you'll need to defat first#footnote[Chill the liquid so the fat solidifies on top and lift/skim it off, or pour it through a fat separator.] (defatting only after reduction makes tasting hard).

/ Starch: There are two ways to get starch for thickening. First, you can disperse a starch in fluid and then incorporate it into your sauce.
  - A _slurry_ is a starch, typically flour or cornstarch, dispersed in a roughly equal volume of water. Once you crush any clumps in the slurry with your fingers, you can drizzle it into a soup or sauce to thicken. You need to cook for a few minutes afterwards to get rid of the raw starch taste.
  - A _roux_ is a roughly equal volume of flour and fat mixed together. You need to slowly incorporate liquid into it, otherwise the roux will stay clumped. Unlike a slurry, the flour is fried, and that tastes really good :)

  Second, you can cook a starchy food (pasta, beans) and save the water for thickening, which is a common technique in Italian cooking. If you're going to do this, I suggest using as little water as possible so the starch is concentrated. You might even consider repeatedly adding water during the cooking process. Just make sure nothing burns.

/ Gelatin: Gelatin gives a glossy appearance to sauces and feels lighter on the palate than starch. You need to disperse it in a slurry first, but no need to use your fingers to crush lumps.

/ Xanthan gum: This needs to be introduced via a slurry, but it disperses in oil rather than water, and it's also a lot stronger than the previously listed thickeners. Also unlike the previous ones, it's not temperature sensitive.

=== Emulsions <sec-emulsions>

An _emulsifier_ is a molecule that can hold onto both fat and water, stopping the fat from forming a layer on top. This creates an _emulsion_, a thick sauce which is usually preferable to the split alternative. Some common emulsifiers include:
- Butter and cream#footnote[The active ingredient is the milk protein _casein_. Whole milk doesn't have enough of it to be useful. Cheese does have casein which can be released using sodium citrate, say.]
- Egg yolk#footnote[The active ingredient is _lecithin_. Soy lecithin is a common food additive.]
- Mustard
- Garlic, weakly

Instead of chemically emulsifying sauces, you can mechanically emulsify _(stabilize)_ them using the thickeners listed in @sec-thickening. Even a small amount of roux will keep a sauce stable by physically stopping the oil and water from slipping past each other.

== Finishing

A lot of ingredients contribute physical properties or volatile aromas which are destroyed by cooking, so we only add them at the end.

/ Acid and fat: Covered in @sec-balance. Drizzle over some lemon juice, olive oil, or sesame oil.

/ Fresh herbs: Either tear over some fresh leaves or finely chop and stir them in. You can sample an herb by rubbing a leaf between your fingers and then smelling it.

/ Crunch: Scatter on some toasted nuts/seeds, breadcrumbs, or crispy shallots.

/ Salt: Flaky, and possibly smoked, salt. Adding it at the end stops it from dissolving and leaves pockets of crunch.

/ Dairy: Grated or crumbled cheese, or a dollop of yogurt or crème fraîche. Stirring in cold butter can also make a dish creamier.

/ Spices: Sprinkle over some black pepper, chili flakes, togarashi, or za'atar. You could also grate over nutmeg or cinnamon. We add these at the end since some of their aromas are volatile.
