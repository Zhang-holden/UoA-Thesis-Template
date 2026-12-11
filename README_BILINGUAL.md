# 🎓 UoA Thesis Template — 中英对照 / Bilingual

> **用途：** 核对英文 README 与中文 README 的含义是否一致。
>
> **Purpose:** Check that the English and Chinese READMEs convey the same meaning.

[English README](README.md) · [中文 README](README_CN.md)

---

## 1. 简介 / Overview

**中文：**

基于 University of Auckland 论文格式指南的 LaTeX 模板，支持 VS Code 本地编辑和 Overleaf 在线编译。

模板源码中的中文注释已补英文对照。

> **已验证环境：** Windows + MiKTeX 25.12（XeLaTeX、Biber、LaTeX Workshop）。macOS 和 Linux 步骤已按常用配置写明，但未在实机验证。

**English:**

A LaTeX template based on the University of Auckland thesis formatting guidelines. It supports local editing in VS Code and online compilation on Overleaf.

Chinese comments in the template source now have English counterparts (bilingual comments).

> **Tested on:** Windows with MiKTeX 25.12 (XeLaTeX, Biber, LaTeX Workshop). The macOS and Linux instructions are documented but have not been tested on this machine.

---

## 2. 预览 / Preview

**中文：** [点击预览 PDF 编译样本](https://github.com/Zhang-holden/UoA_Thesis_Template/blob/main/Sample%20File.pdf)

**English:** [Click here to preview the compiled sample PDF](https://github.com/Zhang-holden/UoA_Thesis_Template/blob/main/Sample%20File.pdf)

---

## 3. 快速开始 / Quick Start

### 3.1 方式一：本地 VS Code（推荐） / Option 1: Local VS Code (recommended)

**中文：**

1. **安装 TeX 发行版**：
   - Windows：[MiKTeX](https://miktex.org/) 或 [TeX Live](https://tug.org/texlive/)
   - macOS：`brew install --cask mactex`
   - Linux：`sudo apt install texlive-xetex texlive-latex-extra texlive-science texlive-bibtex-extra texlive-fonts-extra biber`

2. **安装 VS Code 扩展**：[LaTeX Workshop](https://marketplace.visualstudio.com/items?itemName=James-Yu.latex-workshop)

3. **打开项目**：用 VS Code 打开**包含 `main.tex` 和 `.vscode` 的那一层文件夹**。不要只双击 `main.tex`，也不要打开它的上一层。

4. **编译**：按 `Ctrl+S` 保存（macOS 为 `Cmd+S`）→ 自动编译（XeLaTeX → Biber → XeLaTeX × 2）

> 本模板必须使用 **XeLaTeX** 编译（`uoathesis.cls` 依赖 `fontspec`）。pdfLaTeX 不受支持。
>
> **本地编译不需要 `latexmk`，也不需要 Perl。** Overleaf 在服务器端用 `latexmk` 驱动，`.latexmkrc` 只给 Overleaf 用；本地使用 `xelatex -> biber -> xelatex x2`。
> 示例章节使用 `mwe` 宏包提供的 `example-image-a/b`。MiKTeX 第一次编译时请允许自动安装宏包。

**English:**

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

### 3.2 方式二：Overleaf（免费版编译大论文可能超时） / Option 2: Overleaf (the free plan may time out on a large thesis)

**中文：**

1. 下载本仓库 ZIP，将整个仓库根目录（包含 `main.tex`）上传到 Overleaf
2. **切换编译器**：左上角 Menu → Compiler → 选 **XeLaTeX**
3. `.latexmkrc` 已配置好，点击 **Recompile** 即可

**English:**

1. Download the repository ZIP and upload the repository root (the folder containing `main.tex`) to Overleaf.
2. Open **Menu → Compiler** and select **XeLaTeX**.
3. `.latexmkrc` is already configured. Click **Recompile**.

### 3.3 如果 VS Code 报 latexmk / Perl 错误 / Troubleshooting: VS Code reports `latexmk` / Perl errors

**中文：**

如果你看到：

```text
MiKTeX could not find the script engine 'perl' which is required to execute 'latexmk'
```

说明 VS Code 选到了默认的 `latexmk` 配方。本模板不需要 `latexmk`，也不需要 Perl。

1. 确认 VS Code 打开的是**包含 `main.tex` 和 `.vscode` 的那一层文件夹**。
2. 在 LaTeX Workshop 的 TeX 面板里选择配方 **`xelatex -> biber -> xelatex x2`**。
3. 清理缓存用命令 **LaTeX Workshop: Clean up auxiliary files**；配置已改为 `glob`，不会调用 `latexmk`。
4. 如果仍然报错，执行 **Developer: Reload Window**。

**English:**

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

## 4. 字体 / Fonts

| 平台 / Platform | 推荐字体 / Recommended font | 说明 / Notes |
|------------------|----------------------------|---------------|
| Windows | **Times New Roman**（默认 / default） | 系统自带 / Bundled with the OS |
| macOS | **Times New Roman** 或 **TeX Gyre Termes**<br>**Times New Roman** or **TeX Gyre Termes** | MacTeX 已包含 TeX Gyre / MacTeX includes TeX Gyre |
| Linux | **TeX Gyre Termes** | 安装 / Install `texlive-fonts-extra` |

**中文：** **字体选择**：模板会优先使用 Times New Roman；没有则自动回退到 TeX Gyre Termes。如需强制指定，编辑 `uoathesis.cls` 里的 `\setmainfont`。

**English:** **Font selection**: the class uses Times New Roman if available; otherwise it falls back to TeX Gyre Termes. To force a font, edit `\setmainfont` in `uoathesis.cls`.

---

## 5. 项目结构 / Project Structure

```text
UoA_Thesis_Template/
├── main.tex                  ← 主文件：元数据 + 章节串联 / Entry point: metadata + chapter includes
├── uoathesis.cls             ← 格式类文件（字体/页边距/行距等） / Document class (fonts, margins, spacing, etc.)
├── .latexmkrc                ← Overleaf 编译配置 / Overleaf build configuration
├── .vscode/settings.json     ← VS Code 编译配置 / VS Code build configuration
├── frontmatter/              ← 摘要、致谢、术语表等 / Abstract, acknowledgements, glossaries, etc.
├── chapters/                 ← 各章节 .tex 文件 / Chapter .tex files
├── appendix/                 ← 附录 / Appendices
├── bibliography/             ← .bib 参考文献数据库 / .bib bibliography database
├── figures/                  ← 图片文件夹 / Figures
├── Sample File.pdf           ← 编译样例 / Compiled sample
├── README.md                 ← 英文 README / English README
├── README_CN.md              ← 中文 README / Chinese README
├── README_BILINGUAL.md       ← 中英对照审查版 / Bilingual review copy
├── USER_GUIDE.md             ← 英文使用手册 / English user guide
└── USER_GUIDE_CN.md          ← 中文使用手册 / Chinese user guide
```

**中文：** `chapters/examples.tex` 是功能演示章节，默认参与编译；正式写作时把 `main.tex` 里的 `\include{chapters/examples}` 注释掉。

**English:** `chapters/examples.tex` is a feature-demo chapter and is included in the default build. Comment out `\include{chapters/examples}` in `main.tex` when you start writing the final thesis.

---

## 6. 详细文档 / Detailed Documentation

**中文：**

参见 [`USER_GUIDE_CN.md`](USER_GUIDE_CN.md)（中文）或 [`USER_GUIDE.md`](USER_GUIDE.md)（英文），涵盖封面填写、摘要、章节编写、引用与参考文献（APA）、图片/表格/横排宽表、伪代码算法、交叉引用、数学公式、列表、防止图表漂移、编译指南、格式自定义、常见问题等 18 个章节。README 覆盖完整编译流程；详细指南提供中英两个版本。

**English:**

See [`USER_GUIDE.md`](USER_GUIDE.md) for the detailed English guide, or [`USER_GUIDE_CN.md`](USER_GUIDE_CN.md) for the Chinese version. It covers title-page metadata, the abstract, chapters, citations and APA references, figures, tables, landscape tables, pseudocode, cross-references, equations, lists, float placement, compilation, formatting, and troubleshooting. The README covers the complete build workflow. The detailed guide is available in both English and Chinese.

---

## 7. 本地编译命令 / Command-Line Build

**中文：** 如果不使用 VS Code，也可以直接在终端编译：

**English:** If you do not use VS Code, compile from a terminal in the project root:

```bash
# 完整编译 / Full build: XeLaTeX → Biber → XeLaTeX × 2
xelatex -synctex=1 -interaction=nonstopmode -file-line-error main.tex
biber main
xelatex -synctex=1 -interaction=nonstopmode -file-line-error main.tex
xelatex -synctex=1 -interaction=nonstopmode -file-line-error main.tex
```

---

## 8. 许可证 / License

**中文：** MIT License — 详见 [LICENSE](LICENSE)。

**English:** MIT License — see [LICENSE](LICENSE).

---

## 9. 致谢 / Acknowledgements

**中文：**

- 模板架构参考 [uomthesis.cls](https://www.overleaf.com/latex/templates/university-of-melbourne-thesis-template-2025/vwqvztyxmsft)（University of Melbourne）。
- University of Auckland [Guide to the presentation and submission of research components in sub-doctoral qualifications](https://www.auckland.ac.nz/en/students/academic-information/postgraduate-students/postgraduate/postgraduate-policies-guidelines-and-forms/presentation-submission-research-sub-doctoral.html)。

**English:**

- Template architecture inspired by [uomthesis.cls](https://www.overleaf.com/latex/templates/university-of-melbourne-thesis-template-2025/vwqvztyxmsft) (University of Melbourne).
- University of Auckland, [Guide to the presentation and submission of research components in sub-doctoral qualifications](https://www.auckland.ac.nz/en/students/academic-information/postgraduate-students/postgraduate/postgraduate-policies-guidelines-and-forms/presentation-submission-research-sub-doctoral.html).
