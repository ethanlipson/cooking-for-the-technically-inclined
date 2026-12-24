// Diagrams drawn natively in Typst. Each function returns content;
// wrap it in #figure(..., caption: [...]) where it's used.
#import "../style.typ": web-or

// On the web, a drawn diagram is embedded as an SVG.
#let web-frame(body) = web-or(() => html.elem("div", attrs: (class: "diagram"), html.frame(body)), body)

// Photos side by side on the web: CSS lays them out, and they stack on narrow screens.
#let web-photos(items) = html.elem("div", attrs: (class: "photo-row"), items.map(((path, label)) =>
  html.elem("div", attrs: (class: "photo"))[#image(path)#html.elem("div", attrs: (class: "photo-label"), label)]
).join())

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
#let photo-pair(a, a-label, b, b-label, height: 1.9in) = web-or(() => web-photos(((a, a-label), (b, b-label))), grid(
  columns: (1fr, 1fr),
  column-gutter: 0.15in,
  row-gutter: 5pt,
  image(a, width: 100%, height: height, fit: "cover"),
  image(b, width: 100%, height: height, fit: "cover"),
  align(center, text(9pt, a-label)),
  align(center, text(9pt, b-label)),
))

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

// Center temperature of a 1-inch steak over time, from a finite-difference
// heat simulation: fridge-cold start, surface pinned near 212 F while wet,
// then rising as the crust dries. Axes are qualitative; the window ends just
// past medium so the plot shows the stretch where cooking speeds up.
#let s-curve-data = ((0.0002, -0.0073),(0.0115, -0.0073),(0.0231, -0.0073),(0.0344, -0.0073),(0.0457, -0.0073),(0.0570, -0.0073),(0.0683, -0.0073),(0.0799, -0.0071),(0.0912, -0.0067),(0.1025, -0.0060),(0.1138, -0.0047),(0.1254, -0.0029),(0.1367, -0.0004),(0.1480, 0.0030),(0.1593, 0.0072),(0.1706, 0.0122),(0.1822, 0.0180),(0.1935, 0.0245),(0.2048, 0.0319),(0.2161, 0.0399),(0.2274, 0.0485),(0.2390, 0.0578),(0.2503, 0.0675),(0.2616, 0.0778),(0.2729, 0.0885),(0.2842, 0.0997),(0.2958, 0.1112),(0.3071, 0.1231),(0.3184, 0.1352),(0.3297, 0.1476),(0.3410, 0.1603),(0.3526, 0.1732),(0.3639, 0.1863),(0.3752, 0.1995),(0.3865, 0.2130),(0.3978, 0.2265),(0.4094, 0.2403),(0.4207, 0.2542),(0.4320, 0.2681),(0.4433, 0.2821),(0.4546, 0.2963),(0.4662, 0.3105),(0.4775, 0.3247),(0.4888, 0.3391),(0.5001, 0.3535),(0.5114, 0.3679),(0.5230, 0.3824),(0.5343, 0.3969),(0.5456, 0.4115),(0.5569, 0.4260),(0.5682, 0.4406),(0.5798, 0.4553),(0.5911, 0.4699),(0.6024, 0.4846),(0.6137, 0.4993),(0.6250, 0.5140),(0.6366, 0.5286),(0.6479, 0.5434),(0.6592, 0.5581),(0.6705, 0.5728),(0.6818, 0.5875),(0.6934, 0.6023),(0.7047, 0.6170),(0.7160, 0.6317),(0.7273, 0.6465),(0.7386, 0.6612),(0.7502, 0.6759),(0.7615, 0.6906),(0.7728, 0.7054),(0.7841, 0.7201),(0.7957, 0.7348),(0.8070, 0.7495),(0.8183, 0.7642),(0.8296, 0.7789),(0.8409, 0.7936),(0.8525, 0.8083),(0.8638, 0.8230),(0.8751, 0.8376),(0.8864, 0.8524),(0.8977, 0.8670),(0.9093, 0.8817),(0.9206, 0.8964),(0.9319, 0.9110),(0.9432, 0.9256),(0.9545, 0.9403),(0.9661, 0.9549),(0.9774, 0.9695),(0.9887, 0.9842),(1.0000, 0.9987),(1.0000, 0.9987))

