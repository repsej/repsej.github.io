---
layout: home
headline: Jesper Rasmussen
role: Senior Game Programmer
lede: Tools, optimization, prototypes and gameplay.
# Homepage only, under the lede: the pitch, then one paragraph per intro line.
# _layouts/home.html adds a last line from remote and location (below).
pitch: I speed up development, make games feel great and get them out the door.
intro:
  - "Shipped on WHAT THE GOLF? (IGN Mobile Game of the Year 2019), the Steam hit Minion Masters, and GoldDigger (3.5M monthly active users)."
  - "Worked on the Unity Editor itself at Unity Technologies."
  - "Unity · C# · C/C++ · JavaScript · Claude Code"
portrait: /assets/images/about/meVacation-small.jpg
description: "Jesper Rasmussen, Senior Game Programmer: tools, optimization, prototypes and gameplay. Shipped on WHAT THE GOLF?, Minion Masters and GoldDigger."
actions:
  - label: Download CV (PDF)
    url: /assets/jesper-rasmussen-cv.pdf
    download: Jesper Rasmussen - Senior Game Programmer.pdf
    primary: true
  - label: Email
    url: mailto:jespersepost@outlook.dk
  - label: LinkedIn
    url: https://www.linkedin.com/in/repsej/
proof:
  # Highlights on the CV (/cv/), not shown on the homepage.
  # A highlight is either one line of text, or a label with a list of items.
  - label: "Credits on hit games:"
    items:
      - WHAT THE GOLF? (IGN Mobile Game of the Year 2019)
      - Minion Masters (Steam)
      - GoldDigger (3.5M monthly active users)
  - "**Worked at Unity:** Editor developer. C#, C++, huge codebase."
  - "**Js13kGames:** Two top-5 finishes (2024, 2025), plus 2nd in the mobile category (2024)."
  - "**Side project:** [FFCAI](/projects/project-ffcai/), a force-field method for blending movement behaviors."
  - "**Remote:** Working remotely since 2012, fully remote since 2019."
# One quote under the buttons. The rest are in testimonials, further down.
hero_quote:
  - quote: "Highly competent, disciplined and structured in his work, while also bringing a ton of creativity."
    name: Peter Holm
    role: Head of Studio, FRVR Studio Spelunca
# Pictures under the hero: title art for games I worked on (it belongs to the
# studios), gameplay for my own.
shots:
  - file: /assets/images/credits/what-the-golf.jpg
    alt: WHAT THE GOLF? title art, with golfers, a horse and a flying sofa around the logo
    title: WHAT THE GOLF? (Triband)
    url: https://store.steampowered.com/app/785790/
  - file: /assets/images/credits/minion-masters.jpg
    alt: Minion Masters title art, with two fantasy armies facing each other under the logo
    title: Minion Masters (BetaDwarf)
    url: https://store.steampowered.com/app/489520/
  - file: /assets/images/projects/RaidLeader/epicBossfights.jpg
    alt: Three heroes surround a boss in an arena as it erupts in a pillar of fire
    title: Raid Leader (Red Zebra Games)
    url: /projects/project-raidleader/
credits:
  - title: WHAT THE GOLF?
    studio: Triband
    year: 2019
    text: "IGN Mobile Game of the Year 2019, and Best Mobile Game at the 2020 Game Developers Choice Awards. I joined for the release push: optimization, load times, physics, leaderboards, some gameplay and bug fixing."
  - title: Minion Masters
    studio: BetaDwarf
    year: 2023-24
    text: "Hired for a few months, extended a few times. Helped finish the rebuild of a Steam hit: game logic, UI, optimization of core systems, some backend."
  - title: GoldDigger
    studio: FRVR Studio Spelunca
    year: 2022-23
    text: "3.5M monthly active users on a large, messy codebase. I restructured it, modernized the workflow and kept shipping features."
  - title: Unity Editor
    studio: Unity Technologies
    year: 2016-17
    text: "Maintained and developed the Unity Editor: a huge codebase in C# and C++."
  - title: Raid Leader
    studio: Red Zebra Games
    year: 2011-12
    url: /projects/project-raidleader/
    text: "My first Unity game, my first 3D game, and I was the only programmer. Pocket Gamer Silver Award, 4.5/5 on the App Store."
  - title: WOK
    studio: NDS Denmark
    year: 2007
    url: /projects/project-wok/
    text: "Testing a change took about 10 minutes. WOK cut it to 10 seconds. All 20 OpenTV developers used it daily for years."
testimonials:
  - quote: "I hired Jesper as a contractor for a few months ... and ended up extending him a few times."
    name: Kenneth Harder
    role: CTO, BetaDwarf
  - quote: "He delivers what's expected and proposes sound alternatives when he spots room for improvement."
    name: Adrian Goudard
    role: Lead Programmer, BetaDwarf
# Also used on the CV (/cv/).
location: Based in Copenhagen (CET).
remote: Working remotely since 2012, fully remote since 2019.
outside_code: painting, guitar, electronic music, table tennis.
---

## Selected Credits

{% include cards.html cards=page.credits %}

[All experience](/experience/) / [Projects](/projects/)

## What People Say About Me

{% include testimonials.html testimonials=page.testimonials %}

## Js13kGames

Whole games in 13 kB of JavaScript, made in a month. Top 5 two years running (2024 and 2025).

- [Black Cat Squadron](https://onelifeleft.itch.io/black-cat-squadron-directors-cut): 5th of 176 (2025)
- [The Way of the Dodo](https://onelifeleft.itch.io/the-way-of-the-dodo): 5th of 188, 2nd in mobile (2024)
- [Dead Again](/projects/project-dead-again/), with Jonas Olmstead: 12th of 167, 5th in mobile (2022). Grew into a Poki game with 2M plays.

## AI-Assisted Development

Claude Code is part of all my projects today.

- Fast prototypes: ideas become playable in hours, not days.
- Speeds up grunt work: refactoring, tooling, tests and boilerplate.
- Quick experiments: does this gameplay change feel better? Will this algorithm improve the fps?

In my experience, it's a formidable tool ... when kept on a tight leash.

Without constant attention to the software design, the code quickly becomes unmaintainable, and without the same care for the design and feel of the product, it loses its edge.

### Recent AI-assisted projects

- This website.
- Ported my old children's math game "Zombie School Attack" from Unity to web. (unreleased)
- [Jotun Sword](/projects/project-jotun-sword/): a complete action RPG in 13 kB, made in about a month.

## Contact

- Email: [jespersepost@outlook.dk](mailto:jespersepost@outlook.dk)
- LinkedIn: [linkedin.com/in/repsej](https://www.linkedin.com/in/repsej/)
