#let margin = 10mm
#let number-of-columns = 64
#let number-of-rows = 16
#let column-label-step = 2

#let bold = 1.2pt + luma(30)
#let normal = 0.6pt + luma(110)
#let thin = 0.35pt + luma(185)
#let rule-stroke = 0.4pt + luma(160)

#let base-font-size = 8pt
#let label-gap = base-font-size * 0.75
#let label-width = base-font-size * 2 + label-gap
#let memo-lines = 3

#let presets = (
  a4: (width: 297mm, height: 210mm),
  letter: (width: 11in, height: 8.5in),
  tablet: (width: 280mm, height: 210mm), // 4:3（Kindle Scribe / reMarkable / iPad 向け）
)

#let target = sys.inputs.at("size", default: "a4")
#let page-size = presets.at(target)

#set page(
  width: page-size.width,
  height: page-size.height,
  margin: margin,
)

#set text(font: "unscii", size: base-font-size, fill: luma(60))

#let heading(body) = text(size: 1.25em, tracking: 0.25em, body)

#block(inset: (left: label-width), below: 3em)[
  #heading[SCREEN] #h(0.5em) #box(width: 10em, stroke: (bottom: rule-stroke))
]

#layout(size => {
  let cell-width = (size.width - label-width) / number-of-columns
  let cell-height = cell-width * 2

  grid(
    columns: (label-width,) + (cell-width,) * number-of-columns,
    rows: (auto,) + (cell-height,) * number-of-rows,

    ..range(number-of-columns + 1).map(c => grid.vline(
      x: c + 1,
      start: 1,
      stroke: if c == 0 or c == number-of-columns { bold }
              else if calc.rem(c, 8) == 0 { normal }
              else { thin },
    )),
    ..range(number-of-rows + 1).map(r => grid.hline(
      y: r + 1,
      start: 1,
      stroke: if r == 0 or r == number-of-rows { bold }
              else if calc.rem(r, 4) == 0 { normal }
              else { thin },
    )),
    ..range(0, number-of-columns, step: column-label-step).map(c => grid.cell(
      x: c + 1,
      y: 0,
      align: center + bottom,
      inset: (bottom: label-gap),
      str(c),
    )),
    ..range(number-of-rows).map(r => grid.cell(
      x: 0,
      y: r + 1,
      align: right + horizon,
      inset: (right: label-gap),
      str(r),
    )),
  )
})

#block(inset: (left: label-width), above: 3em)[
  #heading[MEMO]
  #v(2em)
  #stack(
    spacing: 3em,
    ..range(memo-lines).map(_ => line(length: 100%, stroke: rule-stroke)),
  )
]
