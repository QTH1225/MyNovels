% !TEX program = xelatex
% novel-long.cls — 多卷典藏长篇小说排版文档类
% Copyright (c) 2026 Yana (QTH1225). All Rights Reserved.

\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{novel-long}[2026/12/26 v1.0 MyNovels Long-Form Novel Typesetting Class]

% ======================================================================
% 1. 选项定义（开本 / 配色 / 装帧）
% ======================================================================
\newif\iflong@screen
\newif\iflong@thirtytwo
\newif\iflong@afive
\newif\iflong@bfive
\newif\iflong@cinnabar
\newif\iflong@indigo
\newif\iflong@mono

\long@screenfalse
\long@thirtytwofalse
\long@afivefalse
\long@bfivefalse
\long@cinnabarfalse
\long@indigofalse
\long@monofalse

\def\long@sideopt{twoside}
\def\long@openopt{openright}

\DeclareOption{royal}{\long@screenfalse\long@thirtytwofalse\long@afivefalse\long@bfivefalse}
\DeclareOption{32mo}{\long@screenfalse\long@thirtytwotrue\long@afivefalse\long@bfivefalse}
\DeclareOption{a5}{\long@screenfalse\long@thirtytwofalse\long@afivetrue\long@bfivefalse}
\DeclareOption{b5}{\long@screenfalse\long@thirtytwofalse\long@afivefalse\long@bfivetrue}
\DeclareOption{screen}{%
  \long@screentrue
  \def\long@sideopt{oneside}%
  \def\long@openopt{openany}%
}

\DeclareOption{forest}{\long@cinnabarfalse\long@indigofalse\long@monofalse}
\DeclareOption{indigo}{\long@cinnabarfalse\long@indigotrue\long@monofalse}
\DeclareOption{cinnabar}{\long@cinnabartrue\long@indigofalse\long@monofalse}
\DeclareOption{mono}{\long@cinnabarfalse\long@indigofalse\long@monotrue}

\DeclareOption{twoside}{\def\long@sideopt{twoside}}
\DeclareOption{oneside}{\def\long@sideopt{oneside}}
\DeclareOption{openright}{\def\long@openopt{openright}}
\DeclareOption{openany}{\def\long@openopt{openany}}

\DeclareOption*{\PassOptionsToClass{\CurrentOption}{ctexbook}}
\ProcessOptions\relax

\LoadClass[UTF8, fontset=none, scheme=plain, zihao=false, 10pt, \long@sideopt, \long@openopt]{ctexbook}

% ======================================================================
% 2. 基础宏包
% ======================================================================
\RequirePackage{geometry}
\RequirePackage{xcolor}
\RequirePackage{tikz}
\RequirePackage[most]{tcolorbox}
\RequirePackage{fancyhdr}
\RequirePackage{emptypage}
\RequirePackage{titlesec}
\RequirePackage{titletoc}
\RequirePackage{needspace}
\RequirePackage{zhnumber}
\RequirePackage{etoolbox}
\RequirePackage[bottom,hang,perpage]{footmisc}
\RequirePackage{hyperref}

% ======================================================================
% 3. 版心与页边距（默认 Royal 小16开 152mm × 228mm，典藏精装长篇比例）
% ======================================================================
\iflong@screen
  \geometry{
    paperwidth=152mm, paperheight=228mm,
    left=19mm, right=19mm, top=22mm, bottom=23mm,
    headheight=21pt, headsep=7.5mm, footskip=10.5mm
  }
\else\iflong@thirtytwo
  \geometry{
    paperwidth=145mm, paperheight=210mm,
    inner=20mm, outer=17mm, top=21mm, bottom=22mm,
    headheight=21pt, headsep=7mm, footskip=10mm
  }
\else\iflong@afive
  \geometry{
    paperwidth=148mm, paperheight=210mm,
    inner=21mm, outer=18mm, top=21mm, bottom=22mm,
    headheight=21pt, headsep=7mm, footskip=10mm
  }
\else\iflong@bfive
  \geometry{
    paperwidth=176mm, paperheight=250mm,
    inner=26mm, outer=22mm, top=25mm, bottom=26mm,
    headheight=21pt, headsep=8mm, footskip=11mm
  }
\else
  % Royal Octavo 小16开（152mm × 228mm）
  \geometry{
    paperwidth=152mm, paperheight=228mm,
    inner=23mm, outer=19mm, top=23mm, bottom=24mm,
    headheight=21pt, headsep=7.5mm, footskip=11mm
  }
\fi\fi\fi\fi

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

