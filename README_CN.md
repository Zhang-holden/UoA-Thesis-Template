# 🎓 UoA Thesis Template（中文）

> University of Auckland Sub-Doctoral Thesis — LaTeX 模板

[English README](README.md) · [中英对照审查版](README_BILINGUAL.md)

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![Compile: XeLaTeX](https://img.shields.io/badge/Compile-XeLaTeX-blue)](https://tug.org/xetex/)

基于 University of Auckland 论文格式指南的 LaTeX 模板，支持 VS Code 本地编辑和 Overleaf 在线编译。

模板源码中的中文注释已补英文对照。

> **已验证环境：** Windows + MiKTeX 25.12（XeLaTeX、Biber、LaTeX Workshop）。macOS 和 Linux 步骤已按常用配置写明，但未在实机验证。

---

## 预览

[点击预览 PDF 编译样本](https://github.com/Zhang-holden/UoA_Thesis_Template/blob/main/Sample%20File.pdf)

## 🚀 快速开始

### 方式一：本地 VS Code（推荐）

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

### 方式二：Overleaf（免费版编译大论文可能超时）

1. 下载本仓库 ZIP，将整个仓库根目录（包含 `main.tex`）上传到 Overleaf
2. **切换编译器**：左上角 Menu → Compiler → 选 **XeLaTeX**
3. `.latexmkrc` 已配置好，点击 **Recompile** 即可

### 如果 VS Code 报 latexmk / Perl 错误

如果你看到：

```text
MiKTeX could not find the script engine 'perl' which is required to execute 'latexmk'
```

说明 VS Code 选到了默认的 `latexmk` 配方。本模板不需要 `latexmk`，也不需要 Perl。

1. 确认 VS Code 打开的是**包含 `main.tex` 和 `.vscode` 的那一层文件夹**。
2. 在 LaTeX Workshop 的 TeX 面板里选择配方 **`xelatex -> biber -> xelatex x2`**。
3. 清理缓存用命令 **LaTeX Workshop: Clean up auxiliary files**；配置已改为 `glob`，不会调用 `latexmk`。
4. 如果仍然报错，执行 **Developer: Reload Window**。

---

## 🖋️ 字体说明

| 平台 | 推荐字体 | 说明 |
|------|---------|------|
| Windows | **Times New Roman**（默认） | 系统自带 |
| macOS | **Times New Roman** 或 **TeX Gyre Termes** | MacTeX 已包含 TeX Gyre |
| Linux | **TeX Gyre Termes** | 安装 `texlive-fonts-extra` |

**字体选择**：模板会优先使用 Times New Roman；没有则自动回退到 TeX Gyre Termes。如需强制指定，编辑 `uoathesis.cls` 里的 `\setmainfont`。

---

## 📁 项目结构

```
UoA_Thesis_Template/
├── main.tex                  ← 主文件：元数据 + 章节串联
├── uoathesis.cls             ← 格式类文件（字体/页边距/行距等）
├── .latexmkrc                ← Overleaf 编译配置
├── .vscode/settings.json     ← VS Code 编译配置
├── frontmatter/              ← 摘要、致谢、术语表等
├── chapters/                 ← 各章节 .tex 文件
├── appendix/                 ← 附录
├── bibliography/             ← .bib 参考文献数据库
├── figures/                  ← 图片文件夹
├── Sample File.pdf           ← 编译样例
├── README.md                 ← 英文 README
├── README_CN.md              ← 中文 README（本文件）
├── README_BILINGUAL.md       ← 中英对照审查版
├── USER_GUIDE.md             ← 英文使用手册
└── USER_GUIDE_CN.md          ← 中文使用手册
```

> `chapters/examples.tex` 是功能演示章节，默认参与编译；正式写作时把 `main.tex` 里的 `\include{chapters/examples}` 注释掉。

---

## 📖 详细文档

参见 [`USER_GUIDE_CN.md`](USER_GUIDE_CN.md)（中文）或 [`USER_GUIDE.md`](USER_GUIDE.md)（英文），涵盖封面填写、摘要、章节编写、引用与参考文献（APA）、图片/表格/横排宽表、伪代码算法、交叉引用、数学公式、列表、防止图表漂移、编译指南、格式自定义、常见问题等 18 个章节。README 覆盖完整编译流程；详细指南提供中英两个版本。

---

## 🛠️ 本地编译命令

如果不使用 VS Code，也可以直接在终端编译：

```bash
# 完整编译（XeLaTeX → Biber → XeLaTeX × 2）
xelatex -synctex=1 -interaction=nonstopmode -file-line-error main.tex
biber main
xelatex -synctex=1 -interaction=nonstopmode -file-line-error main.tex
xelatex -synctex=1 -interaction=nonstopmode -file-line-error main.tex
```

---

## 📄 许可证

MIT License — 详见 [LICENSE](LICENSE)

---

## 🙏 致谢

- 模板架构参考 [uomthesis.cls](https://www.overleaf.com/latex/templates/university-of-melbourne-thesis-template-2025/vwqvztyxmsft)（University of Melbourne）
- University of Auckland [Guide to the presentation and submission of research components in sub-doctoral qualifications](https://www.auckland.ac.nz/en/students/academic-information/postgraduate-students/postgraduate/postgraduate-policies-guidelines-and-forms/presentation-submission-research-sub-doctoral.html)
