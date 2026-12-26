% !TEX program = xelatex
% novel-short.cls — 文学期刊风短篇小说排版文档类
% Copyright (c) 2026 Yana (QTH1225). All Rights Reserved.

\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{novel-short}[2026/12/26 v1.0 MyNovels Short Story Typesetting Class]

% ======================================================================
% 1. 选项定义（开本 / 配色）
% ======================================================================
\newif\ifshort@screen
\newif\ifshort@thirtytwo
\newif\ifshort@cinnabar
\newif\ifshort@forest
\newif\ifshort@mono

\short@screenfalse
\short@thirtytwofalse
\short@cinnabarfalse
\short@forestfalse
\short@monofalse

\DeclareOption{a5}{\short@screenfalse\short@thirtytwofalse}
\DeclareOption{32mo}{\short@screenfalse\short@thirtytwotrue}
\DeclareOption{screen}{\short@screentrue\short@thirtytwofalse}

\DeclareOption{slate}{\short@cinnabarfalse\short@forestfalse\short@monofalse}
\DeclareOption{cinnabar}{\short@cinnabartrue\short@forestfalse\short@monofalse}
\DeclareOption{forest}{\short@cinnabarfalse\short@foresttrue\short@monofalse}
\DeclareOption{mono}{\short@cinnabarfalse\short@forestfalse\short@monotrue}

\DeclareOption*{\PassOptionsToClass{\CurrentOption}{ctexart}}
\ProcessOptions\relax

\LoadClass[UTF8, fontset=none, scheme=plain, zihao=false, 10pt, oneside]{ctexart}

% ======================================================================
% 2. 基础宏包
% ======================================================================
\RequirePackage{geometry}
\RequirePackage{xcolor}
\RequirePackage{tikz}
\RequirePackage[most]{tcolorbox}
\RequirePackage{fancyhdr}
\RequirePackage{needspace}
\RequirePackage{etoolbox}
\RequirePackage[bottom,hang,perpage]{footmisc}
\RequirePackage{enumitem}
\RequirePackage[colorlinks=true]{hyperref}

% ======================================================================
% 3. 版心与页边距（杂志单篇紧凑通透比例，无空白偶数页）
% ======================================================================
\ifshort@screen
  \geometry{
    paperwidth=148mm,
    paperheight=210mm,
    left=17mm,
    right=17mm,
    top=19mm,
    bottom=20mm,
    headheight=21pt,
    headsep=6.5mm,
    footskip=9.5mm
  }
\else\ifshort@thirtytwo
  \geometry{
    paperwidth=145mm,
    paperheight=210mm,
    left=18mm,
    right=18mm,
    top=20mm,
    bottom=21mm,
    headheight=21pt,
    headsep=6.5mm,
    footskip=9.5mm
  }
\else
  % 默认 A5（148mm × 210mm），单面文学刊物阅读体验
  \geometry{
    paperwidth=148mm,
    paperheight=210mm,
    left=20mm,
    right=20mm,
    top=21mm,
    bottom=22mm,
    headheight=21pt,
    headsep=7mm,
    footskip=10mm
  }
\fi\fi

% ======================================================================
% 4. 字体配置
% ======================================================================
\xeCJKsetup{
  PunctStyle = kaiming,
  CJKecglue  = {\hskip 0.14em plus 0.08em minus 0.04em}
}

\IfFontExistsTF{Noto Serif CJK SC}{%
  \setmainfont{Noto Serif CJK SC}[AutoFakeSlant]
}{\IfFontExistsTF{Libertinus Serif}{%
  \setmainfont{Libertinus Serif}[Ligatures=TeX, Numbers={Lining, Proportional}]
}{\IfFontExistsTF{TeX Gyre Pagella}{%
  \setmainfont{TeX Gyre Pagella}[Ligatures=TeX]
}{}}}

\IfFontExistsTF{Libertinus Sans}{%
  \setsansfont{Libertinus Sans}[Scale=MatchLowercase]
}{}

\IfFontExistsTF{Libertinus Mono}{%
  \setmonofont{Libertinus Mono}[Scale=0.88]
}{}