% 引文 / 题献 / 信件 / 回忆：同族细衬线（SIL OFL 1.1 / GPL，气质统一且可商用出版）
\IfFontExistsTF{Source Han Serif CN Light}{%
  \def\long@kaifontname{Source Han Serif CN Light}%
  \newCJKfontfamily\kaiti{Source Han Serif CN Light}[BoldFont=Source Han Serif CN Medium, AutoFakeBold=false]
}{\IfFontExistsTF{Noto Serif CJK SC Light}{%
  \def\long@kaifontname{Noto Serif CJK SC Light}%
  \newCJKfontfamily\kaiti{Noto Serif CJK SC Light}[BoldFont=Noto Serif CJK SC Medium, AutoFakeBold=false]
}{\IfFontExistsTF{Noto Serif SC}{%
  \def\long@kaifontname{Noto Serif SC}%
  \newCJKfontfamily\kaiti{Noto Serif SC}
}{%
  \def\long@kaifontname{FandolSong}%
  \newCJKfontfamily\kaiti{FandolSong}
}}}

% 开源衬线正文（SIL OFL 1.1 / GPL）
\IfFontExistsTF{Source Han Serif CN}{%
  \setCJKmainfont{Source Han Serif CN}[
    ItalicFont   = \long@kaifontname,
    AutoFakeBold = false
  ]
  \newCJKfontfamily\longtitlefont{Source Han Serif CN SemiBold}[
    BoldFont = SourceHanSerifCN-Bold.otf
  ]
}{\IfFontExistsTF{Noto Serif CJK SC}{%
  \setCJKmainfont{Noto Serif CJK SC}[
    ItalicFont   = \long@kaifontname,
    AutoFakeBold = false
  ]
  \newCJKfontfamily\longtitlefont{Noto Serif CJK SC SemiBold}[
    BoldFont = Noto Serif CJK SC Bold
  ]
}{\IfFontExistsTF{Noto Serif SC}{%
  \setCJKmainfont{Noto Serif SC}[ItalicFont=\long@kaifontname, AutoFakeBold=false]
  \newCJKfontfamily\longtitlefont{Noto Serif SC}
}{%
  \setCJKmainfont{FandolSong}[BoldFont=FandolSong Bold, ItalicFont=FandolSong]
  \newCJKfontfamily\longtitlefont{FandolSong Bold}
}}}

% 开源无衬线（备用，SIL OFL 1.1 / GPL）
\IfFontExistsTF{Source Han Sans CN}{%
  \setCJKsansfont{Source Han Sans CN}[BoldFont=Source Han Sans CN Medium]
  \newCJKfontfamily\longsans{Source Han Sans CN}[BoldFont=Source Han Sans CN Medium]
  \setCJKmonofont{Source Han Sans CN}
}{\IfFontExistsTF{Noto Sans CJK SC}{%
  \setCJKsansfont{Noto Sans CJK SC}[BoldFont=Noto Sans CJK SC Medium]
  \newCJKfontfamily\longsans{Noto Sans CJK SC}[BoldFont=Noto Sans CJK SC Medium]
  \setCJKmonofont{Noto Sans CJK SC}
}{\IfFontExistsTF{Noto Sans SC}{%
  \setCJKsansfont{Noto Sans SC}
  \newCJKfontfamily\longsans{Noto Sans SC}
  \setCJKmonofont{Noto Sans SC}
}{%
  \setCJKsansfont{FandolHei}
  \newCJKfontfamily\longsans{FandolHei}
  \setCJKmonofont{FandolFang}
}}}

\providecommand{\kaishu}{\kaiti}
\providecommand{\heiti}{\longsans}

% 正文字号与适合长时间阅读的沉稳行距
\linespread{1.36}
\setlength{\parindent}{2em}
\setlength{\parskip}{0pt}
\renewcommand{\normalsize}{%
  \@setfontsize\normalsize{9.6pt}{12pt}%
  \abovedisplayskip 8pt plus 2pt minus 4pt
  \belowdisplayskip \abovedisplayskip
}
\normalsize

\clubpenalty=10000
\widowpenalty=10000
\displaywidowpenalty=10000
\raggedbottom

% ======================================================================
% 5. 色彩系统（默认松烟墨绿 + 精装布面封面色）
% ======================================================================
\definecolor{longink}{HTML}{1E1F1D}
\definecolor{longmuted}{HTML}{6B6E68}
\definecolor{longrule}{HTML}{CBCBC2}
\definecolor{longcard}{HTML}{F4F5F2}
\definecolor{longmsgleft}{HTML}{F0F1EE}

\iflong@mono
  \definecolor{longaccent}{HTML}{2B2B2B}
  \definecolor{longcoverbg}{HTML}{232323}
  \definecolor{longcoverfg}{HTML}{F0ECE4}
  \definecolor{longcovergold}{HTML}{B0ABA2}
  \definecolor{longmsgright}{HTML}{E5E5E5}
\else\iflong@cinnabar
  \definecolor{longaccent}{HTML}{8C2D25}
  \definecolor{longcoverbg}{HTML}{4A1F1C}
  \definecolor{longcoverfg}{HTML}{F4ECE1}
  \definecolor{longcovergold}{HTML}{C7AD85}
  \definecolor{longmsgright}{HTML}{F2E8E5}
