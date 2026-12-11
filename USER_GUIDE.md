# UoA Thesis Template User Guide

> English user guide. Chinese version: [USER_GUIDE_CN.md](USER_GUIDE_CN.md)
>
> English README: [README.md](README.md)

> Based on uoathesis.cls v1.0 (2026/05/13) · main.tex v1.0.8

---

## 1. File Structure Overview

```text
UoA_Thesis_Template/
├── main.tex                  ← Metadata + includes all chapters
├── uoathesis.cls             ← Document class (fonts, margins, spacing, headings, etc.)
├── .latexmkrc                ← Overleaf build configuration (still select XeLaTeX)
├── .vscode/
│   └── settings.json         ← VS Code build configuration (build on save)
├── frontmatter/
│   ├── abstract.tex          ← Abstract (≤350 words)
│   ├── dedication.tex        ← Dedication (optional; remove its \include if not needed)
│   ├── acknowledgements.tex  ← Acknowledgements
│   ├── acronyms.tex          ← Acronyms (table)
│   ├── glossaries.tex        ← Glossary (table)
│   └── nomenclature.tex      ← Nomenclature (table)
├── chapters/                 ← [Main writing area]
│   ├── 01_introduction.tex        ← Chapter 1 Introduction
│   ├── 02_literature_review.tex   ← Chapter 2 Literature Review
│   ├── 03_methodology.tex         ← Chapter 3 Methodology
│   ├── 04_results.tex             ← Chapter 4 Results
│   ├── 05_discussion.tex          ← Chapter 5 Discussion
│   ├── 06_conclusion.tex          ← Chapter 6 Conclusion
│   └── examples.tex               ← Demo chapter (shows all template features)
├── appendix/
│   └── additional_data.tex        ← Appendix
├── bibliography/
│   └── refs.bib                    ← Bibliography database (BibTeX)
└── figures/                        ← Figures (PNG/JPG/PDF)
    └── README.md
```

**Key files**:

