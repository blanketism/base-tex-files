\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{blanketmanual}

% Options

\newif\if@blanketdraft
\@blanketdraftfalse

\DeclareOption{axler}{\def\manual@theme{axlerstyle}}
\DeclareOption{dummit}{\def\manual@theme{dummitstyle}}
\DeclareOption{draft}{%
    \@blanketdrafttrue
    \PassOptionsToClass{draft}{extarticle}%
}
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{extarticle}}
\ProcessOptions\relax

\ifdefined\manual@theme\else
    \ClassError{blanketmanual}{No theme specified}%
        {Use the 'axler' or 'dummit' class option.\MessageBreak
        Continuing with the axler theme.}%
    \def\manual@theme{axlerstyle}%
\fi

% Page Settings

\LoadClass[9pt, twoside]{extarticle}
\RequirePackage{blanket-layout}

% Loadings

\RequirePackage{blanket-base}
\RequirePackage{sharedstyles}
\RequirePackage{blanket-exercises}
\RequirePackage{blanket-solutions}
\RequirePackage{\manual@theme}

% Draft Mode

\if@blanketdraft
    \nofiles
    \tcbstartdraftmode
\fi

\endinput
