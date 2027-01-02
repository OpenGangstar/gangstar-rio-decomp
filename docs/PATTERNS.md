# Source forms that gave retail's code

Collected from the work on this library, sorted by subject. Check an entry against the function at hand before you rely
on it: each only says what worked or was seen elsewhere. Look for your difference in the table, then read that section.

How to read the brackets at the end of an entry:

- `[matched: X]`: X matched when the entry was written, as far as the old heading said so.
- `[seen: X]`: X was still open then, or its state was not noted. X matches in `src/game` today, but the form of the
  entry need not be in its final source.
- `(open)` behind a name: this function does not match today (3 January 2027).

"Estimate" is GCC's guess how often a branch is taken, in percent. "Late" means: expanded after GCC has made the
estimates. "Fitted" and "stand-in" are defined in docs/WORKERS.md, with the limits for both.

| What you see in the comparison | Section |
|---|---|
| A call too many or too few | Which calls are expanded |
| An unnamed function that looks like a copy with a constant argument | Clones for constant arguments |
| Right instructions, but whole blocks stand elsewhere | Order of the blocks; Branch estimates |
| One block too heavy or too light in a dump | The estimates of GCC in numbers |
| All blocks behind a loop misplaced; `mul`, `mla` for shifts | Scale, rounding and limits of the frequencies |
| A surplus copy of a block; conditional instructions for a branch | Copied, merged and threaded blocks |
| Operands of a compare exchanged, or of a product | SSA names and the order of operands |
| Two long-lived registers exchanged | Which value gets its register first |
| r0 to r3 or ip rotated in one place | Scratch registers of reload |
| Same code, other `[sp, #n]`; frame too small or too large | Stack slots and frames |
| Two neighbouring instructions exchanged; an address formed in one or two steps | Scheduling and the RTL passes |
| Loop test at the top or the bottom; counter or pointer as loop variable | Loops and induction variables |
| `fmacs`, `fmuls`, `fcmps` with other operands; vector parts in another order | Floating point and vectors |
| `uxtb`, `sxth`, moves around a call, an argument that seems surplus | Types, return values and overloads |
| The growth of a vector, `find`, map searches | Vectors, lists and maps |
| String release, `_S_construct`, `compare` | Strings |
| `operator->` assertions, releases of a pointer | Smart pointers |
| Literals or addresses in another order; virtual calls | Data, literals and vtables |
| Nothing helps in a single file | Flags; Neighbours and whole units; Ways of working |

## Which calls are expanded

### Before or after the estimates

- An inline function with one caller in the file is expanded before GCC estimates frequencies. With a second real
  caller (or an explicit instance or a kept copy that stands for it) it counts as a call in the estimates and is
  expanded later, even in rare blocks. Look for the real second caller first; the other means are stand-ins for it.
  [seen: GS3DStuff, Character::Update, CharacterProperties::getProperty]
- `used`, `extern template` and a second caller delay an expansion only if the body is larger than the call. Smaller
  helpers (`begin()`, `end()`, a single comparison) are always expanded before the estimates, so an early return in
  them gives no estimate. This is judged for each call: a growth of 2 passes, 9 and 13 do not. A test that disappears
  for a constant argument, such as `index >= 0` for index 0, still makes the body large enough. A tiny predicate
  marked `used` is expanded late if it takes no arguments, and early with an argument. [seen: World::UpdateStreaming
  (open), SpawnMgr, Character::equipWeapon, Character::updateAim, NPC::updateState, NativeGetSkillBonus, and 5 more]
- With `-fPIC` GCC 4.4.3 does not expand an external function that is not declared inline. [seen: GPS::_filterPath]
- A late helper with only one call is expanded early. If a constant is folded inside a helper, a call stands directly
  behind the test and the estimate changes (85 becomes 70); a default argument that passes the constant on prevents
  it. [seen: CCustomCuller::cullStart (open)]
- At a tight inlining limit, writing out `size()` and `capacity()` keeps them from staying calls.
- An implicit constructor emits C1 only and leaves more of the budget.
- A `vector::resize` without a visible body stays a call.
- Duplicated source instead of a helper reproduces repeated calls.
- **Explicit instance of `_M_insert_aux` under `-fPIC`:** it was never expanded here; a second caller allowed it.
  [seen: World::UpdateStreaming (open)]
- Under `-fPIC`, a global function that is not inline stays a call even when it is defined in the same file, and GCC
  does not treat it as `const`.
- **Body of a library function that stays a call.** Give it its real body: as a second caller it delays the expansion
  of its helpers. `__insertion_sort` did this for the compare in `SpawnZone::Spawn`. [seen: ContactListener]
- One condition around the body, instead of an early return, keeps the rest of the function hot, so that small
  destructors are expanded (`Weapon::reloadProjectile`). [seen: DayTime]
- A `static` function that is called once is expanded late, even in cold code, where `used` leaves the call.
- A second caller that delays an expansion must hold few copy constructions; otherwise `operator=` is expanded early.
  [seen: ScriptManager]
- A getter that retail expands only at its first use: natural body, and a small budget for the growth of the file.
  [seen: triBoxOverlap, NPC::updateState]
- A member that is only declared always stays a call. `extern template` keeps a helper with few callers from being
  expanded early. [seen: SpawnMgr::CheckDelayed]
- `extern template` on a constructor hides its body, so it stays a call.
- GCC expands a small inline function early only if the file does not grow by that. With a second real user it is
  still a call when the frequencies are estimated. ComputeShortestPath matches (7,000 bytes) as soon as RunAStar,
  which uses the comparison of two triangles three times, stands in the same file; `used` on the operator does not
  replace it (6,932 bytes). [seen: PhysicAttributes::ComputeShortestPath]
- Moving the loop and the final expression into a helper that is expanded late then gave retail's size and most
  registers.
- Two functions of one class that use the same inline operator can need one common file, because its expansion depends
  on the number of callers. [seen: PhysicAttributes::RunAStar, PhysicAttributes::ComputeShortestPath]
- A member that is expanded before the branches are estimated loses its own predictors. [seen: TrainManager::init,
  InGameAppStore::Update]
- Whether GCC expands an inline function early depends on the number of its callers in the file. For isCop() five more
  callers are too few and six are enough. Adding the real neighbours of a function to its file can therefore give the
  exact size. [seen: Character::getProperty, PhysicMgr::load2]
- A type in an anonymous namespace makes the functions of its vector local. GCC then sees that a `noinline` size() has
  no side effects, but only after it has estimated the branches. [seen: CStreamTexture::loadHighResMipmaps, CheckVram]
- GCC joins the blocks of a helper that it expands early before it estimates the branches, so such a helper does not
  hide a call. [seen: WorldPart::UpdateStreaming, PhysicAttributes::CreateCollisionForTri (open)]
- A constant that is chosen through a reference parameter with a default value is folded only after inlining. This
  changes what is expanded elsewhere. [seen: CCustomCuller::cullStart (open)]
- `always_inline` changes the order of `fcmps` operands, since it changes SSA numbers. [seen:
  SSegmentExt::CreateWallCollisionsList, FillIAPArray (open)]
- A search that is expanded late counts as a call in the estimates, whatever its loop does. [seen:
  CStreamTextureManager::UpdateStreamTexture]
- A shared helper of 13 instructions with three callers is expanded late without a mark: the hot call first, then the
  cold ones, which cost no growth. At 15 instructions the cold calls remain. [seen: SpawnMgr::GetValidPosition]

### Limits, prices and the queue of the inliner

- GCC does not expand a call that runs less than 0.1 times per call of the function if the code grows by it ("call is
  unlikely and code size would grow"). `--param hot-bb-frequency-fraction` moves that limit (1000 is the default); it
  is a stand-in and needs a comment. A form that was rejected only because such a call stayed deserves another test
  with it. A late `getInstance()` marked as used stays a call for this reason in `Character::equipWeapon`, which
  replaced two fitted limits. Inside a second `used` helper the same call is frequent enough. Removing `used` from a
  helper also cured a call that stayed. [matched: Character::getAttackableTarget; seen: Vehicle::_handleDestruction,
  WorldPart::updateBillboards, WorldPart::UpdateStreaming, GPS::_attachToPath, GS3DStuff::draw, and 8 more]
- Calls with equal priority are expanded in the order of the inliner's heap, which depends on the heap's size and
  history, and so on the other functions of the file and on the order of the explicit instances (two of `push_back()`
  together gave retail's choice once). It can be replayed exactly, so neighbour functions can be tested by
  calculation. Examples: `CustomShop::LoadStock` matches only beside `CarRentalShop::LoadStock` (classes that are
  adjacent in retail suggest one source file); in `CharacterTab` 40 calls have the same priority and the growth limit
  allows 16. An explicit instance of a library function that calls the helper once more (`std::string::assign` in
  `Application::Init`) keeps one more call in the queue. Such stand-ins are fitted and no evidence for the original
  file. [seen: SaveGame, GS3DStuff, GPS::_createGeometry, WorldTweak::SwitchSelector,
  CCustomFileSystem::addCustomPakArchive, PhysicAttributes::GetRandomDestination, and 1 more]
- GCC stops expanding only after the growth limit has been exceeded, so one more call is expanded than the limit
  allows. So `inline-unit-growth` can be calculated from `-fdump-ipa-inline-details`: find the last expansion that
  retail shows, and take the limit it reaches. The priorities in the dump of `-fdump-ipa-inline` give it directly.
  [seen: RescaleForIPhone5, updateWaitingToBeBoundTextures, DestructibleInfo::BackupGeometry, Character::canSeeTarget
  (open)]
- GCC expands calls in the order of growth divided by frequency, nested late helpers included. `used` on a small
  callee raises its key and can exchange two expansions; a second user does the same, because the body is no longer
  free (`size()`: 302 to 377); one more argument can reverse the order. Set the limit afterwards. [matched:
  CustomSkyBoxSceneNode, PhysicMgr::load2; seen: Character::canSeeTarget (open), updateWaitingToBeBoundTextures]
- When the last caller takes over the body of a function that nobody else needs, the body is moved, and the calls
  inside keep their own, unscaled frequencies. A function that is needed elsewhere is cloned, and its calls are scaled
  by the frequency of the call. So in the last expanded `push_back` the calls of `size()` stay out of line. [matched:
  TrainManager::init; seen: StringManager, SaveGame, LightZoneInfo::operator=, updateWaitingToBeBoundTextures]
- A helper that is called once and has no `used` is not stopped by the limit for the growth of the unit, nor is a copy
  for a constant argument that is called once. A helper marked `used` waits in the queue behind smaller calls, so a
  higher limit admits others first. [seen: Airplane::UpdatePhysic]
- GCC leaves a call unexpanded in a block that is rare beside the deepest loop of the function itself. [seen:
  CCustomCuller::cullStart (open)]
- If a raised `hot-bb-frequency-fraction` also expands an accessor that retail calls, only declare that accessor in
  the file. [matched: Character::Update]
- When some calls of one helper are expanded and others are not, the unit's budget ran out between them.
  `-fdump-ipa-inline-details` shows the running size: set `large-unit-insns` between the last expanded and the first
  called function, and mark the value as fitted. [seen: MaterialMesh::operator=]
- `operator new` needs its exception specification, `throw(std::bad_alloc)`; a call that may throw otherwise counts
  four instructions more in the inliner. TrackingLog::AddEntry matched with that and with two commented explicit
  instances. [seen: LightsManager, GPS]
- A large expansion of `std::find()` uses up the growth limit before later small functions get their turn. [seen:
  WorldPart::LoadGraphicalMap, WorldPart::UpdateStreaming]
- Placeholder types of members change the order in which GCC expands the calls of the whole file. Give members their
  real types before you fit a limit. [matched: LightZoneInfo::operator=, ScriptManager::update]
- Comparing expansion decisions at 64 places gives about 38 wrong ones by chance. A set is only better if it is
  clearly below that. [seen: GetTokens]
- If GCC expands only some of many equal calls, the growth limit stopped it, and the order of its queue decides which
  ones. The queue has to hold the same functions as in the original file: explicit instances in the right order, and
  the real body of another caller as `gnu_inline`, which emits no code. [matched: GPS::_createGeometry]
- Moving repeated code into a member makes the file smaller for GCC and changes the frequencies. Other small calls,
  such as `size()`, can then be expanded. [seen: CCustomCuller::cullStart (open)]
- A call such as `getInstance()` inside a helper is expanded into the helper first. Its low frequency in the caller
  then no longer protects it from the expansion. [seen: Character::canSeeTarget (open)]
- GCC expands the last calls of an inline function whatever their frequency if the function then disappears. So a file
  with enough calls of a helper (eight here) needs neither `used` nor a changed limit for unlikely calls. In a file
  with one function these two stand in for it. [matched: Character::collisionWithVehicle]
- GCC expands a call in a cold block only if the function does not grow by it. A vector passed by value lowers the
  growth, so a helper with value parameters may be expanded where one with references stays a call. [seen:
  GS3DStuff::draw]
- Behind `extern template` only the inline members of a class template reach the inliner. Other members stay calls and
  do not change the order of its queue, even if their bodies are visible. [seen: Application::Init]
- A test that GCC removes still counts as cost for the inliner, so it can change which callee is expanded first.
  [seen: SSegmentExt::CreateWallCollisionsList]
- When the inliner expands the last call of a function, the unused body is dropped and its size returns to the growth
  limit. One step more of the limit can therefore expand a call of another function as well, as with the two
  `operator->` there. Then no limit fits, and the body of a real caller has to be added. [seen:
  LevelObject::updateShaderTechnique]
- A member that is expanded late and holds the hottest loop makes the cold code of its caller heavier, because GCC
  does not see that loop when it weighs the calls. Small calls in the cold code are then expanded. [seen:
  CCustomCuller::cullStart (open)]

### Clones for constant arguments

- A constant argument can make GCC clone an inline function, which swaps the stack slots of its temporaries.
- If every call of a helper in a file passes the same constant, GCC clones the helper for it and expands the copy. One
  call with another value prevents this: a second list with elements of another size kept `__deque_buf_size()` a call
  in `SpawnMgr::CheckDelayed`. `noinline` stops the cloning too. An unnamed helper of retail can be such a clone,
  which stays a call because the growth limit of the whole file is used up. [seen: Mission::update]
- The unnamed helper at 0x51ce48 is GCC's own clone of `b2Body::SetAwake(bool)` for the constant `true`. The real body
  of `SetAwake` in the draft makes GCC produce it, in the boat file as well. [seen: DestructibleInfo]
- A late helper with the same constant argument in every call is copied for it if one caller is hot. The copy has one
  caller, so the unit does not grow, and GCC expands the rare calls too. As an inline template with an `extern
  template` declaration the helper is expanded after the estimates even in a cold place, where `used` with the same
  constant leaves a call; see `isNearFreeVehicle()` in `NPCUpdateState.cpp`. If the test for the constant stands in
  the caller, the helper stays a call. [seen: GS3DStuff::checkForDespawn, Map::loadMap, ScriptManager,
  NPC::updateState, grabAllInOne, DP_Driving::onKeyboardInput, and 1 more]
- Explicit instances of further string members stop the clones that IPA-CP makes.
- The function at 0x4a1844 is GCC's own `find.clone.0`. It appears when every use is written `name.find()` and no
  explicit instance exists. [seen: MaterialMesh::operator=]
- Three unnamed functions of retail are copies that GCC made itself for constant arguments: 0x598e70 is `quaternion(0,
  0, angle)`, 0x598f68 is `CMatrix4(other, EM4CONST_COPY)` and 0x598f88 is `intrusive_ptr(p, true)`. Writing the real
  constructors with their default arguments makes GCC produce all three with retail's sizes. So write the real
  function in place of an invented helper for such an address.
- The inliner prices a clone at the size of the original function, not at its own.
- For the copy that GCC makes of a late helper (GS3DStuff::checkForDespawn), a global object passed by reference
  counts as the constant argument. [seen: WorldPart::updateBillboards, WorldPart::UpdateStreaming]
- GCC's constant propagation clones a member whose callers all pass the same constant (`.clone.0` in the inline dump)
  and counts the calls inside it as too rare. If retail calls the plain function, try `-fno-ipa-cp`, a fitted flag.
  [matched: TrainManager::init]

### Stand-ins: explicit instances, `extern template`, `used`

- A constructor or function that is defined in its class is expanded early. Defined `inline` outside the class, with
  an explicit instance, it is still a call when GCC estimates the branches and is expanded later. The explicit
  instance is a stand-in and needs its comment. [seen: NativeGetString (open), PhysicAttributes::GetRandomDestination,
  PhysicAttributes::GetHeight]
- A constant argument makes GCC clone a member that has other users, and the clone is expanded first. [matched:
  Moto::UpdatePhysic]
- An explicit instance of a library member (`push_back`, `_M_check_len`, `size`, `string::find`,
  `vector3d::getLength`, `operator+`) keeps it a call, delays its expansion, and can decide ties.
- `__attribute__((used))` on a real small inline helper delays its expansion until after branch prediction, which
  fixes block order. This includes the out-of-class string functions of libstdc++ (`assign`, `_M_mutate`,
  `_M_replace_safe`, `_M_clone`, `_M_copy`, `_M_grab`). On `_M_dispose` it moves the cold release block.
- An explicit instance of the string constructor can replace `-fno-early-inlining`.
- Members of the C++ library (`std::string` among them) are declared `extern template` in the real headers: the body
  can be expanded, but the file emits no copy. An explicit instance without `extern` emits a copy that differs from
  the library's, which refers to `_S_empty_rep` directly.
- `extern template` together with an `inline` body expands a member late and fixes the stack order of temporaries.
- **Second caller.** An explicit instance of a library function that retail also has, such as `operator=(const char
  *)`, can be the second caller that keeps `assign` a call. [matched: TrackingLogEntry::load]
- If the retail library holds a shared copy of a library member that the function uses, instantiate it explicitly, for
  example `template void String::_Rep::_M_dispose(...)` or `template vector<Cell>::size_type vector<Cell>::size()
  const`. GCC then expands the member late, which changes the SSA numbers and with them the operand order of compares
  and the registers. Try this before `-fno-early-inlining`: `destroyVehicleSoundPacks` no longer needs that flag. Use
  only members that retail really has, and only the ones needed; further instances can undo the match. [seen:
  GameObjectManager::initGrid, SoundManager::destroyVehicleSoundPacks]
- A predicate marked `used` is expanded after the branch estimates. Group only tests that belong together, for example
  entering or exiting a vehicle. A `used` wrapper around a `getInstance()` call makes its arm the unlikely one. [seen:
  SpawnZone, ContactListener]
- An explicit instance of `_M_dispose` or `_M_grab` keeps the last call of it from being expanded for free. [seen:
  LightZoneInfo]
- `used` on `DayTime::Get()` gave `playCinematic` retail's size; it stands for the real callers `cleanCinematic` and
  `cleanCinematicNode`. [seen: FindMarkers, ScriptManager::playCinematic]
- A real second caller in the same file replaces `used` on a shared getter: `Player::onObjectAttacked`, which already
  matches, does this for `Player::switchContext`. [seen: SpawnMgr]
- Declaring a search helper `pure` can replace a fitted `used` mark with the same code.
- Weak functions stand in the first compiled file that emits them, so their addresses name that file. Of retail's
  named functions 10,737 are weak. `python -m tools.instances ADDRESS [WORD ...]` lists the library functions that the
  file around an address keeps out of line; use it before you choose an explicit instance, an `extern template` or a
  `used` mark. Presence proves the copy. Absence proves nothing, because the linker drops the copies of later files.
- A weak copy that stands only in a later file of retail proves that the earlier file emitted none. Without such a
  later copy, absence still proves nothing. An instance that is proved absent can still be a useful stand-in for a
  neighbour. [seen: GS3DStuff]
- `extern template void Vector<T>::push_back(T);` tells GCC that the function has a copy elsewhere. GCC then expands
  it only after the branches of the caller are estimated, as with a second caller, and emits no copy.
  ObjectFindRandom::update matched this way, where `used` (916 bytes) did not. Comment it as a stand-in, and name
  retail's shared copy.
- The number of `extern template` lines alone can change the code, so test pairs too, and keep only lines with a real
  copy. [seen: DestructibleInfo, LightZoneInfo::addLight]
- Late helpers for the calls on singletons, for `operator->` and for the reset of the cover (each with a commented
  `used`) replaced the fitted `-fno-early-inlining` and matched the function. [seen: Character::clean]
- Where retail expands a library function in some places and calls it in others, a second copy of it under another
  name, with a comment, gives both forms. [seen: SpawnMgr::CheckDelayed]
- `used` on an inline function with one caller can delay its expansion, which gives it branch estimates of its own.
  Small members are still expanded early. [seen: setupChildren]
- Explicit instances of string members delay their expansion and move the allocators' stack slots. [seen:
  WorldPart::LoadGraphicalMap, WorldPart::UpdateStreaming]
- The set and the order of explicit instances decide which call stays and which SSA names the values get. Unused
  declarations do not. [seen: GPS::_createGeometry]
- A test in an inline template with `extern template` is expanded late. If it returns a bool variable that an `if`
  sets, jump threading moves blocks. [seen: PhysicInfo::FindHeightWithCar, SunOcclusionVolume::GetLinearPoint,
  Vehicle::CreateBody]
- `used` on a singleton's `getInstance()`, as a stand-in for its other callers, can order the cold blocks of one
  caller. [seen: AllInOneDefinition::Init]
- A library member with a single caller is expanded too early. An explicit instance stands for the other callers of
  retail's file. Mark it `inline` if GCC says "not inlinable". [matched: LightsManager::deserialize]
- Retail's separate copy of a function that is also expanded elsewhere shows which calls were still calls when GCC
  estimated the branches. A function of the same original file that still calls a library member is the other caller
  that makes GCC expand it late. [seen: TrainManager::init]
- `#pragma interface` in front of a class together with `used` on its inline member gives a late expansion without
  emitted code. It is a stand-in for the shared copy in another file and needs its comment. [matched:
  TrainManager::init]
- Retail keeps only the first copy of a library function in the link. A copy far from the function's own code shows
  how that other file was compiled, and not necessarily how this one was. [seen: Character::collisionWithVehicle]
- A helper marked as used that contains getInstance() makes GCC expand getInstance() first. [seen:
  World::UpdateStreaming (open)]
- A second real user of an iterator helper delays the expansion of the helper; an explicit instance of the helper
  itself leaves it a call. `used` can also push an expansion past the inlining budget. [matched: Vehicle::Load]
- An explicit instance of a member that is expanded inline delays the expansion and changes the estimates. [seen:
  GPS::_attachToPath, GS3DStuff::draw]

## Branch estimates

### The estimates of GCC in numbers

- A call directly behind a test gives its side 29 percent and the other side 71. GCC reads only the first block of
  each arm. The label of an inlined constructor (one that is expanded early) in front of the call hides the call; so
  does a constructor whose arguments are calculated. Two tests, `if (x) {...} if (!x) {...}`, can so make the first
  arm unlikely without a hint. A loop in place of the call gives 50. The estimate is always added to that of the test
  itself: with a comparison (28) it gives 13.7, so 27 or 28 cannot stand alone there. [seen:
  HudScreen::getClickedTarget, Application::LoadProfile, Airplane::UpdatePhysic, LevelObject::TestRay,
  updateWaitingToBeBoundTextures]
- A helper that is still a call when GCC estimates the branches counts as a call: its side gets 29 percent and becomes
  cold, the other side gets 71. The same code written out gives 50. A helper that is expanded before the estimates
  gives no estimate for a call. [seen: PhysicAttributes::GetPathPos, Character::checkDestination,
  ContactListener::ProcessBeginContact, PhysicAttributes, GPS::_filterPath]
- An early return in a helper that is expanded late gives its side 39 percent and the other side 61. If the other side
  starts with a call (29), that side has 39. So a guarded call rises from 29 to 39 percent if the guard returns
  directly, or if the helper ends in `if (...) { call }`. With the same test in the caller the 39 percent are gone,
  because there the test does not end the function. If only one branch leads straight to the return, 39 and 28 combine
  to 20. Seen too: 29 percent becomes 21 and the body behind the return gets 39; a release function was entered in 29
  in place of 39 percent (dumps only). [matched: Player::updateHUD; seen: HudScreen::getClickedTarget,
  Application::LoadProfile, NPC::updateState, grabAllInOne, DP_Driving::onKeyboardInput, and 7 more]
- The constant that a helper returns has an estimate of its own, if the helper is expanded late. `return -1` counts as
  4 percent; use a bool predicate instead. A constant other than 0 and 1 on the path with the call gives 45 percent,
  and 39 without it. A constant of 2 or more replaces the estimate of the early return: 0.67 in place of 0.61. In the
  caller, a test of a flag in front of a call gets 29 percent, a comparison with a constant other than zero, such as a
  helper that returns -1, 51. [matched: LightZoneInfo::operator=, ScriptManager::update, Vehicle::Update,
  Character::getAttackableTarget; seen: PhysicAttributes::ComputeShortestPath]
- A null test gives 85 percent for the pointer that is not null. With a visible call behind it: 69.8 (70 was also
  measured); the call may stand in an inline helper such as `intrusive_ptr_add_ref()`, if the helper calls the member.
  If both sides contain a call it stays 85. With an early return in the other arm: 89.9; this needs a helper that is
  expanded late, expanded early it stays 85. With an early return behind the test: 78.3, also only in a function of
  its own that is expanded late. If the null side goes straight to the return: 90. [matched: NPC::updateState,
  Character::requestCombatToken; seen: CCustomFileSystem::addCustomPakArchive, PhysicAttributes::GetRandomDestination,
  PhysicAttributes::GetHeight, NativeGetSkillBonus, and 3 more]
- A comparison with a constant other than 0 gives 28 percent. This holds for `(value & mask) == mask` in a helper in
  place of 50 (with the mask as a parameter the code is the same `tst`), for an `int` guard compared with 1, and for a
  getter that returns an enum. An enum or int guard that leaves no trace in the code is a disguised branch hint and
  counts as the function's one hint. [seen: updateWaitingToBeBoundTextures, LevelObject::TestRay,
  SpawnMgr::GetValidPosition]
- `<= 1` tested directly gives 27 percent; together with an early return 36.6, and through a bool 50. `> 1` with an
  early return gives 37. Two tests of one count in a release give 29 in place of 39 percent. [seen:
  DestructibleInfo::BackupGeometry, ContactListener::PersistContact, SSegmentExt::CreateWallCollisionsList]
- Two estimates p and q of the same branch become p*q / (p*q + (1-p)*(1-q)). Examples: 28 (comparison with a constant)
  and 29 (call behind the test) give 13.7 percent, as measured in `InGameAppStore::Update`; 15 and 29 give 6.7; 69.8
  and 72 would give 85.6, 69.8 and 61 78.3. So a wrong percentage can mean that one of two estimates is missing. Read
  both from the dump before you calculate. [seen: NPC::updateState]
- A condition with `&&` or `||` that contains a call, even an inlined one or an accessor, goes through a temporary
  bool. GCC estimates the test of that bool anew at 50 percent, so later blocks look too hot, and the call behind the
  test does not count, also not in an `else` arm. Without calls the probabilities of the parts multiply. Two nested
  `if`s, or an `if` of its own for the call, avoid the temporary and keep the estimate of the call. If the tests that
  follow stand in the same condition, the factor of 50 is gone. (One older entry had 29 against 71 for the first test,
  with a late call in the second operand.) [matched: CameraManager::update, NPC::updateState,
  Character::requestCombatToken; seen: GS3DStuff::draw, AllInOneInfo, PhysicMgr::load2, and 12 more]
- A late bool helper returns one joined value. So the caller's test of it counts 50 percent, whatever early returns
  stand inside, and the estimates inside do not reach the block behind the call. Two tests held in one bool also count
  50, not the product of both. [seen: NPC::updateState, WorldPart::UpdateStreaming, CCustomCuller::cullStart (open),
  SpawnDebugs::onSetValue, CStreamTextureManager::UpdateStreamTexture]
- Two estimates are combined only within one branch. A predicate that is expanded late leaves two branches, and
  threading keeps the estimate of the first. [seen: GPS::_filterPath]
- GCC divides its 9 percent for leaving a loop by the number of exits, with at least 2 percent for each: with three
  exits each has 3. Every exit that is visible at that time counts, also exits that GCC merges or removes later: a
  throw in a function that is expanded early, or a call that does not return (`__throw_length_error`,
  `__throw_bad_alloc` in a vector's growth). More exits give the loop more passes (33 in place of 11 in one case) and
  a lower frequency inside: nine nested tests that leave a loop gave ten exits and brought the inner loop from 13 to
  9, below the limit of 10. A throw in a callee that is expanded late is no exit. Worth a test in every loop with a
  `push_back()`. If a block behind the loop is too heavy in the draft, count the exits that retail's source could have
  had: several `return` or `break` with the same target. [matched: HudScreen::getClickedTarget,
  Application::LoadProfile; seen: CStreamTextureManager::UpdateStreamTexture, CStreamTexture::loadHighResMipmaps,
  CheckVram, SSegmentExt::CreateWallCollisionsList, and 2 more]
- `continue` switches off the loop-exit prediction for its block: 50 percent in place of 4.5. Past an object with a
  destructor it gives that path a copy of the destructor of its own. A single `continue` merges with a cleanup call
  behind it and gives 29 percent. Without `continue`, a path that returns from inside a loop counts as a loop exit (97
  percent). A trailing `continue` in an outer loop disables the estimate for the inner loop's exit. [seen:
  AllInOneInfo, SpawnDebugs::onSetValue]
