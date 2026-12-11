# UoA Thesis 模板使用手册（中文）

> English user guide: [USER_GUIDE.md](USER_GUIDE.md)
>
> English README: [README.md](README.md) · 中文 README：[README_CN.md](README_CN.md)

> 基于 uoathesis.cls v1.0（2026/05/13）· main.tex v1.0.8

---

## 1. 文件结构速览

```text
UoA_Thesis_Template/
├── main.tex                  ← 元数据 + 串联所有章节
├── uoathesis.cls             ← 格式类文件（字体/页边距/行距/标题等）
├── .latexmkrc                ← Overleaf 编译配置（仍需选择 XeLaTeX）
├── .vscode/
│   └── settings.json         ← VS Code 编译配置（保存即自动编译）
├── frontmatter/
│   ├── abstract.tex          ← 摘要（≤350 词）
│   ├── dedication.tex        ← 致献（可选；不需要时注释掉 main.tex 里的 \include）
│   ├── acknowledgements.tex  ← 致谢
│   ├── acronyms.tex          ← 缩略语表（表格形式）
│   ├── glossaries.tex        ← 术语表（表格形式）
│   └── nomenclature.tex      ← 符号表（表格形式）
├── chapters/                 ← 【主要编辑的部分】
│   ├── 01_introduction.tex        ← 第 1 章 引言
│   ├── 02_literature_review.tex   ← 第 2 章 文献综述
│   ├── 03_methodology.tex         ← 第 3 章 方法
│   ├── 04_results.tex             ← 第 4 章 结果
│   ├── 05_discussion.tex          ← 第 5 章 讨论
│   ├── 06_conclusion.tex          ← 第 6 章 结论
│   └── examples.tex               ← 示例章节（展示所有模板功能）
├── appendix/
│   └── additional_data.tex        ← 附录
├── bibliography/
│   └── refs.bib                    ← 参考文献数据库（BibTeX 格式）
└── figures/                        ← 图片文件夹（放 PNG/JPG/PDF）
    └── README.md
```

**关键文件说明**：

