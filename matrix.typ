#let matrix(
  columns: 4,
  rows: 9,
  cell_width: 50mm,
  cell_height: 30mm,
  cell_spacing: 2mm,
  cell_border: none,
  cells,
) = grid(
  columns: range(columns).map(_ => cell_width),
  rows: range(rows).map(_ => cell_height),
  gutter: cell_spacing,
  ..cells.map(cell => grid.cell(
    stroke: cell_border,
    cell,
  ))
)