- An inlined constructor that leaves no code still ends the block in front of the next call, and does not change that
  block's estimate. [seen: CStreamTextureManager::UpdateStreamTexture]
- A getter that starts with a null test, or a null test that belongs to a conversion to a virtual base, hides the call
  that follows it from the estimate of the branch (85 percent in place of 69.8). [matched: WorldPart::UpdateStreaming;
  seen: GS3DStuff::draw]
- An inlined call in front of a real call hides the real one from the estimate of the branch. [seen:
  DestructibleInfo::BackupGeometry, ContactListener::PersistContact]
- A call in front of a list's constructor gives its side 29 percent; behind the constructor it has no effect. [seen:
  ContactListener::ProcessBeginContact]
- A block that goes straight to the return gives the other edge 61 percent. A test behind that block cancels this.
  [seen: ContactListener::ProcessBeginContact]
- The call estimate ignores calls without side effects, such as `strlen` or an empty function. [seen: AllInOneInfo]
- `<` between two pointers counts 50 percent and `!=` 85; a difference of pointers tested with `< 0` counts 27.
- GCC's call heuristic (29 percent) reads only the first block of the branch. Something that splits that block before
  the first call and is folded away after the profile pass gives the branch 50 percent. Known natural forms: the null
  test of a delete expression, and a test of a pointer or reference that later passes prove to be valid. A marker test
  without such a meaning is only a diagnosis and never goes into a draft. [seen: GSMain::update]
- Testing a pointer again starts the other side without a call: 29 percent instead of 50.
- An explicit instance of `vector3d::normalize()` changes the estimates of the blocks behind it. [seen: SunMoonSetup]
- A range helper that is expanded late keeps its own inner frequencies.
- A null test inside `isKindOf()` corrects the weights of the branches behind it. [seen: SpawnMgr, Mission::update]
- A null test on a pointer member in place of one on an integer gives 7 percent when a call follows. [seen:
  World::UpdateStreaming (open)]
- A late-expanded member with a lock object and two early returns raises its block from 29 to 51 percent. [seen:
  CStreamTextureManager::UpdateStreamTexture]
- An accessor by value (`getVelocity().getLength()`) keeps the estimate of a call (29 %); an expanded copy constructor
  in front of the call loses it (50 %). Test the negative case first where retail's estimate needs it. [seen:
  PhysicMgr, SaveGame]
- Where both arms of an `if` start with a call, the two predictions cancel and the branch gets 50 percent.
- A call to a late helper inside a tested block lowers the estimate of that block; so does returning a copy of a
  vector from it. [seen: Character::equipWeapon, Character::updateAim]
- `__builtin_expect` only sets a probability. With an expected false the path became so cold that PRE created no PHI
  nodes there. [seen: NativeGetString (open)]
- `switch (test) { case false: return false; default: return true; }` in an accessor, with the second test directly in
  the condition, gives estimates of 50 and 28 percent. [seen: PhysicAttributes::GetPathPos]
- A null test in front of a call keeps the call from lowering the estimate of the branch before it. The test
  disappears later. [seen: GS3DStuff::update, GS3DStuff::checkForDespawn]
- An inline accessor inside `&&` removes the 29 percent of the call from the block that it guards. One such block had
  moved most of Character::Update out of place. [seen: Character::slowToStop, Character::getAttackableTarget]
- `if (x <= 0) {call} else if (x > 0) {call}`: GCC removes the second test later, but only the first arm counts as a
  call, so it gets 13 percent in place of 27. [seen: Vehicle::persistCollision, Vehicle::Update, SpawnZoneTweaker]
- GCC removes a second test of the switch value inside its own case only after it has estimated the frequencies. The
  test leaves no code but lowers the weight of that case (1,111 to 542, or to 152 around a body with calls). [seen:
  InGameAppStore::Update]
- A branch of its own `if` in place of `else` counts as an early return for GCC (20 in place of 28 percent). If two
  cases share an assignment through a jump, its frequency is that of one of them; with a copy in each case GCC adds up
  both. [seen: Airplane::UpdatePhysic, DP_Driving::onKeyboardInput]
- A release helper that is expanded late (`used`, with a comment) lowers the estimates of the body of the loop around
  it. [seen: NPC::setTransparent]
- A lock object together with a return inside a branch makes that branch rarer. [seen: NPC::setTransparent,
  CStreamTexture::getTextureFromStream]
- Only a test that folds after the estimates lowers the weight of the first block of a case; real branches inside it
  do not. [seen: UpdateFarPlaneDistance, InGameAppStore::Update]
- An early return earlier in a branch changes the order of cold assertions with equal estimates. [seen:
  ScriptManager::playCinematic]
- A test that is always true, `end() - position >= 0`, lowered the block behind it from 190 to 138. It is fitted.
  [seen: GPS::_attachToPath, GS3DStuff::draw]
- A late helper with early returns raises the frequency of the code behind it. `isInside()` with an early `return
  false` corrected all float registers but one. [seen: HudScreen::getClickedTarget, Application::LoadProfile]
- A matrix made by a copy constructor counts as a call in the estimates; a trivial constructor followed by an
  assignment does not. [seen: Character::moveToVehicle, GPSManager::drawGPS]
- A copy constructor that is expanded before the first call of a block splits the block. The branch in front then
  counts 50 in place of 29 percent. [seen: NativeGetSkillBonus, LevelObject::TestRay]
- `else if (getDriver())` together with a second read of the driver removes the prediction for the call and lowered a
  block from 68 to 34. [seen: Moto::UpdatePhysic]
- `return a && b && c` in a late helper counts 50 percent for each test; early returns count 61. [seen:
  SpawnDebugs::onSetValue]
- A late helper that holds only a guarded block raises that block to 0.61. One that continues behind the block keeps
  0.50. [seen: GPSManager::drawGPS]
- If a function contains a call that does not return, GCC counts the calls in a join against both sides of a branch.
  [seen: WorldTweak::SwitchSelector, DestructibleInfo::BackupGeometry]
- A small inline comparison in a condition `a || b` changes the estimates of everything behind it. In TestRay the
  comparison of two Box2D vectors raised a block from 22 to 50 percent and corrected the frame and the GOT register.
  [seen: NativeGetSkillBonus, LevelObject::TestRay]
- An early return in a late helper lowered the weight of the report for a null text from 11 to 7. [seen:
  AllInOneDefinition::Init]
- A late helper that is called directly in a tested block lowered that block from 28 to 14 percent. [seen: GetTokens]
- An early return in a late helper gives the side that skips to its end 39 percent and the other 61. If the other side
  contains a call, that side has 39. [seen: DestructibleInfo::BackupGeometry]
- A signed test, `(int)path.size() > 0`, cancels the prediction that a call follows: 0.53 in place of 0.29. [seen:
  GS3DStuff::draw]
- A signed `<= 0` test on an early return in a late helper lowers that return further: 27 percent together with the 39
  of the return. [seen: GetTokens]
- If value range propagation removes a null test, the lower frequency of the removed branch stays behind. [matched:
  Vehicle::getLodNodes]
- When a late helper folds a test away, only the probabilities of the remaining branches count. [seen:
  Vehicle::Update, World::UpdateStreaming (open)]
- A late void member of the form `if (drifting || !(m > a)) { if (drifting) return; <late call> ... }` gives 39
  percent at the second test, while a block that both paths share keeps its estimate. [matched: Moto::UpdatePhysic]
- A call in a loop that is expanded late makes its block unlikely (29 percent). The rest of the loop gets hotter, and
  a value that does not change in the loop then gets a register. [matched: GPS::_createGeometry]
- Small late getters behind a test do not lower its estimate, probably because GCC knows that they have no side
  effects. A call that should give 29 percent has to store something or to contain a call itself (not proved). [seen:
  Character::collisionWithVehicle]
- A constructor that is expanded behind a statement that stays splits the block. A call behind it is then no longer in
  the block that the call heuristic looks at. [seen: PhysicAttributes::CreateCollisionForTri (open)]
- If two cases of a `switch` end in the same real test, a helper that holds this test and is called by both divides
  the frequency between them. The arm that is removed later has to end inside the helper; otherwise equal ends are
  merged in another order. [seen: InGameAppStore::Update]
- An `if (value == 5)` combines GCC's estimate for a comparison with a constant (28 percent) with that of a call
  behind it (29), which gave 13.7 percent. A `switch` with one case has no estimate for its constant, so only the call
  counts. On a real value this is a fitted form and no hint. Read the percentage from the dump before you calculate;
  do not assume 29. [matched: InGameAppStore::Update]
- A long `||` test in an inline function gets 50 percent at its first branch, and not the 71 of a branch in front of a
  call. This put all blocks of a function of 16,024 bytes into retail's order. [seen: GS3DStuff::draw]
- Two blocks at the end with equal frequencies: a null test around the whole later `if`, which GCC removes, lowers its
  block to about 85 percent. Inside the condition or around the call alone it gave another size. It is a fitted test.
  [seen: GPSManager::drawGPS, PhysicAttributes::TraverseKDTree]
- A block whose only successor is the return block also counts as an early return, even with a call in it, so the test
  in front of it gets 90 percent. A helper that guards its own pointer and returns a default value ends its null side
  inside the helper, and the estimate for a pointer (85) is left. Two null tests of a record, both fitted, gave the
  frequency that the sum's block needed. [matched: PhysicAttributes::GetHeight]
- `a && call()` followed by a second test of `a` adds frequency to the arm of the second test, through jump threading.
  [seen: Character::collisionWithVehicle]
- Whether the estimate for a call counts depends on a named variable or a temporary in front of the call. [seen:
  SSegmentExt::CreateWallCollisionsList, FillIAPArray (open)]
- `used` on a small inline wrapper, here `compare()`, keeps its call visible while GCC estimates. Behind a comparison
  of a character 28 and 29 percent then combine to 13.7, about half of what stood there before. [seen:
  CStreamTextureManager::UpdateStreamTexture]
- The destructor of a string temporary in the other path does count, but it leaves a second copy of its code. [seen:
  Character::canSeeTarget (open)]
- A state compared with a nonzero constant together with an early return gives 80 to 20. [seen:
  WorldPart::UpdateStreaming]
- A late helper for a real question (`isOperated()`: has a driver and is not destroyed) doubled the count of the block
  behind it in `Airplane::UpdatePhysic`.
- This compiler does not predict `goto` and `continue`. Only returns count. [seen: CCustomCuller::cullStart (open)]
- A pointer that is received as `const void *`, tested, converted and tested again keeps the second test until after
  the estimates. The code behind it then counts 85 % times 69.8 % of the block in front. The conversion keeps the
  first block alive, so that one keeps its own count. It is a fitted test. `a && b` on plain values, a second test
  without the conversion, and `&p->member` are folded too early. [matched: NativeGetMissionInfo]
- A late helper that returns at once in one arm lowers the arm with the work from 29 to 20.7 percent. GCC expands a
  helper with one caller early and the effect is gone. `-fdump-ipa-inline-details` prints the priorities, so read
  there whether a kept copy can be expanded at all. [seen: Airplane::UpdatePhysic]
- If both arms of a helper lead straight to the return, the arm written first gets 39 percent. A result held in a
  variable makes it 50 to 50. [matched: Character::checkDestination]
- A small helper that is used so often that it is still a call when the branches are estimated halves the branch that
  leads to it (call heuristic). Reading a value of the vector before the lengths restores it. [seen:
  PhysicAttributes::FillPointsFromZone]
- A test of a file-local static that is never written is removed after the inlining but keeps its estimate; a `static
  const` has no effect. Here it was the SDK's own switch, which published copies of the SDK confirm. Look for such
  switches in known library sources before a test is called fitted.
- Shares of a block in a test file: a call that does not return or is cold gives 0, a loop's exit 9 percent divided by
  the number of exits, and the other predictors tested at least 19. push_back() in a loop that runs once gives 3
  percent and retail's block order there, but retail shows no loop. [seen: CCustomFileSystem::addCustomPakArchive]
- A pointer that is tested once before a call and once behind a speed test needs only one fitted test, if both read
  the same local: vrp1 removes the second one, and the block order follows. [seen: World::UpdateStreaming (open)]
- Two blocks that round to cold weights are placed by weight. The branch hint gives 0.04 percent, a null test with a
  negative return behind it 0.7 percent, and the exit of a loop 9 percent divided by the number of exits. A block that
  retail places between such blocks says which predictor made it. [seen: CCustomFileSystem::addCustomPakArchive]
- A call directly behind a test sets its estimate (29 percent). If retail needs that weight for a nested test, only
  the call stands inside it, and the rest can follow under a flag. Four bytes of difference in the size may be nothing
  but the padding of a literal pool. [seen: Airplane::UpdatePhysic]

### Forms of tests that change an estimate

- A test that GCC removes only after the estimates leaves no code but lowers everything behind it. A second test of a
  pointer inside an inline helper, or an early return on a pointer that has been read through before, takes 10 to 15
  percent. Factors of 0.899, 0.942 and 0.985 were measured, and they multiply; a smart pointer with a call behind it
  gives 69.8 percent. A flag or condition that is tested again raises the block between the two tests. Such tests are
  fitted: at most two per function, with a comment. Look for the library's own tests first; these are source and need
  no allowance. [matched: Vehicle::setTransparent; seen: Vehicle::CreateBody, PhysicInfo::FindHeightWithCar,
  SunOcclusionVolume::GetLinearPoint, NativeGetSkillBonus, LevelObject::TestRay, and 4 more]
- `if (x) return true; return false;` and `return x;` are estimated differently. A helper with written-out results
  gives 50 percent, a plain comparison 28; `a == b ? true : false` stays at 28. Jump threading removes the additional
  test later. The choice moves cold blocks (a predicate with two returns brought a rare block in line), changes
  registers and, through the freed SSA names, operands of compares. Try both forms, and for two conditions also `if
  (!a && !b) return false; return true;` against `return a || b`. [matched: HudScreen::getClickedTarget,
  Application::LoadProfile; seen: MiniMap::draw2d, PhysicAttributes::RunAStar, PhysicAttributes::ComputeShortestPath,
  Vehicle::CreateBody, and 2 more]
- A named bool for the first conditions of an `&&`, or for a nested predicate, changes later estimates without
  changing the tests. Over the first tests it gives the last branch 50 percent in place of 29. For a nested predicate
  the outer test gets 29 percent, and the `return true` behind it more than 50. Over direct comparisons it fixed the
  far blocks of `CameraManager::update`. A bool that joins both paths of a test lowers the frequency of the block and
  moves it back. [matched: Player::updateHUD, GSMain::update, WantedLevelManager; seen: Player::canDetect,
  SpawnMetatype::Grab, GS3DStuff, and 1 more]
- Forms that change estimates and with them the block order; try them in both directions: nested `if` against `&&` (50
  against 24 percent in one case); `a || (b && c)` in front of one `continue`; `if (p) return;` against `if (!p) { ...
  }`; an early or a trailing `continue` (the latter moves a loop body out of line); an empty `case N: break;`; a
  repeated `else` call; `||` or one condition split into separate tests or returns; setters that return early; a
  default value that is assigned first; `if (a || b) { if (a) X else Y }` against `else if`; the choice between two
  calls computed into a bool first. An inline `isType()` keeps GCC from joining tests into a range test. Splitting `if
  (a || b)` also fixed the registers of comparisons. [matched: WorldPart::updateBillboards; seen:
  World::UpdateStreaming (open), Character::moveTo, Character::setRandomDestination, MiniMap::draw2d,
  JumpParentMarker::setupChildren]
- A bool that is tested twice keeps 50 percent in place of a pointer's 85. [seen: Character::collisionWithVehicle,
  GS3DStuff::draw, NativeGetProgressInfo]
- An odd block frequency decides a branch of 50 to 50 in the block order. Nested `if`s in place of `&&` change
  estimates, and the direction of comparisons, in other places too. [seen: Airplane::UpdatePhysic]
- A `break` and a flag that is tested behind the inner loop give the outer loop's end a greater weight than a `goto`.
  [seen: SpawnDebugs::onSetValue]
- An inline bool function that returns `true` early changes the probability of that test, for example from 50 to 39
  percent.
- `const bool x = ...; if (x && ...) ... else if (!x)` replaces a hint.
- As a last resort, and counted as a hint: an inline `equals(const T &, const T &)` on a bool makes GCC guess 28
  percent.
- A part of an `&&` test in a small inline bool helper, without "used", changes block frequencies and registers.
- **`&&` chain or nested tests.** An `&&` chain can create a block that joins its results. Later threading lowers the
  frequency of the body but not that of a call inside it, so the call stays in line. Nested tests move the call behind
  the function. [seen: SpawnMgr]
- Two `return false` tests joined with `||` raise the frequency of the next block. It then becomes a trace of its own,
  which stops an extra copy of the block. [seen: Player::canDetect, SpawnMetatype::Grab]
- Exchanging the arms of an if/else can replace a hint.
- A diagnostic `__builtin_expect` that is too strong, while 50% is too weak, points to a natural form between them: a
  named bool for a nested predicate (29%), a single `continue` that merges with a cleanup call behind it (29%; without
  such a call, `continue` counts 50% and changes no estimate) or an early return in a helper that is expanded late
  (39%).
- A loop that leaves with `beq` and returns with `b`: put the exit test behind the decrement, `if
  (__builtin_expect(last == first, true)) break;` (`GPS::_retrievePath`).
- A block whose frequency lies between two estimates: for `!a || !b` hint only `b`, and write it in the `if` itself;
  inside a helper it fails (`InGameTextLayout::Update`).
- Use these only after the natural forms, once per function, with a comment that calls the hint a stand-in.
- A bool that is set in steps, or a chain of negated if and else, in place of `&&` changes the order of the blocks and
  keeps a test that retail makes twice (Vehicle::UpdateCarSounds).
- `a ? b() : false` can match where `a && b()` does not. [seen: Update2Debugs::onSetValue]
- A flag for the failure in place of a `goto` halves the estimate of the next test. [seen: SpawnMgr, Mission::update]
- A predicate that returns its last condition does not trigger GCC's call heuristic. [seen: SpawnMgr, Mission::update]
- Two tests for "nothing to do", joined in one named bool, gave SegmentsIntersect its frequencies. [seen:
  PhysicAttributes]
- Early returns joined into one condition raise the frequency of the code behind them.
- Inline conversions that return a pointer or 0 change the estimated frequencies and with them the order of the
  blocks; so do two separate `if`s on a type in place of `else if`, and a bool getter with two returns. [seen:
  MenuMgr]
- A local bool for `||` that is tested negated makes GCC thread a jump and leave a block behind the return; that
  changes the schedule of the last block. A local bool for `&&` gives an estimate of 50 %.
- `__builtin_expect` on a null test stops GCC from joining the paths that are already known not to be null. [seen:
  WorldPart]
- When a hint is needed at all, try it on the whole joined condition as well as on each test: in
  AABBQueryCallback::ReportFixture only the joined one gave retail's blocks. [seen: Car::step]
- Store a guard with `&&` in a bool first: `const bool invalid = !a && b; if (invalid) return;`. GCC then estimates a
  lower frequency for everything behind it, which put all blocks of a switch in retail's order at once. Try both
  polarities: `valid = a || !b` gave the right order too, but 4 bytes more. In DP_Driving the same forms change
  nothing. [seen: DP_Jetpacking::onKeyboardInput]
- Conditions in one early inline helper, with nested `if`s and a single `return true`, change the estimates after jump
  threading and with them the order of the cold blocks. [seen: Character::equipWeapon, Character::updateAim]
- To make a late block hotter, put the guards in front of it in a bool and write a separate `if` in place of `else
  if`. [seen: InGameAppStore::Update, TrainManager::init]
- An early return in front of a loop lowers the frequency of the block behind it and keeps later assertion blocks in
  line.
- The result of the test above or below the box, stored in a bool first, makes the arm with the planes rarer. That
  decides the order in which the float registers are given out. [seen: Helicopter::handleRotorCollision]
- `return a || b` in an accessor halves the weight of the block behind its test. [seen: InGameAppStore::Update,
  TrainManager::init]
- `count > 0` in place of a `switch` or of `!= 0` raised a guarded block from 46 to 84. [seen: Moto::UpdatePhysic]
- A named bool for `a && b` halves the else block. [seen: Moto::UpdatePhysic]
- A branch hint can set a block's frequency to 0. GCC then loads nothing in advance for it, which retail seems to do.
  A hint that brings the words closer can therefore hide the real form. [seen: ContactListener::PersistContact]
- The result of a cast in a local of its own inside a nested `if` orders the blocks differently from `!a && !b`.
  [seen: LevelObject::TestRay]
- A condition moved into an inline member raised the edge behind it from 124 to 142 and corrected ten misplaced
  instructions. [seen: Moto::UpdatePhysic]
- `if (!(a && call())) {...}` in place of `continue` moves the cold call back to its place. Inline helper functions
  lose this effect. [seen: LevelObject::TestRay]
- A late helper that is called behind a compound test does not lower the estimate of the tested block. Here
  `!skipEmpty || length > 0` had to stay in the loop, with only the token block in the helper; that gave `skipEmpty`
  the weight for its register. [seen: GetTokens]
- A named flag that is joined with further tests (`isTrain && other && human`) lowers the estimates of everything
  behind it by one factor. [seen: ContactListener::ProcessBeginContact]
- A conditional expression and `if`/`else` with the same two values get different estimates (39 percent against 29 for
  one test). In a large `switch` this decides the order of many cold blocks far away: one case corrected 188 words.
  [matched: Character::getProperty]
- `||` with an inline call leaves a block with an old frequency; nested tests with `continue` avoid that. [seen:
  GPSManager::drawGPS, PhysicAttributes::TraverseKDTree]
- `if (object && isKindOf(...)) return true; return false;` gives the null test 70 percent, the form with an early
  return 78. [seen: SpawnMgr::GetValidPosition, SpawnMgr::Update]
- A single `return value` at the end lowers a nested test from 38 to 28 percent and changes no instruction. [seen:
  CCustomCuller::cullStart (open)]
- `if (A || B) continue;` in place of a nested `if` corrected the registers of the whole loop (106 to 18 words).
  [matched: SpawnMgr::Update]
- A condition that is merged into one value loses frequency when its jumps are threaded, and the block behind it then
  counts less in the sums. Separate tests with `continue` keep it. [seen: Character::getClosestVehicleFrom]
- An early return inside a null test (`if (object) { if (...) return visible; ... }`) gives the main path a higher
  frequency than the nested form. [seen: Character::canSeeTarget (open)]
- A getter with an early return for the empty case (`if (doorCount <= 0) return 0;`) gives the two successors of its
  test in the other order. That reverses a tie between two blocks of equal frequency further on. [matched:
  Character::collisionWithVehicle]
- `if (!ray) { if (side)` gives the inner block another count than `if (!ray && side)` does (55 against 65 here).
  [seen: Character::checkDestination]
- A helper with `if (!a && b) return false; return true;` turns the order of the two branches. [seen:
  Character::checkDestination]
- Before you add a fitted test for an estimate, try two real tests in one condition (here `objectFlags` and
  `isHuman()`), and a test of an outer pointer joined with the next one. In `ProcessBeginContact` these replaced three
  fitted tests without a change of the registers.
- The same test written through a helper and written out gets different estimates, so two blocks that tie can be
  parted by writing one of two equal tests in the other form. [seen: Character::canSeeTarget (open)]

### Scale, rounding and limits of the frequencies

- GCC scales all block frequencies so that the hottest block has 10,000. A hot loop, even a small one far above,
  lowers the entry and everything else; rounding of the small numbers then decides ties, sections and registers far
  away. An entry block below 10,000 in the dump shows it. A loop with a constant number of passes that GCC unrolls
  completely leaves no code but sets the scale: the copy constructor of a quaternion that copies its four parts in a
  loop, or the empty constructor loop of `b2WorldManifold::points` (entry 3,333; the frame has 324 bytes without it,
  340 with it, as in retail). In `DayTime::UpdateInfo` such a loop took the entry from 7,842 to 3,333. The rotation of
  `Player::switchContext` is copied in such a loop too. Blocks outside deep loops round to 0, 1 or 2, so the
  probabilities inside a loop can move distant blocks. Suspect this if many cold blocks stand in the wrong order. The
  form of the loop and the size and scope of a local array matter. [matched: GS3DStuff::drawShape; seen:
  GS3DStuff::draw, InGameAppStore::Update, TrainManager::init, JumpParentMarker::setupChildren,
  MiniMap::_calculateXYOffset, and 4 more]
- A block with a frequency below 10 of 10,000 is optimised for size: an index is multiplied with `mul` or `mla` there,
  above 10 with shifts. So each such product in retail (36 or 28 in place of shifts, for example) shows on which side
  of 10 its block lies. This holds for the factors of an index only; divisions by the size of an element say nothing.
  [seen: GS3DStuff::checkForDespawn, Map::loadMap, ScriptManager, Character::Update, CharacterProperties::getProperty,
  GS3DStuff::draw]
- PRE moves a load or a computation into a colder path only if that edge or block has a frequency of about 10 or more.
  If a load is not replaced, look for edges below 10. [seen: GSMain::update, PhysicAttributes::FillPointsFromZone,
  GPS::_filterPath]
- GCC leaves a call out of line when its block is estimated as unlikely (below 0.10 of the function). Raising `--param
  hot-bb-frequency-fraction` moves that limit. If most sections become exact with it, the source is right and only one
  estimated frequency is wrong. Work on the other sections with the parameter set, and look for the natural form last.
  If no natural form is found, the parameter may stay as a fitted flag with a comment, as in
  `src/game/world/SpawnZoneSpawnAll.cpp`. [seen: GSMain::update]
- A loop over a local that is never read changes the block frequencies and leaves no code. Use it as a diagnosis only,
  not as source. [seen: PhysicAttributes::FillPointsFromZone, GPS::_filterPath]
- The frequency of a loop's preheader is that of the header less that of the back edge. [seen:
  CStreamTextureManager::UpdateStreamTexture]
- Values reused across a cold path mean that retail's block was colder.
- A trailing array declared with one element distorts the estimated loop frequencies. Declare its real length. [seen:
  GS3DStuff]
- Exchanged registers of two long-lived values can follow the frequencies of the blocks that use them. To find the
  test that matters, put a hint on each test in turn. Then look for the natural form with that frequency; a labelled
  hint is the last resort. [seen: Update2Debugs::onSetValue]
- If GCC folds the test for self-assignment during the expansion, the block frequencies are rescaled (seen in a probe
  only). [seen: Application::Init]
- A common scale of all block frequencies never changes which of two blocks is more frequent. It helps only where
  rounding or GCC's limit for hot blocks decides, as in DayTime::UpdateInfo, and not in Moto::UpdatePhysic. [seen:
  Car::step]
- A cold block needs a frequency below 10. Working backwards from such limits, with the frequency of the entry block
  known, gave the last form. [seen: PhysicAttributes::RunAStar, PhysicAttributes::ComputeShortestPath]
- If the float registers differ only by a rotation, a block that is slightly too frequent can be the cause. [seen:
  Helicopter::handleRotorCollision]
- An estimate early in one case of a hot loop scales all other cases. [seen: Jetpack::UpdateSoundsAndParticles,
  Mission::update]
- Frequencies just below a step of the rounding can decide registers. [seen: DayTime::RegisterLights, Map::loadMap]
- A loop that moves into a late helper no longer scales down the frequencies of its caller. [seen:
  Character::moveToVehicle, GPSManager::drawGPS]
- A block whose frequency is exactly x.5 is rounded up or down depending on the sums before it. Three blocks that are
  all one too high point to one earlier block. [seen: Airplane::UpdatePhysic]
- If the frequencies of the edges into a PHI do not add up to the block's, GCC gives the missing part to the first
  argument. [seen: SpawnMgr::GetValidPosition]
- The hottest loop sets the scale of all frequencies, so it also decides how values that end in .5 are rounded. If one
  block is off by one, look at the header of the hottest loop. [seen: CStreamTextureManager::UpdateStreamTexture,
  Airplane::UpdatePhysic]
- Two nested loops of three passes each make the innermost test 12 times as frequent as the block around them, and not
  16. If GCC unrolls them completely, only the estimates stay. Retail must show a reason for such loops. [seen:
  PhysicAttributes::FillPointsFromZone]
