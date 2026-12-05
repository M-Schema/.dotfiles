---
paths:
  - "**/*.tex"
  - "**/*.bib"
---

# LaTeX
- Engine: `pdflatex` for standard documents; `lualatex` if you need OTF fonts or microtype-heavy layouts.
- Bibliography: `biblatex` + `biber`. Citations via `\cite{key}`.
- Standard packages: `inputenc` (utf8), `babel` (ngerman, english), `amsmath`, `amssymb`, `hyperref` (last in preamble), `siunitx` for units, `tikz` / `pgfplots` for figures.
- Semantic markup: `\emph` over `\textit`, `\SI{10}{\meter}` over `10 m`, environments over manual spacing.
- One sentence per source line (eases diff review).
