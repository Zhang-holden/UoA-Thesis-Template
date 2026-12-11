% uoathesis.cls — University of Auckland Thesis Class
% Based on: "Guide to the presentation and submission of research components in sub-doctoral qualifications" (University of Auckland)
% https://www.auckland.ac.nz/en/students/academic-information/postgraduate-students/postgraduate/postgraduate-policies-guidelines-and-forms/presentation-submission-research-sub-doctoral.html
% Author: Haochen Zhang
% Compile with: XeLaTeX
% Version: 1.0 (2026/05/13)

\def\versionno{1.0}
\def\versiondate{2026/05/13}

\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{uoathesis}[\versiondate\space v\versionno\space University of Auckland Thesis Class]

% ============================================================
%  1. Base Class
% ============================================================
\LoadClass[12pt,a4paper]{report}                              % Font size and paper size adjustable / 字体大小可调，A4 纸张

% ============================================================
%  2. Typography — XeLaTeX + Times New Roman (per UoA guide)
%     字体与排版
% ============================================================
\RequirePackage{fontspec}
% ── Font selection / 字体选择 ──────────────────────────
% Use Times New Roman if available; otherwise fall back to TeX Gyre Termes.
% 如果系统有 Times New Roman 就用它；否则自动改用 TeX Gyre Termes。
% Windows normally has Times New Roman. Linux/macOS can install TeX Gyre
% through texlive-fonts-extra or MacTeX.
% Windows 通常自带 Times New Roman；Linux/macOS 可通过 texlive-fonts-extra 或 MacTeX 安装 TeX Gyre。
\IfFontExistsTF{Times New Roman}
  {\setmainfont{Times New Roman}}
  {\setmainfont{TeX Gyre Termes}}
% Manual override / 手动指定字体：
% \setmainfont{Times New Roman}
% \setmainfont{TeX Gyre Termes}
\RequirePackage{etoolbox}
\RequirePackage{xcolor}
\RequirePackage{graphicx}
\RequirePackage{booktabs}
\RequirePackage{csquotes}
\RequirePackage{enumitem}
\RequirePackage{amsmath}                                     % Math formulas (align, equation, etc.) / 数学公式（align、equation 等）
\RequirePackage{amssymb}                                    % AMS symbols such as \mathbb / AMS 符号（如 \mathbb）
\RequirePackage[linesnumbered,ruled,vlined]{algorithm2e}     % Pseudocode / algorithm blocks / 伪代码、算法块
\RequirePackage{array}                                       % Table column formatting (>{} syntax) / 表格列格式（>{} 语法）
\RequirePackage{pdflscape}                                   % Landscape pages (wide tables) / 横排页面（旋转 90 度大表格）
\RequirePackage{placeins}                                    % \FloatBarrier keeps floats within a section / 阻止图表浮动过远
\RequirePackage{float}                                       % [H] exact float placement / [H] 固定浮动体位置

% ============================================================
%  3. Page Geometry
% ============================================================
\RequirePackage[                                               % Page geometry adjustable / 页面格式可调
  a4paper,
  left=25mm,
  right=20mm,
  top=25mm,
  bottom=25mm,
  headheight=15pt
]{geometry}

% ============================================================
%  4. Spacing — 1.5 line spacing + compact floats / 行距与浮动体间距
% ============================================================
\RequirePackage{setspace}
\onehalfspacing                                               % 1.5 line spacing / 行距 1.5 倍

% Tighten float spacing (default values are: textfloatsep 20pt,
% intextsep 12pt, floatsep 12pt — reduced for a more compact layout)
% 收紧浮动体间距（默认值如上；这里改小以节省版面）。
\setlength{\textfloatsep}{12pt plus 2pt minus 2pt}
\setlength{\intextsep}{12pt plus 2pt minus 2pt}
\setlength{\floatsep}{10pt plus 2pt minus 2pt}

% ============================================================
%  5. Headers & Footers — page numbers bottom centre / 页眉页脚
% ============================================================
\RequirePackage{fancyhdr}
\RequirePackage{emptypage}

% ============================================================
%  6. Captions — bold label, small font, centred / 图表标题
% ============================================================
\RequirePackage[labelfont=bf,labelsep=quad,justification=centering,font=small]{caption}
\RequirePackage{subcaption}

% ============================================================
%  7. Hyperlinks
% ============================================================
\RequirePackage{hyperref}
\hypersetup{
  colorlinks   = true,
  linkcolor    = blue!70!black,
  urlcolor     = blue!60!black,
  citecolor    = blue!90!black,
  filecolor    = blue!40!black
}

