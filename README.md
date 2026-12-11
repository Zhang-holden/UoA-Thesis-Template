# 🎓 UoA Thesis Template

> University of Auckland Sub-Doctoral Thesis — LaTeX template

[中文 README](README_CN.md) · [Bilingual review copy (中文对照)](README_BILINGUAL.md)

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![Compile: XeLaTeX](https://img.shields.io/badge/Compile-XeLaTeX-blue)](https://tug.org/xetex/)

A LaTeX template based on the University of Auckland thesis formatting guidelines. It supports local editing in VS Code and online compilation on Overleaf.

Chinese comments in the template source now have English counterparts (bilingual comments).

> **Tested on:** Windows with MiKTeX 25.12 (XeLaTeX, Biber, LaTeX Workshop). The macOS and Linux instructions are documented but have not been tested on this machine.

---

## Preview

[Click here to preview the compiled sample PDF](https://github.com/Zhang-holden/UoA_Thesis_Template/blob/main/Sample%20File.pdf)

## 🚀 Quick Start

### Option 1: Local VS Code (recommended)

1. **Install a TeX distribution**:
   - Windows: [MiKTeX](https://miktex.org/) or [TeX Live](https://tug.org/texlive/)
   - macOS: `brew install --cask mactex`
   - Linux: `sudo apt install texlive-xetex texlive-latex-extra texlive-science texlive-bibtex-extra texlive-fonts-extra biber`

2. **Install the VS Code extension**: [LaTeX Workshop](https://marketplace.visualstudio.com/items?itemName=James-Yu.latex-workshop)

3. **Open the project**: open the folder that directly contains `main.tex` and `.vscode`. Do not open a single `main.tex` file, and do not open its parent folder.

4. **Compile**: press `Ctrl+S` (macOS: `Cmd+S`). The build chain runs automatically: XeLaTeX → Biber → XeLaTeX × 2.

> This template **must** be compiled with **XeLaTeX** because `uoathesis.cls` uses `fontspec`. pdfLaTeX is not supported.
>
> **Local compilation does not require `latexmk` or Perl.** Overleaf runs `latexmk` on its servers; `.latexmkrc` is only for Overleaf. This template uses `xelatex -> biber -> xelatex x2` locally.
> The demo chapter uses `example-image-a/b` from the `mwe` package. On MiKTeX, allow automatic package installation during the first build.

### Option 2: Overleaf

The free Overleaf plan may time out when compiling a large thesis.

1. Download the repository ZIP and upload the repository root (the folder containing `main.tex`) to Overleaf.
2. Open **Menu → Compiler** and select **XeLaTeX**.
3. `.latexmkrc` is already configured. Click **Recompile**.

### Troubleshooting: VS Code reports `latexmk` / Perl errors

If you see:

```text
MiKTeX could not find the script engine 'perl' which is required to execute 'latexmk'
```

VS Code has selected the default `latexmk` recipe. This template does not need `latexmk` or Perl.

1. Make sure VS Code opened the folder that directly contains `main.tex` and `.vscode`.
2. In the LaTeX Workshop TeX panel, select the recipe **`xelatex -> biber -> xelatex x2`**.
3. To clean auxiliary files, run **LaTeX Workshop: Clean up auxiliary files**. The configuration uses `glob` and does not call `latexmk`.
4. If the error persists, run **Developer: Reload Window**.

---

## 🖋️ Fonts

| Platform | Recommended font | Notes |
|----------|------------------|-------|
| Windows | **Times New Roman** (default) | Bundled with the OS |
| macOS | **Times New Roman** or **TeX Gyre Termes** | MacTeX includes TeX Gyre |
| Linux | **TeX Gyre Termes** | Install `texlive-fonts-extra` |

**Font selection**: the class uses Times New Roman if available; otherwise it falls back to TeX Gyre Termes. To force a font, edit `\setmainfont` in `uoathesis.cls`.

---

## 📁 Project Structure

```text
UoA_Thesis_Template/
├── main.tex                  ← Entry point: metadata + chapter includes
├── uoathesis.cls             ← Document class (fonts, margins, spacing, etc.)
├── .latexmkrc                ← Overleaf build configuration
├── .vscode/settings.json     ← VS Code build configuration
├── frontmatter/              ← Abstract, acknowledgements, glossaries, etc.
├── chapters/                 ← Chapter .tex files
├── appendix/                 ← Appendices
├── bibliography/             ← .bib bibliography database
├── figures/                  ← Figures
├── Sample File.pdf           ← Compiled sample
├── README.md                 ← English README (this file)
├── README_CN.md              ← Chinese README
├── README_BILINGUAL.md       ← Bilingual review copy
├── USER_GUIDE.md             ← English user guide
└── USER_GUIDE_CN.md          ← Chinese user guide
```

> `chapters/examples.tex` is a feature-demo chapter and is included in the default build. Comment out `\include{chapters/examples}` in `main.tex` when you start writing the final thesis.

---

## 📖 Detailed Documentation

See [`USER_GUIDE.md`](USER_GUIDE.md) for the detailed English guide, or [`USER_GUIDE_CN.md`](USER_GUIDE_CN.md) for the Chinese version. It covers title-page metadata, the abstract, chapters, citations and APA references, figures, tables, landscape tables, pseudocode, cross-references, equations, lists, float placement, compilation, formatting, and troubleshooting.

The README covers the complete build workflow. The detailed guide is available in both English and Chinese.

---

## 🛠️ Command-Line Build

If you do not use VS Code, compile from a terminal in the project root:

```bash
# Full build: XeLaTeX → Biber → XeLaTeX × 2
xelatex -synctex=1 -interaction=nonstopmode -file-line-error main.tex
biber main
xelatex -synctex=1 -interaction=nonstopmode -file-line-error main.tex
xelatex -synctex=1 -interaction=nonstopmode -file-line-error main.tex
```

---

## 📄 License

MIT License — see [LICENSE](LICENSE).

---

## 🙏 Acknowledgements

- Template architecture inspired by [uomthesis.cls](https://www.overleaf.com/latex/templates/university-of-melbourne-thesis-template-2025/vwqvztyxmsft) (University of Melbourne).
- University of Auckland, [Guide to the presentation and submission of research components in sub-doctoral qualifications](https://www.auckland.ac.nz/en/students/academic-information/postgraduate-students/postgraduate/postgraduate-policies-guidelines-and-forms/presentation-submission-research-sub-doctoral.html).
