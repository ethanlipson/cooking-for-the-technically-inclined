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

// Image credits, generated from images/credits.yaml.
#heading(numbering: none, outlined: false)[Image credits]
#[
  #set text(size: 9pt)
  #for e in yaml("images/credits.yaml").used [
    - #ref(label(e.figure))#if e.at("position", default: none) != none [, #e.position]:
      "#e.title" by #e.author, #e.license, via #e.source#if e.at("modified", default: "none") not in ("none", "none (resized for layout only)", "screenshot") [; #e.modified].
      #if draft and e.status != "ok" { text(fill: red)[*[#upper(e.status)]*] }
  ]
]
