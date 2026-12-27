---
title: "Jotun Sword"
description: "An action RPG in 13 kB, made in about a month with the help of Claude Code."
order: 0
side_project: true
role: "Creator"
studio: "Own project"
year: "2026"
platforms: "Web (keyboard, mouse or touch)"
technology: "JavaScript, Claude Code"
screenshots:
  - file: /assets/images/projects/JotunSword/gameplay.gif
    thumb: /assets/images/projects/JotunSword/gameplay-still.png
    alt: The hero fights an ogre and skeletons in a lair, clears it and walks back out onto the island
  - file: /assets/images/projects/JotunSword/realm.png
    alt: A realm of the island, with the hero's house on a green coast and skull signs marking the lairs
  - file: /assets/images/projects/JotunSword/lair-beach.png
    alt: The hero fights two large purple birds on a beach, with two smaller monsters by a pond
  - file: /assets/images/projects/JotunSword/lair-sea.png
    alt: The pink hero fights crabs and a blue fish in shallow water, and a hit shows 10 damage
game:
  title: Jotun Sword
  url: /jotun-sword/
  poster: /assets/images/projects/JotunSword/jotun-sword-title.png
  actions:
    - label: Play full screen
      url: /jotun-sword/
    - label: Download the 13 kB zip
      url: /jotun-sword/jotun-sword-13k.zip
      download: jotun-sword-13k.zip
---

## Overview

Jotun Sword is a complete action RPG in a 13 kB zip file. That's smaller than any of the screenshots on this page.

It's my tribute to "Ginormo Sword" by Babarageo, a Flash game from 2008 and still one of the very best games I've ever played. Mine is much shorter: about two hours the first time, and then it's made for speedrunning.

{% include game.html game=page.game %}

[Play it](https://onelifeleft.itch.io/jotunsword) on itch.io.

[Source code](https://github.com/repsej/JotunSword13k) on GitHub.

It follows all the rules of Js13kGames, a competition for games in 13 kB of JavaScript, but it isn't an entry. I just love the format.

## What's in the 13 kB

- A fractal island with nine realms, from the beaches to the snowy mountain top
- 37 monsters in four levels of difficulty, so 148 in all
- Temples where you spend your gold on a longer sword, faster attacks and five other stats
- Music, sound effects, monster voices, particle effects and a save game
- Play with touch, mouse or keyboard
- An enjoyable game :)

## How It Fits

- **The island is one function.** The same height function draws the terrain and decides which monsters live where. The whole island takes about 1 kB.

- **2-bit graphics with palettes.** All graphics are drawn in 2-bit, i.e. three colors and transparent. By changing the palette the same sprite can be a brown bear and a polar bear. And the white flash when a monster or the player takes damage is just briefly changing to an all-white palette.
- **The monsters dance.** Each monster is just one single hand-drawn sprite. But they are drawn so that flipping them from side to side makes them animate. E.g. if one foot is up and one is down, flipping it makes them stomp.
- **Scaling the sprites.** Each sprite is just 15x15 pixels, but by scaling the same sprite can be a little fish you meet in the beginning and the giant "deep one" you meet at the end of the game.
- **The sprites are text.** Stored as plain digits they pack better than a PNG, which saved 668 bytes.

- **All sounds are synthesized.** I'm using a slightly simplified version of ZzFX, the amazing & versatile simple software synth made by Frank Force. The whole synth compresses to about 435 bytes. [Check it out](https://github.com/KilledByAPixel/ZzFX).
- **The music is generated.** Each realm gets its own tune, built from one random motif. Generator and player take about 620 bytes.
- **37 voices from 7 sounds.** Each monster gets its own pitch, length and slide. Bigger monsters sound deeper.

- **Inlining consts.** A small script puts the numeric constants directly into the code before it's packed. A few lines of script saved about 380 bytes.
- **Reduced sound details.** All the many parameters to describe the sounds were originally very precise. But I couldn't hear any difference after reducing them to just 2 significant digits.
- **Reduced color details.** The game has 19 unique palettes of three colors each (light, mid and dark). I store those as one simple text string with hex color values. Only one hex digit per channel, and by using a reduced set of hex values (013579bdf) it compresses better. E.g. the player's palette is `#fdb`{: style="background:#fdb;color:#333"} `#f3d`{: style="background:#f3d;color:#333"} `#517`{: style="background:#517;color:#888"}.

## A Bot That Plays the Game

Packing the code this hard can break it in ways that only show up in the final build, and playing the whole game after every change takes too long.

So I have a bot that does it: all nine realms and 35 lairs in about 35 seconds. If it gets stuck, it reports where. It's stripped from the released game, so it costs nothing.

## Made with Claude Code

I made the game in about a month. Claude Code helped me try out gameplay and optimization ideas much faster than I could have done alone.

I think it's a great example of what a level 25 game programmer can do together with Claude.

## What's Next

I plan to develop and tweak it some more. I have, at the time of writing this, a whole 58 bytes left :)
