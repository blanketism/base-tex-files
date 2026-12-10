\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{blanketmanual}[2026/12/05 v1.0 Solutions manual class]

% Options

\DeclareOption{axler}{\def\blanket@theme{axlerstyle}}
\DeclareOption{dummit}{\def\blanket@theme{dummitstyle}}

\newif\ifblanket@nomacros
\DeclareOption{nomacros}{\blanket@nomacrostrue}
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{extarticle}}
\ProcessOptions\relax

\ifdefined\blanket@theme\else
  \ClassError{blanketmanual}{No theme specified}%
    {Use the 'axler' or 'dummit' class option.\MessageBreak
    Continuing with the axler theme.}%
  \def\blanket@theme{axlerstyle}%
\fi

% Packages

\LoadClass[9pt, twoside]{extarticle}
\linespread{1.15}
\lineskiplimit=-12pt
\RequirePackage{blanket-layout}
\RequirePackage{blanket-base}
\RequirePackage{blanket-fonts} % before blanket-math, whose macros use its font commands
\RequirePackage{blanket-palette}
\ifblanket@nomacros\else
  \RequirePackage{blanket-math}
\fi
\RequirePackage{blanket-exercises}
\RequirePackage{blanket-appendix}
\RequirePackage{blanket-lemma}
\RequirePackage{blanket-solutions}
\RequirePackage{\blanket@theme}

\endinput
