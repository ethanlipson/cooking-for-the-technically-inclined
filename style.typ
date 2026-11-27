// Shared styling and helpers. Every chapter imports this file.

// Draft notes show by default. To hide them:
//   typst compile main.typ --input draft=false
#let draft = sys.inputs.at("draft", default: "true") == "true"

#let doc(body) = {
  set document(title: "Cooking, for the Technically Inclined")
  set page(paper: "us-letter", margin: (x: 1.1in, y: 1in), numbering: "1")
  set text(font: "Libertinus Serif", size: 11pt)
  set par(justify: true, leading: 0.65em)
  set heading(numbering: "1.1")
  show heading.where(level: 1): set block(above: 2em, below: 1em)
  show heading.where(level: 2): set block(above: 1.4em, below: 0.8em)
  body
}

// The bold one-sentence claim that opens a section. Skimmers read only these.
#let claim(body) = block(
  stroke: (left: 2pt + black),
  inset: (left: 10pt, y: 4pt),
  below: 1em,
)[*#body*]

// A short "how it fails" note, used under each technique.
#let fails(body) = block(inset: (left: 10pt), below: 1em)[_Failure modes._ #body]

// A draft placeholder: gray box, hidden when draft=false.
#let todo(body) = if draft {
  block(
    fill: luma(240),
    inset: 8pt,
    radius: 3pt,
    width: 100%,
    text(fill: luma(70), size: 9.5pt)[*TODO* #body],
  )
}