| File | Do you need to edit it? |
|------|--------------------------|
| main.tex | ✅ Yes — title-page metadata and chapter order |
| chapters/*.tex | ✅ Yes — thesis body |
| frontmatter/abstract.tex | ✅ Yes — abstract |
| frontmatter/acronyms.tex etc. | ✅ Optional — fill in if you have acronyms/terms |
| `bibliography/refs.bib` | ✅ Yes — add references |
| uoathesis.cls | ⚠️ Occasionally — only for formatting changes (font, spacing, margins) |
| .latexmkrc | ❌ No |

> `dedication.tex` is optional. An empty file still creates a blank Dedication page and a ToC entry; remove `\include{frontmatter/dedication}` from `main.tex` if you do not need it.

> ⚠️ **XeLaTeX is required**: `uoathesis.cls` uses `fontspec` to access system fonts.
> pdfLaTeX is not supported. Select **XeLaTeX** in both VS Code and Overleaf.

---

## 2. Step 1: Fill in the Title-Page Metadata

Open `main.tex` and edit the metadata fields at the top (from `\ThesisTitle` to `\ThesisYear`):

```latex
\ThesisTitle{Your Thesis Title Here}              ← Thesis title (required)
\ThesisSubtitle{Optional Subtitle}                ← Subtitle (leave empty to omit)
\ThesisAuthor{Your Full Name}                     ← Author name (required)
\ThesisDegree{Master of Science}                  ← Degree name (required)
\ThesisSubject{Computer Science}                  ← Subject area (required)
\ThesisUniversity{The University of Auckland}     ← University (usually unchanged)
\ThesisYear{2026}                                 ← Year of completion (required)
```

**What the title page generates automatically**:
> Thesis title → optional subtitle → author name → "A thesis submitted in partial fulfilment of the requirements for the degree of <Degree> in <Subject>, <University>, <Year>."

The title page shows the title, optional subtitle, author, degree/subject/university and year. It does not show a supervisor (`\ThesisSupervisor` is stored but not printed) or a logo.

---

## 3. Step 2: Write the Abstract

Edit `frontmatter/abstract.tex`:

```latex
\chapter*{Abstract}
\addcontentsline{toc}{chapter}{Abstract}

This thesis investigates the application of machine learning
techniques to ...

The key contributions of this work are:
\begin{enumerate}
  \item A novel algorithm for ...
  \item Comprehensive evaluation on ...
  \item Practical guidelines for ...
\end{enumerate}

\vspace{1cm}
\textbf{Keywords:} machine learning, optimisation, data analysis
```

| Item | Explanation |
|------|-------------|
| Word limit | UoA requires ≤ 350 words |
| \chapter*{} | The asterisk means unnumbered (the abstract does not need "Chapter 1") |
| \addcontentsline | Adds the abstract to the table of contents; required for the ToC entry |
| Keywords | Use \textbf{} for the label and separate keywords with commas |

---

## 4. Step 3: Write the Thesis Chapters

### 4.1 Chapter Template

Each chapter is a separate `.tex` file. Use this template:

```latex
\chapter{Introduction}
\label{chap:introduction}

\section{Background}
\label{sec:background}

Your text here. Climate change has become one of the most pressing
issues of our time \parencite{example2024}.

\subsection{Historical Context}
\label{subsec:history}

The study of climate patterns dates back to ...

\section{Research Aims}
\label{sec:aims}

This thesis aims to:
\begin{enumerate}
  \item Investigate the impact of ...
  \item Develop a framework for ...
  \item Validate the proposed approach through ...
\end{enumerate}
```

> `chapters/01_introduction.tex` already defines `\label{chap:introduction}`. If you paste this template into that file, keep the label once; in a new file, use a unique key.

### 4.2 Heading Levels

| Command | Level | Numbering |
|---------|-------|-----------|
| \chapter{} | Chapter | Chapter 1, Chapter 2... |
| \section{} | Section | 1.1, 1.2, 2.1... |
| \subsection{} | Subsection | 1.1.1, 1.1.2... |
| \subsubsection{} | Sub-subsection | Unnumbered, bold (add \setcounter{secnumdepth}{3} to number) |

### 4.3 Add a New Chapter

To add Chapter 7:

1. Create `chapters/07_new_chapter.tex`.
2. Add one line in the `\mainmatter` area of `main.tex`:
   ```latex
   \include{chapters/07_new_chapter}
   ```
3. Save → the document builds automatically.

> The demo chapter is already Chapter 7. If you keep it, comment out `\include{chapters/examples}` before adding your own Chapter 7; otherwise your new chapter becomes Chapter 8.

### 4.4 Cross-Reference Chapters

```latex
% Put the label at the chapter heading
\chapter{Introduction}
\label{chap:introduction}

% Reference it elsewhere
As discussed in Chapter~\ref{chap:introduction}, ...
The background is covered in Section~\ref{sec:background}.
```

`~` is a non-breaking space. It prevents "Chapter" and "1" from being split across two lines.

---

## 5. Citations and Bibliography

### 5.1 Add References to the Database

Edit `bibliography/refs.bib`. Each reference uses BibTeX format:

**Journal article**:
```bibtex
@article{he2016deep,
  author  = {He, Kaiming and Zhang, Xiangyu and Ren, Shaoqing and Sun, Jian},
  title   = {Deep Residual Learning for Image Recognition},
  journal = {Proceedings of the IEEE Conference on Computer Vision
             and Pattern Recognition},
  year    = {2016},
  pages   = {770--778},
  doi     = {10.1109/CVPR.2016.90}
}
```

**Book**:
```bibtex
@book{goodfellow2016deep,
  author    = {Goodfellow, Ian and Bengio, Yoshua and Courville, Aaron},
  title     = {Deep Learning},
  publisher = {MIT Press},
  year      = {2016},
  address   = {Cambridge, MA}
}
```

**Conference paper**:
```bibtex
@inproceedings{vaswani2017attention,
  author    = {Vaswani, Ashish and Shazeer, Noam and Parmar, Niki and
               Uszkoreit, Jakob and Jones, Llion and Gomez, Aidan N. and
               Kaiser, {\L}ukasz and Polosukhin, Illia},
  title     = {Attention Is All You Need},
  booktitle = {Advances in Neural Information Processing Systems},
  year      = {2017},
  pages     = {5998--6008}
}
```

**Quickly get a `.bib` entry**: Google Scholar → search for the paper → click "Cite" → click "BibTeX" → copy and paste into `refs.bib`. You can also export references in bulk with Zotero.

### 5.2 Cite in the Text

```latex
% Parenthetical citation — the most common form
According to recent studies \parencite{he2016deep}, ...

% Narrative citation — the author name is the subject of the sentence
\textcite{goodfellow2016deep} provided a comprehensive overview ...

% Year only
The method was first proposed in \citeyear{vaswani2017attention}.

% Multiple citations together
Several approaches have been proposed \parencite{he2016deep,vaswani2017attention}.
```

**Output after compilation**:

| Command | Output |
|---------|--------|
| \parencite{he2016deep} | (He et al., 2016) |
| \textcite{goodfellow2016deep} | Goodfellow et al. (2016) |
| \citeyear{vaswani2017attention} | 2017 |
| \parencite{he2016deep,vaswani2017attention} | (He et al., 2016; Vaswani et al., 2017) |

> The citation keys above are examples. Keys already in `bibliography/refs.bib`: `chen2023survey`, `example2024`, `examplebook2023`, `ietf2024`, `kim2023dissertation`, `liu2024cnn`, `moore2024documentation`, `patel2024optimisation`, `wang2024thesis`. Use one of these to test `\parencite` before adding your own.

### 5.3 Compile Citations

After adding a new citation, save the file (Ctrl+S) to build automatically, or trigger the build manually:

```text
Ctrl+Alt+B builds with the current recipe. To switch, use Command Palette → LaTeX Workshop: Build with recipe.
```

> ⚠️ The build chain must include Biber; otherwise citations appear as (???). Ctrl+S runs the full chain.

---

## 6. Insert Figures

### 6.1 Basic Single Figure

```latex
\begin{figure}[htbp]
  \centering
  \includegraphics[width=0.7\textwidth]{figures/experiment_setup.png}
  \caption{Experimental setup for the measurement.}
  \label{fig:setup}
\end{figure}
```

### 6.2 Figure Width Options

| Syntax | Effect |
|--------|--------|
| width=0.5\textwidth | Width = half the text width |
| width=8cm | Fixed width of 8 cm |
| height=5cm | Fixed height of 5 cm (width scales proportionally) |
| width=0.5\textwidth,keepaspectratio | Width ≤ 50%; height keeps the original aspect ratio |
| scale=0.8 | Scale to 80% of the original size |

### 6.3 Side-by-Side Figures

```latex
\begin{figure}[htbp]
  \centering
  \begin{subfigure}{0.48\textwidth}
    \centering
    \includegraphics[width=\textwidth]{figures/before.png}
    \caption{Before treatment.}
    \label{fig:before}
  \end{subfigure}
  \hfill
  \begin{subfigure}{0.48\textwidth}
    \centering
    \includegraphics[width=\textwidth]{figures/after.png}
    \caption{After treatment.}
    \label{fig:after}
  \end{subfigure}
  \caption{Comparison before and after treatment.}
  \label{fig:comparison}
\end{figure}
```

**Result**: two figures side by side, (a) Before treatment and (b) After treatment, sharing one number (e.g. Figure 7.2).

### 6.4 Float Placement

`[htbp]` controls where a figure is placed:

| Letter | Meaning |
|--------|---------|
| `h` | here — try to place it where the code is |
| `t` | top — top of the page |
| `b` | bottom — bottom of the page |
| `p` | page — a separate float page |

Recommended order: `[htbp]` (current position → top → bottom → separate page).
Add `!` to force the position more strongly: `[htbp!]`.

#### Prevent Floats from Drifting Too Far

If a float drifts away from its reference, use one of these:

| Method | Usage | When to use |
|--------|-------|-------------|
| Add `!` | `\begin{figure}[htbp!]` | Most cases; lets LaTeX adjust but constrains it more strongly |
| `\FloatBarrier` | Insert `\FloatBarrier` between paragraphs | Forces all floats before that point to be output; prevents crossing a section |
| `[H]` | `\begin{figure}[H]` | Exact placement; use sparingly because it can leave large blank areas |

Start with `[htbp!]`; add `\FloatBarrier` before a section if needed; use `[H]` only when exact placement is essential.

```latex
% Example: use \FloatBarrier to keep all figures in this chapter
\section{Results}
\label{sec:results}

\begin{figure}[htbp!]
  \centering
  \includegraphics[width=0.6\textwidth]{figures/result.png}
  \caption{Main experimental results.}
  \label{fig:result}
\end{figure}

\FloatBarrier  % Ensure the figure above is output here, not in the next section

\section{Discussion}
...
```

### 6.5 Reference Figures

```latex
As shown in Figure~\ref{fig:setup}, the apparatus consists of ...
Figure~\ref{fig:comparison} compares the two conditions.
See Figures~\ref{fig:before} and~\ref{fig:after} for details.
```

> ✅ Put all figure files in the `figures/` folder. PNG, JPG, and PDF are supported.

---

## 7. Insert Tables

### 7.1 Standard Three-Line Table

```latex
\begin{table}[htbp]
  \centering
  \caption{Performance comparison of three algorithms on the benchmark
           dataset.}
  \label{tab:performance}
  \begin{tabular}{@{}lccc@{}}
    \toprule
    Algorithm & Accuracy (\%) & Precision & Recall \\
    \midrule
    Baseline   & 87.3 & 0.85 & 0.86 \\
    Method A   & 94.2 & 0.93 & 0.92 \\
    Method B   & 96.7 & 0.96 & 0.95 \\
    \textbf{Method C} & \textbf{97.1} & \textbf{0.97} & \textbf{0.96} \\
    \bottomrule
    \multicolumn{4}{@{}l@{}}{\small\textit{Note.} Higher values indicate
                             better performance.}
  \end{tabular}
\end{table}
```

**Key commands**:

| Command | Meaning |
|---------|---------|
| \toprule | Top rule (thick) |
| \midrule | Middle rule (thin) |
| \bottomrule | Bottom rule (thick) |
| \cmidrule{2-3} | Partial rule (only under columns 2–3) |
| \multicolumn{4}{@{}l@{}}{...} | Span 4 columns, left-aligned, no column padding (table note) |

### 7.2 Complex Header with Partial Rules

```latex
\begin{table}[htbp]
  \centering
  \caption{Summary of participant demographics across two cohorts.}
  \label{tab:demographics}
  \begin{tabular}{@{}lcccc@{}}
    \toprule
    & \multicolumn{2}{c}{Cohort A} & \multicolumn{2}{c}{Cohort B} \\
    \cmidrule(lr){2-3} \cmidrule(lr){4-5}
    Metric  & Mean  & SD    & Mean  & SD \\
    \midrule
    Age (years)  & 24.3 & 3.1 & 31.7 & 4.5 \\
    Score        & 78.5 & 9.2 & 82.1 & 7.8 \\
    \bottomrule
  \end{tabular}
\end{table}
```

### 7.3 Column Alignment Symbols

```latex
\begin{tabular}{l c r p{3cm}}
  Left & Centre & Right & Fixed 3 cm width with automatic wrapping \\
\end{tabular}
```

| Symbol | Meaning | When to use |
|--------|---------|-------------|
| l | Left-aligned | Text labels, algorithm names |
| c | Centred | Numeric data |
| `r` | Right-aligned | Decimal alignment |
| p{3cm} | Fixed width + automatic wrapping | Long text |
| @{} | Remove column padding | Flush table edges |

### 7.4 Table Notes

Use `\multicolumn` before `\end{tabular}` to place a note across all columns:

```latex
\bottomrule
\multicolumn{4}{@{}l@{}}{\small\textit{Note.} Higher values indicate
                         better performance.}
\end{tabular}
```

### 7.5 Reference Tables

```latex
The results in Table~\ref{tab:performance} show that Method C
outperforms all other algorithms.
```

---

### 7.6 Landscape Tables

If a table is too wide for a portrait page, place it in a `landscape` environment. The page is rotated 90 degrees in the PDF.

```latex
\begin{landscape}
\begin{table}[H]
  \centering
  \caption{Wide table example.}
  \label{tab:wide}
  \begin{tabular}{@{}lcccc@{}}
    \toprule
    Item & A & B & C & D \\
    \midrule
    Value & 1 & 2 & 3 & 4 \\
    \bottomrule
  \end{tabular}
\end{table}
\end{landscape}
```

---

## 8. Pseudocode / Algorithm Blocks

The template includes the `algorithm2e` package for standard pseudocode.

### 8.1 Basic Algorithm

```latex
\begin{algorithm}[htbp]
  \caption{Gradient Descent Optimisation}
  \label{alg:gradient_descent}
  \SetKwInput{KwParams}{Parameters}
  \KwParams{Learning rate $\eta$, max iterations $T$}
  \SetKwInput{KwInit}{Initialise}
  \KwInit{Model parameters $\theta_0$}
  \For{$t \leftarrow 1$ \KwTo $T$}{
    Compute gradient $\nabla \mathcal{L}(\theta_{t-1})$\;
    Update $\theta_t \leftarrow \theta_{t-1} - \eta
            \nabla \mathcal{L}(\theta_{t-1})$\;
    \If{$\|\nabla \mathcal{L}(\theta_t)\| < \epsilon$}{
      \textbf{break}\;
    }
  }
  \Return{$\theta_t$}\;
\end{algorithm}
```

### 8.2 Common algorithm2e Commands

| Command | Meaning |
|---------|---------|
| \; | Ends a line inside a block |
| \For{condition}{block} | for loop |
| \While{condition}{block} | while loop |
| \If{condition}{block} | if statement |
| \eIf{condition}{true block}{false block} | if-else |
| \Return{value} | return statement |
| `\KwTo` | `to` keyword (`1 \KwTo n` → "1 to n") |
| \SetKwInput{KwXxx}{Label} | Define a custom input label |
| \tcp{comment} | Inline comment |

---

## 9. Cross-References

### 9.1 Label Naming Conventions

```latex
\label{chap:introduction}     % Chapter
\label{sec:background}        % Section
\label{fig:setup}             % Figure
\label{tab:performance}       % Table
\label{eq:einstein}           % Equation
\label{alg:gradient_descent}  % Algorithm
\label{app:data}              % Appendix
```

### 9.2 Reference Commands

The keys and numbers below are from the demo chapter; replace them with labels from your own document.

```latex
Chapter~\ref{chap:introduction}       → Chapter 1
Section~\ref{sec:figures}             → Section 7.6
Figure~\ref{fig:apparatus}            → Figure 7.1
Table~\ref{tab:performance}           → Table 7.1
Equation~\ref{eq:mse}                 → Equation 7.1
Algorithm~\ref{alg:gradient_descent}  → Algorithm 1
Page~\pageref{chap:introduction}      → Page 1
```

**Reference multiple items**:
```latex
Figures~\ref{fig:apparatus} and~\ref{fig:comparison}
Chapters~\ref{chap:introduction}--\ref{chap:methodology}
```

---

## 10. Lists

### 10.1 Unordered List

```latex
\begin{itemize}
  \item Data quality and availability
  \item Computational resource constraints
  \begin{itemize}
    \item GPU memory limitations
    \item Training time budget
  \end{itemize}
  \item Ethical considerations
\end{itemize}
```

**Result**: bullet → dash → nested level.

### 10.2 Ordered List (Numbers)

```latex
\begin{enumerate}
  \item Collect raw data from the sensors.
  \item Pre-process the data using standard normalisation.
  \item Train the model for 100 epochs.
  \item Evaluate on the held-out test set.
\end{enumerate}
```

### 10.3 Numbers with Parentheses

```latex
\begin{enumerate}[label=\arabic*)]
  \item First step: prepare the dataset.
  \item Second step: configure the model hyperparameters.
  \item Third step: run the training procedure.
\end{enumerate}
```

**Result**: 1) First step... / 2) Second step... / 3) Third step...

### 10.4 Roman Numerals

```latex
\begin{enumerate}[label=\roman*.]
  \item First criterion
  \item Second criterion
\end{enumerate}
```

| `label` value | Example |
|---------------|---------|
| \arabic* | 1, 2, 3 |
| \arabic*) | 1), 2), 3) |
| \roman* | i, ii, iii |
| \Roman* | I, II, III |
| \alph* | a, b, c |
| (\alph*) | (a), (b), (c) |

---

## 11. Mathematical Equations

### 11.1 Inline Equation

```latex
The well-known mass--energy equivalence is $E = mc^2$, where $m$ is
the rest mass and $c$ is the speed of light in vacuum.
```

### 11.2 Display Equation (Unnumbered)

```latex
\[
  F = G \frac{m_1 m_2}{r^2}
\]
```

### 11.3 Numbered Equation (Cross-Referenced)

```latex
\begin{equation}
  \mathcal{L}(\theta) = \frac{1}{n} \sum_{i=1}^{n}
    \bigl( y_i - f(x_i; \theta) \bigr)^2
  \label{eq:mse}
\end{equation}
```

Reference: Equation~\ref{eq:mse} → Equation 7.1 (the label is defined in `chapters/examples.tex`, the demo chapter).

> `eq:mse` is already used in the demo chapter. If you paste this snippet into `chapters/examples.tex`, rename the label to avoid a duplicate-label warning; in your own chapter, use a unique key.

### 11.4 Multi-Line Aligned Equations (align)

```latex
\begin{align}
  y &= \beta_0 + \beta_1 x_1 + \beta_2 x_2 + \varepsilon
     \label{eq:linear_model} \\
  \hat{\beta} &= (X^\top X)^{-1} X^\top y
     \label{eq:ols}
\end{align}
```

`&` marks the alignment point (usually before `=`); each line is numbered automatically.

### 11.5 Piecewise Function (cases)

```latex
\begin{equation}
  \text{ReLU}(x) =
  \begin{cases}
    x,  & x \geq 0 \\
    0,  & x < 0
  \end{cases}
  \label{eq:relu}
\end{equation}
```

### 11.6 Common Symbols

| Code | Output | Code | Output |
|------|--------|------|--------|
| x^2 | x² | x_i | xᵢ |
| \alpha \beta \gamma | α β γ | \theta \lambda \mu | θ λ μ |
| \sum_{i=1}^{n} | Σⁿᵢ₌₁ | \prod_{i=1}^{n} | Πⁿᵢ₌₁ |
| \int_{0}^{\infty} | ∫₀∞ | \oint | ∮ |
| \frac{a}{b} | a/b | \sqrt{x} \sqrt[n]{x} | √x, ⁿ√x |
| \partial | ∂ | \nabla | ∇ |
| \times \cdot \circ | × · ∘ | \pm \mp | ± ∓ |
| \leq \geq \ll \gg | ≤ ≥ ≪ ≫ | \neq \approx \equiv | ≠ ≈ ≡ |
| \infty | ∞ | \emptyset | ∅ |
| \mathbb{R} | ℝ | \mathcal{L} | ℒ |
| \mathbf{x} | **x** | \boldsymbol{\theta} | ***θ*** |
| \top | ⊤ | \bot | ⊥ |

---

## 12. Long Quotations (UoA-Specific Format)

Syntax:

```latex
According to Smith (2020):

\begin{uoaquote}
This is a long quotation of three or more lines. Per the University
of Auckland formatting guidelines, it is indented 10\,mm from the
left-hand margin, single-spaced, and has no quotation marks. This
environment automatically handles all the formatting required.
\end{uoaquote}

This finding has significant implications for future research ...
```

**Automatic formatting**: 10 mm left indent, single spacing, no quotation marks, slightly smaller font.

---

## 13. Footnotes

```latex
This claim is supported by multiple independent studies\footnote{See
  Smith (2020) and Jones (2021) for comprehensive reviews of the
  underlying methodology.}.
```

**Result**: a superscript marker in the text and the note at the foot of the same page. Numbering restarts on every page.

---

## 14. Acronyms, Glossary, and Nomenclature

Three plain LaTeX tables; edit the matching `.tex` file. The rows below are examples; replace them with your own entries.

### 14.1 Acronyms

Edit `frontmatter/acronyms.tex`:

```latex
\chapter*{Acronyms}
\addcontentsline{toc}{chapter}{Acronyms}

\begin{center}
\begin{tabular*}{\textwidth}{@{\extracolsep{\fill}}c c}
\toprule
\multicolumn{1}{l}{\textbf{Abbreviation}} & \multicolumn{1}{c}{\textbf{Full Form}} \\
\midrule
AI    & Artificial Intelligence \\
CNN   & Convolutional Neural Network \\
GPU   & Graphics Processing Unit \\
MSE   & Mean Squared Error \\
\bottomrule
\end{tabular*}
\end{center}
```

In the body text, write the full term or the acronym directly, for example \textit{Artificial Intelligence (AI)}.

### 14.2 Glossary

Edit `frontmatter/glossaries.tex`:

```latex
\chapter*{Glossary}
\addcontentsline{toc}{chapter}{Glossary}

\begin{center}
\begin{tabular*}{\textwidth}{@{\extracolsep{\fill}}c p{0.72\textwidth}}
\toprule
\multicolumn{1}{l}{\textbf{Term}} & \multicolumn{1}{c}{\textbf{Definition}} \\
\midrule
Backpropagation & Algorithm for computing gradients in neural networks
                  by applying the chain rule backwards through the
                  computation graph. \\
\LaTeX          & Typesetting system commonly used in academic and
                  scientific documents. \\
\bottomrule
\end{tabular*}
\end{center}
```

### 14.3 Nomenclature

Edit `frontmatter/nomenclature.tex`:

```latex
\chapter*{Nomenclature}
\addcontentsline{toc}{chapter}{Nomenclature}

\begin{center}
\begin{tabular*}{\textwidth}{@{\extracolsep{\fill}}c c c}
\toprule
\multicolumn{1}{l}{\textbf{Symbol}} & \multicolumn{1}{c}{\textbf{Description}}
  & \multicolumn{1}{c}{\textbf{Unit}} \\
\midrule
$v$  & Velocity                                & m/s \\
$x$  & Position                                & m   \\
$c$  & Speed of light in vacuum                & $3.00 \times 10^8$ m/s \\
$h$  & Planck constant                         & $6.63 \times 10^{-34}$ J·s \\
\bottomrule
\end{tabular*}
\end{center}
```

### 14.4 Table Formatting Notes

| Feature | Explanation |
|---------|-------------|
| `tabular*{\textwidth}` | Spans the full text width |
| @{\extracolsep{\fill}} | Distributes blank space evenly between columns |
| \multicolumn{1}{l}{...} | Overrides the header with left alignment |
| \multicolumn{1}{c}{...} | Overrides the header with centred alignment |
| p{0.72\textwidth} | Definition column wraps automatically |

---

## 15. Compilation Guide

### 15.1 Automatic Compilation (Recommended)

Build chain: **XeLaTeX → Biber → XeLaTeX × 2**.

| Action | Method |
|--------|--------|
| Everyday writing | Ctrl+S |
| Manual build | Ctrl+Alt+B |
| Layout preview only (no citation update) | Select "xelatex x2" in the TeX panel, then press Ctrl+Alt+B |
| View PDF | Ctrl+Alt+V |
| Jump from PDF to source | Ctrl+Click the text in the PDF |

> ⚠️ If you see `MiKTeX could not find the script engine 'perl'`, LaTeX Workshop is not reading this repository's `.vscode/settings.json`. Check the open folder, then select **`xelatex -> biber -> xelatex x2`**.
> Local builds do not need `latexmk` or Perl; Overleaf runs `latexmk` server-side.
> To clean auxiliary files, run **LaTeX Workshop: Clean up auxiliary files**.

### 15.2 Command-Line Compilation

```bash
# Full build (XeLaTeX → Biber → XeLaTeX × 2)
xelatex -synctex=1 -interaction=nonstopmode -file-line-error main.tex
biber main
xelatex -synctex=1 -interaction=nonstopmode -file-line-error main.tex
xelatex -synctex=1 -interaction=nonstopmode -file-line-error main.tex
```

### 15.3 Overleaf Compilation

Upload the entire repository root to Overleaf, select **XeLaTeX** under **Menu → Compiler**, and click **Recompile**. `.latexmkrc` sets XeLaTeX for latexmk, but Overleaf's compiler menu overrides it.

### 15.4 When to Recompile

Any edit is rebuilt by Ctrl+S. A full rebuild is only needed after changing `uoathesis.cls`.

---

## 16. Format Customization

Most formatting is defined in `uoathesis.cls`; build settings live in `.vscode` and `.latexmkrc`.

| What to change | Position | How |
|----------------|----------|-----|
| Body font size | Search `[12pt]` | `[12pt]` → `[11pt]` |
| Font | Search `\IfFontExistsTF` | Uses Times New Roman if available, otherwise TeX Gyre Termes |
| Margins | Search `left=25mm` | Change `left/right/top/bottom` |
| Line spacing | Search `\onehalfspacing` | `\onehalfspacing` → `\doublespacing` |
| Caption format | Search `{caption}` | `labelfont/justification/font` parameters |
| Bibliography style | Search `style=apa` | `style=apa` → `style=ieee` |
| Title-page layout | Search `\renewcommand{\maketitle}` | Adjust spacing with `\vspace*{}` |
| Page-number position | Search `\fancyfoot[C]` (two occurrences) | `C` → `L` (left) / `R` (right) |

### 16.1 Customizing Captions

```latex
% Current configuration: bold label, quad separation, centred caption, small font
\RequirePackage[labelfont=bf,labelsep=quad,justification=centering,font=small]{caption}

% Example: normal label + colon separator + left-aligned caption
% \RequirePackage[labelfont=normalfont,labelsep=colon,justification=raggedright,font=small]{caption}
```

---

## 17. FAQ

| Problem | Cause | Fix |
|---------|-------|-----|
| Citations show (???) | Biber was not run | Ctrl+S triggers the full build |
| Figure does not appear | Wrong path, or the figure is not in figures/ | Check the filename and path |
| Illegal unit of measure | `\\` followed by `[` is misinterpreted | Insert `{}` between `\\` and `[` |
| Bibliography is empty | No \parencite{} in the text, or Biber was not run | Add a citation + Ctrl+S |
| Chapter missing from the table of contents | The .tex file does not start with \chapter{} | Check the first line of the file |
| `font not found` on macOS/Linux | Neither font is installed | Install TeX Gyre Termes (`texlive-fonts-extra` on Linux, MacTeX on macOS), or set \setmainfont to a font you have |

---

## 18. Writing Workflow Suggestions

1. Fill in the metadata at the top of `main.tex`.
2. Add chapter and section skeletons in `chapters/*.tex`.
3. Write one subsection at a time; press Ctrl+S after each one.
4. Add citations, figures, tables and terminology; check the final PDF.
