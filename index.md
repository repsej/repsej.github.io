---
layout: home
headline: Jesper Rasmussen
role: Senior Game Programmer
lede: AI, tools, optimization, prototypes and gameplay.
portrait: /assets/images/about/meVacation-small.jpg
description: "Jesper Rasmussen, Senior Game Programmer: AI, tools, optimization, prototypes and gameplay. Shipped on WHAT THE GOLF?, Minion Masters and GoldDigger."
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
  # A highlight is either one line of text, or a label with a list of items.
  - label: "Credits on hit games:"
    items:
      - WHAT THE GOLF? (IGN Mobile Game of the Year 2019)
      - Minion Masters (Steam)
      - GoldDigger (3.5M monthly users)
  - "**Worked at Unity:** Editor developer. C#, C++, huge codebase."
  - label: "AI:"
    items:
      - Generative AI
      - "My own AI method, [FFCAI](/projects/project-ffcai/)"
      - MSc thesis in evolutionary robotics
  - "**Js13kGames:** Two top-5 finishes (2024, 2025)."
  - "**Remote:** Working remotely since 2012, every role remote since 2019."
credits:
  - title: Minion Masters
    studio: BetaDwarf
    year: 2023-24
    text: "Helped finish the rebuild of the Steam hit, a very large Unity project: UI, optimization of core systems, some backend."
  - title: GoldDigger
    studio: FRVR Studio Spelunca
    year: 2022-23
    text: "Free-to-play JavaScript game, 3.5M monthly active users. Restructured a large, messy codebase, introduced modern tools and workflows, shipped features and gameplay tuning."
  - title: WHAT THE GOLF?
    studio: Triband
    year: 2019
    text: "Release push: optimization, load times, physics, leaderboards, bug fixing."
  - title: Unity Editor
    studio: Unity Technologies
    year: 2016-17
    text: "Maintained and developed the Unity Editor. A huge codebase in C# and C++."
  - title: Raid Leader
    studio: Red Zebra Games
    year: 2011-12
    url: /projects/project-raidleader/
    text: "Pocket Gamer Silver Award, featured by TouchArcade, 4.5/5 on the App Store."
  - title: WOK
    studio: NDS
    year: 2007
    url: /projects/project-wok/
    text: "Native PC runtime for OpenTV games. Cut the feedback loop from minutes to seconds."
testimonials:
  - quote: "I hired Jesper as a contractor for a few months ... and ended up extending him a few times."
    name: Kenneth Harder
    role: CTO, BetaDwarf
  - quote: "Highly competent, disciplined and structured in his work, while also bringing a ton of creativity."
    name: Peter Holm
    role: FRVR Studio Spelunca
  - quote: "He delivers what's expected and proposes sound alternatives when he spots room for improvement."
    name: Adrian Goudard
    role: Lead Programmer, BetaDwarf
# Short looping MP4 clips for the AI section. Put the files in
# assets/clips/ and list them here, for example:
#   - file: /assets/clips/dead-again.mp4
#     poster: /assets/clips/dead-again.jpg
#     caption: Dead Again. The AI dodges zombies and picks up ammo.
ai_clips:
  - file: /assets/clips/dead-again-ai-pet-cemetery.mp4
    poster: /assets/clips/dead-again-ai-pet-cemetery.jpg
    caption: "The FFCAI player AI clearing the Pet Cemetery level in Dead Again on Hard difficulty. Notice how it explores for ammo first, backs off while reloading, and moves in close when the shotgun is loaded."
# Also used on the CV (/cv/).
location: Based in Copenhagen (CET).
remote: Working remotely since 2012, every role remote since 2019.
outside_code: painting, guitar, electronic music, table tennis.
---

## AI

### Generative AI

Fully on board. I use generative AI for prototypes, my next Js13kGames entry and this portfolio. Decades of game development, now with modern AI tools.

### FFCAI (Force Field Control AI)

My own method for blending many behaviors into one natural movement, for game characters and, in time, robots. Each behavior places attracting and repelling force fields for its agent, and the agent moves by their sum. Internal "hormones" such as hunger and fear affect the behaviors, so priorities shift smoothly instead of switching between states.

{% include clips.html clips=page.ai_clips %}

{% include video.html id="p1xg_6snZZw" title="Dead Again: the AI plays a 2D zombie shooter." %}

[How it works](/projects/project-ffcai/) / [Play Dead Again](https://www.crazygames.com/game/dead-again-dtq) / [Robot simulator demo](https://onelifeleft.itch.io/ffcai)

### Master's Thesis

My MSc thesis was in evolutionary robotics (applied AI).

## Selected Credits

{% include cards.html cards=page.credits %}

[All experience](/experience/) / [Projects](/projects/)

## What People Say

{% include testimonials.html testimonials=page.testimonials %}

## Js13kGames

Games in 13 kB of JavaScript, made in a month.

- [Dead Again](/projects/project-dead-again/), with Jonas Olmstead: 12th of 167, 5th in mobile (2022). Later reworked into a successful game on Poki.
- [The Way of the Dodo](https://onelifeleft.itch.io/the-way-of-the-dodo): 5th of 188 (2024)
- [Black Cat Squadron](https://onelifeleft.itch.io/black-cat-squadron-directors-cut): 5th of 176 (2025)

## Contact

- Email: [jespersepost@outlook.dk](mailto:jespersepost@outlook.dk)
- LinkedIn: [linkedin.com/in/repsej](https://www.linkedin.com/in/repsej/)

{{ page.remote }} {{ page.location }}

Outside code: {{ page.outside_code }}
