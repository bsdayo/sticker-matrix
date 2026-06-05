#import "@preview/tiaoma:0.3.0"
#import "matrix.typ": matrix

#set page(paper: "a4", margin: 0mm)
#set text(font: "Sarasa Term SC")

#let asns = range(1, 6 * 24 + 1).map(i => "ASN" + "0" * (5 - str(i).len()) + str(i))

#align(horizon + center, matrix(
  columns: 6,
  rows: 24,
  cell_width: 30mm,
  cell_height: 10mm,
  cell_spacing: 2mm,
  asns.map(asn => align(horizon + center, stack(
    dir: ltr,
    spacing: 2mm,
    box(height: 8mm, tiaoma.qrcode(asn)),
    asn,
  ))),
))
