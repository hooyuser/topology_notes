// Cross-chapter references link to their source chapter in standalone previews.
// The full book does not use this rule and keeps its usual reference numbering.
#let chapter-preview-refs(body) = {
  let chapters = read("../topology_notes.typ")
    .matches(regex("(?m)^#include \"(chapters/[^\"]+\\.typ)\""))
    .map(match => {
      let path = match.captures.first()
      let source = read("../" + path)
      let headings = source.matches(regex("(?m)^= +([^<\\n]+)"))
      let title = if headings.len() > 0 {
        headings.first().captures.first().trim()
      } else {
        path
      }
      (path: path, source: source, title: title)
    })

  show ref: it => context {
    if query(it.target).len() > 0 {
      it
    } else {
      let target = str(it.target)
      let owners = chapters.filter(chapter => chapter.source.matches(regex("(?m)<" + target + ">[ \t]*$")).len() > 0)
      if owners.len() == 1 {
        let chapter = owners.first()
        link("../" + chapter.path, [#chapter.title: #target.replace("-", " ")])
      } else {
        // Keep genuinely missing or ambiguous targets visible as compile errors.
        it
      }
    }
  }

  body
}
