\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{mynotes}

% Options
\newif\if@notesdraft
\@notesdraftfalse

\DeclareOption{draft}{%
    \@notesdrafttrue
    \PassOptionsToClass{draft}{extarticle}%
}
\ProcessOptions\relax

% Page Settings

\LoadClass[10pt, twoside]{extarticle}
\raggedbottom
\RequirePackage[margin = 1in]{geometry}

\RequirePackage{fancyhdr}
\pagestyle{fancy}
\fancyhf{}
\fancyhead[RE]{\rightmark}
\fancyhead[RO]{\leftmark}
\fancyfoot[C]{\thepage}

% Loadings

\RequirePackage{base}
\RequirePackage{notomath}
\RequirePackage[T1]{fontenc}

\pagecolor[HTML]{FFFDF7}

\RequirePackage[nameinlink]{cleveref}
\RequirePackage{blanket-notes}

% Spacing Settings
\nointerlineskip
% Table of Contents Settings
\renewcommand{\@pnumwidth}{2.7em}
\renewcommand{\@tocrmarg}{3.7em}

% General Spacing Settings
\setlength{\parindent}{1.5em}
\setlength{\jot}{0.25ex}

% Page Header Settings
\setlength{\headheight}{15pt}
\addtolength{\topmargin}{-3.0pt}

% Draft Mode
\if@notesdraft
    \nofiles
    \tcbstartdraftmode
\fi