% 引文 / 副标题 / 导语：同族细衬线（SIL OFL 1.1 / GPL，气质统一且可商用出版）
\IfFontExistsTF{Source Han Serif CN Light}{%
  \def\short@kaifontname{Source Han Serif CN Light}%
  \newCJKfontfamily\kaiti{Source Han Serif CN Light}[BoldFont=Source Han Serif CN Medium, AutoFakeBold=false]
}{\IfFontExistsTF{Noto Serif CJK SC Light}{%
  \def\short@kaifontname{Noto Serif CJK SC Light}%
  \newCJKfontfamily\kaiti{Noto Serif CJK SC Light}[BoldFont=Noto Serif CJK SC Medium, AutoFakeBold=false]
}{\IfFontExistsTF{Noto Serif SC}{%
  \def\short@kaifontname{Noto Serif SC}%
  \newCJKfontfamily\kaiti{Noto Serif SC}
}{%
  \def\short@kaifontname{FandolSong}%
  \newCJKfontfamily\kaiti{FandolSong}
}}}

% 开源衬线正文（SIL OFL 1.1 / GPL）
\IfFontExistsTF{Source Han Serif CN}{%
  \setCJKmainfont{Source Han Serif CN}[
    ItalicFont   = \short@kaifontname,
    AutoFakeBold = false
  ]
  \newCJKfontfamily\shorttitlefont{Source Han Serif CN SemiBold}[
    BoldFont = SourceHanSerifCN-Bold.otf
  ]
}{\IfFontExistsTF{Noto Serif CJK SC}{%
  \setCJKmainfont{Noto Serif CJK SC}[
    ItalicFont   = \short@kaifontname,
    AutoFakeBold = false
  ]
  \newCJKfontfamily\shorttitlefont{Noto Serif CJK SC SemiBold}[
    BoldFont = Noto Serif CJK SC Bold
  ]
}{\IfFontExistsTF{Noto Serif SC}{%
  \setCJKmainfont{Noto Serif SC}[ItalicFont=\short@kaifontname, AutoFakeBold=false]
  \newCJKfontfamily\shorttitlefont{Noto Serif SC}
}{%
  \setCJKmainfont{FandolSong}[BoldFont=FandolSong Bold, ItalicFont=FandolSong]
  \newCJKfontfamily\shorttitlefont{FandolSong Bold}
}}}

% 开源无衬线（备用，SIL OFL 1.1 / GPL）
\IfFontExistsTF{Source Han Sans CN}{%
  \setCJKsansfont{Source Han Sans CN}[BoldFont=Source Han Sans CN Medium]
  \newCJKfontfamily\shortsans{Source Han Sans CN}[BoldFont=Source Han Sans CN Medium]
  \setCJKmonofont{Source Han Sans CN}
}{\IfFontExistsTF{Noto Sans CJK SC}{%
  \setCJKsansfont{Noto Sans CJK SC}[BoldFont=Noto Sans CJK SC Medium]
  \newCJKfontfamily\shortsans{Noto Sans CJK SC}[BoldFont=Noto Sans CJK SC Medium]
  \setCJKmonofont{Noto Sans CJK SC}
}{\IfFontExistsTF{Noto Sans SC}{%
  \setCJKsansfont{Noto Sans SC}
  \newCJKfontfamily\shortsans{Noto Sans SC}
  \setCJKmonofont{Noto Sans SC}
}{%
  \setCJKsansfont{FandolHei}
  \newCJKfontfamily\shortsans{FandolHei}
  \setCJKmonofont{FandolFang}
}}}
\providecommand{\kaishu}{\kaiti}
\providecommand{\heiti}{\shortsans}

% 正文字号与舒展行距
\linespread{1.36}
\setlength{\parindent}{2em}
\setlength{\parskip}{0pt}
\renewcommand{\normalsize}{%
  \@setfontsize\normalsize{9.7pt}{12pt}%
  \abovedisplayskip 8pt plus 2pt minus 4pt
  \belowdisplayskip \abovedisplayskip
}
\normalsize

