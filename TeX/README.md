# MyNovels 小说 LaTeX 排版模板集

提供三套**完全独立、开箱即用**的中文小说 XeLaTeX 排版模板，按篇幅与装帧风格区分，可直接复制任意子目录用于独立写作或上传 Overleaf。

## 模板对比与选型

| 目录 | 适用篇幅 | 默认开本 | 默认配色 | 装帧与结构特色 |
| :--- | :--- | :--- | :--- | :--- |
| [`short/`](./short/) | **短篇小说**（约 3,000–1.5 万字） | A5（`148×210mm`，单面） | 青灰黛蓝（`slate`） | 文学期刊风，无封面、无空白页，首页即入正文；含题头导语、分节标（一/二/三）、完结标与文末创作手记 |
| [`novella/`](./novella/) | **中长篇小说**（约 2–12 万字） | 大 32 开（`145×210mm`，双面） | 朱砂暗红（`cinnabar`） | 暖白艺术纸平装书风；含封面、扉页、版权页、题献、目录、分卷页、章节引文、信件、回忆、短信记录与后记 |
| [`long/`](./long/) | **长篇小说**（10 万字以上 / 多卷） | 小 16 开 Royal（`152×228mm`，双面） | 松烟墨绿（`forest`） | 精装布面封面（深森绿 + 哑金框）；含半书名页、总目、**主要人物表**、**序幕 / 间章 / 尾声**、**分卷页眉动态联动**、**编年时间线**与**设定词典附录** |

## 一键编译

需安装 **TeX Live 2023+** 并使用 **XeLaTeX** 引擎：

```powershell
cd TeX
.\build.ps1                    # 编译全部三套模板
.\build.ps1 -Template short    # 仅编译短篇模板（单遍）
.\build.ps1 -Template novella  # 仅编译中长篇模板（两遍）
.\build.ps1 -Template long     # 仅编译长篇模板（两遍）
.\build.ps1 -Clean             # 清理全部辅助文件
```

也可直接进入任意模板目录手动连续运行 2 遍 `xelatex`：

```bash
xelatex main.tex
xelatex main.tex
```

## 通用字体策略（纯开源 / 可公开分发与出版）

三套模板仅探测开源可商用字体（**SIL OFL 1.1 / GPL**），剔除了 `STKaiti` / `KaiTi` / `SimSun` / `Microsoft YaHei` / `FZKai` 等专有商业字体回退，确保生成的 PDF 可安心嵌入字体并用于公开展示或出版：

* **正文中文 / 衬线西文**：`Source Han Serif CN` → `Noto Serif CJK SC` → `Noto Serif SC` → `FandolSong`
* **副标题 / 导语 / 引文（同族细衬线）**：`Source Han Serif CN Light` → `Noto Serif CJK SC Light` → `Noto Serif SC` → `FandolSong`
* **辅助无衬线**：`Source Han Sans CN` → `Noto Sans CJK SC` → `Noto Sans SC` → `FandolHei`
* **备用西文衬线**：`Libertinus Serif` → `TeX Gyre Pagella`

## 各模板常用选项

* **`short/novel-short.cls`**：开本 `a5` / `32mo` / `screen`；配色 `slate` / `cinnabar` / `forest` / `mono`
* **`novella/novel.cls`**：开本 `32mo` / `a5` / `b5` / `screen`；配色 `cinnabar` / `slate` / `mono`；装帧 `twoside` / `oneside`、`openright` / `openany`
* **`long/novel-long.cls`**：开本 `royal` / `32mo` / `a5` / `b5` / `screen`；配色 `forest` / `indigo` / `cinnabar` / `mono`；装帧 `twoside` / `oneside`、`openright` / `openany`
