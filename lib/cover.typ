// Cover: the Bin(24, 1/2) histogram under its normal density, tilted and faded,
// with the title in the lower right corner. All shapes are computed.
#import "style.typ": accent

#let cover(title) = {
  let (n, p) = (24, 0.5)
  let (mu, sd) = (n * p, calc.sqrt(n * p * (1 - p)))
  let phi(x) = calc.exp(-calc.pow((x - mu) / sd, 2) / 2) / (sd * calc.sqrt(2 * calc.pi))
  let mass(k) = calc.binom(n, k) * calc.pow(p, k) * calc.pow(1 - p, n - k)

  // Coordinates: one unit of x is `ux`, the peak of the density is `top` high.
  let (ux, top) = (1.72cm, 15.5cm)
  let (lo, hi) = (-1.0, n + 1.0)
  let X(x) = (x - lo) * ux
  let Y(y) = top - y / phi(mu) * top
  let fade(t) = color.mix((accent, 100% - t), (white, t))
  let xs = range(0, 301).map(i => lo + (hi - lo) * i / 300)
  let pts = xs.map(x => (X(x), Y(phi(x))))

  let picture = box(width: X(hi), height: top, {
    // area under the density
    place(polygon(fill: fade(93%), (X(lo), top), ..pts, (X(hi), top)))
    // histogram
    for k in range(0, n + 1) {
      place(dx: X(k - 0.5) + 0.06cm, dy: Y(mass(k)),
        rect(width: ux - 0.12cm, height: top - Y(mass(k)), fill: fade(86%)))
    }
    // density
    place(curve(stroke: (paint: fade(62%), thickness: 5pt, join: "round"),
      curve.move(pts.first()), ..pts.slice(1).map(q => curve.line(q))))
    place(line(start: (X(lo), top), end: (X(hi), top), stroke: 2pt + fade(70%)))
  })

  block(width: 100%, height: 100%, clip: true, {
    place(center + horizon, dx: -1.2cm, dy: -2.6cm, rotate(-24deg, picture))
    place(bottom + right, dx: -2.2cm, dy: -2.4cm,
      text(46pt, weight: "bold", fill: accent, title))
  })
}
