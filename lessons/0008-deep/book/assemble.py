#!/usr/bin/env python3
"""Assemble the 0008-deep corpus (overview + 10 lessons + 10 solutions) into one
master markdown book for pandoc -> HTML / LaTeX / Typst. Re-runnable."""
import os, re

SRC = os.path.join(os.path.dirname(__file__), "..")
OUT = os.path.join(os.path.dirname(__file__), "nt-deep-dives.md")
DATE = "2026-06-24"

ROOMS = [
    ("01-the-double-dual",            "The double dual — ev : Id ⇒ (−)**"),
    ("02-the-determinant",            "The determinant — det : GLₙ ⇒ 𝔾ₘ"),
    ("03-sequencea-traverse",         "sequenceA / traverse — the categorical Fubini"),
    ("04-frobenius",                  "Frobenius — Frob : Id ⇒ Id"),
    ("05-the-connecting-homomorphism","The connecting homomorphism ∂"),
    ("06-the-exterior-derivative-d",  "The exterior derivative d : Ωᵏ ⇒ Ωᵏ⁺¹"),
    ("07-the-free",                   "foldFree — the unique arrow out of a free object"),
    ("08-the-moment-map",             "The moment map μ — Noether"),
    ("09-the-fiber-functor",          "The fiber functor — Gal ≅ Aut(Fib)"),
    ("10-parametricity-is-naturality","Parametricity is naturality"),
]

def read(slug, suffix=""):
    p = os.path.join(SRC, f"{slug}{suffix}.md")
    return open(p, encoding="utf-8").read().strip() if os.path.exists(p) else None

def demote(md, by=1):
    """Add `by` '#' to every ATX heading (cap at 6) so content nests under a chapter."""
    out = []
    for line in md.splitlines():
        m = re.match(r'^(#{1,6})(\s)', line)
        if m:
            n = min(len(m.group(1)) + by, 6)
            line = "#" * n + line[len(m.group(1)):]
        out.append(line)
    return "\n".join(out)

PB = "```{=latex}\n\\newpage\n```\n\n```{=typst}\n#pagebreak()\n```"

parts = []
parts.append(f"""---
title: "Basic Notions of Natural Transformations"
subtitle: "Deep Dives — ten rooms, with problems and worked solutions"
date: "{DATE}"
lang: en
---
""")

# Overview (its single H1 becomes the opening chapter)
ov = read("00-overview")
if ov:
    parts.append(ov)

for n, (slug, title) in enumerate(ROOMS, 1):
    lesson = read(slug)
    sol = read(slug, "-solutions")
    if lesson:
        # lesson keeps its own H1 -> chapter "Room N"
        parts.append(f"{PB}\n\n{lesson}")
    if sol:
        # solutions become their own chapter; demote internal headings by 1 so the
        # solutions' own H1 drops to a section under this chapter title.
        parts.append(f"{PB}\n\n# Solutions · Room {n} — {title}\n\n{demote(sol, 1)}")

book = "\n\n".join(parts) + "\n"
os.makedirs(os.path.dirname(OUT), exist_ok=True)
open(OUT, "w", encoding="utf-8").write(book)
print(f"wrote {OUT}  ({len(book):,} chars)")
print(f"rooms with lesson: {sum(1 for s,_ in ROOMS if read(s))}/10")
print(f"rooms with solutions: {sum(1 for s,_ in ROOMS if read(s,'-solutions'))}/10")
