// Diagrams drawn natively in Typst. Each function returns content;
// wrap it in #figure(..., caption: [...]) where it's used.

#let browning-orange = rgb("#e0a060")
#let browning-light = rgb("#f2dcb8")
#let water-blue = rgb("#cfe3f5")

// Two pans side by side: spaced food browns, crowded food sits in a puddle.
#let pan-crowding() = {
  let P = 2.6in
  let H = 84pt
  let rim = 30pt
  let floor = 78pt
  let food-h = 16pt

  let pan() = place(curve(
    stroke: 1.6pt + luma(60),
    curve.move((0pt, rim)),
    curve.line((12pt, floor)),
    curve.line((P - 12pt, floor)),
    curve.line((P, rim)),
  ))

  let piece(dx, w, fill: browning-orange) = place(dx: dx, dy: floor - food-h - 1pt,
    rect(width: w, height: food-h, radius: 3pt, fill: fill, stroke: 0.6pt + luma(90)))

  let steam(dx, dy) = place(dx: dx, dy: dy, text(13pt, fill: luma(130))[↑])

  let spaced = block(width: P, height: H, {
    pan()
    for i in range(3) { piece(26pt + i * 52pt, 32pt) }
    for i in range(3) { steam(36pt + i * 52pt, 22pt) }
    for i in range(2) { steam(63pt + i * 52pt, 34pt) }
  })

  let crowded = block(width: P, height: H, {
    pan()
    for i in range(6) { piece(16pt + i * 26pt, 24pt, fill: rgb("#cdbfae")) }
    // Water pooled around the food, drawn translucent on top.
    place(dx: 11pt, dy: floor - 9pt, rect(width: P - 22pt, height: 8pt, fill: rgb(90, 150, 210, 110), stroke: none))
    steam(60pt, 36pt)
    steam(115pt, 36pt)
  })

  grid(
    columns: (1fr, 1fr),
    column-gutter: 0.3in,
    row-gutter: 6pt,
    align(center, spaced), align(center, crowded),
    align(center, text(9pt)[*Spaced.* Water boils off as fast as it comes out. The surface dries and browns.]),
    align(center, text(9pt)[*Crowded.* Water comes out faster than it boils off. The food simmers at 212 °F.]),
  )
}

// Placeholder for a photo you'll take. Shows only in draft builds.
#let photo-todo(description) = rect(
  width: 100%,
  height: 1.6in,
  fill: luma(240),
  stroke: (dash: "dashed", paint: luma(160)),
  align(center + horizon, text(9pt, fill: luma(90))[*PHOTO TODO* \ #description]),
)

// Two photos side by side at the same height, each with a small label.
// Paths are relative to this file's caller, so pass "../images/...".
#let photo-pair(a, a-label, b, b-label, height: 1.9in) = grid(
  columns: (1fr, 1fr),
  column-gutter: 0.15in,
  row-gutter: 5pt,
  image(a, width: 100%, height: height, fit: "cover"),
  image(b, width: 100%, height: height, fit: "cover"),
  align(center, text(9pt, a-label)),
  align(center, text(9pt, b-label)),
)

// Steak cross-sections: how cooking speed shapes the doneness gradient.
#let crust-brown = rgb("#5b3a1e")
#let grey-band = rgb("#a39088")
#let pink-meat = rgb("#e29a9a")
#let rare-center = rgb("#d77f84")

#let steak-section(stops, label, width: 2.7in, height: 0.95in) = {
  let fill = gradient.linear(..stops, dir: ttb)
  align(center, stack(
    spacing: 7pt,
    rect(width: width, height: height, radius: 12pt, fill: fill, stroke: 0.8pt + crust-brown),
    text(9pt, label),
  ))
}

#let steak-gradient() = {
  // Stops run top surface -> center -> bottom surface (symmetric).
  let hard = (
    (crust-brown, 0%), (crust-brown, 5%), (grey-band, 7.5%), (grey-band, 20%),
    (pink-meat, 31%), (rare-center, 50%), (pink-meat, 69%),
    (grey-band, 80%), (grey-band, 92.5%), (crust-brown, 95%), (crust-brown, 100%),
  )
  let gentle = (
    (crust-brown, 0%), (crust-brown, 4%), (grey-band, 5.5%), (pink-meat, 9%),
    (rare-center, 50%),
    (pink-meat, 91%), (grey-band, 94.5%), (crust-brown, 96%), (crust-brown, 100%),
  )
  let swatch(c, name) = box[#box(width: 9pt, height: 9pt, fill: c, radius: 1.5pt, baseline: 1pt) #h(3pt) #name]

  stack(
    spacing: 10pt,
    grid(
      columns: (1fr, 1fr),
      column-gutter: 0.3in,
      steak-section(hard, [*High heat the whole time.* Thick grey band, \ pink only in the middle.]),
      steak-section(gentle, [*Gentle heat, then a quick sear.* \ Pink nearly edge to edge.]),
    ),
    align(center, text(8.5pt, {
      swatch(crust-brown, [crust])
      h(14pt)
      swatch(grey-band, [overcooked (grey)])
      h(14pt)
      swatch(pink-meat, [on target (medium-rare)])
    })),
  )
}
