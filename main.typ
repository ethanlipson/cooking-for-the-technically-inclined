#import "style.typ": *
#show: doc

#align(center)[
  #text(size: 22pt)[Cooking, for the Technically Inclined]
  #v(0.5em)
]

#[
  #set text(size: 9.5pt)
  #set par(leading: 0.5em)
  #show outline.entry.where(level: 1): set block(above: 0.7em)
  #show outline.entry.where(level: 1): strong
  #outline(title: "Contents", depth: 3, indent: auto)
]
#pagebreak()

#include "chapters/00.typ"
#include "chapters/01.typ"
#include "chapters/02.typ"
#include "chapters/03.typ"
#include "chapters/04.typ"
#include "chapters/05.typ"
#include "chapters/06.typ"

// Appendices: lettered.
#counter(heading).update(0)
#set heading(numbering: "A.1", supplement: [Appendix])
#include "appendices/equipment.typ"
#include "appendices/food-safety.typ"
#include "appendices/flavorings.typ"
#include "appendices/cuts.typ"
#include "appendices/pan-sauces.typ"
