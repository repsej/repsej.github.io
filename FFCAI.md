# FFCAI: Force Field Control AI

_A simple, robust way to blend behaviours in game and robot AI_

Dec 6, 2026

## Overview

FFCAI (Force Field Control AI) is a method for blending many behaviours into one coherent movement, in real time, for game characters and robots. I have developed it over many years, alongside a career as a game programmer.

The core idea is simple. Each behaviour an agent has does not decide where to go. Instead, it places attracting and repelling force fields in the world, and those fields affect only that agent. The agent is pushed and pulled by the sum of all its fields, and that sum is its movement.

The result is combined behaviour that looks natural and adapts to a changing world. It is also robust, fast, and easy to build: Each behaviour can be developed and tested on its own, and can be written in whatever way suits it best.

## The problem: blending behaviours

Any agent worth watching wants several things at once. A guard should follow its patrol, avoid the player's line of fire, stay near cover, keep out of its teammates' way and go for a health pack when it is hurt. The hard part is not writing each of these. The hard part is combining them.

The common approaches in game AI choose rather than blend:

- **State machines and behaviour trees** pick one active behaviour at a time. The agent patrols _or_ flees _or_ eats. Transitions are abrupt, and every new behaviour adds more transitions to manage.
- **Utility AI** scores the options and picks the best one. It is better at weighing needs, but the output is still a single choice.
- **Steering behaviours** do blend, by adding up desired velocities. They work well for local movement, but are usually limited to a fixed set of hand-written forces.

When behaviours are chosen one at a time, the agent looks mechanical. When they are blended badly, behaviours fight each other and the agent jitters or freezes.&#32;

## Origin: the dead rat.

The idea came from a night walk in the rain, about ten years ago.

I had spent the whole day trying to blend behaviours in the AI of the game I was working on, without success.

On the walk I saw a dead rat in the middle of the pavement, about ten metres ahead. It was disgusting, so I walked in a wide arc around it. I could feel it pushing me away from it. \
\
As I passed it, I looked back and saw that it was not a rat at all. It was a child's lost mitten.

The next day it struck me: a mitten does not push people away ... (and neither does dead rats). But my brain had placed a strong repelling field on the object because it thought it was something very unpleasant. My walking was still guided by my goal of getting home, but that field bent my path around the object without any conscious decision.

That was the insight. Force fields can be the common language that lets very different motives blend into one smooth movement.

I suspect this is (partly) how all animals navigate. \
\
It may help explain how a bird, with a small brain, can fly through a complex 3D world. \
\
(And it even shows in our language: we call people, places and ideas _attractive_ or _repulsive_.)

## How it works

FFCAI has four building blocks: behaviours, the fields they place, hormones that tune those fields, and focus points that the fields act on.

&#91;embedded content: FFCAI architecture · behaviours, fields, focus point, body\]

Each behaviour places fields, hormones scale them, and the summed force moves a focus point that the body follows.

### Behaviours place fields

A behaviour is a small module that draws on the agent's internal knowledge of the world and places force fields for its own agent. It never outputs a direction or an action. For example:

- **Avoid enemies** places a repelling field on every enemy the agent can see.
- **Don't starve** places an attracting field on food.
- **Patrol** places an attracting field on the next patrol point.

The fields are private. Another agent standing in the same spot feels nothing from them, because each agent sees the world through its own motives.

Behaviours do not observe the world directly. Each behaviour can access the agent's internal knowledge of the world, and chooses which parts of that state it operates on. That knowledge comes from the agent's perception and can be wrong or incomplete: an enemy may be hidden behind a wall, or a sensor may misread a shadow. To a behaviour, a wrongly perceived danger is as real as a correct one, just as the "dead rat" on the pavement was to me.

### Each field has a position, a strength and a falloff

A field is defined by where it is, how strong it is, and how its force falls off with distance. The falloff function is chosen per field. A wall might push hard only at close range, while a goal might pull gently from far away. Attraction and repulsion are simply positive and negative strengths.

Every update, the agent sums the force of all its active fields at its current position. That sum is the force that moves it.

### Hormones tune behaviours

The strength of each behaviour's fields can be scaled by internal "hormones". Hunger makes the _don't starve_ fields stronger, so food pulls harder the longer the agent goes without eating. Fear could strengthen _avoid enemies_, and boredom could strengthen _explore_.

This gives the agent moods and priorities that shift smoothly over time, with no hard switches between behaviours.

### Focus points stop the agent being short-sighted

Early on I found that fields acting only on the agent's body are not enough. The agent becomes short-sighted, like someone feeling their way in the dark. It reacts to what is right next to it but does not plan ahead.