- GCC joins a block with the code behind it and keeps the frequency of the first one. So a cold copy of a block makes
  the code behind it cold as well, and an assertion can leave the line for that reason alone. [seen:
  World::UpdateStreaming (open)]
- The place of a cold block depends on the count of the entry and not only on its own. Here a block stays in its chain
  at entry counts of 278, 316, 327 and 443, and moves to the end at 234 or less and at 322 and 323. Measured in this
  function only; the cause is not proved. [seen: SpawnMgr::GetValidPosition]
- Two arms of one test can tie or differ by 1 through rounding (2,157 gives 459 and 458, 2,210 gives 470 and 470).
  Parity is not the rule: with A = half of the frequency in front, the arms differ if 0.85 * A is less than 0.5 below
  an odd number. So a change of one in an earlier block can settle a tie.
- A call in front of a loop changes the count of the entry, and with it the limits of bbro for the place and the
  copying of blocks behind the loop. [seen: PhysicAttributes::GetTriangleFromPos]
- A bool or a helper for a test at the head of a function can raise the weight of the entry (here 1742 to 2500). All
  later blocks then become colder in relation to it, without a change of their own. [seen:
  PhysicAttributes::CreateCollisionForTri (open)]
- GCC keeps block frequencies as whole numbers. At a low entry count two blocks with different probabilities can have
  the same frequency, and no limit of bb-reorder can then part them. Look for a source that gives the function a
  higher entry count, or one block one unit more. [seen: SpawnMgr::GetValidPosition]
- A block with a frequency below 10 counts as cold at an entry scale of 10,000, so a search at the end of a function
  can lose its loop form. [seen: SpawnMgr::GetValidPosition]
- The frequency of an expanded function is scaled by its caller's block and rounded, so 0.96 becomes 1 and 1.66
  becomes 2. A whole search can count as cold or not by such a step. A search written in place keeps its own numbers.
  [seen: SpawnMgr::GetValidPosition]
- A loop inside code that GCC removes later still scales the estimates around it. Here it is the assignment of a
  quaternion, a loop over four components, in the part of _M_insert_aux() that moves elements. [seen:
  PhysicAttributes::FillPointsFromZone]
- A statement that stays in a block whose test vrp1 folds passes the frequency of that block on to the joined block.
  So the place where an iterator is stored can decide the order of the blocks behind it. [seen:
  PhysicAttributes::FillPointsFromZone]

## Order of the blocks

### How the block reordering works

- The block reordering (bbro) lays traces in rounds with falling limits. A block that is reached from the end of a
  finished trace comes first in its round; it compares the weight of the edge there, not that of the block. The others
  follow by frequency. The limit of a round is half the frequency of the entry: a block below it falls to a later
  round. Below 2,000 (20 percent) a block fell into round 3; another limit was 500 of 1,000. Blocks close to such a
  limit decide ties much later in the function, so look at both sides of it first. [matched: Vehicle::Load,
  CustomSkyBoxSceneNode, PhysicMgr::load2; seen: WorldPart, ScriptManager::playCinematic,
  ContactListener::ProcessBeginContact, and 1 more]
- Cold blocks follow their estimated frequency, so a distant misplaced block can come from an unrelated condition.
  Blocks of equal frequency change places through edits elsewhere, because the order of insertion and of earlier
  traces decides. Several exchanged pairs point to one earlier cause, not to one cause for each pair: look for the
  first tie, and search the replay for a change that turns them all. [matched: Player::updateHUD, GSMain::update,
  WantedLevelManager, Vehicle::SetUv; seen: Airplane::UpdatePhysic, ContactListener::ProcessBeginContact]
- bbro treats two successors whose estimates differ by less than about a tenth as equal. An edge has to exceed the
  other by more than that to be preferred; otherwise the rarer block can become the fallthrough. An `else if` with the
  same condition, which the compiler removes, halves the frequency of that arm. [seen: GPS::_filterPath,
  GS3DStuff::draw, World::UpdateStreaming (open)]
- A trace ends when its edge falls below 5 percent of the entry's frequency. It ends in front of a loop if its block
  has only 5 percent of it. [seen: SpawnMgr::GetValidPosition]
- A block with a share of 50 percent or more is laid out in line. One with less than 0.40 moves behind the end of the
  function; an early return in a late helper gives 0.39. [matched: LightZoneInfo::operator=, ScriptManager::update;
  seen: GS3DStuff::draw]
- With equal probability, GCC joins the longer trace. [matched: GSMain::update, WantedLevelManager]
- Cold blocks with equal frequencies come out of GCC's heap in an order that depends on the number of nodes in it. A
  group in the right order but rotated points to a few blocks more or less elsewhere, not to the group itself. [seen:
  GPS::_createGeometry]
- The cause of a wrong cold block can lie in a call far away: one vector insert that is expanded late (`extern
  template`) corrected the order of nine assertion blocks, none of which the replay had named. [seen:
  PhysicMgr::load2]
- Late expansion of a helper reorders blocks with equal estimates without changing the estimates. Two of the three
  exchanged pairs were corrected by expanding `pushFromSlope()` and the stop late. [seen: Airplane::UpdatePhysic]
- Whether a block is laid in line depends on the frequency of the block with its test, not only on the probability of
  the test. [seen: LevelObject::TestRay]
- A doubled null test can push a block just below half the frequency of the entry, which ends the first trace of the
  block reordering. [seen: GPS::_createGeometry, SpawnMgr::GetValidPosition]
- Blocks with more than a twentieth of the frequency of the entry start a trace of their own early in the block
  reordering. [seen: ContactListener::PersistContact, Vehicle::setTransparent]
- The block reordering lays its traces in rounds with falling limits. Two exit tests in a loop can push the block that
  leads to the exit under the limit of a round (here 141 against 151). Everything behind the loop then moves to the
  next round, whose lower limit keeps skipped blocks in line. Compare the "Trace n (round n)" lines of
  `-fdump-rtl-bbro-details`. [matched: Vehicle::getLodNodes]
- Between branches of nearly equal frequency GCC keeps the order of the source. [seen: NativeGetSkillBonus]
- A block of one instruction with two predecessors always forms a trace of its own. [seen: Character::canSeeTarget
  (open)]
- A trace that is glued to its predecessor says nothing about the order in the heap. [seen:
  SaveGame::LoadValueFromFile, ContactListener::ProcessBeginContact]
- Blocks of equal frequency follow the order of their edges in the heap. Jump threading of a stored flag sets that
  order: an inlined function that stores true and then false on `!= 0`, and two separate `if`s on its result, put
  three mirrored pairs right. [seen: FillIAPArray (open)]
- A condition written in place of a flag can start an extra trace in bb-reorder, which reverses ties among late
  blocks.
- bbro may put a cold block at the end of the function and pay with a jump back, which costs one instruction. Whether
  a loop counts as hot can differ between PRE and the passes after complete unrolling; the estimate for the exit of
  the loop in front decides it.
- bb-reorder ends a trace in front of a block that has several predecessors and is not longer than a jump. The other
  successor then comes early. [seen: PhysicAttributes::CreateCollisionForTri (open)]
- With equal frequencies, a block comes first if its neighbour starts a trace of its own. [seen:
  Character::canSeeTarget (open)]
- Within one round of the block order the heavier start of a trace comes first. [seen: World::UpdateStreaming (open)]

### Forms that moved blocks

- For two blocks of equal frequency, a negated `if` exchanged them.
- `delete p` behind a test of `p` moves later cold blocks.
- `a && b` in an inline bool member or in a named bool changes block order. Naming both float products of an `||` puts
  its block out of line.
- An accessor call inside a condition can move its test out of line. [seen: SpawnZone, ContactListener]
- Flags tested in one inline member (`isFireSilent()` in `Boat::_handleDestruction`) fix the order of assertion
  blocks.
- Nested bool helpers that are expanded late fixed the block order in `WantedLevelManager::update` (3 words left).
  [matched: GSMain::update]
- Five tests joined by `&&`: putting the first three into a static predicate placed a clamp block as in retail. An
  early `if (!isActor())` in front of the rest placed the tail. [seen: NPC::Update]
- Not proved by a match yet: `if (a && b && c) return false; return true;` with negated tests moves a cold
  `push_back`. [seen: NPC::Update]
- `doorCount > 0 && doors[0].user` in place of getDriver() moves the block for a vehicle without a driver. [seen:
  Character::moveTo, Character::setRandomDestination]
- A helper with several returns that sets a local flag moves the cold block to retail's place. [seen:
  PhysicAttributes]
- `x = a; if (c) x = b;` put a cold block in retail's place without a hint (Car::step).
- For blocks with equal estimates, `const bool drifting = x > 0; if (drifting) { ... } if (!drifting) { ... }` in
  place of `else` moved the cold block into retail's place. [seen: Car::step, Car::UpdatePhysic]
- Separate guards in place of an `else if` gave retail's cold blocks and the order of the spilled words on the stack.
  [seen: GetTrackingData]
- getInstance() marked as used, together with the whole test stored in one bool, moves the test out of line. [seen:
  Vehicle::getNearestDoor]
- Nested tests in place of `&&` in the last case of a late helper keep the joined value. [seen:
  Vehicle::persistCollision, Vehicle::Update]
- Two separate blocks that clear the same members, together with a late helper for fading out, gave retail's size.
  [seen: Vehicle::persistCollision, Vehicle::Update]
- Car: a helper with written-out results leaves the steep block at a frequency of 80; a late member with an early
  return gives 97 and retail's order of the three calls, but moves other blocks. [seen: Boat::UpdatePhysic,
  Car::UpdatePhysic]
- `owner && (a || b)` in one condition can put late blocks right where nested tests do not.

### Copied, merged and threaded blocks, conditional instructions

- In `CCustomFileSystem::addCustomPakArchive` an assignment to the count inside the growing path keeps the limit of
  the length as a conditional move.
- The order of the cases of a `switch` controls which equal tails are merged, and so the size.
- GCC sorts case labels and drops empty cases, so only copies of a shared call change the order of a switch's blocks.
  Cross-jumping adds the frequencies of separate copies; labels in one group, or a shared label, count once. [seen:
  AABBQueryCallback::ReportFixture, EngineCar::movePointOnPath, NPC::updateState, grabAllInOne,
  DP_Driving::onKeyboardInput, NativeGetSkillBonus]
- Equal cases of a switch with separate bodies are merged late. The merged block has the sum of the frequencies, and
  that moves it forward.
- GCC merges equal ends of blocks only if at least five instructions are equal. The exception is a tail of three that
  is a whole block (see the entry on a tail of three). [seen: GS3DStuff::draw]
- `--param max-jump-thread-duplication-stmts=2` keeps a bool or null test that has two statements before it and that
  dom1 threads away otherwise; a bare test is still threaded. Use it as a diagnosis or as a fitted flag with a
  comment. Two matched functions of `DestructibleInfo` need it, so try the flags of a class's matched files before you
  search for new ones. [seen: World::UpdateStreaming (open), DestructibleInfo::BackupGeometry]
- The if-conversion after reload (ce3) converts only blocks that stand next to each other. It skips a block when
  another one lies between it and its join, and it does not make a conditional move if the block falls through into
  the common test (`find_if_case_1`). If retail leaves a short branch unconverted, a block stood there at that time.
  Diagnosis: move an arm behind the `return` with `goto`. That is no source form; look for the pass that would append
  such a block. Equal arms do not help, because GCC merges them before ce3. [seen: InGameAppStore::Update,
  Character::Update, Vehicle::_processAccel]
- A block that jump threading has copied stands last during reload.
- `switch` instead of `if (type == N)` avoids the unlikely-call guess. The order of cases decides ties.
- A virtual callee that returns `bool` instead of `void` keeps two calls from being merged.
- `count > 0 && items[0]` threads repeated tests.
- `if (n <= 0) return 0; return x != 0;` controls which paths share a `return 0`.
- Exchanging the branches of an if/else can stop if-conversion and the duplication of blocks.
- `&&` with one inline test of the flags avoids copied blocks; the order of the operands of `||` in a type test
  changes the size.
- Comparing bit-fields through references keeps GCC from merging the comparisons. [seen: ScriptManager]
- **Seen, not proved by a match:** `if`/`else` on a flag instead of two separate tests lets GCC thread the next null
  test before partial redundancy elimination (`ProcessBeginContact`). [seen: SpawnZone, ContactListener]
- The block reordering pass copies a return of one instruction behind a trace when it is the likeliest eligible
  successor.
- Two separate early returns give the return its own epilogue in line; one joined test does not. [seen: WorldPart]
- **Keeping a test from being threaded.** A signed member that is passed as unsigned adds a conversion statement
  before the next test, which then stays below the jump threading limit. In `DestructibleInfo::update` this replaces
  `-fno-tree-dominator-opts`. Try it wherever a file still needs that flag.
- Equal blocks of a switch: an edge that is merged is replaced by the last edge. [matched: CameraManager::update]
- One `Println(ok ? a : b)` is duplicated for each branch and gives the ending of `SaveGame::LoadAndApply`.
- The block order of a switch also depends on a case without code. Try another key for it (DP_Bike: 12 in place of 5).
  [seen: StoryManager::gameReset]
- Cases that share one block in retail can be several labels of one `case`. [seen:
  CustomSceneNodeAnimatorTrackBlender::createFilter]
- Crossjumping tries the block directly in front of the join first, so GCC's chain of blocks decides which copy stays.
  An inline helper that returns bool can change that (WantedLevelManager::update).
- In an inline predicate, `if (a != 0 && b != 0) return false; return true;` can give two jumps to one later block,
  where `a == 0 || b == 0` gives conditional instructions (seen in `InGameAppStore::Update`).
- A hint on an outer condition can move a small cold block out of line, so that the ce3 pass no longer makes it
  conditional. [seen: GPS::_createGeometry]
- Cross-jumping accepts a tail of only three equal instructions if it is a whole block, and the first such tail cuts
  its partner. The csa dump (`-da`) shows the merges, so the order of the cases decides which copies remain. [seen:
  SaveGame::LoadValueFromFile, Map::loadMap, DayTime::UpdateInfo]
- A helper that is expanded late and returns the condition in each branch stops PRE from folding the test. [seen:
  Vehicle::persistCollision]
- In cross-jumping a case takes a whole shared body only if it stands before the case whose tail cuts that body.
  [seen: Map::loadMap, SaveGame::LoadValueFromFile]
- The edges of a switch enter GCC's heap of blocks by case value, so the order of the cases in the source has no
  effect there. [seen: InGameAppStore::Update, TrainManager::init]
- Two equal stores in separate guards are merged by GCC, which costs the instructions that retail has twice. [seen:
  NPC::updateState, ScriptManager::loadScriptFile]
- The edges of a switch share the weight evenly. Only later passes, such as jump threading, can make them differ by a
  point. [seen: TrainManager::init, InGameAppStore::Update]
- The ordering of blocks copies a block with a test that forms a trace of its own. Compare the lists of traces
  (`-fdump-rtl-bbro-details`) and steer with null tests and with `!= 0 ... return`. [seen:
  Application::setDefaultMaterialTechnique, HudScreen::getClickedTarget]
- `if (p && shadow) continue; if (p) {...}` gives the pointer two registers and keeps the null test. [seen:
  NPC::setTransparent]
- A `switch` with one case in place of an `if` kept a block from being turned into conditional instructions and
  corrected two exchanged float registers. [seen: Vehicle::_updateNPCEngine]
- `!a && !b` with exchanged arms in place of `a || b` gave a real branch for an arm that only sets a constant. [seen:
  Vehicle::_updateNPCEngine]
- `if (a && b) return ...; if (a) ...` in place of nested tests keeps two inlined copies apart that cross-jumping
  otherwise joins. [seen: WorldPart::UpdateStreaming, WorldPart::updateBillboards]
- The first dominator pass does not thread a jump through a block of more than 15 statements. Computations written in
  front of the test count, although GCC sinks them later. [seen: UpdateFarPlaneDistance, InGameAppStore::Update]
- A `switch` with one case around `a && !b`, in place of `if (...) continue;`, turned the operand order of a compare
  of the loop index. [seen: Vehicle::getNearestDoor, Airplane::UpdatePhysic]
- `cmp; movcs` against a limit is a minimum. GCC folds `a < b ? a : b` to it only for values, not for variables (`+a`
  makes a value). [seen: PhysicAttributes::IntersectSegmentWithTriEdge]
- Mixing `return ...;` with `value = ...; break;` in the cases of a switch reorders the cold blocks while the size
  stays the same. [seen: CharacterProperties::getProperty]
- A `switch` with one case on `bool(pointer)` hides the null value from the dominator pass. With `case false` first, a
  plain `cmp` stays. [seen: CCustomFileSystem::addCustomPakArchive, Application::Init]
- Whether GCC duplicates a block can depend on rounding: it compares twice the frequency of the block with that of the
  edge. [seen: DestructibleInfo::BackupGeometry, ContactListener::PersistContact]
- Jump threading can leave merged blocks with a frequency that is far too low. Do not calculate with these values.
  [seen: Character::checkDestination]
- A block copy that jump threading leaves in front of the epilogue stops the last if-conversion pass for the blocks
  before it. [seen: Vehicle::_processAccel]
- Value range propagation threads jumps through an `if`, but not through a `switch`. A switch with one case on an int
  keeps a test whose result GCC could prove. A switch on `pointer != 0` avoids the 85 percent that GCC estimates for a
  pointer test. Both are fitted forms; docs/WORKERS.md has the limit. [matched: AIController::update]
- Put the work that belongs to a result into the helper (here the end of the sounds and a flag), so that the caller
  only returns. This raised the entry's estimate, and the block reordering then no longer copied blocks below a tenth
  of it. [matched: Vehicle::Update]
- Nested tests with one common exit share the cleanup of the objects. [seen: PhysicAttributes::CreateCollisionForTri
  (open)]
- The last if-conversion pass turns at most 5 instructions into conditional ones, 10 with an else branch. Retail's
  function looks as if the limit were 3 there, and no value of `-mtune` or `-mcpu` that was tested gives that. So the
  blocks were probably longer at that time. [seen: Vehicle::_processAccel]
- VRP follows a `bool` back to the comparison that made it; DOM knows only the `bool` itself. So a null pointer that
  is tested through a `bool` stays hidden from DOM, until `forwprop3` folds the comparison into the last use that is
  left. [seen: CCustomFileSystem::addCustomPakArchive]
- GCC copies a small block to the jumps into it when such a jump has a frequency of 1,000 or more. A surplus copy can
  so be avoided by a helper that lowers the frequency. [seen: Character::canSeeTarget (open)]
- `beq` after `cmp r2, #0` for a test `> 0` shows that vrp ran on the original's test. Without it GCC writes `ble`.
  [seen: NativeGetString (open)]
- Two copies of a block with assertions are not joined if only one of them is hot, because the texts come from the
  pool in the cold copy and from the stack in the other. [seen: CCustomCuller::cullStart (open)]
- A block that two failures share: if both lead to a second test whose result is known, such as the -1 that a helper
  returns, vrp1 sends both past the test into one copied block. The copy is made after `mergephi` and keeps its PHI
  nodes, so dom does not thread one of the failures to a return of its own. [seen:
  CCustomFileSystem::addCustomPakArchive]
- Equal cases of a `switch` that share one body in retail can be separate in the source. Cross jumping joins them only
  after the blocks are placed, so the blocks need the frequency of separate cases, and the order of the cases decides
  which copies are joined. [seen: SaveGame::LoadValueFromFile, ContactListener::ProcessBeginContact]
- A `switch` on a test hides the equality from dom2, but vrp of GCC 4.4 then learns nothing from it either. forwprop
  folds a bool with a single use back into the test. [seen: DestructibleInfo::BackupGeometry]
- Two equal arms of a test are merged after the registers are given, and then the test disappears. Its only trace is
  that the tested value stayed live longer. Such a test counts as a fitted test. [seen: Character::Update]
- A helper with `bool result = a; if (!result) result = b; return result;` keeps two comparisons apart that `return a
  || b;` would change for the code around it, so that equal arms can still be merged. [seen: Character::Update]
- dom2 visits the block for length 0 last, because the splitting of critical edges appends it. [seen:
  DestructibleInfo::BackupGeometry]
- Equal arms of a condition (`if (a) { X } else { X }`) stay apart through register allocation and are merged
  afterwards. Until then the values in X count twice, which can change a register far from any other difference.
  Retail's code cannot show the condition, so this is a fitted form, and each comparison in it counts. Look first for
  a condition that holds a call: that call stays visible. [matched: Character::Update]
- If ce3 converts a short branch that retail kept, look for a condition that is tested twice in the function. Jump
  threading moves the join behind the first test to the end of the list, the neighbours of the short branches change,
  and ce3 leaves them alone. Exchange the arms of the first test as well: here that made 13 wrong words 0. The second
  test is a fitted form if GCC removes it. [matched: Vehicle::_processAccel]
- A null-safe helper on a pointer that is known already: GCC removes the test late, and its block is made behind the
  others.
- If threading empties a join, the original block stays for the target of the first predecessor, and the copies serve
  the others. [seen: Character::checkDestination]
- Jump threading takes weight from the block in which two tests join. With the test in a static function of its own,
  the block keeps its full weight (180 and not 90), which changes the order of colouring. Compare the weights of the
  blocks before and after vrp1. [seen: GPS::_filterPath]
- The source of the missing test is a second test of the count at the start of a helper. A load and a conversion in
  front of the repeated test keep dom1 from threading it; vrp2 then does, and no code is left. [seen:
  DestructibleInfo::BackupGeometry]
- A threaded copy of a block that holds only a jump is removed as a forwarder, so its arm stays in place. [seen:
  FillIAPArray (open)]
- vrp2 adds an assertion behind a load through a pointer, and that counts towards the limit of its threading. [seen:
  DestructibleInfo::BackupGeometry]
- dom2 alone skips the test of a count if PRE makes a PHI for the pointer but none for the count. That needs the
  pointer calculated again behind a store and used by the caller. [seen: NativeGetString (open)]
- When a test is threaded, the target of the first incoming edge keeps the original block and its weight. A value that
  is set behind a call in one arm keeps that arm as a block of its own, so vrp2 threads it as one edge. [seen:
  DestructibleInfo::BackupGeometry]
- The test that GCC keeps although its result is known: vrp2 skips the test of the count, and then dom2 must be unable
  to prove the comparison, for example because one side is read through the base class. A constructor that is expanded
  late leaves a label that splits a join from its test, so no jump is threaded. [seen: NativeGetString (open)]

## SSA names and the order of operands

### Rules

- GCC puts the SSA name with the smaller number (the older one) first in a comparison or a product when it folds. The
  value of an inlined function gets a higher number than a plain expression of the function itself. Example: a local
  that only copies an expanded `size()` takes the younger name; computed in the function (`end().base() -
  begin().base()`) it keeps its own older name. Rows that are read in the outer loop, with sums from loops over the
  elements, turn a product. [matched: SpawnMgr::GetValidPosition; seen: Character::requestCombatToken,
  Character::getClosestVehicleFrom, setupChildren, triBoxOverlap, SpawnMgr::Update, and 2 more]
- The operands follow the SSA numbers, so moving a loop into an inline member or helper turns them: the counter then
  gets another name than in the function itself. Both directions were noted, a later name in `grabAllInOne` and an
  older one in `CCustomCuller::cullStart`, neither proved by a match: read the dump. The value of an inlined getter is
  younger than the index of a loop. [seen: CCustomCuller::cullStart (open), GS3DStuff::draw]
- PRE reaches a low released name only if it takes enough names first. [seen: Character::canSeeTarget (open)]
- GCC 4.4.3 orders the operands of a commutative operation or an equality compare by the numbers of their SSA names.
  When only such a pair differs and the real library headers give the same pair, the containers are not the cause;
  look for what numbers the names in the function itself. Forms that changed the numbers in
  `SpawnMgr::UpdateSpawnCenters` (see its comment in `src/game/world/SpawnMgrCenters.cpp`): a getter that returns a
  plain pointer instead of a smart pointer by value, one computation moved into an inline helper, and a parameter
  taken by value instead of by reference.
- A comparison through another pointer type keeps a second name for the pointer. [seen: std::find, std::list,
  GetTrackingData]
- reassoc2 puts the higher SSA number first in a `MIN_EXPR`. [seen: Character::updatePhysic,
  CustomBillboardSceneNode::onAnimate]
- Each VRP pass can exchange two names that it knows to be equal, so an argument of a call can depend on the number of
  exchanges. [seen: WorldPart::LoadGraphicalMap]
- On a path where two pointers are known to be equal, vrp2 can replace one by the other. [seen: setupChildren,
  triBoxOverlap]
- The value range pass does not replace a pointer by an equal one of an incompatible type. A text pointer that is
  stored as `void *` keeps the begin and the end of an empty text apart. It also removed an extra `mov` in
  NativeGetSkillBonus. [seen: JumpParentMarker::setupChildren]
- When GCC leaves SSA form, it writes the zero initialisations of a loop in falling order of the versions of the PHI
  nodes. [seen: Character::requestCombatToken]
- GCC keeps a tested value as the constant of another variable only if both are the same variable; the field is then
  read into that variable without a conversion. [matched: NPC::updateState, Character::requestCombatToken]
- The value range pass turns `&&` into `&`, which the partial redundancy elimination can then fold. [seen:
  Vehicle::persistCollision, Vehicle::Update, SpawnZoneTweaker]
- The pass that renames copies keeps two pointers apart if their types are incompatible. [seen:
  Vehicle::persistCollision, Vehicle::Update, SpawnZoneTweaker]
- The value range pass gives each loop variable two names, so one counter in place of two keeps the names of other
  values apart. [seen: Character::getProperty, PhysicMgr::load2]
- The pass copyrename can give a temporary sum the name of a destination. Both then share a register, and the
  allocator makes no copy. `-fdump-tree-copyrename-details` prints why names are joined or stay apart. [seen:
  NativeGetProgressInfo, NativeGetOutfitTooltips]
- Inlining always makes fresh SSA names, in the order of expansion, and never takes freed ones. If an operand needs a
  higher number than values that come from other inlined functions, it has to arrive by a later expansion. A shift of
  the list cannot do it. [seen: AllInOneDefinition::Init]
- GCC merges a flag and an iterator with the result variables. A compare of them survives only if it is still a
  condition when the partial redundancy pass runs. [seen: AIController::update]
- The copy rename pass joins temporaries of the partial redundancy pass only if they have one type. Two pointer types
  for the same address separate the calculations, because the partial redundancy pass no longer shares them. That is
  not the same as two registers for one shared value (`SpawnZoneTweaker`). A cast of the finished address changes
  nothing. [seen: NativeGetString (open)]
- The tree passes merge two equal comparisons only if their results have the same type (`int` against `bool`). [seen:
  GPSManager::drawGPS, PhysicAttributes::TraverseKDTree]
- Placement new in `push_back()` marks the end of the vector `no-tbaa` in the points-to analysis
  (`-fdump-tree-alias-details-alias`). The tree passes never exchange a marked pointer with an unmarked one, so VRP
  finds that two are equal and replaces nothing. `--param max-fields-for-field-sensitive=0` removes the difference; it
  is a fitted flag. [seen: NativeGetOutfitTooltips, SSegmentExt::CreateWallCollisionsList]
- `!(a == b)`, `.base()` or a loop with plain pointers removes the last register copy that `a != b` can leave. [seen:
  NativeGetOutfitTooltips, SSegmentExt::CreateWallCollisionsList]
- `last - first == 0` is folded to a comparison of the two pointers. [seen: NativeGetSkillBonus, Character::Update]
- The names that PRE makes behave as unmarked, so a `no-tbaa` mark does not protect a value that PRE has replaced. The
  marks do not explain this function. [seen: DestructibleInfo::BackupGeometry]
- Only an inlined `operator new` that receives the place sets the `no-tbaa` mark, whatever the type and the other
  arguments are. A cast through `void *`, a helper that returns `void *` and a plain assignment do not. [seen:
  FillIAPArray (open)]
- The dominator pass records an equality such as `limit = last` on a stack with one marker for each dominator level.
  When it threads a jump over a block's only edge or false edge into a block that has several predecessors and a test,
  it removes one marker too many. The record is then lost early, and the later uses keep their own names, as in
  retail's growing path of `push_back()`. [matched: PlayerCustoms::SetBonus]
- If copyrename joins one of two equal sums with the variable that it is assigned to, the register of the other is
  lost. Give both sums the same other type (`static_cast<const void *>(text) + size`) and cast only the destination
  back. PRE then still sees them as equal, but copyrename cannot join them, because the types differ. Retyping only
  one of the two does not help. [matched: NativeGetProgressInfo]
- The mark `no-tbaa` can keep a copy of a pointer alive. Its block is then merged and not removed, and passes on its
  frequency. [seen: DestructibleInfo::BackupGeometry]
