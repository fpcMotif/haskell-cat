#!/usr/bin/env python3
"""Prepare the master markdown + LaTeX header for tectonic (XeTeX) compilation.
- ASCII-ize glyphs INSIDE fenced code blocks that Consolas lacks (verbatim => no
  newunicodechar expansion there), keeping box-drawing which Consolas supports.
- Emit a header.tex: mathtools (psmallmatrix etc.) + newunicodechar routing prose
  math symbols to the math font (so they render even in bold headings)."""
import os, re

B = os.path.dirname(__file__)
MASTER = os.path.join(B, "nt-deep-dives.md")

# glyphs to transliterate when they occur inside code fences (Consolas-safe ASCII)
CODE_MAP = {
    "⇒":"=>", "⇐":"<=", "⇔":"<=>", "→":"->", "←":"<-", "↔":"<->",
    "↦":"|->", "↪":">->", "↠":"->>", "⟶":"-->", "⟵":"<--",
    "≅":"=~", "≃":"~-", "≈":"~~", "≡":"==", "≠":"/=", "≤":"<=", "≥":">=", "≔":":=",
    "∘":".", "∂":"d", "⊗":"(x)", "⊕":"(+)", "⊙":"(.)", "⊥":"_|_", "⊤":"T",
    "⟨":"<", "⟩":">", "∎":"[]", "★":"*", "⋆":"*", "√":"sqrt", "∗":"*",
    "∈":" in ", "∉":" notin ", "∧":"/\\", "∨":"\\/", "¬":"~",
    "×":"x", "·":".", "∙":".", "∀":"forall ", "∃":"exists ", "∅":"{}",
    "∫":"integral", "∑":"sum", "∏":"prod", "≜":":=", "≝":":=",
    "▶":">", "◀":"<", "▲":"^", "▼":"v", "►":">", "◄":"<", "•":"*",
    "𝔾":"G", "𝔽":"F", "𝔤":"g", "𝔪":"m", "𝔭":"p", "𝔸":"A", "𝔹":"B",
    "ℝ":"R", "ℚ":"Q", "ℂ":"C", "ℤ":"Z", "ℕ":"N", "ℙ":"P", "ℍ":"H", "𝕜":"k",
    "—":"--", "–":"-", "‑":"-", "−":"-", "…":"...", "·":".",
    "⊆":"<=", "⊂":"<", "⊇":">=", "⊃":">", "↑":"^", "↓":"v",
    "⊢":"|-", "⊣":"-|", "⊨":"|=", "∼":"~", "≀":"wr",
}
# subscripts / superscripts -> ASCII
SUBSUP = {
    "₀":"_0","₁":"_1","₂":"_2","₃":"_3","₄":"_4","₅":"_5","₆":"_6","₇":"_7","₈":"_8","₉":"_9",
    "ₙ":"_n","ₖ":"_k","ᵢ":"_i","ⱼ":"_j","ₐ":"_a","ₘ":"_m","ₚ":"_p","ₜ":"_t","ₛ":"_s","ₓ":"_x","₊":"_+","₋":"_-",
    "⁰":"^0","¹":"^1","²":"^2","³":"^3","⁴":"^4","⁵":"^5","⁶":"^6","⁷":"^7","⁸":"^8","⁹":"^9",
    "ⁿ":"^n","⁻":"^-","⁺":"^+","ᵏ":"^k","ⁱ":"^i",
}
CODE_MAP.update(SUBSUP)

def clean_code(text):
    """Apply CODE_MAP only inside fenced code blocks; drop combining marks there."""
    def repl(m):
        body = m.group(0)
        for k, v in CODE_MAP.items():
            body = body.replace(k, v)
        # drop combining diacritics inside code (no base-combine in verbatim)
        body = re.sub(r'[̀-ͯ]', '', body)
        return body
    # fenced blocks: ```...``` (greedy-safe, multiline)
    return re.sub(r'```.*?```', repl, text, flags=re.S)

