#!/bin/bash

# arXiv submission script for paper template
# This script creates a tar file suitable for arXiv submission

# First compile the paper to generate the .bbl file
echo "Compiling paper to generate bibliography..."
make clean
make

# Check if compilation was successful
if [ ! -f "paper.pdf" ]; then
    echo "Error: Paper compilation failed. Please fix any LaTeX errors first."
    exit 1
fi

echo "Creating arXiv submission tar file..."

# Create tar file with essential files
# Include paper.tex, generated .bbl file, style files, and all figures
tar -cf paper_arxiv.tar \
    paper.tex \
    paper.bbl \
    orcidlink.sty \
    figures/*.pdf \
    figures/*.png \
    figures/*.jpg \
    figures/*.eps \
    2>/dev/null

# Note: We redirect stderr to /dev/null to suppress warnings about files that don't exist

echo "Created paper_arxiv.tar for arXiv submission"
echo ""
echo "Before uploading to arXiv:"
echo "1. Verify all figures are referenced correctly in paper.tex"
echo "2. Ensure all figures are in PDF format (arXiv prefers PDF)"
echo "3. Check that the .bbl file contains all your references"
echo "4. Review the arXiv submission guidelines"
echo ""
echo "You can extract and review the contents with:"
echo "  tar -tf paper_arxiv.tar"