- copyrename does not join two variables if both have a symbol memory tag. PRE is the last pass that gives such tags,
  so a pointer that is read through before PRE can stay apart from its copy. [seen: SpawnZoneTweaker]
- Retail sometimes loads a value again on the edge from a loop to the code behind it, because the variable of the PHI
  node was not joined with the value before the loop. A `const void *` for the result of the search, set on both ways,
  keeps the two apart: copyrename4 then reports "Incompatible types". A fitted form, to be commented. [seen:
  SpawnZoneTweaker]
- reassoc orders the operands of `min(a, b)` by rank, and a read through a const pointer can have another rank than
  the same read through a pointer that is not const. Dropping `const` turned the last comparison of two lengths.
  [matched: SpawnZoneTweaker]
- A string header returned as its base type gives a second register for the same address; `const void *` does not do
  that. [seen: NativeGetString (open)]
- A const pointee does not keep two pointers apart: `T *const *` and `T **` are one type for copyrename, so a
  const_iterator does not separate anything. `const void *` does.
- After a test on a pointer that is cast from an integer, GCC does not replace the integer by 0. Such a test keeps the
  pointer's estimate, while the integer itself can share its value with an integer result.
- The first value that is named after a variable keeps the variable. Later ones become copies, and the parts of a
  vector are numbered Y before X there. [seen: PhysicAttributes::GetTriangleFromPos]
- On an edge where a comparison is true, dom records "left operand = right operand". So `h == empty` and `empty == h`
  give different lookups behind it, and PRE may turn one into the other between dom1 and dom2. Expand puts pointer
  registers before integer ones in comparisons. [seen: NativeGetString (open)]

### Released names: PRE, scalar replacement, induction variables

- PRE takes the versions of its PHI nodes and loads from the freed SSA names, the last freed first, in falling order
  while released names last. The versions decide the operands of comparisons, so two or more released names can
  exchange them. Compare the versions in the `.pre` dump and score only the variants in which their order is right: 2
  of 216 forms of `load2` had it. Reads that GCC removes later free names: a member read again in place of a local,
  sizes read again in `compare()`, or `operator[]` through `begin()`. [seen: PhysicMgr::load2,
  Character::requestCombatToken, WorldPart::LoadGraphicalMap, WorldPart::UpdateStreaming]
- ivopts takes the SSA name that was released last for a new counter, and gives two names to each new counter before
  the converted one. So the loop that is processed before decides the operand order in the comparison of the next.
  Names released by copyprop4 and dceloop1 feed it. Predicates with reference parameters, and `getDriver()` in place
  of `hasDriver()` as the last test, change these names. [seen: Jetpack::UpdateSoundsAndParticles, GS3DStuff::draw,
  Mission::update]
- The early scalar replacement (esra) numbers the parts of a small structure or local class object with the names that
  forwprop1 and ccp1 have freed, the last one first. The numbers decide operand order and the order in which the parts
  are cleared or copied. A `b2Vec2` that is declared and then assigned usually takes two names. [matched:
  PhysicAttributes::GetRandomDestination; seen: Car::UpdatePhysic]
- dce1 frees the names of PHI nodes with one argument, and PRE uses them again, the last one freed first (the order of
  the text was also seen). To change PRE's names without a fitted test, move a test that exists already into an inline
  bool function with two returns (`if (test) return true; return false;`): its result leaves such nodes. Two such
  functions, `isArray()` and `isAllocated()`, were needed together in `NativeGetSkillBonus`. [seen:
  PhysicAttributes::GetRandomDestination, FillIAPArray (open)]
- `build/shared/nd.py` shows the shift of the released names (`--pass esra` for that pass). It is wrong if a form
  changes both the released names and the names that PRE takes, if a later pass renames an operand, and inside a group
  of names that are released together (these come back in the reverse order). Then compare the names in the dumps
  directly. [matched: LevelObject::TestRay; seen: Moto::UpdatePhysic]
- The names that PRE can reuse are those that vanish between the dumps of fre and copyprop2, in the order of the
  blocks and with the last statement first within a block.
- The details of the `.pre` dump list the SSA names that PRE takes, in order. A tool that shifts this list shows how
  many names retail has released more or fewer before PRE, and whether any shift at all gives retail's order. If none
  does, the number of names between the wrong places must change, and a change at the start of the function cannot
  help. [seen: SSegmentExt::CreateWallCollisionsList]
- The name that PRE takes can also be too low. An explicit instance that frees fewer names corrects that. [seen:
  WorldPart::LoadGraphicalMap]
- PRE hands the released names out in the order in which the loads appear, so the order of the loads in the source
  decides which value gets which name. Reading a pointer's target once into a local takes one name more. [matched:
  LevelObject::TestRay]
- Dead end: a name declared `__restrict` keeps what dom2 knows about a value, because GCC does not copy a plain
  pointer into it. No match came from it. [seen: DestructibleInfo::BackupGeometry]
- The order in which members are assigned decides the order in which an object is split into registers.
- **Repeating an expression instead of copying a local** changes which SSA names are freed, and with them the operand
  order of later compares (`padded = getPosition() - start` in `SaveGame::SampleAndSave`).
- SRA takes the numbers of its PHIs from freed SSA names, and that decides operand order. [seen: DayTime::UpdateInfo]
- For values that live after a loop, the vrp1 pass takes its numbers from the names that copyprop2 freed last, and
  those stand in the last blocks of the function. In CCustomSceneManager::drawAll they were base class casts for the
  last calls. Moving those calls into inline members gave higher numbers and corrected a comparison in the middle; the
  text of the loop does not matter.
- The names that the vrp2 pass makes for asserted values decide the operand order in the end test of a copy loop.
  [seen: GPS::_createGeometry]
- The forwprop1 pass releases the names of negated conditions and of `&this->Base` conversions that inline members of
  a base class need. The early scalar replacement uses them again, the last released first. So inline getters of a
  base class late in a function change the operand order of earlier products (Boat::UpdatePhysic). A getter in one
  half of a function may fit by chance: keep it only with other evidence.
- An explicit instance of a small inline operator can change the order in which the scalar replacement numbers the
  components of a vector, without a change of size. Look for a shared copy in config/symbols.tsv first. [seen:
  FillIAPArray (open), Character::equipWeapon, DayTime::UpdateInfo]
- When GCC leaves the SSA form it joins only the names of one variable, so named results of a search decide whether
  two stepped pointers stay separate. A comparison of enumerations adds a conversion that moves the load; with int
  there is none. [seen: EngineCar::movePointOnPath, SpawnMgr::UpdateSpawnZones]
- Accessors declared in the derived class and not in its base release no SSA name for the conversion. That fixed
  several operand pairs in `Car::UpdatePhysic` (see the entry on getters of a base class and forwprop1). [seen:
  Car::step]
- The copying of loop headers and the partial redundancy elimination (PRE) each make an equal PHI node. The conversion
  out of SSA joins pairs of equal cost by SSA number: if the number from PRE is lower, extra moves appear. [seen:
  SpawnMgr::UpdateSpawnZones, SpawnMgr::Update]
- A local in place of a second read of a member (`parent`, `elapsed`) keeps its names off the list of released SSA
  names. [seen: Character::updatePhysic, CustomBillboardSceneNode::onAnimate]
- The alias pass partitions the memory variables above about 1,000 estimated virtual operands. Each variable outside
  the partition adds a merge name per block, which shifts the numbers that PRE gives. `-fdump-tree-alias-all` shows
  it. [seen: Character::updatePhysic, CustomBillboardSceneNode::onAnimate]
- A do-while inside an `if` releases fewer SSA names than the equal for loop, at the same size. [seen:
  SaveGame::LoadValueFromFile, Map::loadMap, DayTime::UpdateInfo]
- The conversion out of SSA joins the cheapest edges first, and spill slots follow the frequency of the references.
  [seen: PhysicAttributes::RunAStar, PhysicAttributes::ComputeShortestPath]
- The guarded do-while in place of the for loop in the two setScale loops releases fewer names, which decides the
  operand order of a later product. [seen: DayTime::UpdateInfo]
- The SSA names of inlined code follow the inliner that takes it: `end() - begin()` goes in early, size() late. This
  decides the order of operands in comparisons. [seen: Map::loadMap, SaveGame::LoadValueFromFile]
- A helper that is called once and takes a counter by reference raises the version of the PHI node in the loop's
  header. [seen: Character::requestCombatToken, Character::getClosestVehicleFrom]
- Moving whole conditions into inline helpers leaves the code as it is, but raises the SSA number that the loop's
  index gets when the loop header is copied. [seen: MiniMap::_calculateXYOffset, Vehicle::getNearestDoor]
- Dead branches from macros, or from calls with a constant argument, free SSA names for the partial redundancy
  elimination. A macro that limits a coordinate, in a statement of its own before the division, fixed all code in
  front of the loops; a function did not. [seen: Player::switchContext]
- Before the partial redundancy elimination, copyprop2 frees names in the order of the source, and the elimination
  takes them from the end. [seen: Car::UpdatePhysic]
- The partial redundancy elimination takes freed names from one stack. Its dump shows how far each operand is from a
  valid name. Values that later code reads again shift all operands; values read again in between shift only the
  deeper ones. [seen: Boat::UpdatePhysic]
- A counter that is passed by reference gets its phi after the index. A count that is read as `int` stays a name of
  its own. [seen: Character::getProperty, PhysicMgr::load2]
- If a pointer passes through `void *` in placement new, fre and copyprop2 leave a copy of it. [seen:
  NativeGetProgressInfo, NativeGetOutfitTooltips]
- Each copy of a vector that disappears later shifts the freed SSA names, and with them the operand order of later
  computations. [seen: GPS::_createGeometry]
- Cure for the last exchanged compare of SwitchSelector: a late helper that takes the array and the index. PRE then
  makes the value for the converted index later. A table of operands, their depth in the list of freed names and the
  needed shift showed that no single shift could work; nine calculated compiles did what six rounds of searches had
  not. [seen: WorldTweak::SwitchSelector, DestructibleInfo::BackupGeometry]
- Reading a skipped word of a file into a local of the block shifts the counts of the SSA names behind it. [seen:
  PhysicMgr::load2, World::UpdateStreaming (open)]
- One SSA name more in an inlined release can turn a compare far away. [seen: CStreamTexture::updateMaterials]
- Operand order of a compare in a loop: the PHI in the loop's head takes the names that the pass dce1 freed, the last
  freed first. [seen: CustomSkyBoxSceneNode]
- `-fdump-tree-ch-details` prints the replacement table of each loop, from which the order of the taken names can be
  rebuilt. One or two names fewer in front of the loop turned both compares of the second constructor. [matched:
  CustomSkyBoxSceneNode, PhysicMgr::load2]
- Of two ways to look up an element, `begin() + index` and `operator[]`, each frees another number of names. In load2
  one lookup in the other form was the last cure. [matched: CustomSkyBoxSceneNode, PhysicMgr::load2]
- Repeated reads of a member and casts to the base class free low SSA names; inlined constructors free high ones.
  Named steps of a calculation shifted the stack by 11 to 13 places. [seen: Moto::UpdatePhysic]
- One dead store into a local aggregate, or the PHI of it, shifts the names that the second pass of value range
  propagation gives by one. That pass takes freed names in the order of the numbers of the asserted values, not in the
  order of the blocks. [seen: GPS::_createGeometry, SpawnMgr::GetValidPosition]
- Helpers that are expanded early leave no freed SSA names behind. [seen: AllInOneDefinition::Init]
- Nested ifs in place of `&&` in front of a call move the names of the early scalar replacement by one. [matched:
  Moto::UpdatePhysic]
- GCC can replace a position by the counter of an earlier loop, and the compare then takes the counter's name. A late
  iterator `operator-` lets the position keep its own name (GetTokens). [seen: CharacterTab]
- The partial redundancy pass numbers its loads and its PHIs in one order. If retail shows the opposite order, names
  were reused. [seen: GS3DStuff::draw, GPSManager::drawGPS]
- An explicit `operator=` in place of the implicit one leaves more released SSA names for the partial redundancy pass.
  This gave the order of three sums in `DestructibleInfo::update`.
- The parts of a split vector are copied in the order of their SSA names in the header of the loop. [seen:
  PhysicAttributes::GetRandomDestination, PhysicAttributes::GetHeight]
- A helper that takes counters by reference changes the numbers of the SSA names and can remove moves at the joins of
  blocks. [seen: SpawnMgr::GetValidPosition, SpawnMgr::Update]
- The pass that copies loop headers gives the limit of a loop a new, higher SSA number. A limit that is held in a
  local keeps its low one, which turns the operands of the comparison. [seen:
  CStreamTextureManager::UpdateStreamTexture]
- A member function that is expanded late takes the address of its object. GCC then splits a local smart pointer late
  and uses about 100 more SSA names, which turns operands far away. A late static helper that gets the pointer by
  value has the same estimate and avoids it. [matched: DestructibleInfo::update]
- Conversions of integers in inlined helpers change the SSA names that PRE uses again, and with them the operands of
  `fcmps`. [seen: NativeGetOutfitTooltips, SSegmentExt::CreateWallCollisionsList]
- The number of SSA names that are released can be calculated exactly from the length of the list of free names.
- The copies of an unrolled loop take the released SSA names first and new ones after that. New names fall within a
  block of PRE's list, while old ones can rise.
- The first VRP pass renames the values that leave a loop and takes names that copy propagation has freed. That does
  not decide the order of the copies here: with the wanted VRP names the bytes stayed the same. The copies leave SSA
  in the reverse order of the PHI nodes, and that order follows the older names that the early SRA gave. [seen:
  PhysicAttributes::GetRandomDestination]
- vrp1 can fix the order of a comparison through the names that it makes for values that leave a loop. Later passes
  may put in other values without sorting the operands again. [seen: CStreamTexture::updateMaterials]
- Copies in functions that are expanded early are gone before vrp1. Only functions that are expanded late reach the
  names that it takes. [seen: CStreamTexture::updateMaterials]
- A vector's new length that is built in two steps frees names before PRE, but it also lets GCC thread the later test
  for 0. [seen: CStreamTexture::updateMaterials]
- Tests behind a loop can set the order of the operands inside it, because the names that they release feed PRE. An
  early return in `isNearer()` and the helper `isHit()` behind the loop were needed together. [matched:
  Character::getClosestVehicleFrom]
- A small helper is optimized before it is expanded, so the names of its addresses (`&x->layers`) never reach the
  caller's list of freed names. An inlined comparison of two iterators adds names there. So a helper takes names out
  of the list and an iterator puts some in. [matched: PhysicAttributes::GetRandomDestination]
- The list can be replayed from the dumps of `forwprop1`, `ccp1` and `copyrename1`. The replay predicted the match
  before it was built. [matched: PhysicAttributes::GetRandomDestination]
- The number of SSA names has its peak in the copying of loop headers. Only names that are in use there and die by
  dce2 are free for PRE; more inline layers do not help. [seen: SpawnMgr::UpdateSpawnZones]
- The PHIs of locals that were split into scalars take the names released last. [seen: Character::checkDestination]
- A bool helper with two returns also changes the names that are freed, so it can turn the operands of comparisons
  elsewhere. Look at the whole function after such a change, not only at the place it was meant for. [seen:
  FillIAPArray (open)]
- The names that negated tests release also number the parts of a vector that SRA splits, so a test far away can
  exchange its registers. [seen: Character::canSeeTarget (open)]
- A result named in the function in place of a helper changes what the early inliner leaves, and so an operand order
  far behind it. [matched: GS3DStuff::draw]
- ivopts takes the released names last in, first out. Loads of a local whose address is taken stay as copies until
  copyprop4 if they stand before the first call, and lengthen that list. A local pointer of its own removes them.
  [matched: ScriptManager::loadScriptFile]
- A compound assignment on an array that is split later can cost one SSA name for each element.
- PHI nodes at the end of a loop take the names that copyprop2 has released, the last one first. -fdump-tree-all-vops
  shows them. [seen: SpawnMgr::UpdateSpawnZones]
- The second scalar replacement takes released names in the order Z, Y, X for a vector, and of two vectors the one
  declared first takes the first names. [seen: GPS::_filterPath]
- Each read of a local whose address is taken releases one SSA name. A count compared without its conversion to int,
  and a searched value as a const local of its own, set the order of names behind it. [matched:
  SpawnMgr::UpdateSpawnZones]
- The unrolled copy of a loop takes released names in this order: PHI nodes of the header, statements of the header,
  then the block. The lowest version of a variable keeps the variable. A predicate in the opposite sense (isOutside in
  place of isInside) saves one name. [matched: PhysicAttributes::GetTriangleFromPos]
- The body of a small expanded helper, for example a local for a member that is read twice, can change the list of
  released names and with it the operands of later products without any other change of the code. [seen:
  SSegmentExt::CreateWallCollisionsList]
- PRE's list of released names also holds the names of virtual operands (-fdump-tree-all-vops shows them). Inferred,
  not checked in GCC's source: an expanded operator new marks variables as no-tbaa, and GCC does not copy between a
  marked and an unmarked one. [seen: Character::canSeeTarget (open)]
- Where a comparison has two reads of the same member, PRE puts the older of its names first, and a local in the
  source does not change that. Small bodies that GCC expands late move these names; one neutral change alone may move
  them too little, so calculate the distance and combine the changes. [matched: DestructibleInfo::BackupGeometry]
- A flag that ends an outer loop can move the names that PRE and copy propagation take, even if GCC removes its test.
  [seen: SSegmentExt::CreateWallCollisionsList]
- A stored bool is one more name that forwprop3 frees, which shifts later PRE names. Helper forms that do nothing
  alone can solve a place together. [seen: FillIAPArray (open)]
- The scalar replacement (sra) numbers the joined values of a split structure per component, in the order in which its
  fields are first accessed, from the list of released names. In DayTime::UpdateInfo those came from the names that
  the loop header copying (ch) released in two earlier loops. The order X, Y, Z or Z, Y, X of the first accesses
  decides the operand order of a later product.
- A conversion that the induction variable pass removes gives its name to the next loop that the pass handles. [seen:
  PhysicMgr::load2]

### Forms that turned the operands of a compare or a sum

- Casts turn the operands of a loop compare. Forms that worked: an `unsigned` counter with `<`; the index cast to
  unsigned; an unsigned count cast to `int` (also for `resize()`); both index and count unsigned and both cast to
  `int`; a signed count member compared with an unsigned index; a `const T &` parameter. `int i` against `size()`
  keeps the unreduced index. [seen: MenuMgr, LevelObject::TestRay, GS3DStuff]
- Names turn a compare too: a local copy or a local name for a member that is read again, an inline accessor or helper
  in place of the member itself (for one operand only), or the size of the other string read first in `compare()`.
  [seen: Jetpack::UpdateSoundsAndParticles, Mission::update]
- GCC names the joins of a scalar in the order in which its components are first accessed. An explicit instance of
  `operator-` delays that access. [seen: DayTime::UpdateInfo]
- An unsigned index with `!=` keeps `cmp count, index`.
- **Operand order of an integer loop bound** follows the SSA versions. An `int` index that is cast to unsigned gets
  its compared name in the induction variable pass, which takes the name released last; see the comment of
  `src/game/vehicles/ExplosiveCarLoad.cpp` for what sets the numbers there. [matched: Vehicle::Load]
- `std::max(1, x)`, with the constant first, gives the order of the compare in `Grab`. [seen: Player::canDetect,
  SpawnMetatype::Grab]
- A conditional expression in place of `std::min()` on floats turned the operands of six unrelated string compares.
  [seen: WorldTweak::SwitchSelector]
- The declaration order of two locals decides the operand order of their sum. [seen: EngineCar::movePointOnPath,
  SpawnMgr::UpdateSpawnZones]
- An unsigned copy of a signed index, made before the next sum, stays a value of its own and corrects the order of
  call arguments. [seen: GS3DStuff::checkForDespawn]
- The order of the branches of an if/else can exchange the operands of a comparison elsewhere in the function. [seen:
  FillIAPArray (open), setupChildren]
- A variable for the next position in a string's find() keeps GCC from sharing `position + 1` with the loop, whose new
  name would exchange the operands of the loop's comparison. [seen: GetTrackingData]
- An early return that GCC can remove should not read the bound of the loop behind it, or the operands of the loop's
  test are exchanged. [seen: CharacterTab]
- Vectors that are declared first and assigned later can correct the operands of comparisons. [seen:
  Application::setDefaultMaterialTechnique, HudScreen::getClickedTarget]
- Numbers that pass by reference through late helpers give retail's compare operands. [seen:
  WorldPart::UpdateStreaming, WorldPart::updateBillboards]
- The signedness of a count and an accessor that takes `size_t` decided four exchanged compares. [seen:
  PhysicMgr::load2]
- `array + i` in place of `&array[i]` for one argument exchanged operands elsewhere without any other change of the
  code, probably because it shifts the freed SSA names (not proved). [seen: WorldTweak::SwitchSelector]
- A local pointer inside `getInstance()` can turn the operands of compares in its callers. [seen:
  CStreamTexture::updateMaterials, ContactListener::ProcessBeginContact, TrainManager::init]
- A second user of an inline helper in the same file can turn round the operands of a product. Try the function in the
  file of its neighbours before you search for another form. [matched: Character::getAttackableTarget]
- A comparison of two pointers by their difference in bytes turns the operands. [seen:
  Character::getClosestVehicleFrom, PhysicAttributes::GetTriangleFromPos]
- A late `size()` in `reserve()` turns the operands of its comparison. [seen: DestructibleInfo::BackupGeometry]
- Copying a whole iterator frees SSA names and turns the operands of later comparisons. [seen:
  CCustomCuller::cullStart (open)]
- The inliner's copy of a function reverses the order of its temporaries and can turn a comparison. If retail has
  neither reversal, the lines stood in the function itself. [seen: GS3DStuff::draw]
- A copy of a value into a local in front of its test (`const size_t start = found;`) can turn the operands of a later
  addition. [seen: FillIAPArray (open)]
- GCC 4.4.3 predicts `x < 0` as unlikely and does not fold `a - b < 0` into a comparison of `a` and `b`. [seen:
  CStreamTexture::updateMaterials, GPS::_filterPath]
- An iterator that is declared first and assigned in the next statement has other names than one that is initialised.
  That turned operands of comparisons.
- Parameters by value of a helper that is expanded late get new SSA names, so they change operand orders. [matched:
  Character::checkDestination]
- One redundant value more or less, which the copy propagation in front of ivopts removes, turns the operands of a
  loop's compare. Here `const size_t next = position + 1`, used for the compare and for the step, did it. [matched:
  CStreamTextureManager::UpdateStreamTexture]
- Whether a late helper takes a parameter by reference or by value turns compares, also far from its call. [seen:
  CCustomCuller::cullStart (open)]
- The body of a small expanded test, such as an `equals()` with one expression or with two returns, can decide the
  order of compare operands at other places. Vary it together with the helpers that call it. [seen: FillIAPArray
  (open)]

## Registers

### Which value gets its register first

- If two values live at the same time and compete for registers, IRA colours the one with the larger sum first. The
  sum runs over all references of the value; each adds the frequency of its block divided by 10, cut off, at least 1
  (references in cold blocks still count 1). So an exchanged pair can be calculated: compare both sums, then look for
  a reference that stands in another block, or for a block whose frequency passes a multiple of 10.
  `build/shared/colour.py` prints the sums (`--reg`, `--live`, `--least`, `--loop N`, from the cse2 dump) and marks
  ties. The "MEM" costs in the `.ira` dump are a second key: where the two differ, the order followed the sum 219
  times and the costs 76 times. The rounding can make two weights nearly tie (`ScriptManager::loadScriptFile`: 1,720
  against 1,680). [seen: ContactListener::ProcessBeginContact, Character::getClosestVehicleFrom,
  PhysicAttributes::GetTriangleFromPos, pollForCover, Character::checkDestination]
- Equal sums: the value with the lower allocno number (`a12(r345)` in the `.ira` dump) got its register first in
  `DestructibleInfo::update` and `Character::getClosestVehicleFrom`. Among values with equal spill costs the lower one
  was set aside first and coloured last, so the higher one won, in `GS3DStuff::draw`. The direction is not settled, so
  read it in the dump of the function. Allocnos are often numbered from high pseudo numbers to low ones, but not
  always. Each level of inlining seems to reverse the order of the pseudo numbers (not proved).
- Copying a changed parameter into a local lowers its register priority.
- IRA takes the colourable registers from its stack by weighted uses. One more or one less use of a value inside a hot
  block can exchange two registers.
- The order of declarations cannot break a tie between a pointer and a string that the optimiser takes apart later:
  their register numbers lie far apart. Then the summed frequencies themselves must differ. [seen:
  ContactListener::PreSolve]
- Equal-looking registers in a late block can depend on tests far above it: the frequencies decide the allocator's
  priorities. Separate `if (...) break;` guards in place of one joined condition gave retail's registers in the two
  ray tests. [seen: AABBQueryCallback::ReportFixture, EngineCar::movePointOnPath]
- One wrong register in a cold block can come from its low frequency: small costs of copies seem to round to zero.
  Test with a temporary `__builtin_expect` in scratch, then find a natural form. [seen: PhysicAttributes::GetPathPos]
- A redundant test of the count around an inner loop shifts the weights of registers without moving stack slots.
  [seen: NPC::updateState, ScriptManager::loadScriptFile]
- The register allocator's preference for a hard register through a copy rounds to zero at a low block frequency.
  [seen: Vehicle::CreateBody]
- The register allocator colours float values without conflicts in the order of their summed block frequency. [seen:
  HudScreen::getClickedTarget, Application::LoadProfile]
- A spilled value that is loaded twice need not be a second read in the source. Exchanged operands, which follow from
  the order of the SSA versions, can cause the additional load.
- A reference parameter gets a register by its cost per conflict. Reads that stand behind an inlined constructor lie
  in a block with a higher estimate and raise this cost (1010 to 1630 in ProcessBeginContact). [seen:
  ContactListener::ProcessBeginContact, PhysicAttributes::GetRandomDestination]
- The register allocator numbers its values from the last block backwards. The jump threading of value range
  propagation appends the copies of blocks at the end, so these copies decide the order, and with it the registers of
  values with equal priority. [matched: Vehicle::_handleWheelie]
- A combined guard `a || b` puts a copy of the guard last. One clamp with a shared sum behind it puts a later block
  last. Values that only live through that block are numbered by their pseudo register. [matched:
  Vehicle::_handleWheelie]
- Guards inside inline helpers change the probabilities of branches and so the priorities of registers. [matched:
  Vehicle::_handleWheelie]
- If many registers are exchanged, calculate the weight that one value needs. 180 wrong words had this one cause.
  [seen: GetTokens]
- An allocation cost near zero in the register allocator's dump shows which estimate decides a spill. [seen:
  Application::Init]
- A surplus copy of a pointer can come from the colouring of registers alone; the weight of an earlier loop decides
  it. [seen: CCustomCuller::cullStart (open)]
- A free register can also be avoided because a neighbour that has no register yet prefers it. Look for neighbours
  that come later in the `.ira` dump. No case here proves this one yet. [seen: Character::collisionWithVehicle,
  GS3DStuff::draw, NativeGetProgressInfo]
- GCC notes a preference for a register from a copy only in the arm that ends in a jump, not in the arm that falls
  through. So the order of two arms can decide the register of the value that they select. [seen:
  World::UpdateStreaming (open)]
- If a value's sum does not fit the number of its references within one loop body, the estimates in that body
  contradict each other. Look at the form of the loop then, not at the registers. [seen: GPS::_filterPath]
- The last block of a loop numbers the values that live through it by their pseudo register. [seen:
  PhysicAttributes::GetTriangleFromPos]
- Where a cold arm stands when registers are allocated changes the sums of the values around it. `if (test) return
  true; return false;` in a small helper puts the arm behind its block through jump threading; the plain comparison
  does not. A `goto` shows quickly whether that is the cause. [matched: GS3DStuff::draw]
- The conversion of a loaded value to float adds nothing to its cost in the register allocator; only the load counts.
  [seen: World::UpdateStreaming (open)]

### Scratch registers of reload

- Reload hands out its scratch registers in turn (r0, r1, r2, r3, ip; lr was seen too), from one list for integers and
  floats, along the chain of blocks, which is the source order of the cases in a `switch`. So they reveal the order of
  the cases. One wrong scratch register far from anything else means that an earlier block was made or moved by a late
  pass: jump threading puts copies of join blocks at the end of the function, a copy merges with the block behind it,
  and all later registers shift by one. Put the blocks right first. The last of several identical cases keeps its own
  copy. If two float registers are exchanged in a `switch`, a case that needs a reload stands at another place in the
  source. One older note says that reload takes the first register that dies. [matched: Character::getProperty; seen:
  SaveGame, PhysicAttributes::IntersectSegmentWithTriEdge, FillIAPArray (open), SaveGame::LoadValueFromFile,
  ContactListener::ProcessBeginContact, and 2 more]
