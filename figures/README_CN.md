# 图片文件夹

[English](README.md)

放图片文件（PNG/JPG/PDF）；矢量图请导出 PDF。

`UoA_logo.png` 只在示例章节中使用；封面不放校徽。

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
