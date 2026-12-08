---
title: "FFCAI: Force Field Control AI"
nav_title: FFCAI
nav_order: 5
permalink: /ffcai/
numbered: true
paper: true
description: "FFCAI (Force Field Control AI): using force fields to blend the behaviors of autonomous agents. By Jesper Rasmussen."
lede: "Using force fields to blend the behaviors of autonomous agents."
dead_again_clips:
  - file: /assets/clips/dead-again-ai-pet-cemetery.mp4
    poster: /assets/clips/dead-again-ai-pet-cemetery.jpg
    caption: "The FFCAI player AI clearing the Pet Cemetery level in Dead Again on Hard difficulty."
clips:
  - file: /assets/clips/unity-robot-obstacle-avoidance.mp4
    poster: /assets/clips/unity-robot-obstacle-avoidance.jpg
    caption: "The selected robot (blue) crosses the room. Only robots inside its sensor range, the circle, get force fields: the red glows that repel it, forming a wedge in front of each robot coming closer. The small dot ahead of it is its steering point."
---

[Download as PDF](/assets/ffcai.pdf){: download="Jesper Rasmussen - FFCAI.pdf"}
{: .screen-only}

PDF of {{ site.url | remove: "https://" }}/ffcai/, made {{ site.time | date: "%-d %B %Y" }}. The online version also has video clips.
{: .print-only .pdf-note}

{::options toc_levels="2" /}

**Contents**

<!-- prettier-ignore -->
* TOC
{:toc}

## Overview

FFCAI (Force Field Control AI) is a method for blending many behaviors into one coherent movement, in real time, for game characters and, eventually, robots. It's a personal side project: an idea I've had since 2012 and thought about for years, first built as the player AI in Dead Again.

The core idea is simple. An agent's behaviors do not decide where to go. Instead, each one places attracting and repelling force fields in the world, and those fields affect only that agent. The agent is pushed and pulled by the sum of all its fields, and that sum is its movement.

The result is combined behavior that looks natural and adapts to a changing world. In my experience it is also robust, cheap to run and easy to build: each behavior can be developed and tested on its own, and can be written in whatever way suits it best.

## The Problem: Blending Behaviors

Any agent worth watching wants several things at once. A guard should follow its patrol, avoid the player's line of fire, stay near cover, keep out of its teammates' way and go for a health pack when it is hurt. The hard part is not writing each of these. The hard part is combining them.

The common approaches in game AI mostly choose rather than blend:

- **State machines and behavior trees** pick one active behavior at a time. The agent patrols _or_ flees _or_ eats. Transitions tend to be abrupt, and every new behavior adds more transitions to manage.
- **Utility AI** scores the options and picks the best one. It is better at weighing needs, but the output is still a single choice.
- **Steering behaviors** do blend, by adding up desired velocities. They work well for local movement, but are usually limited to a fixed set of hand-written forces.

When behaviors are chosen one at a time, the agent can look mechanical. When they are blended badly, behaviors fight each other and the agent jitters or freezes.

In practice, games often combine these: a behavior tree or utility AI decides what to do, and steering handles the movement underneath. FFCAI is aimed at that movement layer. It does not replace action selection. It can sit under a behavior tree or utility AI and blend the many things the agent wants into one movement.

## Origin: The Dead Rat

The idea came from a night walk in the rain, in 2012.

I had spent the whole day trying to blend behaviors in the AI of the game I was working on, without success.

On the walk I saw a dead rat in the middle of the pavement, about ten meters ahead. It was disgusting, so I walked in a wide arc around it. I could feel it pushing me away from it.

As I passed it, I looked back and saw that it was not a rat at all. It was a child's lost mitten.

The next day it struck me: a mitten does not push people away (and neither do dead rats). But my brain had placed a strong repelling field on the object because it thought it was something very unpleasant. My walking was still guided by my goal of getting home, but that field bent my path around the object without any conscious decision.

That was the insight. Force fields can be the common language that lets very different motives blend into one smooth movement.

The idea was shaped by what I learned at university, where I studied computer science, AI and robotics, with a minor in biology.

I suspect this is (partly) how animals navigate.

It may, for example, help explain how a bird, with a small brain, can fly through a complex 3D world.

(And it even shows in our language: we call people, places and ideas _attractive_ or _repulsive_.)

## How It Works

FFCAI has four building blocks: behaviors, the force fields they place, hormones that affect the behaviors, and focus points that the fields act on.