- GCC moves a constant out of a loop, but reload rebuilds it at its use if it takes the register. The reload registers
  behind it follow in turn, so the order of a distant load can depend on it. [seen: WorldPart::UpdateStreaming,
  WorldPart::updateBillboards]
- If several constants are stored to one spilled variable, reload hands out their registers in the order of the blocks
  before bb-reorder. So retail's registers show the order in which the source sets them (there 3, 4, 0, 2, 1). [seen:
  SpawnMgr::GetValidPosition]
- The blocks that load the constants of a PHI node stand in the order of its incoming edges. If GCC removes an empty
  join block, the last edge takes its place, so a `break`, a last `else` or `?:` changes that order and reload's
  registers. [seen: SpawnMgr::GetValidPosition]

### Forms that changed registers

- One local that is reused, first for an argument and then for the reloaded member, rotates the registers.
- The part before an early return as a bool helper changes register priorities.
- Passing vectors by value changes registers.
- `int n = atLeastZero(max - count)` through a helper keeps the difference and the result in one register.
- Casting an address to an integer before a call loads it there.
- A reference local to a member vector computes the address early.
- Moving a constructor's `memcpy` into a setter can fix scratch registers.
- A named bool together with a `switch` changes the register allocation (`ScriptManager::rewindToCineStart`).
- The order of the registers can follow the size of the gcse hash table (instruction count / 4 | 1). When the dumps
  show another table size than retail's order needs, look for expressions that add or remove instructions before gcse.
  [seen: Weapon::reloadProjectile, DayTime]
- `x += cond ? 1 : 0` gives an addition with a register. [seen: GS3DStuff, GPS]
- The order of initialised locals can change registers far away, and nested `if` instead of `&&` the block layout.
  [seen: SaveGame::LoadAndApply]
- A test for the end of a loop as a predicate with an early return changes the priorities of the registers. [seen:
  CStreamTextureManager::UpdateStreamTexture]
- `(A && x) || (!A && y)` in place of `?:` changes the order of the registers. [seen: Character::moveTo,
  Character::setRandomDestination]
- A nested `if` around the body in place of an early return fixed the registers of DayTime::UpdateSkyEntity.
- Two opposite register copies around a loop point to a tie in the coalescing of PHI nodes, apparently decided by SSA
  versions. [seen: PhysicMgr, SaveGame]
- `if (object == player->x) return object;` lets GCC return the loaded pointer. A comparison through a variable of
  another type (`vehicle == player->x`) returns `object` itself, which corrected registers and the block order. [seen:
  EngineCar::movePointOnPath, SpawnMgr::UpdateSpawnZones]
- A local reference keeps an address alive across a test. [seen: EngineCar::movePointOnPath,
  SpawnMgr::UpdateSpawnZones]
- Two nested tests written as one condition can change which value gets a register. [seen: GetTrackingData]
- Inline accessors such as getSeatFirstDoor() can reproduce the registers in which retail holds a pointer twice.
- Car::step matched as one long condition with getDriver() written out in every test and no local variable. [seen:
  Car::UpdatePhysic]
- A `max` by reference keeps its argument in memory and delays the merging of calls; `std::max` by value fixed the
  operands. [seen: SaveGame::LoadValueFromFile, Map::loadMap, DayTime::UpdateInfo]
- Reading `seats[0].occupant` directly in the tests, with getDriver() only in the argument, keeps the pointer in a
  register. [seen: Vehicle::getNearestDoor]
- One more level of inline functions changed the order in which two registers were given out. [seen:
  WorldPart::LoadGraphicalMap]
- Reading the three components of the velocity into floats before the difference is taken gave retail's registers in
  the car's wall section. [seen: Boat::UpdatePhysic, Car::UpdatePhysic]
- Late copies of functions that retail shares (getInstance(), the constructor of a string, resize()) move the address
  table to another register. [seen: TrainManager::init, InGameAppStore::Update]
- Limiting three values in one late helper that takes them by reference corrected registers far behind it. [seen:
  PhysicInfo::FindHeightWithCar, SunOcclusionVolume::GetLinearPoint, Vehicle::CreateBody]
- Computing both results before storing them exchanged two address registers. [seen: UpdateFarPlaneDistance,
  InGameAppStore::Update]
- A guard in place of a goto into an earlier return block lowered the allocation cost of one value and gave it
  retail's register. [seen: MiniMap::_calculateXYOffset]
- The order in which locals are declared can exchange floating-point registers. [matched: HudScreen::getClickedTarget,
  Application::LoadProfile]
- The order in which two locals are declared can swap their registers (`end` in front of `start`). [seen:
  WorldPart::UpdateStreaming, PhysicAttributes::CreateCollisionForTri (open)]
- The first object of a list as the loop variable itself (no second variable for it) saves a register. [seen:
  GS3DStuff::draw]
- `if (a && (b = member) != 0)` gives other registers than two nested tests. [seen: CCustomCuller::cullStart (open)]
- The order in which named points are created (corners, then the centre, then the middle) decides registers over a
  whole section. [seen: GS3DStuff::draw]
- The order in which locals are declared sets the order of their first values and their registers. A load that seems
  to stand in the wrong loop can be a spill of the register allocator: a variable of its own for a loop's count cured
  it here. [seen: SpawnDebugs::onSetValue]

## Stack slots and frames

### Objects

- Stack slots of equal size follow the order of the declarations (GCC's declaration numbers). The body of an expanded
  function numbers its named locals first, and its copies have later numbers than the variables of the caller. So a
  search moved into a function of its own changes the slots. [seen: ScriptManager, GS3DStuff,
  WorldPart::LoadGraphicalMap, Character::collisionWithVehicle, GS3DStuff::draw, NativeGetProgressInfo]
- Variables of scopes that do not overlap share a stack slot; locals of one type do so only if each branch is a real
  block. So retail's slots show which locals share a scope, and a copy need not show in the size of the frame.
  Variables declared before a loop do not share with variables of inner scopes. The nesting depth of members and
  helpers decides the slots of allocators. The store of a copy that is only read as a by-value argument stays, because
  the call counts as reading all memory. [seen: MenuMgr, LevelObject::TestRay, Character::pollForCover (open)]
- Locals of an inlined helper share stack slots with sibling scopes. If the frame is too small, declare them in the
  loop itself. [seen: PhysicAttributes::IntersectSegmentWithTriEdge]
- Each level of inlining reverses the order of the temporaries and locals, and a second level turns them back; it also
  reverses the two halves of a returned pair. Named locals still come first. Where the sums of two values are equal,
  that order decides their stack slots. Moving statements into a member function corrected two exchanged slots in
  `MenuMgr::RemoveUnusedTexture`. [seen: PostEffects]
- `-fstack-protector`: a `char` array as padding in a type turns on the stack protector for the function and moves the
  object inside the frame, beside the stack guard. Use `int` or separate members for padding. Explicit padding members
  also keep copies of an object on the stack. [seen: MenuMgr, CharacterTab]
- An unsigned column index fixed the stack slots of an unrelated helper. [seen: CharacterTab]
- `vector::insert` with the dispatch over iterator tags fixes its spill slots.
- Temporaries that share one stack slot can come from a small loop over a member array that GCC unrolls.
- Stack slots are sorted by size. Three strings that lie between objects of 8 and 16 bytes were one array.
- A reference bound to a temporary keeps its stack slot from being shared.
- One missing member shifts the offsets of the whole frame. A local whose address needs two instructions is hoisted
  from a loop first.
- Separate `_S_value` and `_S_key` for links and base pointers fix the stack slots of a map search.
- Types that contain a union never share stack slots between inlined calls. [seen: PhysicTweaks]
- Stack slots and products: write the constructor call of a vector in place and not through a helper. [seen:
  ContactListener::PreSolve]
- The order of the two arms decides stack slots, and the order in which two bools are declared decides registers.
  [seen: Character::moveTo, Character::setRandomDestination]
- `-fdump-rtl-expand-details` lists the stack slots that objects share. Objects of an inline function get later
  numbers than those of its caller, which apparently decides who shares: moving a loop body into an inline function
  gave retail's shared slots. [seen: WorldPart::Remove, WorldPart::LoadGraphicalMap]
- Allocator temporaries of equal size get descending stack slots in the order of their declaration numbers, so
  retail's slots show the order in which GCC expanded the calls (LightsManager::deserialize).
- If the frame is a few bytes too small, look at the calls for arguments that are stored at `[sp]`. Ghidra leaves them
  out where the called function has no name. Here compare() takes five arguments. [seen: GetTrackingData]
- Copying a vector by its components fixed two stack slots, and declaring the loop's index before the best score
  exchanged two registers as in retail. [seen: Character::getAttackableTarget]
- Explicit instances of helpers can correct the order of variables in the frame. [seen: InGameAppStore::Update,
  TrainManager::init]
- `bool both = false; if (other) both = helper(...); if (both)` in place of nested tests corrected two exchanged stack
  slots. [seen: Vehicle::persistCollision, Vehicle::Update, SpawnZoneTweaker]
- A scope of its own for a temporary can exchange stack slots. [seen: GPSManager::drawGPS]
- Temporaries made inside a late helper get later stack slots. A callee that is expanded late keeps the order of its
  caller. [seen: AllInOneDefinition::Init]
- `T x; x = f();` gives each temporary its own stack slot. [seen: ContactListener::ProcessBeginContact,
  PhysicAttributes::GetRandomDestination]
- A result that shares no stack slot with others in retail is a temporary, not a named variable. [seen:
  Character::checkDestination]
- Two nested `if`s and one `&&` chain differ in the stack frame: the chain, even inside a helper that returns bool,
  gives 8 bytes less. [matched: ContactListener::PersistContact]
- An outer condition that is held in a variable puts the address of `position` on the stack. [seen:
  Character::checkDestination]
- If two values have equal weights, the order of their declarations decides their stack slots, and not the order of
  their calculation. [matched: SpawnMgr::Update]
- Here the polygon and the capsule shared one `vertices[4]`. An array of its own for each, `vertices[4]` and
  `vertices[2]`, gave the match after hundreds of forms at the place of the four wrong words. So give each `case` its
  own locals before you work on registers. [matched: GS3DStuff::drawShape]
- A temporary that is bound to a reference parameter of an inlined function belongs to no block, so it never shares
  its stack slot with another. If retail has two slots where the scopes of our locals do not overlap, the values went
  through such a helper, for example an `add(T &)` around `push_back(&value)`. [seen: World::UpdateStreaming (open)]
- A return behind the scope of a local with a destructor gets a copy of the destructor of its own; the exit then fell
  from 39 to 20.7 percent. A block of 179 stood on the wrong side of the limit of 180 for block order, so such a small
  change moved all cold blocks. [seen: PhysicAttributes::CreateCollisionForTri (open)]

### Spilled values

- Spill slots follow the same sums as registers: over all references, the block's frequency divided by 10, across the
  whole function. Slots are given from the smallest weight up, and the most used value gets the lowest slot. The order
  in which the values were spilled does not matter. If two sums are equal, the one with the lower pseudo number gets
  its slot first. IRA's dump lines "Assigning ... slot" give the sums. So two exchanged slots can be calculated like
  two exchanged registers, and a later loop can change the first section. `extern template` and levels of inlining do
  not exchange the slots of spilled registers. [matched: Vehicle::setTransparent; seen: GS3DStuff, GPS,
  StoryManager::gameReset, DP_Bike, NativeGetMissionInfo, and 2 more]
- Seen in one function: spilled values of equal frequency got their slots by SSA version, the highest version at the
  lowest offset. In the constructors of `CustomSkyBoxSceneNode` they followed their summed frequencies and not the SSA
  versions. There, unmapping the positions with a statement in place of a guard object corrected them.
- When two values cost the same to spill, the rounding of the block frequencies decides which one is spilled. [seen:
  MenuMgr, LevelObject::TestRay]
- Writing the full expression in each branch instead of sharing a 64-bit sum saved two stack slots. [seen:
  DayTime::UpdateInfo]
- A pointer to an array member keeps its address in a stack slot. [seen: DayTime::UpdateInfo]
- In `DestructibleInfo::Hit` the slot of the lock is last only if its block stays below the frequency of the block
  with the three texts. Measure the two frequencies in the dump before you try forms.
- Two missing words of stack can be spills and not objects. Look for values that retail keeps over a call. [seen:
  NPC::Update]
- A predicate with a separate `return true` and `return false`, together with a late getInstance(), corrected the
  spills of gameReset. [seen: StoryManager::gameReset, DP_Bike]
- GCC's first gcse pass orders the addresses of strings by a hash of the `.LC` name and the number of the position
  label, with a period of about 85 labels. In the constructors of BulletTraceManager three spilled addresses follow
  that order. With `-fno-toplevel-reorder` the functions in front decide the numbers, so real matching functions of
  the same unit in retail's order made both constructors match (src/game/combat/BulletTraceManagerConstructor.cpp).
- Two separate `continue` tests in place of `||` can change the order of the spill slots. [seen: std::find, std::list,
  GetTrackingData]
- The slot of the GOT pointer follows small changes in the hot loops: an int counter, a live reference used again, a
  field read later. [seen: GS3DStuff::draw]
- Slots of spilled pseudo registers are not ordered by declaration numbers: IRA sorts them by their summed frequency.
  [seen: CustomSkyBoxSceneNode, ContactListener::PersistContact]
- The order in which a constructor sets bit fields can decide what is spilled. TriangleUID sets the triangle before
  the segment. [seen: PhysicAttributes::CreateStaticCollisions]
- An iterator object in place of a plain pointer can reverse which of two values is spilled. [seen:
  WorldPart::updateBillboards, WorldPart::UpdateStreaming]
- Spill slots follow the sums of references, so the count of a late block can decide the order of two large locals on
  the stack. [matched: NativeGetMissionInfo]

## Scheduling and the RTL passes

- Expand forms the address of a member at an offset in a local object in two steps, the object and the sum. gcse1 then
  shares the first step if the object's address has been formed before; only if it does not, combine joins both into
  one `add`. cse1 never joins the two, even in one block, and the first forward propagation of RTL puts in registers
  and constants only. A cast pointer to a whole local gives its address in one step and in front of later argument
  values. [seen: pollForCover, Character::getClosestVehicleFrom, Character::checkDestination, NativeGetOutfitTooltips,
  SSegmentExt::CreateWallCollisionsList, Character::pollForCover (open)]
- On ARM an inlined constructor ends the basic block, and GCC never merges the block that it leaves, because
  constructors return `this`. [seen: CCustomFileSystem::addCustomPakArchive, GS3DStuff::draw]
- CSE empties its table after `max-cse-insns` instructions (1,000), so in a long straight function the place of that
  point decides which values are shared. If another limit brings a draft nearer, the difference between the limits is
  about the number of instructions that the source has more or fewer before that point. [seen:
  MyMath::ComputeColorOffsetMatrix]
- Ties in the first scheduling pass go to the instruction where operands die. Of two stores, sched1 prefers the one
  whose register dies. [seen: Character::checkDestination]
- sched1 moves code from a block into the one in front only from 40 percent on. [seen: Character::checkDestination]
- Declaring zeroed vectors after the loop index changes scheduling.
- The order of a helper's arguments sets the order of addresses hoisted from a loop.
- Returning a constructed struct fixes store order. Initialise a result first instead of assigning it in each branch.
- A sum that is computed before its `if` sinks below the branch, but keeps its operand order.
- If the last block of a function ended in a jump during the first scheduling pass, loads of virtual tables stand
  before constant arguments. Then one more block stood behind the return in the source.
- Storing through a `void **` keeps the offset of the member as a separate addition (`loadScriptFile`, size only).
  [seen: ScriptManager]
- Of several equal stores, the last one in the source is emitted first. [seen: ScriptManager]
- Partial redundancy elimination can place a constant 0 at the first merge where retail does not (`persistCollision`,
  cause not found yet).
- Stores to members of an array may alias globals in the scheduler; separate members do not. [matched:
  CameraManager::update]
- A counter copied after its first use (`int current = first;`) keeps gcse1 from merging two sums. [seen: GS3DStuff,
  GPS]
- A duplicated `mov` went away when a test was written in place. [seen: ContactListener::PreSolve]
- With the success in the `if` and the message in the `else`, no label stands between a test and the use of its value,
  so GCC does not load the value again (ComputeShortestPath).
- uncprop replaces a constant in a PHI node only with a name of the same variable. So `ldrb ip; cmp; moveq` means that
  the flag itself received the tested value. [seen: Character::requestCombatToken, Character::getClosestVehicleFrom]
- `streq; beq` at a test with two arms: the short arm stands first in the source. [seen:
  ContactListener::ProcessBeginContact, PhysicAttributes::GetRandomDestination]
- The order of the assignments in a choice sets the registers. The order of two declarations can set the place of one
  load. [matched: ContactListener::PersistContact]
- The common subexpression pass skips a comparison whose operand shares a register with an earlier one. If retail has
  extra register copies in front of the second of two string releases, the second header had a register of its own.
  [seen: NativeGetString (open), Vehicle::getLodNodes]
- A value that is used once moves into its store if both are in one block. The label of a constructor between them
  prevents this. [seen: LevelObject::TestRay]
- Two instructions of equal priority are scheduled by their number, the lower one first. Such a difference is not an
  operand order. [seen: Character::pollForCover (open)]
- An operand that is still in memory when GCC expands a sum becomes the second one. A copy in front of the sums puts
  the reads into an earlier block and prevents this. [seen: LevelObject::TestRay]
- Two adjacent assignments of floats can share a cycle of the first scheduler. An integer between them delays a later
  move of an address. [seen: CharacterTab]
- Two access paths to one field (through a pointer and through a local copy) stop GCC from merging calculations that
  use it. [seen: GS3DStuff::draw]
- With equal priorities in the scheduler, one step less in the chain of a competing constant turns the order of two
  instructions. This shows what decides, but it changes the constant's code as well. [seen: Character::pollForCover
  (open)]
- Of two divisions by the same value the one where the divisor dies is scheduled first. [seen:
  SSegmentExt::CreateWallCollisionsList, FillIAPArray (open)]
- cse1 can give a register the value 0 from a branch on a bool, if an `int` made from it is copied and the copy is
  used on both sides of the branch. Otherwise the copy is folded earlier. [seen: NativeGetSkillBonus,
  Character::Update]
- One more instruction in front of a compare, such as a conversion to `unsigned char`, stops the jump bypass of gcse.
  [seen: NativeGetSkillBonus, Character::Update]
- cse gives a register the cost 0, so it writes a known 0 as a copy of any register that is known to be 0. A `mov rN,
  #0` in retail therefore means that no register was known to be 0 there. [seen: Character::Update]
- gcse1 treats a register that failed a `!= 0` test as 0 in later blocks. [seen: GS3DStuff::draw]
- A constant 0 in one arm lets PRE move a conversion out of the common block. [seen: GS3DStuff::draw]
- postreload takes a register that already holds the needed constant, even one that is left from an unrelated test
  just before. [seen: ScriptManager::loadScriptFile]
- sched1 puts the `mov` of an argument in front of a `ldr` if the source register of the `mov` dies there. [matched:
  NativeGetSkillBonus]
- If two tests read a member through a pointer expression, the tree passes move only the address, and an RTL pass
  moves the loads. The address then keeps the register of the first test. [seen: Character::getClosestVehicleFrom]
- A lone `mov rN, #0` in front of a shared test can come from the pass `init-regs`, which runs after cse2 and zeroes a
  register that is used without a value. The source then has a flag that one path does not set. [seen:
  Character::Update]
- After the registers are given, the death of a source register no longer matters to the scheduler. Then the number of
  dependents decides. [seen: CCustomCuller::cullStart (open)]
- The tree passes of GCC 4.4.3 do not forward a value that is written through one member of a union and read through
  another. The stores and loads then stay, as in retail. A matrix with both `m[i][j]` and `elements[i * 4 + j]` gives
  this. [seen: MyMath::ComputeColorOffsetMatrix]
- CSE forgets its table after 1,000 instructions, so in a long function the same form can give different code in its
  later part. [seen: MyMath::ComputeColorOffsetMatrix]
- If GCC loads a pointer a second time in retail, its memory was partitioned: the function had more memory accesses
  when the alias passes ran. `max-aliased-vops` and `avg-aliased-vops` show that as a diagnosis.
- At equal priority `sched1` prefers the instruction where an input register dies. Creation order counts last. [seen:
  Character::pollForCover (open)]
- If init-regs sets a register to zero on one path and the register is still tested, the source read a value there
  that it never set. [matched: Character::Update]
- In long sums at equal priority, sched1 puts the instruction with more register deaths first. Count them for each
  row.
- Dead stores that go only after cse2 still count towards its 1,000 instructions, so the number of plain statements in
  a long straight function matters. Measure the instructions between the flushes and then look for statements of about
  that number. A matrix that is cleared and then named in full is such a place. That form is fitted unless other code
  shows it. [matched: MyMath::ComputeColorOffsetMatrix]
- Postreload copies a constant from another register only if no label stands between. A second condition of a loop
  joined by `&&` makes such a label, but threading then turns the loop and lowers the weight of its first block.
  [seen: ScriptManager::loadScriptFile]
- The pass uncprop puts a tested variable in place of a constant 0 only if the variable and the result have one type
  and become one variable. If retail returns the null that it has just tested (`mov r0, r3`), the tested value and the
  result have the same type in the source. [seen: ScriptManager::loadScriptFile]
- Stores through an array of pointers make GCC partition the memory for the alias analysis. A helper that returns
  three corners through such an array replaced two fitted alias parameters. [seen:
  PhysicAttributes::FillPointsFromZone]
- An aggregate argument is always set by statements in front of its call. Before the number of dependents, sched1
  compares the relation to the last scheduled instruction, here the call in front. [seen: Character::pollForCover
  (open)]
- An element of a constant table is only expanded during expand, so an address that is an argument stands in front of
  it. The value then comes from `ldr` or `movw`/`movt`. cse1 never joins `&object` and an offset, whatever their size.
  [seen: Character::pollForCover (open)]

## Loops and induction variables

- GCC copies the test of a loop in front of it only if the loop's head has a frequency of 10 or more. Below that it
  keeps the test at the bottom, does not replace the loop's loads, and calls the division for `/ 3`. If retail shows
  all three and the draft does not, an outer loop is missing. [seen: GS3DStuff::draw, GPSManager::drawGPS,
  SSegmentExt::CreateWallCollisionsList]
- If the counter of a loop indexes an array of fixed size N, GCC guesses N passes for it, cut at 100: `int[3]` gives
  four turns and a back edge of 75 percent. The read must stand in the loop's own body, and the counter itself must be
  the index. It also holds for the last member of a class, for an array behind a pointer, for an access in only one
  arm and for an arm that is removed later. An index from a bit field, the counter's type alone, or a pointer cast
  that hides the size give no guess. [seen: GS3DStuff::draw, GPSManager::drawGPS,
  PhysicAttributes::FillPointsFromZone]
- The size of a local array affects the rotation of a loop.
- `while (i++ < last)` keeps the loop test at the top.
- A list of one element that is tested in a loop: the estimates of that loop order the cold blocks.
- A `bool advanced` flag in a loop condition stops the copying of loop headers.
- `do {} while (!x && ++i != n);` avoids the prediction for loop exits.
- `int next; const unsigned int i = next++;` keeps both indices alive.
- Accessors of records that return references keep a base and a stepped offset.
- GCC hoists about nine constants out of a loop, the first occurrence first.
- The label of an inlined constructor stops the copying of a loop header.
- Testing the end of a loop first in its body fixes the operand order of an iterator compare.
- **Search loops.** A flag such as `isUsable` that is set in the branches, with one `index = i` after them, gives
  retail's single store in `WeaponManager::nextWeaponIndex`. [matched: CoverObject::Load,
  LevelObject::updateParticles]
- `__normal_iterator` with `end()` in the loop test leaves the loop header uncopied. [seen:
  WorldPart::LoadGraphicalMap]
- Small loops with a constant count are unrolled before the induction variable pass and change the recycled SSA
  numbers. [seen: StringManager, SaveGame]
- Nested `if` instead of `&&`, and a pointer as the loop variable, change the inlining costs and keep stores to
  arrays.
- A loop's end test as a bool helper in two steps (`bool r = a; if (!r) r = b; return r;`) raises the estimated
  frequency of the loop's body and can reverse a spill choice. [seen: GS3DStuff::update, EngineCar::movePointOnPath]
- When two loads of `end()` become one before the loop header is copied, GCC no longer replaces them by the iterator.
  [seen: NPC::Update]
- Not proved by a match yet: GCC's tree pass moves `&ref.member` out of a loop because it counts as a memory access. A
  sum made with a pointer to member stays for the later pass. [seen: PhysicAttributes]
- GCC does not copy the test of a loop to its front when the test computes the limit and nothing follows the body.
  Give the limit a name. The reverse helps where retail has no such copy. [seen: GPS::_createGeometry,
  WorldTweak::SwitchSelector]
- `for (bool inner = node->isInner; inner; inner = node->isInner)` gives retail's `tst` and a zero index of its own.
  [seen: PhysicAttributes]
- SpawnMgr::CheckDelayed matches in `src/game/world/SpawnMgrCheckDelayed.cpp`, and so does SpawnMetatype::Grab. What
  its text needed: - `iterator it; for (it = begin(); ...)` in place of an initialised iterator changes the partial
  redundancy pass and with it the registers of the whole function. - Two nested `if`s in place of `&&` move the cold
  block.
- `for (count = n(); i < count; ++i, count = n())` corrects exchanged operands of a comparison.
- A test written out in the loop (`||`) in place of a helper fixed the loop over the finished missions in
  ScriptManager::update.
- An unsigned count with a signed index and `i < static_cast<int>(last)` gives `ble` in front of a loop and `bne` at
  its end. [seen: TrackingLog, LightsManager, GPS]
- An address through a pointer to member (`info.*corner`) stays a plain sum and is moved out of the loop later. [seen:
  PhysicAttributes]
- A flag set by one test together with a bool test in two steps can turn round the coalescing of a loop index. [seen:
  PhysicAttributes]
- In a helper that is expanded late, a loop test at the head (`for (;;) { if (i >= n) break; ...`) turns round the
  operands of the compare. This matched Trail::Update. [seen: CustomSceneNodeAnimatorTrackBlender::createFilter]
- Loops that vanish later, such as the destruction of elements without a destructor, still scale the block
  frequencies; a constant loop bound changes them. [seen: SpawnMgr::CheckDelayed]
- `std::min()` takes its arguments by reference, which keeps PRE out of the loop that follows. [seen:
  WorldPart::LoadGraphicalMap]
- Repeating a loop's own test of the count around it, or a guarded do-while, folds late and raises the weight of the
  registers used inside. [seen: GS3DStuff::checkForDespawn, Map::loadMap, ScriptManager]
- If retail loads a pointer again at the end of each branch of a loop, read the loop's size through the local
  reference. [seen: GS3DStuff::draw]
- Filling the room of a vector by index, in place of a moving pointer, keeps GCC from sinking the step into the end of
  the loop. This corrected the registers of a whole loop. [seen: PhysicMgr::load2]
- A loop over a fixed number of elements as `do ... while (++k < 6)` in place of `for` removed all 108 wrong register
  words. [seen: NPC::updateState, grabAllInOne, DP_Driving::onKeyboardInput, NativeGetSkillBonus]
- `std::min` by reference with a named constant, behind the join of two branches, lets the partial redundancy
  elimination hoist the comparison. [seen: UpdateFarPlaneDistance, InGameAppStore::Update]
- An inlined `operator++(int)` leaves a label that splits its block. The induction variable pass then numbers the
  pointer of the later block first. Writing `++pointer` as its own statement keeps one block and the order of the
  source. [seen: NativeGetSkillBonus]
- Rare cold blocks behind a search loop: the work stands inside the loop and returns from there. [seen:
  LightsManager::deserialize, Vehicle::SetUv]
- A `switch` with one case in an inline predicate keeps the steps of the counters in the last block of the loop.
  [seen: SpawnMgr::GetValidPosition]
- `const bool fits = a && b; if (!fits) continue;` keeps the constants of the loop in registers. [seen:
  SpawnMgr::GetValidPosition]
- A plain `for` loop and a plain `if` made two fitted forms unnecessary. [seen: GS3DStuff::draw]
- Value range propagation replaces a bound by the loop's iterator if the loop has one exit. A test in front together
  with a `do` loop prevents it and gave retail's frame. [seen: DestructibleInfo::BackupGeometry]
- A `for` counter that starts at a constant leaves dead PHIs, whose names the pass ch uses again. A `do` loop removes
  them: the same instructions, another order of operands. [matched: CustomSkyBoxSceneNode, PhysicMgr::load2]
- `while (a && b)` with the clamp behind the loop, in place of a `break` inside, moves the loop body out of line.
  [seen: Character::checkDestination]