\clubpenalty=10000
\widowpenalty=10000
\displaywidowpenalty=10000
\raggedbottom

% ======================================================================
% 5. 色彩系统（默认青灰黛蓝）
% ======================================================================
\definecolor{shortink}{HTML}{1E2022}
\definecolor{shortmuted}{HTML}{686E74}
\definecolor{shortrule}{HTML}{CBD1D6}
\definecolor{shortcard}{HTML}{F3F5F7}
\definecolor{shortlink}{HTML}{1D4ED8}

\ifshort@mono
  \definecolor{shortaccent}{HTML}{2B2B2B}
  \definecolor{shorttint}{HTML}{F2F2F2}
\else\ifshort@cinnabar
  \definecolor{shortaccent}{HTML}{8C2D25}
  \definecolor{shorttint}{HTML}{F7F1EE}
\else\ifshort@forest
  \definecolor{shortaccent}{HTML}{2C4A3E}
  \definecolor{shorttint}{HTML}{F0F4F2}
\else
  % 默认：青灰黛蓝
  \definecolor{shortaccent}{HTML}{3B5163}
  \definecolor{shorttint}{HTML}{F2F5F8}
\fi\fi\fi

\AtBeginDocument{\color{shortink}}

% ======================================================================
% 6. 元数据命令
% ======================================================================
\def\@shorttitle{未命名短篇}
\def\@shortsubtitle{}
\def\@shortauthor{匿名}
\def\@shortseries{MYNOVELS · 短篇小说}
\def\@shortmeta{2026 年 12 月}
\def\@shortlead{}
\def\@shortfinished{}
\def\@shortyear{2026}