\else\iflong@indigo
  \definecolor{longaccent}{HTML}{263B59}
  \definecolor{longcoverbg}{HTML}{1C293B}
  \definecolor{longcoverfg}{HTML}{F1ECE3}
  \definecolor{longcovergold}{HTML}{C2AE87}
  \definecolor{longmsgright}{HTML}{E7ECEF}
\else
  % 默认：松烟墨绿典藏配色
  \definecolor{longaccent}{HTML}{2C4A3E}
  \definecolor{longcoverbg}{HTML}{1F3029}
  \definecolor{longcoverfg}{HTML}{F1ECE1}
  \definecolor{longcovergold}{HTML}{BFA980}
  \definecolor{longmsgright}{HTML}{E7EFEA}
\fi\fi\fi

\AtBeginDocument{\color{longink}}

% ======================================================================
% 6. 书籍元数据与当前卷状态
% ======================================================================
\def\@longtitle{未命名长篇}
\def\@longsubtitle{}
\def\@longauthor{匿名}
\def\@longenlabel{A NOVEL}
\def\@longseries{MYNOVELS · 典藏长篇}
\def\@longpublisher{MyNovels}
\def\@longedition{第一版 · 2026 年}
\def\@longyear{2026}
\def\@longwords{}
\def\@longisbn{}
\def\@longblurb{}
\def\@longcurrentvol{}

