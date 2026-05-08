# Rumble

**Rumble** is an action-survival roguelite inspired by *Vampire Survivors*, built from scratch using **LÖVE (LÖVE2D)** and Lua. 

The core premise of the game is to survive endless hordes of monsters while protecting a central village. To handle spawning and managing dozens of enemies simultaneously without performance drops, the game runs on a **custom-built Entity Component System (ECS)** architecture.

## How to Run (make sure to install **LÖVE** before)

1. You can drag and drop the main folder on top of the **LÖVE** shortcut.
2. Run ```love .``` (if you don't have **LÖVE** in path, use ```"path/to/love" .```) while inside the game's directory.

## TODO
- [x] Custom ECS implementation (Entity, Component, System, World)
- [x] Basic game loop and rendering system
- [x] Sprite handling and animation integration (anim8)
- [x] Player movement and state machine
- [ ] Collision detection system
- [x] Basic single-enemy spawning
- [ ] Enemy Swarms: System to spawn dozens of enemies dynamically
- [ ] Enemy Variety: Different types of enemies with unique behaviors/stats
- [ ] Protect the Village: Core objective mechanics (village health, attack logic)
- [ ] Combat System: Player attacks, hitboxes, and damage numbers
- [ ] Upgrade System: Leveling up and selecting randomized power-ups (Vampire Survivors style)
- [ ] Loot drops (XP gems, health items)
- [x] Basic player sprite and animations
- [x] Basic map/tile rendering
- [ ] UI/HUD (Health bars, XP bar, Level up screen)
- [ ] Sound effects for combat and footsteps
- [ ] Background music