Each behavior places fields, hormones affect the behaviors, and the summed forces move the focus points that the body follows.

<figure class="figure">
{% include ffcai-diagram.svg %}
<figcaption>FFCAI in the Dead Again player AI.</figcaption>
</figure>

### Behaviors Place Force Fields

A behavior is a small module that draws on the agent's perceived world and places force fields for its own agent. It never outputs a direction or an action. For example:

- **Avoid zombies** places force fields on every zombie the agent can see, so the agent keeps its distance.
- **Get ammo** places an attracting field on ammo pickups.
- **Get keys** places an attracting field on keys.

The fields are private. Another agent standing in the same spot feels nothing from them, because each agent sees the world through its own motives.

Behaviors do not observe the world directly. Each behavior can access the agent's perceived world, and chooses which parts of that state it operates on. That perceived world comes from the agent's perception and can be wrong or incomplete: an enemy may be hidden behind a wall, or a sensor may misread a shadow. To a behavior, a wrongly perceived danger is as real as a correct one, just as the "dead rat" on the pavement was to me.

### Each Force Field Has a Position, a Strength, a Falloff and a Lifetime

A force field is defined by where it is, how strong it is, how its force falls off with distance, and how long it lasts. The falloff function is chosen per field. A wall might push hard only at close range, while a goal might pull gently from far away. Attraction and repulsion are simply positive and negative strengths.

Force fields can also be combined. A zombie in Dead Again can, for example, get both a large, weak attracting field and a smaller, stronger repelling one. Together they hold the agent close, but not too close: it settles where the two balance out.

Fields fade out over time unless the behavior that placed them renews them. A field on something the agent can still see keeps being renewed, but the behavior only needs to rethink when its knowledge changes. A field on something it saw a moment ago fades away. Some fields instead last exactly as long as the thing they belong to, such as a field on an enemy.

Every update, the agent sums the force of its active fields at each of its focus points (see below). Those sums move the focus points, and the body follows them.

### Hormones Affect the Behaviors

Internal "hormones" affect the behaviors, for example by scaling the strength of their fields. Hunger could make the fields of a _don't starve_ behavior stronger, so food would pull harder the longer the agent goes without eating. Fear could strengthen _avoid zombies_, and boredom could strengthen _explore_.

This gives the agent moods and priorities that shift smoothly over time, with no hard switches between behaviors.

### Focus Points Keep the Agent from Being Short-Sighted

Early on I found that force fields acting only on the agent's body are not enough. The agent becomes short-sighted, like someone feeling their way in the dark. It reacts to what is right next to it but does not plan ahead.

My solution is **focus points**: points that are moved by force fields, each with its own job. The Dead Again player AI uses three:

- **Body point.** Sits on the agent's body and feels the push and pull of nearby fields.
- **Steering point.** The agent always moves toward it, because the steering point pulls the body point along. It is affected by fields at a greater distance, and by different fields from the body point, so the agent turns before it reaches an obstacle.
- **Aiming point.** Where the agent aims its weapon. The agent shoots whenever there is something to shoot at. This point is lighter, so it moves quickly, and it is attracted to nearby zombies, for example.

Each focus point has its own force space. A behavior places its fields for a specific point, so the steering point can be pulled toward a distant key while the aiming point is pulled toward the nearest zombie.

Focus points are physical objects, with their own mass and air resistance, but they do not collide with anything and pass straight through walls. They must move naturally for the agent's behavior to be believable.

The agents in my robot simulator use only the first two. The steering point sits a short distance in front of the robot. It is repelled by other robots, attracted to the robot's goal and held close to the robot itself, so the robot curves around other robots early and smoothly.

I think we have focus points too. With my eyes closed I can place a point in the room and move it around, even through walls. With my eyes open I feel it being drawn to things, and my eyes follow it a moment later. Attention research describes something similar: attention can move on its own, is pulled toward what stands out, and the eyes follow just after.

## Worked Example: The Dead Again Player AI

In [Dead Again](/projects/project-dead-again/), the AI plays the game on its own. Several behaviors run at once: _explore_, _avoid zombies_, _get ammo_ and _get keys_.

1. When no zombies are near, _explore_ pulls the agent through the map.
2. Zombies appear. _Avoid zombies_ places force fields on each one. The agent does not stop exploring. Its path bends away from the zombies, and it shoots back whenever there is something to shoot at.
3. Its ammo is running low, so the _get ammo_ fields grow stronger. An ammo pickup nearby now pulls harder than exploring does.
4. The agent moves toward the ammo along a curve that keeps a safe distance from the zombies. No rule said "get ammo, but avoid the zombies on the way." The compromise comes out of the sum of the fields.
5. With ammo picked up, the ammo pull weakens and exploring takes over again, with no transition logic.