The solution is one or more **focus points**: non-physical points that are also moved by fields. The body then follows the focus point instead of reacting to raw forces.

In my robot simulator, each robot has a steering point a short distance in front of it. The robot always drives towards that point. The steering point is repelled by other robots, attracted to the robot's goal, and held close to the robot itself. Because the steering point reacts to obstacles before the body reaches them, the robot curves around them early and smoothly. My game AI uses three such points of interest for different purposes.

## Worked example: a hungry agent under fire

Imagine an agent in a shooter game with three behaviours running at once: _patrol_, _avoid enemies_ and _don't starve_.

1. While nothing is happening, the only strong field is the patrol point's pull. The agent walks its route.
2. An enemy comes into view. _Avoid enemies_ places a repelling field on it. The agent does not stop patrolling. Its path simply bends away from the enemy, and it keeps heading roughly towards the patrol point.
3. The agent has not eaten for a while, so its hunger hormone has been rising. A food item is nearby, and its pull is now strong enough to compete with the patrol point.
4. The agent moves towards the food along a curve that keeps a safe distance from the enemy. No rule said "get food, but avoid the enemy on the way". The compromise comes out of the sum of the fields.
5. After eating, hunger drops, the food field weakens, and patrol takes over again with no transition logic.

Adding a fourth behaviour, such as _stay near cover_, means writing one new module that places fields on cover points. Nothing else changes.

## Strengths

- **Natural, layered behaviour.** Many motives act at once and blend smoothly, which gives rich behaviour in a dynamic world without a large web of transitions.
- **Robust.** Behaviours can be switched on and off while the system runs. The agent just feels a different set of fields. Noisy input averages out instead of causing abrupt changes of plan.
- **Fast.** Summing a set of fields is cheap, so the method runs comfortably in real time, even with many agents.
- **Modular.** Each behaviour can be developed and tested on its own. This is one of the most practical benefits: a new behaviour does not need to know about the others.
- **Open to any implementation.** Because the only interface is "place fields", a behaviour can be hand-written code, a state machine, a trained neural network or anything else.
- **Works in 2D and 3D.** The maths is the same in any number of dimensions.
- **Readable.** The fields can be drawn on screen, so a designer can see exactly why an agent moves the way it does. In my simulator you can click a robot to see its current fields.

## Known challenges and how FFCAI handles them

Potential field methods have two well-known weaknesses in robotics. FFCAI addresses both.

### Local minima

Fields can cancel each other out at certain spots, so the forces sum to zero and the agent gets stuck. A classic case is a dead end, where the goal pulls the agent in and the walls hold it there.

FFCAI deals with this in two ways:

- **The world moves on.** In a dynamic environment the force landscape keeps changing. Often the agent only needs to wait a moment before the balance shifts and it can move again.
- **Boredom fields.** The agent can regularly drop short-lived repelling fields where it is standing, so it is gently pushed away from places it has stayed too long. My game AI uses this to get out of dead ends.

### Knowing where things are

Field methods assume the agent knows where the relevant objects are. In a game that is easy, because the simulation knows everything. A real robot has to rely on noisy sensors.

FFCAI's answer is to let fields fade. When the robot senses something, it turns the reading into a field. If no new readings confirm it, the field fades away quickly. A false reading just gives a brief swerve, like being startled by a shadow, while a real obstacle keeps being confirmed and keeps its field. This is exactly what happened with the mitten: a strong field from a mistaken reading, gone once the truth was clear.

This is the area that needs the most further work before FFCAI is used on physical robots.

## Related work and what is new

I developed FFCAI independently, from my own experiments, before I had read about field-based methods. It belongs to a family of ideas with a long history:

- **Artificial potential fields** (Oussama Khatib, 1986) introduced attracting goals and repelling obstacles for robot arms and mobile robots.
- **Motor schemas** (Ronald Arkin, late 1980s) let several behaviours each produce a force vector, which were then added together to steer a robot.
- **Boids and steering behaviours** (Craig Reynolds, 1987 and 1999) produced flocking and character movement by combining simple local forces. FFCAI can be seen as a generalisation of Boids.
- **Context steering** (Andrew Fray, 2015) is a game AI technique where behaviours write interest and danger values into a shared map of directions.

In robotics these methods were largely set aside in favour of other behaviour-based approaches, mostly because of local minima and the need to know where objects are. They are now often taught as an elegant introduction to the field rather than used in practice.

### The key difference: fields, not vectors

