# 🎓 UoA Thesis Template — 中英对照 / Bilingual

> **用途：** 核对英文 README 与中文 README 的含义是否一致。
>
> **Purpose:** Check that the English and Chinese READMEs convey the same meaning.

[English README](README.md) · [中文 README](README_CN.md)

---

## 1. 简介 / Overview

**中文：**

基于 University of Auckland 论文格式指南的 LaTeX 模板，可在 VS Code 本地编辑，也可在 Overleaf 在线编译。

> **已验证环境：** Windows + MiKTeX 25.12；macOS/Linux 未实测。

**English:**

A LaTeX template based on the University of Auckland thesis formatting guidelines. Edit locally in VS Code or compile online in Overleaf.

> **Tested on:** Windows + MiKTeX 25.12. macOS/Linux not yet tested.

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

3. **打开项目**：用 VS Code 打开**包含 `main.tex` 和 `.vscode` 的那一层文件夹**。

4. **编译**：按 `Ctrl+S` 保存（macOS 为 `Cmd+S`）→ 自动编译（XeLaTeX → Biber → XeLaTeX × 2）

> **必须使用 XeLaTeX**（`uoathesis.cls` 依赖 `fontspec`）；pdfLaTeX 不支持。
>
> 本地使用 `xelatex -> biber -> xelatex x2`；不需要 `latexmk` 或 Perl。Overleaf 在服务器端使用 `latexmk`。
> 示例图使用 TeX 发行版自带的 `example-image-a/b`（由 `mwe` 宏包提供）。MiKTeX 第一次编译时请允许自动安装宏包。

**English:**

1. **Install a TeX distribution**:
   - Windows: [MiKTeX](https://miktex.org/) or [TeX Live](https://tug.org/texlive/)
   - macOS: `brew install --cask mactex`
   - Linux: `sudo apt install texlive-xetex texlive-latex-extra texlive-science texlive-bibtex-extra texlive-fonts-extra biber`

2. **Install the VS Code extension**: [LaTeX Workshop](https://marketplace.visualstudio.com/items?itemName=James-Yu.latex-workshop)

3. **Open the project**: open the folder that directly contains `main.tex` and `.vscode`.

4. **Compile**: press `Ctrl+S` (macOS: `Cmd+S`). The build chain runs automatically: XeLaTeX → Biber → XeLaTeX × 2.

> **XeLaTeX is required** (`uoathesis.cls` uses `fontspec`); pdfLaTeX is not supported.
>
> Local builds use `xelatex -> biber -> xelatex x2`; no `latexmk` or Perl is needed. Overleaf runs `latexmk` server-side.
> The demo uses `example-image-a/b`, provided by the TeX distribution (`mwe` package). On MiKTeX, allow automatic package installation during the first build.

### 3.2 方式二：Overleaf / Option 2: Overleaf

**中文：**

免费版 Overleaf 编译大论文可能超时。

1. 下载本仓库 ZIP，将整个仓库根目录（包含 `main.tex`）上传到 Overleaf
2. **切换编译器**：左上角 Menu → Compiler → 选 **XeLaTeX**
3. `.latexmkrc` 为 latexmk 设了 XeLaTeX，但 Overleaf 的编译器菜单优先级更高。请选择 **XeLaTeX**，再点 **Recompile**。

**English:**

Free Overleaf may time out on large theses.

1. Download the repository ZIP and upload the repository root (the folder containing `main.tex`) to Overleaf.
2. Open **Menu → Compiler** and select **XeLaTeX**.
3. `.latexmkrc` sets XeLaTeX for latexmk, but Overleaf's compiler menu overrides it. Choose **XeLaTeX**, then click **Recompile**.

### 3.3 如果 VS Code 报 latexmk / Perl 错误 / Troubleshooting: VS Code reports `latexmk` / Perl errors

**中文：**

如果你看到：

```text
MiKTeX could not find the script engine 'perl' which is required to execute 'latexmk'
```

说明 LaTeX Workshop 没读到项目里的 `.vscode/settings.json`：通常是打开层级不对，或用户级设置覆盖了配方。

1. 确认 VS Code 打开的是**包含 `main.tex` 和 `.vscode` 的那一层文件夹**。
2. 在 LaTeX Workshop 的 TeX 面板里选择配方 **`xelatex -> biber -> xelatex x2`**。
3. 清理缓存用命令 **LaTeX Workshop: Clean up auxiliary files**。
4. 如果仍然报错，执行 **Developer: Reload Window**。

**English:**

If you see:

```text
MiKTeX could not find the script engine 'perl' which is required to execute 'latexmk'
```

LaTeX Workshop is not reading this repository's `.vscode/settings.json`. This usually means the wrong folder is open, or a user-level recipe overrides it.

1. Make sure VS Code opened the folder that directly contains `main.tex` and `.vscode`.
2. In the LaTeX Workshop TeX panel, select the recipe **`xelatex -> biber -> xelatex x2`**.
3. To clean auxiliary files, run **LaTeX Workshop: Clean up auxiliary files**.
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
├── USER_GUIDE.md             ← 英文使用手册 / English user guide
└── USER_GUIDE_CN.md          ← 中文使用手册 / Chinese user guide
```

**中文：** `chapters/examples.tex` 是功能演示章节，默认参与编译；正式写作时把 `main.tex` 里的 `\include{chapters/examples}` 注释掉。

**English:** `chapters/examples.tex` is a feature-demo chapter and is included in the default build. Comment out `\include{chapters/examples}` in `main.tex` when you start writing the final thesis.

---

## 6. 详细文档 / Detailed Documentation

**中文：**

参见 [`USER_GUIDE_CN.md`](USER_GUIDE_CN.md)（中文）或 [`USER_GUIDE.md`](USER_GUIDE.md)（英文）的 18 节手册，涵盖封面、摘要、章节、引用、图表、算法、公式、编译与排错。

**English:**

See [`USER_GUIDE.md`](USER_GUIDE.md) (English) or [`USER_GUIDE_CN.md`](USER_GUIDE_CN.md) (Chinese) for the 18-section guide covering metadata, chapters, citations, figures/tables, algorithms, equations, compilation, and troubleshooting.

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
