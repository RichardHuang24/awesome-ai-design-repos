# Awesome AI Design Repos

> 让 AI 编程 Agent（Claude Code、Codex、Cursor 等）做出好看界面的开源仓库清单。
> A curated list of 71 open-source repos that help AI coding agents build well-designed interfaces.

现在的模型写页面代码已经够快，成品之间的差距主要在审美和动效。这份清单把相关的开源仓库按用途分成 11 类：从直接装给 Agent 的设计 Skill，到组件库、动效库、加载动画和视觉素材。

用法很简单：**与其跟 AI 说“做得高级一点”，不如把对应仓库的链接直接丢给它。**

星标数为 2026-12-23 的数据，仅供参考。

## 目录

- [快速开始](#快速开始)
- [1. 审美与设计规范 Skill](#1-审美与设计规范-skill)
- [2. 单一任务 Skill](#2-单一任务-skill)
- [3. 架构设计与图表](#3-架构设计与图表)
- [4. 设计工具与设计稿转代码](#4-设计工具与设计稿转代码)
- [5. 基础组件与样式](#5-基础组件与样式)
- [6. 动效组件库](#6-动效组件库)
- [7. 按钮与微交互](#7-按钮与微交互)
- [8. 加载动画](#8-加载动画)
- [9. 动画引擎与代码做视频](#9-动画引擎与代码做视频)
- [10. 视觉素材](#10-视觉素材)
- [11. 组件预览与界面测试](#11-组件预览与界面测试)
- [来源](#来源)

## 快速开始

只想先动手的话，装这三个就够：

```bash
# 整体审美：让 Agent 先定视觉方向，再动手
npx skills add Leonxlnx/taste-skill --skill design-taste-frontend

# 成品评审：检查并精修已有页面
npx impeccable install

# 动效手感：缓动曲线和时长
npx skills@latest add emilkowalski/skills
```

基础组件用 [shadcn/ui](https://github.com/shadcn-ui/ui) + [Tailwind CSS](https://github.com/tailwindlabs/tailwindcss)，需要具体动效时，从第 6、7 类里挑喜欢的组件把链接给 Agent。

## 1. 审美与设计规范 Skill

装给 Agent，直接提升它的设计判断。

| 仓库 | ⭐ | 用途 |
|---|---|---|
| [anthropics/skills](https://github.com/anthropics/skills) | 211k | Anthropic 官方 Skill 库，其中 `frontend-design` 专门防止界面长得像模板 |
| [nextlevelbuilder/ui-ux-pro-max-skill](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill) | 168k | 按行业和产品风格生成整套配色、字体、界面规范 |
| [Leonxlnx/taste-skill](https://github.com/Leonxlnx/taste-skill) | 133k | 让 Agent 做艺术指导：找参考图、定方向、在浏览器里自查 |
| [pbakaus/impeccable](https://github.com/pbakaus/impeccable) | 130k | 给 Agent 一套设计词汇，可对已有页面做评审、精修，并扫描“AI 味” |
| [Nutlope/hallmark](https://github.com/Nutlope/hallmark) | 72k | 专治千篇一律的 AI 布局 |
| [emilkowalski/skills](https://github.com/emilkowalski/skills) | 68k | Emil Kowalski 写的动效 Skill，管缓动曲线和时长，含 React Native 版 |
| [google-labs-code/stitch-skills](https://github.com/google-labs-code/stitch-skills) | 19k | 配合 Google Stitch 的 MCP 使用 |
| [jakubkrehel/skills](https://github.com/jakubkrehel/skills) | 15k | 17 个细分 Skill：排版、配色、布局、无障碍、界面文案、各屏宽审查 |

## 2. 单一任务 Skill

每个只解决一件具体的事。

| 仓库 | ⭐ | 用途 |
|---|---|---|
| [JCodesMore/ai-website-cloner-template](https://github.com/JCodesMore/ai-website-cloner-template) | 41k | 一条命令让 Agent 克隆任意网站 |
| [zarazhangrui/frontend-slides](https://github.com/zarazhangrui/frontend-slides) | 35k | 用 HTML 做带动效的演示文稿 |
| [oso95/scroll-world](https://github.com/oso95/scroll-world) | 12k | 把品牌落地页做成可滚动的 3D 世界 |
| [ParthJadhav/app-store-screenshots](https://github.com/ParthJadhav/app-store-screenshots) | 8.4k | 生成 App Store 上架截图 |
| [nateherkai/scroll-craft](https://github.com/nateherkai/scroll-craft) | 6.7k | 做沉浸式滚动叙事网站 |

## 3. 架构设计与图表

| 仓库 | ⭐ | 用途 |
|---|---|---|
| [addyosmani/agent-skills](https://github.com/addyosmani/agent-skills) | 126k | 26 个工程 Skill，含前端组件架构、API 与接口设计、架构决策记录 |
| [tt-a1i/archify](https://github.com/tt-a1i/archify) | 114k | 把想法、方案或代码库变成交互式架构图，10 种图，带架构诊断 |
| [cathrynlavery/diagram-design](https://github.com/cathrynlavery/diagram-design) | 84k | 54 种出版级图表，输出独立 HTML + SVG |

## 4. 设计工具与设计稿转代码

| 仓库 | ⭐ | 用途 |
|---|---|---|
| [nexu-io/open-design](https://github.com/nexu-io/open-design) | 113k | 本地优先的 AI 设计工作台：原型、网站、App、演示、动效 |
| [penpot/penpot](https://github.com/penpot/penpot) | 64k | 开源的 Figma 替代品，可导出代码和设计变量 |
| [superdesigndev/superdesign](https://github.com/superdesigndev/superdesign) | 7.7k | 开源的产品设计 Agent，装在 IDE 里 |
| [bernaferrari/FigmaToCode](https://github.com/bernaferrari/FigmaToCode) | 5.3k | Figma 插件，转成 HTML、Tailwind、Flutter、SwiftUI（GPL-3.0 协议） |

## 5. 基础组件与样式

| 仓库 | ⭐ | 用途 |
|---|---|---|
| [shadcn-ui/ui](https://github.com/shadcn-ui/ui) | 131k | 把组件源码拷进项目里改 |
| [tailwindlabs/tailwindcss](https://github.com/tailwindlabs/tailwindcss) | 99k | 原子化 CSS 框架 |
| [floating-ui/floating-ui](https://github.com/floating-ui/floating-ui) | 33k | 弹层、提示、下拉菜单的定位 |
| [recharts/recharts](https://github.com/recharts/recharts) | 28k | React 图表 |
| [lucide-icons/lucide](https://github.com/lucide-icons/lucide) | 27k | 2000+ 风格统一的图标 |
| [radix-ui/primitives](https://github.com/radix-ui/primitives) | 20k | 无样式、无障碍的底层组件 |
| [clauderic/dnd-kit](https://github.com/clauderic/dnd-kit) | 18k | 拖拽 |
| [emilkowalski/sonner](https://github.com/emilkowalski/sonner) | 14k | 通知提示（toast） |

## 6. 动效组件库

| 仓库 | ⭐ | 用途 |
|---|---|---|
| [DavidHDev/react-bits](https://github.com/DavidHDev/react-bits) | 55k | 文字、背景、交互动效，量最大 |
| [magicuidesign/magicui](https://github.com/magicuidesign/magicui) | 24k | 落地页用的动画组件和特效 |
| [uiverse-io/galaxy](https://github.com/uiverse-io/galaxy) | 16k | 社区贡献的纯 CSS / Tailwind 元素库 |
| [nolly-studio/cult-ui](https://github.com/nolly-studio/cult-ui) | 8.2k | 150+ 基于 shadcn 的动画组件 |
| [MengTo/threeui](https://github.com/MengTo/threeui) | 7.9k | 3D 交互组件 |
| [ibelick/motion-primitives](https://github.com/ibelick/motion-primitives) | 7.3k | 微交互动画套件 |
| [imskyleen/animate-ui](https://github.com/imskyleen/animate-ui) | 5.5k | 自带动画的组件，用 shadcn CLI 安装 |
| [educlopez/smoothui](https://github.com/educlopez/smoothui) | 1.2k | 平滑动画组件 |

## 7. 按钮与微交互

| 仓库 | ⭐ | 用途 |
|---|---|---|
| [IanLunn/Hover](https://github.com/IanLunn/Hover) | 29k | 一整套 CSS 悬停效果 |
| [guillermolg00/morphicons](https://github.com/guillermolg00/morphicons) | 3.3k | 图标之间的变形过渡，约 7KB |
| [thedevelobear/react-rewards](https://github.com/thedevelobear/react-rewards) | 1.7k | 撒花、表情等奖励反馈 |
| [rcaferati/react-awesome-button](https://github.com/rcaferati/react-awesome-button) | 1.3k | 3D 按钮，带进度状态 |
| [ddoemonn/interior](https://github.com/ddoemonn/interior) | 1.3k | 点击后半秒内的反馈动效 |
| [codrops/MagneticButtons](https://github.com/codrops/MagneticButtons) | 486 | 磁吸按钮示例 |
| [matinmonshizadeh/animation-handbook](https://github.com/matinmonshizadeh/animation-handbook) | 251 | 176 种网页动画，每个带演示和现成提示词 |

## 8. 加载动画

| 仓库 | ⭐ | 用途 |
|---|---|---|
| [tobiasahlin/SpinKit](https://github.com/tobiasahlin/SpinKit) | 19k | 经典 CSS 加载指示器 |
| [ConnorAtherton/loaders.css](https://github.com/ConnorAtherton/loaders.css) | 10k | 纯 CSS 加载动画 |
| [lukehaas/css-loaders](https://github.com/lukehaas/css-loaders) | 7.1k | CSS 转圈合集 |
| [n3r4zzurr0/svg-spinners](https://github.com/n3r4zzurr0/svg-spinners) | 7.1k | 24×24 的 SVG 转圈 |
| [SamHerbert/SVG-Loaders](https://github.com/SamHerbert/SVG-Loaders) | 7.0k | 纯 SVG 加载图标 |
| [dvtng/react-loading-skeleton](https://github.com/dvtng/react-loading-skeleton) | 4.2k | 自适应骨架屏 |
| [davidhu2000/react-spinners](https://github.com/davidhu2000/react-spinners) | 3.4k | React 加载组件 |
| [GriffinJohnston/ldrs](https://github.com/GriffinJohnston/ldrs) | 2.3k | 现代极简风加载器 |

其中几个老牌仓库已多年没更新，但纯 CSS / SVG 不影响使用。

## 9. 动画引擎与代码做视频

| 仓库 | ⭐ | 用途 |
|---|---|---|
| [juliangarnier/anime](https://github.com/juliangarnier/anime) | 76k | 通用 JavaScript 动画引擎 |
| [ManimCommunity/manim](https://github.com/ManimCommunity/manim) | 45k | Python 数学和原理讲解动画 |
| [motiondivision/motion](https://github.com/motiondivision/motion) | 37k | React 动画的主流选择（原 Framer Motion） |
| [airbnb/lottie-web](https://github.com/airbnb/lottie-web) | 33k | 播放 After Effects 导出的动画 |
| [blender/blender](https://github.com/blender/blender) | 24k | Blender 官方镜像 |
| [motion-canvas/motion-canvas](https://github.com/motion-canvas/motion-canvas) | 22k | 用代码做讲解动画 |
| [konvajs/konva](https://github.com/konvajs/konva) | 15k | Canvas 框架，做编辑器、白板、图表 |
| [remotion-dev/skills](https://github.com/remotion-dev/skills) | 10k | [Remotion](https://github.com/remotion-dev/remotion)（用 React 写视频）的官方 Skill |
| [jonobr1/two.js](https://github.com/jonobr1/two.js) | 9.2k | 二维绘图 API |
| [CreateJS/TweenJS](https://github.com/CreateJS/TweenJS) | 3.9k | 补间动画 |
| [franciscop/ola](https://github.com/franciscop/ola) | 2.3k | 数值平滑插值 |
| [lume/lume](https://github.com/lume/lume) | 1.9k | 用 HTML 标签写 GPU 3D |
| [jeremyckahn/shifty](https://github.com/jeremyckahn/shifty) | 1.9k | 轻量补间引擎 |
| [mattdesl/gifenc](https://github.com/mattdesl/gifenc) | 724 | 快速 GIF 编码 |

## 10. 视觉素材

| 仓库 | ⭐ | 用途 |
|---|---|---|
| [microsoft/fluentui-emoji](https://github.com/microsoft/fluentui-emoji) | 10k | 微软的 emoji 套件 |
| [kepano/flexoki](https://github.com/kepano/flexoki) | 4.0k | 墨水质感的配色方案 |
| [rektdeckard/departure-mono](https://github.com/rektdeckard/departure-mono) | 3.8k | 像素风等宽字体 |
| [megh-bari/pattern-craft](https://github.com/megh-bari/pattern-craft) | 3.1k | 可复制的背景纹理和渐变 |

## 11. 组件预览与界面测试

| 仓库 | ⭐ | 用途 |
|---|---|---|
| [microsoft/playwright](https://github.com/microsoft/playwright) | 103k | 浏览器自动化，让 Agent 截图自查界面 |
| [storybookjs/storybook](https://github.com/storybookjs/storybook) | 92k | 隔离预览和测试组件 |

## 来源

清单整理自 X 上的这些推荐帖，感谢原作者：

- [@awe0_io：8 个按钮交互库](https://x.com/awe0_io/status/2135239681390592237)
- [@awe0_io：8 个加载动画库](https://x.com/awe0_io/status/2134937735714730399)
- [@theozguratillay：15 个设计仓库](https://x.com/theozguratillay/status/2135284213494726820)
- [@jackluos3lpo：6 个前端 UI 库](https://x.com/jackluos3lpo/status/2134911869416808690)
- [@Ethanm876：14 个动画仓库](https://x.com/Ethanm876/status/2132726287588548924)
- [@iskunzhenbai：10 个设计 Skill](https://x.com/iskunzhenbai/status/2132662986229907735)
- [@double_burger_2：17 个前端仓库](https://x.com/double_burger_2/status/2127367679514394754)
- [@shanyanggm：10 个免费开源项目](https://x.com/shanyanggm/status/2098941338297458746)

每个仓库的许可协议各不相同，商用前请查看原仓库。
