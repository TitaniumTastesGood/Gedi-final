# Gedi-Final: Space Invaders

Singleton implementation:

The game has 2 singletons, the score manager and the wave manager.

The score manager is responsible for tracking the current score, and modifying the text at the top of the screen to accurately reflect the player's score. It also resets to 0 when the player dies.

The wave manager is responsible for summoning the 50 enemies at the beginning of the game, as well as resummoning them when the player kills every enemy, and when the player dies. It's also partially responsible for resetting the state of the game when the player dies.

Since the game never swaps scenes in the current state, technically all nodes are persistent, so these objects being singletons isn't useful in the current state. Theoretically though, if scene switching was added, then the singleton nodes would be useful.



Factory implementation:

The enemies are spawned via factory, with the only thing that uses the factory being the wave manager, since it's the only object that should be summoning enemies. The factory can summon 5 different types of aliens (with the only variation between them currently being colour). The wave manager uses this to make every row be a different colour of alien. If needed, this factory pattern could be expanded to include additional enemies with their own abilities, since I did not have time for unique enemy AI's, nor is that even really a thing in space invaders I think.



Observer implementation:

Signals are currently used between enemies, the enemy hivemind object, and the score manager. The enemy hivemind manages the full enemy ai, so it emits a signal every time the alien's are supposed to move, which all the aliens listen for. This is how I replicated the effect of all aliens moving as a cohesive unit as they do in space invaders. Enemies also emit a single whenever they die, attached with a reference to the now deceased alien. The hivemind object uses this to keep track of how many enemies are left alive, and for maintaining a list of all currently living aliens. The former is used to keep track of when speed increases should happen and when the next wave should be sent. The latter is uses to determine which aliens are eligible for shooting projectiles. The score manager also listens for this signal to keep track of increasing the score, however it does not use the reference to the enemy, all enemies give equally many points.



State implementation:

The player has a state on whether they are dead or alive. This is used to determine what the shoot button does. If the player is alive, it shoots a projectile. If the player is dead, it resets the scene. If the player is hit by an enemy or an enemy bullet, they are dead. When the player reloads the scene, they stop being dead.



Dirty flag implementation:

The projectiles do not run their movement script unless they are active, which one could interpret to sort of be a dirty flag. Space invaders is not a complicated games, I could not think of a place to use a more involved dirty flag implementation that would positively impact performance.



Object pooling implementation:

The bullets (both player and enemy) use object pooling. When a bullet is fired, it takes the next bullet in the bullet queue and spawns it. Once a bullet hits an enemy or reaches the other side of the screen it despawns, meaning it is rendered invisible and set inactive until spawned again, so bullets are not destroyed, and they are only created at runtime. When a bullet is spawned, it is moved to the end of the queue, meaning it is not fired again unless all other bullets were used, at which point is should have despawned already, or is at the very least off screen.



Plugin implementation:
There is no plugin. Not worth it.



Visuals:

Every single sprite in this game uses the default godot icon. This is because I am not an artist.

