\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{blanketmanual}[2026/12/11 v1.1 Solutions manual class]

% Options

\newif\ifblanket@nomacros
\DeclareKeys[blanketmanual]{
  axler .code = \def\blanket@theme{axlerstyle},
  dummit .code = \def\blanket@theme{dummitstyle},
  folland .code = \def\blanket@theme{follandstyle},
  nomacros .code = \blanket@nomacrostrue,
  palette .store = \blanket@palette, % read by blanket-palette
  unknown .code = \PassOptionsToClass{\CurrentOption}{extarticle},
}
\ProcessKeyOptions[blanketmanual]

\ifdefined\blanket@theme\else
  \ClassError{blanketmanual}{No theme specified}%
    {Use the `axler', `dummit' or `folland' class option.\MessageBreak
    Continuing with the axler theme.}%
  \def\blanket@theme{axlerstyle}%
\fi

% Packages

\LoadClass[9pt, twoside]{extarticle}
\linespread{1.15}
\lineskiplimit=-4pt
\RequirePackage{blanket-layout}
\RequirePackage{blanket-base}
\RequirePackage{blanket-fonts} % before the math macros, which use its font commands
\RequirePackage{blanket-palette}
\ifblanket@nomacros\else
  \RequirePackage{blanket-math-general}
  \RequirePackage{blanket-math-font}
\fi
\RequirePackage{blanket-exercises}
\RequirePackage{blanket-appendix}
\RequirePackage{blanket-lemma}
\RequirePackage{blanket-solutions}

% For the theme: \blanket@subjects{algebra,linear} loads blanket-math-<subject>.
\newcommand{\blanket@subjects}[1]{%
  \ifblanket@nomacros\else
    \@for\blanket@subject:=#1\do{\RequirePackage{blanket-math-\blanket@subject}}%
  \fi
}
\RequirePackage{\blanket@theme}

\endinput