\newcommand{\longtitle}[1]{\def\@longtitle{#1}}
\newcommand{\longsubtitle}[1]{\def\@longsubtitle{#1}}
\newcommand{\longauthor}[1]{\def\@longauthor{#1}}
\newcommand{\longenlabel}[1]{\def\@longenlabel{#1}}
\newcommand{\longseries}[1]{\def\@longseries{#1}}
\newcommand{\longpublisher}[1]{\def\@longpublisher{#1}}
\newcommand{\longedition}[1]{\def\@longedition{#1}}
\newcommand{\longyear}[1]{\def\@longyear{#1}}
\newcommand{\longwords}[1]{\def\@longwords{#1}}
\newcommand{\longisbn}[1]{\def\@longisbn{#1}}
\newcommand{\longblurb}[1]{\def\@longblurb{#1}}

\AtBeginDocument{%
  \hypersetup{
    hidelinks,
    bookmarksnumbered = true,
    bookmarksopen     = true,
    pdfauthor         = {\@longauthor},
    pdftitle          = {\@longtitle}
  }%
}

% ======================================================================
% 7. 装饰元素
% ======================================================================
\newcommand{\longornamentrule}[1][0.42\textwidth]{%
  \par\noindent\makebox[\linewidth][c]{%
    \begin{tikzpicture}[baseline=-0.5ex]
      \draw[longrule, line width=0.45pt] (-#1/2, 0) -- (-0.45em, 0);
      \fill[longaccent, rotate=45] (-0.28ex,-0.28ex) rectangle (0.28ex,0.28ex);
      \draw[longrule, line width=0.45pt] (0.45em, 0) -- (#1/2, 0);
    \end{tikzpicture}%
  }\par
}

\newcommand{\longcoverrule}[1][0.38\textwidth]{%
  \par\noindent\makebox[\linewidth][c]{%
    \begin{tikzpicture}[baseline=-0.5ex]
      \draw[longcovergold!75, line width=0.5pt] (-#1/2, 0) -- (-0.5em, 0);
      \fill[longcovergold, rotate=45] (-0.3ex,-0.3ex) rectangle (0.3ex,0.3ex);
      \draw[longcovergold!75, line width=0.5pt] (0.5em, 0) -- (#1/2, 0);
    \end{tikzpicture}%
  }\par
}

\newcommand{\scenebreak}{%
  \par\needspace{3\baselineskip}%
  \vspace{1.1\baselineskip}%
  \noindent\makebox[\textwidth][c]{%
    \begin{tikzpicture}[baseline=-0.5ex]
      \draw[longrule, line width=0.4pt] (-1.9cm,0) -- (-1.0em,0);
      \fill[longaccent, rotate=45] (-0.26ex,-0.26ex) rectangle (0.26ex,0.26ex);
      \draw[longrule, line width=0.4pt] (1.0em,0) -- (1.9cm,0);
    \end{tikzpicture}%
  }\par\nopagebreak%
  \vspace{1.0\baselineskip}%
  \@afterindenttrue\@afterheading
}

% ======================================================================
% 8. 页眉与页脚（偶数页：书名 · 当前卷；奇数页：当前章名）
% ======================================================================
\renewcommand{\chaptermark}[1]{%
  \markright{第\zhnumber{\thechapter}章\quad #1}%
}
\renewcommand{\sectionmark}[1]{}

\fancypagestyle{longmain}{%
  \fancyhf{}%
  \if@twoside
    \fancyhead[CE]{{\fontsize{7.7pt}{10pt}\selectfont\color{longmuted}\ziju{0.14}\@longtitle%
      \ifx\@longcurrentvol\@empty\else\quad·\quad\@longcurrentvol\fi}}%
    \fancyhead[CO]{{\fontsize{7.7pt}{10pt}\selectfont\color{longmuted}\ziju{0.08}\rightmark}}%
  \else
    \fancyhead[C]{{\fontsize{7.7pt}{10pt}\selectfont\color{longmuted}\ziju{0.08}\@longtitle\quad·\quad\rightmark}}%
  \fi
  \fancyfoot[C]{{\fontsize{8pt}{10pt}\selectfont\color{longmuted}—\ \thepage\ —}}%
  \renewcommand{\headrulewidth}{0.3pt}%
  \renewcommand{\headrule}{\hbox to\headwidth{\color{longrule}\leaders\hrule height \headrulewidth\hfill}}%
  \renewcommand{\footrulewidth}{0pt}%
}

\fancypagestyle{chapterpage}{%
  \fancyhf{}%
  \fancyfoot[C]{{\fontsize{8pt}{10pt}\selectfont\color{longmuted}—\ \thepage\ —}}%
  \renewcommand{\headrulewidth}{0pt}%
  \renewcommand{\footrulewidth}{0pt}%
}

\fancypagestyle{plain}{%
  \fancyhf{}%
  \fancyfoot[C]{{\fontsize{8pt}{10pt}\selectfont\color{longmuted}—\ \thepage\ —}}%
  \renewcommand{\headrulewidth}{0pt}%
  \renewcommand{\footrulewidth}{0pt}%
}

\fancypagestyle{frontplain}{%
  \fancyhf{}%
  \fancyfoot[C]{{\fontsize{8pt}{10pt}\selectfont\color{longmuted}\thepage}}%
  \renewcommand{\headrulewidth}{0pt}%
  \renewcommand{\footrulewidth}{0pt}%
}

\pagestyle{longmain}

% ======================================================================
% 9. 精装布面封面、半书名页、主书名页、版权页、题献页
% ======================================================================
\newcommand{\makecover}{%
  \thispagestyle{empty}%
  \begin{tikzpicture}[remember picture, overlay]
    % 深色典藏布面底色
    \fill[longcoverbg] (current page.south west) rectangle (current page.north east);
    % 双层哑金边框
    \draw[longcovergold!75, line width=0.65pt]
      ([xshift=12mm,yshift=12mm]current page.south west)
      rectangle
      ([xshift=-12mm,yshift=-12mm]current page.north east);
    \draw[longcovergold!38, line width=0.35pt]
      ([xshift=14.2mm,yshift=14.2mm]current page.south west)
      rectangle
      ([xshift=-14.2mm,yshift=-14.2mm]current page.north east);
    % 顶部与底部居中哑金菱形
    \path[fill=longcovergold]
      ([yshift=-12mm]current page.north)
      ++(0, 2.0mm) -- ++(2.0mm, -2.0mm) -- ++(-2.0mm, -2.0mm) -- ++(-2.0mm, 2.0mm) -- cycle;
    \path[fill=longcovergold]
      ([yshift=12mm]current page.south)
      ++(0, 1.5mm) -- ++(1.5mm, -1.5mm) -- ++(-1.5mm, -1.5mm) -- ++(-1.5mm, 1.5mm) -- cycle;
  \end{tikzpicture}%
  \vspace*{0.14\textheight}%
  \begin{center}
    {\fontsize{7.8pt}{10pt}\selectfont\sffamily\color{longcovergold}\addfontfeature{LetterSpace=22}\@longenlabel\par}
    \vspace{3.8em}
    {\fontsize{28pt}{40pt}\selectfont\longtitlefont\color{longcoverfg}\ziju{0.22}\@longtitle\par}
    \ifx\@longsubtitle\@empty\else
      \vspace{1.2em}
      {\fontsize{10.5pt}{16pt}\selectfont\kaiti\color{longcovergold!90}\ziju{0.14}\@longsubtitle\par}
    \fi
    \vspace{2.6em}
    \longcoverrule[0.36\textwidth]
    \vspace{2.8em}
    {\fontsize{11pt}{16pt}\selectfont\color{longcoverfg}\ziju{0.22}\@longauthor\quad{\color{longcovergold!85}\fontsize{8.8pt}{12pt}\selectfont 著}\par}
    \ifx\@longblurb\@empty\else
      \vspace{0.14\textheight}
      {\parbox{0.68\textwidth}{\centering\kaiti\fontsize{8.9pt}{16pt}\selectfont\color{longcoverfg!72}\@longblurb}\par}
    \fi
    \vfill
    {\fontsize{7.8pt}{11pt}\selectfont\longsans\color{longcovergold!85}\ziju{0.22}\@longseries\par}
    \vspace*{0.05\textheight}
  \end{center}
  \clearpage
}

\newcommand{\makehalftitle}{%
  \iflong@screen\clearpage\else\cleardoublepage\fi
  \thispagestyle{empty}%
  \vspace*{0.32\textheight}%
  \begin{center}
    {\fontsize{16pt}{24pt}\selectfont\longtitlefont\color{longink}\ziju{0.22}\@longtitle\par}
  \end{center}
  \vfill
  \clearpage
}

\newcommand{\maketitlepage}{%
  \iflong@screen\clearpage\else\cleardoublepage\fi
  \thispagestyle{empty}%
  \vspace*{0.22\textheight}%
  \begin{center}
    {\fontsize{7.4pt}{10pt}\selectfont\sffamily\color{longaccent}\addfontfeature{LetterSpace=18}\@longenlabel\par}
    \vspace{2.4em}
    {\fontsize{23pt}{33pt}\selectfont\longtitlefont\color{longink}\ziju{0.20}\@longtitle\par}
    \ifx\@longsubtitle\@empty\else
      \vspace{1.0em}
      {\fontsize{10pt}{15pt}\selectfont\kaiti\color{longmuted}\ziju{0.12}\@longsubtitle\par}
    \fi
    \vspace{2.0em}
    \longornamentrule[0.26\textwidth]
    \vspace{2.0em}
    {\fontsize{10.5pt}{15pt}\selectfont\color{longink}\ziju{0.22}\@longauthor\quad{\color{longmuted}\fontsize{8.6pt}{12pt}\selectfont 著}\par}
  \end{center}
  \vfill
  \begin{center}
    {\fontsize{8pt}{11pt}\selectfont\longsans\color{longmuted}\ziju{0.20}\@longpublisher\par}
  \end{center}
  \vspace*{0.04\textheight}
  \clearpage
}

\newcommand{\makecopyrightpage}{%
  \thispagestyle{empty}%
  \vspace*{\fill}%
  \noindent\begin{minipage}{\textwidth}
    \color{longmuted}\fontsize{7.6pt}{13.5pt}\selectfont
    \textcolor{longink}{\longtitlefont\fontsize{9pt}{14pt}\selectfont\@longtitle}\par
    \ifx\@longsubtitle\@empty\else
      \@longsubtitle\par
    \fi
    \vspace{0.6em}
    \textcolor{longrule}{\rule{\textwidth}{0.35pt}}\par
    \vspace{0.7em}
    \begin{tabular}{@{}l@{\hspace{1.2em}}l@{}}
      作　　者 & \@longauthor \\
      版　　本 & \@longedition \\
      \ifx\@longwords\@empty\else 篇幅体例 & \@longwords \\ \fi
      \ifx\@longisbn\@empty\else 书　　号 & \@longisbn \\ \fi
      排版工具 & Xe\LaTeX\ · MyNovels \texttt{novel-long.cls} \\
    \end{tabular}\par
    \vspace{0.9em}
    \textbf{版权声明}\par
    版权所有 \textcopyright\ \@longyear\ \@longauthor。保留所有权利。未经作者事先书面许可，不得以任何形式复制、转载、修改、改编、翻译、分发本作品之全部或部分内容，亦不得用于任何商业用途。\par
    \vspace{0.45em}
    {\fontsize{7.1pt}{11.8pt}\selectfont
    Copyright \textcopyright\ \@longyear\ \@longauthor. All Rights Reserved. No part of this publication may be reproduced, distributed, modified, or transmitted in any form or by any means without the prior written permission of the author.\par}
  \end{minipage}%
  \vspace*{0.04\textheight}
  \clearpage
}

\newcommand{\makededication}[1]{%
  \iflong@screen\clearpage\else\cleardoublepage\fi
  \thispagestyle{empty}%
  \vspace*{0.33\textheight}%
  \begin{center}
    {\parbox{0.74\textwidth}{\centering\kaiti\fontsize{9.6pt}{17.5pt}\selectfont\color{longmuted}#1}\par}
  \end{center}
  \vfill
  \clearpage
}

% ======================================================================
% 10. 卷、序幕、正文章、间章、尾声、附录与目录
% ======================================================================

% 卷扉页：\novelpart{第一卷}{I}{卷名}{卷引}
\newcommand{\novelpart}[4]{%
  \def\@longcurrentvol{#1}%
  \iflong@screen\clearpage\else\cleardoublepage\fi
  \thispagestyle{empty}%
  \refstepcounter{part}%
  \addcontentsline{toc}{part}{\texorpdfstring{#1\quad #3}{#1 #3}}%
  \markboth{}{}%
  \begin{tikzpicture}[remember picture, overlay]
    \node[font=\fontsize{128pt}{128pt}\selectfont\color{longaccent!8}]
      at ([yshift=14mm]current page.center) {#2};
  \end{tikzpicture}%
  \vspace*{0.28\textheight}%
  \begin{center}
    {\fontsize{9pt}{12pt}\selectfont\longsans\color{longaccent}\ziju{0.35}#1\par}
    \vspace{1.2em}
    {\fontsize{23pt}{32pt}\selectfont\longtitlefont\color{longink}\ziju{0.20}#3\par}
    \vspace{1.6em}
    \longornamentrule[0.36\textwidth]
    \ifstrempty{#4}{}{%
      \vspace{1.9em}%
      {\parbox{0.76\textwidth}{\centering\kaiti\fontsize{9.3pt}{16.8pt}\selectfont\color{longmuted}#4}\par}%
    }%
  \end{center}
  \vfill
  \iflong@screen\clearpage\else\cleardoublepage\fi
}

% 编号章标题
\titleformat{\chapter}[display]
  {\centering\normalfont}
  {{\fontsize{8.6pt}{12pt}\selectfont\longsans\color{longaccent}\ziju{0.36}第\hspace{0.25em}\zhnumber{\thechapter}\hspace{0.25em}章}}
  {0.9em}
  {\longtitlefont\fontsize{16pt}{23pt}\selectfont\color{longink}\ziju{0.10}}
  [{\vspace{0.9em}\longornamentrule[0.38\textwidth]}]

% 无编号章标题
\titleformat{name=\chapter,numberless}[display]
  {\centering\normalfont}
  {}
  {0pt}
  {\longtitlefont\fontsize{15.5pt}{22pt}\selectfont\color{longink}\ziju{0.24}}
  [{\vspace{0.85em}\longornamentrule[0.32\textwidth]}]

\titlespacing*{\chapter}{0pt}{14mm}{12mm}

\let\long@origchapter\chapter
\renewcommand{\chapter}{%
  \@ifstar{\long@starchapter}{\long@regchapter}%
}
\newcommand{\long@starchapter}[1]{%
  \iflong@screen\clearpage\else\cleardoublepage\fi
  \thispagestyle{chapterpage}%
  \long@origchapter*{#1}%
  \@afterindenttrue\@afterheading
}
\newcommand{\long@regchapter}[2][]{%
  \iflong@screen\clearpage\else\cleardoublepage\fi
  \thispagestyle{chapterpage}%
  \ifstrempty{#1}{\long@origchapter{#2}}{\long@origchapter[#1]{#2}}%
  \@afterindenttrue\@afterheading
}

% 序幕、间章、尾声、附录章
\newcommand{\prologue}[1][序幕]{%
  \def\@longcurrentvol{}%
  \chapter*{#1}%
  \addcontentsline{toc}{chapter}{\texorpdfstring{#1}{#1}}%
  \markright{#1}%
}

\newcommand{\epilogue}[1][尾声]{%
  \def\@longcurrentvol{}%
  \chapter*{#1}%
  \addcontentsline{toc}{chapter}{\texorpdfstring{#1}{#1}}%
  \markright{#1}%
}

\newcommand{\appendixchapter}[1]{%
  \def\@longcurrentvol{附录}%
  \chapter*{#1}%
  \addcontentsline{toc}{chapter}{\texorpdfstring{#1}{#1}}%
  \markright{#1}%
}

% 间章：不增加章号，视觉上更轻盈以区分主线视角
\newcommand{\interlude}[2][间章]{%
  \iflong@screen\clearpage\else\cleardoublepage\fi
  \thispagestyle{chapterpage}%
  \addcontentsline{toc}{chapter}{\texorpdfstring{#1\quad #2}{#1 #2}}%
  \markright{#1\quad #2}%
  \vspace*{16mm}%
  \begin{center}
    {\fontsize{8.4pt}{11pt}\selectfont\longsans\color{longmuted}\ziju{0.35}#1\par}
    \vspace{0.85em}
    {\kaiti\fontsize{15pt}{22pt}\selectfont\color{longink}\ziju{0.10}#2\par}
    \vspace{0.85em}
    \longornamentrule[0.26\textwidth]
  \end{center}
  \vspace{11mm}%
  \@afterindenttrue\@afterheading
}

% 附录/内页小节标题样式
\titleformat{name=\section,numberless}
  {\longsans\fontsize{9.6pt}{14pt}\selectfont\color{longaccent}\ziju{0.18}}
  {}
  {0pt}
  {}
  [\vspace{0.25em}{\color{longrule}\hrule height 0.35pt}]
\titlespacing*{name=\section,numberless}{0pt}{0.65\baselineskip}{0.4\baselineskip}

% 总目样式
\titlecontents{part}[0pt]
  {\addvspace{1.25em}\longtitlefont\fontsize{9.8pt}{15pt}\selectfont\color{longaccent}}
  {}
  {}
  {}[\vspace{0.25em}{\color{longrule}\hrule height 0.35pt}\vspace{0.2em}]

\titlecontents{chapter}[0.8em]
  {\addvspace{0.42em}\fontsize{9.2pt}{14.5pt}\selectfont\color{longink}}
  {\makebox[4.6em][l]{\color{longmuted}\fontsize{8.6pt}{14pt}\selectfont 第\zhnumber{\thecontentslabel}章}}
  {}
  {\titlerule*[0.6em]{\color{longrule}\textperiodcentered}\contentspage}

\renewcommand{\tableofcontents}{%
  \iflong@screen\clearpage\else\cleardoublepage\fi
  \thispagestyle{frontplain}%
  \begingroup
    \renewcommand{\thispagestyle}[1]{}%
    \vspace*{13mm}%
    \begin{center}
      {\longtitlefont\fontsize{15.5pt}{22pt}\selectfont\color{longink}\ziju{0.35}总目\par}
      \vspace{0.8em}
      \longornamentrule[0.32\textwidth]
    \end{center}
    \vspace{1.4em}
    \@starttoc{toc}%
  \endgroup
  \iflong@screen\clearpage\else\cleardoublepage\fi
}

% ======================================================================
% 11. 长篇专属辅助结构（人物表 / 时间线 / 设定词典 / 全书完）
% ======================================================================

% 人物表
\newenvironment{characterlist}[1][主要人物]{%
  \iflong@screen\clearpage\else\cleardoublepage\fi
  \thispagestyle{frontplain}%
  \vspace*{12mm}%
  \begin{center}
    {\longtitlefont\fontsize{15pt}{21pt}\selectfont\color{longink}\ziju{0.26}#1\par}
    \vspace{0.8em}
    \longornamentrule[0.30\textwidth]
  \end{center}
  \vspace{1.2em}%
  \setlength{\parindent}{0pt}%
}{%
  \iflong@screen\clearpage\else\cleardoublepage\fi
}

\newcommand{\charactergroup}[1]{%
  \par\needspace{3\baselineskip}%
  \vspace{0.9em}%
  {\longsans\fontsize{8pt}{12pt}\selectfont\color{longaccent}\ziju{0.22}#1\par}%
  \vspace{0.25em}%
  {\color{longrule}\hrule height 0.35pt}\par
  \vspace{0.55em}%
}

\newcommand{\characterentry}[2]{%
  \par\noindent\hangindent=6.4em\hangafter=1
  \makebox[6.4em][l]{{\longtitlefont\fontsize{9.3pt}{15pt}\selectfont\color{longink}#1}}%
  {\fontsize{8.8pt}{15pt}\selectfont\color{longmuted}#2}\par
  \vspace{0.38em}%
}

% 编年 / 时间线（可跨页）
\newenvironment{chronology}{%
  \par\vspace{0.3\baselineskip}%
  \setlength{\parindent}{0pt}%
}{%
  \par\vspace{0.3\baselineskip}%
  \@afterindenttrue\@afterheading
}

\newcommand{\chronoitem}[2]{%
  \par\noindent\hangindent=7.4em\hangafter=1
  \makebox[5.6em][r]{{\longsans\fontsize{8.2pt}{14pt}\selectfont\color{longaccent}#1}}%
  \makebox[1.8em][c]{\tikz[baseline=-0.5ex]\fill[longaccent] (0,0) circle (1.6pt);}%
  {\fontsize{8.9pt}{14.8pt}\selectfont\color{longink}#2}\par
  \vspace{0.28em}%
}

% 术语与地理注释词典（可跨页）
\newenvironment{glossarylist}{%
  \par\vspace{0.4\baselineskip}%
  \setlength{\parindent}{0pt}%
}{%
  \par\vspace{0.5\baselineskip}%
}

\newcommand{\glossaryentry}[2]{%
  \par\needspace{2\baselineskip}%
  \noindent\hangindent=1.5em\hangafter=1
  {\longtitlefont\fontsize{9.1pt}{15pt}\selectfont\color{longaccent}#1}%
  \hspace{0.7em}{\fontsize{8.8pt}{15pt}\selectfont\color{longink}#2}\par
  \vspace{0.30em}%
}

% 全书完结标
\newcommand{\theendmark}[1][全书完]{%
  \par\needspace{4\baselineskip}%
  \vspace{2.2\baselineskip}%
  \noindent\makebox[\textwidth][c]{%
    \begin{tikzpicture}[baseline=-0.5ex]
      \draw[longrule, line width=0.45pt] (-2.1cm,0) -- (-2.1em,0);
      \node[inner sep=0pt, font=\longsans\fontsize{8.2pt}{10pt}\selectfont\color{longaccent}\ziju{0.22}] at (0,0) {#1};
      \draw[longrule, line width=0.45pt] (2.1em,0) -- (2.1cm,0);
    \end{tikzpicture}%
  }\par
  \vspace{1.2\baselineskip}%
}

% ======================================================================
% 12. 常用文学块（引文 / 信件 / 回忆 / 消息记录 / 脚注）
% ======================================================================
\newcommand{\epigraph}[2]{%
  \par\vspace{-0.3em}%
  \noindent\makebox[\textwidth][c]{%
    \begin{minipage}{0.82\textwidth}
      \raggedright
      \setlength{\parindent}{0pt}%
      \kaiti\fontsize{8.8pt}{15.5pt}\selectfont\color{longmuted}%
      #1\par
      \vspace{0.35em}%
      {\raggedleft\fontsize{8pt}{12pt}\selectfont #2\par}%
    \end{minipage}%
  }\par
  \vspace{1.2em}%
  \@afterindenttrue\@afterheading
}

\newtcolorbox{storyletter}[2][]{
  enhanced,
  breakable,
  lines before break = 4,
  pad at break*      = 2mm,
  colback            = longcard,
  colframe        = longcard,
  borderline west = {1.3pt}{0pt}{longaccent!60},
  boxrule         = 0pt,
  arc             = 0pt,
  left            = 12pt,
  right           = 12pt,
  top             = 10pt,
  bottom          = 10pt,
  before skip     = 1.1\baselineskip,
  after skip      = 1.1\baselineskip,
  fontupper       = {\kaiti\fontsize{9.2pt}{15.8pt}\selectfont\color{longink}},
  before upper    = {%
    \setlength{\parindent}{2em}%
    \setlength{\parskip}{0.25em}%
    \ifstrempty{#1}{}{\noindent\textbf{#1}\par\vspace{0.35em}}%
  },
  after upper     = {%
    \ifstrempty{#2}{}{%
      \par\vspace{0.6em}\noindent\hfill\begin{tabular}{@{}r@{}}#2\end{tabular}%
    }%
  }
}

\newtcolorbox{flashback}{
  enhanced,
  breakable,
  colback         = white,
  colframe        = white,
  borderline west = {0.9pt}{0pt}{longrule},
  boxrule         = 0pt,
  arc             = 0pt,
  left            = 12pt,
  right           = 8pt,
  top             = 3pt,
  bottom          = 3pt,
  before skip     = 1.0\baselineskip,
  after skip      = 1.0\baselineskip,
  fontupper       = {\kaiti\fontsize{9.1pt}{15.8pt}\selectfont\color{longmuted}},
  before upper    = {\setlength{\parindent}{2em}}
}

\newenvironment{messagelog}{%
  \par\vspace{0.9\baselineskip}%
  \begin{tcolorbox}[
    enhanced,
    breakable    = false,
    colback      = white,
    colframe     = longrule,
    boxrule      = 0.45pt,
    arc          = 3pt,
    left         = 8pt,
    right        = 8pt,
    top          = 8pt,
    bottom       = 4pt,
    before skip  = 0pt,
    after skip   = 0pt
  ]
  \setlength{\parindent}{0pt}%
}{%
  \end{tcolorbox}%
  \vspace{0.9\baselineskip}%
  \@afterindenttrue\@afterheading
}

\newcommand{\msgleft}[3]{%
  \noindent\begin{minipage}{0.82\linewidth}
    {\longsans\fontsize{6.9pt}{9pt}\selectfont\color{longmuted}#1\quad#2}\par
    \vspace{1.5pt}
    \begin{tcolorbox}[
      enhanced, colback=longmsgleft, colframe=longmsgleft,
      boxrule=0pt, arc=3pt, left=7pt, right=7pt, top=4pt, bottom=4pt,
      before skip=0pt, after skip=0pt,
      fontupper={\fontsize{8.8pt}{13.5pt}\selectfont\color{longink}}
    ]#3\end{tcolorbox}
  \end{minipage}\par\vspace{5pt}%
}

\newcommand{\msgright}[3]{%
  \noindent\hfill\begin{minipage}{0.82\linewidth}
    {\hfill\longsans\fontsize{6.9pt}{9pt}\selectfont\color{longmuted}#2\quad#1}\par
    \vspace{1.5pt}
    \begin{tcolorbox}[
      enhanced, colback=longmsgright, colframe=longmsgright,
      boxrule=0pt, arc=3pt, left=7pt, right=7pt, top=4pt, bottom=4pt,
      before skip=0pt, after skip=0pt,
      fontupper={\fontsize{8.8pt}{13.5pt}\selectfont\color{longink}}
    ]#3\end{tcolorbox}
  \end{minipage}\par\vspace{5pt}%
}

% 脚注样式
\renewcommand{\footnoterule}{%
  \kern -3pt
  {\color{longrule}\hrule width 0.28\textwidth height 0.35pt}
  \kern 4pt
}
\renewcommand{\footnotesize}{\@setfontsize\footnotesize{7.6pt}{11.8pt}}
\setlength{\footnotemargin}{1.1em}
\setlength{\footnotesep}{0.45\baselineskip}

\AfterEndEnvironment{storyletter}{\@afterindenttrue\@afterheading}
\AfterEndEnvironment{flashback}{\@afterindenttrue\@afterheading}

\endinput
