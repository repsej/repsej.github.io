---
title: "Force-field steering AI"
description: "Natural, human-like agent movement by blending force fields instead of switching between states."
order: 1
role: "Creator"
studio: "Own project"
technology: "JavaScript and LittleJS (Dead Again), Unity and C# (crowd demo)"
# Short looping MP4 clips. Put the files in assets/clips/ and list them here:
#   - file: /assets/clips/crowd.mp4
#     poster: /assets/clips/crowd.jpg
#     caption: 50 agents crossing a room.
clips: []
---

## The problem

State machines and behavior trees switch between discrete states: patrol, chase, flee. Each switch is visible. The agent stops doing one thing and starts doing another, and the movement looks robotic.

## How it works

There are no states to switch between.

- **Every behavior is always active.** Nothing is turned on or off.
- **Behaviors can only output force fields.** That's the only way a behavior can affect the agent.
- **The force fields are blended together.** The agent follows the result.
- **"Hormones" give the agent its context and state.** Internal values such as hunger, health and fright.

Because the behaviors blend instead of taking turns, the movement looks natural.

{% include clips.html clips=page.clips %}

## Demo 1: [Dead Again](/projects/project-dead-again/)

A 2D zombie shooter where the AI plays like a skilled human. The game was made with Jonas Olmstead and started as our Js13kGames 2022 entry (12th of 167, 5th in mobile). The AI player is all mine.

{% include video.html id="p1xg_6snZZw" title="Dead Again: the AI playing." %}

[Play it yourself](https://www.crazygames.com/game/dead-again-dtq) on CrazyGames.

## Demo 2: Unity crowd

50 agents crossing a room, avoiding each other.

[Try the Unity demo](https://onelifeleft.itch.io/ffcai) on itch.io.

## Background

I've developed the method over about 15 years. Its roots are in my MSc thesis in evolutionary robotics.