| 文件 | 你需要改吗？ |
|------|-------------|
| main.tex | ✅ 必须 — 填封面信息、调章节顺序 |
| chapters/*.tex | ✅ 必须 — 写正文 |
| frontmatter/abstract.tex | ✅ 必须 — 写摘要 |
| frontmatter/acronyms.tex 等 | ✅ 可选 — 有术语就填 |
| `bibliography/refs.bib` | ✅ 必须 — 加参考文献 |
| uoathesis.cls | ⚠️ 偶尔 — 改格式才动（字体/行距/页边距） |
| .latexmkrc | ❌ 不需要 |

> `dedication.tex` 是可选的。留空仍会生成空白致献页和目录条目；不需要时请删除 `main.tex` 里的 `\include{frontmatter/dedication}`。

> ⚠️ **必须使用 XeLaTeX 编译**：`uoathesis.cls` 使用 `fontspec` 调用系统字体，
> pdfLaTeX 不支持。VS Code 和 Overleaf 都请选择 **XeLaTeX**。

---

## 2. 第一步：填写封面信息

打开 `main.tex`，修改顶部的元数据字段（从 `\ThesisTitle` 到 `\ThesisYear`）：

```latex
\ThesisTitle{Your Thesis Title Here}              ← 论文题目（必填）
\ThesisSubtitle{Optional Subtitle}                ← 副标题（可选；留空即可）
\ThesisAuthor{Your Full Name}                     ← 姓名（必填）
\ThesisDegree{Master of Science}                  ← 学位名称（必填）
\ThesisSubject{Computer Science}                  ← 专业方向（必填）
\ThesisUniversity{The University of Auckland}     ← 大学（一般不改）
\ThesisYear{2026}                                 ← 完成年份（必填）
```

**封面自动生成的内容**：
> 论文题目 → 副标题（如填写）→ 作者姓名 → "A thesis submitted in partial fulfilment of the requirements for the degree of <Degree> in <Subject>, <University>, <Year>."

封面显示题目、副标题（如填写）、作者、学位/专业/大学和年份；不显示导师（`\ThesisSupervisor` 只存储，不打印）和校徽。

---

## 3. 第二步：写摘要

编辑 `frontmatter/abstract.tex`：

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

| 注意事项 | 说明 |
|---------|------|
| 字数限制 | UoA 要求 ≤ 350 词 |
| \chapter*{} | 带 * 表示不编号（摘要不需要 "Chapter 1"） |
| \addcontentsline | 把摘要加入目录；这行必须保留 |
| Keywords | 用 \textbf{} 加粗标签，逗号分隔关键词 |

---

## 4. 第三步：写正文章节

### 4.1 章节模板

每个章节是一个独立的 `.tex` 文件，按以下模板：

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

> `chapters/01_introduction.tex` 已经定义了 `\label{chap:introduction}`。如果把这段模板粘到该文件里，不要重复添加 label；新建文件时请用唯一的 key。

### 4.2 层级结构

| 命令 | 层级 | 编号格式 |
|------|------|---------|
| \chapter{} | 章 | Chapter 1, Chapter 2... |
| \section{} | 节 | 1.1, 1.2, 2.1... |
| \subsection{} | 子节 | 1.1.1, 1.1.2... |
| \subsubsection{} | 子子节 | 不编号、加粗（如需编号，加 \setcounter{secnumdepth}{3}） |

### 4.3 添加新章节

如果要加第 7 章：

1. 创建文件 `chapters/07_new_chapter.tex`
2. 在 `main.tex` 的 `\mainmatter` 区域加一行：
   ```latex
   \include{chapters/07_new_chapter}
   ```
3. 保存 → 自动编译

> 示例章节默认就是第 7 章。如果保留示例章，新增第 7 章前先注释掉 `\include{chapters/examples}`；否则新章节会变成第 8 章。

### 4.4 交叉引用章节

```latex
% 在章节标题处放标签
\chapter{Introduction}
\label{chap:introduction}

% 在别处引用
As discussed in Chapter~\ref{chap:introduction}, ...
The background is covered in Section~\ref{sec:background}.
```

~ 是不换行空格，防止 "Chapter" 和 "1" 分成两行。

---

## 5. 如何使用引用和参考文献

### 5.1 添加文献到数据库

编辑 `bibliography/refs.bib`，每条参考文献按 BibTeX 格式：

**期刊文章**：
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

**书籍**：
```bibtex
@book{goodfellow2016deep,
  author    = {Goodfellow, Ian and Bengio, Yoshua and Courville, Aaron},
  title     = {Deep Learning},
  publisher = {MIT Press},
  year      = {2016},
  address   = {Cambridge, MA}
}
```

**会议论文**：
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

**快速获取 .bib 条目**：Google Scholar → 搜文献 → 点 "Cite" → 点 "BibTeX" → 复制粘贴到 `refs.bib`。或者用 Zotero 批量导出

### 5.2 在正文中引用

```latex
% 括号引用 —— 最常用
According to recent studies \parencite{he2016deep}, ...

% 叙述性引用 —— 作者名作为句子主语
\textcite{goodfellow2016deep} provided a comprehensive overview ...

% 只写年份
The method was first proposed in \citeyear{vaswani2017attention}.

% 多篇一起引用
Several approaches have been proposed \parencite{he2016deep,vaswani2017attention}.
```

**编译后效果**：

| 命令 | 输出 |
|------|------|
| \parencite{he2016deep} | (He et al., 2016) |
| \textcite{goodfellow2016deep} | Goodfellow et al. (2016) |
| \citeyear{vaswani2017attention} | 2017 |
| \parencite{he2016deep,vaswani2017attention} | (He et al., 2016; Vaswani et al., 2017) |

> 上面的引用 key 只是示例。`bibliography/refs.bib` 里已有：`chen2023survey`、`example2024`、`examplebook2023`、`ietf2024`、`kim2023dissertation`、`liu2024cnn`、`moore2024documentation`、`patel2024optimisation`、`wang2024thesis`。可以先用这些测试 `\parencite`，再加入自己的条目。

### 5.3 编译引用

引用了新文献后保存即自动编译（Ctrl+S），或手动：

```text
Ctrl+Alt+B 使用当前配方；要切换配方，用命令面板 → LaTeX Workshop: Build with recipe。
```

> ⚠️ 编译链必须含 Biber，否则引用显示 (???)。Ctrl+S 会跑完整链。

---

## 6. 如何插入图片

### 6.1 基本单图

```latex
\begin{figure}[htbp]
  \centering
  \includegraphics[width=0.7\textwidth]{figures/experiment_setup.png}
  \caption{Experimental setup for the measurement.}
  \label{fig:setup}
\end{figure}
```

### 6.2 图片宽度选项

| 写法 | 效果 |
|------|------|
| width=0.5\textwidth | 宽 = 页面文字宽度的一半 |
| width=8cm | 固定 8cm 宽 |
| height=5cm | 固定 5cm 高（宽按比例） |
| width=0.5\textwidth,keepaspectratio | 宽 ≤ 50%，高自动保持比例 |
| scale=0.8 | 缩放到原图的 80% |

### 6.3 并排两张图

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

**效果**：两张图并排 (a) Before treatment (b) After treatment，共用一个图号（例如 Figure 7.2）。

### 6.4 浮动体位置控制

`[htbp]` 控制图片放在哪里：

| 字母 | 含义 |
|------|------|
| `h` | here — 尽量放在代码所在位置 |
| `t` | top — 页面顶部 |
| `b` | bottom — 页面底部 |
| `p` | page — 单独一页 |

推荐顺序：`[htbp]`（优先当前位置 → 顶部 → 底部 → 单独页）。
加 `!` 可强制：`[htbp!]`。

#### 防止图表漂移过远

图表偏离引用位置时，可以用下面三种方法：

| 方法 | 用法 | 适用场景 |
|------|------|---------|
| 加 `!` | `\begin{figure}[htbp!]` | 大多数情况，允许 LaTeX 微调但强力约束 |
| `\FloatBarrier` | 在段落间插一行 `\FloatBarrier` | 强制该位置之前的所有浮动体立即输出，不跨节 |
| `[H]` | `\begin{figure}[H]` | 精确固定；可能留下大片空白，慎用 |

先用 `[htbp!]`；需要时在节标题前加 `\FloatBarrier`；只有必须精确固定时才用 `[H]`。

```latex
% 示例：用 \FloatBarrier 锁定本章所有图表
\section{Results}
\label{sec:results}

\begin{figure}[htbp!]
  \centering
  \includegraphics[width=0.6\textwidth]{figures/result.png}
  \caption{Main experimental results.}
  \label{fig:result}
\end{figure}

\FloatBarrier  % 确保上图在此处之前输出，不漂移到下一节

\section{Discussion}
...
```

### 6.5 引用图片

```latex
As shown in Figure~\ref{fig:setup}, the apparatus consists of ...
Figure~\ref{fig:comparison} compares the two conditions.
See Figures~\ref{fig:before} and~\ref{fig:after} for details.
```

> ✅ 图片文件统一放 figures/ 文件夹，支持 PNG、JPG、PDF 格式。

---

## 7. 如何插入表格

### 7.1 标准三线表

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

**关键命令**：

| 命令 | 含义 |
|------|------|
| \toprule | 顶线（粗） |
| \midrule | 中间分隔线（细） |
| \bottomrule | 底线（粗） |
| \cmidrule{2-3} | 局部线（只画第 2–3 列下方） |
| \multicolumn{4}{@{}l@{}}{...} | 跨 4 列、左对齐、无列间距（表注释） |

### 7.2 带局部线的复杂表头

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

### 7.3 列对齐符号速查

```latex
\begin{tabular}{l c r p{3cm}}
  左对齐 & 居中 & 右对齐 & 固定3cm宽自动换行 \\
\end{tabular}
```

| 符号 | 含义 | 适用场景 |
|------|------|---------|
| l | 左对齐 | 文字标签、算法名 |
| c | 居中对齐 | 数值数据 |
| `r` | 右对齐 | 小数对齐 |
| p{3cm} | 固定宽度 + 自动换行 | 长文本 |
| @{} | 去掉列间距 | 表两侧贴边 |

### 7.4 表注释（Table Note）

在 `\end{tabular}` 之前用 `\multicolumn` 跨全列放注释：

```latex
\bottomrule
\multicolumn{4}{@{}l@{}}{\small\textit{Note.} Higher values indicate
                         better performance.}
\end{tabular}
```

### 7.5 引用表格

```latex
The results in Table~\ref{tab:performance} show that Method C
outperforms all other algorithms.
```

---

### 7.6 横排宽表

如果表格太宽，竖版页面放不下，可以放进 `landscape` 环境。PDF 中这一页会旋转 90 度。

```latex
\begin{landscape}
\begin{table}[H]
  \centering
  \caption{宽表示例。}
  \label{tab:wide}
  \begin{tabular}{@{}lcccc@{}}
    \toprule
    项目 & A & B & C & D \\
    \midrule
    数值 & 1 & 2 & 3 & 4 \\
    \bottomrule
  \end{tabular}
\end{table}
\end{landscape}
```



---

## 8. 如何使用伪代码 / 算法块

模板内置了 `algorithm2e` 包，支持标准伪代码写法。

### 8.1 基本算法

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

### 8.2 algorithm2e 常用命令

| 命令 | 含义 |
|------|------|
| \; | 结束块内的一行 |
| \For{条件}{块} | for 循环 |
| \While{条件}{块} | while 循环 |
| \If{条件}{块} | if 条件 |
| \eIf{条件}{真块}{假块} | if-else |
| \Return{值} | return 语句 |
| `\KwTo` | `to` 关键字（`1 \KwTo n` → "1 to n"） |
| \SetKwInput{KwXxx}{Label} | 自定义输入标签 |
| \tcp{注释} | 行内注释 |

---

## 9. 如何交叉引用

### 9.1 标签命名规范

```latex
\label{chap:introduction}     % 章节
\label{sec:background}        % 节
\label{fig:setup}             % 图
\label{tab:performance}       % 表
\label{eq:einstein}           % 公式
\label{alg:gradient_descent}  % 算法
\label{app:data}              % 附录
```

### 9.2 引用命令

下面的 key 和编号来自示例章节；请把 label 换成你自己文档里的。

```latex
Chapter~\ref{chap:introduction}       → Chapter 1
Section~\ref{sec:figures}             → Section 7.6
Figure~\ref{fig:apparatus}            → Figure 7.1
Table~\ref{tab:performance}           → Table 7.1
Equation~\ref{eq:mse}                 → Equation 7.1
Algorithm~\ref{alg:gradient_descent}  → Algorithm 1
Page~\pageref{chap:introduction}      → Page 1
```

**同时引用多个**：
```latex
Figures~\ref{fig:apparatus} and~\ref{fig:comparison}
Chapters~\ref{chap:introduction}--\ref{chap:methodology}
```

---

## 10. 列表

### 10.1 无序列表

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

**效果**：圆点 → 短横线 → 嵌套

### 10.2 有序列表（数字）

```latex
\begin{enumerate}
  \item Collect raw data from the sensors.
  \item Pre-process the data using standard normalisation.
  \item Train the model for 100 epochs.
  \item Evaluate on the held-out test set.
\end{enumerate}
```

### 10.3 带括号数字

```latex
\begin{enumerate}[label=\arabic*)]
  \item First step: prepare the dataset.
  \item Second step: configure the model hyperparameters.
  \item Third step: run the training procedure.
\end{enumerate}
```

**效果**：1) First step... / 2) Second step... / 3) Third step...

### 10.4 罗马数字

```latex
\begin{enumerate}[label=\roman*.]
  \item First criterion
  \item Second criterion
\end{enumerate}
```

| label 值 | 效果示例 |
|----------|---------|
| \arabic* | 1, 2, 3 |
| \arabic*) | 1), 2), 3) |
| \roman* | i, ii, iii |
| \Roman* | I, II, III |
| \alph* | a, b, c |
| (\alph*) | (a), (b), (c) |

---

## 11. 数学公式

### 11.1 行内公式

```latex
The well-known mass--energy equivalence is $E = mc^2$, where $m$ is
the rest mass and $c$ is the speed of light in vacuum.
```

### 11.2 独立公式（无编号）

```latex
\[
  F = G \frac{m_1 m_2}{r^2}
\]
```

### 11.3 带编号公式（可引用）

```latex
\begin{equation}
  \mathcal{L}(\theta) = \frac{1}{n} \sum_{i=1}^{n}
    \bigl( y_i - f(x_i; \theta) \bigr)^2
  \label{eq:mse}
\end{equation}
```

引用：Equation~\ref{eq:mse} → Equation 7.1（该 label 定义在示例章节 `chapters/examples.tex`）。

> `eq:mse` 已在示例章节中使用。若把这段代码粘到 `chapters/examples.tex`，请换一个 label，避免重复定义警告；自己的章节也用唯一 key。

### 11.4 多行对齐公式（align）

```latex
\begin{align}
  y &= \beta_0 + \beta_1 x_1 + \beta_2 x_2 + \varepsilon
     \label{eq:linear_model} \\
  \hat{\beta} &= (X^\top X)^{-1} X^\top y
     \label{eq:ols}
\end{align}
```

& 标记对齐点（通常放 = 前），每行自动编号。

### 11.5 分段函数（cases）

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

### 11.6 常用符号速查

| 代码 | 效果 | 代码 | 效果 |
|------|------|------|------|
| x^2 | x² | x_i | xᵢ |
| \alpha \beta \gamma | α β γ | \theta \lambda \mu | θ λ μ |
| \sum_{i=1}^{n} | Σⁿᵢ₌₁ | \prod_{i=1}^{n} | Πⁿᵢ₌₁ |
| \int_{0}^{\infty} | ∫₀∞ | \oint | ∮ |
| \frac{a}{b} | a/b | \sqrt{x} \sqrt[n]{x} | √x、ⁿ√x |
| \partial | ∂ | \nabla | ∇ |
| \times \cdot \circ | × · ∘ | \pm \mp | ± ∓ |
| \leq \geq \ll \gg | ≤ ≥ ≪ ≫ | \neq \approx \equiv | ≠ ≈ ≡ |
| \infty | ∞ | \emptyset | ∅ |
| \mathbb{R} | ℝ | \mathcal{L} | ℒ |
| \mathbf{x} | **x** | \boldsymbol{\theta} | ***θ*** |
| \top | ⊤ | \bot | ⊥ |

---

## 12. 长引文（UoA 专用格式）

语法：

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

**自动格式**：左缩进 10mm、单倍行距、无引号、字号略小。

---

## 13. 脚注

```latex
This claim is supported by multiple independent studies\footnote{See
  Smith (2020) and Jones (2021) for comprehensive reviews of the
  underlying methodology.}.
```

**效果**：正文出现上标，脚注在同页页底；每页重新编号（1, 2, 3…）。

---

## 14. 缩略语、术语表、符号表

三张表都是普通 LaTeX 表格，直接编辑对应的 `.tex` 文件。下面的表格行均为示例，请替换成自己的条目。

### 14.1 缩略语（Acronyms）

编辑 `frontmatter/acronyms.tex`：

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

正文中直接写全称或缩写即可，如 \textit{Artificial Intelligence (AI)}。

### 14.2 术语表（Glossary）

编辑 `frontmatter/glossaries.tex`：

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

### 14.3 符号表（Nomenclature）

编辑 `frontmatter/nomenclature.tex`：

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

### 14.4 表格格式说明

| 特性 | 说明 |
|------|------|
| `tabular*{\textwidth}` | 撑满页面文字宽度 |
| @{\extracolsep{\fill}} | 列间自动均匀分布空白 |
| \multicolumn{1}{l}{...} | 表头左对齐覆盖 |
| \multicolumn{1}{c}{...} | 表头居中覆盖 |
| p{0.72\textwidth} | 术语定义列自动换行 |

---

## 15. 编译指南

### 15.1 自动编译（推荐）

编译链：**XeLaTeX → Biber → XeLaTeX × 2**。

| 操作 | 方法 |
|------|------|
| 日常写作 | Ctrl+S 保存 |
| 手动触发 | Ctrl+Alt+B |
| 仅看排版（不更新引用） | 在 TeX 面板选 "xelatex x2"，再按 Ctrl+Alt+B |
| 查看 PDF | Ctrl+Alt+V |
| PDF 反向定位源码 | Ctrl+Click PDF 上的文字 |

> ⚠️ 如果看到 `MiKTeX could not find the script engine 'perl'`，说明 LaTeX Workshop 没读到项目里的 `.vscode/settings.json`。确认打开的文件夹，再选择 **`xelatex -> biber -> xelatex x2`**。
> 本地不需要 `latexmk` 或 Perl；Overleaf 在服务器端运行 `latexmk`。
> 清理缓存用 VS Code 命令 **LaTeX Workshop: Clean up auxiliary files**。

### 15.2 命令行编译

```bash
# 完整编译（XeLaTeX → Biber → XeLaTeX × 2）
xelatex -synctex=1 -interaction=nonstopmode -file-line-error main.tex
biber main
xelatex -synctex=1 -interaction=nonstopmode -file-line-error main.tex
xelatex -synctex=1 -interaction=nonstopmode -file-line-error main.tex
```

### 15.3 Overleaf 编译

上传整个仓库根目录到 Overleaf，在 **Menu → Compiler** 选择 **XeLaTeX**，点击 **Recompile**。`.latexmkrc` 为 latexmk 设了 XeLaTeX，但 Overleaf 的编译器菜单优先级更高。

### 15.4 编译时机速查

任何改动按 Ctrl+S 即可；只有改 `uoathesis.cls` 后才需要完整重编。

---

## 16. 格式自定义

大部分格式定义在 `uoathesis.cls` 中；构建配置在 `.vscode` 和 `.latexmkrc`。

| 想改什么 | 位置 | 改法 |
|---------|------|------|
| 正文字号 | 搜索 `[12pt]` | `[12pt]` → `[11pt]` |
| 字体 | 搜索 `\IfFontExistsTF` | 有 Times New Roman 就用，没有自动用 TeX Gyre Termes |
| 页边距 | 搜索 `left=25mm` | 修改 `left/right/top/bottom` 值 |
| 行距 | 搜索 `\onehalfspacing` | `\onehalfspacing` → `\doublespacing` |
| 图表标题格式 | 搜索 `{caption}` | `labelfont/justification/font` 参数 |
| 参考文献格式 | 搜索 `style=apa` | `style=apa` → `style=ieee` |
| 封面布局 | 搜索 `\renewcommand{\maketitle}` | `\vspace*{}` 调整间距 |
| 页码位置 | 搜索 `\fancyfoot[C]`（两处） | `C` → `L`（左）/ `R`（右） |

### 16.1 图表标题自定义

```latex
% 当前配置：标签粗体、quad 间隔、标题居中、小号字
\RequirePackage[labelfont=bf,labelsep=quad,justification=centering,font=small]{caption}

% 示例：标签正常字体 + 冒号分隔 + 标题左对齐
% \RequirePackage[labelfont=normalfont,labelsep=colon,justification=raggedright,font=small]{caption}
```

---

## 17. 常见问题

| 问题 | 原因 | 解决 |
|------|------|------|
| 引用显示 (???) | 没跑 Biber | Ctrl+S 保存触发完整编译 |
| 图片不显示 | 路径错误或图片不在 figures/ | 确认文件名和路径 |
| Illegal unit of measure | \\ 后紧跟 [ 被误解 | \\ 和 [ 间加 {} |
| 参考文献列表为空 | 正文无 \parencite{} 或 Biber 没跑 | 加引用 + Ctrl+S |
| 章节在目录中缺失 | .tex 文件不以 \chapter{} 开头 | 检查文件首行 |
| 编译报 font not found（Mac/Linux） | 两个字体都没有安装 | 安装 TeX Gyre Termes（Linux 用 `texlive-fonts-extra`，macOS 用 MacTeX），或把 \setmainfont 改成已安装的字体 |

---

## 18. 写作工作流建议

1. 填写 `main.tex` 顶部的元数据。
2. 在 `chapters/*.tex` 写章节和小节骨架。
3. 每次写一小节，按 Ctrl+S 编译。
4. 加引用、图表和术语，最后检查 PDF。
