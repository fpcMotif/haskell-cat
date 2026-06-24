# Natural transformation — the naturality square, three ways

One idea, three renderings. A natural transformation `α : F ⇒ G` between
functors `F, G : C → D` is a family of components `α_a : F a → G a`, one
per object, such that for every morphism `f : a → b` the **naturality
square** commutes:

```
        α_a
   F a ─────▶ G a
    │          │
 F f│          │G f
    ▼          ▼
   F b ─────▶ G b
        α_b

   G f ∘ α_a  =  α_b ∘ F f
```

| File | Tool | Build |
|------|------|-------|
| [`naturality.tex`](naturality.tex)  | LaTeX + `tikz-cd` | `pdflatex naturality.tex` (or `xelatex` / `lualatex`) |
| [`naturality.typ`](naturality.typ)  | Typst + `fletcher` | `typst compile naturality.typ` |
| [`naturality.html`](naturality.html) | inline SVG | open in any browser — no build |

**Shared palette** (so the three look like siblings):

- `#7a1f12` brick — the `α` components (the repackaging)
- `#1f4d6b` slate — `F f` / `G f` (the functors acting on a morphism)

Pairs with [lesson 0005](../../lessons/0005-natural-transformations.html) and
[reference/natural-transformations.html](../../reference/natural-transformations.html).