\newcommand{\shorttitle}[1]{\def\@shorttitle{#1}}
\newcommand{\shortsubtitle}[1]{\def\@shortsubtitle{#1}}
\newcommand{\shortauthor}[1]{\def\@shortauthor{#1}}
\newcommand{\shortseries}[1]{\def\@shortseries{#1}}
\newcommand{\shortmeta}[1]{\def\@shortmeta{#1}}
\newcommand{\shortlead}[1]{\def\@shortlead{#1}}
\newcommand{\shortfinished}[1]{\def\@shortfinished{#1}}
\newcommand{\shortyear}[1]{\def\@shortyear{#1}}

\AtBeginDocument{%
  \urlstyle{rm}%
  \hypersetup{
    linkcolor  = shortlink,
    urlcolor   = shortlink,
    citecolor  = shortlink,
    pdfauthor  = {\@shortauthor},
    pdftitle   = {\@shorttitle}
  }%
}

% ======================================================================
% 7. 页眉与页脚
% ======================================================================
\fancypagestyle{shortmain}{%
  \fancyhf{}%
  \fancyhead[L]{{\rmfamily\fontsize{8.5pt}{10pt}\selectfont\color{shortink!78}\@shorttitle}}%
  \fancyhead[R]{{\rmfamily\fontsize{8.5pt}{10pt}\selectfont\color{shortink!78}\@shortauthor}}%
  \fancyfoot[C]{{\rmfamily\fontsize{8pt}{10pt}\selectfont\color{shortmuted}—\ \thepage\ —}}%
  \renewcommand{\headrulewidth}{0.35pt}%
  \renewcommand{\headrule}{\hbox to\headwidth{\color{shortrule}\leaders\hrule height \headrulewidth\hfill}}%
  \renewcommand{\footrulewidth}{0pt}%
}

\fancypagestyle{firstpage}{%
  \fancyhf{}%
  \fancyfoot[C]{{\fontsize{8pt}{10pt}\selectfont\color{shortmuted}—\ \thepage\ —}}%
  \renewcommand{\headrulewidth}{0pt}%
  \renewcommand{\footrulewidth}{0pt}%
}

\pagestyle{shortmain}

% ======================================================================
% 8. 期刊风开篇题头（无独立封面，第一页即入正文）
% ======================================================================
\newcommand{\makestoryheader}{%
  \thispagestyle{firstpage}%
  \noindent{\rmfamily\fontsize{7.8pt}{10pt}\selectfont\color{shortaccent}\ziju{0.10}\@shortseries}%
  \hfill{\rmfamily\fontsize{7.8pt}{10pt}\selectfont\color{shortmuted}\@shortmeta}\par
  \vspace{0.35em}%
  \noindent{\color{shortaccent}\rule{\textwidth}{0.9pt}}\par
  \vspace{0.15em}%
  \noindent{\color{shortrule}\rule{\textwidth}{0.3pt}}\par
  \vspace{1.3em}%
  {\noindent\shorttitlefont\fontsize{20pt}{27pt}\selectfont\color{shortink}\ziju{0.08}\@shorttitle\par}%
  \ifx\@shortsubtitle\@empty\else
    \vspace{0.45em}%
    {\noindent\kaiti\fontsize{9.8pt}{14.5pt}\selectfont\color{shortmuted}\@shortsubtitle\par}%
  \fi
  \vspace{0.7em}%
  {\noindent\rmfamily\fontsize{8.6pt}{12pt}\selectfont\color{shortmuted}文\ /\ \textcolor{shortink}{\@shortauthor}\par}%
  \ifx\@shortlead\@empty\else
    \vspace{0.95em}%
    \begin{tcolorbox}[
      enhanced,
      colback         = shorttint,
      colframe        = shorttint,
      borderline west = {1.5pt}{0pt}{shortaccent!70},
      boxrule         = 0pt,
      arc             = 0pt,
      left            = 10pt,
      right           = 10pt,
      top             = 6.5pt,
      bottom          = 6.5pt,
      before skip     = 0pt,
      after skip      = 0pt,
      fontupper       = {\kaiti\fontsize{8.9pt}{15pt}\selectfont\color{shortmuted}}
    ]
      \setlength{\parindent}{0pt}\@shortlead
    \end{tcolorbox}%
  \fi
  \par\vspace{0.5em}%
}

% ======================================================================
% 9. 短篇节标、分隔符与常用块
% ======================================================================
\newcommand{\storysec}[1]{%
  \par\needspace{3.5\baselineskip}%
  \vspace{0.9\baselineskip}%
  \noindent\makebox[\textwidth][c]{%
    \begin{tikzpicture}[baseline=-0.5ex]
      \draw[shortrule, line width=0.4pt] (-1.35cm,0) -- (-1.35em,0);
      \node[inner sep=0pt, font=\shortsans\fontsize{8.6pt}{10pt}\selectfont\color{shortaccent}] at (0,0) {#1};
      \draw[shortrule, line width=0.4pt] (1.35em,0) -- (1.35cm,0);
    \end{tikzpicture}%
  }\par\nopagebreak%
  \vspace{0.65\baselineskip}%
  \@afterindenttrue\@afterheading
}

\newcommand{\scenebreak}{%
  \par\needspace{3\baselineskip}%
  \vspace{0.9\baselineskip}%
  \noindent\makebox[\textwidth][c]{%
    {\color{shortaccent!65}\fontsize{7.5pt}{10pt}\selectfont$\cdot$\hspace{1.1em}$\cdot$\hspace{1.1em}$\cdot$}%
  }\par\nopagebreak%
  \vspace{0.85\baselineskip}%
  \@afterindenttrue\@afterheading
}

\newtcolorbox{storyletter}[2][]{
  enhanced,
  breakable,
  lines before break = 4,
  pad at break*      = 2mm,
  colback            = shorttint,
  colframe        = shorttint,
  borderline west = {1.2pt}{0pt}{shortaccent!55},
  boxrule         = 0pt,
  arc             = 0pt,
  left            = 11pt,
  right           = 11pt,
  top             = 9pt,
  bottom          = 9pt,
  before skip     = 1.0\baselineskip,
  after skip      = 1.0\baselineskip,
  fontupper       = {\kaiti\fontsize{9.2pt}{15.8pt}\selectfont\color{shortink}},
  before upper    = {%
    \setlength{\parindent}{2em}%
    \setlength{\parskip}{0.2em}%
    \ifstrempty{#1}{}{\noindent\textbf{#1}\par\vspace{0.3em}}%
  },
  after upper     = {%
    \ifstrempty{#2}{}{%
      \par\vspace{0.55em}\noindent\hfill\begin{tabular}{@{}r@{}}#2\end{tabular}%
    }%
  }
}

\newtcolorbox{flashback}{
  enhanced,
  breakable,
  colback         = white,
  colframe        = white,
  borderline west = {0.9pt}{0pt}{shortrule},
  boxrule         = 0pt,
  arc             = 0pt,
  left            = 11pt,
  right           = 8pt,
  top             = 2pt,
  bottom          = 2pt,
  before skip     = 0.95\baselineskip,
  after skip      = 0.95\baselineskip,
  fontupper       = {\kaiti\fontsize{9.2pt}{15.8pt}\selectfont\color{shortmuted}},
  before upper    = {\setlength{\parindent}{2em}}
}

% 文末完结标 + 创作手记 + 精简版权脚条
\newcommand{\storyend}{%
  \par\needspace{4\baselineskip}%
  \vspace{1.3\baselineskip}%
  \noindent\makebox[\textwidth][c]{%
    \begin{tikzpicture}[baseline=-0.5ex]
      \draw[shortrule, line width=0.4pt] (-1.6cm,0) -- (-1.35em,0);
      \node[inner sep=0pt, font=\shortsans\fontsize{8pt}{10pt}\selectfont\color{shortaccent}] at (0,0) {完};
      \draw[shortrule, line width=0.4pt] (1.35em,0) -- (1.6cm,0);
    \end{tikzpicture}%
  }\par
  \ifx\@shortfinished\@empty\else
    \vspace{0.45em}%
    \noindent\makebox[\textwidth][c]{{\kaiti\fontsize{8.2pt}{12pt}\selectfont\color{shortmuted}\@shortfinished}}\par
  \fi
  \vspace{0.8\baselineskip}%
}

\newtcolorbox{authornote}[1][创作手记]{
  enhanced,
  breakable    = false,
  colback      = shortcard,
  colframe     = shortrule,
  boxrule      = 0.4pt,
  arc          = 1.5pt,
  left         = 11pt,
  right        = 11pt,
  top          = 8pt,
  bottom       = 8pt,
  before skip  = 0.8\baselineskip,
  after skip   = 1.0\baselineskip,
  fontupper    = {\fontsize{8.4pt}{14pt}\selectfont\color{shortmuted}},
  before upper = {%
    \setlength{\parindent}{0pt}%
    {\rmfamily\bfseries\fontsize{8.4pt}{11.5pt}\selectfont\color{shortaccent}\ziju{0.08}#1\par}\vspace{0.45em}%
  }
}

\newcommand{\makeshortcolophon}{%
  \vspace*{\fill}%
  \noindent{\color{shortrule}\rule{\textwidth}{0.35pt}}\par
  \vspace{0.45em}%
  \noindent{\fontsize{7.2pt}{11.5pt}\selectfont\color{shortmuted}%
    版权所有 \textcopyright\ \@shortyear\ \@shortauthor。保留所有权利。未经作者书面许可，禁止转载、改编或商用。\par
    \noindent Copyright \textcopyright\ \@shortyear\ \@shortauthor. All Rights Reserved.%
    \hfill{Xe\LaTeX}\par}%
}

% 脚注样式
\renewcommand{\footnoterule}{%
  \kern -3pt
  {\color{shortrule}\hrule width 0.28\textwidth height 0.35pt}
  \kern 4pt
}
\renewcommand{\footnotesize}{\@setfontsize\footnotesize{7.6pt}{11.8pt}}
\setlength{\footnotemargin}{1.1em}
\setlength{\footnotesep}{0.45\baselineskip}

\AfterEndEnvironment{storyletter}{\@afterindenttrue\@afterheading}
\AfterEndEnvironment{flashback}{\@afterindenttrue\@afterheading}

\endinput