- In a loop that runs down a stack, the first pass of value range propagation can prove `top + 1` nonzero and thread
  the edge of the `break`. The global elimination pass then moves a load. Testing `top != 0` at the bottom of the loop
  avoids the load's move. [seen: AIController::update]
- A loop whose bound is counted by an earlier loop is unrolled later, and each copy gets the frequency of the edge
  into the loop. [seen: Vehicle::Update, World::UpdateStreaming (open)]
- A second condition in a loop's test splits the weight of the exit over two edges. This can move the blocks behind
  the loop. [seen: NativeGetString (open), Vehicle::getLodNodes]
- `i++` inside the argument of a call keeps the old and the new index alive. [seen: GS3DStuff::draw]
- GCC sorts the operands of a compare again only when it folds the compare again. A conversion to a base class in the
  test of a loop causes that after the loop pass. An end iterator of the node's own type, declared first, avoids it.
  [seen: CStreamTexture::updateMaterials, ContactListener::ProcessBeginContact, TrainManager::init]
- `size()` in the header of the inner loop gives the compare that names the counter first. [seen:
  SpawnDebugs::onSetValue]
- If the step of a loop is assigned in each branch (`object = ...` in both, not one shared return value), the loop has
  several back edges before the estimates, and its exits are counted accordingly. [seen: GS3DStuff::draw]
- The declared bound of an array sets the turns that GCC assumes for a loop over it, so several bounds can be compared
  with retail. [seen: CCustomCuller::cullStart (open)]
- Of a loop's exits only those on the path that stays in the loop count for its share. Tests of the counter get 12 to
  17 percent and shorten the estimated loop as well, so the measured frequency can be half of what the exits alone
  give. [seen: PhysicAttributes::CreateCollisionForTri (open)]
- An early return in an inline helper keeps the 29 percent of a call for the test in front of it, and this decided the
  registers of the loop. A step inside a loop's own test (`m++ < count`) makes GCC predict the exit of the inner loop.
  [seen: PhysicAttributes::TraverseKDTree, DestructibleInfo::update]
- `flag = flag || test()` in a loop without an exit keeps the flag in memory and reads it in each pass; an `if` that
  sets it does not. [seen: GS3DStuff::draw]
- `-ftree-vectorize`, which `-O3` contains, turns a counting loop so that it counts up to -1. [seen:
  updateWaitingToBeBoundTextures, MyMath::ComputeColorOffsetMatrix]
- If an inner loop is the hottest part of a function, the test in front of it scales the whole outer loop: a higher
  share for the way into the inner loop makes all other blocks of the outer one colder. For `!= 255` (72) an early
  return on the other path gives 80.1 percent, a call there 86.3, and both together 90.8.
- GCC's allocator handles a loop as a region of its own, but a value that lives outside as well also counts the
  conflicts of the loop. In retail an address is on the stack in the loop, in r4 behind it, and calculated into r4 on
  the path around it. One variable cannot do that, so the source probably has two, and GCC joins the two of our draft.
  [seen: SpawnZoneTweaker]
- A test with its own `break` at the head of a loop, in place of one more `&&` in the loop's condition, makes two loop
  exits of 9 percent. The loop then weighs less and the blocks outside it more, which can put stack slots right.
  [seen: ScriptManager::loadScriptFile]
- A search loop that compares several parts: one bool helper for each part, each followed by `continue`, lets a failed
  test skip the test of the loop's exit. One combined helper sends every pass through it. Comparisons of bit-fields in
  the loop itself give shifts where retail has `eor` and a mask. [seen: SpawnDebugs::onSetValue]
- The tree sink pass moves the declaration of a pointer back to its only use, so an early declaration has no effect on
  the order in which expand creates the address. [seen: Character::pollForCover (open)]
- A `continue` at the end of a loop body switches off GCC's estimate for the loop's exits. If a draft has such a
  `continue`, or a do-while in place of a plain `while`, as an older fitted form, take it out first. Two loops can
  hide each other: change both before judging. [seen: GPS::_filterPath]
- A search loop that returns its position as another pointer type (`const void *` in the draft) keeps the result apart
  from the iterator, since copyrename joins only values of one type. Converted back in the caller, the comparison with
  the end is not simplified where nothing is found. [seen: NativeGetString (open)]
- ivopts gives a converted counter the name of a conversion that it no longer needs. So the number of narrowing steps
  (int, unsigned short, short) in front of an earlier loop decides the operand order in the next one. Steps that only
  widen do not count. Types of inlined parameters are enough; they leave no instruction. [matched: GS3DStuff::draw]
- Copies of an unrolled loop body lose their labels, so blocks join and the scheduler moves instructions across the
  old border. Values for the first pass that are computed in front of the loop keep the order. The unrolled copies
  take released SSA names again, which decides operands of products in the second and third pass. [seen:
  PhysicAttributes::GetTriangleFromPos]
- The estimate for a loop's exit overrides the estimate for a call in one of the arms. [seen:
  PhysicAttributes::CreateCollisionForTri (open)]
- ivopts writes the test of a loop as `counter != bound`; dom2 then replaces the bound by an equal older value, and
  the order follows the SSA names. A `size_t` counter kept the count as the first operand; an `int` counter with `!=`
  does not. Accessors with a real meaning can take the place of a fitted test. [matched: SpawnDebugs::onSetValue]
- GCC 4.4 leaves an outer loop of two passes around another loop in place, so a doubled body with an inner loop does
  not come from such a loop. [seen: NativeGetString (open)]

## Floating point and vectors

- The operand order of `fmacs`: a helper that takes a `const float &` scale, and a separate local for the other
  product. Loading y before x changes the order of multiply operands.
- Vector operators `+`, `-` and `*` as a copy of the left operand followed by `+=`, `-=` or `*=` on each member give
  the order X, Y, Z of the loads and retail's operand order of `fmuls`. `operator*` also needed an explicit instance.
  [seen: GS3DStuff, StoryManager::gameReset, DP_Bike]
- `push *= 0.5f` in place, and not `0.5f * push`, changes the order of the operands. [seen: Car::UpdatePhysic]
- Consecutive local copies fix the registers of quaternion matrices.
- Triangle corners in retail go through a loop over `Vector3 *[3]`. Vector helpers with a single return statement use
  less of the inlining budget.
- `rect::isPointInside` on a box that is built directly from the record.
- A multiply before an add that is not fused: the product is computed in both branches and merged late.
- `operator-` that fills a default-constructed result, besides the explicit `operator*`, was needed for
  `VehicleCamera::goToSide`.
- Vector temporaries as constructor arguments change the order of evaluation, and `box = f();` after the declaration
  fixes the order of the loads.
- A box test that takes the position by value gives retail's frame.
- `* -(a - c) + b` gives `fnmacs`.
- A written `operator=` of `vector3d` stores X, Y, Z in order; the implicit one stores them in reverse.
- An explicit instance of `normalize()` keeps an unused `sqrt`.
- A member `operator+=` of a vector can fix the order of a later comparison.
- `x *= y` in place stops a division from moving past calls. Name a quotient so that `1 - a/b` stays `fsubs`. `/ 2.0f`
  and `* 0.5f` differ.
- `!(a <= b)` instead of `a > b` gives `bhi`, and `!(a > b)` gives `bgt`. For swapped `fcmpes` operands, write the
  call inside the comparison.
- Normalise a vector inside each branch, or through a by-value helper.
- An array `float[4]` stays in memory where separate fields go to registers. A local array fixes the order of
  constants.
- `min` and `max` that take `const T &`, with named intermediates, give retail's comparisons.
- `(unsigned char)(unsigned int)(x * 255.0f)` gives the extra `uxtb`.
- `Point center(0, y); center.x = ...;` gives `asr` for one coordinate and `ubfx` for the other.
- `vector3df(node->getAbsolutePosition())` gives retail's copy order.
- **Rotation matrix from a quaternion.** When two words differ in the matrix products, use the `RotationMatrix` form
  of `src/game/combat/WeaponShootBullets.cpp`: copy the members to named locals `x1, y1, z1, w1` first, then `x2 = x1
  + x1` and so on, and build every product from locals only. Bind the source as `const quaternion &rotation =
  GetRotation()`, without a copy. `CoverObject::Load` needed both. [matched: LevelObject::updateParticles,
  WeaponManager::nextWeaponIndex]
- **Factor order of `fmuls`.** A vector taken by value and a factor computed in an inline helper set the operand
  order. [seen: SpawnMgr]
- An explicit instance of `operator-()` of the vector class also fixed the wheel-contact registers in
  `Boat::UpdatePhysic`. [seen: ScriptManager]
- A getter by value followed by `+=` gives a copy and then an addition in place. [seen: GS3DStuff::draw]
- `b2Vec2::operator*=` with its argument by value, and vectors that are declared first and assigned later, correct the
  operand order of float code (`Boat::UpdatePhysic`).
- Copying the vectors before Z is cleared fixed the normalisation blocks. [seen: DayTime::UpdateInfo]
- Declaring `flat_direction` before `flat_view`, and normalising in the initialiser, fixes the operands of products.
  [seen: DayTime]
- Swapped factors: an `operator[]` that returns by value together with an object that is declared first and assigned
  later. Either one alone made it worse. [seen: LookAt::getPosition]
- A swapped float compare: keep the values as locals of the function itself and read the limit through a getter. A
  `bool pass` keeps the block order. [seen: LookAt::getPosition]
- Reversed operands of `fmacs`: accumulate the position in one vector (`v.X = v.X * a * b; v.X += c * b;`). [seen:
  Update2Debugs::onSetValue]
- The order of the last product follows the order of two declarations (`velocity` before `position`). [seen:
  ContactListener::PreSolve]
- `fcmps` in retail against our `fcmpes`: GCC had put a block for a repeated load behind the comparison. A separate
  outer `if` around the other tests gives that load a block of its own at the join. [seen:
  Vehicle::_handleDestruction]
- A plain `if (a < b)` in an inline helper corrects both the block order and the registers of pairs of minimum and
  maximum. [seen: triBoxOverlap, NPC::updateState]
- A local result vector filled field by field, in place of its constructor, gets higher SSA numbers. [seen:
  PhysicAttributes]
- A `rect` made of two `vector2d` corners with a copy constructor, the corner copied before getSize(), gives retail's
  registers for the bounds in GPS::_createGeometry. Its loop over the normals starts at 0 and uses `points[i + 1] -
  points[i]`. [seen: TrackingLog, LightsManager]
- Difference vectors filled field by field, directly in front of each edge test, give retail's order of the
  subtractions. [seen: PhysicAttributes]
- A dot product written out in place of the call corrects the operands of a fused multiplication. A named const sum
  that is then copied (`const Vector3 sum = before + after; Vector3 miter = sum;`) corrected another place. [seen:
  GPS::_createGeometry]
- A helper by reference that is not yet expanded at the early scalar replacement keeps a structure in memory and
  exchanges operands. Keep branches out of such a helper, because they change the estimates. [seen: Car::step]
- Limits of a test passed by `const float &` exchange floating-point registers. [seen:
  PhysicAttributes::ComputeShortestPath]
- `vector3d() { X = Y = Z = 0; }` in place of an initialiser list reverses the order in which the scalar replacement
  numbers the components, and with it the operands of fused multiplications. [seen: MiniMap::draw2d]
- `blt` or `bge` after a comparison of a float with zero means that the source tests the accepted range (`a >= 0`).
  [seen: MiniMap::draw2d]
- Explicit instances of operators that retail has as functions keep a local in memory until the later scalar
  replacement, which decided the operand order in EngineCar::movePointOnPath. [seen: AABBQueryCallback::ReportFixture]
- A vector that explicit instances of `operator+` and `operator-` keep in memory takes the higher released names if it
  is declared before the other vector. [seen: GS3DStuff::checkForDespawn]
- A helper for the inverse rotation that takes its argument by value gives retail's order of loads. [seen:
  FillIAPArray (open), setupChildren]
- Copying an operand (`end - vector3d(start)`) prevents reads after stores. Parameters by value, as the mangled name
  says, fix the order on the stack. [seen: CCustomCuller::cullStart (open), HudScreen::getClickedTarget,
  Application::setDefaultMaterialTechnique]
- The direction of a copy loop, and a pointer to its source, decide the age of the values and so the operand order.
  The quaternion's copy constructor counts down and reads through a pointer. [seen: setupChildren, triBoxOverlap]
- Boat: a late member for the push from a slope, which takes a const reference and a count and returns at once for a
  count of 0, fixed four words. Its name is inferred. [seen: Boat::UpdatePhysic, Car::UpdatePhysic]
- `(&v.X)[1]` written directly keeps an address of its own; through an inline helper it folds to `v.Y`. [seen:
  PhysicAttributes]
- Scaling the drag behind its block in place of inside it corrected two float registers and nearly all of the block
  order. [seen: Airplane::UpdatePhysic, DP_Driving::onKeyboardInput]
- A helper that limits a value and takes it by value corrected two more float registers. [seen:
  Airplane::UpdatePhysic, DP_Driving::onKeyboardInput]
- The order of multiply-add instructions followed from one reused offset vector together with the padding of an inline
  by-value helper. Either alone was not enough. [seen: HudScreen::getClickedTarget, Application::LoadProfile]
- The match needed five spellings together, each of them harmless alone: a helper for the two velocities, a local for
  the driver, a `const b2Vec2` declared with its value, a normal that is read again in its test, and an indexed wheel
  in place of a pointer. [seen: Boat::UpdatePhysic]
- Writing the product of the Z components first in an inline `dot()` corrected one operand. [seen:
  GPS::_createGeometry]
- Assigning a whole `vector2d(a, b)` in place of its components exchanged two registers. [seen:
  MiniMap::_calculateXYOffset]
- An inline degToRad() corrected one operand pair, a plain product another, and a velocity in a named local a third.
  [seen: Vehicle::getNearestDoor, Airplane::UpdatePhysic]
- `const b2Vec2 current` followed by `drag = current`, as in Boat::UpdatePhysic, corrected the last three operands.
  [seen: Airplane::UpdatePhysic]
- `a - b * 100.0f` becomes one multiply-add with -100 only if the product stands in the same expression. A local for
  the product prevents it. [seen: LevelObject::TestRay]
- In `a*k - b*k` the product that is computed first is the one that is fused with the subtraction. [seen:
  Character::checkDestination]
- A quiet `fcmpzs` beside a signalling `fcmpezs` came from an `if` without `else` over a value that was set before.
  [seen: CCustomCuller::cullStart (open)]
- Scaling a vector in two steps changes the order of the operands of its multiplications. [seen:
  ContactListener::ProcessBeginContact]
- If a vector operator reads the vector before it calculates the inverse, the vector has the older name and becomes
  the first operand. [seen: LevelObject::TestRay]
- Conditions like `direction.Z > 0` and `<= 0` differ for NaN: `le`/`gt` in retail against `ls`/`hi` show which one
  the source asked. [seen: LevelObject::TestRay]
- `vector3df best; best = vector3df(0, 0, 0);` and an initialisation in one step give the vector other registers.
  [seen: PhysicAttributes::GetRandomDestination]
- A product in a `const int` of its own decides which operand of `fmacs` is the accumulator. [matched:
  SpawnMgr::Update]
- A point passed by value whose members are assigned one by one loads x before y. [seen: GS3DStuff::draw]
- A helper that assigns X, Y and Z of a local vector one by one stores each part before it calculates the next.
  `operator+` and `operator-` through the constructor calculate all three first. [seen:
  PhysicAttributes::GetRandomDestination]
- A copy of a vector, less another one, with Z cleared afterwards, decides the order of the reloads. [seen:
  Character::checkDestination]
- A matrix that is replaced by its own transposed copy, in place of a local for the copy, turned the operands of a
  multiplication. [matched: MyMath::ComputeColorOffsetMatrix]
- The place of a declaration can correct operands far away: two vectors declared in front of the loop in place of
  inside it corrected a product and a comparison. Look at the whole list of open words after each change, or the next
  attempt is wasted. [seen: GPS::_filterPath]
- The zeros of a default constructor that are overwritten later release three SSA names per vector. loop2_invariant
  moved at most nine registers out of this loop; one constant fewer admits another and can change reload's slots.
  [seen: Character::canSeeTarget (open)]

## Types, return values and overloads

- A wrong return type of a callee changes the scheduling, even if the result is unused. Signs: the register moves
  around one call stand in another order than at similar calls, or there are extra moves in front of it; the call sets
  r0. Return types are not in the symbol, so check each `void` that was only assumed: read the end of the callee's
  body, a constant in r0 is enough. `MenuFlash::Load` matched once `RenderFX::load` returned nothing; `bool` in place
  of `void` for `setPos()` gave the last two words of `WorldPart::UpdateStreaming`. [seen: MenuMgr,
  DestructibleInfo::BackupGeometry, CCustomCuller::cullStart (open)]
- `vector3d` and `vector2d` with their components in an array (`T v[3]`), every member indexing it, and a copy
  constructor that assigns them in order, are probably the original declarations. Signs in retail: extra `add`, `mov`
  and `str` for the address of Y; the addressing `frustum + 16 * index` for planes, without surplus additions of 8. In
  `PhysicAttributes::CreateCollisionForTri` the unmatched instructions fell from 873 to 523. Named members mixed with
  indices are worse than either. All 12 matching files that include `PhysicAttributes.h` match with either form.
  [matched: WorldPart::updateBillboards; seen: PhysicAttributes::CreateCollisionForTri (open),
  CCustomCuller::cullStart (open)]
- Box2D's `b2Shape()` stores type -1, and this constant then stays in a register for other uses. A store that GCC
  deletes late can leave its constant for other stores. This replaces the flag `-fno-gcse` in
  `SSegmentExt::MakeWallCollision`. [seen: SSegmentExt::CreateWallCollisionsList, FillIAPArray (open),
  NativeGetOutfitTooltips]
- A pointer member instead of an `int` changes the layout of null tests.
- Use an external `atomicAdd(&references, 1)`, not `__sync_*`.
- Vector `==` as `if (X != o.X || ...) return false; return true;` in Character.
- An argument register that seems to be set for nothing can mean that an indirect call has one more argument.
- A member object with its own destructor fixes release order. A reference count in a non-virtual base is stored
  before the vtable pointer.
- `b2FixtureDef` assigns its members in the constructor body; `b2Vec2` needs real constructors.
- `b2Shape` and its derived shapes need their constructors as in Box2D.
- Where a value is stored as another type, put the pun on the store, not on the load.
- Setters that return a reference change the scheduling.
- A callee that returns a value gets its first argument (r0) set last.
- `SColor` has 8-bit bit fields.
- `gameswf::String` is a union with a signed char length, and its class name is `StringI`. `ASObject::setMember`
  returns `bool`.
- `ASValue` has a payload of `char[8]` that is filled with `memcpy`; this fixes its stack slots.
- Streams need the real inheritance of istream, ostream and iostream; that replaced `-fno-tree-pre`.
- Reading a member through the base class (`metatype` through `LevelObject`) repeats the loads. [seen: SpawnZone,
  ContactListener]
- `ASValue argument[1] = {...}` gives retail's order of the stores of type and flags. [seen:
  WorldTweak::SwitchSelector]
- Buffer flags: `const unsigned char changed`, then `flags |= changed | 2` or `flags |= changed` in each case. This
  matches `ASprite::Renderer::AppendQuad`, together with its neighbours or with `extern template` of two `operator->`.
  [seen: DayTime]
- An implicit conversion of a pointer to a base class at a non-zero offset adds a null test, which keeps the address
  in a register of its own. A `static_cast` to a reference, or a member, does not.
- Two separate `return object->flag()` statements keep `ubfx` and `cmp`.
- A colour as a union of bytes and a word loads white again for each call.
- An upcast to a virtual base adds a null test; calling a member of the base does not.
- GCC expects a pointer not to be null but has another estimate for an `int`. The result type of a virtual function
  can therefore decide registers and stack slots: DestructibleInfo::Hit matched with a pointer. In
  DestructibleInfo::update and BackupGeometry the same change of the type changes nothing.
- A struct with a constructor is copied without its tail padding. [seen: SpawnMgr]
- `uxth` on the result of a call is a hint that the function returns `unsigned int` and the variable is shorter:
  CreateMaterialRenderer in WorldPart::LoadGraphicalMap.
- `IsNull() { return array() == 0; }` with `!IsNull() && index < Size()` expands every access to an array:
  GetMinPriceItem matches.
- DynamicCast needs `isKindOf` as an inline loop of its own. Calls in a helper that two functions share are expanded
  as in retail.
- A struct without a constructor is copied in whole words, with its tail padding. SpawnMetatype::Grab matched once
  DelayedSpawn had none. [seen: SpawnMgr::CheckDelayed]
- A signed and an unsigned read of the same count keep VRP from threading the second test. [seen: Car::step]
- A `static_cast` to a derived class gives GCC 4.4 a new name for the pointer, so VRP1 keeps a second null test.
  [seen: CCustomCuller::cullStart (open), HudScreen::getClickedTarget, Application::setDefaultMaterialTechnique]
- A helper that returns an index or -1, tested with `< 0`, fixed slowToStop. [seen: Character::slowToStop,
  Character::getAttackableTarget]
- `isValid()` and `isEmpty()` with two returns each fixed the start of NativeGetSkillBonus and its temporaries (still
  open, 30 words). [seen: NPC::updateState, grabAllInOne, DP_Driving::onKeyboardInput]
- Equal code is no proof of equal types: the called instance of `push_back` showed that retail's deque has its own
  allocator argument, and an assertion text showed the type of the scene node. [seen: WorldPart::UpdateStreaming]
- `index + 2` written in the call gives `and #255` in place of `uxtb`. [seen: LightsManager::deserialize,
  Vehicle::SetUv]
- A null test stays if the pointer is cast back from a base class at an offset: the cast brings a test of its own.
  [seen: LevelObject::TestRay]
- A colour that is passed by reference is built in one piece; one that is passed by value is built from its four
  parts. [seen: Character::canSeeTarget (open)]
- A colour as a union of its four bit fields and one whole number is built with other instructions than one with the
  bit fields alone. [seen: Character::canSeeTarget (open)]
- A pointer to a derived class that is passed as a pointer to its base adds a null test if the base is not at offset
  0. That changes the estimates and costs two instructions. [seen: updateWaitingToBeBoundTextures]
- The members of a base class at offset 0 are reached through a cast that GCC does not fold, so they are read through
  a pointer. If retail reads the first members of an object through a register of its own, and the later ones from the
  frame, look for a base class. [seen: updateWaitingToBeBoundTextures]
- The estimate at a caller's null test shows whether the callee returns a pointer. Test a changed return type with all
  callers. [seen: ScriptManager::loadScriptFile]
- GCC 4.4 finds a static function to be pure, but not an inline member, so two calls of the same getLength() both
  stay. [seen: World::UpdateStreaming (open)]
- The constructor of a base class that is expanded early leaves a label behind, which hides the next call from GCC's
  branch estimates. A structure without that base, with implicit copies, gave the right weights, and four fitted forms
  became unnecessary. The mangled name of a library instance also shows its template parameters: two iterator types in
  `__uninitialized_move_a` mean the library's own declaration. [matched: updateWaitingToBeBoundTextures]

## Containers and strings of the library

### Vectors, lists and maps

- In the growth of a vector the library's `begin()` between `_M_check_len()` and the allocation ends the block.
  Without it the first block of the growth keeps the frequency of `push_back()`. In `DestructibleInfo::BackupGeometry`
  it brought that block from 685 to 46. [seen: PhysicAttributes::GetRandomDestination, PhysicAttributes::GetHeight]
- `used` on a trivial `size()` fixes the order of assertions and the registers; on `_M_check_length`, `_M_disjunct`
  and the string destructor it fixes most of the block order.
- `copy_backward` as a `memmove` changes the frequencies of vector growth.
- The library's `_Destroy` loop over plain pointers is removed by GCC, but it counts for the block frequencies and can
  reverse the order of cold blocks (`GAME_POINTER_DESTROY_LOOP` in `core/LibraryContainers.h`).
- `map::operator[]` through `insert(position, value)` fixes the block order of `_M_insert_unique_`.
- For vector growth that is expanded in place, keep the unused first half of `_M_insert_aux` and use the iterator
  difference.
- `GAME_COPY_ADVANCES_RESULT` in LibraryContainers.h, with `-fno-tree-copy-prop`, fixes vector growth that keeps the
  insert position.
- The order of the two branches in `push_back` decides register ties.
- Comparing the nodes of a map directly, in place of iterators, changes the estimate of a guard (39 to 78 percent).
- `vector::empty()` as `begin() == end()` on `__normal_iterator`, with a plain `while`, replaces `-fno-tree-ch`. Clamp
  a capacity with `?:`.
- Keep the destroy loop of the library even for pointers; it fixes `cmp` operands.
- `_Destroy_aux` as in the library fixes registers.
- The literal `0x3fffffff` in `_M_check_len` gives retail's minimum.
- Passing the parameter itself to `std::find` puts the element first in its compares.
- An iterator constructor of the tree that takes the typed node fixes the loop of `lower_bound`.
- Use real list iterators, not node pointers.
- A faithful `vector` has `__normal_iterator`, `begin() + n` and real destroy loops.
- **`std::find`.** A named result gives separate stepped pointers; seen with the fitted `-fno-early-inlining`. [seen:
  SpawnMgr]
- `insert(begin(), x)` and `push_back(x)` on an empty container do not give the same code. [seen: ScriptManager]
- `vector::operator=` uses two instances of `__copy_m` (for `const T *` and `T *`); the second loop then gets a lower
  frequency. [seen: LightZoneInfo]
- `std::distance()`, two layers of `uninitialized_copy` and an explicit instance of the iterators' `operator-()` turn
  the end compare in a range insert. [seen: WorldTweak::SwitchSelector]
- Explicit instances of `copy_backward`, the iterators' `operator-` and `push_back` replaced a fitted
  `-fno-tree-copy-prop`. [matched: GSMain::update, WantedLevelManager]
- A do-while gives a single PHI for the start of a vector, but reloads its end. [seen: SpawnMgr]
- An early return in `_M_check_len()` or `push_back()` changes the operand order in later copies, and a byte size
  computed before the test of `_M_allocate()` gives retail's order there. [seen: ContactListener::PreSolve]
- A `map::operator[]` that calls the members lower_bound() and insert() corrects the operand order.
- Instances of `copy()` and `copy_backward()` correct what instances of `__copy_move_a2` and `__copy_move_backward_a2`
  spoil under `-fno-unit-at-a-time`. [seen: WorldPart]
- Lists: fresh calls of begin() and end() keep a test that GCC would otherwise thread away. push_back() written as
  `insert(end(), x)` keeps the result of a search in a scratch register. [seen: Character::moveTo,
  Character::setRandomDestination]
- A second caller delays the expansion of a vector's growth until GCC has estimated the branches. The call of
  `__throw_length_error` then does not count as an exit of the loop around it, and the estimated number of passes
  halves. A commented `used` on the member has the same effect as the second caller; with it, an early return in
  push_back() matters for the copies of the pointers. [seen: ObjectFindRandom::update]
- `copy_backward` of simple elements is a `memmove` in the library, where `LibraryContainers.h` has a loop. Together
  with a reference to the element of the vector this matched spawnNPC.
- `extern template` does not change the release of a string inside map::operator[]. [seen: MenuMgr]
- A test that GCC removes later still sets the frequencies of the blocks, and through them the registers. A comparison
  of two sizes avoids the 85/15 estimate that GCC has for the comparison of two pointers. LightZoneInfo::addLight
  matched with such a second capacity test in its copy of the vector's growth; it is a labelled stand-in, the library
  compares the pointers.
- A second user of the member that contains a call changes the order in which GCC expands; an explicit instance of
  pop_back() corrected the last exchanged comparison in WorldPart::Remove. [seen: WorldPart::LoadGraphicalMap]
- `std::find`: with the distance helper declared as `extern template`, GCC expands it late, as in retail. [seen:
  std::list, GetTrackingData]
- `list::push_back` through `_M_insert` with the iterator by value loads the address early. [seen: std::find,
  std::list, GetTrackingData]
- GameObjectManager holds its metatypes in a `std::vector`: retail has the vector's size() at 0x5df97c. [seen:
  SpawnMgr::UpdateSpawnZones, SpawnMgr::Update]
- A branch to a block with a call counts as unlikely. In the growth of a vector, size() read once leaves no second
  call in the block, and the minimum of _M_check_len() then stays in the register of the new storage. [seen:
  GS3DStuff::checkForDespawn, Map::loadMap, ScriptManager]
- Branches of the library that GCC removes later still count. `elems_after > n` in _M_fill_insert halves a frequency;
  the branch of _M_insert_aux for a vector with free room changes the released SSA names. [seen:
  DayTime::RegisterLights, Map::loadMap]
- Looking up an element of a vector through `begin()` plus the index in an inline helper frees SSA names for the
  partial redundancy elimination. [seen: Character::requestCombatToken]
