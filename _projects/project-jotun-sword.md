---
title: "Jotun Sword"
description: "An action RPG in 13 kB, made in two weeks with the help of Claude Code."
order: 0
side_project: true
role: "Creator"
studio: "Own project"
year: "2026"
platforms: "Web (keyboard, mouse or touch)"
technology: "JavaScript, Claude Code"
screenshots:
  - file: /assets/images/projects/JotunSword/jotun-sword-title.png
    alt: The title screen, with the Jotun Sword logo and a sword as the letter T
  - file: /assets/images/projects/JotunSword/realm.png
    alt: A realm of the island, with the hero's house on a green coast and skull signs marking the lairs
  - file: /assets/images/projects/JotunSword/lair-beach.png
    alt: The hero fights two large purple birds on a beach, with two smaller monsters by a pond
  - file: /assets/images/projects/JotunSword/lair-sea.png
    alt: The pink hero fights crabs and a blue fish in shallow water, and a hit shows 10 damage
---

## Overview

Jotun Sword is a complete action RPG in a 13 kB zip file. That's smaller than any of the screenshots on this page.

It's my tribute to "Ginormo Sword" by Babarageo, a Flash game from 2008 and still one of the very best games I've ever played. Mine is much shorter: about an hour the first time, and then it's made for speedrunning.

[Play it](https://onelifeleft.itch.io/jotunsword) on itch.io.

It follows all the rules of Js13kGames, a competition for games in 13 kB of JavaScript, but it isn't an entry. I just love the format.

## What's in the 13 kB

- A fractal island with nine realms, from the beaches to the snowy mountain top
- 37 monsters in four levels of difficulty, so 148 in all
- Temples where you spend your gold on a longer sword, faster attacks and five other stats
- Music, sound effects, monster voices, particle effects and a save game

## How It Fits

- **The island is one function.** The same height function draws the terrain and decides which monsters live where. The whole island takes about 1 kB.
- **The monsters dance.** Each one is a single hand-drawn sprite with no animation frames, so they flip from side to side instead. That costs about 55 bytes, and it became the style of the game.
- **The music is generated.** Each realm gets its own tune, built from one random motif. Generator and player take about 620 bytes.
- **37 voices from 7 sounds.** Each monster gets its own pitch, length and slide. Bigger monsters sound deeper.
- **The sprites are text.** Stored as plain digits they pack better than a PNG, which saved 668 bytes.
- **A custom build step.** It puts the numeric constants directly into the code before it's packed. A few lines of script saved about 380 bytes.

## A Bot That Plays the Game

Packing the code this hard can break it in ways that only show up in the final build, and playing the whole game after every change takes too long.

So I have a bot that does it: all nine realms and 35 lairs in about 35 seconds. If it gets stuck, it reports where. It's stripped from the released game, so it costs nothing.

## Made with Claude Code

I made the game in only two weeks. Claude Code helped me try out gameplay and optimization ideas much faster than I could have done alone.

I think it's a great example of what a level 25 game programmer can do together with Claude.

## What's Next

I plan to develop it some more. I have a whole 160 bytes left!
