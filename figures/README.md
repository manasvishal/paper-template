# Figures Directory

Place your paper figures in this directory.

## Supported Formats
- **PDF** (preferred for arXiv submission)
- PNG
- JPG/JPEG
- EPS

## Usage

1. Add your figure files to this directory
2. Reference them in `paper.tex` using:
   ```latex
   \begin{figure}[htbp]
       \centering
       \includegraphics[width=0.5\textwidth]{figures/your_figure.pdf}
       \caption{Your figure caption here.}
       \label{fig:your_label}
   \end{figure}
   ```

## arXiv Guidelines
- Use PDF format when possible for best compatibility
- Ensure figure files are not too large (< 10MB each)
- Use descriptive filenames
- Avoid spaces and special characters in filenames

## Example Figure Organization
```
figures/
├── figure1_schematic.pdf
├── figure2_results.pdf
├── figure3_comparison.pdf
└── supplementary_figure_s1.pdf
```