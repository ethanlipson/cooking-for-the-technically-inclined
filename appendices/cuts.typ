#import "../style.typ": *

= Cuts of Meat <app-cuts>

== Beef

#figure(
  table(
    columns: 4,
    align: left,
    stroke: none,
    inset: (x: 6pt, y: 4pt),
    table.hline(),
    table.header([*Cut*], [*Tenderness*], [*Fatty*], [*Best methods*]),
    table.hline(stroke: 0.5pt),
    [Ribeye], [Tender], [Yes], [Sear, reverse sear],
    [Strip], [Tender], [No], [Sear, reverse sear],
    [Tenderloin], [Tender], [No], [Pan roast, reverse sear],
    row-note(4)[Pan roasting is recommended since a whole tenderloin is huge.],
    [Flat iron], [Tender], [Yes], [Sear, stir-fry],
    [Top sirloin], [Moderately tender], [No], [Sear, stir-fry],
    [Flank], [Moderately tender], [No], [Sear, stir-fry],
    [Skirt], [Moderately tender], [Yes], [Sear, stir-fry],
    [Chuck], [Tough], [Yes], [Braise, smoke],
    [Short ribs], [Tough], [Yes], [Braise, smoke],
    [Brisket], [Tough], [Yes], [Braise, smoke],
    [Shank], [Tough], [No], [Braise, smoke, soup],
    row-note(4)[Smoking only works with a whole bone-in shank; braise or simmer cross-cut slices.],
    table.hline(),
  ),
  caption: [Beef cuts.],
) <tbl-beef-cuts>

== Landed white meat (chicken, turkey, etc.)

== Water fowl (duck, goose, etc.)