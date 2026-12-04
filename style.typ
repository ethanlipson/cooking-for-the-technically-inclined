// Shared styling and helpers. Every chapter imports this file.

// Draft notes show by default. To hide them:
//   typst compile main.typ --input draft=false
#let draft = sys.inputs.at("draft", default: "true") == "true"

// Theorem-like blocks share one counter, numbered by chapter: 2.1, 2.2, ...
// Optional name; add a label to cite with @.
//   #theorem[Water inhibits browning.] <thm-water>
//   #corollary(name: [Crowding])[Crowded pans don't brown.] <cor-crowding>
#let thm-counter = counter(figure.where(kind: "theorem"))

#let thm-show(it) = block(width: 100%, above: 1.2em, below: 1.2em)[
  #set align(left)
  #set par(justify: true)
  *#it.supplement #it.counter.display(it.numbering)*#if it.caption != none [ (#it.caption.body)]*.*
  #emph(it.body)
]

// Numbers like 2.1 in chapters and B.1 in appendices, following the chapter heading's style.
#let chapter-numbering(n) = {
  let chapters = query(heading.where(level: 1).before(here()))
  let pattern = if chapters.len() > 0 and chapters.last().numbering != none { chapters.last().numbering } else { "1.1" }
  numbering(pattern, counter(heading).get().first(), n)
}

#let thm-numbering(n) = chapter-numbering(n)

#let theorem(name: none, body) = figure(
  kind: "theorem", supplement: [Theorem], numbering: thm-numbering,
  caption: name, body,
)

#let corollary(name: none, body) = figure(
  kind: "theorem", supplement: [Corollary], numbering: thm-numbering,
  caption: name, body,
)

#let doc(body) = {
  set document(title: "Cooking, for the Technically Inclined")
  set page(paper: "us-letter", margin: (x: 1.1in, y: 1in), numbering: "1")
  set text(font: "Libertinus Serif", size: 11pt)
  set par(justify: true, leading: 0.65em)
  set heading(numbering: "1.1")
  show heading.where(level: 1): set block(above: 2em, below: 1em)
  show heading.where(level: 2): set block(above: 1.4em, below: 0.8em)

  // Restart theorem numbering at each chapter.
  show heading.where(level: 1): it => {
    thm-counter.update(0)
    counter(figure.where(kind: image)).update(0)
    counter(figure.where(kind: table)).update(0)
    it
  }

  // Figures: numbered by chapter (Figure 2.1), small captions.
  set figure(numbering: chapter-numbering)
  show figure.caption: set text(size: 9.5pt)
  show figure.where(kind: table): set figure.caption(position: top)
  show table: set par(justify: false)
  show table: set text(hyphenate: false)
  show figure.where(kind: image): set block(above: 1.4em, below: 1.4em)
  show figure.where(kind: "theorem"): thm-show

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

// A side note: tinted box with a "Note" label.
//   #note[When browning in batches, ...]
//   #note(title: [Tip])[...]
#let note(title: [Note], body) = block(
  width: 100%,
  fill: luma(245),
  stroke: (left: 2.5pt + luma(150)),
  inset: (x: 12pt, y: 9pt),
  above: 1.2em,
  below: 1.2em,
)[
  #text(weight: "bold", size: 9.5pt, upper(title))
  #v(-0.4em)
  #body
]

// A small note spanning a table row, placed right after the row it explains.
//   [Tenderloin], [Tender], ..., row-note(4)[Pan roast since it's so large.],
#let row-note(cols, body) = table.cell(
  colspan: cols,
  inset: (x: 6pt, top: 0pt, bottom: 5pt),
  text(size: 8.5pt, style: "italic", fill: luma(90), body),
)

// Notes under a table, keyed by superscript letters in the cells.
//   [Tenderloin#super[a]], ...  then after the table:  #table-notes[Pan roast it.][Second note.]
#let table-notes(..notes) = block(above: 4pt, width: 100%, {
  set align(left)
  set text(size: 8pt, style: "italic", fill: luma(90))
  set par(justify: false, leading: 0.45em)
  for (i, n) in notes.pos().enumerate() {
    block(above: 3pt, below: 0pt)[#super(numbering("a", i + 1)) #n]
  }
})

// A labeled group of short items laid out as bullets in columns.
// An item too long for one column spans as many columns as it needs.
//   #bullet-group([Acids], cols: 4)[Lemons][Limes][Red wine vinegar]
#let bullet-group(label, cols: 4, ..items) = block(above: 0.9em, below: 0.6em, breakable: false, {
  set par(justify: false)
  block(below: 0.4em)[*#label*]
  layout(size => {
    let gutter = 1em.to-absolute()
    let mark-gap = 0.35em.to-absolute()
    let col-w = (size.width - gutter * (cols - 1)) / cols
    let entry(it) = grid(columns: (auto, 1fr), column-gutter: mark-gap, [#sym.bullet], it)
    // Pack items into rows ourselves, so a wide item starts a new row instead of overflowing.
    let cells = ()
    let pos = 0
    for it in items.pos() {
      let w = measure(box[#sym.bullet#h(mark-gap)#it]).width
      let span = if size.width == float.inf * 1pt { 1 } else {
        calc.max(1, calc.min(cols, int(calc.ceil((w + gutter) / (col-w + gutter)))))
      }
      if pos + span > cols {
        cells += (grid.cell(colspan: cols - pos)[],)
        pos = 0
      }
      cells += (grid.cell(colspan: span, entry(it)),)
      pos = calc.rem(pos + span, cols)
    }
    grid(
      columns: (1fr,) * cols,
      row-gutter: 0.55em,
      column-gutter: gutter,
      ..cells,
    )
  })
})