Adding a new behavior, such as _stay near cover_, means writing one new module that places fields on cover points. In principle, nothing else needs to change.

## Strengths

- **Natural, layered behavior.** Many motives act at once and blend smoothly, which gives rich behavior in a dynamic world without a large web of transitions.
- **Robust, in principle.** Noisy input should average out instead of causing abrupt changes of plan. I have not yet tested this with real sensor noise.
- **Cheap per agent.** Each agent only sums its own fields, which costs little, so the blending itself runs comfortably in real time.
- **Modular.** Each behavior can be developed and tested on its own. This is one of the most practical benefits: a new behavior does not need to know about the others.
- **Fast to tune.** During development, behaviors can be switched on and off while the agent runs. The agent just feels a different set of fields, and you see its behavior change immediately. This helps a lot when understanding and tuning an agent.
- **Open to any implementation.** Because the only interface is "place force fields", a behavior can be hand-written code, a state machine, a trained neural network or anything else.
- **Not tied to 2D.** The math is the same in any number of dimensions, although both my demos move on a flat plane.
- **Readable.** The force fields can be drawn on screen, so a designer can see why an agent moves the way it does. In my simulator you can click a robot to see its current fields.

## Known Challenges and How FFCAI Handles Them

Potential field methods have two well-known weaknesses in robotics. FFCAI has an answer to each.

### Local Minima

Force fields can cancel each other out at certain spots, so the forces sum to zero and the agent gets stuck. A classic case is a dead end, where the goal pulls the agent in and the walls hold it there.

FFCAI deals with this in two ways:

- **The world moves on.** In a dynamic environment the force landscape keeps changing. Often the agent only needs to wait a moment before the balance shifts and it can move again.
- **Move-on fields.** The agent can regularly drop short-lived repelling fields where it is standing, so it is gently pushed away from places it has stayed too long. The Dead Again player AI uses this to get out of dead ends. Adding repulsion where an agent has stalled is also a known way out of local minima in robotics.

### Knowing Where Things Are

Field methods assume the agent knows where the relevant objects are. In a game that is easy, because the simulation knows everything. A real robot has to rely on noisy sensors.

Part of FFCAI's answer is the field lifetime. When the robot senses something, it turns the reading into a field with a short lifetime. Each new reading that confirms it renews the field. If no new readings come, the field fades out quickly. A false reading just gives a brief swerve, like being startled by a shadow, while a real obstacle keeps being confirmed and keeps its field. This is exactly what happened with the mitten: a strong field from a mistaken reading, gone once the truth was clear. Summing many fields and moving physical focus points also smooth out noise.

This is the area that needs the most further work before FFCAI is used on physical robots.

## Related Work and What Is New

As far as I remember, I had never heard of or read about field-based steering when I had the "dead rat" moment. I knew Boids, but only as summing steering vectors from nearby flockmates, not as force fields. I only found out in 2026 that FFCAI can be seen to belong to a family of ideas with a long history:

- **Artificial potential fields** (Oussama Khatib, 1986) introduced attracting goals and repelling obstacles for robot arms and mobile robots.
- **Motor schemas** (Ronald Arkin, late 1980s) let several behaviors each produce a force vector, and the vectors were added together to steer a robot. Arkin later (1992) added hormone-like signals, modeled on the endocrine system, that change a robot's behavior based on its internal state, such as low fuel. That is close to FFCAI's hormones.
- **Boids and steering behaviors** (Craig Reynolds, 1987 and 1999) produced flocking and character movement by combining simple local forces. FFCAI builds on the same idea. Reynolds' path following also steers from a predicted future position, which is related to FFCAI's focus points.
- **Context steering** (Andrew Fray, 2015) is a game AI technique where behaviors write interest and danger values into a shared map of directions.
- **Influence maps** are a long-standing game AI technique that spreads values such as danger or control across a grid over the map, which units then read to choose where to go. They are usually shared by a whole side, while FFCAI's fields are private to one agent.
- **The social force model** (Dirk Helbing and Péter Molnár, 1995) simulates pedestrians and crowds as if moved by attracting and repelling social forces from goals, walls and other people.
- **Braitenberg vehicles** (Valentino Braitenberg, 1984) showed how simple wiring between sensors and motors can look like fear, aggression or love.
- **Field theory in psychology** (Kurt Lewin, 1930s) described behavior as the result of forces in a person's "life space", where goals and things have a positive or negative valence. Such things are, quite literally, attractive or repulsive.
- **Human steering** (Brett Fajen and William Warren, 2003) studied people walking to a goal around obstacles. A simple model, in which the goal attracts the walker's heading and obstacles repel it, reproduces their paths well, which suggests that people may not need to plan the route in advance.

