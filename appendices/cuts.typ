#import "../style.typ": *

= Cuts of Meat <app-cuts>

== How Cuts Map Across Animals

#figure(
  table(
    columns: 4,
    align: left,
    stroke: none,
    inset: (x: 6pt, y: 4pt),
    table.hline(),
    table.header([*Beef*], [*Pork*], [*Lamb*], [*Tenderness*]),
    table.hline(stroke: 0.5pt),
    [Ribeye], [Rib chops], [Rack], [Tender],
    [Strip], [Loin chops], [Loin chops], [Tender],
    [Tenderloin], [Tenderloin], [Tenderloin], [Tender],
    [Top sirloin], [Sirloin roast], [Sirloin chops], [Moderately tender],
    [Round], [Fresh ham], [Leg], [Moderately tender],
    [Flank, skirt], [—], [—], [Moderately tender],
    [Chuck, flat iron], [Shoulder], [Shoulder], [Tough],
    row-note(4)[Exception: beef flat iron comes from the shoulder but is tender.],
    [Brisket, short ribs], [Belly, spare ribs], [Breast, riblets], [Tough],
    [Shank], [Hock], [Shank], [Tough],
    table.hline(),
  ),
  caption: [Cut regions across animals.],
) <tbl-cut-map>

== Beef

#figure(
  block(width: 4.6in, {
    table(
      columns: (1.25in, 0.6in, 2.75in),
      align: left,
      stroke: none,
      inset: (x: 6pt, y: 4pt),
      table.hline(),
      table.header([*Cut*], [*Fatty*], [*Best methods*]),
      table.hline(stroke: 0.5pt),
      [Ribeye], [Yes], [Sear, reverse sear],
      [Strip], [No], [Sear, reverse sear],
      [Tenderloin#super[a]], [No], [Pan roast, reverse sear],
      [Flat iron], [Yes], [Sear, stir-fry],
      [Top sirloin], [No], [Sear, stir-fry],
      [Flank], [No], [Sear, stir-fry],
      [Skirt], [Yes], [Sear, stir-fry],
      [Round#super[b]], [No], [Roast, braise],
      [Chuck], [Yes], [Braise, smoke],
      [Short ribs], [Yes], [Braise, smoke],
      [Brisket], [Yes], [Braise, smoke],
      [Shank#super[c]], [No], [Braise, smoke, soup],
      table.hline(),
    )
    table-notes[Pan roasting is recommended since a whole tenderloin is huge.][Very lean; slice thin against the grain.][Smoking only works with a whole bone-in shank; braise or simmer cross-cut slices.]
  }),
  kind: table,
  caption: [Beef cuts.],
) <tbl-beef-cuts>

== Pork

#figure(
  block(width: 4.6in, {
    table(
      columns: (1.25in, 0.6in, 2.75in),
      align: left,
      stroke: none,
      inset: (x: 6pt, y: 4pt),
      table.hline(),
      table.header([*Cut*], [*Fatty*], [*Best methods*]),
      table.hline(stroke: 0.5pt),
      [Tenderloin], [No], [Sear, pan roast, stir-fry],
      [Loin chops#super[a]], [No], [Sear, reverse sear],
      [Loin roast#super[a]], [No], [Roast, reverse sear],
      [Shoulder#super[b]], [Yes], [Braise, smoke, slow roast, stir-fry],
      [Belly], [Yes], [Slow roast, braise, smoke],
      [Ribs], [Yes], [Smoke, slow roast, braise],
      [Hock], [No], [Braise, soup],
      table.hline(),
    )
    table-notes[Very lean, so it dries out quickly; brining helps.][Stir-fry only when sliced thin.]
  }),
  kind: table,
  caption: [Pork cuts.],
) <tbl-pork-cuts>

== Lamb

#figure(
  table(
    columns: (1.25in, 0.6in, 2.75in),
    align: left,
    stroke: none,
    inset: (x: 6pt, y: 4pt),
    table.hline(),
    table.header([*Cut*], [*Fatty*], [*Best methods*]),
    table.hline(stroke: 0.5pt),
    [Rack], [Yes], [Roast, reverse sear, sear],
    [Loin chops], [Yes], [Sear],
    [Leg], [No], [Roast, sear],
    [Shoulder], [Yes], [Braise, slow roast, smoke],
    [Breast, riblets], [Yes], [Slow roast, braise, smoke],
    [Shank], [No], [Braise],
    table.hline(),
  ),
  kind: table,
  caption: [Lamb cuts.],
) <tbl-lamb-cuts>

== Landed white meat (chicken, turkey, etc.)

== Water fowl (duck, goose, etc.)