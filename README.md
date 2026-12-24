# Awesome AI Design Repos

![Awesome AI Design Repos: 71 open-source repos that give AI coding agents taste](assets/cover.png)

[![Last update](https://img.shields.io/github/last-commit/RichardHuang24/awesome-ai-design-repos?label=last%20update)](https://github.com/RichardHuang24/awesome-ai-design-repos/commits/main)
[![Star refresh](https://github.com/RichardHuang24/awesome-ai-design-repos/actions/workflows/update-stars.yml/badge.svg)](https://github.com/RichardHuang24/awesome-ai-design-repos/actions/workflows/update-stars.yml)
[![Stars](https://img.shields.io/github/stars/RichardHuang24/awesome-ai-design-repos?style=flat)](https://github.com/RichardHuang24/awesome-ai-design-repos/stargazers)

> A curated list of 71 open-source repos that help AI coding agents (Claude Code, Codex, Cursor and others) build well-designed interfaces.
> 让 AI 编程 Agent 做出好看界面的 71 个开源仓库。

**Updated weekly.** Star counts refresh automatically every Monday, and new finds are added by hand. Star or watch the repo to follow along. Star counts last refreshed: 2026-12-24.

Models already write page code fast enough. What separates one result from another is taste and motion. This list sorts the relevant open-source repos into 11 categories by what they are for: design skills you install into an agent, component libraries, motion libraries, loaders and visual assets.

How to use it: **instead of telling your agent to "make it look premium", hand it the link to the repo you want it to use.**

Two things you will not find in other lists:

- **A prompt for every category.** Each section starts with a prompt you can paste straight into your agent.
- **A one-command starter.** One line installs the three skills worth having first.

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

If you only want to get going, install the starter three. Run one of these from your project root (needs Node.js 18 or later):

```bash
# macOS, Linux, WSL or Git Bash
curl -fsSL https://raw.githubusercontent.com/RichardHuang24/awesome-ai-design-repos/main/install.sh | bash
```

```powershell
# Windows PowerShell
irm https://raw.githubusercontent.com/RichardHuang24/awesome-ai-design-repos/main/install.ps1 | iex
```

| Installed | What you get |
|---|---|
| taste-skill | Overall taste: the agent sets a visual direction before it builds |
| emilkowalski/skills | Motion feel: easing curves and durations |
| impeccable | Review: critique and polish pages you already have |

It installs for Claude Code in the current project by default. For another agent, add its name: `curl -fsSL .../install.sh | bash -s -- codex` (also `cursor`, `opencode`, `github-copilot`). Add `--global` to install for every project.

Then reload your agent, run `/impeccable init` once, and paste the prompt from category 1 below.

Good to know before you run it: the script is 60 lines and only calls each project's own installer, so [read it first](install.sh). Impeccable also adds its hooks to your agent's local settings file. Skills run with your agent's full permissions, so skim them before you rely on them.

<details>
<summary>Prefer to run the three commands yourself?</summary>

```bash
npx skills add Leonxlnx/taste-skill --skill design-taste-frontend
npx skills@latest add emilkowalski/skills
npx impeccable install
```

</details>

Use [shadcn/ui](https://github.com/shadcn-ui/ui) with [Tailwind CSS](https://github.com/tailwindlabs/tailwindcss) for base components. When you need a specific effect, pick a component from categories 6 and 7 and give your agent the link.

## 1. Taste and design-system skills

Install these into your agent to improve its design judgment.

**Prompt to paste into your agent:**

```text
Read https://github.com/Leonxlnx/taste-skill and https://github.com/pbakaus/impeccable and install both for this project. Before you write any UI code, propose three clearly different visual directions (typeface, palette, layout, and one real-world reference each) and wait for me to pick one. After you build, run an impeccable critique on the page and fix what it ranks highest.
```

| Repo | ⭐ | What it does |
|---|---|---|
| [anthropics/skills](https://github.com/anthropics/skills) | 211k | Anthropic's official skill library; `frontend-design` keeps interfaces from looking like templates |
| [nextlevelbuilder/ui-ux-pro-max-skill](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill) | 169k | Generates a full palette, type and UI system by industry and product style |
| [Leonxlnx/taste-skill](https://github.com/Leonxlnx/taste-skill) | 133k | Art direction for agents: reference images, a visual direction and a browser check |
| [pbakaus/impeccable](https://github.com/pbakaus/impeccable) | 130k | A design vocabulary for agents; critiques and polishes existing pages and detects AI slop |
| [Nutlope/hallmark](https://github.com/Nutlope/hallmark) | 72k | Breaks the generic AI layout |
| [emilkowalski/skills](https://github.com/emilkowalski/skills) | 68k | Emil Kowalski's motion skills: easing and duration choices, with a React Native version |
| [google-labs-code/stitch-skills](https://github.com/google-labs-code/stitch-skills) | 19k | Skills for the Google Stitch MCP server |
| [jakubkrehel/skills](https://github.com/jakubkrehel/skills) | 15k | 17 focused skills: typography, color, layout, accessibility, UI copy, viewport audits |

## 2. Single-purpose skills

Each one solves one specific job.

**Prompt to paste into your agent:**

```text
I need [a scroll-driven landing page / a slide deck / App Store screenshots / a clone of https://example.com]. Pick the matching skill from https://github.com/RichardHuang24/awesome-ai-design-repos#2-single-purpose-skills, read its README, install it, and follow its workflow from start to finish. Show me the result in a browser before you call it done.
```

| Repo | ⭐ | What it does |
|---|---|---|
| [JCodesMore/ai-website-cloner-template](https://github.com/JCodesMore/ai-website-cloner-template) | 41k | Clones any website with one command |
| [zarazhangrui/frontend-slides](https://github.com/zarazhangrui/frontend-slides) | 35k | Animated slide decks in HTML |
| [oso95/scroll-world](https://github.com/oso95/scroll-world) | 12k | Turns a brand landing page into a scrollable 3D world |
| [ParthJadhav/app-store-screenshots](https://github.com/ParthJadhav/app-store-screenshots) | 8.4k | Generates App Store screenshots |
| [nateherkai/scroll-craft](https://github.com/nateherkai/scroll-craft) | 6.7k | Immersive scroll-driven websites |

## 3. Architecture and diagrams

**Prompt to paste into your agent:**

```text
Read this codebase, then use https://github.com/tt-a1i/archify to produce an interactive architecture diagram: the main modules, how data flows between them, and the external services they call. Underneath it, list the three riskiest couplings you found. Do not change any code.
```

| Repo | ⭐ | What it does |
|---|---|---|
| [addyosmani/agent-skills](https://github.com/addyosmani/agent-skills) | 126k | 26 engineering skills, including frontend component architecture, API and interface design, and architecture decision records |
| [tt-a1i/archify](https://github.com/tt-a1i/archify) | 114k | Turns an idea, plan or codebase into an interactive architecture diagram; 10 diagram types plus architecture diagnosis |
| [cathrynlavery/diagram-design](https://github.com/cathrynlavery/diagram-design) | 84k | 54 editorial-quality diagram types as self-contained HTML + SVG |

## 4. Design tools and design-to-code

**Prompt to paste into your agent:**

```text
I want to design before I code. Read https://github.com/nexu-io/open-design and follow its install guide for my agent. Then write a DESIGN.md for this project that records our typeface, color tokens, spacing scale and component rules. From now on, check every UI change against DESIGN.md and tell me when a request would break it.
```

| Repo | ⭐ | What it does |
|---|---|---|
| [nexu-io/open-design](https://github.com/nexu-io/open-design) | 113k | Local-first AI design workspace: prototypes, websites, apps, decks, motion |
| [penpot/penpot](https://github.com/penpot/penpot) | 64k | Open-source Figma alternative that exports code and design tokens |
| [superdesigndev/superdesign](https://github.com/superdesigndev/superdesign) | 7.7k | Open-source product design agent that runs in your IDE |
| [bernaferrari/FigmaToCode](https://github.com/bernaferrari/FigmaToCode) | 5.3k | Figma plugin that outputs HTML, Tailwind, Flutter and SwiftUI (GPL-3.0) |

## 5. Base components and styling

**Prompt to paste into your agent:**

```text
Set this project up with Tailwind CSS and shadcn/ui (https://github.com/shadcn-ui/ui). Use shadcn components, Radix primitives and Lucide icons for everything. Only write a custom component when none of them fits, and tell me when you do. Use Sonner for toasts, Floating UI for anything that pops over, dnd-kit for drag and drop, and Recharts for charts. Do not add any other UI library.
```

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

**Prompt to paste into your agent:**

```text
Browse https://github.com/DavidHDev/react-bits and https://github.com/magicuidesign/magicui and pick at most three animated components that fit this page: one for the hero, one for a section transition, and one small detail. Tell me which ones and why before you install them. Match their colors and timing to our existing design, and respect prefers-reduced-motion.
```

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

**Prompt to paste into your agent:**

```text
Go through every button, link and form control in this project and list the ones with no hover, press, focus or loading state. Add the missing feedback using the techniques in https://github.com/matinmonshizadeh/animation-handbook and https://github.com/ddoemonn/interior. Keep each interaction under 200 ms, and make sure a click always shows a visible response within 100 ms.
```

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

**Prompt to paste into your agent:**

```text
Find every place in this project where the user waits: page loads, data fetches, form submits, uploads. Where the layout is known in advance, replace the spinner with a skeleton from https://github.com/dvtng/react-loading-skeleton. Everywhere else, use one loader style from https://github.com/GriffinJohnston/ldrs across the whole app. Do not show any loader for waits shorter than 300 ms.
```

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

**Prompt to paste into your agent:**

```text
Make a 20-second product demo video of this app in code. Install the skills from https://github.com/remotion-dev/skills, write the scenes with Remotion, and use the app's real colors, fonts and screenshots. Show me a storyboard of the scenes with timings first, then render an MP4 after I approve it.
```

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
| [mattdesl/gifenc](https://github.com/mattdesl/gifenc) | 725 | Fast GIF encoding |

## 10. Visual assets

**Prompt to paste into your agent:**

```text
Give this project a distinct look instead of the default one. Base the palette on https://github.com/kepano/flexoki, pick one background pattern from https://github.com/megh-bari/pattern-craft for the hero only, and use https://github.com/rektdeckard/departure-mono for labels and numbers. Set them up as design tokens so I can change them in one place.
```

| Repo | ⭐ | What it does |
|---|---|---|
| [microsoft/fluentui-emoji](https://github.com/microsoft/fluentui-emoji) | 10k | Microsoft's emoji set |
| [kepano/flexoki](https://github.com/kepano/flexoki) | 4.0k | An inky color scheme |
| [rektdeckard/departure-mono](https://github.com/rektdeckard/departure-mono) | 3.8k | Monospaced pixel font |
| [megh-bari/pattern-craft](https://github.com/megh-bari/pattern-craft) | 3.1k | Copy-paste background patterns and gradients |

## 11. Component preview and UI testing

**Prompt to paste into your agent:**

```text
Use Playwright to open every page of this app at 375, 768 and 1440 px wide and take a screenshot of each. Look at the screenshots yourself and list everything that overflows, overlaps, gets cut off or looks misaligned. Fix the issues, then take the screenshots again to confirm.
```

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
