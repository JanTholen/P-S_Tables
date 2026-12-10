\NeedsTeXFormat{LaTeX2e}[2020/10/01]
\ProvidesClass{technicaltables}[2026/12/10 v0.1 Technical reference tables]
\newif\ifTTmono
\DeclareOption{monochrome}{\TTmonotrue}
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{article}}
\ProcessOptions\relax
\LoadClass[a4paper,10pt]{article}

\RequirePackage[T1]{fontenc}
\RequirePackage{lmodern}
\RequirePackage{microtype}
\RequirePackage{amsmath,amssymb,mathtools}
\RequirePackage[table]{xcolor}
\RequirePackage[margin=14mm,top=19mm,bottom=19mm,headheight=15pt,headsep=5mm,footskip=9mm]{geometry}
\RequirePackage{array,booktabs,tabularx,longtable,multirow}
\RequirePackage{siunitx}
\RequirePackage{tikz}
\usetikzlibrary{arrows.meta,calc,patterns,positioning}
\RequirePackage{pgfplots,pgfplotstable}
\pgfplotsset{compat=1.18}
\RequirePackage{pdflscape}
\RequirePackage{fancyhdr}
\RequirePackage{needspace}
\RequirePackage{graphicx}
\RequirePackage{etoolbox}
\RequirePackage[hidelinks]{hyperref}
\RequirePackage{bookmark}

\definecolor{TTaccent}{HTML}{244963}
\definecolor{TTlight}{HTML}{EAF0F4}
\definecolor{TTrule}{HTML}{A9B7C1}
\definecolor{TTload}{HTML}{A33B35}
\definecolor{TTdisp}{HTML}{23628B}
\definecolor{TTaxis}{HTML}{42664C}
\ifTTmono
  \colorlet{TTaccent}{black}
  \colorlet{TTlight}{black!6}
  \colorlet{TTrule}{black!35}
  \colorlet{TTload}{black}
  \colorlet{TTdisp}{black}
  \colorlet{TTaxis}{black}
\fi
\setlength{\parindent}{0pt}
\setlength{\parskip}{3pt}
\setlength{\tabcolsep}{5pt}
\renewcommand{\arraystretch}{1.25}
\setlength{\abovedisplayskip}{5pt plus 2pt minus 2pt}
\setlength{\belowdisplayskip}{5pt plus 2pt minus 2pt}
\sisetup{detect-all,group-digits=false,output-decimal-marker={.}}
\newcolumntype{L}{>{\raggedright\arraybackslash}X}
\newcolumntype{C}{>{\centering\arraybackslash}X}
\newcolumntype{R}{>{\raggedleft\arraybackslash}X}

