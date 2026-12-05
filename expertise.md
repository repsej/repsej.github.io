---
title: Technical expertise
nav_title: Expertise
nav_order: 3
permalink: /expertise/
description: Technical expertise of Jesper Rasmussen.
lede: AI, tools, optimization, prototypes and gameplay.
sections: true
# Also shown on the CV (/cv/).
skills:
  - label: Engine
    value: Unity
  - label: Platforms
    value: Web (HTML5), mobile, OpenTV
---

## Game AI

I developed my own [force-field steering AI](/projects/project-steering-ai/): a complete alternative to state machines and behavior trees. Every behavior is always active and can only output force fields, which are blended together. Internal "body hormones" (hunger, health, fright...) give the agent its context and state, so the movement looks natural instead of switching between robotic states.

Its roots are in my MSc thesis in evolutionary robotics.

## Gameplay programming

I made about 15 casual games for OpenTV at NDS Denmark. I was the sole programmer on [Raid Leader](/projects/project-raidleader/) and I've also worked on gameplay for Minion Masters, WHAT THE GOLF?, and GoldDigger.

I also do small games and prototypes in my spare time. 

## Prototyping

Instead of endless discussions I've always been a firm believer in just doing a prototype.

---

At NDS Denmark I became a big fan of GameMaker (the old 8.1 version) - and started doing a lot of prototypes with it. I used it both for:

- Prototyping games for clients before starting the real development process.
- Experimenting with eg "one button" games and other experimental and novel game designs.

I also spearheaded [game prototypes](/projects/project-prototypes/) for client communications, instead of written specs.

---

These days I use AI-assisted development for prototyping.


## Optimization: Algorithms & Low-level Programming

I enjoy the challenge of making games run efficiently. Good optimization starts with choosing the right algorithms and data structures, and understanding their computational complexity.

I have extensive experience profiling, debugging and optimizing games, identifying performance bottlenecks and improving CPU and memory usage. This includes investigating garbage collection, memory allocations, draw calls, and other performance-related aspects of game development.

When necessary, I also enjoy going closer to the hardware, using low-level programming techniques to get the most out of the available resources.

Examples:

- Minion Masters (BetaDwarf): Worked on performance optimization, focusing on garbage collection, memory usage, and allocations.
- Unity games: Extensive use of the Unity Profiler to investigate performance issues, including CPU usage, draw calls, garbage collection, and memory consumption.
- NDS Denmark: Developed approximately 15 casual games in C, writing efficient code while working within the hardware limitations of the target platforms.


## Tools and workflows

At NDS Denmark I made [WOK](/projects/project-wok/), a PC runtime for OpenTV games, to speed up development and ported the development platform from Unix to Windows/Cygwin.

I also made and maintained many other tools and libraries for our OpenTV development.

I worked on maintaining and developing the Unity Editor at Unity Technologies, and worked on internal libraries and tools at FRVR.

## Languages

{% assign about = site.pages | where: "url", "/about/" | first %}{% include entries.html entries=about.languages %}

## Tools and platforms

{% include facts.html facts=page.skills %}
