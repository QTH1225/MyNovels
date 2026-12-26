# MyNovels

个人小说创作、归档与 LaTeX 排版仓库。

## 目录结构

```text
MyNovels/
├── TeX/                    # 中文小说 LaTeX 排版模板集（三套独立模板）
│   ├── README.md           # 模板选型对比与使用说明
│   ├── build.ps1           # 统一编译脚本（short | novella | long | all）
│   ├── short/              # 短篇小说模板（文学期刊风 · 青灰黛蓝）
│   ├── novella/            # 中长篇小说模板（大 32 开平装书风 · 朱砂暗红）
│   └── long/               # 长篇小说模板（小 16 开多卷精装风 · 松烟墨绿）
├── .gitignore
├── LICENSE                 # 保留全部版权（All Rights Reserved）
└── README.md
```

> 后续新增作品时，可直接在本仓库根目录下按书名创建子目录存放原稿、设定与导出文件，并按篇幅复制 `TeX/` 中对应的模板开始排版。

## 快速编译

需使用 **XeLaTeX**（推荐 TeX Live 2023+）：

```powershell
cd TeX
.\build.ps1                    # 编译全部三套模板
.\build.ps1 -Template short    # 仅编译短篇
.\build.ps1 -Template novella  # 仅编译中长篇
.\build.ps1 -Template long     # 仅编译长篇
.\build.ps1 -Clean             # 清理辅助文件
```

各模板详细选项、字体策略与环境说明见 [TeX/README.md](./TeX/README.md)。

## 版权声明

本仓库中的全部内容（包括但不限于小说正文、设定资料及 `TeX/` 排版模板）均为作者 **Yana (QTH1225)** 原创作品，采用 **保留所有权利（All Rights Reserved）**。未经作者事先书面许可，禁止复制、转载、修改、改编、分发、商业使用或用于 AI 模型训练。

完整条款请见 [LICENSE](./LICENSE)。
