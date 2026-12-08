---
title: "FFCAI"
description: "FFCAI (Force Field Control AI), a personal side project: my own take on force-field steering, for blending many behaviors into one natural movement."
order: 6
role: "Creator"
studio: "Own project"
technology: "JavaScript and LittleJS (Dead Again), Unity and C# (robot simulator)"
dead_again_clips:
  - file: /assets/clips/dead-again-ai-pet-cemetery.mp4
    poster: /assets/clips/dead-again-ai-pet-cemetery.jpg
    caption: "The FFCAI player AI clearing the Pet Cemetery level in Dead Again on Hard difficulty."
clips:
  - file: /assets/clips/unity-robot-obstacle-avoidance.mp4
    poster: /assets/clips/unity-robot-obstacle-avoidance.jpg
    caption: "The selected robot (blue) crosses the room. Only robots inside its sensor range, the circle, get force fields: the red glows that repel it, forming a wedge in front of each robot coming closer. The small dot ahead of it is its steering point."
---

A personal side project. The idea came to me in 2012, on a night walk in the rain, when a dead rat bent my path without me deciding anything. It turned out to be a lost mitten. In 2023 the idea came together as the player AI in Dead Again.

{% include clips.html clips=page.dead_again_clips %}

## The Problem

An agent worth watching wants several things at once: follow its patrol, avoid enemies, find food. Behavior trees and utility AI are good at deciding what to do, but they pick one thing at a time. Blending several wants into one movement is usually left to steering underneath, and when behaviors are blended badly, they fight each other and the agent jitters or freezes.

FFCAI is my take on that movement layer. It can sit under a behavior tree or utility AI, not instead of one.

## How It Works

- **Behaviors place force fields.** A behavior never outputs a direction or an action. It places attracting and repelling fields in the world, and they affect only its own agent.
- **Each force field has a position, a strength, a falloff and a lifetime.** Fields fade out unless renewed. The agent is moved by the sum of all its fields.
- **Hormones affect the behaviors.** Internal values such as hunger and fear change them, for example by scaling their fields, so priorities shift smoothly with no hard switches.
- **Focus points add foresight.** Fields act on a few points, each with its own job. The body follows a steering point that reacts to fields farther ahead, so the agent curves around obstacles early instead of reacting at the last moment.

No rule says "get ammo, but avoid the zombies on the way." The compromise comes out of the sum of the fields.

## Why Fields

- **Natural, layered behavior** without a web of transitions.
- **Force fields stay valid.** A vector is only true at one place and moment. A field is true everywhere, for as long as what it represents is still there, so behaviors don't need to run every frame, and the agent can look ahead along the landscape of fields.
- **Modular.** Each behavior is developed and tested on its own, and can be written any way: hand-written code, a state machine or a neural network.
- **Fast to tune.** Switch behaviors on and off while the agent runs and see the effect immediately.
- **Readable.** The fields can be drawn on screen, so you can see why an agent moves the way it does.

## Demo 1: [Dead Again](/projects/project-dead-again/)

A 2D zombie shooter where the AI clears a level on Hard difficulty on its own. A colleague who watched it said it "just looks like a pro player". The game was made with Jonas Olmstead and started as our Js13kGames 2022 entry. The AI player is all mine, built in one month of spare time in 2023.

In the clip at the top, it first explores up the level to find the ammo, then starts shooting and collecting. While it reloads the shotgun, it backs away from the zombies. Once it's loaded, it moves in close, where the shotgun works best.

{% include video.html id="p1xg_6snZZw" title="Dead Again: the AI playing." %}

[Play it yourself](https://www.crazygames.com/game/dead-again-dtq) on CrazyGames.

## Demo 2: Robot Simulator

Several robots drive back and forth across a room in Unity, avoiding each other using only simple fields computed by each robot. Click a robot to see its current fields and steering point. You can drag robots and obstacles around, pause, change the speed and tweak almost any setting while it runs.

{% include clips.html clips=page.clips %}

[Run it in the browser](https://onelifeleft.itch.io/ffcai) on itch.io (desktop only).

## Read More

[The full write-up](/ffcai/): the dead rat story, how the Dead Again AI works step by step, how it gets unstuck, related ideas, next steps and open questions.

I'd enjoy developing FFCAI further, in a game or at a studio.