#let s-curve(width: 4.2in, height: 1.3in) = web-frame({
  // Normalized: y = 0 at 40 F, y = 1 at 150 F.
  let ny(f) = (f - 40) / (150 - 40)
  let px(x) = x * width
  let py(y) = height - y * height * 0.95
  let pts = s-curve-data.map(((x, y)) => (px(x), py(calc.max(y, 0))))
  let path = (curve.move(pts.first()),) + pts.slice(1).map(p => curve.line(p))
  // Point on the curve where it first reaches level y.
  let at(y) = {
    let i = s-curve-data.position(((_, v)) => v >= y)
    let (x0, y0) = s-curve-data.at(i - 1)
    let (x1, y1) = s-curve-data.at(i)
    let f = (y - y0) / (y1 - y0)
    (px(x0 + f * (x1 - x0)), py(y))
  }
  let dot((x, y)) = place(dx: x - 2.5pt, dy: y - 2.5pt, circle(radius: 2.5pt, fill: rgb("#b23a48"), stroke: none))
  let (xr, yr) = at(ny(130))
  let (xm, ym) = at(ny(145))
  let lead = 0.5pt + luma(110)

  block(width: width + 30pt, height: height + 24pt, inset: (left: 30pt), {
    place(line(start: (0pt, 0pt), end: (0pt, height), stroke: 0.7pt))
    place(line(start: (0pt, height), end: (width, height), stroke: 0.7pt))
    place(dx: width - 18pt, dy: height + 5pt, text(9pt)[time])
    place(dx: -26pt, dy: height / 2 + 40pt, rotate(-90deg, origin: top + left, text(9pt)[center temperature]))
    place(curve(stroke: 1.4pt + rgb("#5b3a1e"), ..path))
    dot((xr, yr))
    dot((xm, ym))
    place(line(start: (xr + 2pt, yr + 2pt), end: (xr + 16pt, yr + 14pt), stroke: lead))
    place(dx: xr + 18pt, dy: yr + 10pt, text(9pt)[medium rare])
    place(line(start: (xm - 2pt, ym - 2pt), end: (xm - 16pt, ym - 14pt), stroke: lead))
    place(dx: xm - 80pt, dy: ym - 22pt, box(width: 62pt, align(right, text(9pt)[medium])))
  })
})

// Pan temperature over time: preheat toward the empty-pan equilibrium,
// then food goes in, the temperature dips and recovers to a lower plateau.
// Normalized units; no numbers shown.
#let pan-temp(width: 4.2in, height: 1.1in) = web-frame({
  let t1 = 0.24        // food added, well before the empty pan levels off
  let hi = 1.0         // empty-pan equilibrium
  let lo = 0.40        // equilibrium with food
  let tau = 0.28       // preheat time constant
  let T1 = hi * (1 - calc.exp(-t1 / tau))
  let a = 0.025        // fast initial drop
  let c = 0.11         // recovery
  let D = 0.30         // depth of the dip below the plateau
  let T(t) = if t <= t1 { hi * (1 - calc.exp(-t / tau)) } else {
    let s = t - t1
    lo + (T1 - lo) * calc.exp(-s / a) - D * (calc.exp(-s / c) - calc.exp(-s / a))
  }
  let px(x) = x * width
  let py(y) = height - y * height * 0.92
  let n = 240
  let pts = range(n + 1).map(i => { let t = i / n; (px(t), py(T(t))) })
  let path = (curve.move(pts.first()),) + pts.slice(1).map(p => curve.line(p))

  block(width: width + 30pt, height: height + 22pt, inset: (left: 30pt), {
    place(line(start: (0pt, 0pt), end: (0pt, height), stroke: 0.7pt))
    place(line(start: (0pt, height), end: (width, height), stroke: 0.7pt))
    // Where the pan would have gone with no food.
    let ghost = range(n + 1).map(i => t1 + (1 - t1) * i / n).map(t => (px(t), py(hi * (1 - calc.exp(-t / tau)))))
    let gpath = (curve.move(ghost.first()),) + ghost.slice(1).map(p => curve.line(p))
    place(curve(stroke: (paint: rgb("#5b3a1e"), thickness: 1.1pt, dash: "dashed"), ..gpath))
    place(dx: width - 70pt, dy: py(hi * (1 - calc.exp(-1.0 / tau))) - 13pt, box(width: 70pt, align(right, text(8.5pt)[without food])))
    place(dx: width - 70pt, dy: py(T(1.0)) - 13pt, box(width: 70pt, align(right, text(8.5pt)[with food])))
    // Oil smoke point, on the no-food curve.
    let smoke = 0.8
    let ts = -tau * calc.ln(1 - smoke / hi)
    place(dx: px(ts) - 2.5pt, dy: py(smoke) - 2.5pt, circle(radius: 2.5pt, fill: rgb("#b23a48"), stroke: none))
    place(dx: px(ts) - 34pt, dy: py(smoke) - 15pt, box(width: 60pt, align(center, text(8.5pt)[oil smokes])))
    // Food added: a dot at the kink, labelled.
    place(dx: px(t1) - 2.5pt, dy: py(T1) - 2.5pt, circle(radius: 2.5pt, fill: rgb("#b23a48"), stroke: none))
    place(dx: px(t1) - 70pt, dy: py(T1) - 12pt, box(width: 64pt, align(right, text(8.5pt)[food added])))
    place(curve(stroke: 1.4pt + rgb("#5b3a1e"), ..path))
    // Axis labels.
    place(dx: width - 18pt, dy: height + 5pt, text(9pt)[time])
    place(dx: -26pt, dy: height / 2 + 40pt, rotate(-90deg, origin: top + left, text(9pt)[pan temperature]))
  })
})

// A row of photos, each cropped to the same height, with optional labels.
// By default they share the full width; pass `width` to fix each photo's width.
//   photo-row(("a.jpg", [A]), ("b.jpg", [B]), ("c.jpg", [C]))
#let photo-row(height: 1.4in, width: auto, ..items) = web-or(() => web-photos(items.pos()), {
  let items = items.pos()
  let n = items.len()
  grid(
    columns: (if width == auto { 1fr } else { width },) * n,
    column-gutter: 0.12in,
    row-gutter: 5pt,
    ..items.map(((path, _)) => image(path, width: 100%, height: height, fit: "cover")),
    ..items.map(((_, label)) => align(center, text(9pt, label))),
  )
})
