% !TEX program = xelatex
% novel.cls — 简约文学风格中文小说排版文档类
% Copyright (c) 2026 Yana (QTH1225). All Rights Reserved.

\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{novel}[2026/12/26 v1.0 MyNovels Chinese Novel Typesetting Class]

% ======================================================================
% 1. 选项定义（开本 / 单双面 / 主题色）
% ======================================================================
\newif\ifnovel@screen
\newif\ifnovel@afive
\newif\ifnovel@bfive
\newif\ifnovel@mono
\newif\ifnovel@slate

\novel@screenfalse
\novel@afivefalse
\novel@bfivefalse
\novel@monofalse
\novel@slatefalse

\def\novel@sideopt{twoside}
\def\novel@openopt{openright}

\DeclareOption{32mo}{\novel@screenfalse\novel@afivefalse\novel@bfivefalse}
\DeclareOption{a5}{\novel@screenfalse\novel@afivetrue\novel@bfivefalse}
\DeclareOption{b5}{\novel@screenfalse\novel@afivefalse\novel@bfivetrue}
\DeclareOption{screen}{%
  \novel@screentrue
  \def\novel@sideopt{oneside}%
  \def\novel@openopt{openany}%
}

\DeclareOption{cinnabar}{\novel@monofalse\novel@slatefalse}
\DeclareOption{slate}{\novel@monofalse\novel@slatetrue}
\DeclareOption{mono}{\novel@monotrue\novel@slatefalse}

\DeclareOption{twoside}{\def\novel@sideopt{twoside}}
\DeclareOption{oneside}{\def\novel@sideopt{oneside}}
\DeclareOption{openright}{\def\novel@openopt{openright}}
\DeclareOption{openany}{\def\novel@openopt{openany}}

\DeclareOption*{\PassOptionsToClass{\CurrentOption}{ctexbook}}
\ProcessOptions\relax

\LoadClass[UTF8, fontset=none, scheme=plain, zihao=false, 10pt, \novel@sideopt, \novel@openopt]{ctexbook}

% ======================================================================
% 2. 基础宏包
% ======================================================================
\RequirePackage{geometry}
\RequirePackage{xcolor}
\RequirePackage{graphicx}
\RequirePackage{tikz}
\RequirePackage[most]{tcolorbox}
\RequirePackage{fancyhdr}
\RequirePackage{emptypage}
\RequirePackage{titlesec}
\RequirePackage{titletoc}
\RequirePackage{needspace}
\RequirePackage{enumitem}
\RequirePackage{zhnumber}
\RequirePackage{etoolbox}
\RequirePackage[bottom,hang,perpage]{footmisc}
\RequirePackage{hyperref}

% ======================================================================
% 3. 版心与页边距（默认大32开 145mm × 210mm）
% ======================================================================
\ifnovel@screen
  \geometry{
    paperwidth=148mm,
    paperheight=210mm,
    left=18mm,
    right=18mm,
    top=20mm,
    bottom=21mm,
    headheight=21pt,
    headsep=7mm,
    footskip=10mm
  }
\else\ifnovel@afive
  \geometry{
    paperwidth=148mm,
    paperheight=210mm,
    inner=21mm,
    outer=18mm,
    top=21mm,
    bottom=22mm,
    headheight=21pt,
    headsep=7mm,
    footskip=10mm
  }
\else\ifnovel@bfive
  \geometry{
    paperwidth=176mm,
    paperheight=250mm,
    inner=25mm,
    outer=21mm,
    top=25mm,
    bottom=26mm,
    headheight=21pt,
    headsep=8mm,
    footskip=11mm
  }
\else
  % 大32开（145mm × 210mm），经典中文文学平装书比例
  \geometry{
    paperwidth=145mm,
    paperheight=210mm,
    inner=20mm,
    outer=17mm,
    top=21mm,
    bottom=22mm,
    headheight=21pt,
    headsep=7mm,
    footskip=10mm
  }
\fi\fi\fi

