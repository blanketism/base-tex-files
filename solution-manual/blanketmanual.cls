\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{blanketmanual}[2026/12/05 v1.0 Solutions manual class]

% Options

\DeclareOption{axler}{\def\blanket@theme{axlerstyle}}
\DeclareOption{dummit}{\def\blanket@theme{dummitstyle}}
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{extarticle}}
\ProcessOptions\relax

\ifdefined\blanket@theme\else
    \ClassError{blanketmanual}{No theme specified}%
        {Use the 'axler' or 'dummit' class option.\MessageBreak
        Continuing with the axler theme.}%
    \def\blanket@theme{axlerstyle}%
\fi

% Page Settings

\LoadClass[9pt, twoside]{extarticle}
\RequirePackage{blanket-layout}

% Loadings (fonts before the math macros)

\RequirePackage{blanket-base}
\RequirePackage{sharedstyles}
\RequirePackage{blanket-math}
\RequirePackage{blanket-exercises}
\RequirePackage{blanket-appendix}
\RequirePackage{blanket-lemma}
\RequirePackage{blanket-solutions}
\RequirePackage{\blanket@theme}

\endinput