- A declared specialisation of a member (`template <> size() const;`) changes the growth of a vector. Use the ordinary
  member if GCC leaves it a call anyway. [seen: Application::setDefaultMaterialTechnique, HudScreen::getClickedTarget]
- `extern template` on a member that is not inline leaves a plain call. [seen: HudScreen::getClickedTarget,
  Application::LoadProfile]
- The size check in `allocate()`, with a limit that GCC can only disprove later, costs one unit of frequency and
  leaves no code. [seen: NativeGetSkillBonus]
- `&[0]` in place of `&*begin()` corrected the place of one block. [seen: Character::getProperty, PhysicMgr::load2]
- The loop of a list written as `node != &end_`, without a cast, corrected both compares in `clear()`. It needs the
  explicit instance of `clear()`. [seen: ScriptManager::playCinematic]
- `size()` written out each time keeps the test of the new length for zero. [seen:
  PhysicAttributes::IntersectSegmentWithTriEdge]
- The compiler writes this assignment itself. `size()` and `capacity()` of its vectors must still be calls while the
  branches are estimated. [seen: LightZoneInfo::operator=]
- If a compare inside an expanded library function is turned, look at retail's own shared copies of that function.
  Here the copy for the game's allocator has the same order as the expanded code, and the engine's copy has the other
  one. [seen: AllInOneDefinition::Init]
- Explicit instances of `std::distance` and `std::copy`, which stand for other callers, make GCC expand the iterator
  difference late. The position in `_M_insert_aux` then gets a later name, and its compares have retail's order.
  [matched: GetTokens]
- In `_M_check_len`, the clamp moves out of line if the code in front of it tests `== 0` (byte swap, as in
  Endian.cpp). [seen: CStreamTexture::updateMaterials, ContactListener::ProcessBeginContact, TrainManager::init]
- A distance that is stored in a local and compared twice in nested tests gave the growth of the vector the frequency
  that retail's order needs. [seen: PhysicAttributes::GetRandomDestination]
- `.base()` in the test for an empty vector changes the order in which constants are copied. [seen:
  PhysicAttributes::GetRandomDestination]
- In `n != 0 ? allocate(n) : 0` the block for 0 is the side without a call and gets 71 percent, or 61 if the function
  around it is expanded late. The 29 and 39 belong to the side of the allocation. [seen:
  DestructibleInfo::BackupGeometry]
- `moveq r3, #1` in the growth of a vector: the length has to read `last - first` again for each use, like a repeated
  `size()`. [seen: CCustomFileSystem::addCustomPakArchive]
- In the growing path of `push_back()` vrp1 puts the limit in place of the position, as in retail, but dom2 turns
  every use back. Retail keeps both names. DestructibleInfo::BackupGeometry has the same difference, so the cause is
  probably the form of `push_back()`. [matched: LevelObject::TestRay]
- The number of blocks and levels behind a test decides whether the dominator pass loses its record of an equality
  (see the entry on its stack of equalities), and not the marks of the points-to analysis: both names have the mark
  `no-tbaa` here. Write the calls as the library does. A temporary allocator in front of `construct()` leaves an empty
  block, while a call through the vector's own base does not. [matched: PlayerCustoms::SetBonus]
- In the growth of a vector, `length = size() + larger(size(), size_t(1))` with a constant for the count, and then
  `length < size_t(finish - start)` with the size read anew, turned three comparisons at once. Either of the two alone
  did not. [seen: CStreamTexture::updateMaterials, GPS::_filterPath]