HEADER = r"""\usepackage{mathtools}
\usepackage{amssymb}
\usepackage{newunicodechar}
% route prose math glyphs to the math font (renders in any weight, incl. bold headings)
\newunicodechar{⇒}{\ensuremath{\Rightarrow}}
\newunicodechar{⇐}{\ensuremath{\Leftarrow}}
\newunicodechar{⇔}{\ensuremath{\Leftrightarrow}}
\newunicodechar{→}{\ensuremath{\rightarrow}}
\newunicodechar{←}{\ensuremath{\leftarrow}}
\newunicodechar{↦}{\ensuremath{\mapsto}}
\newunicodechar{↪}{\ensuremath{\hookrightarrow}}
\newunicodechar{↠}{\ensuremath{\twoheadrightarrow}}
\newunicodechar{≅}{\ensuremath{\cong}}
\newunicodechar{≃}{\ensuremath{\simeq}}
\newunicodechar{≈}{\ensuremath{\approx}}
\newunicodechar{≔}{\ensuremath{\coloneqq}}
\newunicodechar{≠}{\ensuremath{\neq}}
\newunicodechar{≤}{\ensuremath{\leq}}
\newunicodechar{≥}{\ensuremath{\geq}}
\newunicodechar{≡}{\ensuremath{\equiv}}
\newunicodechar{∘}{\ensuremath{\circ}}
\newunicodechar{∂}{\ensuremath{\partial}}
\newunicodechar{∧}{\ensuremath{\wedge}}
\newunicodechar{∨}{\ensuremath{\vee}}
\newunicodechar{∈}{\ensuremath{\in}}
\newunicodechar{∉}{\ensuremath{\notin}}
\newunicodechar{⊗}{\ensuremath{\otimes}}
\newunicodechar{⊕}{\ensuremath{\oplus}}
\newunicodechar{⊥}{\ensuremath{\bot}}
\newunicodechar{⊤}{\ensuremath{\top}}
\newunicodechar{⋆}{\ensuremath{\star}}
\newunicodechar{★}{\ensuremath{\bigstar}}
\newunicodechar{∗}{\ensuremath{\ast}}
\newunicodechar{∎}{\ensuremath{\blacksquare}}
\newunicodechar{⟨}{\ensuremath{\langle}}
\newunicodechar{⟩}{\ensuremath{\rangle}}
\newunicodechar{√}{\ensuremath{\surd}}
\newunicodechar{∀}{\ensuremath{\forall}}
\newunicodechar{∃}{\ensuremath{\exists}}
\newunicodechar{∅}{\ensuremath{\varnothing}}
\newunicodechar{∫}{\ensuremath{\int}}
\newunicodechar{∑}{\ensuremath{\sum}}
\newunicodechar{∏}{\ensuremath{\prod}}
\newunicodechar{⊆}{\ensuremath{\subseteq}}
\newunicodechar{⊂}{\ensuremath{\subset}}
\newunicodechar{⊢}{\ensuremath{\vdash}}
\newunicodechar{⊣}{\ensuremath{\dashv}}
\newunicodechar{⊨}{\ensuremath{\vDash}}
\newunicodechar{▶}{\ensuremath{\blacktriangleright}}
\newunicodechar{◀}{\ensuremath{\blacktriangleleft}}
\newunicodechar{▲}{\ensuremath{\blacktriangle}}
\newunicodechar{▼}{\ensuremath{\blacktriangledown}}
% blackboard / fraktur in prose -> math font
\newunicodechar{𝔾}{\ensuremath{\mathbb{G}}}
\newunicodechar{𝔽}{\ensuremath{\mathbb{F}}}
\newunicodechar{ℝ}{\ensuremath{\mathbb{R}}}
\newunicodechar{ℚ}{\ensuremath{\mathbb{Q}}}
\newunicodechar{ℂ}{\ensuremath{\mathbb{C}}}
\newunicodechar{ℤ}{\ensuremath{\mathbb{Z}}}
\newunicodechar{ℕ}{\ensuremath{\mathbb{N}}}
\newunicodechar{ℙ}{\ensuremath{\mathbb{P}}}
\newunicodechar{ℍ}{\ensuremath{\mathbb{H}}}
\newunicodechar{𝔤}{\ensuremath{\mathfrak{g}}}
\newunicodechar{𝔪}{\ensuremath{\mathfrak{m}}}
\newunicodechar{𝔭}{\ensuremath{\mathfrak{p}}}
% keep long lines from overflowing the margin
\usepackage{seqsplit}
\sloppy
"""

md = open(MASTER, encoding="utf-8").read()
cleaned = clean_code(md)
open(os.path.join(B, "_latex.md"), "w", encoding="utf-8").write(cleaned)
open(os.path.join(B, "_header.tex"), "w", encoding="utf-8").write(HEADER)

# report: any non-ASCII left inside code fences?
import collections
leftover = collections.Counter()
for blk in re.findall(r'```.*?```', cleaned, flags=re.S):
    for ch in blk:
        if ord(ch) > 0x7f and not (0x2500 <= ord(ch) <= 0x257f):  # ignore box-drawing
            leftover[ch] += 1
print("wrote _latex.md and _header.tex")
print("non-ASCII (non-box-drawing) still inside code blocks:", len(leftover))
for ch, n in leftover.most_common(25):
    print(f"  U+{ord(ch):04X} {n:>4} {ch!r}")
