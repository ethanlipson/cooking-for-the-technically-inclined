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
  #outline(title: "Contents", depth: 2, indent: auto)
]
#pagebreak()

#include "chapters/00-read-first.typ"
#include "chapters/01-heat.typ"
#include "chapters/02-water.typ"
#include "chapters/03-transformations.typ"
#include "chapters/04-flavor.typ"
#include "chapters/05-techniques.typ"
#include "chapters/06-composition.typ"
#include "chapters/07-first-sequence.typ"

// Appendices: lettered.
#counter(heading).update(0)
#set heading(numbering: "A.1", supplement: [Appendix])
#include "appendices/a-equipment.typ"
#include "appendices/b-safety.typ"
#include "appendices/c-tables.typ"
