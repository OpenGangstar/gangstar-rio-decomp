# Compiled units of the retail library

Retail was compiled as a few large files that each include many source files (a
unity build). This is an inference from two observations:

- `.init_array` of the pinned library holds 22 entries that point between game
  functions. GCC emits one such initialiser per compiled file that has static
  objects, as the last function of the file.
- Between two initialisers lie many unrelated classes, for example `GPS`,
  `Weapon` and `MiniMap`. Shared inline functions also stand together there
  instead of after each class.

A file without static objects leaves no initialiser, so a range below can hold
more than one compiled file. The first function of a range may still belong to
the range before it.

| Unit | End (initialiser) | Contents, largest classes first |
|---|---|---|
| 1 | `0x375e44` | JNI entry points |
| 2 | `0x4188ec` | Application, GS3DStuff, PhysicAttributes, LevelObject, GSCashShopMenu, WorldPart, GSMain |
| 3 | `0x454350` | GPS, Weapon, CHudManager, WeaponManager, MiniMap, HudScreen, Projectile |
| 4 | `0x49e0c4` | CustomSkyBoxSceneNode, SaveGame, StoryManager, AchievementManager, CStreamTexture, BulletTraceManager |
| 5 | `0x51aee0` | Player, Airplane, Car, Helicopter, Boat, SpawnMgr, Jetpack |
| 6 | `0x54e3c0` | CarSounds, SoundManager, StringManager, TouchScreenBase, CByteStream, DP_Default |
| 7 | `0x55b964` | ScriptManager, FindMarkers |
| 8 | `0x55fe74` | TrackingLog, TrackingLogEntry |
| 9 | `0x598608` | Character, CharacterTab, AllInOneInfo, AllInOneDefinition |
| 10 | `0x5b32d0` | FillIAPArray and the Native* functions of the menus |
| 11 | `0x5c7a04` | MenuMgr and the layouts |
| 12 | `0x5caad4` | EventManager |
| 13 | `0x5cd044` | Mission |
| 14 | `0x5d8684` | DayTime, SunMoonSetup |
| 15 | `0x5d88e8` | GSMoviePlayer |
| 16 | `0x5e2950` | GameObjectManager, Cell, MetatypeInfo |
| 17 | `0x5e70e0` | AnimationManager |
| 18 | `0x5e768c` | AnimObject |
| 19 | `0x5ec178` | ASprite |
| 20 | `0x617bb8` | Script commands |
| 21 | `0x62e46c` | Vehicle, VehicleTab, GetLodSceneNode |
| 22 | `0x634ebc` | WeaponShop, CustomShop, Shop, CarRentalShop |

## What this means for matching

GCC 4.4.3 has one budget for expanding inline functions per compiled file, and
serves the calls of the whole file in order of cost and frequency. How many
callers a helper has in the file also counts. In a source file with one class:

- A function can expand more than retail, because the budget is not used up.
  `--param large-unit-insns=N --param inline-unit-growth=0` then stands for the
  point where retail's budget ran out. Such a value is still fitted and needs
  its comment.
- C1 and C2 of one constructor can differ in retail.
- A shared helper or library member can stay a call because of callers in other
  classes of the unit. An explicit instance of that member, or a named real
  caller as WORKERS.md allows, stands for those callers.

When a function expands other calls than retail, first list both sets of calls,
then look for one rule that explains all of them: a helper that is always a
call, or a cut-off after a certain call.
