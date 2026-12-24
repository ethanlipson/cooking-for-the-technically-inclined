#import "@preview/meander:0.3.0"
// Shared styling and helpers. Every chapter imports this file.

// Draft notes show by default. To hide them:
//   typst compile main.typ --input draft=false
#let draft = sys.inputs.at("draft", default: "true") == "true"

// The website build swaps page layout for web elements (see scripts/build-web.sh):
//   typst compile --features html --format html --input web=true main.typ
// `web` is a function so HTML-only elements are only built in the HTML build.
//   #web-or(() => html.elem("aside", body), block(body))
#let is-web = sys.inputs.at("web", default: "false") == "true"
#let web-or(web, print) = if is-web { web() } else { print }

// Numbers like 2.1 in chapters and B.1 in appendices, following the chapter heading's style.
#let chapter-numbering(n) = {
  let chapters = query(heading.where(level: 1).before(here()))
  let pattern = if chapters.len() > 0 and chapters.last().numbering != none { chapters.last().numbering } else { "1.1" }
  numbering(pattern, counter(heading).get().first(), n)
}

#let doc(body) = {
  set document(title: "Cooking, for the Technically Inclined", author: "Ethan Lipson")
  set page(paper: "us-letter", margin: (x: 1.1in, y: 1in), numbering: "1")
  set text(font: "Libertinus Serif", size: 11pt)
  set par(justify: true, leading: 0.65em)
  // Color web links so they're recognizable. Internal links (contents, cross-references, footnotes) stay black.
  show link: it => if type(it.dest) == str { text(fill: rgb("#1f4e99"), it) } else { it }
  set heading(numbering: "1.1")
  show heading.where(level: 1): set block(above: 2em, below: 1em)
  show heading.where(level: 2): set block(above: 1.4em, below: 0.8em)

  show heading.where(level: 1): it => {
    // Place any pending floating figures before a new chapter starts.
    place.flush()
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
  // Image figures float to the top or bottom of a page instead of leaving a gap at a page break.
  show figure.where(kind: image): set figure(placement: auto)

  // HTML has no native math, so equations are embedded as SVG.
  show math.equation: it => if is-web {
    html.elem(if it.block { "div" } else { "span" }, attrs: (class: if it.block { "math-block" } else { "math-inline" }), html.frame(it))
  } else { it }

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
// Pass breakable: false to keep a note (e.g. one holding a figure) on one page.
#let note(title: [Note], breakable: true, body) = web-or(
  () => html.elem("aside", attrs: (class: "note"))[#html.elem("div", attrs: (class: "note-title"), title)#body],
  block(
  width: 100%,
  breakable: breakable,
  fill: luma(245),
  stroke: (left: 2.5pt + luma(150)),
  inset: (x: 12pt, y: 9pt),
  above: 1.2em,
  below: 1.2em,
)[
  #text(weight: "bold", size: 9.5pt, upper(title))
  #v(-0.4em)
  #body
],
)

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

// A labeled group of short bulleted items that flow and wrap like text.
//   #bullet-group([Acids])[Lemons][Limes][Red wine vinegar]
#let bullet-group(label, ..items) = web-or(
  () => html.elem("div", attrs: (class: "bullet-group"))[
    #html.elem("div", attrs: (class: "bullet-group-label"), strong(label))
    #html.elem("ul", items.pos().map(it => html.elem("li", it)).join())
  ],
  block(above: 0.9em, below: 0.6em, breakable: false, {
  set par(justify: false, leading: 0.75em)
  block(below: 0.4em)[*#label*]
  // Items flow left to right and wrap like text, so the reading order is unambiguous.
  items.pos().map(it => box[#sym.bullet#h(0.35em)#it]).join(h(1.5em, weak: true))
}))

// A figure beside the text it illustrates; the text wraps around and continues below it.
//   #wrap-fig(figure(image(...), caption: [...]) <fig-x>, align: left)[Text...]
#let wrap-fig(fig, align: right, width: 2.2in, body) = if is-web {
  // On the web the photo floats beside the text with CSS (narrow screens stack it above).
  html.elem("div", attrs: (class: "wrap-fig wrap-" + repr(align)), fig)
  body
} else {
  // A show-set, to override the global float rule (a plain set rule would lose to it).
  show figure: set figure(placement: none)
  // Fixed width so a long caption wraps under the image instead of widening the figure.
  let fig = block(width: width, fig)
  let gap = if align == right { (left: 14pt, bottom: 4pt) } else { (right: 14pt, bottom: 4pt) }
  let wrapped = meander.reflow({
    import meander: *
    placed(top + align, boundary: contour.margin(..gap), fig)
    // No container margin (meander defaults to 5mm), so the gap is set only by the photo's margin above.
    container(margin: 0pt)
    content(body)
  })
  context {
    // A wrapped passage can't break across pages (meander errors if it would), so only wrap
    // when the whole passage fits in the room left on this page (margins are 1.1in x 1in; see `doc`).
    // Otherwise set the text normally and let the photo float to a nearby page edge.
    let need = measure(block(width: page.width - 2.2in, wrapped)).height
    // Footnotes on this page take room at the bottom too: their text (set smaller) plus the separator.
    let notes = query(footnote).filter(f => f.location().page() == here().page())
    let notes-height = notes.map(f => measure(block(width: page.width - 2.2in, text(size: 0.85em, f.body))).height + 4pt).sum(default: 0pt)
    if notes.len() > 0 { notes-height += 24pt }
    let room = page.height - 1in - here().position().y - notes-height
    if room >= need {
      block(breakable: false, wrapped)
    } else {
      // Photo after the text, so a heading just before stays with the text rather than the photo.
      body
      place(auto, float: true, clearance: 1.5em, std.align(center, fig))
    }
  }
}

// En dash for ranges in math, e.g. $180 en 200 degree$F. A bare `-` would be a minus sign.
#let en = math.class("normal", sym.dash.en)

// Credit line under a recipe heading, e.g. #adapted-from("Adam Byatt", "https://...").
#let adapted-from(who, url) = web-or(
  () => html.elem("p", attrs: (class: "adapted-from"))[Adapted from #link(url)[#who].],
  block(above: 0.4em, below: 0.8em, sticky: true,
    text(size: 9.5pt, fill: luma(90), style: "italic")[Adapted from #link(url)[#who].]),
)

// Small grey brand recommendation after an equipment item, linked to the product.
// Several options: #pick(("ThermoWorks Dash", url1), ("Thermapen Nano", url2)) reads "(ThermoWorks Dash or Thermapen Nano)".
#let pick(..args) = {
  let items = if args.pos().len() == 2 and type(args.pos().first()) == str { (args.pos(),) } else { args.pos() }
  let body = [(#items.map(((name, url)) => link(url)[#name]).join[ or ])]
  web-or(() => html.elem("span", attrs: (class: "pick"), body), text(size: 9pt, fill: luma(90), body))
}
