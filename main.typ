#import "style.typ": *
#show: doc

#align(center)[
  #text(size: 22pt)[Cooking, for the Technically Inclined]
  #v(0.5em)
]

#include "chapters/00.typ"
#include "chapters/01.typ"
#include "chapters/02.typ"
#include "chapters/03.typ"
#include "chapters/04.typ"
#include "chapters/05.typ"
#include "chapters/06.typ"
#include "chapters/07.typ"

// Appendices: lettered.
#counter(heading).update(0)
#set heading(numbering: "A.1", supplement: [Appendix])
#include "appendices/a.typ"
#include "appendices/b.typ"
#include "appendices/c.typ"
