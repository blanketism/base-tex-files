\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{mynotes}

% Options

\newif\if@notesdraft
\@notesdraftfalse

\DeclareOption{draft}{%
    \@notesdrafttrue
    \PassOptionsToClass{draft}{extarticle}%
}
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{extarticle}}
\ProcessOptions\relax

% Page Settings

\LoadClass[10pt, twoside]{extarticle}
\RequirePackage{blanket-layout}

% Loadings

\RequirePackage{blanket-base}
\RequirePackage{notomath}
\RequirePackage[T1]{fontenc}

\pagecolor[HTML]{FFFDF7}

\RequirePackage[nameinlink]{cleveref}
\RequirePackage{blanket-notes}

% Draft Mode

\if@notesdraft
    \nofiles
    \tcbstartdraftmode
\fi

\endinput
