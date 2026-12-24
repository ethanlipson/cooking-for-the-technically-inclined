#import "style.typ": *
#show: doc

// On the website the page template shows the title, so the web build skips it.
#if not is-web [
  #align(center)[
    #text(size: 22pt)[Cooking, for the Technically Inclined]
    #v(0.5em)
  ]
]

#[
  #set text(size: 9.5pt)
  #set par(leading: 0.5em)
  // Tight spacing keeps all three levels on one page.
  #show outline.entry: set block(spacing: 0.25em)
  #show outline.entry.where(level: 1): set block(above: 0.45em)
  #show outline.entry.where(level: 1): strong
  #outline(title: "Contents", depth: 3, indent: auto)
]
#if not is-web { pagebreak() }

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
#include "appendices/cuts.typ"
#include "appendices/further-reading.typ"

// Image credits, generated from images/credits.yaml. CC licenses require attribution
// and a note of any changes, so every third-party photo is listed here.
#heading(numbering: none)[Image Credits]
#[
  #set text(size: 9pt)
  #set par(justify: false, spacing: 0.6em)
  #let sentence(s) = upper(s.first()) + s.slice(s.first().len())
  #for e in yaml("images/credits.yaml").used.filter(e => e.at("url", default: "") != "") [
    #ref(label(e.figure))#if e.at("position", default: "") != "" [ (#e.position)]:
    #link(e.url)["#e.title"] by #e.author,
    #if e.at("license_url", default: "") != "" { link(e.license_url, e.license) } else { e.license }.
    #if not e.at("modified", default: "none").starts-with("none") [#sentence(e.modified).]

  ]
  All other photos are by the author.
]
