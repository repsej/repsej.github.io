---
title: Technical Expertise
nav_title: Expertise
nav_order: 3
permalink: /expertise/
description: Technical expertise of Jesper Rasmussen.
lede: Gameplay, prototypes, optimization and tools.
sections: true
# Also shown on the CV (/cv/).
skills:
  - label: Engine
    value: Unity
  - label: Platforms
    value: Web (HTML5), mobile, OpenTV
---

## Gameplay Programming

I've been programming games since 2002: about 15 casual games for OpenTV at NDS Denmark, a casual RTS in Unity, the mobile game GoKitty!, and [Raid Leader](/projects/project-raidleader/) as the sole programmer. I've also worked on gameplay for Minion Masters, WHAT THE GOLF? and GoldDigger.

I also make small games and prototypes in my spare time.

## Prototyping

I've always preferred building a prototype to endless discussion.

---

At NDS Denmark I became a big fan of GameMaker 8, and started making a lot of prototypes with it. I used it both for:

- Prototyping games for clients before starting the real development process.
- Trying out one-button games and other unusual designs.

I also replaced written specs with [playable prototypes](/projects/project-prototypes/) for agreeing on games with clients.

---

These days I use AI-assisted development for prototyping.


## Optimization: Algorithms and Low-Level Programming

I enjoy making games run fast. Good optimization starts with the right algorithms and data structures. After that, it's profiling: finding the real bottlenecks in CPU, memory, garbage collection and draw calls. When needed, I go closer to the hardware.

Examples:

- Minion Masters (BetaDwarf): Optimized core systems, focusing on garbage collection, memory usage and allocations.
- WHAT THE GOLF? (Triband): Optimization and load times for the release.
- NDS Denmark: Casual games in C, within the tight hardware limits of OpenTV boxes.


## Tools and Workflows

At NDS Denmark I made [WOK](/projects/project-wok/), a PC runtime for OpenTV games, to speed up development. I also ported our development platform from Unix to Windows/Cygwin.

I also made and maintained many other tools and libraries for our OpenTV development.

I maintained and developed the Unity Editor at Unity Technologies, and worked on internal libraries and tools at FRVR.

## Side Project: FFCAI

[FFCAI](/projects/project-ffcai/) (Force Field Control AI) is my own take on force-field steering: each behavior places attracting and repelling force fields, and the agent moves by their sum. It draws on my university studies: computer science, AI and robotics, with a minor in biology.

## Languages

{% assign about = site.pages | where: "url", "/about/" | first %}{% include entries.html entries=about.languages %}

## Tools and Platforms

{% include facts.html facts=page.skills %}