% ======================================================================
% 4. 字体配置（自动检测思源宋体/黑体与衬线西文，并优雅回退）
% ======================================================================
\xeCJKsetup{
  PunctStyle = kaiming,
  CJKecglue  = {\hskip 0.14em plus 0.08em minus 0.04em}
}

% 西文字体（与中文衬线统一，纯开源）
\IfFontExistsTF{Noto Serif CJK SC}{%
  \setmainfont{Noto Serif CJK SC}[AutoFakeSlant]
}{\IfFontExistsTF{Libertinus Serif}{%
  \setmainfont{Libertinus Serif}[
    Ligatures = TeX,
    Numbers   = {Lining, Proportional}
  ]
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
  \def\novel@kaifontname{Source Han Serif CN Light}%
  \newCJKfontfamily\kaiti{Source Han Serif CN Light}[BoldFont=Source Han Serif CN Medium, AutoFakeBold=false]
}{\IfFontExistsTF{Noto Serif CJK SC Light}{%
  \def\novel@kaifontname{Noto Serif CJK SC Light}%
  \newCJKfontfamily\kaiti{Noto Serif CJK SC Light}[BoldFont=Noto Serif CJK SC Medium, AutoFakeBold=false]
}{\IfFontExistsTF{Noto Serif SC}{%
  \def\novel@kaifontname{Noto Serif SC}%
  \newCJKfontfamily\kaiti{Noto Serif SC}
}{%
  \def\novel@kaifontname{FandolSong}%
  \newCJKfontfamily\kaiti{FandolSong}
}}}

% 中文字体：纯开源衬线（SIL OFL 1.1 / GPL）
\IfFontExistsTF{Source Han Serif CN}{%
  \setCJKmainfont{Source Han Serif CN}[
    ItalicFont   = \novel@kaifontname,
    AutoFakeBold = false
  ]
  \newCJKfontfamily\noveltitlefont{Source Han Serif CN SemiBold}[
    BoldFont = SourceHanSerifCN-Bold.otf
  ]
  \newCJKfontfamily\novellightfont{Source Han Serif CN Light}
}{\IfFontExistsTF{Noto Serif CJK SC}{%
  \setCJKmainfont{Noto Serif CJK SC}[
    ItalicFont   = \novel@kaifontname,
    AutoFakeBold = false
  ]
  \newCJKfontfamily\noveltitlefont{Noto Serif CJK SC SemiBold}[
    BoldFont = Noto Serif CJK SC Bold
  ]
  \newCJKfontfamily\novellightfont{Noto Serif CJK SC Light}
}{\IfFontExistsTF{Noto Serif SC}{%
  \setCJKmainfont{Noto Serif SC}[
    ItalicFont   = \novel@kaifontname,
    AutoFakeBold = false
  ]
  \newCJKfontfamily\noveltitlefont{Noto Serif SC}
  \newCJKfontfamily\novellightfont{Noto Serif SC}
}{%
  \setCJKmainfont{FandolSong}[
    BoldFont   = FandolSong Bold,
    ItalicFont = FandolSong
  ]
  \newCJKfontfamily\noveltitlefont{FandolSong Bold}
  \newCJKfontfamily\novellightfont{FandolSong}
}}}

% 无衬线中文字体（纯开源，SIL OFL 1.1 / GPL）
\IfFontExistsTF{Source Han Sans CN}{%
  \setCJKsansfont{Source Han Sans CN}[
    BoldFont = Source Han Sans CN Medium
  ]
  \newCJKfontfamily\novelsans{Source Han Sans CN}[
    BoldFont = Source Han Sans CN Medium
  ]
}{\IfFontExistsTF{Noto Sans CJK SC}{%
  \setCJKsansfont{Noto Sans CJK SC}[
    BoldFont = Noto Sans CJK SC Medium
  ]
  \newCJKfontfamily\novelsans{Noto Sans CJK SC}[
    BoldFont = Noto Sans CJK SC Medium
  ]
}{\IfFontExistsTF{Noto Sans SC}{%
  \setCJKsansfont{Noto Sans SC}
  \newCJKfontfamily\novelsans{Noto Sans SC}
}{%
  \setCJKsansfont{FandolHei}
  \newCJKfontfamily\novelsans{FandolHei}
}}}

% 等宽中文字体（消除 \CJKttdefault 警告，纯开源）
\IfFontExistsTF{Source Han Sans CN}{%
  \setCJKmonofont{Source Han Sans CN}
}{\IfFontExistsTF{Noto Sans CJK SC}{%
  \setCJKmonofont{Noto Sans CJK SC}
}{\IfFontExistsTF{Noto Sans SC}{%
  \setCJKmonofont{Noto Sans SC}
}{%
  \setCJKmonofont{FandolFang}
}}}

\providecommand{\kaishu}{\kaiti}
\providecommand{\heiti}{\novelsans}

% 仿宋（备用，纯开源）
\IfFontExistsTF{FandolFang}{%
  \newCJKfontfamily\fangsong{FandolFang}
}{%
  \let\fangsong\kaiti
}

% 正文字号与行距（略小于10pt，舒展文学书行距）
\linespread{1.38}
\setlength{\parindent}{2em}
\setlength{\parskip}{0pt}
\renewcommand{\normalsize}{%
  \@setfontsize\normalsize{9.6pt}{12pt}%
  \abovedisplayskip 8pt plus 2pt minus 4pt
  \belowdisplayskip \abovedisplayskip
}
\normalsize

% 防止孤行与寡行
\clubpenalty=10000
\widowpenalty=10000
\displaywidowpenalty=10000
\raggedbottom

% ======================================================================
% 5. 色彩系统（克制的文学印刷色板）
% ======================================================================
\definecolor{novelink}{HTML}{1F1E1C}
\definecolor{novelmuted}{HTML}{6F6A63}
\definecolor{novelrule}{HTML}{CEC7BC}
\definecolor{novelpaper}{HTML}{FAF7F1}
\definecolor{novelcard}{HTML}{F6F2EB}
\definecolor{novelmsgleft}{HTML}{F2EFE9}

\ifnovel@mono
  \definecolor{novelaccent}{HTML}{2B2B2B}
  \definecolor{novelmsgright}{HTML}{E6E6E6}
\else\ifnovel@slate
  \definecolor{novelaccent}{HTML}{3B5163}
  \definecolor{novelmsgright}{HTML}{E7ECEF}
\else
  % 默认：朱砂暗红
  \definecolor{novelaccent}{HTML}{8C2D25}
  \definecolor{novelmsgright}{HTML}{F2E8E5}
\fi\fi

\AtBeginDocument{\color{novelink}}

% ======================================================================
% 6. 书籍元数据命令
% ======================================================================
\def\@noveltitle{未命名小说}
\def\@novelsubtitle{}
\def\@novelauthor{匿名}
\def\@novelenlabel{FICTION}
\def\@novelseries{MyNovels}
\def\@novelpublisher{MyNovels}
\def\@novelversion{第一版 · 2026 年}
\def\@novelyear{2026}
\def\@novelblurb{}
\def\@novelcolophonextra{}

\newcommand{\noveltitle}[1]{\def\@noveltitle{#1}}
\newcommand{\novelsubtitle}[1]{\def\@novelsubtitle{#1}}
\newcommand{\novelauthor}[1]{\def\@novelauthor{#1}}
\newcommand{\novelenlabel}[1]{\def\@novelenlabel{#1}}
\newcommand{\novelseries}[1]{\def\@novelseries{#1}}
\newcommand{\novelpublisher}[1]{\def\@novelpublisher{#1}}
\newcommand{\novelversion}[1]{\def\@novelversion{#1}}
\newcommand{\novelyear}[1]{\def\@novelyear{#1}}
\newcommand{\novelblurb}[1]{\def\@novelblurb{#1}}
\newcommand{\novelcolophonextra}[1]{\def\@novelcolophonextra{#1}}

% Hyperref 配置
\AtBeginDocument{%
  \hypersetup{
    hidelinks,
    bookmarksnumbered = true,
    bookmarksopen     = true,
    pdfauthor         = {\@novelauthor},
    pdftitle          = {\@noveltitle}
  }%
}

% ======================================================================
% 7. 装饰元素
% ======================================================================
\newcommand{\noveldiamond}[1][novelaccent]{%
  \tikz[baseline=-0.5ex]\fill[#1, rotate=45] (-0.42ex,-0.42ex) rectangle (0.42ex,0.42ex);%
}

\newcommand{\novelornamentrule}[1][0.42\textwidth]{%
  \par\noindent\makebox[\linewidth][c]{%
    \begin{tikzpicture}[baseline=-0.5ex]
      \draw[novelrule, line width=0.45pt] (-#1/2, 0) -- (-0.45em, 0);
      \fill[novelaccent, rotate=45] (-0.28ex,-0.28ex) rectangle (0.28ex,0.28ex);
      \draw[novelrule, line width=0.45pt] (0.45em, 0) -- (#1/2, 0);
    \end{tikzpicture}%
  }\par
}

% 场景分隔符
\newcommand{\scenebreak}{%
  \par\needspace{3\baselineskip}%
  \vspace{1.15\baselineskip}%
  \noindent\makebox[\textwidth][c]{%
    \begin{tikzpicture}[baseline=-0.5ex]
      \draw[novelrule, line width=0.4pt] (-1.8cm,0) -- (-0.9em,0);
      \fill[novelaccent, rotate=45] (-0.26ex,-0.26ex) rectangle (0.26ex,0.26ex);
      \draw[novelrule, line width=0.4pt] (0.9em,0) -- (1.8cm,0);
    \end{tikzpicture}%
  }\par\nopagebreak%
  \vspace{1.05\baselineskip}%
  \@afterindenttrue\@afterheading%
}

% ======================================================================
% 8. 页眉与页脚
% ======================================================================
\renewcommand{\chaptermark}[1]{%
  \markright{第\zhnumber{\thechapter}章\quad #1}%
}
\renewcommand{\sectionmark}[1]{}

\fancypagestyle{novelmain}{%
  \fancyhf{}%
  \if@twoside
    \fancyhead[CE]{{\fontsize{7.8pt}{10pt}\selectfont\color{novelmuted}\ziju{0.16}\@noveltitle}}%
    \fancyhead[CO]{{\fontsize{7.8pt}{10pt}\selectfont\color{novelmuted}\ziju{0.08}\rightmark}}%
  \else
    \fancyhead[C]{{\fontsize{7.8pt}{10pt}\selectfont\color{novelmuted}\ziju{0.10}\@noveltitle\quad·\quad\rightmark}}%
  \fi
  \fancyfoot[C]{{\fontsize{8pt}{10pt}\selectfont\color{novelmuted}—\ \thepage\ —}}%
  \renewcommand{\headrulewidth}{0.3pt}%
  \renewcommand{\headrule}{\hbox to\headwidth{\color{novelrule}\leaders\hrule height \headrulewidth\hfill}}%
  \renewcommand{\footrulewidth}{0pt}%
}

\fancypagestyle{chapterpage}{%
  \fancyhf{}%
  \fancyfoot[C]{{\fontsize{8pt}{10pt}\selectfont\color{novelmuted}—\ \thepage\ —}}%
  \renewcommand{\headrulewidth}{0pt}%
  \renewcommand{\footrulewidth}{0pt}%
}

% 覆盖 book 默认 plain 样式，确保章首页与正文页码样式一致
\fancypagestyle{plain}{%
  \fancyhf{}%
  \fancyfoot[C]{{\fontsize{8pt}{10pt}\selectfont\color{novelmuted}—\ \thepage\ —}}%
  \renewcommand{\headrulewidth}{0pt}%
  \renewcommand{\footrulewidth}{0pt}%
}

\fancypagestyle{frontplain}{%
  \fancyhf{}%
  \fancyfoot[C]{{\fontsize{8pt}{10pt}\selectfont\color{novelmuted}\thepage}}%
  \renewcommand{\headrulewidth}{0pt}%
  \renewcommand{\footrulewidth}{0pt}%
}

\pagestyle{novelmain}

% ======================================================================
% 9. 卷与章标题设计
% ======================================================================
\def\@novelpartquote{}
\newcommand{\novelpart}[3]{%
  \def\@novelpartquote{#3}%
  \ifnovel@screen\clearpage\else\cleardoublepage\fi
  \thispagestyle{empty}%
  \refstepcounter{part}%
  \addcontentsline{toc}{part}{\texorpdfstring{#1\quad #2}{#1 #2}}%
  \markboth{}{}%
  \vspace*{0.28\textheight}%
  \begin{center}
    {\fontsize{9pt}{12pt}\selectfont\novelsans\color{novelaccent}\ziju{0.35}#1\par}
    \vspace{1.2em}
    {\fontsize{21pt}{28pt}\selectfont\noveltitlefont\color{novelink}\ziju{0.18}#2\par}
    \vspace{1.6em}
    \novelornamentrule[0.36\textwidth]
    \ifx\@novelpartquote\@empty\else
      \vspace{1.8em}
      {\parbox{0.76\textwidth}{\centering\kaiti\fontsize{9.2pt}{16.5pt}\selectfont\color{novelmuted}#3}\par}
    \fi
  \end{center}
  \vfill
  \def\@novelpartquote{}%
  \ifnovel@screen\clearpage\else\cleardoublepage\fi
}

% 章标题（编号章）
\titleformat{\chapter}[display]
  {\centering\normalfont}
  {{\fontsize{8.8pt}{12pt}\selectfont\novelsans\color{novelaccent}\ziju{0.35}第\hspace{0.25em}\zhnumber{\thechapter}\hspace{0.25em}章}}
  {0.9em}
  {\noveltitlefont\fontsize{15.5pt}{22pt}\selectfont\color{novelink}\ziju{0.08}}
  [{\vspace{0.9em}\novelornamentrule[0.38\textwidth]}]

% 无编号章（目录、序言、后记）
\titleformat{name=\chapter,numberless}[display]
  {\centering\normalfont}
  {}
  {0pt}
  {\noveltitlefont\fontsize{15pt}{21pt}\selectfont\color{novelink}\ziju{0.25}}
  [{\vspace{0.8em}\novelornamentrule[0.32\textwidth]}]

\titlespacing*{\chapter}{0pt}{14mm}{12mm}

% 覆盖 chapter 以保证章首页使用 chapterpage 样式且首段缩进
\let\novel@origchapter\chapter
\renewcommand{\chapter}{%
  \@ifstar{\novel@starchapter}{\novel@regchapter}%
}
\newcommand{\novel@starchapter}[1]{%
  \ifnovel@screen\clearpage\else\cleardoublepage\fi
  \thispagestyle{chapterpage}%
  \novel@origchapter*{#1}%
  \@afterindenttrue\@afterheading
}
\newcommand{\novel@regchapter}[2][]{%
  \ifnovel@screen\clearpage\else\cleardoublepage\fi
  \thispagestyle{chapterpage}%
  \ifstrempty{#1}{\novel@origchapter{#2}}{\novel@origchapter[#1]{#2}}%
  \@afterindenttrue\@afterheading
}

% 目录项样式
\renewcommand{\contentsname}{目　录}

\titlecontents{part}[0pt]
  {\addvspace{1.2em}\noveltitlefont\fontsize{9.8pt}{15pt}\selectfont\color{novelaccent}}
  {}
  {}
  {}

\titlecontents{chapter}[0pt]
  {\addvspace{0.48em}\fontsize{9.4pt}{15pt}\selectfont\color{novelink}}
  {\makebox[4.6em][l]{\color{novelmuted}\fontsize{8.8pt}{14pt}\selectfont 第\zhnumber{\thecontentslabel}章}}
  {}
  {\titlerule*[0.6em]{\color{novelrule}\textperiodcentered}\contentspage}

% 确保目录内部不自动加粗标题且使用干净样式
\let\novel@origtoc\tableofcontents
\renewcommand{\tableofcontents}{%
  \ifnovel@screen\clearpage\else\cleardoublepage\fi
  \thispagestyle{frontplain}%
  \begingroup
    \renewcommand{\thispagestyle}[1]{}%
    \vspace*{14mm}%
    \begin{center}
      {\noveltitlefont\fontsize{15pt}{21pt}\selectfont\color{novelink}\ziju{0.35}目录\par}
      \vspace{0.8em}
      \novelornamentrule[0.32\textwidth]
    \end{center}
    \vspace{1.6em}
    \@starttoc{toc}%
  \endgroup
  \ifnovel@screen\clearpage\else\cleardoublepage\fi
}

% ======================================================================
% 10. 封面、扉页、版权页、题献页
% ======================================================================
\newcommand{\makecover}{%
  \thispagestyle{empty}%
  \begin{tikzpicture}[remember picture, overlay]
    % 暖白艺术纸底色
    \fill[novelpaper] (current page.south west) rectangle (current page.north east);
    % 双层细边框
    \draw[novelrule, line width=0.55pt]
      ([xshift=11mm,yshift=11mm]current page.south west)
      rectangle
      ([xshift=-11mm,yshift=-11mm]current page.north east);
    \draw[novelrule!70, line width=0.3pt]
      ([xshift=13mm,yshift=13mm]current page.south west)
      rectangle
      ([xshift=-13mm,yshift=-13mm]current page.north east);
    % 顶部居中的朱砂菱形装饰
    \path[fill=novelaccent]
      ([yshift=-11mm]current page.north)
      ++(0, 1.9mm) -- ++(1.9mm, -1.9mm) -- ++(-1.9mm, -1.9mm) -- ++(-1.9mm, 1.9mm) -- cycle;
  \end{tikzpicture}%
  \vspace*{0.13\textheight}%
  \begin{center}
    {\fontsize{7.5pt}{10pt}\selectfont\sffamily\color{novelaccent}\addfontfeature{LetterSpace=18}\@novelenlabel\par}
    \vspace{3.2em}
    {\fontsize{25pt}{36pt}\selectfont\noveltitlefont\color{novelink}\ziju{0.20}\@noveltitle\par}
    \ifx\@novelsubtitle\@empty\else
      \vspace{1.1em}
      {\fontsize{10.5pt}{16pt}\selectfont\kaiti\color{novelmuted}\ziju{0.12}\@novelsubtitle\par}
    \fi
    \vspace{2.0em}
    \novelornamentrule[0.34\textwidth]
    \vspace{2.4em}
    {\fontsize{10.5pt}{16pt}\selectfont\color{novelink}\ziju{0.20}\@novelauthor\quad{\color{novelmuted}\fontsize{8.5pt}{12pt}\selectfont 著}\par}
    \ifx\@novelblurb\@empty\else
      \vspace{0.16\textheight}
      {\parbox{0.68\textwidth}{\centering\kaiti\fontsize{8.8pt}{15.5pt}\selectfont\color{novelmuted}\@novelblurb}\par}
    \fi
    \vfill
    {\fontsize{7.8pt}{11pt}\selectfont\novelsans\color{novelmuted}\ziju{0.22}\@novelseries\par}
    \vspace*{0.05\textheight}
  \end{center}
  \clearpage
}

\newcommand{\maketitlepage}{%
  \ifnovel@screen\clearpage\else\cleardoublepage\fi
  \thispagestyle{empty}%
  \vspace*{0.24\textheight}%
  \begin{center}
    {\fontsize{20pt}{28pt}\selectfont\noveltitlefont\color{novelink}\ziju{0.18}\@noveltitle\par}
    \ifx\@novelsubtitle\@empty\else
      \vspace{0.9em}
      {\fontsize{9.6pt}{14pt}\selectfont\kaiti\color{novelmuted}\ziju{0.1}\@novelsubtitle\par}
    \fi
    \vspace{1.8em}
    \novelornamentrule[0.24\textwidth]
    \vspace{1.8em}
    {\fontsize{9.8pt}{14pt}\selectfont\color{novelink}\ziju{0.18}\@novelauthor\par}
  \end{center}
  \vfill
  \begin{center}
    {\fontsize{7.8pt}{11pt}\selectfont\novelsans\color{novelmuted}\ziju{0.18}\@novelpublisher\par}
  \end{center}
  \vspace*{0.04\textheight}
  \clearpage
}

\newcommand{\makecopyrightpage}{%
  \thispagestyle{empty}%
  \vspace*{\fill}
  \noindent\begin{minipage}{\textwidth}
    \color{novelmuted}\fontsize{7.6pt}{13.5pt}\selectfont
    \textcolor{novelink}{\noveltitlefont\fontsize{8.8pt}{14pt}\selectfont\@noveltitle}\par
    \ifx\@novelsubtitle\@empty\else
      \@novelsubtitle\par
    \fi
    \vspace{0.6em}
    \textcolor{novelrule}{\rule{\textwidth}{0.35pt}}\par
    \vspace{0.7em}
    \begin{tabular}{@{}l@{\hspace{1.2em}}l@{}}
      作　　者 & \@novelauthor \\
      版　　本 & \@novelversion \\
      排版工具 & Xe\LaTeX\ · MyNovels \texttt{novel.cls} \\
    \end{tabular}\par
    \ifx\@novelcolophonextra\@empty\else
      \vspace{0.3em}\@novelcolophonextra\par
    \fi
    \vspace{0.9em}
    \textbf{版权声明}\par
    版权所有 \textcopyright\ \@novelyear\ \@novelauthor。保留所有权利。未经作者事先书面许可，不得以任何形式复制、转载、修改、改编、翻译、分发本作品之全部或部分内容，亦不得用于任何商业用途。\par
    \vspace{0.5em}
    {\fontsize{7.1pt}{11.8pt}\selectfont
    Copyright \textcopyright\ \@novelyear\ \@novelauthor. All Rights Reserved. No part of this publication may be reproduced, distributed, modified, or transmitted in any form or by any means without the prior written permission of the author.\par}
  \end{minipage}
  \vspace*{0.04\textheight}
  \clearpage
}

\newcommand{\makededication}[1]{%
  \ifnovel@screen\clearpage\else\cleardoublepage\fi
  \thispagestyle{empty}%
  \vspace*{0.33\textheight}%
  \begin{center}
    {\parbox{0.72\textwidth}{\centering\kaiti\fontsize{9.6pt}{17pt}\selectfont\color{novelmuted}#1}\par}
  \end{center}
  \vfill
  \clearpage
}

% ======================================================================
% 11. 小说常用排版命令与环境
% ======================================================================

% 章节引文（epigraph）
\newcommand{\epigraph}[2]{%
  \par\vspace{-0.3em}%
  \noindent\makebox[\textwidth][c]{%
    \begin{minipage}{0.82\textwidth}
      \raggedright
      \setlength{\parindent}{0pt}%
      \kaiti\fontsize{8.8pt}{15.5pt}\selectfont\color{novelmuted}%
      #1\par
      \vspace{0.35em}%
      {\raggedleft\fontsize{8pt}{12pt}\selectfont #2\par}%
    \end{minipage}%
  }\par
  \vspace{1.2em}%
  \@afterindenttrue\@afterheading
}

% 信件 / 日记 / 纸条环境
\newtcolorbox{storyletter}[2][]{
  enhanced,
  breakable,
  lines before break = 4,
  pad at break*      = 2mm,
  colback            = novelcard,
  colframe     = novelcard,
  borderline west = {1.3pt}{0pt}{novelaccent!55},
  boxrule      = 0pt,
  arc          = 0pt,
  left         = 12pt,
  right        = 12pt,
  top          = 10pt,
  bottom       = 10pt,
  before skip  = 1.1\baselineskip,
  after skip   = 1.1\baselineskip,
  fontupper    = {\kaiti\fontsize{9.2pt}{15.8pt}\selectfont\color{novelink}},
  before upper = {%
    \setlength{\parindent}{2em}%
    \setlength{\parskip}{0.25em}%
    \ifstrempty{#1}{}{\noindent\textbf{#1}\par\vspace{0.35em}}%
  },
  after upper  = {%
    \ifstrempty{#2}{}{%
      \par\vspace{0.6em}\noindent\hfill\begin{tabular}{@{}r@{}}#2\end{tabular}%
    }%
  }
}

% 回忆 / 梦境 / 内心独白环境
\newtcolorbox{flashback}{
  enhanced,
  breakable,
  colback      = white,
  colframe     = white,
  borderline west = {0.9pt}{0pt}{novelrule},
  boxrule      = 0pt,
  arc          = 0pt,
  left         = 12pt,
  right        = 8pt,
  top          = 3pt,
  bottom       = 3pt,
  before skip  = 1.0\baselineskip,
  after skip   = 1.0\baselineskip,
  fontupper    = {\kaiti\fontsize{9.2pt}{15.8pt}\selectfont\color{novelmuted}},
  before upper = {\setlength{\parindent}{2em}}
}

% 短信 / 聊天记录 / 无线电通话环境（默认整段不跨页，避免对话被截断）
\newenvironment{messagelog}{%
  \par\vspace{0.9\baselineskip}%
  \begin{tcolorbox}[
    enhanced,
    breakable    = false,
    colback      = white,
    colframe     = novelrule,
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
    {\novelsans\fontsize{6.9pt}{9pt}\selectfont\color{novelmuted}#1\quad#2}\par
    \vspace{1.5pt}
    \begin{tcolorbox}[
      enhanced, colback=novelmsgleft, colframe=novelmsgleft,
      boxrule=0pt, arc=3pt, left=7pt, right=7pt, top=4pt, bottom=4pt,
      before skip=0pt, after skip=0pt,
      fontupper={\fontsize{8.8pt}{13.5pt}\selectfont\color{novelink}}
    ]#3\end{tcolorbox}
  \end{minipage}\par\vspace{5pt}%
}

\newcommand{\msgright}[3]{%
  \noindent\hfill\begin{minipage}{0.82\linewidth}
    {\hfill\novelsans\fontsize{6.9pt}{9pt}\selectfont\color{novelmuted}#2\quad#1}\par
    \vspace{1.5pt}
    \begin{tcolorbox}[
      enhanced, colback=novelmsgright, colframe=novelmsgright,
      boxrule=0pt, arc=3pt, left=7pt, right=7pt, top=4pt, bottom=4pt,
      before skip=0pt, after skip=0pt,
      fontupper={\fontsize{8.8pt}{13.5pt}\selectfont\color{novelink}}
    ]#3\end{tcolorbox}
  \end{minipage}\par\vspace{5pt}%
}

% 脚注样式优化
\renewcommand{\footnoterule}{%
  \kern -3pt
  {\color{novelrule}\hrule width 0.28\textwidth height 0.35pt}
  \kern 4pt
}
\renewcommand{\footnotesize}{%
  \@setfontsize\footnotesize{7.6pt}{11.8pt}%
}
\setlength{\footnotemargin}{1.1em}
\setlength{\footnotesep}{0.5\baselineskip}

% 保证正文环境结束后首段自动缩进
\AfterEndEnvironment{storyletter}{\@afterindenttrue\@afterheading}
\AfterEndEnvironment{flashback}{\@afterindenttrue\@afterheading}

\endinput
