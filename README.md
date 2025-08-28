# arXiv Paper Template

[![Latest build](https://img.shields.io/badge/PDF-latest-orange.svg?style=flat)](../pdflatex/paper.pdf)

A ready-to-fork LaTeX template for academic papers with automatic PDF compilation via GitHub Actions.

## Features

- **Pre-configured LaTeX setup**: Uses RevTeX 4-1 document class (APS/PRD style)
- **Automatic PDF compilation**: GitHub Actions workflow builds PDF on every push
- **Comprehensive package set**: Includes common packages for mathematics, figures, and formatting
- **Clean structure**: Well-organized sections with placeholder content
- **arXiv-ready**: Includes necessary arXiv formatting and submission helpers

## Quick Start

### 1. Fork this repository
Click the "Fork" button to create your own copy of this template.

### 2. Customize your paper
Edit the key files:

#### `paper.tex` - Main paper file
- Replace `\newcommand{\TITLE}{Your Paper Title Here}` with your title
- Update author information in the author section
- Replace placeholder abstract with your abstract
- Fill in the content sections (Introduction, Methodology, Results, Conclusion)

#### `References.bib` - Bibliography
- Add your references in BibTeX format
- Update citations in the paper text

### 3. Add your figures
- Place figures in the `figures/` directory
- Update the figure references in `paper.tex`
- Supported formats: PDF, PNG, JPG, EPS

### 4. Automatic PDF compilation
The repository includes a GitHub Actions workflow that:
- Automatically compiles your paper to PDF when you push changes
- Creates a separate `pdflatex` branch with the compiled PDF
- Makes the PDF available as a download artifact

## Repository Structure

```
paper-template/
├── .github/workflows/
│   └── build-pdf.yml          # GitHub Actions workflow
├── figures/                   # Directory for your figures
│   ├── example_figure.pdf     # Example figure (remove this)
│   └── ...                   # Add your figures here
├── paper.tex                 # Main LaTeX document
├── References.bib            # Bibliography file
├── orcidlink.sty            # ORCID linking style file
├── Makefile                 # Build configuration
├── arxiv_tar_command.sh     # arXiv submission helper
└── README.md               # This file
```

## Usage Instructions

### Local compilation
If you have LaTeX installed locally:
```bash
make              # Compile the PDF
make clean        # Clean auxiliary files
```

### Customization Guide

#### 1. Document Class and Packages
The template uses RevTeX 4-1 by default. To change:
```latex
\documentclass[aps,prd,amsmath,floats,floatfix, twocolumn,
superscriptaddress,nofootinbib,showpacs,longbibliography]{revtex4-1}
```

Common alternatives:
- `{article}` for basic article format
- `{revtex4-2}` for newer RevTeX version
- Add journal-specific options as needed

#### 2. Author and Affiliation Setup
```latex
% Define your affiliations
\newcommand{\AffiliationOne}{\affiliation{Your Department, Your University, City, Country}}
\newcommand{\AffiliationTwo}{\affiliation{Second Institution}}

% Add your authors
\author{First Author\,\orcidlink{0000-0000-0000-0000}} 
\email{first@university.edu} \AffiliationOne
\author{Second Author} \AffiliationTwo
```

#### 3. Adding Figures
```latex
\begin{figure}[htbp]
    \centering
    \includegraphics[width=0.5\textwidth]{figures/your_figure.pdf}
    \caption{Your figure caption here.}
    \label{fig:your_label}
\end{figure}
```

#### 4. Mathematical Content
The template includes common math packages and custom commands:
- `\usepackage{amsmath, amssymb}` for math symbols
- `\usepackage{bm}` for bold math
- Custom commands defined in the preamble (modify as needed)

#### 5. References and Citations
Add references to `References.bib`:
```bibtex
@article{AuthorYear,
    title={Paper Title},
    author={Author Name},
    journal={Journal Name},
    volume={1},
    pages={1--10},
    year={2024}
}
```

Cite in text:
```latex
This is discussed in Ref.~\cite{AuthorYear}.
```

### arXiv Submission

1. **Use the included script**: `./arxiv_tar_command.sh` creates a properly formatted tar file
2. **Check arXiv requirements**: Ensure all figures are in PDF format and paths are correct
3. **Upload**: Submit the generated tar file to arXiv

### GitHub Actions Workflow

The workflow automatically:
1. Installs LaTeX environment
2. Compiles your paper using the Makefile
3. Creates a PDF artifact for download
4. Pushes the PDF to a separate `pdflatex` branch

To access the compiled PDF:
- Check the **Actions** tab for download links
- Or switch to the `pdflatex` branch to view the PDF directly

## Common Issues and Solutions

### LaTeX Compilation Errors
- **Missing packages**: The workflow includes most common packages, but you may need to add specific ones
- **Figure paths**: Ensure figure paths in `paper.tex` match actual file locations
- **Bibliography errors**: Check that all cited references are in `References.bib`

### GitHub Actions Issues
- **Workflow permissions**: Ensure repository has Actions enabled
- **Branch protection**: The workflow needs permission to create the `pdflatex` branch

### arXiv Submission Issues
- **Figure format**: arXiv prefers PDF figures over PNG/JPG
- **File paths**: Use relative paths for figures and includes
- **Package compatibility**: Some packages may not be available on arXiv

## Contributing

Feel free to submit issues or pull requests to improve this template!

## License

This template is provided as-is for academic use. Please check individual package licenses for specific usage terms.

---

**Happy writing!** 🎓

For questions or issues, please check the repository's Issues section.