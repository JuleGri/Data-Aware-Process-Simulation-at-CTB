@echo off
rem Builds the black copy (no revision colour) as submission\Thesis_Grigat_black.pdf
rem and copies the current blue build as submission\Thesis_Grigat_blue.pdf.
cd /d "%~dp0"
if not exist submission mkdir submission
xelatex -interaction=nonstopmode -jobname=Thesis_Grigat_black "\def\blackversion{}\input{dissertation}"
bibtex Thesis_Grigat_black
xelatex -interaction=nonstopmode -jobname=Thesis_Grigat_black "\def\blackversion{}\input{dissertation}"
xelatex -interaction=nonstopmode -jobname=Thesis_Grigat_black "\def\blackversion{}\input{dissertation}"
copy /y Thesis_Grigat_black.pdf submission\Thesis_Grigat_black.pdf
xelatex -interaction=nonstopmode dissertation.tex
bibtex dissertation
xelatex -interaction=nonstopmode dissertation.tex
xelatex -interaction=nonstopmode dissertation.tex
copy /y dissertation.pdf submission\Thesis_Grigat_blue.pdf
echo Done. See the folder submission.
