# Figures

[中文版](README_CN.md)

Put figure files here (PNG/JPG/PDF); export vector figures as PDF.

`UoA_logo.png` is used only by the demo chapter; the title page has no logo.

In `main.tex` or a chapter file, include them with a path relative to the project root:

```latex
\begin{figure}[htbp]
  \centering
  \includegraphics[width=0.8\textwidth]{figures/your-figure.pdf}
  \caption{Your caption.}
  \label{fig:your-label}
\end{figure}
```

Use `\ref{fig:your-label}` in the text.
