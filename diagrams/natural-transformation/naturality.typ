// =====================================================================
//  naturality.typ
//  A natural transformation  alpha : F => G  — definition + the
//  commuting "naturality square", drawn with fletcher.
//
//  Build:   typst compile naturality.typ
//  Needs:   fletcher (auto-fetched from the Typst package registry on
//           first compile; bump the version below if you like).
//
//  Palette matches the .tex and .html siblings:
//    brick = the alpha components (the repackaging)
//    slate = F f / G f           (the functors acting on a morphism)
// =====================================================================
#import "@preview/fletcher:0.5.8" as fletcher: diagram, node, edge

#let brick = rgb("#7a1f12") // alpha components — the repackaging
#let slate = rgb("#1f4d6b") // F f / G f        — the functors acting
#let ink = rgb("#14130f")

#set page(width: 13cm, height: auto, margin: 1.6cm, fill: rgb("#fffff8"))
#set text(fill: ink, font: "Libertinus Serif", size: 11pt)
#set par(justify: true)
#show heading: set text(size: 1.05em)

#align(center)[
  #text(size: 1.5em, weight: "bold")[Natural transformation] \
  #emph[a mapping between functors] \
  #v(2pt)
  $alpha : F arrow.r.double G$
]

= Definition

For two functors $F, G : cal(C) -> cal(D)$, a _natural transformation_
$alpha : F arrow.r.double G$ is a family of morphisms of $cal(D)$ — one
_component_ for each object $a$ of $cal(C)$:

$ alpha_a : F a -> G a. $

= The naturality square

The components are not arbitrary. For _every_ morphism $f : a -> b$ of
$cal(C)$, the following square must commute:

#align(center, diagram(
  spacing: (9em, 5em),
  node-stroke: none,
  node((0, 0), $F a$),
  node((1, 0), $G a$),
  node((0, 1), $F b$),
  node((1, 1), $G b$),
  edge((0, 0), (1, 0), text(fill: brick)[$alpha_a$], "->", stroke: brick),
  edge((0, 1), (1, 1), text(fill: brick)[$alpha_b$], "->", stroke: brick),
  edge((0, 0), (0, 1), text(fill: slate)[$F f$], "->", stroke: slate, label-side: left),
  edge((1, 0), (1, 1), text(fill: slate)[$G f$], "->", stroke: slate, label-side: right),
))

"Commutes" means the two routes from $F a$ to $G b$ agree:

$ G f compose alpha_a = alpha_b compose F f. $

Repackage first then act ($G f compose alpha_a$), or act first then
repackage ($alpha_b compose F f$) — same result. "Move the eggs, or boil
them."

= In Haskell

A natural transformation is just a polymorphic function. `fmap` plays the
role of both $F f$ and $G f$, and _parametricity_ makes the square hold
for free — you never prove it:

$ "fmap f" compose "alpha" = "alpha" compose "fmap f". $