- An example of the lost dom2 record: a written copy constructor in the vector's iterator, `iterator(const iterator
  &other) : current(other.current) {}`, lets the block behind `_M_check_len()` merge. That is one dominator level
  less, the record of the equal ends is lost, and the second copy starts from the end of storage as in retail. No
  compiler flag is needed. [seen: DestructibleInfo::BackupGeometry]
- Two things together keep the old end and the end of storage apart as in retail: a written copy constructor of the
  iterator, with `begin()` and `end()` returning the iterator, and the allocator called through the vector's own base.
  Each alone was not enough here. [seen: CCustomFileSystem::addCustomPakArchive]
- The library's first half of `_M_insert_aux()`, the case with room, is removed by GCC where the caller has tested the
  room already. But it is weighed before, and changes the code of the growth. Keep it in the text. [seen:
  PhysicAttributes::FillPointsFromZone]
- Before you fit a vector by hand, try the one in LibraryContainers.h: it solved all registers and operands here at
  once. [seen: CCustomFileSystem::addCustomPakArchive]
- A call in the first block of a vector's growth gives that block 6.7 percent, otherwise 15. A temporary allocator in
  max_size() ends the block before the call. [seen: CCustomFileSystem::addCustomPakArchive]
- size() inside a late _M_insert_aux() is expanded at 15 percent of that function, not of its caller. insert() at the
  end does not make the store in place rare: its room test keeps 85 percent on the edge that bb-reorder follows.
  [seen: CCustomFileSystem::addCustomPakArchive]
- `if (size != 0) finish = start` in retail can be `resize(0)` and not clear(). Its growth branch dies only in dom1,
  and the names that it frees change the operands that PRE gives to later comparisons. [seen:
  SpawnMgr::UpdateSpawnZones]
- An empty loop that destroys plain elements leaves no code but releases SSA names, and this can exchange the operands
  of a later product. An empty destructor of the vector cured it; libstdc++ has the loop, so this form is fitted.
  [matched: GPS::_filterPath]
- The path of a vector's growth must run less than once per call of the function for retail's block order; the throw
  in _M_check_len() is a second loop exit in the profile and changes that. [seen: updateWaitingToBeBoundTextures]
- , matched, 364 bytes) If the iterators' operator- is expanded late, its reference arguments keep `first` of
  std::find() in memory past the early passes. Each way out of the search then has its own block and PHI node, in
  retail "add ip, r3, #n; mov r3, ip". SpawnMgr::Remove, GetTrackingData and EngineCar::notifyDespawned show the same.
  [seen: correspondTo::operator]
- The order of a comparison's operands can show which library function was expanded late: here `_M_fill_insert()`, by
  an `extern template` of that one member. [seen: updateWaitingToBeBoundTextures]
- A container's destructor with its element loop is expanded after the branch estimates. So jumps to its block count
  as early returns (39 percent), which an empty or missing loop does not give. [seen:
  PhysicAttributes::CreateCollisionForTri (open)]
- The store of push_back() behind the growth: push_back() as a member of the list whose path with room calls a late
  member for the store and returns -1. The predictors 85, 29 and 4 percent combine to 8.8. The late member must
  receive the finish pointer, otherwise VRP and DOM exchange finish and end; `end() + 1` in place of `++finish` avoids
  an extra `moveq`. A `used` member larger than a call stays a call at the estimate. `hot-bb-frequency-fraction`
  cannot help here. The result -1 that nobody reads counts as the one branch hint of the function. [matched:
  CCustomFileSystem::addCustomPakArchive]

### Strings

- The string's allocator (`GameAllocator`) has no copy constructor and no destructor of its own. Either one keeps GCC
  from copying (threading) the allocation block for an empty text, and a declared copy constructor gives a conditional
  move for a null text. A written empty constructor leaves a label that splits blocks. [seen: FillIAPArray (open),
  Character::equipWeapon, DayTime::UpdateInfo]
- Explicit instances of string members (`_Rep::_M_grab`, `operator=`, `operator+=(const char *)`) set expansion and
  the order of cold blocks.
- Reading the size and capacity of a string through `_Rep_base` gives retail's second register for its header.
- In the string constructor from a range, the test `first == last && allocator == Allocator()` and the true return
  types of callees (such as `unsigned short`) fix spill slots.
- `string::find` with count 0 returns the position unchecked.
- `strcmp(s, "") != 0` gives `ldrb` where `*s` gives `ldrsb`.
- **Define `_S_empty_rep_storage` as template data.** When it is only declared, value range propagation assumes that
  its address is not null and threads jumps differently. [matched: TrackingLogEntry::load]
- **`char_traits` functions** written with `__builtin_memcpy`, `__builtin_memmove`, `__builtin_memset` and
  `__builtin_strlen` change the size estimates of the inliner. [matched: TrackingLogEntry::load]
- `noreturn` on `__throw_logic_error` restores the second `_S_create(0, 0)`. [seen: WorldPart::LoadGraphicalMap]
- `count != 1` as the first test in `_M_copy` keeps the memcpy in line. [seen: WorldPart::LoadGraphicalMap]
- An explicit instance of `GameString::operator=` corrects the tests for the empty string in destructors. [seen:
  SaveGame]
- Write the `_S_construct` layers as member templates, and define the larger members of the string outside the class.
- Explicit instances of `_M_copy` and `_M_dispose` correct the block order around string releases.
- The constructor from text has no branch hint: `text ? text + strlen(text) : text + npos`.
- Declare `extern template class basic_string<char, ...>;` after a partial `std::string`, and write `compare()` in the
  order of the library. GCC then keeps no copies of the string's members of its own, expands them in another order,
  and the registers of the two sizes in `compare()` agree. Worth a try on every draft with a partial `std::string`.
  [seen: PhysicTweaks]
- An explicit instance of `String::operator+=(const char *)` or `append(const char *)` can replace `used` on the
  string helpers (`PrintNodeProperties`). [seen: GS3DStuff]
- Explicit instances of the shared string constructor, `compare` and `operator=` together delay the expansion of
  `char_traits::length`, which corrects the order of the compare (`StringManager::loadPackSheet`). [seen: SaveGame]
- Reading the old capacity once in `_M_mutate` lets GCC join the two tests of the page size. [seen: GS3DStuff]
- Ghidra's "operator delete" behind the release of a `std::string` is `_M_destroy(allocator)`. Its second argument
  explains stack slots that seem to be missing. [seen: ScriptManager]
- An explicit instance of ~basic_string adds one call of _M_dispose to the inliner's queue. [seen:
  Update2Debugs::onSetValue]
- A caller left outside keeps `_M_dispose` a call inside map::operator[]: GCC does not count the last copy of a
  function as free while another user exists. One commented explicit instance of `~basic_string` stands for the other
  users. [seen: RescaleForIPhone5]
- An explicit instance of `std::string`'s destructor makes Init exact, but the emitted copy is not retail's: that one,
  at 0xc6ec74, comes from the precompiled library. In RescaleForIPhone5 the instance is harmless, because nothing
  there calls the copy. [seen: Application::Init]
- Comparing the block frequencies of the final_cleanup dump with those of a merged build that matches shows which
  helpers were expanded late. Here explicit instances of the string's constructor, _M_copy and _M_dispose, all shared
  in retail, and the test `count == 1` first in _M_copy gave retail's order of the cold blocks. That took the function
  out of the merged file. [seen: SetPromotion]
- `char_traits::length()` marked as used is expanded late. The null test in the string's constructor then gets an
  estimate of 69.8 percent in place of 85, which corrected block order and registers in FillIAPArray.
- The late length() of a string replaced a fitted `used` on append() in setupChildren and put its cold block into
  retail's place. [seen: FillIAPArray (open)]
- Retail's strings skip the test of the reference count once per string at the first join, but not the comparison in
  front of it. The details of the dom2 dump show why a test is or is not threaded. [seen: NativeGetString (open)]
- A late or explicit `construct()` exchanges the two allocator slots of a string copy. Each further helper between it
  and placement new turns the order round again. [seen: NativeGetProgressInfo, NativeGetOutfitTooltips]
- deserialize matches with the real library headers, which are not in the repository, so it is not counted. The string
  of `lines[i]` and the sum of prefix and line are each built in a late helper. [seen: LightsManager::deserialize,
  Vehicle::SetUv]
- A late helper around a copied string moves the slot of its allocator. [seen: LightsManager::deserialize,
  Vehicle::SetUv]
- If `operator=` of a vector stays a call, try `extern template` on `_Rep::_M_dispose()`. Otherwise the releases of
  the strings use up the limit of the file first. [matched: HudScreen::getClickedTarget, Application::LoadProfile]
- A second test for the empty range behind the null test of `_S_construct()` lowered the block of the allocation from
  43 to 34 and left the loop body alone, which corrected all registers. It is a fitted test. [seen:
  AllInOneDefinition::Init]
- The operands of a compare follow the age of the SSA names. In a string assignment from a literal, the length is
  compared last if the result of `strlen()` gets its name later than the capacity and the position. This needs
  `operator=(const char *)` expanded late with `assign()` expanded early inside it, and a `length()` of the character
  traits that is expanded late too. [matched: AllInOneDefinition::Init]
- If retail leaves one more call of a stream function than the draft, compare the sizes of the helpers with a build
  that uses the real headers. Here `setstate()` had to be expanded late; then the frame and the number of calls were
  as in retail. [seen: CharacterTab]
- `_S_construct` of the string needs the library's comparison of the allocators. [seen:
  CStreamTexture::updateMaterials, ContactListener::ProcessBeginContact, TrainManager::init]
- A static `std::string` keeps `~basic_string` in the inliner's queue without a copy of its own, because the file's
  initializer registers the destructor with `atexit`. Look for such statics in retail's initializer functions (here
  0x4188ec for `Application::m_appSettings`) before you write an explicit instance as a stand-in. [seen:
  Application::Init]
- `first == last` repeated before an `isEmpty()` with two returns lowers the block for the empty string (188 to 28
  here); a second `!isEmpty()` in the test for null lowers the error for null (47 to 23). Both are fitted tests.
  [seen: CStreamTextureManager::UpdateStreamTexture, Airplane::UpdatePhysic]
- libstdc++'s `assign()` takes both allocators from `get_allocator()`; its test falls from 89.9 to 78.3 percent with
  that. [seen: SSegmentExt::CreateWallCollisionsList, FillIAPArray (open)]
- Boost's `dynamic_bitset::test()` has an assertion. If retail has none at such a place, the source is probably
  `bits[id]` with its proxy. [seen: CCustomCuller::cullStart (open)]
- Nothing in retail calls the base destructor of std::string (0xc6ecc4); all callers use the complete one (0xc6ec74).
  So no class of the game is derived from std::string, and the one more call of _M_dispose() that the replay asks for
  has another source. [seen: Application::Init]
- Retail's second copy of a string's header address also stands in CGUITTFont::draw(), drawInTexture() and two
  functions of VoxUtils. GCC makes it from plain library bodies when they stand in a loop. [seen: NativeGetString
  (open)]

### Smart pointers

- `delete x;` and `x->~T(); operator delete(x);` give a different block order: the null test of the delete expression
  is folded late but still counts for the block frequencies. The explicit destructor call avoids it. [matched:
  TrackingLogEntry::load; seen: WorldPart::LoadGraphicalMap, SunMoonSetup]
- boost's `intrusive_ptr` converts to a member pointer, `px == 0 ? 0 : &intrusive_ptr::px`, and not to `bool`. For `if
  (!ptr)` GCC then has no pointer heuristic, so the frequencies and the order of the blocks change. This matched
  `SceneNodeManager::grab`. It is the right form for a class with an `operator bool` and misplaced blocks, but it does
  not replace the other causes: put into 41 drafts, it alone matched nothing.
- An explicit instance of `intrusive_ptr::operator->` delays its expansion and makes its assertion likelier: 10.1
  percent; expanded early it gets 6.7. Instantiate only the types whose copy retail shares. [seen:
  DayTime::UpdateInfo, LightsManager::deserialize, Vehicle::SetUv]
- Instantiate the destructors of string and `intrusive_ptr` together for `delete[]` of structs. Explicit instances of
  the copy constructor, `operator=` or destructor of `intrusive_ptr` choose which are expanded and the stack slots of
  equal size.
- An explicit `operator->` instance of `intrusive_ptr` changes the probability of assertions. A guard object with a
  destructor (unmap) orders cold assertion blocks.
- Calling `intrusive_ptr_add_ref(px)` through the counter base adds the null check of the cast, which hides the call
  from branch prediction and fixes the order of early assertion blocks.
- The reference counter as a base class at +4: its null check raises `px != 0` from 70 to 90 percent. A more specific
  `intrusive_ptr_add_ref` overload in the same file hides such an edit.
- Declare scene nodes as `intrusive_ptr`, not as raw pointers. Test one through `unspecified_bool_type`, clear it with
  `p = intrusive_ptr<T>()`.
- `intrusive_ptr_add_ref(const ReferenceCounter *)` folds the offset of 4.
- `used` on both the constructor of the sound `Handle` and on `play` fixes the registers of sound calls.
- **Smart pointer operator and spill slots.** An explicit instance of `intrusive_ptr<T>::operator->` changes the
  predicted probability of its check (72% to about 51% in `LevelObject::updateParticles`), and with it the order of
  the spill slots. [matched: CoverObject::Load, WeaponManager::nextWeaponIndex]
- **gameswf `WeakProxy`:** the null test in its `operator delete`, together with the full `smart_ptr` assignment,
  decides which release blocks GCC moves out of line (`NativeGetAchiev`). [matched: TrackingLogEntry::load]
- `ptr.get()->f()` instead of `ptr->f()` leaves out the assertion of the smart pointer, which changes the frequencies
  of an early return and the size. [seen: WorldPart]
- A second caller of `intrusive_ptr::operator=` delays its expansion, and the releases in it are then expanded as in
  retail. The second caller must be a real neighbour or an explicit instance, not a stand-in. [seen: FindMarkers,
  ScriptManager::playCinematic]
- **`extern template` on `operator->` changes the order of cold blocks.** List only the instances that other functions
  of the file really use. Dropping the one for `IRenderTarget` matched the BloomHD file and made `-fno-tree-fre`
  unnecessary. [seen: PostEffects, MenuMgr]
- Predicates that are expanded late, with an explicit instance of the camera's `operator->`, give a loop header that
  is not copied. [seen: GS3DStuff]
- An explicit instance of `~intrusive_ptr<T>` changes the order of the release blocks. With it and three instances of
  `operator->`, `SunMoonSetup` needs no hint and no special flag any more. [seen: DayTime]
- `used` on a small helper around `operator->` expands that check late, and that replaced a `__builtin_expect`. It
  stands for a second caller in retail's file and needs a comment that says so. [seen: SunMoonSetup]
- A release function with a single caller is expanded early into its destructor, which is then expanded late; that
  decides the order of the cold blocks. Separate releases for const and non-const CVertexStreams fixed
  ASprite::Renderer's constructors. [seen: DayTime]
- The release of ITexture is a member `drop()`; its add_ref is the one of the base class. [seen: DayTime]
- `extern template` of `intrusive_ptr::operator->` for CMeshBuffer (retail's copy: 0x3f4c30) and CVertexStreams
  (0x3f4b54) puts the cold reports of a null pointer in retail's order (DestructibleInfo::update from 45 to 20 words).
  [seen: LightZoneInfo::addLight]
- `used` on a shared release function, together with an explicit instance of the pointer's constructor, replaces a
  neighbour that builds an empty pointer. Look up retail's shared `intrusive_ptr` copies in `config/symbols.tsv`
  before choosing stand-ins.
- `extern template` on the conversion of `intrusive_ptr` to a condition removes the pointer estimate from an early
  return. This matched CustomSceneNodeAnimatorTrackBlender::createFilter.
- A second user of `operator->` moves the block of its assertion. [seen: WorldPart::LoadGraphicalMap]
- `&& object` behind the test of the counter folds after the branches are estimated and orders the blocks of the
  release. [seen: CCustomCuller::cullStart (open), HudScreen::getClickedTarget,
  Application::setDefaultMaterialTechnique]
- The same pointer cast in the functions that take and release a reference makes the partial redundancy elimination
  keep a copy of the pointer. [seen: GS3DStuff::update, GS3DStuff::checkForDespawn]
- A predicate with a null test, `return p && p->references == 2;`, changes the estimate of one rare call; a plain
  predicate does not. [seen: NPC::setTransparent, CStreamTexture::getTextureFromStream]
- A null test around one call puts the assertion of that call last. [seen: NPC::setTransparent,
  CStreamTexture::getTextureFromStream]
- Testing `pointer.get()` in place of `pointer` itself raised the frequency of a loop body and moved another value to
  its stack slot. [seen: ScriptManager::playCinematic]
- One block can decide the whole cold tail. `blockheap.py --want` traced it to the add-reference in an assignment from
  `new`; writing `pointer->grab()` in place of `intrusive_ptr_add_ref(pointer)` corrected the tail and one compare.
  [seen: ScriptManager::playCinematic]
- `if (p) delete p;` moves the stack slot of `p`, although GCC removes the test. [seen: LightsManager::deserialize,
  Vehicle::SetUv]
- A member call through `operator->` starts with a null test, which hides the call from the estimate of the branch.
  `get()->` does not. [seen: DestructibleInfo::BackupGeometry]
- An explicit instance of an accessor with an assertion changes the frequency of the assertion's block. [matched:
  GPS::_createGeometry]
- The conversion of a Boost pointer to bool in `if (pointer)` counts as two pointer tests: 0.85 * 0.85. [seen:
  DestructibleInfo::BackupGeometry]
- A lock can hold a plain pointer, add its reference and report the missing object in one test. This moved a cold
  report out of the way where no combination of the guards could do it. [seen: DestructibleInfo::BackupGeometry,
  Character::canSeeTarget (open)]
- A test through Boost's conversion to a member pointer changes the frequency of a cold report and leaves the block
  beside it alone. [seen: PhysicAttributes::TraverseKDTree, DestructibleInfo::update]
- An explicit instance of a whole pointer class (`template class boost::intrusive_ptr<T>`) makes its destructor late
  as well. The null test in it then gets the estimate for an early return too, and the null side falls from 15 to 10.1
  percent. [matched: Vehicle::SetUv]
- The lock that matched takes its reference first and then tests the pointer through Boost's conversion, with the
  report written out. [matched: DestructibleInfo::update]
- `T *const tested = pointer.get(); if (!tested || ...) continue;` gives two pseudo registers for one pointer. Both
  copies of the smart pointer's destructor then keep their null test, and GCC merges the copies. Without the local,
  the test on the path of `continue` is folded away. [seen: Vehicle::setTransparent]
- A smart pointer whose member is read as an unsigned integer and then tested: the test is estimated at 50 percent and
  not at 69.8, and GCC does not know behind it that the pointer is null or not null, so the null test before a later
  release stays. `reinterpret_cast<unsigned int>(p.get())` does not work: the null test is lost. Read the member
  itself, and comment the type as fitted. [matched: Vehicle::setTransparent]

## Flags

- `-fno-early-inlining` is a fitted flag of single functions. With it getters are still calls when GCC estimates the
  branches, so a test that is followed by a getter drops to 29 percent, and blocks and registers move. It gave
  retail's frame and the registers of the goal and of the PIC pointer in `Character::checkDestination` (see also
  `src/game/characters/CharacterPark.cpp`), but `getProperty`, `canSeeTarget`, `Update`, `collisionWithVehicle`,
  `getClosestVehicleFrom` and `pollForCover` of the same class are worse with it. Helpers that only delay an expansion
  may be unnecessary with it. [matched: Character::getProperty; seen: Character::canSeeTarget (open)]
- `-fno-trapping-math` enables the prediction "greater than zero" for floats. Use it only as a diagnosis. [seen:
  MenuMgr, LevelObject::TestRay]
- **Retail's addresses follow the order of the source.** In each unit the functions of `std` and `boost` that are kept
  out of line stand behind the last game function, without exception in 14 of the 16 units that have any, while the
  game's own inline members stand among or before the game functions. GCC's default setting mixes them. This points to
  `-fno-toplevel-reorder` (or `-fno-unit-at-a-time`, which includes it). For a file with one function it should make
  little difference; in a merged file it decides the numbers of labels and literals. Evidence: with the flag the
  merged Character file has 360 of 360 functions in retail's order, the constructor C2 of BulletTraceManager matches,
  and none of 437 draft functions got lost. So treat it as a flag of retail: it may be added to a draft of several
  functions or of a constructor pair, with a short comment.
- `-fno-early-inlining` for a whole unit is refuted: the merged Character file falls from 307 to 254 matches.
- A local clone that takes a float in `r1` and not in `s0` points to `-fno-unit-at-a-time`, which includes
  `-fno-toplevel-reorder`. Nine such functions were found in retail and none with `s0`. With the flag the three clones
  of the Character file come out byte for byte. Use this flag for a rebuilt file.
- Counter-test: `-fno-unit-at-a-time` added to every matching file of `src/game` keeps 10,094 of 10,101 checked
  functions. The seven that differ are in CStreamTextureConstructor (2), CStreamTextureHighRes, ParrotLoad,
  GetRotationFromTri, StructsPerfProfileCopy and CharacterSFXManagerGetRandom. They probably lack neighbours or still
  have a wrong form.
- With `-fno-early-inlining` the operators of an iterator are still calls when GCC estimates the branches. Such a call
  behind a guard lowers it from 90 to 78 percent; reach the node directly to avoid that. [seen: PhysicAttributes]
- The ARM release flags of the NDK (`toolchains/arm-linux-androideabi-4.4.3/setup.mk`, line 52 on) contain
  `-finline-limit=300`, and retail was built with the NDK. In the merged file of GameObjectManager (unit 16) it raises
  the matches from 70 to 87 without any fitted parameter, and 89 of 96 named functions match in the end. The likely
  flags of retail are therefore: `-O3 -fno-strict-aliasing -fsigned-char -fstack-protector -finline-limit=300
  -fno-unit-at-a-time`. Use them for every rebuilt file, and try them before any fitted `--param` or
  `-fno-early-inlining`.
- Alone, the drafts do not tell: of 429 draft functions none is gained and none lost with `-finline-limit=300`, with
  or without `-fno-unit-at-a-time`. The fitted limits of single-function drafts still matter there: without them 3 are
  gained and 3 lost. The evidence for the flag is the merged files (unit 16: 70 to 87; TrackingLog: 40 to 42 of 44
  without stand-ins).
- With `-fno-unit-at-a-time` a `new` expression in an earlier function changes the alias analysis of the later ones.
  [seen: PhysicAttributes]
- Of 10,116 matching functions in `src/game`, 10,107 still match with `-finline-limit=300` added. The nine others come
  out much smaller, because one helper is then larger than the limit and stays a call: AnimatorTree::createTree,
  Weapon::NewAndLoad, Pool::extend, ChoosePerfProfile (larger), CCustomFileSystem::CreateAndOpenFile,
  MaterialMesh::operator=, ScriptManager::cleanCinematicNode, EnvZoneMgr::Remove and ParentMarker::SetRotation. If the
  flag is right, retail had these helpers as static functions with one caller, or wrote their text in place. The test
  does not prove the flag, but it does not speak against it either.
- A `new` expression earlier in the file can change a later function, because it changes how GCC partitions the
  memory. `-fno-unit-at-a-time` avoided that here. [seen: PhysicAttributes::CreateStaticCollisions]
- With `-Os` GCC does not sort the operands of compares. [seen: AllInOneDefinition::Init]
- `-fno-delete-null-pointer-checks` is not one of retail's flags: with it `LevelObject::Release()` no longer matches
  (368 bytes, retail 360). Before a flag is taken over for one function, try it on the matching files of the same
  class. [seen: LevelObject::TestRay]
- At -O3 an extra step of PRE keeps values in registers that -O2 reads again in a loop's test. [seen:
  PhysicAttributes::GetRandomDestination]
- `sqrtf` counts as a call in the estimates unless `-fno-math-errno` is set. [seen: Character::collisionWithVehicle,
  GS3DStuff::draw, NativeGetProgressInfo]
- `-O2 -ftree-vectorize -fgcse-after-reload` fits retail's file better than `-O3`: `-fgcse-after-reload` turns reloads
  into copies, and the other passes of `-O3` change the loops. [seen: updateWaitingToBeBoundTextures]
- `used` on two small helpers did the work of `-fno-early-inlining` for the whole file. [seen:
  Character::checkDestination]

## Data, literals and vtables

- GCSE sorts expressions by a hash that includes the number of the PIC label and the `.LC` name of a string. Registers
  and stack slots of functions with many globals or strings can therefore depend on the functions that stand before
  them in retail's file, although their source is complete. `-fdump-rtl-gcse1` shows the buckets.
- A static that retail holds in `.rodata` must be declared `const`; its loads then move.
- 0x4a2ccc is a second stub of `lrand48`; `unnamedRand()` calls it.
- `extern const T table[]` without a bound does not count as read-only, so later stores keep their order against its
  loads. Declare the real size.
- The names of function-local statics in `.dynsym` reveal functions that retail inlined. [seen: GS3DStuff]
- A constructor of a base class keeps the address of a table in a register. A reference count that lies in a base at
  offset 4 gives retail's order of the addition. [seen: WorldPart::LoadGraphicalMap]
- A called address inside a named retail symbol can be a static member of a template base, as
  `SIDedCollection<...>::Invalid`. [seen: WorldPart::LoadGraphicalMap]
- The literal pool follows the order of the cold blocks. A GOT value that seems to be loaded in the wrong place can be
  a consequence of that order only. [seen: AllInOneDefinition::Init]
- The numbers of the PIC labels count through the whole file and enter the cost of an address in GCC 4.4 for ARM. From
  256 to 1,023 only multiples of 4 are cheap, and the loop pass moves the dearer addresses out of a loop first. Texts
  that retail keeps or reloads in an odd order therefore say how many addresses stand in front of the function in its
  original file. [seen: CCustomCuller::cullStart (open)]
- GCC writes the members that stand behind a function in the source first, so their addresses count in front of it.
  Different pointer types for one address are merged by gcse1, but under a higher register number. [seen:
  CCustomCuller::cullStart (open)]
- The counter of address labels, tested with padding functions written behind the function, changes nothing in
  canSeeTarget, pollForCover, CreateCollisionForTri, addCustomPakArchive and NativeGetString. Padding in front of the
  function can be void as a test, because GCC writes later functions first; check the order in the assembly. [seen:
  World::UpdateStreaming (open)]
- Real slot names in a virtual table come from retail's relocations in that table. Code can depend on the number of
  declarations in a class: JetpackSounds.cpp matched with the corrected Airplane.h only after two helpers that no
  retail code shows had been removed from it.

## Neighbours and whole units

- Merging a slice of a large file does not help. `PhysicAttributes` is 46 functions out of a file with more than
  2,000: merged in retail's order, without stand-ins and with `-fno-unit-at-a-time`, none of its 12 open functions
  matched, and most moved further away from retail's size. The same was seen for five functions of `WorldPart` and for
  `DestructibleInfo`. The budget for expanding calls belongs to the whole file, so rebuild complete files
  (docs/UNITS.md). With the original headers, 18 library instances and one growth limit, nine library functions of
  `WorldPart` got retail's size together, so retail's file had probably reached the growth limit. In the same test
  `-fno-tree-vrp` broke a function that matches, so it is probably no flag of retail. [seen: ObjectFindRandom::update]
- A second effect of the neighbours: GCC numbers all declarations of a file, and these numbers decide which freed SSA
  names are used again, and so the order of the factors of a product. `ASprite::PaintModule` matches only behind the
  two functions that stand before it in retail. Use real neighbours in the order of their addresses, never padding.
- The functions that stand before a function in retail can make a fitted explicit instance unnecessary: the copy
  constructors of `PhysicMesh` and `MaterialMesh` replace one of `size()` before `PhysicMgr::load2`. [seen:
  SaveGame::LoadAndApply]
- The 362 functions of retail's Character unit compile as one file, and 300 of them match in it. The two constructors
  of `CharacterTab` get no closer yet (20 and 22 of 40 inlining places are wrong; chance gives about 19).
- Retail's constructors expand `WeaponManager::getInstance()` once and call it once, so its body was inline in that
  unit. With inline bodies GCC expands 16 calls of `reserve`, as in retail; with declarations only, 17.
- In the way of a merged file in `src/game`: `CharacterTab.h` redefines about 25 types, there are two partial strings
  and three partial vectors, 14 sources have type sets of their own, and some files have macros or fitted flags.
- Several open functions depend only on their neighbours in retail's file. docs/UNITS.md lists the files. For a small
  one, write all its functions once, in the order of the addresses, with one set of class views, and compile with
  `-fno-toplevel-reorder`. The real neighbours then replace `used` marks, `extern template` lines and fitted flags.
- Mission.cpp is unit 13 with 40 functions. Rebuilt completely, in retail's order and with `-fno-toplevel-reorder`, 44
  of 45 checked functions matched without any stand-in: no `used`, no `extern template`, no fitted limit. The last
  one, `Mission::update`, had the same difference as alone, so its own text was wrong and not its neighbours; it
  matches today.
- In a merged SpawnMgr, which is a slice of unit 5, all five clones that retail has arise by themselves when the
  growth limit is 15 to 22 percent. With the default limits only one does.
- TrackingLog::AddEntry matches in front of LoadLog, because `vector::insert(position, count, value)` is then a
  function of its own and its inner calls are expanded first. AddEntry is their only caller left, so they are expanded
  there too.
- In the Vehicle unit `-finline-limit=300` gives 195 of 244; the best fitted growth limit gives 216 and rises as
  missing code is added.
- Built as whole units in retail's order, 35 of 39 functions of DayTime.cpp and 50 of 54 of ASprite.cpp matched,
  almost without stand-ins. Each loses some functions that match in files of their own, so the separate files stay.
- The merged MenuMgr unit matches 223 of 245 functions. The merged Character unit has 305 of 363 with the NDK's inline
  limit, and the constructors of CharacterTab stay at chance.
- 119 of 129 functions match with the NDK's inline limit and one `used`, 125 with four stand-ins. No fitted limit is
  needed. [seen: ScriptManager]
- LightsManager's retail file was probably one combined source, so that the growth limit was used up: the NDK's flags
  with `inline-unit-growth=0` and a fitted `large-unit-insns=5750` give 12 of 23, LightZoneInfo::addLight among them.
  [seen: TrackingLog, GPS]
- 80 of 112 functions of the merged file match with the likely flags of retail, 88 with a growth limit that is used up
  (`inline-unit-growth=0`, fitted `large-unit-insns`). Retail's unit probably exhausted its limit: cold destructors
  stay calls. [seen: GS3DStuff]
- GS3DStuff::UpdateWaterShaders matches behind eleven functions of four other files of its unit, with the likely flags
  of retail and no fitted limit (src/game/rendering/GS3DStuffWaterShaders.cpp). As in BulletTraceManager, the order of
  its spilled literal addresses follows the numbers of the literals and labels in the file. With the first literal at
  .LC46, 189 to 194 labels in front match. Count the labels of a C2 constructor too, although retail lacks that copy.
- The merged file (198 sources, NDK flags, no stand-ins or fitted limits) matches 178 of 211 functions, and retail's
  eight clones arise by themselves. SetPromotion matches there, and still in a file of the first 90 sources.
- In a large unit, leaving out one function can change which calls are expanded at a third of the places. Such a count
  only means something if the unit is complete. [seen: CharacterTab]
- GameString's `_M_dispose()` is a candidate for expansion in retail: with the library's body ~CharacterTab() gets its
  312 bytes. The operators + and - of Vector3 are candidates too. One doubtful element changed at a time moves the
  number of wrong sites between 30 and 46, so a single good number in such a unit is chance.
- `-finline-limit=300` explains in the joined unit why retail keeps `_M_fill_insert` and `push_back<MeshInfo>`
  separate, but it makes other functions of the unit worse (351 in place of 362 functions with retail's size). Weak
  functions that the unit only declares add about 1,900 insns to its start size. [seen: CharacterTab]

## Ways of working

### Dumps and tools

- The log of `-fdump-rtl-bbro-details` has everything to replay the block reordering outside GCC. A replay names the
  block or branch whose frequency is wrong before any variant is compiled, and shows which frequencies retail needs; a
  difference of 1 is enough where two blocks tie. Local tools: `build/shared/blockheap.py` (its `--want` answers which
  frequencies give a wanted order), `bbro_sim.py` (one start block removed) and `fib.py` (order of equal blocks in the
  Fibonacci heap). `blockheap.py` uses the traces of the dump, so its answer is wrong if a changed block crosses the
  limit of a round; use `tracesim.py` then, the full model of the trace search. [seen: SaveGame, PhysicMgr,
  Character::clean, Car::UpdatePhysic, JumpParentMarker::setupChildren, triBoxOverlap, and 2 more]
- `-fdump-rtl-bbro-details` lists the traces of the block order and the keys that order the cold blocks. Compare their
  order with retail. [seen: World::UpdateStreaming (open), MiniMap::draw2d]
- See docs/UNITS.md first. `-fdump-ipa-inline` shows what was expanded and why, `-fdump-tree-optimized` the result.
- Do not guess the layers of a library function: read them. The original headers of libstdc++ 4.4.3 are in the NDK
  archive under `sources/cxx-stl/gnu-libstdc++/4.4.3`; the local copy for the workers is `build/ndk-headers`
  (`libstdcxx`, `libstdcxx-arm`, `bionic`, never committed). Compile a scratch copy of the draft against them with
  three `-I` options and compare: which calls are expanded, block order, operand order. Then give the partial classes
  of the draft the same functions with the same calls between them. Shorter layers number the temporaries differently.
  This gave both constructors of `CustomItem`. `overall_insns` in `-fdump-ipa-inline` shows the inlining budget.
- `-fdump-rtl-bbro` lists blocks and frequencies. Cold blocks follow falling frequency; compare them with
  `-fdump-tree-profile-details-blocks`.
- `-fdump-rtl-ira` shows which registers were chosen (this GCC has no `-fdump-rtl-greg`), `-fdump-rtl-sched2` the
  final order.
- A draft may include the local library headers to find a cause, with a note that says so. A file in `src/game` may
  not. [seen: Player::canDetect, SpawnMetatype::Grab]
- Replay of GCC's block reordering, for contributors: `build/shared/dump.sh ABS_SRC ABS_DIR
  -fdump-rtl-all-blocks-details`, then `python stc2.py DIR SOURCE_STEM MANGLED_NAME`. Trust it only on `LOG EQUAL`;
  with a `switch` the last sequence can differ. [seen: CustomSceneNodeAnimatorTrackBlender::createFilter]
- `-fdump-tree-pre` shows the order in which the partial redundancy elimination takes up freed SSA names. So one can
  count how far a form is off for a wrong operand, and choose a change by the number of names that it frees or takes.
- `build/shared/inlineheap.py DUMP [--candidates] [--nested reserve] [--callers NAME=FREQ,..]` replays the queue of
  GCC's inliner. It is exact for one file but not for every file, so it cannot replay a whole unit of retail. [seen:
  Player::switchContext]
- In a replay, compare the position of the blocks in the code, not their order in the heap. [seen:
  CharacterProperties::getProperty]
- The part "Inlining decisions" of `-fdump-ipa-inline-details` gives the tree of expanded calls. Compare it with the
  tree of a build that uses the real library headers; the first call that differs is the one to correct. [matched:
  LightsManager::deserialize]
- With `large-unit-insns=0` the sizes of the functions before expansion can be compared. [matched:
  LightsManager::deserialize]
- A window for a frequency must come from a replay of all blocks, hot and cold. Windows from the cold blocks alone
  were wrong. [seen: Vehicle::Update, World::UpdateStreaming (open)]
- From one build the end of the list of released names can be compared with retail for every possible length
  (`build/shared/nd.py`), so calculate the length that is needed before you search for a form. [seen:
  DestructibleInfo::update]
- `build/shared/symexec.py` runs both codes symbolically and compares the values, so that wrong formulas are separated
  from wrong registers.

### How to search

- After a match, test every older stand-in and fitted form again without it. Two of three were no longer needed in
  `MiniMap::_calculateXYOffset`.
- Equal instructions can hide different branch targets, and blocks of equal content can be exchanged without a trace
  in the listing. Compare the targets of the branches and the raw words as well. [seen: PhysicMgr, SaveGame,
  NPC::setTransparent, CStreamTexture::getTextureFromStream, Moto::UpdatePhysic]
- When trial says that a callee "is inside a named retail symbol", the call is at another position than in retail: fix
  the order of the instructions first.
- Trial labels a callee without a symbol as the nearest symbol plus an offset, for example `__aeabi_uwrite8+0x610`.
  That is a name for the address, not a wrong call. [seen: ScriptManager]
- **Seen, not proved by a match:** small predicates with early returns change which block GCC continues with; debug
  sections as inline functions with an early return correct the order of the sections; inline vector operators with
  explicit instances leave retail's number of operator calls. [seen: GS3DStuff]
- If trial reports "contents differ" for a `.clone`, compare that copy separately. [matched: GSMain::update,
  WantedLevelManager]
- Fewer differing lines can mislead. Keep the form whose calls stand in retail's order. [seen: SaveGame::LoadAndApply]
- If changing one `--param` at a time never brings a function closer, stop tuning limits and look at the structure.
  When only `large-function-growth` changes much, the inliner's order is the cause and not a frequency; then add the
  functions that stand beside it in retail.
- To prove that the size of the gcse table is wrong, add one or two instructions anywhere. If only that block then
  changes, the number of instructions is the cause, and an expression elsewhere has a longer form in retail. [seen:
  GS3DStuff::update, EngineCar::movePointOnPath]
- Compare the shape first: count the instructions that differ when registers are ignored. At zero only allocation is
  left. [seen: PhysicAttributes]
- A value that retail reads before a call and uses again after it suggests a named local. [seen: FillIAPArray (open),
  Character::equipWeapon, DayTime::UpdateInfo]
- Compare the number of instructions without the literal pools before you look for a missing one: four bytes may be
  padding. [seen: Airplane::UpdatePhysic]
- The frequency of one block can decide both the register order and the order of the cold blocks. Check both before a
  search. [seen: WorldPart::UpdateStreaming]
- If many forms fall into a few fixed sets of wrong compares, only one shift is moving. Calculate the needed shift for
  each compare before the next search. [seen: WorldTweak::SwitchSelector]
- If trial counts different words and the listing shows none, compare the names of the globals in the GOT relocations.
  In getClickedTarget two tables were exchanged. [matched: HudScreen::getClickedTarget, Application::LoadProfile]
- For displaced blocks, count opcodes and calls per block in both versions before you compare words. [seen:
  pollForCover, Character::getClosestVehicleFrom, Character::checkDestination]
- If a form matches but is not acceptable, replay its blocks to get the range that each estimate may have. The ranges
  rule out whole kinds of source. Here each case loses less than 9 percent, while a test around a body costs at least
  28. [seen: InGameAppStore::Update]
- If a value has two registers in retail and one here, build once with `-fno-tree-copyrename` as a diagnosis. If that
  gives the two registers, the pass merged two variables that are separate in the source. [seen:
  ContactListener::PersistContact, Vehicle::setTransparent]
- PersistContact matched in plain source two rounds after its branch hint was taken out, although the words first got
  worse. If a hint and another difference belong together, drop the hint and continue from the form without it. [seen:
  DestructibleInfo::BackupGeometry, ContactListener::PersistContact]
- A form with fewer wrong words can be right only through another wrong estimate. Check the estimates, not only the
  words. [seen: Airplane::UpdatePhysic]
- To find the cause of an operand order that follows the age of names, work on retail's smallest function that shows
  the same effect. [matched: AllInOneDefinition::Init]
- Tools that compare instructions can miss a wrong constant in the pool (`0.3f * 0.8` is not `0.24`). Only trial
  decides. [matched: Moto::UpdatePhysic]
- If a form has surplus instructions, look for a second copy of a test before changing other things. [matched:
  Vehicle::Update]
- The order of the blocks and the stack slots together bound the frequency of a loop from both sides. That shows which
  percentages its guards can have. [seen: DestructibleInfo::BackupGeometry]
- The frequency of a loop follows from the tests on the way in. Calculate which percentages their product can have
  before you compile. [seen: DestructibleInfo::BackupGeometry]
- If retail holds a stand-alone copy of a function that is also expanded in a large one, match the copy first: it is a
  small and exact test of the source of that part. `SViewFrustum::intersects()` gave the form of the corners: the
  nearest corner with `?:`, then the farthest, the box by reference. [seen: CCustomCuller::cullStart (open)]
- Constants in the ratio 4 : 2 : 1 together with a repeated test mean that an inline getter was called twice for a
  square (`range() * range()`). [seen: DestructibleInfo::BackupGeometry, Character::canSeeTarget (open)]
- Compare every copy of a library function that the draft's object emits with retail's copy of it
  (`build/shared/lib.py`). The constructor `gameswf::String(const char *)` lacked a null test this way, which no
  comparison of the large function had shown. [seen: FillIAPArray (open)]
- The copies of an unrolled loop have rising frequencies, tests that are written out have falling ones. This tells the
  two apart. [seen: Character::getClosestVehicleFrom, PhysicAttributes::GetTriangleFromPos]
- If block A has to come before block B, ask also whether B is too high. Thirty rounds had looked only for a way to
  raise A. [matched: Vehicle::SetUv]
- A fitted form can itself create the condition that the next one has to meet: the `switch` in `_M_copy()` lowered the
  limit for another block from about 4,029 to 3,812. So take the older fitted form out first, and calculate the window
  again. [seen: NativeGetSkillBonus]
- If a comparison of pointers uses the wrong one of two equal values, probe `-fno-tree-dominator-opts`. Here dom2
  replaced the old end of a vector by its end of storage, and a register was missing for a whole section. The flag
  shows the cause; see also the entry on the `no-tbaa` mark of placement new. [seen: DestructibleInfo::BackupGeometry]
- Merge a helper that returns results through pointers into its caller as a test. If the code changes much, because
  the results become registers earlier, the original had the helper.
- Before you take a new form of an inline destructor or of a release function, compare the copy that retail emits of
  it. If that copy has another order of blocks, the form is wrong even if the open function gets nearer. [seen:
  updateWaitingToBeBoundTextures]
- Before you fit an estimate to the order of the heap, check that the edge with the new value still lets the trace end
  where retail's ends. The replay of the heap does not build the traces again. [seen: WorldPart::UpdateStreaming]
- If size and frame agree but many registers differ, run both sides symbolically and compare the values. That shows a
  changed order or operand directly, without the noise of the register names. [seen: MyMath::ComputeColorOffsetMatrix]
- Calculate first: the sums of both values, the amount that is missing, then the one use whose weight fits. [matched:
  Vehicle::setTransparent]
- The order of the two edges in one getter, "no seats" first, put five places right at once. Look for a getter that
  all wrong places share before you work on them one by one. [seen: Airplane::UpdatePhysic]
- After a correction of a loop's estimates, older negative results for the same function no longer hold. Repeat the
  promising ones. [seen: GPS::_filterPath]
- If a published text of the original exists, prefer it as the base even if it has more wrong words. An early return
  that was added to fit the size had hidden the right order of nine stack slots. [seen:
  PhysicAttributes::GetTriangleFromPos]
- "No word differs without relocations" can still hide a wrong string. Compare the text of literals with retail's.
  [matched: Character::checkDestination]
- Test the older fitted flags again after each large gain: -fno-unit-at-a-time was no longer needed in _filterPath,
  and without it eight words came right. [seen: PhysicAttributes::FillPointsFromZone, GPS::_filterPath]
- Two pool constants that seem exchanged can be misread source: compare each load with the place where the value is
  used. Of two addresses with equal weight, the one whose last load stands last gets its register first. [seen:
  GPS::_filterPath]
- Rebuild a library function whole. Here the growth of the list, taken complete from the library's form
  (`_M_check_len()`, `copy_backward()` with a counter, the free `operator-` of iterators, the copy with an allocator
  argument), matched at once, and eight stand-ins for its pieces, tuned one by one over many rounds, became
  unnecessary. [matched: PhysicAttributes::FillPointsFromZone]

## New entries

The orchestrator adds new entries here. They are sorted into the sections above from time to time.

- (w07, round 54, Player::updateLockTarget and finalizeEnterVehicle) `hasType(v, a) || hasType(v, b)` with a small
  inline helper keeps two comparisons with neighbouring numbers from becoming a range test. A predicate `if (a && !b)
  return true; return false;` moves the block behind it to the end; `return a && !b` does not. Both replace a branch
  hint.
- (w15, round 48, NativeGetString) Only a string header that is calculated from the characters as `_Rep_base *` stays
  unknown to dom2. In the comparison of end() it gives retail's copy of the header and its compare, but also a second
  text pointer.
- (w03, round 51, Character::canSeeTarget) Each zero of a default constructor that is overwritten later releases one
  SSA name; a constructor that computes X itself and sets only Y and Z to zero saves one name for each vector. PRE
  seems to skip a partly redundant load if the edge for the insertion is too rare; `--param hot-bb-frequency-fraction`
  shows it as a diagnosis.
- (w01, round 54, FillIAPArray) Each repeated read that FRE replaces adds one entry to copyprop2's list of released
  names. A local that spares one read shifts the later PRE names by one; this solved a compare that no spelling of the
  compare itself could change.
- (w09, round 54, Airplane::UpdatePhysic, MATCH) If all edges into a joining block are threaded, the target of its
  first edge appears to keep the original block, and the others get copies with summed frequencies. An `else` that
  sets the flag changes which edge is the first. IRA colours the more frequent pseudo first, which decided s16 and s17
  here. A repeated read that is held in a reference moves PRE's list of freed names, but not by a fixed number,
  because PRE returns names while it works.
- (w09, round 55, Airplane::UpdatePhysic, MATCH) A changed header shifts the SSA names. After that, retry the older
  forms that were fitted to names, each alone: taking one out can restore the match.
- (w11, round 59, SSegmentExt::CreateWallCollisionsList, MATCH) Keep a ledger of the SSA names that each section of
  the list uses. Changes that are neutral alone add up, so a sum can be calculated before a build. An index helper
  with unsigned types and its corner by reference added nine names at the index loads of each loop.
- (w16, round 52, World::UpdateStreaming, open) `a < b && pointer` becomes one test; nested `if`s give the pointer its
  own share of the estimate. A `used` helper that runs less than 0.1 times per call stays a call without the flag for
  the fraction.
- (w06, round 46, CreateCollisionForTri, open) A value that retail reads again from memory shows that GCC could not
  follow its stores, for example because they come from a loop.
- (w03, round 52, Character::canSeeTarget, open) Two registers that reload evicts in the same pass can share one stack
  slot. IRA's dump shows them as "Spilled regs A B".
- (w04, round 54, CharacterTab, both constructors equal only with a table of stand-ins) `_M_copy` tests `count == 1`
  first. With `_M_clone` expanded late, its copy is taken with 39 percent in place of 29. `reserve()` counts 26
  instructions until `_M_clone` is expanded into it, so the order of these two expansions decides how many calls of
  `reserve()` GCC expands.
- (w08, round 45, CCustomCuller::cullStart, open) A second caller of a helper can replace `used` on it: GCC then keeps
  the helper's own copy and expands the calls late, as with `used`.
- (w16, round 53, World::UpdateStreaming, MATCH) A late getter that returns a pointer or 0 gives the caller's test 69.8
  percent if its result is used by a call directly behind the test. A helper that returns a bool gives 50.
- (w02, round 34, vtables) `virtual inline void f();` without a body, in a class whose f() is inline in retail, makes GCC
  emit the vtable and no copy of f(). The matching copy stays in the file of the class.
- (orchestrator, Jetpack::UpdateSoundsAndParticles) Including a header that only holds an enum can move one SSA name and so
  turn a compare. A static member of such a type can be defined in a small file of its own.
- (w08, round 46, CCustomCuller::cullStart, open) A pointer that walks with a folded offset points to an access to a
  member array with a known bound. GCC then estimates 10/11 for its loop, and 91 percent without the bound.
- (w11, round 60, Character::pollForCover, open) Only a block copy forms the address of a stack object before the other
  arguments of a call, and it leaves an `stm`. Of 30 places in retail that read r0 to r3 through a stack address, no
  other one has the address ahead of another argument's value.
- (w15, round 49, branch hints) Natural forms that replaced `__builtin_expect`: "is last reference" with two returns keeps
  a release in line; one shared type predicate with two returns keeps two equal tests apart; `count == size()` in a
  helper fixes the order of the operands; `if (!buffer)` with the other arm behind it.
- (w06, round 47, CreateCollisionForTri, open) Two registers for one address can come from a tie of block weights (10
  against 5 and 5): with odd weights such as 11 and 5 or 9 and 4 there is one. A value moves from s6 to s12 when the
  blocks behind the loop are colder; it needs no further use.
- (w02, round 35, CCustomCuller::cullStart, open) Words that depend on GCC's counter for the PIC labels need no padding:
  the real functions that stand in front of the function in retail supply the number. For cullStart the first label has
  to be 250 + 4n and at most 1,006; the functions of its unit from CGameFactory on give 558, which is right.
- (w16, round 55, NativeGetString, open) A cold block that only sets a header to the shared empty string and jumps to the
  next comparison is a jump that vrp2 threaded and dom2 did not. Count the threaded jumps of each pass in the dumps with
  details; they tell more than the size of the function.
- (w09, round 56, Character::canSeeTarget, open) IRA numbers the operands of an `and` from the last to the first, and at
  equal cost the lower number keeps its register. ce3 makes a short store block conditional if it ends in a jump; if all
  edges without the store carry the same value, GCC puts one common block in front of the join.
- (w07, round 55, NativeGetString, open) The number of jumps that dom2 threads is not enough to judge a form: one form has
  4 in vrp2 and 0 in dom2 without the cold block. What counts is which join gets the empty header in its PHI node.
- (w01, round 55, FillIAPArray, open) If a replay of the block order gives the draft's order exactly and no change of the
  estimates gives retail's, the graph itself differs. Equal cold blocks with unequal weights suggest copies of a cleanup
  that a pass joined before the blocks were ordered.
- (w08, round 47, CCustomCuller::cullStart, open) A member for one level of a table that is expanded late gives the loop
  over the levels 91 percent, while GCC still walks a pointer through the array. So a walked pointer alone does not
  prove 10/11 (this corrects the entry of round 46).
- (w06, round 48, CreateCollisionForTri, open) Two tests joined in one bool that is tested once give a block a weight that
  nested tests cannot give (29 percent here). The weight of a block also decides whether GCC copies the block behind it:
  here from 180 of 900 on.
- (w04, round 55, CharacterTab::CharacterTab, open) GCC expands only every second of many equal reserve() calls when
  _M_clone() has a second caller, _M_grab(), that is still a call at that time: the keys of reserve() and _M_clone() then
  alternate. This gives retail's 16 of 32. Which 16 they are depends on the whole queue of the original file: in 7,009
  samples of a model with other orders and neighbours the best had 26 wrong sites, and 38 is chance.
- (w09, round 57, Character::canSeeTarget, open) Corrects round 56: ce3 also makes a store conditional that falls into the
  join (IF-CASE-2), so different values on the edges do not keep a branch there. The order of the operands of `&` in the
  source does not change their order in the RTL when one of them is a mask constant.
- (w11, round 61, CharacterTab::CharacterTab, open) The constructors stand in the middle of Character.cpp (0x560388 to
  0x599128), and _M_clone() has real second callers there: the vectors of ModuleInfo and MeshInfo and
  AllInOneDefinition::Init. 1,116,262 states of the inliner's queue gave neither list of expanded calls. The binary does
  not determine which neighbours caused them.
- (w07, round 56, NativeGetString and a model of VoxUtils, open) The library defines basic_string's _S_empty_rep_storage
  in the template. A short class that only declares it gives other code: with the definition the storage is weak, and
  vrp2 does not pass on a header that was loaded through its address. Declare and define it when strings are empty on a
  known path. Whether the alias pass partitions memory (max-aliased-vops) decides which copies survive behind it.
- (w15, round 50, branch hints) A hint inside a small inline helper may act only because it stops early inlining: the
  branch then gets 50 percent in place of 29. Look for that before looking for a likely branch.
- (w06, rounds 49 and 50, CreateCollisionForTri, open) GCC scales all weights of a function to its hottest block: the entry
  gets 10000 divided by the visits of the busiest block per call (900 for one loop with 91 percent). A diagnosis with
  an empty loop can look right only because small weights are cut off; check that real loops can give the scale. Round 50
  shows that none can here, so the weights of single blocks are wrong and not the scale.
- (w07, round 57, NativeGetString) Corrects round 56: memory partitions do not matter. An inlined operator new that
  receives the place sets the no-tbaa mark, and the mark spreads to all pointers that come straight from a call or a
  global. The names that PRE makes lack it, so copies between the two survive. With the library's bodies, the storage of
  the empty string defined and one such mark, the whole function has retail's bytes; the real origin is not known.
- (w16, round 57, CCustomCuller::cullStart, open) In the sums that order the stack slots a block weight below 10 counts
  as 1, so cold uses add up differently from what their frequency suggests. Calculate with the rounded weights.
- (w02, round 36, AchievementManager to CCustomCuller::cullStart in one file) 215 neighbouring functions of retail compile
  as one file with one set of types and flags, and 208 match. This gives cullStart its label numbers without padding. An
  instance of intrusive_ptr<ISceneNode>::operator-> replaces -fno-early-inlining for CCustomCuller::start there.
- (w02, round 36) Placeholder arrays of `char` in a class that stands on the stack switch the stack protector on; give
  unknown members the type `int`. [seen: AchievementManager::checkAchievement]
- (w07, round 58, NativeGetString) [matched with a stand-in] To find where an unknown no-tbaa mark can have stood, put it at
  the same place in functions that match already: where it breaks them, retail did not have it.
- (w09, round 59, FillIAPArray, open) Registers of reloads follow a round robin. A difference at the end of a function
  comes from the number of reloads since the last point where only one register was free, so look only behind that point.
- (w04, round 56, CharacterTab::CharacterTab, open) A mark that fixes one decision of the inliner changes the other
  decisions behind it. So a smaller set of marks that gives the right bytes is right by chance; a complete table is the
  more honest stand-in.