In motor schemas and steering behaviours, each behaviour returns a finished direction vector, and the vectors are added together. In my experience this too often ends with opposing vectors cancelling out and the agent not moving at all.

In FFCAI, behaviours never return a direction. They place fields in the world, and the force is worked out from where the agent is right now. As the agent moves, the balance between its fields shifts, so it keeps flowing through the landscape instead of freezing. Focus points add foresight on top of this. Fields can still balance out in a few places, which the boredom fields described under _Local minima_ deal with.

This makes the method both simpler to reason about and far more reliable in practice.

What FFCAI adds is a complete, practical architecture built around fields as the single interface between behaviours:

- Fields are placed in the world by behaviours, are private to each agent, and each has its own falloff function.
- Hormones scale whole behaviours, giving smooth shifts in priority over time.
- Focus points that are themselves moved by fields give the agent foresight, not just reflexes.
- Fading fields and boredom fields deal with noisy sensing and local minima.
- Any implementation can sit behind a behaviour, from a few lines of code to a neural network.

Together these turn a method known mainly for obstacle avoidance into a general way of building and blending behaviour, especially in games, where the main weaknesses of field methods matter least.

## Demonstrations

I have built two demos to test the method.

| Demo                    | What it shows                                                                                                                                                                                                                                                                                                                                    | Link                                                                            |
| ----------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------- |
| Shooter game AI         | An FFCAI agent playing a simple shooter game on its own. It uses short-lived boredom fields to get out of dead ends.                                                                                                                                                                                                                             | [Video on YouTube](https://www.youtube.com/watch?v=p1xg_6snZZw)                 |
| Robot simulator (Unity) | A more physically accurate simulation. Several robots drive back and forth across a room, each heading for a point on a side wall and getting a new random goal on the opposite wall when it arrives. They avoid each other using only simple fields computed locally by each robot. Click a robot to see its current fields and steering point. | [Run it in the browser on itch.io](https://onelifeleft.itch.io/ffcai) (desktop) |

## Applications and next steps

FFCAI is strongest where the world is simulated and the agent can know where things are. That makes games the natural first home:

- **Enemies and companions** in action, shooter and stealth games, with layered motives instead of rigid states.
- **Crowds, flocks and wildlife** that move believably and react to the player.
- **Strategy and simulation games** with many units that need cheap, robust local behaviour.
- **Designer tools**, since fields can be visualised and tuned directly in the editor.

Longer term, I believe the method is also useful for robots, drones and other autonomous systems, using fading fields to cope with noisy sensors.

Next steps I would like to take:

- Package FFCAI as a reusable library / plugin for Unity.
- Rebuild the zombie shooter setup in the Unity robot simulator, so the game AI runs in a more physically accurate world.
- Build a predator and prey setup, with flocks of predators hunting flocks of prey animals.
- Write up the method in more depth, with comparisons against behaviour trees, utility AI and steering behaviours.
- Extend the robot simulator towards realistic sensing and test how well fading fields handle noise.

## Open questions

### Discrete decisions

FFCAI is very good at producing fluid, natural physical movement. Discrete actions, such as deciding whether to shoot right now, do not fit into it as naturally.

One idea I have not yet tested is a separate, non-physical "mental" force space. Each possible action or idea would have a fixed position in that space, and a mental focus point would be attracted to and repelled by them, just as the physical focus points are in the world. An action would be taken when the mental focus point settles on it. This could give agents believable traits such as hesitating or being torn between two ideas. It needs much more thinking and experimenting.

So far I have kept discrete decisions simple. In my zombie shooter demo, for example, the agent just shoots whenever it can, which is enough for a game of that size.

### Is FFCAI useful for robots and drones?

The common view in robotics is that field methods are elegant but impractical. When I shared FFCAI with a robotics researcher, two concerns came up: local minima, where fields cancel out and the robot stops, and the need to know where the relevant objects are, which a robot with noisy sensors often does not.

My current answers, described in more detail under _Known challenges_:

- **Local minima.** In a changing world the balance of forces usually shifts if the agent waits a moment. Short-lived boredom fields push the agent away from places where it has stayed too long. My game AI uses boredom fields to escape dead ends.
- **Uncertain positions.** Each sensor reading becomes a field that fades quickly unless new readings confirm it. A false reading causes a brief swerve. A real obstacle keeps being confirmed and keeps its field.

These answers are tested in simulated worlds, but not yet on physical robots or drones. I believe FFCAI can work well there, and my more physically accurate robot simulator in Unity is a step towards finding out. Whether fading fields hold up against real sensor noise is the main open question.
