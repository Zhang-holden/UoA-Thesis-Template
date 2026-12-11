# 图片文件夹

[English](README.md)

把图片文件放在这里（PNG、JPG、PDF）。矢量图请导出为 PDF。

在 `main.tex` 或章节文件里，用相对于项目根目录的路径插入：

```latex
\begin{figure}[htbp]
  \centering
  \includegraphics[width=0.8\textwidth]{figures/your-figure.pdf}
  \caption{图表标题。}
  \label{fig:your-label}
\end{figure}
```

正文里用 `\ref{fig:your-label}` 引用。