% Document metadata; change these in the project configuration.
\newcommand{\TTtitle}{Technical Reference Tables}
\newcommand{\TTsubtitle}{}
\newcommand{\TTauthor}{}
\newcommand{\TTversion}{}
\newcommand{\TTtopic}{Overview}
\newcommand{\TTTableWord}{Table}
\newcommand{\TTSourceWord}{Source}
\newcommand{\TTNoteWord}{Note}
\newcommand{\TTRequirementsWord}{Requirements}
\newcommand{\TTParametersWord}{Parameters}
\newcommand{\TTTableTitle}[1]{\textsf{\bfseries\color{TTaccent}#1}}

\pagestyle{fancy}
\fancyhf{}
\fancyhead[L]{\small\sffamily\bfseries\TTtitle}
\fancyhead[R]{\small\sffamily\TTtopic}
\fancyfoot[L]{\footnotesize\sffamily\TTversion}
\fancyfoot[R]{\footnotesize\sffamily\thepage}
\renewcommand{\headrulewidth}{0.6pt}
\renewcommand{\footrulewidth}{0.3pt}
\newcommand{\TTcover}{%
  {\huge\sffamily\bfseries\color{TTaccent}\TTtitle\par}%
  {\large\sffamily\TTsubtitle\par}%
  {\small\TTauthor\quad\TTversion\par}%
  \vspace{3mm}\hrule\vspace{2mm}}
\newcommand{\TTsection}[1]{%
  \Needspace{5\baselineskip}%
  \renewcommand{\TTtopic}{#1}%
  \section{#1}}
% Dedicated counter for reference tables; no floating or reordered content.
\newcounter{TTtable}
\newcommand{\TTtable}[3][]{%
  \Needspace{5\baselineskip}%
  \refstepcounter{TTtable}\label{#2}%
  \addcontentsline{lot}{table}{\protect\numberline{\theTTtable}#3}%
  \par\smallskip
  \noindent\colorbox{TTlight}{\parbox{\dimexpr\linewidth-2\fboxsep\relax}{%
    \TTTableTitle{\TTTableWord~\theTTtable\quad #3}%
    \ifstrempty{#1}{}{\par{\footnotesize\TTSourceWord: #1}}}}%
  \par\nobreak\smallskip}
\newcommand{\TTref}[1]{\TTTableWord~\ref{#1}}
\newcommand{\TTsource}[1]{\par{\footnotesize\color{TTaccent}\TTSourceWord: #1}\par}
\newcommand{\TTblock}[2]{%
  \par\smallskip\noindent\textsf{\bfseries\color{TTaccent}#1}\par\nobreak
  #2\par}
\newcommand{\TTnote}[1]{\TTblock{\TTNoteWord}{\small #1}}
\newcommand{\TTrequirements}[1]{\TTblock{\TTRequirementsWord}{#1}}
\newcommand{\TTparameters}[1]{\TTblock{\TTParametersWord}{#1}}
\newcommand{\TTformula}[1]{\[\boxed{\displaystyle #1}\]}
% Side-by-side geometry and parameter blocks. Arguments are arbitrary LaTeX.
\newcommand{\TTgeometry}[2]{%
  \noindent\begin{minipage}[t]{.43\linewidth}\vspace{0pt}\centering #1\end{minipage}%
  \hfill\begin{minipage}[t]{.54\linewidth}\vspace{0pt}#2\end{minipage}\par}
% Compact row header. Use booktabs horizontal rules in tables.
\newcommand{\TTth}[1]{\textsf{\bfseries #1}}
\newcommand{\TTrowshade}{\rowcolor{TTlight}}
% Native CSV rendering, with optional pgfplotstable keys.
\newcommand{\TTcsv}[2][]{%
  \begingroup\small
  \pgfplotstabletypeset[
    col sep=comma,
    string type,
    every head row/.style={before row=\toprule,after row=\midrule},
    every last row/.style={after row=\bottomrule},
    #1]{#2}%
  \endgroup}
% TikZ styles distinguish geometry, load, displacement and axis even in B/W.
\tikzset{
  tt geometry/.style={draw=black,line width=.85pt},
  tt body/.style={tt geometry,fill=black!7},
  tt axis/.style={draw=TTaxis,dash pattern=on 4pt off 2pt,-{Stealth[length=2mm]}},
  tt centerline/.style={draw=black!65,dash pattern=on 4pt off 2pt},
  tt load/.style={draw=TTload,line width=1pt,-{Stealth[length=2.5mm]}},
  tt displacement/.style={draw=TTdisp,dashed,line width=.85pt,-{Stealth[length=2mm]}},
  tt dimension/.style={draw=black!75,{Stealth[length=1.5mm]}-{Stealth[length=1.5mm]},thin},
  tt support/.style={draw=black,line width=.65pt},
  tt label/.style={font=\small,inner sep=2pt},
  tt extension/.style={draw=black!55,thin}
}
\pgfplotsset{tt plot/.style={width=\linewidth,height=47mm,
  axis lines=left,grid=major,grid style={black!12},
  tick label style={font=\small},label style={font=\small},
  legend style={font=\small,draw=none},no markers}}
\endinput
