# Template Setup Guide

This file contains detailed setup instructions for customizing your paper template.

## Quick Customization Checklist

### 1. Essential Changes
- [ ] Update `paper.tex`: Change title in `\newcommand{\TITLE}{Your Paper Title Here}`
- [ ] Update authors and affiliations 
- [ ] Replace abstract placeholder text
- [ ] Update content in all sections (Introduction, Methodology, Results, Conclusion)

### 2. Files to Customize
- [ ] `paper.tex` - Main paper content
- [ ] `References.bib` - Add your references
- [ ] `figures/` - Add your figure files
- [ ] `README.md` - Update project-specific information (optional)

### 3. Optional Customizations
- [ ] Modify document class or options if needed
- [ ] Add custom LaTeX packages or commands
- [ ] Update Makefile if you need special compilation steps
- [ ] Customize GitHub Actions workflow if needed

## Step-by-Step Setup

### Setting up Title and Authors

1. **Title**: Replace in line ~109 of `paper.tex`:
   ```latex
   \newcommand{\TITLE}{Your Actual Paper Title}
   ```

2. **Affiliations**: Update around lines 104-106:
   ```latex
   \newcommand{\AffiliationOne}{\affiliation{Your Department, Your University, City, Country}}
   \newcommand{\AffiliationTwo}{\affiliation{Second Institution}}
   ```

3. **Authors**: Update around lines 121-122:
   ```latex
   \author{Your Name} \email{your.email@university.edu} \AffiliationOne
   \author{Second Author} \AffiliationTwo
   ```

### Content Sections

Replace the following placeholder content:

1. **Abstract** (lines 126-128): Replace with your actual abstract
2. **Introduction** (lines 137+): Replace `\lipsum[1-2]` and placeholder text
3. **Methodology** (lines 162+): Replace `\lipsum[3-4]` and placeholder text  
4. **Results** (lines 178+): Replace `\lipsum[5-6]` and placeholder text
5. **Conclusion** (lines 198+): Replace `\lipsum[7]` and placeholder text

### Adding Figures

1. Place figure files in `figures/` directory
2. Update figure includes in paper.tex:
   ```latex
   \includegraphics[width=0.5\textwidth]{figures/your_figure.pdf}
   ```
3. Update figure captions and labels

### Bibliography

Add your references to `References.bib` and cite them in the text using `\cite{reference_key}`.

## Advanced Customization

### Document Class Options

The template uses RevTeX 4-1 with APS/PRD styling. Common modifications:

```latex
% For different journal styles:
\documentclass[aps,prl,...]{revtex4-1}  % Physical Review Letters
\documentclass[aip,apl,...]{revtex4-1}  % AIP journals

% For single column:
\documentclass[aps,prd,amsmath,onecolumn,...]{revtex4-1}

% For different bibliography style:
\documentclass[aps,prd,amsmath,shortbibliography,...]{revtex4-1}
```

### Adding Custom Packages

Add new packages after line 45:
```latex
\usepackage{your-package}
```

### Custom Commands and Macros

Add custom commands around lines 56-83 where other commands are defined.

## GitHub Actions Configuration

The workflow in `.github/workflows/build-pdf.yml` automatically:
- Compiles PDF on every push to main
- Creates artifacts for download
- Pushes PDF to `pdflatex` branch

To modify the compilation process, edit the workflow file.

## arXiv Submission

Use the included `arxiv_tar_command.sh` script to create a submission-ready tar file:

```bash
./arxiv_tar_command.sh
```

This creates a tar file with all necessary files for arXiv submission.

## Troubleshooting

### Common LaTeX Errors
- **Missing figures**: Check file paths and ensure figures exist
- **Missing references**: Ensure references are in `References.bib` and properly cited
- **Package conflicts**: Check package compatibility

### GitHub Actions Issues
- **Permission errors**: Ensure Actions are enabled in repository settings
- **Build failures**: Check the Actions log for specific error messages

---

**Next Steps**: Once you've customized the template, delete this file and commit your changes!