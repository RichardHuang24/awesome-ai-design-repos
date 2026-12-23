# Awesome AI Design Repos

> A curated list of 71 open-source repos that help AI coding agents (Claude Code, Codex, Cursor and others) build well-designed interfaces.
> 让 AI 编程 Agent 做出好看界面的 71 个开源仓库。

Models already write page code fast enough. What separates one result from another is taste and motion. This list sorts the relevant open-source repos into 11 categories by what they are for: design skills you install into an agent, component libraries, motion libraries, loaders and visual assets.

How to use it: **instead of telling your agent to "make it look premium", hand it the link to the repo you want it to use.**

Star counts are from 2026-12-23 and are only a rough guide.

## Contents

- [Quick start](#quick-start)
- [1. Taste and design-system skills](#1-taste-and-design-system-skills)
- [2. Single-purpose skills](#2-single-purpose-skills)
- [3. Architecture and diagrams](#3-architecture-and-diagrams)
- [4. Design tools and design-to-code](#4-design-tools-and-design-to-code)
- [5. Base components and styling](#5-base-components-and-styling)
- [6. Animated component libraries](#6-animated-component-libraries)
- [7. Buttons and micro-interactions](#7-buttons-and-micro-interactions)
- [8. Loaders](#8-loaders)
- [9. Animation engines and video in code](#9-animation-engines-and-video-in-code)
- [10. Visual assets](#10-visual-assets)
- [11. Component preview and UI testing](#11-component-preview-and-ui-testing)
- [Sources](#sources)

## Quick start

If you only want to get going, these three are enough:

```bash
# Overall taste: the agent sets a visual direction before it builds
npx skills add Leonxlnx/taste-skill --skill design-taste-frontend

# Review: critique and polish pages you already have
npx impeccable install

# Motion feel: easing curves and durations
npx skills@latest add emilkowalski/skills
```

Use [shadcn/ui](https://github.com/shadcn-ui/ui) with [Tailwind CSS](https://github.com/tailwindlabs/tailwindcss) for base components. When you need a specific effect, pick a component from categories 6 and 7 and give your agent the link.

## 1. Taste and design-system skills

Install these into your agent to improve its design judgment.

| Repo | ⭐ | What it does |
|---|---|---|
| [anthropics/skills](https://github.com/anthropics/skills) | 211k | Anthropic's official skill library; `frontend-design` keeps interfaces from looking like templates |
| [nextlevelbuilder/ui-ux-pro-max-skill](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill) | 168k | Generates a full palette, type and UI system by industry and product style |
| [Leonxlnx/taste-skill](https://github.com/Leonxlnx/taste-skill) | 133k | Art direction for agents: reference images, a visual direction and a browser check |
| [pbakaus/impeccable](https://github.com/pbakaus/impeccable) | 130k | A design vocabulary for agents; critiques and polishes existing pages and detects AI slop |
| [Nutlope/hallmark](https://github.com/Nutlope/hallmark) | 72k | Breaks the generic AI layout |
| [emilkowalski/skills](https://github.com/emilkowalski/skills) | 68k | Emil Kowalski's motion skills: easing and duration choices, with a React Native version |
| [google-labs-code/stitch-skills](https://github.com/google-labs-code/stitch-skills) | 19k | Skills for the Google Stitch MCP server |
| [jakubkrehel/skills](https://github.com/jakubkrehel/skills) | 15k | 17 focused skills: typography, color, layout, accessibility, UI copy, viewport audits |

## 2. Single-purpose skills

Each one solves one specific job.

| Repo | ⭐ | What it does |
|---|---|---|
| [JCodesMore/ai-website-cloner-template](https://github.com/JCodesMore/ai-website-cloner-template) | 41k | Clones any website with one command |
| [zarazhangrui/frontend-slides](https://github.com/zarazhangrui/frontend-slides) | 35k | Animated slide decks in HTML |
| [oso95/scroll-world](https://github.com/oso95/scroll-world) | 12k | Turns a brand landing page into a scrollable 3D world |
| [ParthJadhav/app-store-screenshots](https://github.com/ParthJadhav/app-store-screenshots) | 8.4k | Generates App Store screenshots |
| [nateherkai/scroll-craft](https://github.com/nateherkai/scroll-craft) | 6.7k | Immersive scroll-driven websites |

## 3. Architecture and diagrams

| Repo | ⭐ | What it does |
|---|---|---|
| [addyosmani/agent-skills](https://github.com/addyosmani/agent-skills) | 126k | 26 engineering skills, including frontend component architecture, API and interface design, and architecture decision records |
| [tt-a1i/archify](https://github.com/tt-a1i/archify) | 114k | Turns an idea, plan or codebase into an interactive architecture diagram; 10 diagram types plus architecture diagnosis |
| [cathrynlavery/diagram-design](https://github.com/cathrynlavery/diagram-design) | 84k | 54 editorial-quality diagram types as self-contained HTML + SVG |

## 4. Design tools and design-to-code

| Repo | ⭐ | What it does |
|---|---|---|
| [nexu-io/open-design](https://github.com/nexu-io/open-design) | 113k | Local-first AI design workspace: prototypes, websites, apps, decks, motion |
| [penpot/penpot](https://github.com/penpot/penpot) | 64k | Open-source Figma alternative that exports code and design tokens |
| [superdesigndev/superdesign](https://github.com/superdesigndev/superdesign) | 7.7k | Open-source product design agent that runs in your IDE |
| [bernaferrari/FigmaToCode](https://github.com/bernaferrari/FigmaToCode) | 5.3k | Figma plugin that outputs HTML, Tailwind, Flutter and SwiftUI (GPL-3.0) |

## 5. Base components and styling

| Repo | ⭐ | What it does |
|---|---|---|
| [shadcn-ui/ui](https://github.com/shadcn-ui/ui) | 131k | Components you copy into your project as source and edit |
| [tailwindlabs/tailwindcss](https://github.com/tailwindlabs/tailwindcss) | 99k | Utility-first CSS framework |
| [floating-ui/floating-ui](https://github.com/floating-ui/floating-ui) | 33k | Positioning for popovers, tooltips and dropdowns |
| [recharts/recharts](https://github.com/recharts/recharts) | 28k | React charts |
| [lucide-icons/lucide](https://github.com/lucide-icons/lucide) | 27k | 2000+ consistent icons |
| [radix-ui/primitives](https://github.com/radix-ui/primitives) | 20k | Unstyled, accessible low-level components |
| [clauderic/dnd-kit](https://github.com/clauderic/dnd-kit) | 18k | Drag and drop |
| [emilkowalski/sonner](https://github.com/emilkowalski/sonner) | 14k | Toast notifications |

## 6. Animated component libraries

| Repo | ⭐ | What it does |
|---|---|---|
| [DavidHDev/react-bits](https://github.com/DavidHDev/react-bits) | 55k | Text, background and interaction effects; the largest collection |
| [magicuidesign/magicui](https://github.com/magicuidesign/magicui) | 24k | Animated components and effects for landing pages |
| [uiverse-io/galaxy](https://github.com/uiverse-io/galaxy) | 16k | Community-made elements in plain CSS or Tailwind |
| [nolly-studio/cult-ui](https://github.com/nolly-studio/cult-ui) | 8.2k | 150+ animated components built on shadcn |
| [MengTo/threeui](https://github.com/MengTo/threeui) | 7.9k | Interactive 3D components |
| [ibelick/motion-primitives](https://github.com/ibelick/motion-primitives) | 7.3k | Micro-interaction animation kit |
| [imskyleen/animate-ui](https://github.com/imskyleen/animate-ui) | 5.5k | Fully animated components, installed with the shadcn CLI |
| [educlopez/smoothui](https://github.com/educlopez/smoothui) | 1.2k | Smoothly animated components |

## 7. Buttons and micro-interactions

| Repo | ⭐ | What it does |
|---|---|---|
| [IanLunn/Hover](https://github.com/IanLunn/Hover) | 29k | A full set of CSS hover effects |
| [guillermolg00/morphicons](https://github.com/guillermolg00/morphicons) | 3.3k | Morphs any icon into any other, about 7 KB |
| [thedevelobear/react-rewards](https://github.com/thedevelobear/react-rewards) | 1.7k | Confetti and emoji reward feedback |
| [rcaferati/react-awesome-button](https://github.com/rcaferati/react-awesome-button) | 1.3k | 3D button with progress states |
| [ddoemonn/interior](https://github.com/ddoemonn/interior) | 1.3k | Feedback for the half-second after a click |
| [codrops/MagneticButtons](https://github.com/codrops/MagneticButtons) | 486 | Magnetic button demos |
| [matinmonshizadeh/animation-handbook](https://github.com/matinmonshizadeh/animation-handbook) | 251 | 176 web animation techniques, each with a live demo and a ready-made prompt |

## 8. Loaders

| Repo | ⭐ | What it does |
|---|---|---|
| [tobiasahlin/SpinKit](https://github.com/tobiasahlin/SpinKit) | 19k | Classic CSS loading indicators |
| [ConnorAtherton/loaders.css](https://github.com/ConnorAtherton/loaders.css) | 10k | Pure CSS loading animations |
| [lukehaas/css-loaders](https://github.com/lukehaas/css-loaders) | 7.1k | CSS spinner collection |
| [n3r4zzurr0/svg-spinners](https://github.com/n3r4zzurr0/svg-spinners) | 7.1k | 24×24 SVG spinners |
| [SamHerbert/SVG-Loaders](https://github.com/SamHerbert/SVG-Loaders) | 7.0k | Pure SVG loading icons |
| [dvtng/react-loading-skeleton](https://github.com/dvtng/react-loading-skeleton) | 4.2k | Skeleton screens that adapt to your layout |
| [davidhu2000/react-spinners](https://github.com/davidhu2000/react-spinners) | 3.4k | React loading components |
| [GriffinJohnston/ldrs](https://github.com/GriffinJohnston/ldrs) | 2.3k | Modern, minimal loaders |

Several of the older repos have not been updated in years, but plain CSS and SVG still work fine.

## 9. Animation engines and video in code

| Repo | ⭐ | What it does |
|---|---|---|
| [juliangarnier/anime](https://github.com/juliangarnier/anime) | 76k | General-purpose JavaScript animation engine |
| [ManimCommunity/manim](https://github.com/ManimCommunity/manim) | 45k | Python framework for math and explainer animations |
| [motiondivision/motion](https://github.com/motiondivision/motion) | 37k | The go-to React animation library (formerly Framer Motion) |
| [airbnb/lottie-web](https://github.com/airbnb/lottie-web) | 33k | Plays animations exported from After Effects |
| [blender/blender](https://github.com/blender/blender) | 24k | Official Blender mirror |
| [motion-canvas/motion-canvas](https://github.com/motion-canvas/motion-canvas) | 22k | Explainer animations written in code |
| [konvajs/konva](https://github.com/konvajs/konva) | 15k | Canvas framework for editors, whiteboards and diagrams |
| [remotion-dev/skills](https://github.com/remotion-dev/skills) | 10k | Official skills for [Remotion](https://github.com/remotion-dev/remotion), which makes videos with React |
| [jonobr1/two.js](https://github.com/jonobr1/two.js) | 9.2k | Two-dimensional drawing API |
| [CreateJS/TweenJS](https://github.com/CreateJS/TweenJS) | 3.9k | Tweening library |
| [franciscop/ola](https://github.com/franciscop/ola) | 2.3k | Smooth number interpolation |
| [lume/lume](https://github.com/lume/lume) | 1.9k | GPU-powered 3D written as HTML elements |
| [jeremyckahn/shifty](https://github.com/jeremyckahn/shifty) | 1.9k | Lightweight tweening engine |
| [mattdesl/gifenc](https://github.com/mattdesl/gifenc) | 724 | Fast GIF encoding |

## 10. Visual assets

| Repo | ⭐ | What it does |
|---|---|---|
| [microsoft/fluentui-emoji](https://github.com/microsoft/fluentui-emoji) | 10k | Microsoft's emoji set |
| [kepano/flexoki](https://github.com/kepano/flexoki) | 4.0k | An inky color scheme |
| [rektdeckard/departure-mono](https://github.com/rektdeckard/departure-mono) | 3.8k | Monospaced pixel font |
| [megh-bari/pattern-craft](https://github.com/megh-bari/pattern-craft) | 3.1k | Copy-paste background patterns and gradients |

## 11. Component preview and UI testing

| Repo | ⭐ | What it does |
|---|---|---|
| [microsoft/playwright](https://github.com/microsoft/playwright) | 103k | Browser automation, so the agent can screenshot and check its own UI |
| [storybookjs/storybook](https://github.com/storybookjs/storybook) | 92k | Preview and test components in isolation |

## Sources

Compiled from these recommendation posts on X. Thanks to the original authors:

- [@awe0_io: 8 button interaction libraries](https://x.com/awe0_io/status/2135239681390592237)
- [@awe0_io: 8 loading animation libraries](https://x.com/awe0_io/status/2134937735714730399)
- [@theozguratillay: 15 design repos](https://x.com/theozguratillay/status/2135284213494726820)
- [@jackluos3lpo: 6 frontend UI libraries](https://x.com/jackluos3lpo/status/2134911869416808690)
- [@Ethanm876: 14 animation repos](https://x.com/Ethanm876/status/2132726287588548924)
- [@iskunzhenbai: 10 design skills](https://x.com/iskunzhenbai/status/2132662986229907735)
- [@double_burger_2: 17 frontend repos](https://x.com/double_burger_2/status/2127367679514394754)
- [@shanyanggm: 10 free open-source projects](https://x.com/shanyanggm/status/2098941338297458746)

Licenses vary by repo. Check the original repo before commercial use.