% ============================================================
%  8. Long Quotations — 10mm left indent, single spaced, no quote marks / 长引文
%     UoA: "indented 10mm from the left-hand margin ... quote-marks omitted"
% ============================================================
\RequirePackage{quoting}                                      % Long quotation environment / 长引文环境
\newenvironment{uoaquote}
  {\begin{quoting}[leftmargin=10mm,rightmargin=0mm,font=singlespacing]\small}
  {\end{quoting}}

% ============================================================
%  9. Footnotes — Arabic numerals, per page / 脚注
% ============================================================
\RequirePackage[perpage]{footmisc}

% ============================================================
% 10. Bibliography — APA via biblatex + biber / 参考文献
% ============================================================
\RequirePackage[style=apa,backend=biber]{biblatex}             % Bibliography style adjustable / 参考文献格式可调

% ============================================================
% 11. THESIS METADATA COMMANDS
%     Pattern: internal storage → setter → conditional display
% ============================================================
\makeatletter
\let\uoathesistitle\@empty
\let\uoathesissubtitle\@empty
\let\uoathesisauthor\@empty
\let\uoathesisdegree\@empty
\let\uoathesissubject\@empty
\let\uoathesisdepartment\@empty
\let\uoathesisuniversity\@empty
\let\uoathesissupervisor\@empty
\let\uoathesisyear\@empty
\makeatother

\newcommand{\ThesisTitle}[1]{\renewcommand{\uoathesistitle}{#1}}
\newcommand{\ThesisSubtitle}[1]{\renewcommand{\uoathesissubtitle}{#1}}
\newcommand{\ThesisAuthor}[1]{\renewcommand{\uoathesisauthor}{#1}}
\newcommand{\ThesisDegree}[1]{\renewcommand{\uoathesisdegree}{#1}}
\newcommand{\ThesisSubject}[1]{\renewcommand{\uoathesissubject}{#1}}
\newcommand{\ThesisDepartment}[1]{\renewcommand{\uoathesisdepartment}{#1}}  % Kept for compatibility; not printed on the title page / 保留兼容性，不在封面显示
\newcommand{\ThesisUniversity}[1]{\renewcommand{\uoathesisuniversity}{#1}}
\newcommand{\ThesisSupervisor}[1]{\renewcommand{\uoathesissupervisor}{#1}}  % Not used on the title page / 不用于封面
\newcommand{\ThesisYear}[1]{\renewcommand{\uoathesisyear}{#1}}

% ============================================================
% 12. TITLE PAGE — UoA Guidelines / 封面
%     Title top third | Author middle | Degree statement lower third
%     No logo, no supervisor on title page
%     UoA: "The title page must not include the name of the supervisor or any logo"
% ============================================================
\makeatletter
\renewcommand{\maketitle}{%
  \begin{titlepage}
    \centering
    % ---- Top third: Title ----
    \vspace*{0.10\textheight}
    {\Huge\bfseries \uoathesistitle\par}
    \ifx\uoathesissubtitle\@empty\else
      \vspace{0.8cm}
      {\Large \uoathesissubtitle\par}
    \fi

    % ---- Middle: Author ----
    \vspace{0.18\textheight}
    {\Large \uoathesisauthor\par}

    % ---- Lower third: Degree information ----
    \vspace{0.22\textheight}
    {\normalsize
      A thesis submitted in partial fulfilment of the requirements for the degree of\\
      \ifx\uoathesisdegree\@empty\else\uoathesisdegree\fi
      \ifx\uoathesissubject\@empty\else\ in \uoathesissubject\fi,\\
      \ifx\uoathesisuniversity\@empty\else\uoathesisuniversity,\fi\
      \ifx\uoathesisyear\@empty\else\uoathesisyear\fi.\par
    }
    \vfill
  \end{titlepage}
}
\makeatother

% ============================================================
% 13. FRONTMATTER — Roman numerals, plain page style / 前置部分
% ============================================================
\makeatletter
\newcommand{\frontmatter}{%
  \cleardoublepage
  \pagenumbering{roman}
  \pagestyle{plain}
}
\makeatother

% ============================================================
% 14. MAINMATTER — Arabic numerals, page numbers bottom centre / 正文
% ============================================================
\makeatletter
\newcommand{\mainmatter}{%
  \cleardoublepage
  \pagenumbering{arabic}
  \pagestyle{fancy}
  \fancyhf{}
  \fancyfoot[C]{\thepage}
  \renewcommand{\headrulewidth}{0pt}
  \fancypagestyle{plain}{%
    \fancyhf{}
    \fancyfoot[C]{\thepage}
  }
}
\makeatother

% ============================================================
% 15. Ensure LoF / LoT start on new page
% ============================================================
\AtBeginDocument{%
  \preto{\listoffigures}{\cleardoublepage}
  \preto{\listoftables}{\cleardoublepage}
}

\endinput
