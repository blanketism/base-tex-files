\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{mynotes}[2026/12/05 v1.0 Notes class]

% Options

\DeclareOption*{\PassOptionsToClass{\CurrentOption}{extarticle}}
\ProcessOptions\relax

% Page Settings

\LoadClass[10pt, twoside]{extarticle}
\RequirePackage{blanket-layout}

% Loadings (fonts before the math macros)

\RequirePackage{blanket-base}
\RequirePackage{notomath}
\RequirePackage[T1]{fontenc}
\RequirePackage{blanket-math}

\RequirePackage[nameinlink]{cleveref}
\RequirePackage{blanket-notes}

\endinput