In robotics, field methods were largely set aside in favor of other behavior-based approaches, mostly because of local minima and the need to know where objects are. They are now often taught as an elegant introduction to robot navigation rather than used in practice.

### Force Fields in the Mind, Not in the World

Most field methods describe the environment as it is: obstacles repel because they are obstacles, and goals attract because they are goals. My starting point was different. The dead rat was a field in my own head: private, driven by a motive, and simply wrong.

So in FFCAI the force fields describe the agent's mind, not the world. They are private, built from what the agent believes, and shaped by its moods. In that sense FFCAI is closer to Lewin's psychology and to studies of human steering than to the engineering origins of potential fields.

### Force Fields, Not Vectors

In motor schemas and steering behaviors, each behavior computes a vector for the agent's current position, every update, and the vectors are added together. In FFCAI, behaviors never return a direction. They place force fields that stay in the world between updates. This matters for three reasons.

**A field lasts; a vector does not.** A vector is only true for one position at one moment. A field is true everywhere, for as long as what it represents is still there. So a behavior can place its fields once, and the agent can react to them every frame as it moves, while the behavior itself only runs when its knowledge changes. Expensive behaviors, such as a neural network or a pathfinder, do not need to run at frame rate, and the movement stays smooth between their updates. For moving things, the behavior moves the field with the object.

**A field works at any position.** It can be evaluated at the body, at a focus point, or anywhere the agent might go next. Each time, it turns into a vector, but always the right vector for where that point is right now.

**Fields form a landscape.** A field is a natural way to say that something is attractive or repulsive. Added together, an agent's fields form a landscape of hills and valleys, and a good path is simply the way downhill. Because the landscape is defined everywhere, the agent can look ahead along it, not just react to where it is now. That is what focus points do. The landscape changes all the time as the world and the agent's hormones change, but only gradually, so the path ahead stays meaningful.

Fields can still balance out in a few places, which the move-on fields described under _Local Minima_ deal with.

Few of these parts are new on their own. What FFCAI adds is the combination: an architecture built around force fields as the single interface between behaviors:

- Force fields are placed in the world by behaviors, are private to each agent, and each has its own falloff and lifetime.
- Hormones affect whole behaviors, giving smooth shifts in priority over time.
- Focus points that are themselves moved by fields give the agent foresight, not just reflexes.
- Field lifetimes and move-on fields deal with noisy sensing and local minima.
- Any implementation can sit behind a behavior, from a few lines of code to a neural network.

Together they aim to turn a method known mainly for obstacle avoidance into a more general way of building and blending behavior, especially in games, where the main weaknesses of field methods matter least.

## Demonstrations

I have built two demos to test the method.

### Dead Again

The FFCAI player AI playing [Dead Again](/projects/project-dead-again/), a 2D zombie shooter, on its own. I built the player AI from scratch in my spare time over one month, including the FFCAI code itself. It was my first implementation of FFCAI. It uses short-lived move-on fields to get out of dead ends.

Watch what it does: it first explores up the level to find the ammo, then starts shooting and collecting. While it reloads the shotgun, it backs away from the zombies. Once it's loaded, it moves in close, where the shotgun works best.

{% include clips.html clips=page.dead_again_clips %}

{% include video.html id="p1xg_6snZZw" title="Dead Again: the FFCAI player AI playing." %}

### Robot Simulator (Unity)

A more physically accurate simulation. Several robots drive back and forth across a room, each heading for a point on a side wall and getting a new random goal on the opposite wall when it arrives. They avoid each other using only simple force fields computed locally by each robot, and each robot only knows about the robots inside its sensor range. The avoidance behavior places a field on each robot it sees, and the faster the two are closing in, the bigger the field. While they are closing in, it adds two smaller fields in front of the other robot, reaching farther ahead the faster it moves. Together they form a wedge, so a robot gets well out of the way of one coming toward it, but can still drive right behind one passing by.

