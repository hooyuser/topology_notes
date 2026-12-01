#import "@local/math-notes:0.4.0": *
#import "../lib/common.typ": *

#heading(level: 1, numbering: none)[Appendix] <appendix>

#align(center, table(
  columns: (1cm, 1cm, 1cm, 0.8cm),
  rows: (1.2cm, 0.55cm, 0.55cm, 0.55cm, 1.2cm),
  align: center + horizon,
  stroke: 0.5pt,
  table.cell(rowspan: 5)[$overline(A)$],
  [$A^(circle)$],
  table.cell(rowspan: 4)[$A'$],
  table.cell(fill: rgb("#a4cf79"))[],
  table.cell(rowspan: 4)[$partial A$],
  [],
  table.cell(fill: rgb("#a4cf79"))[],
  [],
  [$A^(s)$],
  table.cell(fill: rgb("#a4cf79"))[],
))
