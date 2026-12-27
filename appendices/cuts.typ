#import "../style.typ": *

= Cuts of Meat <app-cuts>

In addition to understanding the cuts of meat on each animal, it's helpful to know the mapping between the red meat cuts, since they cook similarly. The cooking recommendations in Tables #ref(<tbl-beef-cuts>, supplement: none)#sym.dash.en#ref(<tbl-duck-cuts>, supplement: none) are *not* rules, but rather indications of which techniques are commonly seen. With enough skill, you can probably successfully do anything to anything, accounting for the constraints in @sec-proteins.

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
    [Flank, skirt], [---], [---], [Moderately tender],
    [Chuck, flat iron], [Shoulder], [Shoulder], [Tough],
    row-note(4)[Exception: beef flat iron comes from the chuck but is tender.],
    [Brisket, short ribs], [Belly, spare ribs], [Breast, riblets], [Tough],
    [Shank], [Hock], [Shank], [Tough],
    table.hline(),
  ),
  caption: [Cut regions across animals.],
) <tbl-cut-map>

#figure(
  block(width: 4.35in, {
    table(
      columns: (1.3in, 0.6in, 0.65in, 0.65in, 1.15in),
      align: (left, left, center, center, center),
      stroke: none,
      inset: (x: 6pt, y: 4pt),
      table.hline(),
      table.header([*Cut*], [*Fatty*], [*Sear*], [*Roast*], [*Low and slow*]),
      table.hline(stroke: 0.5pt),
      [Ribeye], [Yes], [#sym.checkmark], [#sym.checkmark], [],
      [Strip], [No], [#sym.checkmark], [#sym.checkmark], [],
      [Tenderloin#super[a]], [No], [#sym.checkmark], [#sym.checkmark], [],
      [Flat iron], [Yes], [#sym.checkmark], [], [],
      [Top sirloin], [No], [#sym.checkmark], [#sym.checkmark], [],
      [Flank], [No], [#sym.checkmark], [], [#sym.checkmark],
      [Skirt], [Yes], [#sym.checkmark], [], [],
      [Round#super[b]], [No], [], [#sym.checkmark], [#sym.checkmark],
      [Chuck], [Yes], [], [], [#sym.checkmark],
      [Short ribs], [Yes], [], [], [#sym.checkmark],
      [Brisket], [Yes], [], [], [#sym.checkmark],
      [Shank], [No], [], [], [#sym.checkmark],
      table.hline(),
    )
    table-notes[Searing without roasting or sous viding is not recommended since a whole beef tenderloin is huge.][Very lean; slice thin against the grain.]
  }),
  kind: table,
  caption: [Beef cuts.],
) <tbl-beef-cuts>

#figure(
  block(width: 4.35in, {
    table(
      columns: (1.3in, 0.6in, 0.65in, 0.65in, 1.15in),
      align: (left, left, center, center, center),
      stroke: none,
      inset: (x: 6pt, y: 4pt),
      table.hline(),
      table.header([*Cut*], [*Fatty*], [*Sear*], [*Roast*], [*Low and slow*]),
      table.hline(stroke: 0.5pt),
      [Tenderloin], [No], [#sym.checkmark], [#sym.checkmark], [],
      [Loin chops], [No], [#sym.checkmark], [#sym.checkmark], [],
      [Loin roast], [No], [], [#sym.checkmark], [#sym.checkmark],
      [Shoulder], [Yes], [], [], [#sym.checkmark],
      [Belly], [Yes], [], [], [#sym.checkmark],
      [Ribs], [Yes], [], [], [#sym.checkmark],
      [Hock], [No], [], [], [#sym.checkmark],
      table.hline(),
    )
  }),
  kind: table,
  caption: [Pork cuts.],
) <tbl-pork-cuts>

#figure(
  block(width: 4.35in, {
    table(
      columns: (1.3in, 0.6in, 0.65in, 0.65in, 1.15in),
      align: (left, left, center, center, center),
      stroke: none,
      inset: (x: 6pt, y: 4pt),
      table.hline(),
      table.header([*Cut*], [*Fatty*], [*Sear*], [*Roast*], [*Low and slow*]),
      table.hline(stroke: 0.5pt),
      [Rack], [Yes], [#sym.checkmark], [#sym.checkmark], [],
      [Loin chops], [Yes], [#sym.checkmark], [], [],
      [Leg], [No], [#sym.checkmark], [#sym.checkmark], [#sym.checkmark],
      [Shoulder], [Yes], [], [], [#sym.checkmark],
      [Breast, riblets], [Yes], [], [], [#sym.checkmark],
      [Shank], [No], [], [], [#sym.checkmark],
      table.hline(),
    )
  }),
  kind: table,
  caption: [Lamb cuts.],
) <tbl-lamb-cuts>

#figure(
  block(width: 4.35in, {
    table(
      columns: (1.3in, 0.6in, 0.65in, 0.65in, 1.15in),
      align: (left, left, center, center, center),
      stroke: none,
      inset: (x: 6pt, y: 4pt),
      table.hline(),
      table.header([*Cut*], [*Fatty*], [*Sear*], [*Roast*], [*Low and slow*]),
      table.hline(stroke: 0.5pt),
      [Breast], [No], [#sym.checkmark], [#sym.checkmark], [],
      [Thigh], [Yes], [#sym.checkmark], [#sym.checkmark], [#sym.checkmark],
      [Drumstick], [Yes], [], [#sym.checkmark], [#sym.checkmark],
      [Wing], [Yes], [], [#sym.checkmark], [],
      [Whole bird#super[ab]], [Mixed], [], [#sym.checkmark], [],
      table.hline(),
    )
    table-notes[Chicken: either spatchcock or sear thigh-side down on medium for $10 en 15$ minutes before roasting.][Turkey: I recommend deboning the turkey and cooking the pieces separately. You can ask your butcher to do it for you.]
  }),
  kind: table,
  caption: [Chicken and turkey cuts.],
) <tbl-chicken-cuts>

#figure(
  block(width: 4.35in, {
    table(
      columns: (1.3in, 0.6in, 0.65in, 0.65in, 1.15in),
      align: (left, left, center, center, center),
      stroke: none,
      inset: (x: 6pt, y: 4pt),
      table.hline(),
      table.header([*Cut*], [*Fatty*], [*Sear*], [*Roast*], [*Low and slow*]),
      table.hline(stroke: 0.5pt),
      [Breast#super[a]], [Yes], [#sym.checkmark], [], [],
      [Legs], [Yes], [], [], [#sym.checkmark],
      [Whole bird], [Yes], [], [#sym.checkmark], [#sym.checkmark],
      table.hline(),
    )
    table-notes[Score the skin and start skin-side down in a cold pan to render the fat. Cook it like steak, to medium rare.]
  }),
  kind: table,
  caption: [Duck and goose cuts.],
) <tbl-duck-cuts>
