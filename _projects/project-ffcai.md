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

An idea I've thought about for many, many years, and it has a [funny origin](/ffcai/#origin-the-dead-rat). In 2023 it finally came together as the player AI in Dead Again.

{% include clips.html clips=page.dead_again_clips %}

## The Idea

Each behavior places attracting and repelling force fields in the world, and the agent moves by their sum. No rule says "get ammo, but avoid the zombies on the way." The compromise comes out of the sum of the fields.

Hormones such as hunger and fear make fields stronger or weaker, so priorities shift smoothly. Focus points let the agent look ahead, so it curves around obstacles early instead of at the last moment.

FFCAI is a movement layer. It can sit under a behavior tree or utility AI, not instead of one.

## Demos

- **[Dead Again](/projects/project-dead-again/):** the AI clears a level on Hard difficulty on its own. A colleague who watched it said it "just looks like a pro player". [Play the game](https://www.crazygames.com/game/dead-again-dtq) on CrazyGames.
- **Robot simulator (Unity):** robots avoid each other using simple fields. Click one to see its fields and steering point. [Run it in the browser](https://onelifeleft.itch.io/ffcai) on itch.io (desktop only).

{% include clips.html clips=page.clips %}

## Read More

[The full write-up](/ffcai/): the dead rat story, how the Dead Again AI works step by step, how it gets unstuck, related ideas, next steps and open questions.

I'd enjoy developing FFCAI further, in a game or at a studio.
