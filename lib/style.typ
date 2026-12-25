// House style: colored variant, one column, Hungarian.

// Keeps a lead-in and its display on one page.
#let keep = block.with(width: 100%, breakable: false)

#let gap = 1.2em
#let accent = rgb("#2B4C7E")
#let accent-dark = rgb("#1E3558")
#let tints = (
  definition: rgb("#EAF0F7"),
  theorem: rgb("#F6EFE7"),
  example: rgb("#EBF2EA"),
)

// Page, type, vertical rhythm, headings.
#let layout(doc) = {
  set page(paper: "a4", margin: (x: 2.6cm, y: 2.5cm), numbering: "1")
  set text(font: "TeX Gyre Pagella", size: 11pt, lang: "hu")
  show math.equation: set text(font: "New Computer Modern Math")
  set par(justify: true, leading: 0.66em, spacing: gap)
  set block(spacing: gap)
  show math.equation.where(block: true): set block(spacing: 0.75 * gap)
  set heading(numbering: "1.1", supplement: [szakasz])
  show heading: set text(size: 11pt, weight: "bold", fill: accent-dark)
  show heading: set par(justify: false)
  show heading.where(level: 1): set text(size: 12.5pt, fill: accent)
  show heading.where(level: 1): set block(above: 2.5 * gap, below: 1.25 * gap)
  show heading.where(level: 2): set block(above: 2 * gap, below: gap)
  show heading.where(level: 3): set text(weight: "regular", style: "italic")
  show heading.where(level: 3): set block(above: 1.5 * gap, below: gap)
  set table(stroke: none, inset: (x: 5pt, y: 5pt))
  show figure.caption: set text(size: 9.5pt)
  // The (M) (H) (S) (R) (D) scheme of the tests is written as a term list.
  show terms: it => for item in it.children {
    block(width: 100%, grid(columns: (2.5em, 1fr), strong(item.term), item.description))
  }
  doc
}

// Numbering by section; an equation is numbered only if it is labelled.
#let by-section(..n) = {
  let s = counter(heading).get().first()
  if s == 0 { numbering("1", ..n) } else { numbering("1.1", s, ..n) }
}
#let counted = (figure.where(kind: "thm"), figure.where(kind: table), math.equation)
#let numbered(doc) = {
  show heading.where(level: 1): it => {
    place.flush()
    for c in counted { counter(c).update(0) }
    it
  }
  show figure.where(kind: table): set figure(numbering: by-section, supplement: [táblázat], gap: 0.9em)
  set math.equation(numbering: (..n) => "(" + by-section(..n) + ")", supplement: none)
  show math.equation.where(block: true): it => if it.has("label") or it.numbering == none { it } else {
    counter(math.equation).update(n => n - 1)
    math.equation(it.body, block: true, numbering: none)
  }
  show figure.caption.where(kind: table): it => context {
    set par(justify: false)
    let n = it.counter.display(it.numbering)
    block(width: 100%, inset: (x: 2em), align(center)[*#n. #it.supplement.* #it.body])
  }
  // U+2011 joins a suffix to a formula ($k$‑adik) without a line break.
  show "\u{2011}": [#sym.wj;-#sym.wj]
  // Hungarian puts the number of a table or a section first.
  show ref: it => {
    let el = it.element
    if el == none { return it }
    if el.func() == figure and el.kind == table {
      let loc = el.location()
      let s = counter(heading).at(loc).first()
      let n = counter(figure.where(kind: table)).at(loc).first()
      link(loc)[#s.#n. #el.supplement]
    } else if el.func() == heading {
      link(el.location())[#numbering(el.numbering, ..counter(heading).at(el.location())). #el.supplement]
    } else { it }
  }
  doc
}

// Environments on one shared counter. The role selects the tint.
#let env(word, role: none) = (name: none, body) => figure(
  kind: "thm", supplement: word, numbering: by-section, outlined: false,
  [#metadata(role)#if name != none [ (#name)]*.* #body],
)
#let environments(doc) = {
  show figure.where(kind: "thm"): set block(breakable: false)
  show figure.where(kind: "thm"): it => {
    let (role, ..rest) = it.body.children
    let tint = if role.value != none { tints.at(role.value, default: none) }
    block(width: 100%, fill: tint, inset: if tint == none { 0pt } else { (x: 9pt, y: 7pt) }, align(left)[
      *#it.supplement #context it.counter.display(it.numbering)*#rest.join()
    ])
  }
  doc
}
#let definition = env([Definíció], role: "definition")
#let theorem = env([Tétel], role: "theorem")
#let proposition = env([Állítás], role: "theorem")
#let corollary = env([Következmény], role: "theorem")
#let example = env([Példa], role: "example")
#let remark = env([Megjegyzés])

#let proof(head: [Bizonyítás], body) = block(width: 100%)[
  _#head._ #body #box()#h(1fr)#sym.wj#box($square.stroked$)
]

// Full title of a section, as its opening paragraph.
#let topic(body) = block(width: 100%, sticky: true, emph(body))

// Cover, title block and two-level contents.
#let front(title: none, subtitle: none, cover: none) = {
  if cover != none {
    page(margin: 0pt, numbering: none, cover)
    counter(page).update(1)
  }
  align(center)[
    #text(15pt, fill: accent, title)
    #if subtitle != none [ \ #v(0.3em) #subtitle]
  ]
  v(0.8em)
  {
    show outline.entry: set block(above: 0.66em, below: 0.66em)
    show outline.entry.where(level: 1): set block(above: gap)
    show outline.entry.where(level: 1): set text(weight: "bold")
    set outline.entry(fill: repeat(gap: 0.25em)[.])
    set par(justify: false)
    outline(title: [Tartalomjegyzék], depth: 2, indent: auto)
  }
  pagebreak(weak: true)
}

#let style(doc) = {
  show: layout
  show: environments
  show: numbered
  doc
}
