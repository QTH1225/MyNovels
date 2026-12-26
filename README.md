# MyNovels

个人小说创作、归档与 XeLaTeX 排版书架（**笔名：微命书生 / Yana · QTH1225**）。成品 PDF 直接放在仓库一级目录，按 **`篇幅-题材-名称.pdf`** 命名，打开仓库即可阅读或预览。

## 已发布作品

| 作品 | 篇幅 | 题材 | 在线阅读 | 说明 |
| --- | --- | --- | --- | --- |
| **《她会来的》** | 短篇 | 荒诞 | [PDF](./短篇-荒诞-她会来的.pdf) · [正文](./works/短篇-荒诞-她会来的/manuscript.md) | 城西老桥下，穿粗布衣裳的男生与一棵歪脖子老柳树（署名：微命书生，共 8 页，含可跳转 `[1]`/`[2]` 注释页） |

## 创作中（草稿箱）

| 篇目 | 拟定归类 | 当前进度 | 链接 |
| --- | --- | --- | --- |
| 《墓中珍宝》 | 短篇 · 寓言 | 初稿已扩写，待审校与排版 | [drafts/01-墓中珍宝/](./drafts/01-墓中珍宝/) |

## 目录结构

```text
MyNovels/
├── 短篇-荒诞-她会来的.pdf    # 成品 PDF（一级目录直出，按 篇幅-题材-名称.pdf 命名）
├── works/                    # 已公开定稿作品源文件（与 PDF 同名，含 Markdown 正文 + XeLaTeX 工程）
│   └── 短篇-荒诞-她会来的/
│       ├── manuscript.md     # 终定正文（单一编辑源）
│       ├── original.md       # 博客原稿留档
│       └── tex/              # 排版源码（main.tex / story.tex / novel-short.cls）
├── drafts/                   # 创作与扩写中的草稿
│   └── 01-墓中珍宝/
├── TeX/                      # 三套通用中文小说 LaTeX 排版模板（short / novella / long，纯开源字体）
├── .gitignore
├── LICENSE                   # 保留全部版权（All Rights Reserved）
└── README.md
```

## 快速编译

需使用 **XeLaTeX**（推荐 TeX Live 2023+）：

```powershell
# 编译三套公共模板
cd TeX
.\build.ps1                    # 编译全部三套模板
.\build.ps1 -Template short    # 仅编译短篇
.\build.ps1 -Template novella  # 仅编译中长篇
.\build.ps1 -Template long     # 仅编译长篇
.\build.ps1 -Clean             # 清理辅助文件
```

编译单篇作品（示例）：

```bash
cd works/短篇-荒诞-她会来的/tex
xelatex main.tex
xelatex main.tex
cp main.pdf ../../../短篇-荒诞-她会来的.pdf
```

各模板详细选项、纯开源字体策略与环境说明见 [TeX/README.md](./TeX/README.md)。

## 版权声明

本仓库中的全部内容（包括但不限于小说正文、设定资料、成品 PDF 及 `TeX/` 排版模板）均为作者 **微命书生（Yana / QTH1225）** 原创作品，采用 **保留所有权利（All Rights Reserved）**。未经作者事先书面许可，禁止复制、转载、修改、改编、分发、商业使用或用于 AI 模型训练。

完整条款请见 [LICENSE](./LICENSE)。