Click a robot to see its current fields and steering point. You can also play with it while it runs: drag robots around, add obstacles and move them, pause, step or change the speed, and change almost any setting, such as the number of robots, how far they see, how strong the fields are, and the physics of the robots and their steering points.

{% include clips.html clips=page.clips %}

[Run it in the browser](https://onelifeleft.itch.io/ffcai) on itch.io (desktop only).

## Applications and Next Steps

FFCAI is strongest where the world is simulated and the agent can know where things are. That makes games the natural first home:

- **Enemies and companions** in action, shooter and stealth games, with layered motives instead of rigid states.
- **Crowds, flocks and wildlife** that move believably and react to the player.
- **Strategy and simulation games** with many units that need cheap, robust local behavior.
- **Designer tools**, since force fields can be visualized and tuned directly in the editor.

Longer term, I believe the method is also useful for robots, drones and other autonomous systems.

Next steps I would like to take:

- Package FFCAI as a reusable library or plugin for Unity.
- Rebuild the Dead Again setup in the Unity robot simulator, so the game AI runs in a more physically accurate world.
- Build a predator and prey setup, with flocks of predators hunting flocks of prey animals.
- Build an AI for a football (soccer) game, where positioning advice such as "mark your opponent" and "find space" becomes force fields, and the score and time left become hormones.
- Write up the method in more depth, with comparisons against behavior trees, utility AI and steering behaviors.
- Extend the robot simulator toward realistic sensing and test how well FFCAI handles noise.

## Open Questions

### Discrete Decisions

FFCAI works well for fluid, natural physical movement.

Discrete actions, such as deciding whether to shoot right now, throw a grenade or upgrade a skill, do not fit into it as naturally.

One idea I have not yet tested is a separate, non-physical "mental" force space. Each possible action or idea would have a fixed position in that space, and a mental focus point would be attracted to and repelled by them, just as the physical focus points are in the world. An action would be taken when the mental focus point settles on it. This could give agents believable traits such as hesitating or being torn between two ideas. It needs much more thinking and experimenting.

So far I have kept discrete decisions simple. In Dead Again, for example, the agent shoots whenever there is something to shoot at, which is all this top-down shooter needs.

### How Many Force Fields May a Behavior Place?

In my examples, most behaviors can place as many force fields as they like, as strong as they like. With a few behaviors that works well, but as an agent gets more of them, they risk fighting for control of it. I have already run into this in my robot simulator. When an experimental flocking behavior was attracted to every robot it saw, they all just clumped together, so now it only follows the few closest.

My current thinking is that each behavior needs a budget, a cap on the total strength of the fields it places, and that hormones should set how often it updates. Since all fields are summed, more short-lived fields alive at once pull like one stronger field. A stressed agent would run its avoidance behavior more often, and so feel its dangers more strongly.

### How Should Hormones Act?

Hormones can scale the strength of a behavior's fields, which is what I do today. But they could also change a field's reach, its lifetime, or which behaviors run at all. Exactly how hormones should affect the behaviors is something I have not settled yet.

The hormones probably need rules of their own. Their sum could be capped, so a very complex field space cannot stress the agent out. Some hormones could overrule others, since danger matters more than hunger. In the end the hormone model has to fit the game or simulation it runs in, and only experiments will show what works.

### Is FFCAI Useful for Robots and Drones?

The common view in robotics is that field methods are elegant but impractical. When I shared FFCAI with a robotics researcher, the two concerns that came up were exactly the ones under _Known Challenges_: local minima and knowing where things are.

My answers to both, move-on fields and short field lifetimes, are tested in simulated worlds, but not yet on physical robots or drones. I believe FFCAI can work well there, and my more physically accurate robot simulator in Unity is a step toward finding out. Whether FFCAI as a whole can handle the noise of the real world is the main open question.

## Conclusion

FFCAI blends many behaviors into one movement by letting each behavior place force fields instead of choosing actions. Because behaviors only share fields, each can be built and tested on its own, and the agent's movement comes from their sum.

What sets it apart from earlier field and steering methods is the combination: force fields that are private to each agent and last over time, focus points that let the agent look ahead, and hormones that shift its priorities smoothly. In my demos, they give movement that looks natural and is robust and cheap to run.

It drives the player AI in Dead Again, my first implementation of FFCAI, built from scratch in my spare time over one month. That AI can clear a level on Hard difficulty on its own. It also drives the robots in my Unity simulator.

The main open questions are how to fit discrete decisions in, how to keep many behaviors from fighting over the agent, how hormones should work, and whether FFCAI as a whole can handle the noise of the real world.
