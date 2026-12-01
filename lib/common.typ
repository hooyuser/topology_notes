#import "@preview/fletcher:0.5.8" as fletcher: diagram, edge, node

#let mathsf(x) = $sans(upright(#x))$
#let rightarrow = $stretch(->, size: #15pt)$
#let leftarrow = $stretch(<-, size: #15pt)$
#let movebase(size, x) = text(baseline: size)[#x]
#let (varprojlim, varinjlim) = (leftarrow, rightarrow).map(arrow => $display(limits(lim_(movebase(#(-1.9pt), arrow))))$)
#let diagfunctor = $cancel(square.stroked, angle: #45deg, length: #80%)$
#let arrowBlue = rgb(66, 135, 245)


#let bounded(eq) = text(top-edge: "bounds", bottom-edge: "bounds", eq)

// Link to a statement in the full book, or its owning chapter in a preview.
#let statement-link(target, body) = context {
  if query(target).len() > 0 {
    link(target, body)
  } else {
    let chapters = read("../topology_notes.typ")
      .matches(regex("(?m)^#include \"(chapters/[^\"]+\\.typ)\""))
      .map(match => match.captures.first())
    let owners = chapters.filter(path => read("../" + path).matches(regex("(?m)<" + str(target) + ">[ \t]*$")).len() > 0)
    if owners.len() == 1 {
      link("../" + owners.first(), body)
    } else {
      link(target, body)
    }
  }
}
