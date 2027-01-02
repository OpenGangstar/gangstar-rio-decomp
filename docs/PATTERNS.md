# Source forms that gave retail's code

Collected from matched functions. Check a pattern against the function at hand
before relying on it: each only says what worked elsewhere.

## Which calls are expanded

- See UNITS.md first. `-fdump-ipa-inline` shows what was expanded and why,
  `-fdump-tree-optimized` the result.
- An explicit instance of a library member (`push_back`, `_M_check_len`, `size`,
  `string::find`, `vector3d::getLength`, `operator+`) keeps it a call, delays
  its expansion, and can decide ties.
- `__attribute__((used))` on a real small inline helper delays its expansion
  until after branch prediction, which fixes block order. This includes the
  out-of-class string functions of libstdc++ (`assign`, `_M_mutate`,
  `_M_replace_safe`, `_M_clone`, `_M_copy`, `_M_grab`).
  On `_M_dispose` it moves the cold release block.
- An explicit instance of the string constructor can replace
  `-fno-early-inlining`.
- Explicit instances of string members (`_Rep::_M_grab`, `operator=`,
  `operator+=(const char *)`) set expansion and the order of cold blocks.
- Instantiate the destructors of string and `intrusive_ptr` together for
  `delete[]` of structs. Explicit instances of the copy constructor,
  `operator=` or destructor of `intrusive_ptr` choose which are expanded and
  the stack slots of equal size.
- `used` on a trivial `size()` fixes the order of assertions and the registers;
  on `_M_check_length`, `_M_disjunct` and the string destructor it fixes most of
  the block order.
- Members of the C++ library (`std::string` among them) are declared `extern
  template` in the real headers: the body can be expanded, but the file emits no
  copy. An explicit instance without `extern` emits a copy that differs from the
  library's, which refers to `_S_empty_rep` directly.
- At a tight inlining limit, writing out `size()` and `capacity()` keeps them from
  staying calls.
- `copy_backward` as a `memmove` changes the frequencies of vector growth.
- Reading the size and capacity of a string through `_Rep_base` gives retail's
  second register for its header.
- Calls with equal priority are expanded in the order in which they stand, calls
  of other functions in the file included.
- The library's `_Destroy` loop over plain pointers is removed by GCC, but it
  counts for the block frequencies and can reverse the order of cold blocks
  (`GAME_POINTER_DESTROY_LOOP` in `core/LibraryContainers.h`).
- `vector::insert` with the dispatch over iterator tags fixes its spill slots.
- `delete p` behind a test of `p` moves later cold blocks.
- `map::operator[]` through `insert(position, value)` fixes the block order of
  `_M_insert_unique_`.
- Do not guess the layers of a library function: read them. The original headers of
  libstdc++ 4.4.3 are in the NDK archive under
  `sources/cxx-stl/gnu-libstdc++/4.4.3`; the local copy for the workers is
  `build/ndk-headers` (`libstdcxx`, `libstdcxx-arm`, `bionic`, never committed).
  Compile a scratch copy of the draft against them with three `-I` options and
  compare: which calls are expanded, block order, operand order. Then give the
  partial classes of the draft the same functions with the same calls between them.
  Shorter layers number the temporaries differently. This gave both constructors of
  `CustomItem`. `overall_insns` in `-fdump-ipa-inline` shows the inlining budget.
- For vector growth that is expanded in place, keep the unused first half of
  `_M_insert_aux` and use the iterator difference.
- `extern template` together with an `inline` body expands a member late and
  fixes the stack order of temporaries.
- `GAME_COPY_ADVANCES_RESULT` in LibraryContainers.h, with
  `-fno-tree-copy-prop`, fixes vector growth that keeps the insert position.
- An implicit constructor emits C1 only and leaves more of the budget.
- A `vector::resize` without a visible body stays a call.
- Duplicated source instead of a helper reproduces repeated calls.

## Order of blocks

- `-fdump-rtl-bbro` lists blocks and frequencies. Cold blocks follow falling
  frequency; compare them with `-fdump-tree-profile-details-blocks`.
- A trace ends when its edge falls below 5 percent of the entry frequency.
- An inline bool function that returns `true` early changes the probability of
  that test, for example from 50 to 39 percent.
- A helper that is not expanded early counts as a call and makes its block cold.
  Writing its text out fixes that.
- An explicit `operator->` instance of `intrusive_ptr` changes the probability
  of assertions. A guard object with a destructor (unmap) orders cold
  assertion blocks.
- Calling `intrusive_ptr_add_ref(px)` through the counter base adds the null
  check of the cast, which hides the call from branch prediction and fixes the
  order of early assertion blocks.
- `if (p) return;` against `if (!p) { ... }`; nested `if` against `&&`; an early
  `continue`; a trailing `continue`, which moves a loop body out of line; an
  empty `case N: break;`; a repeated `else` call.
- `switch` instead of `if (type == N)` avoids the unlikely-call guess. The
  order of cases decides ties.
- A helper with `if (x) return true; return false;` differs from `return x;`.
  In `isOnHeap()` and `IsNull()` it fixes cold blocks and registers.
- `a && b` in an inline bool member or in a named bool changes block order.
  Naming both float products of an `||` puts its block out of line.
- Splitting `if (a || b)` into two tests fixes the registers of comparisons.
- `const bool x = ...; if (x && ...) ... else if (!x)` replaces a hint.
- Values reused across a cold path mean that retail's block was colder.
- Separate `if (x != o.x) return true;` tests give another order of cold blocks
  than one condition.
- The size of a local array affects the rotation of a loop.
- A virtual callee that returns `bool` instead of `void` keeps two calls from
  being merged.
- A pointer member instead of an `int` changes the layout of null tests.
- The reference counter as a base class at +4: its null check raises `px != 0`
  from 70 to 90 percent. A more specific `intrusive_ptr_add_ref` overload in the
  same file hides such an edit.
- `count > 0 && items[0]` threads repeated tests.
- As a last resort, and counted as a hint: an inline
  `equals(const T &, const T &)` on a bool makes GCC guess 28 percent.
- `while (i++ < last)` keeps the loop test at the top.

## Registers, stack and scheduling

- Declaring zeroed vectors after the loop index changes scheduling.
- Declare scene nodes as `intrusive_ptr`, not as raw pointers. Test one through
  `unspecified_bool_type`, clear it with `p = intrusive_ptr<T>()`.
- Use an external `atomicAdd(&references, 1)`, not `__sync_*`.
- Spill slots follow the frequency of use: the most used value gets the lowest
  slot. Ties in the first scheduling pass go to the instruction where operands die.
- GCSE sorts expressions by a hash that includes the number of the PIC label and
  the `.LC` name of a string. Registers and stack slots of functions with many
  globals or strings can therefore depend on the functions that stand before them
  in retail's file, although their source is complete. `-fdump-rtl-gcse1` shows
  the buckets.
- A second effect of the neighbours: GCC numbers all declarations of a file, and
  these numbers decide which freed SSA names are used again, and so the order of
  the factors of a product. `ASprite::PaintModule` matches only behind the two
  functions that stand before it in retail. Use real neighbours in the order of
  their addresses, never padding.
- `-fdump-rtl-ira` shows which registers were chosen (this GCC has no
  `-fdump-rtl-greg`), `-fdump-rtl-sched2` the final order.
- Copying a changed parameter into a local lowers its register priority.
- `int i` against `size()` keeps the unreduced index; casting the index to
  unsigned flips the compare.
- An `unsigned` counter with `<`, or a `const T &` parameter, swaps the operands
  of a compare.
- One local that is reused, first for an argument and then for the reloaded
  member, rotates the registers.
- A local copy of a member that is read again also swaps the operands of a
  compare.
- Vector `==` as `if (X != o.X || ...) return false; return true;` in Character.
- Setters that return early, a default value that is assigned first, and `||`
  split into separate returns each change the block order.
- An inline accessor instead of the member itself swaps the operands of a compare.
- The order of the two branches in `push_back` decides register ties.
- Commutative operands follow the SSA numbers; moving a loop into a helper swaps
  them.
- The part before an early return as a bool helper changes register priorities.
- Reading the size of the other string first in `compare()` swaps the operands of
  its compare.
- A static that retail holds in `.rodata` must be declared `const`; its loads then
  move.
- `if (n <= 0) return 0; return x != 0;` controls which paths share a `return 0`.
- A list of one element that is tested in a loop: the estimates of that loop
  order the cold blocks.
- A `bool advanced` flag in a loop condition stops the copying of loop headers.
- Exchanging the branches of an if/else can stop if-conversion and the
  duplication of blocks.
- A release function with an early return is entered in 29 instead of 39 percent
  of the cases, which moves its body out of line (seen in dumps only).
- A helper with one caller is expanded before GCC estimates frequencies; with a
  second real caller it is expanded later.
- `if (a || b) { if (a) X else Y }` and `else if` give different probabilities.
- The order of the cases of a switch controls which tails are merged.
- Computing the choice between two calls into a bool first changes the block
  order, and an inline `isType()` keeps GCC from joining tests into a range test.
- `do {} while (!x && ++i != n);` avoids the prediction for loop exits.
- The prediction for calls (29 percent) needs the call in the first block after
  the branch. The label of an inlined constructor in front of it hides the call.
- GCC moves a load into a colder path (PRE) only if that edge has an estimated
  frequency of 10 or more.
- A part of an `&&` test in a small inline bool helper, without "used", changes
  block frequencies and registers.
- Comparing the nodes of a map directly, in place of iterators, changes the
  estimate of a guard (39 to 78 percent).
- Passing vectors by value changes registers.
- `if (f() && g())` and two nested tests give different block frequencies.
- The order of the cases of a `switch` changes the size, because GCC merges equal
  tails.
- The prediction for calls reads only the first block of each arm. Two tests,
  `if (x) {...} if (!x) {...}`, can so make the first arm unlikely without a hint.
- A named bool for a compound condition changes the block order.
- For `resize()`, an unsigned count that the loop test casts to int fixes a
  swapped compare.
- `static_cast<int>(count)` on an unsigned count swaps the operands of the loop
  compare.
- `int next; const unsigned int i = next++;` keeps both indices alive.
- Accessors of records that return references keep a base and a stepped offset.
- Consecutive local copies fix the registers of quaternion matrices.
- Temporaries that share one stack slot can come from a small loop over a member
  array that GCC unrolls.
- The stack slots of retail show which locals share a scope.
- A constant argument can make GCC clone an inline function, which swaps the
  stack slots of its temporaries.
- The order in which members are assigned decides the order in which an object is
  split into registers.
- An extra level of inlined helpers reorders the stack slots of temporaries.
- Stack slots are sorted by size. Three strings that lie between objects of 8 and
  16 bytes were one array.
- Each level of inlining reverses the order of the two halves of a returned pair.
- A reference bound to a temporary keeps its stack slot from being shared.
- The order of a helper's arguments sets the order of addresses hoisted from a loop.
- `int n = atLeastZero(max - count)` through a helper keeps the difference and the
  result in one register.
- One missing member shifts the offsets of the whole frame. A local whose address
  needs two instructions is hoisted from a loop first.
- Same-type locals share a stack slot only if each branch is a real block. An
  inline wrapper reverses stack temporaries. The nesting depth of members and
  helpers decides the stack slots of allocators.
- `char` arrays inside types move stack slots under `-fstack-protector`.
- Casting an address to an integer before a call loads it there.
- A reference local to a member vector computes the address early.
- When trial says that a callee "is inside a named retail symbol", the call is at
  another position than in retail: fix the order of the instructions first.
- 0x4a2ccc is a second stub of `lrand48`; `unnamedRand()` calls it.
- The return type of a callee changes scheduling even if the result is unused.
- An argument register that seems to be set for nothing can mean that an
  indirect call has one more argument.
- Moving a constructor's `memcpy` into a setter can fix scratch registers.
- A member object with its own destructor fixes release order. A reference
  count in a non-virtual base is stored before the vtable pointer.
- In the string constructor from a range, the test
  `first == last && allocator == Allocator()` and the true return types of
  callees (such as `unsigned short`) fix spill slots.
- Returning a constructed struct fixes store order. Initialise a result first
  instead of assigning it in each branch.
- Separate `_S_value` and `_S_key` for links and base pointers fix the stack
  slots of a map search.

## Floating point and vectors

- Loading y before x changes the order of multiply operands. An inline helper
  that takes a `const float &` scale fixes `fmacs` operands.
- Triangle corners in retail go through a loop over `Vector3 *[3]`. Vector
  helpers with a single return statement use less of the inlining budget.
- `rect::isPointInside` on a box that is built directly from the record.
- A multiply before an add that is not fused: the product is computed in both
  branches and merged late.
- Blocks with a frequency below 10 multiply with `mul` instead of shifts.
- GCC hoists about nine constants out of a loop, the first occurrence first.
- `operator-` that fills a default-constructed result, besides the explicit
  `operator*`, was needed for `VehicleCamera::goToSide`.
- Vector temporaries as constructor arguments change the order of evaluation, and
  `box = f();` after the declaration fixes the order of the loads.
- A sum that is computed before its `if` sinks below the branch, but keeps its
  operand order.
- A box test that takes the position by value gives retail's frame.
- `* -(a - c) + b` gives `fnmacs`.
- A written `operator=` of `vector3d` stores X, Y, Z in order; the implicit one
  stores them in reverse.
- `operator*` as a copy followed by `*=`, instantiated explicitly, gives retail's
  operand order of `fmuls`.
- The operand order of `fmacs`: a helper that takes `const float &`, and a
  separate local for the other product.
- An explicit instance of `normalize()` keeps an unused `sqrt`.
- For binary vector `+` and `-`, copy the left operand and then `+=` or `-=`
  each member.
- A member `operator+=` of a vector can fix the order of a later comparison.
- `x *= y` in place stops a division from moving past calls. Name a quotient so
  that `1 - a/b` stays `fsubs`. `/ 2.0f` and `* 0.5f` differ.
- `!(a <= b)` instead of `a > b` gives `bhi`, and `!(a > b)` gives `bgt`. For swapped `fcmpes` operands,
  write the call inside the comparison.
- Normalise a vector inside each branch, or through a by-value helper.
- An array `float[4]` stays in memory where separate fields go to registers. A
  local array fixes the order of constants.
- `min` and `max` that take `const T &`, with named intermediates, give
  retail's comparisons.
- `(unsigned char)(unsigned int)(x * 255.0f)` gives the extra `uxtb`.

## Types

- `b2FixtureDef` assigns its members in the constructor body; `b2Vec2` needs
  real constructors.
- `b2Shape` and its derived shapes need their constructors as in Box2D.
- `vector::empty()` as `begin() == end()` on `__normal_iterator`, with a plain
  `while`, replaces `-fno-tree-ch`. Clamp a capacity with `?:`.
- Keep the destroy loop of the library even for pointers; it fixes `cmp`
  operands.
- `_Destroy_aux` as in the library fixes registers.
- The literal `0x3fffffff` in `_M_check_len` gives retail's minimum.
- An allocator without a declared copy constructor avoids a conditional move for
  a null text.
- Where a value is stored as another type, put the pun on the store, not on the load.
- An unsigned index with `!=` keeps `cmp count, index`.
- The label of an inlined constructor stops the copying of a loop header.
- Passing the parameter itself to `std::find` puts the element first in its compares.
- `&&` with one inline test of the flags avoids copied blocks; the order of the
  operands of `||` in a type test changes the size.
- Setters that return a reference change the scheduling.
- A callee that returns a value gets its first argument (r0) set last.
- If the last block of a function ended in a jump during the first scheduling pass,
  loads of virtual tables stand before constant arguments. Then one more block
  stood behind the return in the source.
- Testing the end of a loop first in its body fixes the operand order of an
  iterator compare.
- `extern const T table[]` without a bound does not count as read-only, so later
  stores keep their order against its loads. Declare the real size.
- Explicit instances of further string members stop the clones that IPA-CP makes.
- An iterator constructor of the tree that takes the typed node fixes the loop of
  `lower_bound`.
- `intrusive_ptr_add_ref(const ReferenceCounter *)` folds the offset of 4.
- Use real list iterators, not node pointers.
- `string::find` with count 0 returns the position unchecked.
- A faithful `vector` has `__normal_iterator`, `begin() + n` and real destroy
  loops.
- `SColor` has 8-bit bit fields.
- `gameswf::String` is a union with a signed char length, and its class name is
  `StringI`. `ASObject::setMember` returns `bool`.
- `ASValue` has a payload of `char[8]` that is filled with `memcpy`; this fixes
  its stack slots.
- `used` on both the constructor of the sound `Handle` and on `play` fixes the
  registers of sound calls.
- `Point center(0, y); center.x = ...;` gives `asr` for one coordinate and `ubfx`
  for the other.
- `strcmp(s, "") != 0` gives `ldrb` where `*s` gives `ldrsb`.
- Streams need the real inheritance of istream, ostream and iostream; that
  replaced `-fno-tree-pre`.
- `vector3df(node->getAbsolutePosition())` gives retail's copy order.

### Found while matching CoverObject::Load, LevelObject::updateParticles and nextWeaponIndex

- **Rotation matrix from a quaternion.** When two words differ in the matrix products, use the `RotationMatrix`
  form of `src/game/combat/WeaponShootBullets.cpp`: copy the members to named locals `x1, y1, z1, w1` first, then
  `x2 = x1 + x1` and so on, and build every product from locals only. Bind the source as
  `const quaternion &rotation = GetRotation()`, without a copy. `CoverObject::Load` needed both.
- **Smart pointer operator and spill slots.** An explicit instance of `intrusive_ptr<T>::operator->` changes the
  predicted probability of its check (72% to about 51% in `LevelObject::updateParticles`), and with it the order
  of the spill slots.
- **Search loops.** A flag such as `isUsable` that is set in the branches, with one `index = i` after them, gives
  retail's single store in `WeaponManager::nextWeaponIndex`.

### Found while working on World::UpdateStreaming (not matching yet)

- **Jump threading limit.** `--param max-jump-thread-duplication-stmts=2` keeps a bool test that has two statements
  before it, but still threads a bare test. Use it only as a diagnosis or as a fitted flag with a comment.
- **`used` on a small callee** raises its growth and so delays its expansion.
- **Explicit instance of `_M_insert_aux` under `-fPIC`:** it was never expanded here; a second caller allowed it.

### Swapped operands of one compare or product

GCC 4.4.3 orders the operands of a commutative operation or an equality compare by the numbers of their SSA names.
When only such a pair differs and the real library headers give the same pair, the containers are not the cause; look
for what numbers the names in the function itself. Forms that changed the numbers in `SpawnMgr::UpdateSpawnCenters`
(see its comment in `src/game/world/SpawnMgrCenters.cpp`): a getter that returns a plain pointer instead of a smart
pointer by value, one computation moved into an inline helper, and a parameter taken by value instead of by reference.

- Under `-fPIC`, a global function that is not inline stays a call even when it is defined in the same file, and GCC
  does not treat it as `const`.

### Found while working on SpawnMgr (w08, round 9)

- **`&&` chain or nested tests.** An `&&` chain can create a block that joins its results. Later threading lowers the
  frequency of the body but not that of a call inside it, so the call stays in line. Nested tests move the call
  behind the function.
- **Factor order of `fmuls`.** A vector taken by value and a factor computed in an inline helper set the operand order.
- **`used` and early inlining.** `used` does not stop early inlining of a helper that is smaller than a call.
- **`std::find`.** A named result gives separate stepped pointers; seen with the fitted `-fno-early-inlining`.

### Found while matching TrackingLogEntry::load

- **Define `_S_empty_rep_storage` as template data.** When it is only declared, value range propagation assumes that
  its address is not null and threads jumps differently.
- **`char_traits` functions** written with `__builtin_memcpy`, `__builtin_memmove`, `__builtin_memset` and
  `__builtin_strlen` change the size estimates of the inliner.
- **Second caller.** An explicit instance of a library function that retail also has, such as
  `operator=(const char *)`, can be the second caller that keeps `assign` a call.
- **Deleting an object.** `x->~T(); operator delete(x);` and `delete x;` give a different block order: the null test of
  the delete expression is folded late, but still counts for the block frequencies.
- **gameswf `WeakProxy`:** the null test in its `operator delete`, together with the full `smart_ptr` assignment,
  decides which release blocks GCC moves out of line (`NativeGetAchiev`).

### Seen in WorldPart::LoadGraphicalMap only (not matching yet, so not proved)

- `noreturn` on `__throw_logic_error` restores the second `_S_create(0, 0)`.
- `count != 1` as the first test in `_M_copy` keeps the memcpy in line.
- `__normal_iterator` with `end()` in the loop test leaves the loop header uncopied.
- `delete p` instead of an explicit destructor call moves the cold blocks closer to retail.

### From ScriptManager, FPSCamera, Boat and the path search

- A named bool together with a `switch` changes the register allocation (`ScriptManager::rewindToCineStart`).
- Storing through a `void **` keeps the offset of the member as a separate addition (`loadScriptFile`, size only).
- Stack slots of equal size follow the order of the declarations.
- Of several equal stores, the last one in the source is emitted first.
- `insert(begin(), x)` and `push_back(x)` on an empty container do not give the same code.
- Comparing bit-fields through references keeps GCC from merging the comparisons.
- An explicit instance of `operator-()` of the vector class also fixed the wheel-contact registers in
  `Boat::UpdatePhysic` (not matching yet).
- Trial labels a callee without a symbol as the nearest symbol plus an offset, for example `__aeabi_uwrite8+0x610`.
  That is a name for the address, not a wrong call.

### Found while matching Player::updateHUD

- **Named bool over the first tests** of a condition gives the last branch 50 percent instead of 29.
- **Early return in a helper that is expanded late** combines two predictors: 29 percent becomes 21, and the body
  behind the return gets 39.
- **Cold blocks of equal frequency** change places through unrelated edits. Fix the other sections first.

### Found while matching Vehicle::Load

- A second real user of an iterator helper delays the expansion of the helper; an explicit instance of the helper
  itself leaves it a call. `used` can also push an expansion past the inlining budget.
- **Block reordering (bbro):** blocks whose predecessor ends a trace are placed first, the rest by frequency.
- **Operand order of an integer loop bound** follows the SSA versions. An `int` index that is cast to unsigned gets its
  compared name in the induction variable pass, which takes the name released last; see the comment of
  `src/game/vehicles/ExplosiveCarLoad.cpp` for what sets the numbers there.

### Explicit instance of a library member that retail shares (w16: initGrid, destroyVehicleSoundPacks)

If the retail library holds a shared copy of a library member that the function uses, instantiate it explicitly, for
example `template void String::_Rep::_M_dispose(...)` or `template vector<Cell>::size_type vector<Cell>::size() const`.
GCC then expands the member late, which changes the SSA numbers and with them the operand order of compares and the
registers. Try this before `-fno-early-inlining`: `destroyVehicleSoundPacks` no longer needs that flag. Use only members
that retail really has, and only the ones needed; further instances can undo the match.

### Branch probability of a block that starts with a call (w04: GSMain::update, not matching yet)

GCC's call heuristic (29 percent) reads only the first block of the branch. Something that splits that block before the
first call and is folded away after the profile pass gives the branch 50 percent. Known natural forms: the null test of
a delete expression, and a test of a pointer or reference that later passes prove to be valid. A marker test without
such a meaning is only a diagnosis and never goes into a draft.

If a load is not replaced by partial redundancy elimination, check whether its edges have a frequency below 10.

### From Character, SpawnZone and ContactListener

- **Body of a library function that stays a call.** Give it its real body: as a second caller it delays the expansion of
  its helpers. `__insertion_sort` did this for the compare in `SpawnZone::Spawn`.
- Reading a member through the base class (`metatype` through `LevelObject`) repeats the loads.
- A predicate marked `used` is expanded after the branch estimates. Group only tests that belong together, for example
  entering or exiting a vehicle. A `used` wrapper around a `getInstance()` call makes its arm the unlikely one.
- An accessor call inside a condition can move its test out of line.
- **Seen, not proved by a match:** `if`/`else` on a flag instead of two separate tests lets GCC thread the next null
  test before partial redundancy elimination (`ProcessBeginContact`).

### Finding the inlining limit of a unit (w11: MaterialMesh::operator=)

- When some calls of one helper are expanded and others are not, the unit's budget ran out between them.
  `-fdump-ipa-inline-details` shows the running size: set `large-unit-insns` between the last expanded and the first
  called function, and mark the value as fitted.
- The function at 0x4a1844 is GCC's own `find.clone.0`. It appears when every use is written `name.find()` and no
  explicit instance exists.

### Block frequencies (w06: GS3DStuff::draw, not matching yet)

- Frequencies are scaled to the hottest loop. In a function with a hot loop nest the entry rounds to about 1, and that
  rounding then decides the order of the sections.
- A loop below frequency 10 keeps its test at the bottom, and its header is not copied.
- A call inside `&&` or `||` goes through a temporary, which gives branches of 50 percent.
- A getter by value followed by `+=` gives a copy and then an addition in place.

### From SaveGame

- Reload registers rotate in source order, so they reveal the order of the cases in a `switch`.
- An explicit instance of `GameString::operator=` corrects the tests for the empty string in destructors.
- **Why blocks stand where they stand.** The log of `-fdump-rtl-bbro-details` has everything to replay the heap of the
  block reordering pass outside GCC. With the replay a guess about a frequency can be tested without a compile.

### String layers (w05)

- `GameAllocator` has no copy constructor and no destructor of its own; either one blocks the threading of the
  allocation of an empty string.
- Write the `_S_construct` layers as member templates, and define the larger members of the string outside the class.
- Explicit instances of `_M_copy` and `_M_dispose` correct the block order around string releases.
- The constructor from text has no branch hint: `text ? text + strlen(text) : text + npos`.

### Exchanged registers in string code (w13: PhysicTweaks constructor)

- Declare `extern template class basic_string<char, ...>;` after a partial `std::string`, and write `compare()` in the
  order of the library. GCC then keeps no copies of the string's members of its own, expands them in another order, and
  the registers of the two sizes in `compare()` agree. Worth a try on every draft with a partial `std::string`.
- Types that contain a union never share stack slots between inlined calls.

### Predictors that decide cold blocks (w08, round 11)

- `continue` switches off the loop-exit prediction for its block: 50 percent instead of 4.5.
- Testing a pointer again starts the other side without a call: 29 percent instead of 50.
- A helper that is called once is expanded early; a kept copy (`used`) that is larger than a call is expanded late.
- The block reordering pass copies a return of one instruction behind a trace when it is the likeliest eligible
  successor.
- **An inline predicate inside `&&`** gives both tests 50 percent. In `GSMain::update` the condition
  `menu->isMusicAllowed && isFirstUpdate()` is the natural form that the marker test had stood for (see the section on
  blocks that start with a call).

### From Weapon::reloadProjectile and DayTime

- One condition around the body, instead of an early return, keeps the rest of the function hot, so that small
  destructors are expanded (`Weapon::reloadProjectile`).
- The order of the registers can follow the size of the gcse hash table (instruction count / 4 | 1). When the dumps
  show another table size than retail's order needs, look for expressions that add or remove instructions before gcse.

### From the vehicle functions (w03, round 12)

- IRA takes the colourable registers from its stack by weighted uses. One more or one less use of a value inside a hot
  block can exchange two registers.
- An early return in a helper that is expanded late gives 39 percent and can correct the order of the cold blocks.
- Partial redundancy elimination can place a constant 0 at the first merge where retail does not
  (`persistCollision`, cause not found yet).

### From LightZoneInfo (w01, round 10, not matching yet)

- An explicit instance of `_M_dispose` or `_M_grab` keeps the last call of it from being expanded for free.
- `vector::operator=` uses two instances of `__copy_m` (for `const T *` and `T *`); the second loop then gets a lower
  frequency.

### From GS3DStuff (w06, round 10)

- An explicit instance of `String::operator+=(const char *)` or `append(const char *)` can replace `used` on the string
  helpers (`PrintNodeProperties`).
- **Seen, not proved by a match:** small predicates with early returns change which block GCC continues with; debug
  sections as inline functions with an early return correct the order of the sections; inline vector operators with
  explicit instances leave retail's number of operator calls.

### Seen in WorldPart (w09, round 13), not proved by a match

- `ptr.get()->f()` instead of `ptr->f()` leaves out the assertion of the smart pointer, which changes the frequencies of
  an early return and the size.
- Two separate early returns give the return its own epilogue in line; one joined test does not.

### Telling a frequency problem from a structural one (w04, GSMain::update)

GCC leaves a call out of line when its block is estimated as unlikely (below 0.10 of the function). Raising
`--param hot-bb-frequency-fraction` moves that limit. If most sections become exact with it, the source is right and only
one estimated frequency is wrong. Work on the other sections with the parameter set, and look for the natural form last.
If no natural form is found, the parameter may stay as a fitted flag with a comment, as in
`src/game/world/SpawnZoneSpawnAll.cpp`.

### From FindMarkers and playCinematic (w07, round 9, not matching yet)

- A second caller of `intrusive_ptr::operator=` delays its expansion, and the releases in it are then expanded as in
  retail. The second caller must be a real neighbour or an explicit instance, not a stand-in.
- `used` on `DayTime::Get()` gave `playCinematic` retail's size; it stands for the real callers `cleanCinematic` and
  `cleanCinematicNode`.

### From MenuMgr and TestRay (w11, round 13, not matching yet)

- An unsigned index and an unsigned count that are both cast to `int` in the compare swap its operands. This corrected
  the compare in `RemoveUnusedTexture`; try it where a loop bound is swapped.
- When two values cost the same to spill, the rounding of the block frequencies decides which one is spilled.
- Variables declared before a loop do not share stack slots with variables of inner scopes.
- `-fno-trapping-math` enables the prediction "greater than zero" for floats. Use it only as a diagnosis.

### From StringManager and SaveGame (w14, round 9)

- Explicit instances of the shared string constructor, `compare` and `operator=` together delay the expansion of
  `char_traits::length`, which corrects the order of the compare (`StringManager::loadPackSheet`).
- Small loops with a constant count are unrolled before the induction variable pass and change the recycled SSA
  numbers.
- The last expanded `push_back` keeps an unscaled frequency, so its calls of `size()` stay out of line.

### From DestructibleInfo and Moto (w01, round 11)

- **Keeping a test from being threaded.** A signed member that is passed as unsigned adds a conversion statement before
  the next test, which then stays below the jump threading limit. In `DestructibleInfo::update` (not matching yet) this
  replaces `-fno-tree-dominator-opts`. Try it wherever a file still needs that flag.
- **The unnamed helper at 0x51ce48** is probably GCC's own clone of `b2Body::SetAwake(bool)` for the constant `true`.
  Writing the real body of `SetAwake` in the draft makes GCC produce that clone.

### From Player::canDetect and SpawnMetatype::Grab (w08, round 12)

- A named bool for a nested predicate gives its outer test 29%, and the `return true` behind it more than 50%.
- Two `return false` tests joined with `||` raise the frequency of the next block. It then becomes a trace of its own,
  which stops an extra copy of the block.
- `std::max(1, x)`, with the constant first, gives the order of the compare in `Grab` (not matching yet).
- A draft may include the local library headers to find a cause, with a note that says so. A file in `src/game` may not.

### From PostEffects and MenuMgr (w11, round 14)

- **`extern template` on `operator->` changes the order of cold blocks.** List only the instances that other functions
  of the file really use. Dropping the one for `IRenderTarget` matched the BloomHD file and made `-fno-tree-fre`
  unnecessary.
- **Each level of early inlining reverses the numbering of temporaries.** Moving statements into a member function
  corrected two exchanged stack slots in `MenuMgr::RemoveUnusedTexture`.

### From SwitchSelector and the path functions (w13, round 14, not proved by a match yet)

- A conditional expression in place of `std::min()` on floats turned the operands of six unrelated string compares.
- `ASValue argument[1] = {...}` gives retail's order of the stores of type and flags.
- `std::distance()`, two layers of `uninitialized_copy` and an explicit instance of the iterators' `operator-()` turn
  the end compare in a range insert.

### From SaveGame and the shops (w14, round 10)

- **Ties in the inliner's heap depend on the other functions of the file.** `CustomShop::LoadStock` matches only beside
  `CarRentalShop::LoadStock`. Classes that are adjacent in retail suggest one source file; try the real neighbour first.
- **Repeating an expression instead of copying a local** changes which SSA names are freed, and with them the operand
  order of later compares (`padded = getPosition() - start` in `SaveGame::SampleAndSave`).
- Reload registers alternate in the order of the cases, and the last of several identical cases keeps its own copy.

### From Radio and AllInOneInfo (w03, round 13, not proved by a match yet)

- A single `continue` merges with the cleanup call behind it and gives 29% instead of 50%. Without `continue`, a path
  that returns from inside a loop counts as a loop exit (97%).
- `a && call()` can become a bool whose 50% raises the frequency of blocks that are inlined later.
- The call estimate ignores calls without side effects, such as `strlen`.

### From Boat and the path zones (w10, round 10)

- Flags tested in one inline member (`isFireSilent()` in `Boat::_handleDestruction`) fix the order of assertion blocks.
- A helper that is still a call when GCC estimates the branches makes the path into it unlikely.
- `b2Vec2::operator*=` with its argument by value, and vectors that are declared first and assigned later, correct the
  operand order of float code (`Boat::UpdatePhysic`, not matching yet).
- The real body of `b2Body::SetAwake(bool)` does produce the clone at 0x51ce48 in the boat file as well.

### From GSMain::update (w04, round 13, matched) and WantedLevelManager (w12, round 13)

- **Cold blocks follow their estimated frequency**, so a distant misplaced block can come from an unrelated condition.
  In `GSMain::update` the estimate of the update message put the blocks of two events in the wrong order.
- A local bool for the first conditions of an `&&` raises later estimates without changing the tests.
- With equal probability, GCC joins the longer trace.
- If trial reports "contents differ" for a `.clone`, compare that copy separately.
- Explicit instances of `copy_backward`, the iterators' `operator-` and `push_back` replaced a fitted
  `-fno-tree-copy-prop` (w12).
- Nested bool helpers that are expanded late fixed the block order in `WantedLevelManager::update` (3 words left).

### From DayTime::UpdateInfo (w15, round 7, not matching yet)

- An explicit instance of `intrusive_ptr::operator->` gives its assertion 10.1%; expanded early it gets 6.7%.
  Instantiate only the types whose copy retail shares.
- Writing the full expression in each branch instead of sharing a 64-bit sum saved two stack slots.
- Copying the vectors before Z is cleared fixed the normalisation blocks.
- A pointer to an array member keeps its address in a stack slot.
- SRA takes the numbers of its PHIs from freed SSA names, and that decides operand order.

### From ten matches in Character (w02, round 10)

- A `static` function that is called once is expanded late, even in cold code, where `used` leaves the call.
- `if (!a && !b) return false; return true;` is predicted differently from `return a || b`.
- `return -1` in a helper that is expanded late counts as 4%. Use a bool predicate instead.
- In the block order pass, a block behind the end of a trace precedes the others of its round. Below a frequency of
  2,000 (20%) it falls into round 3.
- Exchanging the arms of an if/else can replace a hint.

### From CameraManager::update and the post-batch step (w16, round 10, both matched)

- A call inside `&&` or `||` creates a join block with 50%. A named bool over direct comparisons changes the block
  frequencies; that fixed the far blocks of `CameraManager::update` and the registers of the post-batch step.
- Stores to members of an array may alias globals in the scheduler; separate members do not.
- Equal blocks of a switch: an edge that is merged is replaced by the last edge.

### From Application, GS3DStuff and the billboards (w05 round 12, w09 round 14; not proved by a match yet)

- GCC expands an inline function early if the file has only one caller. An explicit instance that retail also emits adds
  a second caller and delays the expansion (w05).
- A trailing array declared with one element distorts the estimated loop frequencies. Declare its real length (w05).
- The names of function-local statics in `.dynsym` reveal functions that retail inlined (w05).
- The edges to `_M_dispose` tie in priority, and their order follows the size of the inliner's heap (w05).
- A signed count member compared with an unsigned index gives retail's operand order (w09).
- Reading the old capacity once in `_M_mutate` lets GCC join the two tests of the page size (w09).
- Predicates that are expanded late, with an explicit instance of the camera's `operator->`, give a loop header that is
  not copied (w09).
- Spilled registers are numbered by frequency, so `extern template` and inlining levels do not exchange their slots (w11).

### From the GS3DStuff functions and GPS paths (w06, round 11, not proved by a match yet)

- A counter copied after its first use (`int current = first;`) keeps gcse1 from merging two sums.
- `x += cond ? 1 : 0` gives an addition with a register.
- A named bool that joins both paths of a test lowers the frequency of the block and moves it back.
- Spill slots follow use counts across the whole function, so a later loop can change the first section.

### From Player and SpawnMgr (w08, round 13, not proved by a match yet)

- A real second caller in the same file replaces `used` on a shared getter: `Player::onObjectAttacked`, which already
  matches, does this for `Player::switchContext`.
- A do-while gives a single PHI for the start of a vector, but reloads its end.

### From ScriptManager and the new UI drafts (w07, round 10)

- IRA rounds block frequencies, so two weights can nearly tie (`ScriptManager::loadScriptFile`: 1,720 against 1,680).
- A second caller that delays an expansion must hold few copy constructions; otherwise `operator=` is expanded early.
- Ghidra's "operator delete" behind the release of a `std::string` is `_M_destroy(allocator)`. Its second argument
  explains stack slots that seem to be missing.

### From SaveGame::LoadAndApply and Car (w14, round 11, not proved by a match yet)

- One `Println(ok ? a : b)` is duplicated for each branch and gives the ending of `SaveGame::LoadAndApply`.
- The order of initialised locals can change registers far away, and nested `if` instead of `&&` the block layout.
- The functions that stand before a function in retail can make a fitted explicit instance unnecessary: the copy
  constructors of `PhysicMesh` and `MaterialMesh` replace one of `size()` before `PhysicMgr::load2`.
- Fewer differing lines can mislead. Keep the form whose calls stand in retail's order.

### When no parameter helps (w04, round 14)

If changing one `--param` at a time never brings a function closer, stop tuning limits and look at the structure. When
only `large-function-growth` changes much, the inliner's order is the cause and not a frequency; then add the functions
that stand beside it in retail.

### Spill slots and frequencies (w01, round 12, not proved by a match yet)

- In `DestructibleInfo::Hit` the slot of the lock is last only if its block stays below the frequency of the block with
  the three texts. Measure the two frequencies in the dump before you try forms.
- A diagnostic `__builtin_expect` that is too strong, while 50% is too weak, points to a natural form between them:
  a named bool for a nested predicate (29%), a single `continue` that merges with a cleanup call behind it (29%; without
  such a call, `continue` counts 50% and changes no estimate) or an early return in a helper that is expanded late (39%).

### When only a hint is left (w13, round 15, both functions matched with one hint)

- A loop that leaves with `beq` and returns with `b`: put the exit test behind the decrement,
  `if (__builtin_expect(last == first, true)) break;` (`GPS::_retrievePath`).
- A block whose frequency lies between two estimates: for `!a || !b` hint only `b`, and write it in the `if` itself;
  inside a helper it fails (`InGameTextLayout::Update`).
- Use these only after the natural forms, once per function, with a comment that calls the hint a stand-in.

### The Character unit as one file (w04, round 15, scratch only)

- The 362 functions of retail's Character unit compile as one file, and 300 of them match in it. The two constructors of
  `CharacterTab` get no closer yet (20 and 22 of 40 inlining places are wrong; chance gives about 19).
- Retail's constructors expand `WeaponManager::getInstance()` once and call it once, so its body was inline in that unit.
  With inline bodies GCC expands 16 calls of `reserve`, as in retail; with declarations only, 17.
- In the way of a merged file in `src/game`: `CharacterTab.h` redefines about 25 types, there are two partial strings
  and three partial vectors, 14 sources have type sets of their own, and some files have macros or fitted flags.

### From ASprite and DayTime (w15, round 8)

- Buffer flags: `const unsigned char changed`, then `flags |= changed | 2` or `flags |= changed` in each case. This matches
  `ASprite::Renderer::AppendQuad`, together with its neighbours or with `extern template` of two `operator->`.
- Declaring `flat_direction` before `flat_view`, and normalising in the initialiser, fixes the operands of products.
- An explicit instance of `~intrusive_ptr<T>` changes the order of the release blocks. With it and three instances of
  `operator->`, `SunMoonSetup` needs no hint and no special flag any more (not matching yet).

### From Camera::LookAt::getPosition and the sky box (w09, round 15)

- Swapped factors: an `operator[]` that returns by value together with an object that is declared first and assigned
  later. Either one alone made it worse.
- A swapped float compare: keep the values as locals of the function itself and read the limit through a getter. A
  `bool pass` keeps the block order.

### From the Flash functions (w11, round 16, not proved by a match yet)

- An implicit conversion of a pointer to a base class at a non-zero offset adds a null test, which keeps the address in
  a register of its own. A `static_cast` to a reference, or a member, does not.
- Declaring a search helper `pure` can replace a fitted `used` mark with the same code.

### Which library functions does retail keep out of line? (w01, round 13)

Weak functions stand in the first compiled file that emits them, so their addresses name that file. Of retail's named
functions 10,737 are weak. `python -m tools.instances ADDRESS [WORD ...]` lists the library functions that the file
around an address keeps out of line; use it before you choose an explicit instance, an `extern template` or a `used`
mark. Presence proves the copy. Absence proves nothing, because the linker drops the copies of later files.

- Nested `if` instead of `&&`, and a pointer as the loop variable, change the inlining costs and keep stores to arrays.

### From GS3DStuff::update and movePointOnPath (w06, round 12, not proved by a match yet)

- A loop's end test as a bool helper in two steps (`bool r = a; if (!r) r = b; return r;`) raises the estimated frequency
  of the loop's body and can reverse a spill choice.
- To prove that the size of the gcse table is wrong, add one or two instructions anywhere. If only that block then
  changes, the number of instructions is the cause, and an expression elsewhere has a longer form in retail.

### Constant arguments make clones (w04, round 16, from the merged scratch unit)

- Three unnamed functions of retail are copies that GCC made itself for constant arguments: 0x598e70 is
  `quaternion(0, 0, angle)`, 0x598f68 is `CMatrix4(other, EM4CONST_COPY)` and 0x598f88 is `intrusive_ptr(p, true)`.
  Writing the real constructors with their default arguments makes GCC produce all three with retail's sizes. So write
  the real function in place of an invented helper for such an address.
- **Retail's addresses follow the order of the source.** In each unit the functions of `std` and `boost` that are kept out
  of line stand behind the last game function, without exception in 14 of the 16 units that have any, while the game's own inline members
  stand among or before the game functions. GCC's default setting mixes them. This points to `-fno-toplevel-reorder`
  (or `-fno-unit-at-a-time`, which includes it). For a file with one function it should make little difference; in a
  merged file it decides the numbers of labels and literals. Evidence (round 17 of w04 and a test of all drafts): with the
  flag the merged Character file has 360 of 360 functions in retail's order, the constructor C2 of BulletTraceManager
  matches, and none of the 437 functions in the drafts gets lost. So treat it as a flag of retail: it may be added to a
  draft of several functions or of a constructor pair, with a short comment.
- `-fno-early-inlining` for a whole unit is refuted: the merged Character file falls from 307 to 254 matches.
- A local clone that takes a float in `r1` and not in `s0` points to `-fno-unit-at-a-time`, which includes the flag above.
  w04 found nine such functions in retail and none with `s0` (round 18). With the flag the three clones of the Character
  file come out byte for byte. Use this flag for a rebuilt file.
- Counter-test: `-fno-unit-at-a-time` added to every matching file of `src/game` keeps 10,094 of 10,101 checked functions.
  The seven that differ are in CStreamTextureConstructor (2), CStreamTextureHighRes, ParrotLoad, GetRotationFromTri,
  StructsPerfProfileCopy and CharacterSFXManagerGetRandom. They probably lack neighbours or still have a wrong form.
- The inliner prices a clone at the size of the original function, not at its own.

### From NPC::Update (w07, round 11)

- Five tests joined by `&&`: putting the first three into a static predicate placed a clamp block as in retail. An early
  `if (!isActor())` in front of the rest placed the tail.
- Not proved by a match yet: `if (a && b && c) return false; return true;` with negated tests moves a cold `push_back`.
- Two missing words of stack can be spills and not objects. Look for values that retail keeps over a call.
- When two loads of `end()` become one before the loop header is copied, GCC no longer replaces them by the iterator.

### From SunMoonSetup (w15, round 9)

- `used` on a small helper around `operator->` expands that check late, and that replaced a `__builtin_expect`. It stands
  for a second caller in retail's file and needs a comment that says so.
- An explicit destructor call followed by `operator delete` avoids the null test of a delete expression.
- An explicit instance of `vector3d::normalize()` changes the estimates of the blocks behind it.

### From the Vehicle functions (w03, round 14)

- A bool that is set in steps, or a chain of negated if and else, in place of `&&` changes the order of the blocks and
  keeps a test that retail makes twice (Vehicle::UpdateCarSounds).
- A range helper that is expanded late keeps its own inner frequencies.
- Giving a member or a count a local name turns a swapped compare round.

### From StoryManager::gameReset and DP_Bike (w14, round 12)

- The block order of a switch also depends on a case without code. Try another key for it (DP_Bike: 12 in place of 5).
- A predicate with a separate `return true` and `return false`, together with a late getInstance(), corrected the spills
  of gameReset.
- Stack slots follow the estimated frequency of the values in them.
- `operator*` as a copy followed by `*=` orders the loads of floats (Car::step, not proved by a match yet).

### From Update2Debugs::onSetValue (w05, round 13)

- Exchanged registers of two long-lived values can follow the frequencies of the blocks that use them. To find the test
  that matters, put a hint on each test in turn. Then look for the natural form with that frequency; a labelled hint is
  the last resort.
- `a ? b() : false` can match where `a && b()` does not.
- An explicit instance of ~basic_string adds one call of _M_dispose to the inliner's queue.
- Reversed operands of `fmacs`: accumulate the position in one vector (`v.X = v.X * a * b; v.X += c * b;`). From w13,
  round 16, not proved by a match yet.

### From ContactListener::PreSolve (w09, round 16)

- Stack slots and products: write the constructor call of a vector in place and not through a helper.
- The order of the last product follows the order of two declarations (`velocity` before `position`).
- A duplicated `mov` went away when a test was written in place.
- The order of declarations cannot break a tie between a pointer and a string that the optimiser takes apart later: their
  register numbers lie far apart. Then the summed frequencies themselves must differ.
- An early return in `_M_check_len()` or `push_back()` changes the operand order in later copies, and a byte size computed
  before the test of `_M_allocate()` gives retail's order there. From w15, round 10, not proved by a match yet.

### From SpawnMgr and Mission::update (w08, round 14, not proved by a match yet)

- `noinline` stops GCC 4.4 from making a clone for constant arguments. So an unnamed helper of retail can be such a clone,
  which stays a call because the growth limit of the whole file is used up.
- A null test inside `isKindOf()` corrects the weights of the branches behind it.
- A flag for the failure in place of a `goto` halves the estimate of the next test.
- A predicate that returns its last condition does not trigger GCC's call heuristic.

### Rebuild a small file of retail (strategy since round 17 of w04)

Several open functions depend only on their neighbours in retail's file. docs/UNITS.md lists the files. For a small one,
write all its functions once, in the order of the addresses, with one set of class views, and compile with
`-fno-toplevel-reorder`. The real neighbours then replace `used` marks, `extern template` lines and fitted flags.

### From the PhysicAttributes functions (w10, round 11)

- Two tests for "nothing to do", joined in one named bool, gave SegmentsIntersect its frequencies.
- With `-fno-early-inlining` the operators of an iterator are still calls when GCC estimates the branches. Such a call
  behind a guard lowers it from 90 to 78 percent; reach the node directly to avoid that.
- Not proved by a match yet: GCC's tree pass moves `&ref.member` out of a loop because it counts as a memory access. A sum
  made with a pointer to member stays for the later pass.

### From w16, round 11 (not proved by a match yet)

- Equal cases of a switch with separate bodies are merged late. The merged block has the sum of the frequencies, and that
  moves it forward.
- Early returns joined into one condition raise the frequency of the code behind them.
- Blocks with equal frequency leave GCC's Fibonacci heap in an order that can be computed. `build/shared/fib.py` (local,
  not in the repository) replays it from the dump of the block reordering pass.
- Two separate `return object->flag()` statements keep `ubfx` and `cmp`.
- A colour as a union of bytes and a word loads white again for each call.
- A `map::operator[]` that calls the members lower_bound() and insert() corrects the operand order.
- One level of inlining reverses the order of temporary vectors, and a second level turns them back. Named locals still
  come first (w09, round 17).

### From the GS3DStuff functions (w06, round 13, not proved by a match yet)

- A weak copy that stands only in a later file of retail proves that the earlier file emitted none. Without such a later
  copy, absence still proves nothing. An instance that is proved absent can still be a useful stand-in for a neighbour.
- `operator+` as a copy followed by `+=` gives the order X, Y, Z.
- Stack slots follow the order of the declarations; the body of an expanded function numbers its named locals first.

### From World::UpdateStreaming (w01, round 14, not proved by a match yet)

- Nested `if` in place of `&&` or of a bool helper moved an estimate from 50 to 24 percent.
- A null test on a pointer member in place of one on an integer gives 7 percent when a call follows.
- `-fdump-rtl-bbro-details` lists the traces of the block order. Compare their order with retail.

### From UpdateStreamTexture (w11, round 17, not proved by a match yet)

- A late-expanded member with a lock object and two early returns raises its block from 29 to 51 percent.
- A test for the end of a loop as a predicate with an early return changes the priorities of the registers.
- GCC divides its 9 percent for leaving a loop by the number of exits, and the throws count as exits.

### From Vehicle::_handleDestruction (w03, round 15)

- `fcmps` in retail against our `fcmpes`: GCC had put a block for a repeated load behind the comparison. A separate outer
  `if` around the other tests gives that load a block of its own at the join.
- GCC expands a call that it estimates as rare only if the code does not grow.

### From triBoxOverlap and NPC::updateState (w07, round 12, not proved by a match yet)

- A plain `if (a < b)` in an inline helper corrects both the block order and the registers of pairs of minimum and maximum.
- A getter that retail expands only at its first use: natural body, and a small budget for the growth of the file.
- A replay of the block reordering heap shows which cold block is one too many (see `build/shared/fib.py`).

### Merging a slice of a large file does not help (w10, round 12)

PhysicAttributes is 46 functions out of a file with more than 2,000. Merged in retail's order, without stand-ins and with
`-fno-unit-at-a-time`, none of its 12 open functions matched, and most of them moved further away from retail's size. The
budget for expanding calls belongs to the whole file. So rebuild complete files (docs/UNITS.md), not classes out of a
large one. In the same test `-fno-tree-vrp` broke a function that matches, so it is probably no flag of retail.

### A complete file works (Mission.cpp, w08, round 15)

Mission.cpp is unit 13 with 40 functions. Rebuilt completely, in retail's order and with `-fno-toplevel-reorder`, 44 of 45
checked functions match without any stand-in: no `used`, no `extern template`, no fitted limit. The one that stays open
(Mission::update, 11 words) has the same difference as alone, so its own text is wrong and not its neighbours.

In a merged SpawnMgr, which is a slice of unit 5, all five clones that retail has arise by themselves when the growth limit
is 15 to 22 percent. With the default limits only one does.

### WorldPart merged (w09, round 18)

- Five functions of WorldPart are a slice of a large file, and merged without stand-ins all four open ones moved away from
  retail. With the original headers, 18 library instances and one growth limit, nine library functions get retail's size
  together, so retail's file had probably reached the growth limit. Neighbours of one class cannot imitate that.
- Instances of `copy()` and `copy_backward()` correct what instances of `__copy_move_a2` and `__copy_move_backward_a2`
  spoil under `-fno-unit-at-a-time`.

### From GPS::_createGeometry and SwitchSelector (w13, round 17, not proved by a match yet)

- The order of the explicit instances in a file also changes what the inliner chooses. Two explicit instances of
  push_back() together gave retail's choice of the calls that stay.
- GCC does not copy the test of a loop to its front when the test computes the limit and nothing follows the body. Give the
  limit a name. The reverse helps where retail has no such copy.

### From Character::moveTo and setRandomDestination (w02, round 11)

- Nested ifs in place of `&&` before a call of getInstance() move cold blocks out of line.
- `(A && x) || (!A && y)` in place of `?:` changes the order of the registers.
- `doorCount > 0 && doors[0].user` in place of getDriver() moves the block for a vehicle without a driver.
- Lists: fresh calls of begin() and end() keep a test that GCC would otherwise thread away. push_back() written as
  `insert(end(), x)` keeps the result of a search in a scratch register.
- The order of the two arms decides stack slots, and the order in which two bools are declared decides registers.

### From ObjectFindRandom::update (w01, round 15, not accepted as a match)

- A second caller delays the expansion of a vector's growth until GCC has estimated the branches. The call of
  `__throw_length_error` then does not count as an exit of the loop around it, and the estimated number of passes halves.
  A commented `used` on the member has the same effect as the second caller; with it, an early return in push_back()
  matters for the copies of the pointers.
- The DestructibleInfo class merged on its own, a slice of a large file, brought no open function either.

### -finline-limit=300 is a flag of the NDK (w16, round 12)

The ARM release flags of the NDK (`toolchains/arm-linux-androideabi-4.4.3/setup.mk`, line 52 on) contain
`-finline-limit=300`, and retail was built with the NDK. In the merged file of GameObjectManager (unit 16) it raises the
matches from 70 to 87 without any fitted parameter, and 89 of 96 named functions match in the end. The likely flags of
retail are therefore: `-O3 -fno-strict-aliasing -fsigned-char -fstack-protector -finline-limit=300 -fno-unit-at-a-time`.
Use them for every rebuilt file, and try them before any fitted `--param` or `-fno-early-inlining`.

- `copy_backward` of simple elements is a `memmove` in the library, where `LibraryContainers.h` has a loop. Together with
  a reference to the element of the vector this matched spawnNPC.
- A library helper with a second user is expanded late. One explicit instance can stand for that user.

### Stack slots that depend on string addresses (w05, round 14)

GCC's first gcse pass orders the addresses of strings by a hash of the `.LC` name and the number of the position label,
with a period of about 85 labels. In the constructors of BulletTraceManager three spilled addresses follow that order. With
`-fno-toplevel-reorder` the functions in front decide the numbers, so real matching functions of the same unit in retail's
order made both constructors match (src/game/combat/BulletTraceManagerConstructor.cpp).

- An upcast to a virtual base adds a null test; calling a member of the base does not.

### -finline-limit=300, second look (orchestrator; w03, round 16)

- Alone, the drafts do not tell: of 429 draft functions none is gained and none lost with the flag, with or without
  `-fno-unit-at-a-time`. The fitted limits of single-function drafts still matter there: without them 3 are gained and 3 lost.
  The evidence for the flag is the merged files (unit 16: 70 to 87; TrackingLog: 40 to 42 of 44 without stand-ins).
- TrackingLog::AddEntry matches in front of LoadLog, because `vector::insert(position, count, value)` is then a function of its
  own and its inner calls are expanded first. AddEntry is their only caller left, so they are expanded there too.
- In the Vehicle unit the flag gives 195 of 244; the best fitted growth limit gives 216 and rises as missing code is added.
- Padding written as a `char` array turns on the stack protector for a function; use `int` or separate members.

### extern template as the shared copy of a library member (w01, round 16)

- `extern template void Vector<T>::push_back(T);` tells GCC that the function has a copy elsewhere. GCC then expands it only
  after the branches of the caller are estimated, as with a second caller, and emits no copy. ObjectFindRandom::update matched
  this way, where `used` (916 bytes) did not. Comment it as a stand-in, and name retail's shared copy.
- GCC expects a pointer not to be null but has another estimate for an `int`. The result type of a virtual function can
  therefore decide registers and stack slots: DestructibleInfo::Hit matched with a pointer. In DestructibleInfo::update and
  BackupGeometry the same change of the type changes nothing.
- GCC does not expand a function that would grow the code where the call's frequency is below 0.1.

### Whole units of DayTime and ASprite (w15, round 11)

- Built as whole units in retail's order, 35 of 39 functions of DayTime.cpp and 50 of 54 of ASprite.cpp matched, almost without
  stand-ins. Each loses some functions that match in files of their own, so the separate files stay.
- A nested `if` around the body in place of an early return fixed the registers of DayTime::UpdateSkyEntity.
- A release function with a single caller is expanded early into its destructor, which is then expanded late; that decides the
  order of the cold blocks. Separate releases for const and non-const CVertexStreams fixed ASprite::Renderer's constructors.
- The release of ITexture is a member `drop()`; its add_ref is the one of the base class.

### PhysicAttributes (w10, round 13)

- Compare the shape first: count the instructions that differ when registers are ignored. At zero only allocation is left.
- A local result vector filled field by field, in place of its constructor, gets higher SSA numbers.
- `for (bool inner = node->isInner; inner; inner = node->isInner)` gives retail's `tst` and a zero index of its own.
- A helper with several returns that sets a local flag moves the cold block to retail's place.
- With `-fno-unit-at-a-time` a `new` expression in an earlier function changes the alias analysis of the later ones.

### MenuMgr unit and contacts (w04, round 19; w09, round 19)

- The merged MenuMgr unit matches 223 of 245 functions. The merged Character unit has 305 of 363 with the NDK's inline limit,
  and the constructors of CharacterTab stay at chance.
- A wrong return type exchanges register moves around a call: MenuFlash::Load matched once RenderFX::load returned nothing.
- Explicit padding members keep copies of an object on the stack. A `char[8]` member moves the object beside the stack guard.
- `extern template` does not change the release of a string inside map::operator[].
- Inline conversions that return a pointer or 0 change the estimated frequencies and with them the order of the blocks; so do
  two separate `if`s on a type in place of `else if`, and a bool getter with two returns.

### Car, PhysicMgr and SaveGame (w14, round 13)

- Replaying GCC's block reordering from the RTL dump names the branch whose probability is wrong, before any variant is compiled.
- An accessor by value (`getVelocity().getLength()`) keeps the estimate of a call (29 %); an expanded copy constructor in front
  of the call loses it (50 %). Test the negative case first where retail's estimate needs it.
- Equal instructions can hide different branch targets: compare those too.
- Two opposite register copies around a loop point to a tie in the coalescing of PHI nodes, apparently decided by SSA versions.

### SpawnMgr (w08, round 16)

- SpawnMgr::CheckDelayed matches in `src/game/world/SpawnMgrCheckDelayed.cpp`, and so does
  SpawnMetatype::Grab. What its text needed:
  - `iterator it; for (it = begin(); ...)` in place of an initialised iterator changes the partial redundancy pass and with it
    the registers of the whole function.
  - Two nested `if`s in place of `&&` move the cold block.
- A struct with a constructor is copied without its tail padding.
- If every caller passes the same constant, GCC clones the callee; a second value, such as another element size, prevents that.

### Streaming textures, wanted level, Jetpack (w12, round 14)

- A local bool for `||` that is tested negated makes GCC thread a jump and leave a block behind the return; that changes the
  schedule of the last block. A local bool for `&&` gives an estimate of 50 %.
- A written empty constructor of an allocator leaves a label that splits blocks.
- An explicit instance of `operator->` delays its expansion: 10.1 % in place of 6.7 %.
- `for (count = n(); i < count; ++i, count = n())` corrects exchanged operands of a comparison.
- Jetpack::UpdateSoundsAndParticles stays one word off (operands of a comparison). 135 forms of its last loop, over the order of
  the declarations, the loop header and the body, leave that word (orchestrator); it depends on freed SSA names.

### ScriptManager unit (w07, round 13)

- 119 of 129 functions match with the NDK's inline limit and one `used`, 125 with four stand-ins. No fitted limit is needed.
- A test written out in the loop (`||`) in place of a helper fixed the loop over the finished missions in ScriptManager::update.

### -finline-limit=300 on all accepted sources (orchestrator)

Of 10,116 matching functions in `src/game`, 10,107 still match with the flag added. The nine others come out much smaller,
because one helper is then larger than the limit and stays a call: AnimatorTree::createTree, Weapon::NewAndLoad, Pool::extend,
ChoosePerfProfile (larger), CCustomFileSystem::CreateAndOpenFile, MaterialMesh::operator=, ScriptManager::cleanCinematicNode,
EnvZoneMgr::Remove and ParentMarker::SetRotation. If the flag is right, retail had these helpers as static functions with one
caller, or wrote their text in place. The test does not prove the flag, but it does not speak against it either.

### DestructibleInfo and addLight (w01, round 17)

- `extern template` of `intrusive_ptr::operator->` for CMeshBuffer (retail's copy: 0x3f4c30) and CVertexStreams (0x3f4b54) puts
  the cold reports of a null pointer in retail's order (DestructibleInfo::update from 45 to 20 words).
- The number of `extern template` lines alone can change the code, so test pairs too, and keep only lines with a real copy.

### RescaleForIPhone5 and the growth limit (w04, round 20)

- A caller left outside keeps `_M_dispose` a call inside map::operator[]: GCC does not count the last copy of a function as free
  while another user exists. One commented explicit instance of `~basic_string` stands for the other users.
- GCC stops expanding only after the growth limit has been exceeded. So `inline-unit-growth` can be calculated from
  `-fdump-ipa-inline-details` and need not be searched: find the last expansion that retail shows, and take the limit it reaches.

### Renderer constructors (w15, round 12)

- `used` on a shared release function, together with an explicit instance of the pointer's constructor, replaces a neighbour that
  builds an empty pointer. Look up retail's shared `intrusive_ptr` copies in `config/symbols.tsv` before choosing stand-ins.

### WorldPart and contacts (w09, round 20)

- `__builtin_expect` on a null test stops GCC from joining the paths that are already known not to be null.
- In the block reordering a block gets its bonus only if its predecessor ends a trace.
- `uxth` on the result of a call is a hint that the function returns `unsigned int` and the variable is shorter:
  CreateMaterialRenderer in WorldPart::LoadGraphicalMap.

### boost's conversion of intrusive_ptr (w16, round 13)

- boost's `intrusive_ptr` converts to a member pointer, `px == 0 ? 0 : &intrusive_ptr::px`, and not to `bool`. For `if (!ptr)` GCC
  then has no pointer heuristic, so the frequencies and the order of the blocks change. This matched SceneNodeManager::grab.
  Check drafts with an `operator bool` on an intrusive_ptr and misplaced blocks.

### TrackingLog, LightsManager, GPS geometry (w03, round 17; w13, round 18)

- `operator new` needs its exception specification, `throw(std::bad_alloc)`; a call that may throw otherwise counts four
  instructions more in the inliner. TrackingLog::AddEntry matched with that and with two commented explicit instances.
- LightsManager's retail file was probably one combined source, so that the growth limit was used up: the NDK's flags with
  `inline-unit-growth=0` and a fitted `large-unit-insns=5750` give 12 of 23, LightZoneInfo::addLight among them.
- An unsigned count with a signed index and `i < static_cast<int>(last)` gives `ble` in front of a loop and `bne` at its end.
- A `rect` made of two `vector2d` corners with a copy constructor, the corner copied before getSize(), gives retail's registers
  for the bounds in GPS::_createGeometry. Its loop over the normals starts at 0 and uses `points[i + 1] - points[i]`.

### PhysicAttributes, registers (w10, round 14; not yet proved by a match)

- Difference vectors filled field by field, directly in front of each edge test, give retail's order of the subtractions.
- An address through a pointer to member (`info.*corner`) stays a plain sum and is moved out of the loop later.
- A flag set by one test together with a bool test in two steps can turn round the coalescing of a loop index.

### Trail, createFilter, Car (w14, round 14)

- In a helper that is expanded late, a loop test at the head (`for (;;) { if (i >= n) break; ...`) turns round the operands of the
  compare. This matched Trail::Update.
- `extern template` on the conversion of `intrusive_ptr` to a condition removes the pointer estimate from an early return. This
  matched CustomSceneNodeAnimatorTrackBlender::createFilter.
- Cases that share one block in retail can be several labels of one `case`.
- Replay of GCC's block reordering, for contributors: `build/shared/dump.sh ABS_SRC ABS_DIR -fdump-rtl-all-blocks-details`, then
  `python stc2.py DIR SOURCE_STEM MANGLED_NAME`. Trust it only on `LOG EQUAL`; with a `switch` the last sequence can differ.

### boost's conversion, tested on all drafts (orchestrator)

Put into the 41 drafts that have an intrusive_ptr without it, boost's member pointer conversion alone matches nothing. It is the
right form for a class with misplaced blocks, but it does not replace the other causes.

### addLight (w01, round 18)

- A test that GCC removes later still sets the frequencies of the blocks, and through them the registers. A comparison of two
  sizes avoids the 85/15 estimate that GCC has for the comparison of two pointers. LightZoneInfo::addLight matched with such a
  second capacity test in its copy of the vector's growth; it is a labelled stand-in, the library compares the pointers.

### Character::clean (w02, round 12)

- Late helpers for the calls on singletons, for `operator->` and for the reset of the cover (each with a commented `used`)
  replaced the fitted `-fno-early-inlining` and matched the function.
- Replaying the heap of the block reordering with one start block removed names the block whose frequency is wrong
  (`build/shared/bbro_sim.py`, for contributors).

### GS3DStuff unit (w06, round 14)

- 80 of 112 functions of the merged file match with the likely flags of retail, 88 with a growth limit that is used up
  (`inline-unit-growth=0`, fitted `large-unit-insns`). Retail's unit probably exhausted its limit: cold destructors stay calls.
- GS3DStuff::UpdateWaterShaders matches behind eleven functions of four other files of its unit, with the likely flags of retail and
  no fitted limit (src/game/rendering/GS3DStuffWaterShaders.cpp). As in BulletTraceManager, the order of its spilled literal
  addresses follows the numbers of the literals and labels in the file. With the first literal at .LC46, 189 to 194 labels in front
  match. Count the labels of a C2 constructor too, although retail lacks that copy.

### The unit of the Native functions (w11, round 18)

- The merged file (198 sources, NDK flags, no stand-ins or fitted limits) matches 178 of 211 functions, and retail's eight
  clones arise by themselves. SetPromotion matches there, and still in a file of the first 90 sources.
- `IsNull() { return array() == 0; }` with `!IsNull() && index < Size()` expands every access to an array: GetMinPriceItem matches.
- DynamicCast needs `isKindOf` as an inline loop of its own. Calls in a helper that two functions share are expanded as in retail.

### Exchanged operands far from their cause (w05, round 16)

- For values that live after a loop, the vrp1 pass takes its numbers from the names that copyprop2 freed last, and those stand in
  the last blocks of the function. In CCustomSceneManager::drawAll they were base class casts for the last calls. Moving those
  calls into inline members gave higher numbers and corrected a comparison in the middle; the text of the loop does not matter.
- Crossjumping tries the block directly in front of the join first, so GCC's chain of blocks decides which copy stays. An inline
  helper that returns bool can change that (WantedLevelManager::update).

### Application::Init (w04, round 21)

- An explicit instance of `std::string`'s destructor makes Init exact, but the emitted copy is not retail's: that one, at 0xc6ec74,
  comes from the precompiled library. In RescaleForIPhone5 the instance is harmless, because nothing there calls the copy.
- If GCC folds the test for self-assignment during the expansion, the block frequencies are rescaled (seen in a probe only).

### CheckDelayed and Grab (w08, round 17)

- A struct without a constructor is copied in whole words, with its tail padding. SpawnMetatype::Grab matched once DelayedSpawn
  had none.
- A member that is only declared always stays a call. `extern template` keeps a helper with few callers from being expanded early.
- Loops that vanish later, such as the destruction of elements without a destructor, still scale the block frequencies; a
  constant loop bound changes them.
- Where retail expands a library function in some places and calls it in others, a second copy of it under another name, with a
  comment, gives both forms.

### WorldPart::Remove and LoadGraphicalMap (w09, round 21)

- A second user of the member that contains a call changes the order in which GCC expands; an explicit instance of pop_back()
  corrected the last exchanged comparison in WorldPart::Remove.
- `-fdump-rtl-expand-details` lists the stack slots that objects share. Objects of an inline function get later numbers than those
  of its caller, which apparently decides who shares: moving a loop body into an inline function gave retail's shared slots.

### DayTime::UpdateInfo (w15, round 13)

- GCC scales the block frequencies of a function so that the hottest block has 10,000. A small loop outside every condition takes
  that place and lowers the frequency of the entry (here from 7,842 to 3,333). Checks that are equal in retail then round to equal
  values, which gave the order of 52 words of failed checks and one register. Such a loop is unrolled and leaves no direct trace.

### Forms of tests (w10, round 15; w16, round 14)

- With the success in the `if` and the message in the `else`, no label stands between a test and the use of its value, so GCC does
  not load the value again (ComputeShortestPath).
- `if (a && b && c && d)` split into two nested `if`s changes the block frequencies and with them the block order (RunAStar).
- A multiplication by 36 or 28 in place of shifts suggests that GCC took the block as cold.
- In an inline predicate, `if (a != 0 && b != 0) return false; return true;` can give two jumps to one later block, where
  `a == 0 || b == 0` gives conditional instructions (seen in InGameAppStore::Update, which is still open).

### GPS::_createGeometry and the stream textures (w13, round 19; w12, round 15)

- A dot product written out in place of the call corrects the operands of a fused multiplication. A named const sum that is then
  copied (`const Vector3 sum = before + after; Vector3 miter = sum;`) corrected another place.
- The names that the vrp2 pass makes for asserted values decide the operand order in the end test of a copy loop.
- A hint on an outer condition can move a small cold block out of line, so that the ce3 pass no longer makes it conditional.

### Stack slots as a witness (w03, round 18)

- Allocator temporaries of equal size get descending stack slots in the order of their declaration numbers, so retail's slots show
  the order in which GCC expanded the calls (LightsManager::deserialize, still open).
- `extern template` on a constructor hides its body, so it stays a call.

- `(value & mask) == mask` in a helper gives its branch a probability of 28 percent instead of 50 (w01, round 19,
  Moto::UpdatePhysic, still open).

### SetPromotion (w07, round 15)

- Comparing the block frequencies of the final_cleanup dump with those of a merged build that matches shows which helpers were
  expanded late. Here explicit instances of the string's constructor, _M_copy and _M_dispose, all shared in retail, and the test
  `count == 1` first in _M_copy gave retail's order of the cold blocks. That took the function out of the merged file.

### Operand order after the splitting of a vector (w15, round 14)

- The scalar replacement (sra) numbers the joined values of a split structure per component, in the order in which its fields are
  first accessed, from the list of released names. In DayTime::UpdateInfo those came from the names that the loop header copying (ch)
  released in two earlier loops. The order X, Y, Z or Z, Y, X of the first accesses decides the operand order of a later product.
- Where both arms of an `if` start with a call, the two predictions cancel and the branch gets 50 percent.

### Released names and base class conversions (w04, round 22)

- The forwprop1 pass releases the names of negated conditions and of `&this->Base` conversions that inline members of a base class
  need. The early scalar replacement uses them again, the last released first. So inline getters of a base class late in a function
  change the operand order of earlier products (Boat::UpdatePhysic, still open). A getter in one half of a function may fit by
  chance: keep it only with other evidence.

### Car::step and the limits of a common scale (w14, round 15; w01, round 20)

- A common scale of all block frequencies never changes which of two blocks is more frequent. It helps only where rounding or GCC's
  limit for hot blocks decides, as in DayTime::UpdateInfo, and not in Moto::UpdatePhysic.
- A helper by reference that is not yet expanded at the early scalar replacement keeps a structure in memory and exchanges operands.
  Keep branches out of such a helper, because they change the estimates.
- `x = a; if (c) x = b;` put a cold block in retail's place without a hint (Car::step).
- A signed and an unsigned read of the same count keep VRP from threading the second test.
- When a hint is needed at all, try it on the whole joined condition as well as on each test: in AABBQueryCallback::ReportFixture
  only the joined one gave retail's blocks (w16, round 15, still open).

### WorldPart::LoadGraphicalMap (w09, round 22, still open)

- `std::min()` takes its arguments by reference, which keeps PRE out of the loop that follows.
- A constructor of a base class keeps the address of a table in a register. A reference count that lies in a base at offset 4 gives
  retail's order of the addition.
- A second user of `operator->` moves the block of its assertion.

### ComputeShortestPath and its neighbours (w10, round 16)

- GCC expands a small inline function early only if the file does not grow by that. With a second real user it is still a call when
  the frequencies are estimated. ComputeShortestPath matches (7,000 bytes) as soon as RunAStar, which uses the comparison of two
  triangles three times, stands in the same file; `used` on the operator does not replace it (6,932 bytes).
- A test of a flag in front of a call gets 29 percent, a comparison with a constant other than zero, such as a helper that returns
  -1, gets 51 percent. Blocks with a frequency below 10 are optimised for size.
- Limits of a test passed by `const float &` exchange floating-point registers.

### FillIAPArray, equipWeapon and UpdateInfo (w11, round 19; w02, round 13; w15, round 15)

- An allocator without a copy constructor or destructor of its own lets GCC copy the allocation block for a text of length zero.
- A late expanded getInstance() that is marked as used stays a call where it runs less than once in ten calls of its caller. In
  Character::equipWeapon this replaced two fitted limits.
- An explicit instance of a small inline operator can change the order in which the scalar replacement numbers the components of a
  vector, without a change of size. Look for a shared copy in config/symbols.tsv first.
- A value that retail reads before a call and uses again after it suggests a named local.

### movePointOnPath and UpdateSpawnZones (w06, round 16; w08, round 18; both still open)

- `if (object == player->x) return object;` lets GCC return the loaded pointer. A comparison through a variable of another type
  (`vehicle == player->x`) returns `object` itself, which corrected registers and the block order.
- The declaration order of two locals decides the operand order of their sum.
- When GCC leaves the SSA form it joins only the names of one variable, so named results of a search decide whether two stepped
  pointers stay separate. A comparison of enumerations adds a conversion that moves the load; with int there is none.
- A local reference keeps an address alive across a test.

### MiniMap::draw2d (w13, round 20)

- `vector3d() { X = Y = Z = 0; }` in place of an initialiser list reverses the order in which the scalar replacement numbers the
  components, and with it the operands of fused multiplications.
- `a || (b && c)` in front of one `continue`, or nested `if`s in place of `&&`, move cold blocks and registers. A predicate that
  returns an expression and one with `if (x) return true; return false;` give different frequencies: try both.
- `-fdump-rtl-bbro-details` prints the keys that order the cold blocks.
- `blt` or `bge` after a comparison of a float with zero means that the source tests the accepted range (`a >= 0`).

### setupChildren (w04, round 23, still open)

- `used` on an inline function with one caller can delay its expansion, which gives it branch estimates of its own. Small members are
  still expanded early.

### GetTrackingData (w07, round 17, still open)

- If the frame is a few bytes too small, look at the calls for arguments that are stored at `[sp]`. Ghidra leaves them out where the
  called function has no name. Here compare() takes five arguments.
- Two nested tests written as one condition can change which value gets a register.

### AABBQueryCallback::ReportFixture (w16, round 16) and EngineCar::movePointOnPath (w06, round 17)

- Equal-looking registers in a late block can depend on tests far above it: the frequencies decide the allocator's priorities. Separate
  `if (...) break;` guards in place of one joined condition gave retail's registers in the two ray tests.
- GCC sorts case labels and drops empty cases, so only copies of a shared call change the order of a switch's blocks. Separate copies
  add their frequencies, labels in one group count once.
- Explicit instances of operators that retail has as functions keep a local in memory until the later scalar replacement, which
  decided the operand order in EngineCar::movePointOnPath.

### The late length() of a string (w11, round 20)

- `char_traits::length()` marked as used is expanded late. The null test in the string's constructor then gets an estimate of 69.8
  percent in place of 85, which corrected block order and registers in FillIAPArray (still open).

### The rested Vehicle functions (w03, round 19, all still open)

- `continue` past an object with a destructor gives that path its own copy of the destructor and an estimate of 50 percent.
- Inline accessors such as getSeatFirstDoor() can reproduce the registers in which retail holds a pointer twice.

### Airplane::UpdatePhysic (w12, round 16, still open)

- Compare the number of instructions without the literal pools before you look for a missing one: four bytes may be padding.
- An odd block frequency decides a branch of 50 to 50 in the block order. Nested `if`s in place of `&&` change estimates, and the
  direction of comparisons, in other places too.

### Car::step and Car::UpdatePhysic (w14, round 16; UpdatePhysic still open)

- Car::step matched as one long condition with getDriver() written out in every test and no local variable.
- For blocks with equal estimates, `const bool drifting = x > 0; if (drifting) { ... } if (!drifting) { ... }` in place of `else`
  moved the cold block into retail's place.
- Accessors declared in the derived class and not in its base release no SSA name for the conversion. That fixed several operand
  pairs in Car::UpdatePhysic (see "Released names and base class conversions").

### DayTime::UpdateInfo (w15, round 16, still open)

- GCC names the joins of a scalar in the order in which its components are first accessed. An explicit instance of `operator-`
  delays that access.

### GS3DStuff::checkForDespawn (w06, round 17, still open)

- An unsigned copy of a signed index, made before the next sum, stays a value of its own and corrects the order of call arguments.
- A vector that explicit instances of `operator+` and `operator-` keep in memory takes the higher released names if it is declared
  before the other vector.

### grabAllInOne (w04, round 24, still open)

- Moving a loop into an inline member gives its index a later SSA name, which can reverse the operands of a comparison.

### std::find and std::list in GetTrackingData (w07, round 18, still open)

- `std::find`: with the distance helper declared as `extern template`, GCC expands it late, as in retail.
- `list::push_back` through `_M_insert` with the iterator by value loads the address early.
- Two separate `continue` tests in place of `||` can change the order of the spill slots.
- A comparison through another pointer type keeps a second name for the pointer.

### UpdateSpawnZones and SpawnMgr::Update (w08, round 19, both still open)

- The copying of loop headers and the partial redundancy elimination (PRE) each make an equal PHI node. The conversion out of SSA
  joins pairs of equal cost by SSA number: if the number from PRE is lower, extra moves appear.
- GameObjectManager holds its metatypes in a `std::vector`: retail has the vector's size() at 0x5df97c.

### PhysicMgr::load2 and Character::requestCombatToken (w01, round 21, both still open)

- PRE takes the versions of its PHI nodes from freed SSA names. Compare the two versions in the `.pre` dump and score only the
  variants in which their order is right: 2 of 216 forms of load2 had it, and they made 1,200 bytes exact.
- A call inside `||` makes a join with an estimate of 50 percent, so later blocks look too hot. An `if` of its own for the call cures
  that.

### DP_Jetpacking::onKeyboardInput (w16, round 17)

- Store a guard with `&&` in a bool first: `const bool invalid = !a && b; if (invalid) return;`. GCC then estimates a lower frequency
  for everything behind it, which put all blocks of a switch in retail's order at once. Try both polarities: `valid = a || !b` gave
  the right order too, but 4 bytes more. In DP_Driving the same forms change nothing.

### equipWeapon and updateAim (w02, round 14)

- Conditions in one early inline helper, with nested `if`s and a single `return true`, change the estimates after jump threading and
  with them the order of the cold blocks.
- A call to a late helper inside a tested block lowers the estimate of that block; so does returning a copy of a vector from it.
- A helper marked as used is still expanded early if its body does not make the code grow, so it does not act as a late helper then.

### FillIAPArray and setupChildren (w11, round 21, both still open)

- The order of the branches of an if/else can exchange the operands of a comparison elsewhere in the function.
- A helper for the inverse rotation that takes its argument by value gives retail's order of loads.
- The late length() of a string replaced a fitted `used` on append() in setupChildren and put its cold block into retail's place.

### Character::updatePhysic and CustomBillboardSceneNode::onAnimate (w05, round 17)

- A local in place of a second read of a member (`parent`, `elapsed`) keeps its names off the list of released SSA names.
- The alias pass partitions the memory variables above about 1,000 estimated virtual operands. Each variable outside the partition
  adds a merge name per block, which shifts the numbers that PRE gives. `-fdump-tree-alias-all` shows it.
- reassoc2 puts the higher SSA number first in a `MIN_EXPR`.

### LoadGraphicalMap and WorldPart::UpdateStreaming (w09, round 23, both still open)

- PRE uses freed SSA names again, and the versions decide the operands of comparisons. So the number of names freed before it matters.
- Reload takes the first register that dies.
- Explicit instances of string members delay their expansion and move the allocators' stack slots.
- A large expansion of `std::find()` uses up the growth limit before later small functions get their turn.

### LoadValueFromFile, loadMap and UpdateInfo (w15, round 17, all still open)

- Cross-jumping accepts a tail of only three equal instructions if it is a whole block, and the first such tail cuts its partner. The
  csa dump (`-da`) shows the merges, so the order of the cases decides which copies remain.
- A do-while inside an `if` releases fewer SSA names than the equal for loop, at the same size.
- A `max` by reference keeps its argument in memory and delays the merging of calls; `std::max` by value fixed the operands.

### GPS::_filterPath (w13, round 22, still open)

- The block order treats estimates within a tenth of each other as equal, so an edge has to exceed the other by more than that to be
  preferred.

### When `used` delays an expansion (w06, round 18)

- `used` delays the expansion of an inline function only if its body is larger than the call. A test that disappears for a constant
  argument, such as `index >= 0` for index 0, still makes the body large enough.
- A function marked as used that is called with a constant argument is cloned and expanded late. If the test stands in the caller, it
  stays a call.
- A rare call to such a helper is not expanded if the file would grow.

### InGameAppStore::Update and TrainManager::init (w16, round 18, both still open)

- To make a late block hotter, put the guards in front of it in a bool and write a separate `if` in place of `else if`.
- All estimates are scaled to the hottest loop of the function, even if it is small and far above.

### GetTrackingData (w07, round 19)

- Separate guards in place of an `else if` gave retail's cold blocks and the order of the spilled words on the stack.
- A variable for the next position in a string's find() keeps GCC from sharing `position + 1` with the loop, whose new name would
  exchange the operands of the loop's comparison.

### PVRTCDecompress (w04, round 25, still open)

- An early return in front of a loop lowers the frequency of the block behind it and keeps later assertion blocks in line.
- Moving the loop and the final expression into a helper that is expanded late then gave retail's size and most registers.

### PhysicAttributes::RunAStar and ComputeShortestPath (w10, round 17)

- Helpers with written-out results (`if (x) return true; return false;`) give the caller an estimate of 50 percent, a plain comparison
  28. Jump threading later removes the additional test.
- A cold block needs a frequency below 10. Working backwards from such limits, with the frequency of the entry block known, gave the
  last form.
- The conversion out of SSA joins the cheapest edges first, and spill slots follow the frequency of the references.
- Two functions of one class that use the same inline operator can need one common file, because its expansion depends on the number
  of callers.

### Vehicle::persistCollision (w03, round 20, still open)

- A helper that is expanded late and returns the condition in each branch stops PRE from folding the test.

### Car::UpdatePhysic (w14, round 17, still open)

- `push *= 0.5f` in place, and not `0.5f * push`, changes the order of the operands.
- A replay of the block order shows which frequencies retail needs; a difference of 1 is enough where two blocks tie.

### NativeGetString (w07, round 19, still open)

- `__builtin_expect` only sets a probability. With an expected false the path became so cold that PRE created no PHI nodes there.
- Retail's strings skip the test of the reference count once per string at the first join, but not the comparison in front of it. The
  details of the dom2 dump show why a test is or is not threaded.

### Character::getAttackableTarget (w02, round 15, still open)

- Copying a vector by its components fixed two stack slots, and declaring the loop's index before the best score exchanged two
  registers as in retail.

### WorldPart::LoadGraphicalMap (w09, round 24)

- Reads that GCC removes later free SSA names for PRE, whose version numbers order the operands of a comparison. A member read again
  in place of a local, sizes read again in a string's compare(), and operator[] of a vector through begin() gave retail's order.
- GCC gives stack slots to variables of one size in the order of their declaration numbers, and the copies of an inline function have
  later numbers than the variables of the caller. So a search moved into a function of its own changes the slots.

### DayTime::UpdateInfo (w15, round 18)

- The guarded do-while in place of the for loop in the two setScale loops releases fewer names, which decides the operand order of a later
  product.

### GS3DStuff::draw (w06, round 19, still open)

- The slot of the GOT pointer follows small changes in the hot loops: an int counter, a live reference used again, a field read later.

### A hidden loop that sets the scale (w11, round 22, JumpParentMarker::setupChildren, still open)

- If many cold blocks stand in the wrong order, suspect one factor on all frequencies. A nested loop with a constant number of passes
  that GCC unrolls completely leaves no code, but sets that factor. Here it is the copy constructor of the quaternion, which copies
  its four parts in a loop. This one cause also fixed a clamp, two registers and the stack slots.
- `build/shared/blockheap.py` (local, by w11) replays the order of the blocks from the bbro dump and answers which frequencies give a
  wanted order.

### Helicopter::handleRotorCollision (w13, round 23)

- The result of the test above or below the box, stored in a bool first, makes the arm with the planes rarer. That decides the order
  in which the float registers are given out.
- If the float registers differ only by a rotation, a block that is slightly too frequent can be the cause.

### Jetpack::UpdateSoundsAndParticles (w08, round 21, still open)

- Names released by copyprop4 and dceloop1 feed ivopts and decide the operands of a loop's comparison. The names of inlined
  functions have higher numbers.

### Vehicle::getNearestDoor (w13, round 23, still open)

- getInstance() marked as used, together with the whole test stored in one bool, moves the test out of line.
- Reading `seats[0].occupant` directly in the tests, with getDriver() only in the argument, keeps the pointer in a register.

### PVRTCDecompress and the CharacterTab constructors (w04, round 26, all still open)

- An early return that GCC can remove should not read the bound of the loop behind it, or the operands of the loop's test are exchanged.
- An unsigned column index fixed the stack slots of an unrelated helper.
- CharacterTab: 40 calls have the same priority, and the growth limit allows 16 expansions. Which ones GCC takes follows only from the
  state of its heap, and so from the other functions of the unit.

### More from WorldPart::LoadGraphicalMap (w09, round 24)

- The name that PRE takes can also be too low. An explicit instance that frees fewer names corrects that.
- Each VRP pass can exchange two names that it knows to be equal, so an argument of a call can depend on the number of exchanges.
- A called address inside a named retail symbol can be a static member of a template base, as `SIDedCollection<...>::Invalid`.
- One more level of inline functions changed the order in which two registers were given out.

### loadMap and LoadValueFromFile (w15, round 18, both still open)

- The SSA names of inlined code follow the inliner that takes it: `end() - begin()` goes in early, size() late. This decides the order
  of operands in comparisons.
- In cross-jumping a case takes a whole shared body only if it stands before the case whose tail cuts that body.

### requestCombatToken, load2 and getClosestVehicleFrom (w01, round 22, all still open)

- uncprop replaces a constant in a PHI node only with a name of the same variable. So `ldrb ip; cmp; moveq` means that the flag itself
  received the tested value.
- In a comparison of two SSA names the one with the smaller version goes first.
- A helper that is called once and takes a counter by reference raises the version of the PHI node in the loop's header.

### cullStart, getClickedTarget and setDefaultMaterialTechnique (w05, round 18, all still open)

- A `static_cast` to a derived class gives GCC 4.4 a new name for the pointer, so VRP1 keeps a second null test.
- `&& object` behind the test of the counter folds after the branches are estimated and orders the blocks of the release.
- Copying an operand (`end - vector3d(start)`) prevents reads after stores. Parameters by value, as the mangled name says, fix the
  order on the stack.

### setupChildren (w11, round 23, still open) and triBoxOverlap (w08, round 22)

- The direction of a copy loop, and a pointer to its source, decide the age of the values and so the operand order. The quaternion's
  copy constructor counts down and reads through a pointer.
- On a path where two pointers are known to be equal, vrp2 can replace one by the other.
- The name of a value from an inline function gets a higher number than that of a plain expression, and the lower number goes first in
  a comparison.

### Jetpack::UpdateSoundsAndParticles and Mission::update (w08, round 22)

- Predicates with reference parameters, and getDriver() in place of hasDriver() as the last test, change the released names that ivopts
  uses for the comparison of a loop.
- An estimate early in one case of a hot loop scales all other cases.
- Using an inline helper for one operand only exchanges the operands of a comparison (triBoxOverlap).

### PhysicAttributes::GetPathPos (w10, round 18)

- One wrong register in a cold block can come from its low frequency: small costs of copies seem to round to zero. Test with a
  temporary `__builtin_expect` in scratch, then find a natural form.
- `switch (test) { case false: return false; default: return true; }` in an accessor, with the second test directly in the condition,
  gives estimates of 50 and 28 percent.
- A helper that is still a call when the estimates are made changes the branch in front of it.

### GS3DStuff::checkForDespawn (w06, round 20), Map::loadMap (w15, round 19) and the ScriptManager drafts (w07, round 20)

- GCC estimates the branches between two rounds of inlining. A call that is still there makes its block rare (29 percent), and a block
  with a frequency below 10 computes a table index with mla in place of shifts.
- A late helper with the same constant argument in every call is copied for it if one caller is hot. Nothing else needs the copy, so
  the unit does not grow when GCC expands it, and GCC then expands the rare calls too.
- A branch to a block with a call counts as unlikely. In the growth of a vector, size() read once leaves no second call in the block,
  and the minimum of _M_check_len() then stays in the register of the new storage.
- Repeating a loop's own test of the count around it, or a guarded do-while, folds late and raises the weight of the registers used
  inside.

### Vehicle::persistCollision and Vehicle::Update (w03, round 21, both still open)

- Nested tests in place of `&&` in the last case of a late helper keep the joined value.
- Two separate blocks that clear the same members, together with a late helper for fading out, gave retail's size.

### Boat::UpdatePhysic and Car::UpdatePhysic (w14, round 18, both still open)

- Reading the three components of the velocity into floats before the difference is taken gave retail's registers in the car's wall
  section.
- Boat: a late member for the push from a slope, which takes a const reference and a count and returns at once for a count of 0, fixed
  four words. Its name is inferred.
- Car: a helper with written-out results leaves the steep block at a frequency of 80; a late member with an early return gives 97 and
  retail's order of the three calls, but moves other blocks.

### InGameAppStore::Update and TrainManager::init (w16, round 19, both still open)

- `return a || b` in an accessor halves the weight of the block behind its test.
- Explicit instances of helpers can correct the order of variables in the frame.
- The edges of a switch enter GCC's heap of blocks by case value, so the order of the cases in the source has no effect there.

### MiniMap::_calculateXYOffset and Vehicle::getNearestDoor (w13, round 24, both still open)

- A hidden constant loop can break a tie between two equal blocks by rounding (1604 against 1603). The form of the loop matters.
- Moving whole conditions into inline helpers leaves the code as it is, but raises the SSA number that the loop's index gets when the
  loop header is copied.

### CustomSkyBoxSceneNode and b2PolyAndCircleContact's PersistContact (w09, round 25, both still open)

- Slots of spilled pseudo registers are not ordered by declaration numbers: IRA sorts them by their summed frequency.
- The size of PersistContact's frame follows the scale of the frequencies. The empty constructor loop of `b2WorldManifold::points` sets
  the entry to 3333; without it the frame has 324 bytes, with it 340 as in retail.

### GS3DStuff::update and checkForDespawn (w06, round 20)

- A null test in front of a call keeps the call from lowering the estimate of the branch before it. The test disappears later.
- The same pointer cast in the functions that take and release a reference makes the partial redundancy elimination keep a copy of the
  pointer.

### PhysicAttributes::CreateStaticCollisions (w10, round 19)

- The order in which a constructor sets bit fields can decide what is spilled. TriangleUID sets the triangle before the segment.
- A `new` expression earlier in the file can change a later function, because it changes how GCC partitions the memory.
  `-fno-unit-at-a-time` avoided that here.

### DayTime::RegisterLights and Map::loadMap (w15, round 19)

- Branches of the library that GCC removes later still count. `elems_after > n` in _M_fill_insert halves a frequency; the branch of
  _M_insert_aux for a vector with free room changes the released SSA names.
- Frequencies just below a step of the rounding can decide registers.

### JumpParentMarker::setupChildren (w11, round 24)

- The value range pass does not replace a pointer by an equal one of an incompatible type. A text pointer that is stored as `void *`
  keeps the begin and the end of an empty text apart. It also removed an extra `mov` in NativeGetSkillBonus.
- Three nested tests give other estimates than the same tests joined by `&&`.

### NPC::updateState and loadScriptFile (w07, round 21, both still open)

- A redundant test of the count around an inner loop shifts the weights of registers without moving stack slots.
- Two equal stores in separate guards are merged by GCC, which costs the instructions that retail has twice.

### TrainManager::init and InGameAppStore::Update (w16, round 20, both still open)

- A member that is expanded before the branches are estimated loses its own predictors.
- The edges of a switch share the weight evenly. Only later passes, such as jump threading, can make them differ by a point.
- Late copies of functions that retail shares (getInstance(), the constructor of a string, resize()) move the address table to another
  register.

### Vehicle::getNearestDoor (w13, round 25, still open)

- Not proved by a match: a helper marked `used` gives its temporaries higher SSA names, and the index of a loop can take them up again
  after the first removal of dead code.

### Character::slowToStop, Update and getAttackableTarget (w02, round 16)

- A helper that returns an index or -1, tested with `< 0`, fixed slowToStop.
- An inline accessor inside `&&` removes the 29 percent of the call from the block that it guards. One such block had moved most of
  Character::Update out of place.

### requestCombatToken and load2 (w01, round 23, both still open)

- Looking up an element of a vector through `begin()` plus the index in an inline helper frees SSA names for the partial redundancy
  elimination.
- When GCC leaves SSA form, it writes the zero initialisations of a loop in falling order of the versions of the PHI nodes.

### setDefaultMaterialTechnique and getClickedTarget (w05, round 19)

- A declared specialisation of a member (`template <> size() const;`) changes the growth of a vector. Use the ordinary member if GCC
  leaves it a call anyway.
- The ordering of blocks copies a block with a test that forms a trace of its own. Compare the lists of traces
  (`-fdump-rtl-bbro-details`) and steer with null tests and with `!= 0 ... return`.
- Vectors that are declared first and assigned later can correct the operands of comparisons.

### Counting freed names (w14, round 19)

- `-fdump-tree-pre` shows the order in which the partial redundancy elimination takes up freed SSA names. So one can count how far a
  form is off for a wrong operand, and choose a change by the number of names that it frees or takes.

### NPC::updateState (w07, round 22, matched in scratch) and requestCombatToken (w01, round 24)

- A null test that folds late gives an estimate of 85 percent only if both sides contain a call, otherwise 70.
- A test of its own in place of one more part of `||` avoids a join with an estimate of 50 percent.
- GCC keeps a tested value as the constant of another variable only if both are the same variable; the field is then read into that
  variable without a conversion.

### Vehicle::persistCollision, Vehicle::Update and SpawnZoneTweaker (w03, round 22)

- `bool both = false; if (other) both = helper(...); if (both)` in place of nested tests corrected two exchanged stack slots.
- The value range pass turns `&&` into `&`, which the partial redundancy elimination can then fold.
- `if (x <= 0) {call} else if (x > 0) {call}`: GCC removes the second test later, but only the first arm counts as a call, so it gets
  13 percent in place of 27.
- The pass that renames copies keeps two pointers apart if their types are incompatible.

### PVRTCDecompress and the inliner's queue (w04, round 27, still open), Player::switchContext (w15, round 20)

- Dead branches from macros, or from calls with a constant argument, free SSA names for the partial redundancy elimination. A macro
  that limits a coordinate, in a statement of its own before the division, fixed all code in front of the loops; a function did not.
- `build/shared/inlineheap.py DUMP [--candidates] [--nested reserve] [--callers NAME=FREQ,..]` replays the queue of GCC's inliner. It is
  exact for one file but not for every file, so it cannot replay a whole unit of retail.
- switchContext: a constant loop that copies the four parts of the rotation leaves no loop in the code, but without it the address of
  the context's node gets another register.

### InGameAppStore::Update (w16, round 21, still open)

- GCC removes a second test of the switch value inside its own case only after it has estimated the frequencies. The test leaves no
  code but lowers the weight of that case (1,111 to 542, or to 152 around a body with calls).
- If-conversion skips a block when another block lies between it and its join (w15, _processAccel, still open).

### PhysicAttributes drafts (w10, round 20, all still open)

- A condition with `||` over inlined accessors is estimated at 50 percent, whatever its parts are.
- A `used` accessor at the start of a block lowers that block to 29 percent.
- `(&v.X)[1]` written directly keeps an address of its own; through an inline helper it folds to `v.Y`.

### The native UI drafts (w11, round 25, all still open) and Vehicle::CreateBody (w13, round 26, still open)

- The register allocator's preference for a hard register through a copy rounds to zero at a low block frequency.
- `if (a == b) return true; return false;` gives an estimate of 50 percent; `a == b ? true : false` stays at 28.
- An early return on a pointer that is known to be valid folds away after the estimates, but lowers everything behind it. This is for
  diagnosis only, unless the test is one that source has as a matter of course.

### GS3DStuff::draw (w06, round 21, still open)

- If retail loads a pointer again at the end of each branch of a loop, read the loop's size through the local reference.

### PhysicMgr::load2 (w01, round 24, still open)

- Filling the room of a vector by index, in place of a moving pointer, keeps GCC from sinking the step into the end of the loop. This
  corrected the registers of a whole loop.
- The partial redundancy elimination takes new versions in falling order while released names last. So two or more released names can
  exchange the operands of a comparison.

### GPS::_createGeometry (w08, round 24, still open)

- The set and the order of explicit instances decide which call stays and which SSA names the values get. Unused declarations do not.
- Cold blocks with equal frequencies come out of GCC's heap in an order that depends on the number of nodes in it. A group in the right
  order but rotated points to a few blocks more or less elsewhere, not to the group itself.

### WorldPart::updateBillboards and UpdateStreaming (w09, round 27, both still open)

- GCC does not expand a call with a frequency below 0.1 if the unit grows by it. Inside a second `used` helper the same call is
  frequent enough.
- For the copy that GCC makes of a late helper (GS3DStuff::checkForDespawn), a global object passed by reference counts as the
  constant argument.
- An iterator object in place of a plain pointer can reverse which of two values is spilled.

### FindHeightWithCar and GetLinearPoint (w16, round 22), Vehicle::CreateBody (w13, round 27)

- A test in an inline template with `extern template` is expanded late. If it returns a bool variable that an `if` sets, jump threading
  moves blocks.
- Limiting three values in one late helper that takes them by reference corrected registers far behind it.
- A null test with an early return, on a pointer that has been read through before, folds after the estimates and lowers everything
  behind it. In CreateBody that fixed the order of the cold blocks and two registers. Such tests are fitted and need a comment.

### NPC::updateState (w07, round 23, still open)

- GCC combines two estimates a and b as a*b / (a*b + (1-a)*(1-b)). For example 15 percent and the 29 percent of a call give 6.7.
- The early expansion is judged for each call: a growth of 2 passes, 9 and 13 do not.
- Estimates from early returns inside a helper are lost before the helper is expanded.

### Car::UpdatePhysic (w14, round 20)

- The operands of a computation on small structures can come from the early scalar replacement (esra) and not from the partial
  redundancy elimination. It uses the names that ccp1 and forwprop1 have freed, the last one first. A `b2Vec2` that is declared and
  then assigned usually takes two names.
- Before the partial redundancy elimination, copyprop2 frees names in the order of the source, and the elimination takes them from the
  end.

### Airplane::UpdatePhysic (w12, round 17, still open) and DP_Driving::onKeyboardInput (w10, round 21)

- Scaling the drag behind its block in place of inside it corrected two float registers and nearly all of the block order.
- A helper that limits a value and takes it by value corrected two more float registers.
- A branch of its own `if` in place of `else` counts as an early return for GCC (20 in place of 28 percent). If two cases share an
  assignment through a jump, its frequency is that of one of them; with a copy in each case GCC adds up both.

### NPC::setTransparent and the stream textures (w15, round 21, all still open)

- `if (p && shadow) continue; if (p) {...}` gives the pointer two registers and keeps the null test.
- A release helper that is expanded late (`used`, with a comment) lowers the estimates of the body of the loop around it.

### getClickedTarget and LoadProfile (w05, round 20, both still open)

- A call directly behind a branch gives the other side 71 percent; a loop there gives 50.
- An early `return false` in an inline helper counts 39 percent, but only if GCC expands the helper after the profile pass (inferred).
- `extern template` on a member that is not inline leaves a plain call.
- The order of multiply-add instructions followed from one reused offset vector together with the padding of an inline by-value helper.
  Either alone was not enough.

### NPC::updateState (w07, round 24), grabAllInOne and DP_Driving::onKeyboardInput (w10, round 21), NativeGetSkillBonus (w11, round 26)

- A helper as an inline template with an `extern template` declaration is not expanded early. If a call passes a constant argument, GCC
  makes a local copy with one caller and expands that after the estimates, even in a cold place. `used` with the same constant leaves
  a call. See isNearFreeVehicle() in NPCUpdateState.cpp.
- A loop over a fixed number of elements as `do ... while (++k < 6)` in place of `for` removed all 108 wrong register words.
- If only one branch leads straight to the return, GCC combines 39 with 28 percent to 20. An early return (61) together with a call in
  the first block of the other side (29) gives 39.
- Cross-jumping adds the frequencies of separate copies; a shared label keeps that of one.
- `isValid()` and `isEmpty()` with two returns each fixed the start of NativeGetSkillBonus and its temporaries (still open, 30 words).

### Vehicle::_updateNPCEngine (w03, round 23)

- A `switch` with one case in place of an `if` kept a block from being turned into conditional instructions and corrected two exchanged
  float registers.
- `!a && !b` with exchanged arms in place of `a || b` gave a real branch for an arm that only sets a constant.

### Character::Update and CharacterProperties::getProperty (w02, round 17, both still open)

- A plain inline function with two real callers in the file counts as a call in the estimates, yet GCC expands it later even in rare
  blocks. So look for the real second caller first; the other means are stand-ins for it.
- Blocks with a frequency below 10 are expanded for size, for example with `mla`.

### WorldPart::UpdateStreaming and updateBillboards (w09, round 28, both still open)

- `if (a && b) return ...; if (a) ...` in place of nested tests keeps two inlined copies apart that cross-jumping otherwise joins.
- Numbers that pass by reference through late helpers give retail's compare operands.
- GCC moves a constant out of a loop, but reload rebuilds it at its use if it takes the register. The reload registers behind it follow
  in turn, so the order of a distant load can depend on it.

### NPC::setTransparent and CStreamTexture::getTextureFromStream (w15, round 22; the second still open)

- A predicate with a null test, `return p && p->references == 2;`, changes the estimate of one rare call; a plain predicate does not.
- A lock object together with a return inside a branch makes that branch rarer.
- A null test around one call puts the assertion of that call last.
- A comparison that hides branch targets does not show exchanged blocks of equal content. Compare the raw words as well.

### Boat::UpdatePhysic (w14, round 21)

- The partial redundancy elimination takes freed names from one stack. Its dump shows how far each operand is from a valid name. Values
  that later code reads again shift all operands; values read again in between shift only the deeper ones.
- The match needed five spellings together, each of them harmless alone: a helper for the two velocities, a local for the driver, a
  `const b2Vec2` declared with its value, a normal that is read again in its test, and an indexed wheel in place of a pointer.

### UpdateFarPlaneDistance (w16, round 23), InGameAppStore::Update (open)

- The first dominator pass does not thread a jump through a block of more than 15 statements. Computations written in front of the test
  count, although GCC sinks them later.
- `std::min` by reference with a named constant, behind the join of two branches, lets the partial redundancy elimination hoist the
  comparison.
- Computing both results before storing them exchanged two address registers.
- Only a test that folds after the estimates lowers the weight of the first block of a case; real branches inside it do not.

### NativeGetSkillBonus (w11, round 27, still open)

- The size check in `allocate()`, with a limit that GCC can only disprove later, costs one unit of frequency and leaves no code.
- `extern template` does not stop the early expansion of a helper that holds a single comparison.

### Character::getProperty (w02, round 18) and PhysicMgr::load2 (w01, round 25), both still open

- Whether GCC expands an inline function early depends on the number of its callers in the file. For isCop() five more callers are too
  few and six are enough. Adding the real neighbours of a function to its file can therefore give the exact size.
- The value range pass gives each loop variable two names, so one counter in place of two keeps the names of other values apart.
- A counter that is passed by reference gets its phi after the index. A count that is read as `int` stays a name of its own.
- `&[0]` in place of `&*begin()` corrected the place of one block.

### ScriptManager::playCinematic (w07, round 25) and the stream textures (w15, round 23)

- Testing `pointer.get()` in place of `pointer` itself raised the frequency of a loop body and moved another value to its stack slot.
- In the dump of the block order, a side block that weighs less than half of the entry block falls to a later round.
- An early return earlier in a branch changes the order of cold assertions with equal estimates.
- `used` and `extern template` do not delay a trivial helper; a larger body does.

### PVRTCDecompress (w04, round 28, still open)

- Spilled values of equal frequency get their stack slots by SSA version: the highest version has the lowest offset.
- The names that the partial redundancy elimination can reuse are those that vanish between the dumps of fre and copyprop2, in the order
  of the blocks and with the last statement first within a block.

### GPS::_attachToPath and GS3DStuff::draw (w06, round 22, both still open)

- A test that is always true, `end() - position >= 0`, lowered the block behind it from 190 to 138. It is fitted.
- Blocks outside deep loops round to a frequency of 0, 1 or 2, so the probabilities inside a loop can move distant blocks.

### NativeGetProgressInfo and NativeGetOutfitTooltips (w13, round 28, both still open)

- The pass copyrename can give a temporary sum the name of a destination. Both then share a register, and the allocator makes no copy.
  `-fdump-tree-copyrename-details` prints why names are joined or stay apart.
- A late or explicit `construct()` exchanges the two allocator slots of a string copy. Each further helper between it and placement new
  turns the order round again.
- If a pointer passes through `void *` in placement new, fre and copyprop2 leave a copy of it.

### GPS::_createGeometry (w08, round 25, still open)

- Each copy of a vector that disappears later shifts the freed SSA names, and with them the operand order of later computations.
- Writing the product of the Z components first in an inline `dot()` corrected one operand.

### WorldPart::UpdateStreaming (w09, round 29, still open)

- The frequency of one block can decide both the register order and the order of the cold blocks. Check both before a search.
- Equal code is no proof of equal types: the called instance of `push_back` showed that retail's deque has its own allocator argument,
  and an assertion text showed the type of the scene node.

### NativeGetSkillBonus (w11, round 28, still open)

- An inlined `operator++(int)` leaves a label that splits its block. The induction variable pass then numbers the pointer of the later
  block first. Writing `++pointer` as its own statement keeps one block and the order of the source.

### MiniMap::_calculateXYOffset (w13, round 29)

- A guard in place of a goto into an earlier return block lowered the allocation cost of one value and gave it retail's register.
- Assigning a whole `vector2d(a, b)` in place of its components exchanged two registers.
- After a match, test every older stand-in and fitted form again without it. Two of three were no longer needed here.

### Vehicle::getNearestDoor (w03, round 24) and Airplane::UpdatePhysic (w12, round 18, still open)

- A `switch` with one case around `a && !b`, in place of `if (...) continue;`, turned the operand order of a compare of the loop index.
- An inline degToRad() corrected one operand pair, a plain product another, and a velocity in a named local a third.

### ScriptManager::playCinematic (w07, round 26)

- One block can decide the whole cold tail. `blockheap.py --want` traced it to the add-reference in an assignment from `new`; writing
  `pointer->grab()` in place of `intrusive_ptr_add_ref(pointer)` corrected the tail and one compare.
- The loop of a list written as `node != &end_`, without a cast, corrected both compares in `clear()`. It needs the explicit instance of
  `clear()`.

### getClickedTarget and LoadProfile (w05, round 21, both still open)

- The register allocator colours float values without conflicts in the order of their summed block frequency.
- GCC divides the 9 percent for leaving a loop by the number of its exits: with three exits each has 3. A throw inside an inlined
  function counts as an exit.
- A late helper with early returns raises the frequency of the code behind it. `isInside()` with an early `return false` corrected all
  float registers but one.

### CStreamTexture::loadHighResMipmaps and CheckVram (w15, round 24)

- A condition that contains calls is evaluated to a bool first, so the next block counts 50 percent. Direct tests of members count both
  ways.
- A type in an anonymous namespace makes the functions of its vector local. GCC then sees that a `noinline` size() has no side effects,
  but only after it has estimated the branches.
- Every visible exit without return inside a loop lowers the estimate of the loop's entry.

### GPS::_attachToPath and GS3DStuff::draw (w06, round 23; the second still open)

- An explicit instance of a member that is expanded inline delays the expansion and changes the estimates.
- GCC does not expand a call late if its block has a frequency of 0.

### PhysicMgr::load2 (w01, round 26, one compare still open)

- The cause of a wrong cold block can lie in a call far away: one vector insert that is expanded late (`extern template`) corrected the
  order of nine assertion blocks, none of which the replay had named.
- The signedness of a count and an accessor that takes `size_t` decided four exchanged compares.
- A conversion that the induction variable pass removes gives its name to the next loop that the pass handles.

### Character::moveToVehicle and GPSManager::drawGPS (w16, round 24; the second still open)

- A loop that moves into a late helper no longer scales down the frequencies of its caller.
- Constant returns in a late helper changed the weight of a branch from 0.29 to 0.39.
- A matrix made by a copy constructor counts as a call in the estimates; a trivial constructor followed by an assignment does not.
- A late call with a frequency below about 0.1 stays a call. Removing `used` from the helper corrected that in drawGPS.

### WorldTweak::SwitchSelector (w13, round 30, still open)

- `array + i` in place of `&array[i]` for one argument exchanged operands elsewhere without any other change of the code, probably
  because it shifts the freed SSA names (not proved).
- If many forms fall into a few fixed sets of wrong compares, only one shift is moving. Calculate the needed shift for each compare
  before the next search.

### PhysicAttributes (w10, round 22; IntersectSegmentWithTriEdge matches, the others are open)

- Locals of an inlined helper share stack slots with sibling scopes. If the frame is too small, declare them in the loop itself.
- `cmp; movcs` against a limit is a minimum. GCC folds `a < b ? a : b` to it only for values, not for variables (`+a` makes a value).
- `size()` written out each time keeps the test of the new length for zero.
- Reload hands out r0, ip and lr along the chain of blocks. Code that moves behind a jump changes them.

### CharacterProperties::getProperty (w02, round 19, still open)

- Mixing `return ...;` with `value = ...; break;` in the cases of a switch reorders the cold blocks while the size stays the same.
- In a replay, compare the position of the blocks in the code, not their order in the heap.

### NativeGetSkillBonus and LevelObject::TestRay (w11, round 29, both still open)

- A copy constructor that is expanded before the first call of a block splits the block. The branch in front then counts 50 in place of
  29 percent.
- A second, redundant test of a pointer lowers the block behind it by 10 to 15 percent. It is a fitted test.

### Airplane::UpdatePhysic (w12, round 19, still open)

- `const b2Vec2 current` followed by `drag = current`, as in Boat::UpdatePhysic, corrected the last three operands.
- Several exchanged pairs of cold blocks with equal estimates point to one cause elsewhere, not to one cause for each pair.

### Moto::UpdatePhysic (w14, round 22, still open)

- `count > 0` in place of a `switch` or of `!= 0` raised a guarded block from 46 to 84.
- `else if (getDriver())` together with a second read of the driver removes the prediction for the call and lowered a block from 68 to 34.
- A named bool for `a && b` halves the else block.
- Local structures shift the operand order through the name stack of the early scalar replacement. `build/shared/nd.py` shows it with
  `--pass esra`; its predictions of the shift are not confirmed yet.

### SpawnDebugs::onSetValue (w15, round 25, still open)

- `return a && b && c` in a late helper counts 50 percent for each test; early returns count 61.

### LightZoneInfo::operator= (w07, round 27, still open)

- The compiler writes this assignment itself. `size()` and `capacity()` of its vectors must still be calls while the branches are
  estimated.
- When the last caller takes over the body of a helper, the calls inside keep their unscaled frequencies.

### LightsManager::deserialize and Vehicle::SetUv (w03, round 25, both still open)

- deserialize matches with the real library headers, which are not in the repository, so it is not counted. The string of `lines[i]` and
  the sum of prefix and line are each built in a late helper.
- Rare cold blocks behind a search loop: the work stands inside the loop and returns from there.
- `index + 2` written in the call gives `and #255` in place of `uxtb`.
- Explicit instances of `operator->` make its assertions likelier.
- `if (p) delete p;` moves the stack slot of `p`, although GCC removes the test.
- A late helper around a copied string moves the slot of its allocator.

### GPSManager::drawGPS (w16, round 25, still open)

- A late helper that holds only a guarded block raises that block to 0.61. One that continues behind the block keeps 0.50.
- A scope of its own for a temporary can exchange stack slots.

### PVRTCDecompress (w04, round 29, still open)

- A spilled value that is loaded twice need not be a second read in the source. Exchanged operands, which follow from the order of
  the SSA versions, can cause the additional load.

### SpawnMgr::GetValidPosition (w08, round 26, still open)

- A `switch` with one case in an inline predicate keeps the steps of the counters in the last block of the loop.
- `const bool fits = a && b; if (!fits) continue;` keeps the constants of the loop in registers.

### WorldTweak::SwitchSelector (w13, round 31, matches) and DestructibleInfo::BackupGeometry (still open)

- Cure for the last exchanged compare of SwitchSelector: a late helper that takes the array and the index. PRE then makes the value for
  the converted index later. A table of operands, their depth in the list of freed names and the needed shift showed that no single
  shift could work; nine calculated compiles did what six rounds of searches had not.
- If a function contains a call that does not return, GCC counts the calls in a join against both sides of a branch.

### HudScreen::getClickedTarget and Application::LoadProfile (w05, round 22, both match)

- A throw in a callee that is expanded late is no exit of the loop around the call.
- If `operator=` of a vector stays a call, try `extern template` on `_Rep::_M_dispose()`. Otherwise the releases of the strings use up
  the limit of the file first.
- If trial counts different words and the listing shows none, compare the names of the globals in the GOT relocations. In
  getClickedTarget two tables were exchanged.
- `if (a < b) return false; return true;` changes the freed SSA names and with them the operands of compares.
- The order in which locals are declared can exchange floating-point registers.

### GS3DStuff::draw (w06, round 24, still open)

- `mul` or `mla` in place of shifts marks a block with a frequency below 10 of 10,000. This shows the scale of retail's frequencies.
- A plain `for` loop and a plain `if` made two fitted forms unnecessary.

### PhysicMgr::load2 and World::UpdateStreaming (w01, round 27, both still open; neither pattern is proved)

- Reading a skipped word of a file into a local of the block shifts the counts of the SSA names behind it.
- A predicate with two returns brings a rare block in line. A plain getter does not.

### CStreamTexture::updateMaterials (w15, round 26, still open)

- One SSA name more in an inlined release can turn a compare far away.

### CustomSkyBoxSceneNode (w09, round 30, still open; the first constructor matches in the draft)

- The stack slots of spilled values followed their summed frequencies here, not the order of the SSA versions. Unmapping the
  positions with a statement in place of a guard object corrected them.
- Operand order of a compare in a loop: the PHI in the loop's head takes the names that the pass dce1 freed, the last freed first.

### NativeGetSkillBonus and LevelObject::TestRay (w11, round 30, both still open)

- A small inline comparison in a condition `a || b` changes the estimates of everything behind it. In TestRay the comparison of two
  Box2D vectors raised a block from 22 to 50 percent and corrected the frame and the GOT register.
- Redundant tests of a pointer multiplied a block's frequency by 0.899, 0.942 and 0.985, and the factors multiply. They are fitted
  tests, so at most two per function. Look for the library's own tests first; these are source and need no allowance.

### AllInOneDefinition::Init (w16, round 26, still open)

- The literal pool follows the order of the cold blocks. A GOT value that seems to be loaded in the wrong place can be a consequence of
  that order only.
- `used` on a singleton's `getInstance()`, as a stand-in for its other callers, can order the cold blocks of one caller.
- An early return in a late helper lowered the weight of the report for a null text from 11 to 7.
- Temporaries made inside a late helper get later stack slots. A callee that is expanded late keeps the order of its caller.

### pollForCover, getClosestVehicleFrom and checkDestination (w02, round 20, all still open)

- Exchanged registers: compare the weights in `-fdump-rtl-ira-details`. The heavier value is coloured first.
- Expand splits a pointer to a member of a local object into base and offset, and the pass gcse1 then shares the base.
- For displaced blocks, count opcodes and calls per block in both versions before you compare words.

### LightZoneInfo::operator= and ScriptManager::update (w07, round 28, both match)

- Placeholder types of members change the order in which GCC expands the calls of the whole file. Give members their real types before
  you fit a limit.
- A late helper that returns a constant other than 0 or 1 gives its branch 45 percent.
- A block with 50 percent or more is laid out in line.

### DestructibleInfo::BackupGeometry (w13, round 32, still open)

- Value range propagation replaces a bound by the loop's iterator if the loop has one exit. A test in front together with a `do` loop
  prevents it and gave retail's frame.
- A member call through `operator->` starts with a null test, which hides the call from the estimate of the branch. `get()->` does not.

### Airplane::UpdatePhysic (w12, round 20, still open)

- Late expansion of a helper reorders blocks with equal estimates without changing the estimates. Two of the three exchanged pairs
  were corrected by expanding `pushFromSlope()` and the stop late.

### ProcessBeginContact and GetRandomDestination (w10, round 23, both still open)

- A reference parameter gets a register by its cost per conflict. Reads that stand behind an inlined constructor lie in a block with a
  higher estimate and raise this cost (1010 to 1630 in ProcessBeginContact).
- `streq; beq` at a test with two arms: the short arm stands first in the source.
- `T x; x = f();` gives each temporary its own stack slot.

### ContactListener::PersistContact (w15, round 27, still open)

- A branch hint can set a block's frequency to 0. GCC then loads nothing in advance for it, which retail seems to do. A hint that
  brings the words closer can therefore hide the real form.

### LevelObject::TestRay (w11, round 31, still open)

- `a - b * 100.0f` becomes one multiply-add with -100 only if the product stands in the same expression. A local for the product
  prevents it.
- The result of a cast in a local of its own inside a nested `if` orders the blocks differently from `!a && !b`.

### CustomSkyBoxSceneNode and PhysicMgr::load2 (w09, round 31, and w01, round 28; all three functions match)

- `-fdump-tree-ch-details` prints the replacement table of each loop, from which the order of the taken names can be rebuilt. One or two
  names fewer in front of the loop turned both compares of the second constructor.
- A `for` counter that starts at a constant leaves dead PHIs, whose names the pass ch uses again. A `do` loop removes them: the same
  instructions, another order of operands.
- Of two ways to look up an element, `begin() + index` and `operator[]`, each frees another number of names. In load2 one lookup in the
  other form was the last cure.
- GCC expands calls by their growth divided by their frequency. `used` on a small callee raises its key and can exchange two
  expansions. Set the limit afterwards.
- Block order: a block behind the end of a finished trace comes first in its round. The limit of a round is half the frequency of the
  entry.

### GS3DStuff::draw (w06, round 25, still open)

- GCC optimises a block with a frequency below 10 of 10,000 for size and uses `mul` or `mla` there; above that it uses shifts. Retail's
  code therefore shows for every block with such a product on which side of 10 it lies. Use it as a bound for the estimates.

### AllInOneDefinition::Init (w16, round 27, still open)

- Inlining always makes fresh SSA names, in the order of expansion, and never takes freed ones. If an operand needs a higher number than
  values that come from other inlined functions, it has to arrive by a later expansion. A shift of the list cannot do it.

### Moto::UpdatePhysic (w14, round 23, still open)

- A condition moved into an inline member raised the edge behind it from 124 to 142 and corrected ten misplaced instructions.
- Repeated reads of a member and casts to the base class free low SSA names; inlined constructors free high ones. Named steps of a
  calculation shifted the stack by 11 to 13 places.
- `build/shared/nd.py` can mispredict if a later pass renames an operand. Compare the names in the dumps directly.

### LightsManager::deserialize without the library headers (w03, round 26, matches)

- The part "Inlining decisions" of `-fdump-ipa-inline-details` gives the tree of expanded calls. Compare it with the tree of a build that
  uses the real library headers; the first call that differs is the one to correct.
- With `large-unit-insns=0` the sizes of the functions before expansion can be compared.
- A library member with a single caller is expanded too early. An explicit instance stands for the other callers of retail's file. Mark
  it `inline` if GCC says "not inlinable".

### GetTokens (w04, round 31, still open)

- A late helper that is called directly in a tested block lowered that block from 28 to 14 percent.

### addCustomPakArchive and Application::Init (w05, round 23, both still open)

- A `switch` with one case on `bool(pointer)` hides the null value from the dominator pass. With `case false` first, a plain `cmp` stays.
- Calls with equal cost and equal frequency are expanded in the order of the inliner's heap alone. It can be replayed exactly, so
  neighbour functions can be tested by calculation before anything is compiled.

### DestructibleInfo::BackupGeometry (w13, round 33, still open)

- An early return in a late helper gives the side that skips to its end 39 percent and the other 61. If the other side contains a call,
  that side has 39.
- A nested late helper can stay a call ("call is unlikely and code size would grow").

### AllInOneDefinition::Init (w16, round 28, still open)

- A second test for the empty range behind the null test of `_S_construct()` lowered the block of the allocation from 43 to 34 and left
  the loop body alone, which corrected all registers. It is a fitted test.
- `extern template` does not delay a function that is no larger than its call. GCC still expands it early.

### LevelObject::TestRay (w11, round 32, still open)

- GCC keeps a condition with `&&` or `||` that contains a call, even an inlined one, in a temporary and estimates the test of it anew.
  Without calls the probabilities of the parts multiply. So nested tests, or a small inline function in the condition, move blocks.
- Whether a block is laid in line depends on the frequency of the block with its test, not only on the probability of the test.

### Character::checkDestination (w02, round 21, still open)

- `while (a && b)` with the clamp behind the loop, in place of a `break` inside, moves the loop body out of line.
- A result that shares no stack slot with others in retail is a temporary, not a named variable.
- In `a*k - b*k` the product that is computed first is the one that is fused with the subtraction.

### GPS::_createGeometry and SpawnMgr::GetValidPosition (w08, round 27, both still open)

- One dead store into a local aggregate, or the PHI of it, shifts the names that the second pass of value range propagation gives by
  one. That pass takes freed names in the order of the numbers of the asserted values, not in the order of the blocks.
- A doubled null test can push a block just below half the frequency of the entry, which ends the first trace of the block reordering.

### InGameAppStore::Update (w07, round 29, still open)

- If a form matches but is not acceptable, replay its blocks to get the range that each estimate may have. The ranges rule out whole
  kinds of source. Here each case loses less than 9 percent, while a test around a body costs at least 28.

### GS3DStuff::draw (w06, round 26, still open)

- The rule on `mul` and shifts holds for the factors of an index. Divisions by the size of an element say nothing about the frequency.
- A signed test, `(int)path.size() > 0`, cancels the prediction that a call follows: 0.53 in place of 0.29.

### ContactListener::PersistContact and Vehicle::setTransparent (w15, round 28, both still open)

- Blocks with more than a twentieth of the frequency of the entry start a trace of their own early in the block reordering.
- If a value has two registers in retail and one here, build once with `-fno-tree-copyrename` as a diagnosis. If that gives the two
  registers, the pass merged two variables that are separate in the source.

### Moto::UpdatePhysic (w14, round 24, still open)

- Two blocks with equal contents can be exchanged without any different instruction in them. Compare the targets of the branches too.
- A repeated condition raises the estimate of its block before GCC removes the second test.
- A late helper that ends in `if (...) { call }` gives the call's block 39 percent, not 29.

### Vehicle::_handleWheelie (w03, round 27, matches)

- The register allocator numbers its values from the last block backwards. The jump threading of value range propagation appends the
  copies of blocks at the end, so these copies decide the order, and with it the registers of values with equal priority.
- A combined guard `a || b` puts a copy of the guard last. One clamp with a shared sum behind it puts a later block last. Values that
  only live through that block are numbered by their pseudo register.
- Guards inside inline helpers change the probabilities of branches and so the priorities of registers.

### GetTokens (w04, round 32, still open)

- A signed `<= 0` test on an early return in a late helper lowers that return further: 27 percent together with the 39 of the return.

### LevelObject::TestRay (w11, round 33, still open)

- `if (!(a && call())) {...}` in place of `continue` moves the cold call back to its place. Inline helper functions lose this effect.

### World::UpdateStreaming and Vehicle::Update (w01, round 29, both still open)

- A late helper whose guard returns directly raises a guarded call from 29 to 39 percent.

### AllInOneDefinition::Init (w16, round 29, still open)

- If a compare inside an expanded library function is turned, look at retail's own shared copies of that function. Here the copy for the
  game's allocator has the same order as the expanded code, and the engine's copy has the other one.
- With `-Os` GCC does not sort the operands of compares.
- Helpers that are expanded early leave no freed SSA names behind.

### DestructibleInfo::BackupGeometry (w13, round 34, still open) and ContactListener::PersistContact (w15, round 29, matches)

- GCC's predictor gives `<= 1` 27 percent. `> 1` together with an early return gives 37.
- An inlined call in front of a real call hides the real one from the estimate of the branch.
- Whether GCC duplicates a block can depend on rounding: it compares twice the frequency of the block with that of the edge.
- PersistContact matched in plain source two rounds after its branch hint was taken out, although the words first got worse. If a hint
  and another difference belong together, drop the hint and continue from the form without it.

### PhysicAttributes::CreateCollisionForTri (w09, round 32, still open)

- If retail has extra `add`, `mov` and `str` for the address of Y, `vector3d` may hold `T v[3]`, with every member indexing it. GCC then
  forms the address of `v[1]` separately. Here the unmatched instructions fell from 873 to 523. Named members mixed with indices are
  worse than either.

### GS3DStuff::draw (w06, round 27, still open)

- A getter that starts with a null test hides the call that follows it from the estimate of the branch.
- If two successors of a block differ by less than about 10 percent, the rarer one can become the fallthrough.

### ContactListener::ProcessBeginContact (w10, round 24, still open)

- A block that goes straight to the return gives the other edge 61 percent. A test behind that block cancels this.
- A call in front of a list's constructor gives its side 29 percent; behind the constructor it has no effect.
- A flag that is tested again raises the estimate of the block between the two tests.

### AIController::update and correspondTocl (w05, round 24, both still open)

- In a loop that runs down a stack, the first pass of value range propagation can prove `top + 1` nonzero and thread the edge of the
  `break`. The global elimination pass then moves a load. Testing `top != 0` at the bottom of the loop avoids the load's move.
- GCC merges a flag and an iterator with the result variables. A compare of them survives only if it is still a condition when the
  partial redundancy pass runs.

### Airplane::UpdatePhysic (w12, round 21, still open)

- Correction to round 20: the 39 percent of a late helper come from a call together with an early return, because the test ends the
  helper. With the same test in the caller they are gone.
- A block whose frequency is exactly x.5 is rounded up or down depending on the sums before it. Three blocks that are all one too high
  point to one earlier block.
- A form with fewer wrong words can be right only through another wrong estimate. Check the estimates, not only the words.

### LevelObject::TestRay (w11, round 34, still open)

- A visible call at the start of a block gives its branch 29 percent. A constructor whose arguments are calculated hides the call.
- `-fno-delete-null-pointer-checks` is not one of retail's flags: with it `LevelObject::Release()` no longer matches (368 bytes, retail
  360). Before a flag is taken over for one function, try it on the matching files of the same class.

### ContactListener::PersistContact (w15, round 29, matches)

- Two nested `if`s and one `&&` chain differ in the stack frame: the chain, even inside a helper that returns bool, gives 8 bytes less.
- The order of the assignments in a choice sets the registers. The order of two declarations can set the place of one load.

### AllInOneDefinition::Init (w16, round 30, matches)

- The operands of a compare follow the age of the SSA names. In a string assignment from a literal, the length is compared last if the
  result of `strlen()` gets its name later than the capacity and the position. This needs `operator=(const char *)` expanded late with
  `assign()` expanded early inside it, and a `length()` of the character traits that is expanded late too.
- To find such a cause, work on retail's smallest function that shows the same effect.

### GetTokens (w04, round 33, one word open)

- A late helper that is called behind a compound test does not lower the estimate of the tested block. Here `!skipEmpty || length > 0`
  had to stay in the loop, with only the token block in the helper; that gave `skipEmpty` the weight for its register.
- If many registers are exchanged, calculate the weight that one value needs. 180 wrong words had this one cause.
- Comparing expansion decisions at 64 places gives about 38 wrong ones by chance. A set is only better if it is clearly below that.

### Character::checkDestination (w02, round 22, still open)

- A helper that is still a call when the branches are estimated gives its branch 29 percent; the same code written out gives 50.
- Jump threading can leave merged blocks with a frequency that is far too low. Do not calculate with these values.

### Vehicle::getLodNodes (w03, rounds 28 and 29, matches)

- The block reordering lays its traces in rounds with falling limits. Two exit tests in a loop can push the block that leads to the
  exit under the limit of a round (here 141 against 151). Everything behind the loop then moves to the next round, whose lower limit
  keeps skipped blocks in line. Compare the "Trace n (round n)" lines of `-fdump-rtl-bbro-details`.
- If value range propagation removes a null test, the lower frequency of the removed branch stays behind.

### Vehicle::Update and World::UpdateStreaming (w01, round 30, both still open)

- A window for a frequency must come from a replay of all blocks, hot and cold. Windows from the cold blocks alone were wrong.
- A loop whose bound is counted by an earlier loop is unrolled later, and each copy gets the frequency of the edge into the loop.
- When a late helper folds a test away, only the probabilities of the remaining branches count.

### NativeGetString (w16, round 31, still open) and Vehicle::getLodNodes (w03, round 29, matches)

- The common subexpression pass skips a comparison whose operand shares a register with an earlier one. If retail has extra register
  copies in front of the second of two string releases, the second header had a register of its own.
- Helpers that are no larger than a call, such as `begin()` and `end()`, are always expanded early.
- A second condition in a loop's test splits the weight of the exit over two edges. This can move the blocks behind the loop.

### GetTokens (w04, round 34, matches)

- Explicit instances of `std::distance` and `std::copy`, which stand for other callers, make GCC expand the iterator difference late.
  The position in `_M_insert_aux` then gets a later name, and its compares have retail's order.

### WorldPart::updateBillboards (w09, round 33, matches)

- Plain nested source matched here: a nested `if` around a `continue` in place of one joined condition changes the estimates of the
  blocks behind it, and with them the floating-point registers.
- `vector3d` and `vector2d` with their components in an array, and a copy constructor that assigns them in order, are probably the
  original declarations. All 12 matching files that include `PhysicAttributes.h` match with either form.

### Moto::UpdatePhysic (w14, round 25, matches)

- A late void member of the form `if (drifting || !(m > a)) { if (drifting) return; <late call> ... }` gives 39 percent at the second
  test, while a block that both paths share keeps its estimate.
- A constant argument makes GCC clone a member that has other users, and the clone is expanded first.
- Nested ifs in place of `&&` in front of a call move the names of the early scalar replacement by one.
- Tools that compare instructions can miss a wrong constant in the pool (`0.3f * 0.8` is not `0.24`). Only trial decides.

### Vehicle::_processAccel (w12, round 22, still open)

- A block copy that jump threading leaves in front of the epilogue stops the last if-conversion pass for the blocks before it.

### AIController::update (w05, rounds 24 and 25, matches)

- Value range propagation threads jumps through an `if`, but not through a `switch`. A switch with one case on an int keeps a test whose
  result GCC could prove. A switch on `pointer != 0` avoids the 85 percent that GCC estimates for a pointer test. Both are fitted forms;
  docs/WORKERS.md has the limit.

### LevelObject::TestRay (w11, round 35, still open)

- A null test stays if the pointer is cast back from a base class at an offset: the cast brings a test of its own.
- A value that is used once moves into its store if both are in one block. The label of a constructor between them prevents this.

### NativeGetString (w16, round 32, still open)

- A constructor that is defined in its class is expanded early. Defined `inline` outside the class, with an explicit instance, it is
  expanded late.
- The copy rename pass joins temporaries of the partial redundancy pass only if they have one type. Two pointer types for the same
  address separate the calculations, because the partial redundancy pass no longer shares them. That is not the same as two registers
  for one shared value (w03, SpawnZoneTweaker). A cast of the finished address changes nothing.

### GS3DStuff::draw (w06, round 28, still open)

- A block with a share below 0.40 moves behind the end of the function. An early return in a helper that is expanded late gives 0.39.
- `i++` inside the argument of a call keeps the old and the new index alive.

### Character::pollForCover (w02, round 23, still open)

- Two instructions of equal priority are scheduled by their number, the lower one first. Such a difference is not an operand order.

### CharacterTab (w04, round 34, still open)

- If retail leaves one more call of a stream function than the draft, compare the sizes of the helpers with a build that uses the real
  headers. Here `setstate()` had to be expanded late; then the frame and the number of calls were as in retail.
- With `-fstack-protector`, char padding in an object moves the object inside the frame.
- GCC can replace a position by the counter of an earlier loop, and the compare then takes the counter's name. A late iterator
  `operator-` lets the position keep its own name (GetTokens).

### updateMaterials (w15, round 30), ProcessBeginContact (w10, round 25) and TrainManager::init (w07, round 30), all still open

- GCC sorts the operands of a compare again only when it folds the compare again. A conversion to a base class in the test of a loop
  causes that after the loop pass. An end iterator of the node's own type, declared first, avoids it.
- A late call in the second operand of `&&` gives the first test 29 against 71 percent.
- `_S_construct` of the string needs the library's comparison of the allocators.
- In `_M_check_len`, the clamp moves out of line if the code in front of it tests `== 0` (byte swap, as in Endian.cpp).
- A local pointer inside `getInstance()` can turn the operands of compares in its callers.

### Vehicle::Update (w01, round 31, matches)

- If a late helper returns a constant of 2 or more, this replaces the estimate of the early return: 0.67 in place of 0.61.
- Put the work that belongs to a result into the helper (here the end of the sounds and a flag), so that the caller only returns. This
  raised the entry's estimate, and the block reordering then no longer copied blocks below a tenth of it.
- If a form has surplus instructions, look for a second copy of a test before changing other things.

### DestructibleInfo::BackupGeometry (w13, round 35, still open)

- The order of the blocks and the stack slots together bound the frequency of a loop from both sides. That shows which percentages its
  guards can have.
- Extra moves in front of a call can mean that the called function returns a value.

### LevelObject::TestRay (w11, round 36, still open)

- An operand that is still in memory when GCC expands a sum becomes the second one. A copy in front of the sums puts the reads into an
  earlier block and prevents this.

### GPS::_createGeometry (w08, round 28, matches)

- If GCC expands only some of many equal calls, the growth limit stopped it, and the order of its queue decides which ones. The queue
  has to hold the same functions as in the original file: explicit instances in the right order, and the real body of another caller as
  `gnu_inline`, which emits no code.
- An explicit instance of an accessor with an assertion changes the frequency of the assertion's block.
- A call in a loop that is expanded late makes its block unlikely (29 percent). The rest of the loop gets hotter, and a value that does
  not change in the loop then gets a register.

### CCustomCuller::cullStart (w05, round 26, still open)

- The array form of `vector3d` also gives the addressing `frustum + 16 * index` for planes and removes surplus additions of 8.
- A quiet `fcmpzs` beside a signalling `fcmpezs` came from an `if` without `else` over a value that was set before.
- Moving repeated code into a member makes the file smaller for GCC and changes the frequencies. Other small calls, such as `size()`,
  can then be expanded.

### WorldPart::UpdateStreaming (w09, round 34, still open)

- A joined test that contains inline calls goes through a temporary, whose test GCC estimates anew at 50 percent. If the tests that
  follow stand in the same condition, this factor is gone.

### Application::Init (w12, round 23, still open)

- A static `std::string` keeps `~basic_string` in the inliner's queue without a copy of its own, because the file's initializer registers
  the destructor with `atexit`. Look for such statics in retail's initializer functions (here 0x4188ec for `Application::m_appSettings`)
  before you write an explicit instance as a stand-in.
- A late helper in a cold block stays a call.
- An allocation cost near zero in the register allocator's dump shows which estimate decides a spill.

### GS3DStuff::draw (w06, round 29) and GPSManager::drawGPS (w16, round 33), both still open

- A direct access to an array of fixed size bounds the turns that GCC estimates for a loop: `int[3]` gives four turns and a back edge of
  75 percent. A pointer cast hides the size.
- GCC copies the test of a loop in front of it only if the loop's head has a frequency of 10 or more.
- The partial redundancy pass numbers its loads and its PHIs in one order. If retail shows the opposite order, names were reused.

### Character::collisionWithVehicle (w03, round 31, still open)

- Small late getters behind a test do not lower its estimate, probably because GCC knows that they have no side effects. A call that
  should give 29 percent has to store something or to contain a call itself (not proved).

### TrainManager::init (w07, round 31, still open)

- Retail's separate copy of a function that is also expanded elsewhere shows which calls were still calls when GCC estimated the
  branches. A function of the same original file that still calls a library member is the other caller that makes GCC expand it late.

### CharacterTab (w04, round 35, still open)

- Two adjacent assignments of floats can share a cycle of the first scheduler. An integer between them delays a later move of an address.
- In a large unit, leaving out one function can change which calls are expanded at a third of the places. Such a count only means
  something if the unit is complete.

### DestructibleInfo::BackupGeometry (w13, round 36, still open)

- The conversion of a Boost pointer to bool in `if (pointer)` counts as two pointer tests: 0.85 * 0.85.
- The frequency of a loop follows from the tests on the way in. Calculate which percentages their product can have before you compile.

### ContactListener::ProcessBeginContact (w15, round 31, still open)

- A named flag that is joined with further tests (`isTrain && other && human`) lowers the estimates of everything behind it by one
  factor.
- Scaling a vector in two steps changes the order of the operands of its multiplications.

### SSegmentExt::CreateWallCollisionsList (w04, round 36, still open)

- Below a frequency of 10 GCC neither copies the test of a loop nor replaces its loads, and it calls the division for `/ 3`. If retail
  shows all three and the draft does not, an outer loop is missing.

### PhysicAttributes::GetRandomDestination and GetHeight (w10, round 26, both still open)

- `inline` outside the class together with an explicit instance gives a function that is still a call when GCC estimates the branches
  and is expanded later. The explicit instance is a stand-in and needs its comment.
- The order of the explicit instances decides which of several calls with the same price is expanded first.
- `&&` or `||` with a call inside creates a flag that is tested at 50 percent; nested tests avoid it.

### Character::getAttackableTarget (w03, round 32, matched)

- A constant result other than 0 and 1 on the path with the call gives that block 45 percent, and 39 without it.
- A second user of an inline helper in the same file can turn round the operands of a product. Try the function in the file of its
  neighbours before you search for another form.
- GCC leaves a late helper as a call if the block runs less than 0.1 times for each call of the function.

### SpawnDebugs::onSetValue (w12, round 24, still open)

- `size()` in the header of the inner loop gives the compare that names the counter first.

### GS3DStuff::draw (w06, round 30, still open)

- If the step of a loop is assigned in each branch (`object = ...` in both, not one shared return value), the loop has several back edges
  before the estimates, and its exits are counted accordingly.
- Two access paths to one field (through a pointer and through a local copy) stop GCC from merging calculations that use it.

### CCustomCuller::cullStart (w05, round 27, still open)

- If retail holds a stand-alone copy of a function that is also expanded in a large one, match the copy first: it is a small and exact
  test of the source of that part. `SViewFrustum::intersects()` gave the form of the corners: the nearest corner with `?:`, then the
  farthest, the box by reference.

### WorldPart::UpdateStreaming and PhysicAttributes::CreateCollisionForTri (w09, round 35, both still open; patterns not proved)

- The order in which two locals are declared can swap their registers (`end` in front of `start`).
- GCC joins the blocks of a helper that it expands early before it estimates the branches, so such a helper does not hide a call.

### TrainManager::init (w07, round 32, matched)

- GCC's constant propagation clones a member whose callers all pass the same constant (`.clone.0` in the inline dump) and counts the calls
  inside it as too rare. If retail calls the plain function, try `-fno-ipa-cp`, a fitted flag.
- An inlined function that nobody else needs is moved, and the calls inside it keep their own frequencies. A function that is needed
  elsewhere is cloned, and the calls inside it are scaled by the frequency of the call.
- `#pragma interface` in front of a class together with `used` on its inline member gives a late expansion without emitted code. It is a
  stand-in for the shared copy in another file and needs its comment.

### LevelObject::TestRay (w11, round 37, one word open)

- A getter that returns an enum, compared with a constant other than 0, gives 28 percent and can leave no trace in the code. It is a
  disguised branch hint and counts as the function's one hint.
- If a vector operator reads the vector before it calculates the inverse, the vector has the older name and becomes the first operand.
- Conditions like `direction.Z > 0` and `<= 0` differ for NaN: `le`/`gt` in retail against `ls`/`hi` show which one the source asked.

### DestructibleInfo::update and PVRTCDecompress (w16, round 34, both still open)

- An explicit `operator=` in place of the implicit one leaves more released SSA names for the partial redundancy pass. This gave the
  order of three sums in `DestructibleInfo::update`.
- From one build the end of the list of released names can be compared with retail for every possible length
  (`build/shared/nd.py`), so calculate the length that is needed before you search for a form.

### Character::pollForCover (w03, round 33, still open)

- With equal priorities in the scheduler, one step less in the chain of a competing constant turns the order of two instructions. This
  shows what decides, but it changes the constant's code as well.

### Which of two values gets its register first (w15, round 32, from ContactListener::ProcessBeginContact)

- If two values live at the same time and compete for registers, the allocator colours the one with the larger sum first. The sum runs over
  all references of the value; each adds the frequency of its block divided by 10, cut off, at least 1. The cost in the dump does
  not decide.
- So an exchanged pair of registers can be calculated: compare both sums, then look for a reference that stands in another block, or for
  a block whose frequency passes a multiple of 10. References in cold blocks still count 1 each.

### LevelObject::TestRay (w11, round 38, one word open)

- The shift that `build/shared/nd.py` calculates is wrong if a form changes both the released SSA names and the names that the partial
  redundancy pass takes. Compare the two dumps in that case.

### Character::checkDestination (w02, round 24, still open)

- `-fno-early-inlining`, a fitted flag as in `src/game/characters/CharacterPark.cpp`, gives retail's frame and the registers of the goal
  and of the PIC pointer. Helpers that only delay an expansion may be unnecessary with it. Small test helpers change the block order.
- An outer condition that is held in a variable puts the address of `position` on the stack.

### DestructibleInfo::BackupGeometry and Character::canSeeTarget (w13, round 37, both still open)

- A lock can hold a plain pointer, add its reference and report the missing object in one test. This moved a cold report out of the way
  where no combination of the guards could do it.
- Constants in the ratio 4 : 2 : 1 together with a repeated test mean that an inline getter was called twice for a square
  (`range() * range()`).
- The priorities in the dump of `-fdump-ipa-inline` give the growth limit that is needed directly.

### Character::getProperty (w14, rounds 26 and 27, matched)

- A conditional expression and `if`/`else` with the same two values get different estimates (39 percent against 29 for one test). In a
  large `switch` this decides the order of many cold blocks far away: one case corrected 188 words.
- Reload takes its registers in turn from one list for integers and floats, in the order of the source. If two float registers are
  exchanged in a `switch`, a case that needs a reload stands at another place in the source.
- `-fno-early-inlining` does not belong to every function of Character: it is worse here.

### PhysicAttributes::CreateCollisionForTri (w09, round 36, still open; patterns not proved)

- A constructor that is expanded behind a statement that stays splits the block. A call behind it is then no longer in the block that
  the call heuristic looks at.
- Nested tests with one common exit share the cleanup of the objects.

### FillIAPArray (w07, round 33, still open)

- Compare every copy of a library function that the draft's object emits with retail's copy of it (`build/shared/lib.py`). The constructor
  `gameswf::String(const char *)` lacked a null test this way, which no comparison of the large function had shown.

### A guard that is repeated in a helper (w14, round 27, from Character::getProperty)

- A null test that is repeated inside an inline helper, which guards its own pointer, leaves no instruction, but the blocks behind it
  keep its 85 percent. 24 * 0.85 * 0.29 gave the frequency of 6 that the order of the cold blocks needed. It is a fitted test and needs
  its comment.

### SpawnMgr::GetValidPosition (w08, round 29, still open)

- An `int` guard that is compared with 1 gives 28 percent. It is a disguised branch hint and counts as the function's one hint.
- If the frequencies of the edges into a PHI do not add up to the block's, GCC gives the missing part to the first argument.
- A trace ends in front of a loop if its block has only 5 percent of the entry's frequency.

### The order of spill slots (w11, round 39, from NativeGetMissionInfo)

- Values that are spilled get their slots in the order of the same sum: over all references the block's frequency divided by 10. The
  order in which they were spilled does not matter. So two exchanged slots can be calculated in the same way as two exchanged registers.

### SSegmentExt::CreateWallCollisionsList (w04, round 37, still open)

- GCC divides the 9 percent of a loop's exit among all exits, with at least 2 percent for each. So many exits lower the frequency inside
  the loop: nine nested tests that leave it gave ten exits and brought the inner loop from 13 to 9, below the limit of 10.

### InGameAppStore::Update (w01, round 32, still open)

- If two cases of a `switch` end in the same real test, a helper that holds this test and is called by both divides the frequency between
  them. The arm that is removed later has to end inside the helper; otherwise equal ends are merged in another order.
- In `a && call()` the result goes through a bool. The call then does not count for the estimate of the test, also not in an `else` arm.

### CCustomCuller::cullStart (w05, round 28, still open)

- A surplus copy of a pointer can come from the colouring of registers alone; the weight of an earlier loop decides it.
- A constant that is chosen through a reference parameter with a default value is folded only after inlining. This changes what is
  expanded elsewhere.
- The declared bound of an array sets the turns that GCC assumes for a loop over it, so several bounds can be compared with retail.

### PhysicAttributes::GetRandomDestination (w10, round 27, ten words open)

- A distance that is stored in a local and compared twice in nested tests gave the growth of the vector the frequency that retail's
  order needs.
- `vector3df best; best = vector3df(0, 0, 0);` and an initialisation in one step give the vector other registers.
- `.base()` in the test for an empty vector changes the order in which constants are copied.

### A switch with one case (w01, round 33, from InGameAppStore::Update, matched)

- An `if (value == 5)` combines GCC's estimate for a comparison with a constant (28 percent) with that of a call behind it (29), which
  gave 13.7 percent. A `switch` with one case has no estimate for its constant, so only the call counts. On a real value this is a
  fitted form and no hint. Read the percentage from the dump before you calculate; do not assume 29.

### ContactListener::ProcessBeginContact (w15, round 33, still open)

- `build/shared/colour.py` calculates the sums that order registers and slots (`--reg`, `--live`, `--least`).
- The rounds of the block reordering have limits (500 of 1,000 in one of them). Blocks close to such a limit decide ties much later in
  the function, so look at the blocks on both sides of it first.

### GS3DStuff::draw (w06, round 31, still open)

- A long `||` test in an inline function gets 50 percent at its first branch, and not the 71 of a branch in front of a call. This put all
  blocks of a function of 16,024 bytes into retail's order.
- The first object of a list as the loop variable itself (no second variable for it) saves a register.
- The pass that chooses induction variables takes the SSA name that was released last; this decides the operand order of a comparison.
- If two spilled values have equal sums, the one with the lower pseudo number gets its slot first.

### Vehicle::_processAccel (w03, round 34, still open; not proved)

- The last if-conversion pass turns at most 5 instructions into conditional ones, 10 with an else branch. Retail's function looks as if the
  limit were 3 there, and no value of `-mtune` or `-mcpu` that was tested gives that. So the blocks were probably longer at that time.

### PhysicAttributes::CreateCollisionForTri (w09, round 38, still open)

- Of a loop's exits only those on the path that stays in the loop count for its share. Tests of the counter get 12 to 17 percent and
  shorten the estimated loop as well, so the measured frequency can be half of what the exits alone give.

### Character::canSeeTarget (w13, round 38, still open)

- A colour that is passed by reference is built in one piece; one that is passed by value is built from its four parts.
- `-fno-early-inlining` is worse here as well, as in `getProperty`.

### How GCC combines two estimates of one branch

- Two estimates p and q of the same branch become p*q / (p*q + (1-p)*(1-q)). Examples: 28 (comparison with a constant) and 29 (call
  behind the test) give 13.7 percent, as measured in `InGameAppStore::Update`; 69.8 and 72 would give 85.6, 69.8 and 61 78.3.
- So a wrong percentage can mean that one of two estimates is missing. Read both from the dump before you calculate.

### DestructibleInfo::update (w16, round 35, still open)

- If two values that compete for a register have equal sums, the one with the lower allocno number (`a12(r345)` in the `.ira` dump) gets its
  register first. Allocnos are often numbered from high pseudo numbers to low ones, but not always, so read the number in the dump. For spill
  slots the lower pseudo number comes first, see `GS3DStuff::draw`. Each level of inlining seems to reverse the order of the pseudo
  numbers (not proved).

### GPSManager::drawGPS (w14, round 28, matched) and PhysicAttributes::TraverseKDTree (w09, round 39, still open)

- Two blocks at the end with equal frequencies: a null test around the whole later `if`, which GCC removes, lowers its block to about 85
  percent. Inside the condition or around the call alone it gave another size. It is a fitted test.
- The tree passes merge two equal comparisons only if their results have the same type (`int` against `bool`).
- `||` with an inline call leaves a block with an old frequency; nested tests with `continue` avoid that.

### CStreamTextureManager::UpdateStreamTexture (w11, round 40) and Airplane::UpdatePhysic (w12, round 25), both still open

- `first == last` repeated before an `isEmpty()` with two returns lowers the block for the empty string (188 to 28 here); a second
  `!isEmpty()` in the test for null lowers the error for null (47 to 23). Both are fitted tests.
- The hottest loop sets the scale of all frequencies, so it also decides how values that end in .5 are rounded. If one block is off by one,
  look at the header of the hottest loop.

### PhysicAttributes::GetRandomDestination and GetHeight (w10, round 28, both still open)

- In the growth of a vector the library's `begin()` between `_M_check_len()` and the allocation ends the block. Without it the first block
  of the growth keeps the frequency of `push_back()`.
- A null test whose null side goes straight to the return gives 90 percent for the other side, and not 85.
- The parts of a split vector are copied in the order of their SSA names in the header of the loop.

### SpawnMgr::GetValidPosition and SpawnMgr::Update (w08, round 30, both still open)

- `if (object && isKindOf(...)) return true; return false;` gives the null test 70 percent, the form with an early return 78.
- In a helper that is expanded early GCC folds comparisons again and puts the older SSA name first.
- A helper that takes counters by reference changes the numbers of the SSA names and can remove moves at the joins of blocks.

### Character::checkDestination (w02, round 25, still open)

- With `-fno-early-inlining` getters are still calls when GCC estimates its branches, so a test that is followed by a getter drops to 29
  percent, and blocks and registers move. The flag helps this function only: `Update`, `collisionWithVehicle`, `getClosestVehicleFrom` and
  `pollForCover` of the same class are far worse with it. So it is a fitted flag here.

### DestructibleInfo::BackupGeometry (w13, round 39, still open)

- In `n != 0 ? allocate(n) : 0` the block for 0 is the side without a call and gets 71 percent, or 61 if the function around it is expanded
  late. The 29 and 39 belong to the side of the allocation.
- The library's `begin()` in the growth (see `GetRandomDestination`) brings that block from 685 to 46, so start ranks before bytes.

### PhysicAttributes::GetHeight (w10, round 29, matched)

- A block whose only successor is the return block also counts as an early return, even with a call in it, so the test in front of it gets
  90 percent. A helper that guards its own pointer and returns a default value ends its null side inside the helper, and the estimate for
  a pointer (85) is left. Two null tests of a record, both fitted, gave the frequency that the sum's block needed.

### CCustomCuller::cullStart (w05, round 29, still open)

- `if (a && (b = member) != 0)` gives other registers than two nested tests.
- A loop that moves into an inline member gives its counter the older SSA name, which turns the operands of its comparison.
- A single `return value` at the end lowers a nested test from 38 to 28 percent and changes no instruction.

### CStreamTextureManager::UpdateStreamTexture (w11, round 41, still open; not proved)

- The pass that copies loop headers gives the limit of a loop a new, higher SSA number. A limit that is held in a local keeps its low one,
  which turns the operands of the comparison.

### getClosestVehicleFrom and PhysicAttributes::GetTriangleFromPos (w03, round 35, both still open)

- `build/shared/colour.py` prints the sum of references that usually decides the order. The "MEM" costs in the `.ira` dump are a second key:
  where the two differ, the order followed the sum 219 times and the costs 76 times (w15, round 34). Neither is certain, and the tool warns.
- A comparison of two pointers by their difference in bytes turns the operands.
- The copies of an unrolled loop have rising frequencies, tests that are written out have falling ones. This tells the two apart.

### Character::collisionWithVehicle (w01, round 34, still open)

- `a && call()` followed by a second test of `a` adds frequency to the arm of the second test, through jump threading.
- Retail keeps only the first copy of a library function in the link. A copy far from the function's own code shows how that other file was
  compiled, and not necessarily how this one was.

### PhysicAttributes::TraverseKDTree (w09, round 40, matched) and DestructibleInfo::update (w16, round 36, still open)

- An early return in an inline helper keeps the 29 percent of a call for the test in front of it, and this decided the registers of the
  loop. A step inside a loop's own test (`m++ < count`) makes GCC predict the exit of the inner loop.
- A test through Boost's conversion to a member pointer changes the frequency of a cold report and leaves the block beside it alone.

### CreateWallCollisionsList (w04, round 38) and FillIAPArray (w07, round 35), both still open

- Box2D's `b2Shape()` stores type -1, and this constant then stays in a register for other uses. A store that GCC deletes late can leave its
  constant for other stores.
- Of two divisions by the same value the one where the divisor dies is scheduled first.
- `always_inline` changes the order of `fcmps` operands, since it changes SSA numbers.
- libstdc++'s `assign()` takes both allocators from `get_allocator()`; its test falls from 89.9 to 78.3 percent with that.
- Whether the estimate for a call counts depends on a named variable or a temporary in front of the call.

### Vehicle::SetUv (w03, round 36, matched)

- If block A has to come before block B, ask also whether B is too high. Thirty rounds had looked only for a way to raise A.
- An explicit instance of a whole pointer class (`template class boost::intrusive_ptr<T>`) makes its destructor late as well. The null test
  in it then gets the estimate for an early return too, and the null side falls from 15 to 10.1 percent.
- Two blocks with equal frequencies can change places through a change elsewhere, because the order of insertion decides.

### GS3DStuff::draw (w06, round 32, still open)

- `flag = flag || test()` in a loop without an exit keeps the flag in memory and reads it in each pass; an `if` that sets it does not.
- Of values with equal costs that may be spilled, the one with the lower allocno number is set aside first and coloured last.
- GCC merges equal ends of blocks only if at least five instructions are equal.
- The order in which named points are created (corners, then the centre, then the middle) decides registers over a whole section.

### PhysicAttributes::FillPointsFromZone (w09, round 41, still open)

- Two nested loops of three passes each make the innermost test 12 times as frequent as the block around them, and not 16. If GCC unrolls
  them completely, only the estimates stay. Retail must show a reason for such loops; here it does not.

### CStreamTextureManager::UpdateStreamTexture (w11, round 42, still open)

- `used` on a small inline wrapper, here `compare()`, keeps its call visible while GCC estimates. Behind a comparison of a character 28 and
  29 percent then combine to 13.7, about half of what stood there before.

### updateWaitingToBeBoundTextures and ComputeColorOffsetMatrix (w15, round 34, both still open)

- `-ftree-vectorize`, which `-O3` contains, turns a counting loop so that it counts up to -1.
- Folding puts the lower SSA number first. Rows that are read in the outer loop, with sums from loops over the elements, turn a product.

### World::UpdateStreaming (w07, round 36, still open)

- GCC joins a block with the code behind it and keeps the frequency of the first one. So a cold copy of a block makes the code behind it
  cold as well, and an assertion can leave the line for that reason alone.

### DestructibleInfo::update (w16, round 37, matched)

- A member function that is expanded late takes the address of its object. GCC then splits a local smart pointer late and uses about 100
  more SSA names, which turns operands far away. A late static helper that gets the pointer by value has the same estimate and avoids it.
- The lock that matched takes its reference first and then tests the pointer through Boost's conversion, with the report written out.

### SpawnMgr::Update (w08, round 31, matched)

- `if (A || B) continue;` in place of a nested `if` corrected the registers of the whole loop (106 to 18 words).
- A product in a `const int` of its own decides which operand of `fmacs` is the accumulator.
- If two values have equal weights, the order of their declarations decides their stack slots, and not the order of their calculation.

### CCustomFileSystem::addCustomPakArchive (w01, round 35, still open)

- VRP follows a `bool` back to the comparison that made it; DOM knows only the `bool` itself. So a null pointer that is tested through a
  `bool` stays hidden from DOM, until `forwprop3` folds the comparison into the last use that is left.

- (w11, round 43) If an inner loop is the hottest part of a function, the test in front of it scales the whole outer loop: a higher share for
  the way into the inner loop makes all other blocks of the outer one colder. For `!= 255` (72) an early return on the other path gives
  80.1 percent, a call there 86.3, and both together 90.8.

### CCustomCuller::cullStart (w05, round 30, still open)

- GCC leaves a call unexpanded in a block that is rare beside the deepest loop of the function itself.
- Boost's `dynamic_bitset::test()` has an assertion. If retail has none at such a place, the source is probably `bits[id]` with its proxy.

### NativeGetSkillBonus (w03, round 37, matches with three fitted tests, so still a draft)

- A fitted form can itself create the condition that the next one has to meet: the `switch` in `_M_copy()` lowered the limit for another
  block from about 4,029 to 3,812. So take the older fitted form out first, and calculate the window again.
- Between branches of nearly equal frequency GCC keeps the order of the source.

### NativeGetOutfitTooltips (w10, round 30, matched) and CreateWallCollisionsList (w04, round 39, still open)

- Placement new in `push_back()` marks the end of the vector `no-tbaa` in the points-to analysis (`-fdump-tree-alias-details-alias`). The
  tree passes never exchange a marked pointer with an unmarked one, so VRP finds that two are equal and replaces nothing.
  `--param max-fields-for-field-sensitive=0` removes the difference; it is a fitted flag.
- `!(a == b)`, `.base()` or a loop with plain pointers removes the last register copy that `a != b` can leave.
- The first forward propagation of RTL puts in registers and constants only, so `&object` plus an offset stays in two instructions.
- Conversions of integers in inlined helpers change the SSA names that PRE uses again, and with them the operands of `fcmps`.
- A shape type of -1 that the constructor of `b2Shape` stores replaces the flag `-fno-gcse` in `SSegmentExt::MakeWallCollision`.

### Character::canSeeTarget (w07, round 37, still open)

- GCC copies a small block to the jumps into it when such a jump has a frequency of 1,000 or more. A surplus copy can so be avoided by a
  helper that lowers the frequency.
- A colour as a union of its four bit fields and one whole number is built with other instructions than one with the bit fields alone.
- The inliner refuses a call that grows the function only if its block has a frequency below a tenth of the entry's.

- (w11, round 44) GCC sees that an empty function has no effect, so a call of it does not count for the 29 percent of a call.
- The destructor of a string temporary in the other path does count, but it leaves a second copy of its code.

### The constructors of SpawnZoneTweaker (w08, round 32, still open)

- GCC's allocator handles a loop as a region of its own, but a value that lives outside as well also counts the conflicts of the loop. In
  retail an address is on the stack in the loop, in r4 behind it, and calculated into r4 on the path around it. One variable cannot do
  that, so the source probably has two, and GCC joins the two of our draft.

### DestructibleInfo::BackupGeometry (w13, round 40, still open, two words left)

- If a comparison of pointers uses the wrong one of two equal values, probe `-fno-tree-dominator-opts`. Here dom2 replaced the old end of a
  vector by its end of storage, and a register was missing for a whole section. The flag shows the cause; see also the `no-tbaa` marks in
  the section on NativeGetOutfitTooltips.
- A late `size()` in `reserve()` turns the operands of its comparison.

### NativeGetSkillBonus (w03, round 38) and Character::Update (w01, round 36), both still open

- A check function that is expanded late at the start of a guarded block adds the estimate for a call: 85 percent becomes 69.8.
- `last - first == 0` is folded to a comparison of the two pointers.
- cse1 can give a register the value 0 from a branch on a bool, if an `int` made from it is copied and the copy is used on both sides of
  the branch. Otherwise the copy is folded earlier.
- One more instruction in front of a compare, such as a conversion to `unsigned char`, stops the jump bypass of gcse.

- (w11, round 45, UpdateStreamTexture) A search that is expanded late counts as a call in the estimates, whatever its loop does.

### PVRTCDecompress (w09, round 42, still open)

- Each level of inlining reverses the order of the locals. Where the sums of two values are equal, that order decides their stack slots.
- The number of SSA names that are released can be calculated exactly from the length of the list of free names.

- (w05, round 31, CCustomCuller::cullStart) Copying a whole iterator frees SSA names and turns the operands of later comparisons.

- (w16, round 38, NativeGetString) `beq` after `cmp r2, #0` for a test `> 0` shows that vrp ran on the original's test. Without it GCC
  writes `ble`.

- (w13, round 41, DestructibleInfo::BackupGeometry) The names that PRE makes behave as unmarked, so a `no-tbaa` mark does not protect a
  value that PRE has replaced. The marks do not explain this function.

### FillIAPArray (w10, round 31, still open)

- Only an inlined `operator new` that receives the place sets the `no-tbaa` mark, whatever the type and the other arguments are. A cast
  through `void *`, a helper that returns `void *` and a plain assignment do not.
- Reload takes the registers for spilled values in turn, along the chain of blocks. Two reloads that differ only in the register can so
  follow from another end of the chain; put the blocks right first.

- (w09, round 43, PVRTCDecompress) Merge a helper that returns results through pointers into its caller as a test. If the code changes much,
  because the results become registers earlier, the original had the helper.

### GS3DStuff::draw (w06, round 33, still open)

- A point passed by value whose members are assigned one by one loads x before y.
- The inliner's copy of a function reverses the order of its temporaries and can turn a comparison. If retail has neither reversal, the
  lines stood in the function itself.

- (w05, round 32, CCustomCuller::cullStart) Two copies of a block with assertions are not joined if only one of them is hot, because the
  texts come from the pool in the cold copy and from the stack in the other.

- (w01, round 37, Character::Update) cse gives a register the cost 0, so it writes a known 0 as a copy of any register that is known to be 0.
  A `mov rN, #0` in retail therefore means that no register was known to be 0 there.
- gcse1 treats a register that failed a `!= 0` test as 0 in later blocks.
- A constant 0 in one arm lets PRE move a conversion out of the common block.

### getClosestVehicleFrom (w15, round 35, still open)

- A condition that is merged into one value loses frequency when its jumps are threaded, and the block behind it then counts less in the
  sums. Separate tests with `continue` keep it.
- `build/shared/colour.py` takes the frequencies from the cse2 dump (`-fdump-rtl-cse2-details`), has `--loop N`, and marks ties.

### ScriptManager::loadScriptFile (w04, round 40, still open, two words left)

- A test with its own `break` at the head of a loop, in place of one more `&&` in the loop's condition, makes two loop exits of 9 percent.
  The loop then weighs less and the blocks outside it more, which can put stack slots right.
- postreload takes a register that already holds the needed constant, even one that is left from an unrelated test just before.

- (w09, round 44, PVRTCDecompress) The copies of an unrolled loop take the released SSA names first and new ones after that. New names fall
  within a block of PRE's list, while old ones can rise.

### CCustomFileSystem::addCustomPakArchive (w16, round 39, still open)

- A block that two failures share: if both lead to a second test whose result is known, such as the -1 that a helper returns, vrp1 sends
  both past the test into one copied block. The copy is made after `mergephi` and keeps its PHI nodes, so dom does not thread one of the
  failures to a return of its own.

### PhysicAttributes::GetRandomDestination (w03, rounds 39 and 40, still open, two words left)

- The first VRP pass renames the values that leave a loop and takes names that copy propagation has freed. That does not decide the order
  of the copies here: with the wanted VRP names the bytes stayed the same. The copies leave SSA in the reverse order of the PHI nodes,
  and that order follows the older names that the early SRA gave.
- Inlined tests leave PHI nodes with one argument. `dce1` frees their names, and PRE uses them again in the order of the text.

- (w07, round 38, Character::canSeeTarget) A block of one instruction with two predecessors always forms a trace of its own.
- A helper that assigns X, Y and Z of a local vector one by one stores each part before it calculates the next. `operator+` and
  `operator-` through the constructor calculate all three first.

- (w11, round 46, updateWaitingToBeBoundTextures) Before you take a new form of an inline destructor or of a release function, compare the
  copy that retail emits of it. If that copy has another order of blocks, the form is wrong even if the open function gets nearer.
- At -O3 an extra step of PRE keeps values in registers that -O2 reads again in a loop's test.

- (w12, round 26, Airplane::UpdatePhysic) A call behind a test always adds its 29 percent to the estimate of that test, so 27 or 28 percent
  cannot stand alone there; together they give 13.7.

### CStreamTexture::updateMaterials (w13, round 42, still open, one word left)

- vrp1 can fix the order of a comparison through the names that it makes for values that leave a loop. Later passes may put in other
  values without sorting the operands again.
- Copies in functions that are expanded early are gone before that pass. Only functions that are expanded late reach those names.

### LevelObject::TestRay (w08, round 34, matched)

- Names that are released together come back in the reverse order, and `build/shared/nd.py` is not reliable inside such a group. Compare
  the names that the dumps of several variants really use.
- PRE hands the released names out in the order in which the loads appear, so the order of the loads in the source decides which value
  gets which name. Reading a pointer's target once into a local takes one name more.

- (w16, round 40, addCustomPakArchive) `moveq r3, #1` in the growth of a vector: the length has to read `last - first` again for each use,
  like a repeated `size()`.
- In the growing path of `push_back()` vrp1 puts the limit in place of the position, as in retail, but dom2 turns every use back. Retail
  keeps both names. DestructibleInfo::BackupGeometry has the same difference, so the cause is probably the form of `push_back()`.

### SaveGame::LoadValueFromFile (matched) and ContactListener::ProcessBeginContact (still open), w14, round 29

- Equal cases of a `switch` that share one body in retail can be separate in the source. Cross jumping joins them only after the blocks
  are placed, so the blocks need the frequency of separate cases, and the order of the cases decides which copies are joined.
- A trace that is glued to its predecessor says nothing about the order in the heap.
- Reload gives out scratch registers in turn, in the source order of the blocks.
- A null test in an inline helper that is called within a test of the same pointer lowers the block by 15 percent.

### Character::collisionWithVehicle (w01, round 38), GS3DStuff::draw (w06, round 34) and NativeGetProgressInfo (w09, round 45), all still open

- A bool that is tested twice keeps 50 percent in place of a pointer's 85.
- `sqrtf` counts as a call in the estimates unless `-fno-math-errno` is set.
- Stack slots follow the order of the declarations. Late expansion reverses the temporaries of nested calls.
- A free register can also be avoided because a neighbour that has no register yet prefers it. Look for neighbours that come later in the
  `.ira` dump. No case here proves this one yet.

- (w13, round 43, updateMaterials) A vector's new length that is built in two steps frees names before PRE, but it also lets GCC thread the
  later test for 0.
- (w07, round 39, canSeeTarget) An early return inside a null test (`if (object) { if (...) return visible; ... }`) gives the main path a
  higher frequency than the nested form.

### NativeGetSkillBonus (w03, round 41, matched)

- To change PRE's names without a fitted test, move a test that exists already into an inline bool function with two returns
  (`if (test) return true; return false;`). Its result leaves PHI nodes with one argument, `dce1` frees their names, and PRE uses them again
  in the order of the text. Two such functions, `isArray()` and `isAllocated()`, were needed together here.

- (w04, round 41, WorldPart::UpdateStreaming) A state compared with a nonzero constant together with an early return gives 80 to 20.
- sched1 puts the `mov` of an argument in front of a `ldr` if the source register of the `mov` dies there.

### Why dom2 forgets that two values are equal (w16, round 41, from the dumps of the matched PlayerCustoms::SetBonus)

- The dominator pass records an equality such as `limit = last` on a stack with one marker for each dominator level. When it threads a
  jump over a block's only edge or false edge into a block that has several predecessors and a test, it removes one marker too many. The
  record is then lost early, and the later uses keep their own names, as in retail's growing path of `push_back()`.
- So the number of blocks and levels behind the test decides it, and not the marks of the points-to analysis: both names have the mark
  `no-tbaa` here. Write the calls as the library does. A temporary allocator in front of `construct()` leaves an empty block, while
  a call through the vector's own base does not.
- (w05, round 33, DestructibleInfo::BackupGeometry) A `switch` on a test hides the equality from dom2, but vrp of GCC 4.4 then learns
  nothing from it either. forwprop folds a bool with a single use back into the test.

### getClosestVehicleFrom (w15, round 36, still open, one word left)

- If two tests read a member through a pointer expression, the tree passes move only the address, and an RTL pass moves the loads. The
  address then keeps the register of the first test.
- With equal sums the value with the lower allocno number gets its register first.
- `build/shared/colour.py` gave wrong results for functions with loop regions for part of 2 January 2027. It is corrected; run it again
  if a conclusion rests on an output from that day.

### FillIAPArray (w10, round 32, still open)

- Blocks of equal frequency follow the order of their edges in the heap. Jump threading of a stored flag sets that order: an inlined
  function that stores true and then false on `!= 0`, and two separate `if`s on its result, put three mirrored pairs right.
- A copy of a value into a local in front of its test (`const size_t start = found;`) can turn the operands of a later addition.

- (w11, round 47, updateWaitingToBeBoundTextures) A pointer to a derived class that is passed as a pointer to its base adds a null test if
  the base is not at offset 0. That changes the estimates and costs two instructions.

- (w04, round 42, WorldPart::UpdateStreaming) Before you fit an estimate to the order of the heap, check that the edge with the new value
  still lets the trace end where retail's ends. The replay of the heap does not build the traces again.

### CStreamTexture::updateMaterials (matched) and GPS::_filterPath (still open), w13, round 44

- In the growth of a vector, `length = size() + larger(size(), size_t(1))` with a constant for the count, and then
  `length < size_t(finish - start)` with the size read anew, turned three comparisons at once. Either of the two alone did not.
- GCC 4.4.3 predicts `x < 0` as unlikely and does not fold `a - b < 0` into a comparison of `a` and `b`.

### Character::canSeeTarget (w07, round 40, still open)

- A call such as `getInstance()` inside a helper is expanded into the helper first. Its low frequency in the caller then no longer
  protects it from the expansion.

### ContactListener::ProcessBeginContact (w14, round 30: the bytes match, but with too many fitted tests)

- Reload gives scratch registers in turn, in the order of the blocks. Jump threading puts copies of join blocks at the end of the function,
  and a copy merges with the block behind it. That moves the block in this order and changes its scratch register.
- Several tied pairs late in the heap can hang on one tie much earlier. Look for the first one before you change the later ones.
- A small helper is expanded before the branches are estimated, so it gives no estimate for a call.
- (w15, round 37, Character::getClosestVehicleFrom, matched) Tests behind a loop can set the order of the operands inside it, because the names
  that they release feed PRE. An early return in `isNearer()` and the helper `isHit()` behind the loop were needed together.
- (w05, round 33, DestructibleInfo::BackupGeometry) An example of the lost dom2 record: a written copy constructor in the vector's iterator,
  `iterator(const iterator &other) : current(other.current) {}`, lets the block behind `_M_check_len()` merge. That is one dominator level
  less, the record of the equal ends is lost, and the second copy starts from the end of storage as in retail. No compiler flag is needed.
- (w04, round 43, WorldPart::UpdateStreaming) The estimates inside a predicate that is expanded late do not reach the block behind its call.
  That block keeps the estimate of the caller.

### Character::collisionWithVehicle (w01, round 39, matched)

- GCC expands the last calls of an inline function whatever their frequency if the function then disappears. So a file with enough calls of
  a helper (eight here) needs neither `used` nor a changed limit for unlikely calls. In a file with one function these two stand in for it.
- A getter with an early return for the empty case (`if (doorCount <= 0) return 0;`) gives the two successors of its test in the other order.
  That reverses a tie between two blocks of equal frequency further on.
- (w07, round 41, Character::canSeeTarget) GCC expands nested late helpers in the order of growth divided by frequency. One more argument
  can reverse that order. A helper that is no larger than a call is expanded before the estimates, so its early return gives no estimate.

### Character::checkDestination (w02, round 26, still open)

- `if (!ray) { if (side)` gives the inner block another count than `if (!ray && side)` does (55 against 65 here).
- A helper with `if (!a && b) return false; return true;` turns the order of the two branches.
- A copy of a vector, less another one, with Z cleared afterwards, decides the order of the reloads.
- `used` on two small helpers did the work of `-fno-early-inlining` for the whole file.

### GPS::_filterPath (w13, round 45, still open)

- With `-fPIC` GCC 4.4.3 does not expand an external function that is not declared inline. Tiny inline functions are expanded before the
  branches are estimated, so they give no estimate of their own.
- Two estimates are combined only within one branch. A predicate that is expanded late leaves two branches, and threading keeps the estimate
  of the first.

### NativeGetProgressInfo (w04, round 44, matched)

- If copyrename joins one of two equal sums with the variable that it is assigned to, the register of the other is lost. Give both sums the
  same other type (`static_cast<const void *>(text) + size`) and cast only the destination back. PRE then still sees them as equal, but
  copyrename cannot join them, because the types differ. Retyping only one of the two does not help.

### More on the order of the blocks (w14, round 31, and w12, round 27, both functions still open)

- Before you add a fitted test for an estimate, try two real tests in one condition (here `objectFlags` and `isHuman()`), and a test of an
  outer pointer joined with the next one. In `ProcessBeginContact` these replaced three fitted tests without a change of the registers.
- A late helper for a real question (`isOperated()`: has a driver and is not destroyed) doubled the count of the block behind it in
  `Airplane::UpdatePhysic`.
- A block that jump threading has copied stands last during reload. Reload hands out its registers in turn, so all later ones shift by one.

### Character::Update (w01, round 40, still open)

- A lone `mov rN, #0` in front of a shared test can come from the pass `init-regs`, which runs after cse2 and zeroes a register that is used
  without a value. The source then has a flag that one path does not set.
- `ce3` does not turn a branch into a conditional move if the block falls through into the common test (`find_if_case_1`). So the place of
  the block decides whether the branch stays.

### CCustomCuller::cullStart (w11, round 48, still open)

- In `a && b` the test of `b` loses the estimate for a call behind it. Two nested `if` keep it.
- This compiler does not predict `goto` and `continue`. Only returns count.
- After the registers are given, the death of a source register no longer matters to the scheduler. Then the number of dependents decides.

### DestructibleInfo::BackupGeometry (w05, round 34, still open)

- `--param max-jump-thread-duplication-stmts=2` keeps a null test that dom1 threads away otherwise. Two matched functions of this class need
  the same flag, so try the flags of a class's matched files before you search for new ones.
- The mark `no-tbaa` can keep a copy of a pointer alive. Its block is then merged and not removed, and passes on its frequency.

### Both ends of a growing vector stay apart (w16, round 42, CCustomFileSystem::addCustomPakArchive, still open)

- Two things together keep the old end and the end of storage apart as in retail: a written copy constructor of the iterator, with `begin()`
  and `end()` returning the iterator, and the allocator called through the vector's own base. Each alone was not enough here.
- An inlined constructor leaves a block that GCC never merges, because constructors on ARM return `this`.

### PhysicAttributes::GetRandomDestination (w03, round 43, matched)

- The early scalar replacement (`esra`) numbers the parts of a local class object with the names that `forwprop1` and `ccp1` have freed.
  These numbers decide the order in which the parts are cleared or copied later.
- A small helper is optimized before it is expanded, so the names of its addresses (`&x->layers`) never reach the caller's list of freed
  names. An inlined comparison of two iterators adds names there. So a helper takes names out of the list and an iterator puts some in.
- The list can be replayed from the dumps of `forwprop1`, `ccp1` and `copyrename1`. The replay predicted the match before it was built.
- (w01, round 41, Character::Update) Two equal arms of a test are merged after the registers are given, and then the test disappears. Its only
  trace is that the tested value stayed live longer. Such a test counts as a fitted test.

### SpawnMgr::GetValidPosition (w08, round 35, still open)

- The place of a cold block depends on the count of the entry and not only on its own. Here a block stays in its chain at entry counts of 278,
  316, 327 and 443, and moves to the end at 234 or less and at 322 and 323. Measured in this function only; the cause is not proved.

### NativeGetMissionInfo (w04, round 45, matched)

- A pointer that is received as `const void *`, tested, converted and tested again keeps the second test until after the estimates. The code
  behind it then counts 85 % times 69.8 % of the block in front. The conversion keeps the first block alive, so that one keeps its own count.
  It is a fitted test. `a && b` on plain values, a second test without the conversion, and `&p->member` are folded too early.
- Spill slots follow the sums of references, so the count of a late block can decide the order of two large locals on the stack.

### MyMath::ComputeColorOffsetMatrix (w09, round 46, still open)

- The tree passes of GCC 4.4.3 do not forward a value that is written through one member of a union and read through another. The stores and
  loads then stay, as in retail. A matrix with both `m[i][j]` and `elements[i * 4 + j]` gives this.
- CSE forgets its table after 1,000 instructions, so in a long function the same form can give different code in its later part.
- If size and frame agree but many registers differ, run both sides symbolically and compare the values. That shows a changed order or
  operand directly, without the noise of the register names.

### GS3DStuff::draw (w06, round 35, still open, 19 of 4,006 words)

- GCC expands a call in a cold block only if the function does not grow by it. A vector passed by value lowers the growth, so a helper with
  value parameters may be expanded where one with references stays a call.
- On ARM an inlined constructor ends the basic block, because it returns `this`.
- The value of an inlined getter is younger than the index of a loop. That decides the order of the operands in a comparison of the two.
- The direction of a tie is not settled: among equal spill costs the higher allocno number won here, while w15 measured the lower one for
  registers in `getClosestVehicleFrom`. Read it in the dump of the function.

### GS3DStuff::drawShape (w03, round 44, matched)

- Look at the frequency of the entry block in the dump. If it is below 10,000, a loop has scaled the whole function down, and rounding of the
  small numbers can decide registers far away from the loop. The size and the scope of a local array can change that.
- Here the polygon and the capsule shared one `vertices[4]`. An array of its own for each, `vertices[4]` and `vertices[2]`, gave the match
  after hundreds of forms at the place of the four wrong words. So give each `case` its own locals before you work on registers.

### Ties and the heat of loops (w14, round 32, and w07, round 42, both functions still open)

- Two arms of one test can tie or differ by 1 through rounding (2,157 gives 459 and 458, 2,210 gives 470 and 470). Parity is not the rule:
  with A = half of the frequency in front, the arms differ if 0.85 * A is less than 0.5 below an odd number (w14, round 33). So a change of
  one in an earlier block can settle a tie.
- For two blocks of equal frequency, a negated `if` exchanged them.
- A condition written in place of a flag can start an extra trace in bb-reorder, which reverses ties among late blocks.
- `owner && (a || b)` in one condition can put late blocks right where nested tests do not.
- bbro may put a cold block at the end of the function and pay with a jump back, which costs one instruction. Whether a loop counts as hot
  can differ between PRE and the passes after complete unrolling; the estimate for the exit of the loop in front decides it.

### Four functions that are still open (rounds of 2 January 2027)

- (w01, Character::Update) A helper with `bool result = a; if (!result) result = b; return result;` keeps two comparisons apart that
  `return a || b;` would change for the code around it, so that equal arms can still be merged.
- (w13, PhysicAttributes::FillPointsFromZone) The library's first half of `_M_insert_aux()`, the case with room, is removed by GCC where the
  caller has tested the room already. But it is weighed before, and changes the code of the growth. Keep it in the text.
- (w13) If GCC loads a pointer a second time in retail, its memory was partitioned: the function had more memory accesses when the alias
  passes ran. `max-aliased-vops` and `avg-aliased-vops` show that as a diagnosis.
- (w15, Character::pollForCover) At equal priority `sched1` prefers the instruction where an input register dies. Creation order counts last.
- (w05, DestructibleInfo::BackupGeometry) dom2 visits the block for length 0 last, because the splitting of critical edges appends it.
- (w16, round 43, CCustomFileSystem::addCustomPakArchive) bb-reorder prefers a block that is reached from a finished trace, but it compares
  the weight of the edge and not that of the block. An assignment to the count inside the growing path keeps the limit of the length as a
  conditional move.
- (w11, round 49, CCustomCuller::cullStart) The caller's test of an inlined bool result counts 50 percent. A late helper with only one call is
  expanded early. If a constant is folded inside a helper, a call stands directly behind the test and the estimate changes (85 becomes 70);
  a default argument that passes the constant on prevents it.
- (w11) An iterator that is declared first and assigned in the next statement has other names than one that is initialised. That turned
  operands of comparisons.

### Character::Update (w01, round 43, matched)

- Equal arms of a condition (`if (a) { X } else { X }`) stay apart through register allocation and are merged afterwards. Until then the values
  in X count twice, which can change a register far from any other difference. Retail's code cannot show the condition, so this is a
  fitted form, and each comparison in it counts. Look first for a condition that holds a call: that call stays visible.
- If a raised `hot-bb-frequency-fraction` also expands an accessor that retail calls, only declare that accessor in the file.
- If init-regs sets a register to zero on one path and the register is still tested, the source read a value there that it never set.

### Two long functions that are still open (2 January 2027)

- (w06, round 36, GS3DStuff::draw) ivopts gives two names to each new counter before the converted one. So the loop that is processed before
  decides the order of the operands in the comparison of the next.
- (w10, round 33, FillIAPArray) dce1 frees the names of PHIs with one argument, and the last one freed is used first.
- (w08, round 36, SpawnZoneTweaker) copyrename does not join two variables if both have a symbol memory tag. PRE is the last pass that gives
  such tags, so a pointer that is read through before PRE can stay apart from its copy.
- (w04, round 46, Vehicle::setTransparent) `T *const tested = pointer.get(); if (!tested || ...) continue;` gives two pseudo registers for one
  pointer. Both copies of the smart pointer's destructor then keep their null test, and GCC merges the copies. Without the local, the test
  on the path of `continue` is folded away.
- (w13, round 47, SpawnDebugs::onSetValue) A search loop that compares several parts: one bool helper for each part, each followed by
  `continue`, lets a failed test skip the test of the loop's exit. One combined helper sends every pass through it. Comparisons of bit-fields
  in the loop itself give shifts where retail has `eor` and a mask.
- (w09, round 47, MyMath::ComputeColorOffsetMatrix) CSE empties its table after `max-cse-insns` instructions (1,000). In a long straight
  function the place of that point decides which values are shared. If another limit brings a draft nearer, the difference between the limits
  is about the number of instructions that the source has more or fewer before that point.
- (w09) In long sums at equal priority, sched1 puts the instruction with more register deaths first. Count them for each row.
- `build/shared/symexec.py` runs both codes symbolically and compares the values, so that wrong formulas are separated from wrong registers.
- (w08, round 37, SpawnZoneTweaker) Retail sometimes loads a value again on the edge from a loop to the code behind it, because the variable of
  the PHI node was not joined with the value before the loop. A `const void *` for the result of the search, set on both ways, keeps the
  two apart: copyrename4 then reports "Incompatible types". A fitted form, to be commented.
- (w05, round 36, Application::Init) Behind `extern template` only the inline members of a class template reach the inliner. Other members stay
  calls and do not change the order of its queue, even if their bodies are visible.
- (w01, round 44, Vehicle::_processAccel) The if-conversion after reload (ce3) only converts blocks that stand next to each other in the list of
  instructions. If retail leaves a short branch unconverted, a block stood between it and its join at that time. Diagnosis: move an arm
  behind the `return` with `goto`. That is no source form; look for the pass that would append such a block. Equal arms do not help here,
  because GCC merges them before ce3.
- (w07, round 43, World::UpdateStreaming) GCC notes a preference for a register from a copy only in the arm that ends in a jump, not in the
  arm that falls through. So the order of two arms can decide the register of the value that they select.
- (w15, round 39, PhysicAttributes::GetTriangleFromPos) A call in front of a loop changes the count of the entry, and with it the limits of
  bbro for the place and the copying of blocks behind the loop.

### Vehicle::setTransparent (w04, round 47, matched)

- A smart pointer whose member is read as an unsigned integer and then tested: the test is estimated at 50 percent and not at 69.8, and GCC
  does not know behind it that the pointer is null or not null, so the null test before a later release stays.
  `reinterpret_cast<unsigned int>(p.get())` does not work: the null test is lost. Read the member itself, and comment the type as fitted.
- A second test of the same smart pointer, which GCC removes, still scales the blocks behind it by 69.8 percent. Fitted, one comparison.
- Calculate first: the sums of both values, the amount that is missing, then the one use whose weight fits.
- (w11, round 50, CCustomCuller::cullStart) A callee that is declared `void` although its body returns a value shows in the order of the moves
  of the arguments, because the call then sets r0 for nobody. Check the callee's body.
- (w11) IRA's dump lines "Assigning ... slot" give the sums that decide the stack slots.

### SpawnZoneTweaker's constructors (w08, rounds 37 and 38, matched)

- reassoc orders the operands of `min(a, b)` by rank, and a read through a const pointer can have another rank than the same read through a
  pointer that is not const. Dropping `const` turned the last comparison of two lengths.
- (w13, round 48) A late bool helper inside `&&` counts 50 percent. In an `if` of its own its probability multiplies with the others.

### Vehicle::_processAccel (w01, round 45, matched)

- If ce3 converts a short branch that retail kept, look for a condition that is tested twice in the function. Jump threading moves the join
  behind the first test to the end of the list, the neighbours of the short branches change, and ce3 leaves them alone. Exchange the arms
  of the first test as well: here that made 13 wrong words 0. The second test is a fitted form if GCC removes it.
- (w16, round 44, SpawnMgr::UpdateSpawnZones) The number of SSA names has its peak in the copying of loop headers. Only names that are in use
  there and die by dce2 are free for PRE; more inline layers do not help.

### MyMath::ComputeColorOffsetMatrix (w09, round 48, matched)

- Dead stores that go only after cse2 still count towards its 1,000 instructions, so the number of plain statements in a long straight function
  matters. Measure the instructions between the flushes and then look for statements of about that number. A matrix that is cleared and
  then named in full is such a place. That form is fitted unless other code shows it.
- A matrix that is replaced by its own transposed copy, in place of a local for the copy, turned the operands of a multiplication.

### Two functions of rounds 28 and 34 (w12 and w14)

- (w14, ContactListener::ProcessBeginContact) Reload takes its scratch registers in turn, r0, r1, r2, r3, ip, in the order of the blocks. One
  wrong scratch register far from anything else means that a block before it was made or moved by a late pass such as jump threading.
- (w14) A null-safe helper on a pointer that is known already: GCC removes the test late, and its block is made behind the others.
- (w12, Airplane::UpdatePhysic) The order of the two edges in one getter, "no seats" first, put five places right at once. Look for a getter
  that all wrong places share before you work on them one by one.
- (w12) A helper that is called once and has no `used` is not stopped by the limit for the growth of the unit.
- (w13, round 49, SpawnDebugs::onSetValue) A late bool helper returns one joined value, so the caller's test of it counts 50 percent, whatever
  early returns stand inside. Two exits of a loop share the 9 percent, one exit has all of it.
- (w06, round 37, ScriptManager::loadScriptFile) Postreload copies a constant from another register only if no label stands between. A second
  condition of a loop joined by `&&` makes such a label, but threading then turns the loop and lowers the weight of its first block.

### Character::checkDestination (w02, round 27, still open)

- A late helper still counts as a call while the branches are estimated: the other side of its test gets 71 percent. sched1 moves code from a
  block into the one in front only from 40 percent on.
- sched1 prefers the store whose register dies.
- If threading empties a join, the original block stays for the target of the first predecessor, and the copies serve the others.
- The PHIs of locals that were split into scalars take the names released last.
- (w10, round 34, WorldPart::UpdateStreaming) A visible call behind a null test changes its estimate from 85 to 69.8 percent, also if the call
  stands in an inline helper such as `intrusive_ptr_add_ref()`. Let the helper call the member, not write the count itself.
- (w10) `blockheap.py` replays bb-reorder with the traces of the dump. Its answer is wrong if a changed block crosses the limit of a round, since
  the traces then change as well. Use the full model of the trace search (`build/shared/tracesim.py`) for such questions.
- (w07, round 44, World::UpdateStreaming) A temporary that is bound to a reference parameter of an inlined function belongs to no block, so it
  never shares its stack slot with another. If retail has two slots where the scopes of our locals do not overlap, the values went through such
  a helper, for example an `add(T &)` around `push_back(&value)`.
- (w07) Spill slots are given from the smallest weight up.
- (w01, round 46, Character::pollForCover) The tree sink pass moves the declaration of a pointer back to its only use, so an early declaration
  has no effect on the order in which expand creates the address.

### WorldPart::UpdateStreaming (w10, rounds 34 and 35, matched)

- If only one of several similar calls has the moves of its arguments in another order, its callee returns a value that our declaration hides.
  Read the end of the callee's body: a constant in r0 is enough. `bool` in place of `void` for setPos() gave the last two words. Return
  types are not in the symbol, so check each `void` that was only assumed.
- A null test that belongs to a conversion to a virtual base hides the call behind it from the estimate: 85 percent in place of 69.8.
- (w11, round 51, CCustomCuller::cullStart) A helper that is expanded late and whose return value depends on its null test gives that test 89.9
  percent; expanded early it gives 85.
- (w13, round 50, FillIAPArray) A bool helper with two returns also changes the names that are freed, so it can turn the operands of comparisons
  elsewhere. Look at the whole function after such a change, not only at the place it was meant for.

### PhysicAttributes::CreateCollisionForTri (w16, round 45, still open)

- bb-reorder ends a trace in front of a block that has several predecessors and is not longer than a jump. The other successor then comes early.
- The exits of a loop share their 9 percent when the branches are estimated. Exits that GCC merges afterwards still count. If a block behind
  the loop is too heavy in ours, count the exits that retail's source could have had: several `return` or `break` with the same target.

### GPS::_filterPath (w14, round 35, still open: 346 words to 54)

- A `continue` at the end of a loop body switches off GCC's estimate for the loop's exits. If a draft has such a `continue`, or a do-while in
  place of a plain `while`, as an older fitted form, take it out first. Two loops can hide each other: change both before judging.
- If a value's sum does not fit the number of its references within one loop body, the estimates in that body contradict each other. Look at the
  form of the loop then, not at the registers.
- After such a correction, older negative results for the same function no longer hold. Repeat the promising ones.

### correspondTocl and NativeGetString (w05, round 37, still open)

- A search loop that returns its position as another pointer type (`const void *` in the draft) keeps the result apart from the iterator, since
  copyrename joins only values of one type. Converted back in the caller, the comparison with the end is not simplified where nothing is found.
- A string header returned as its base type gives a second register for the same address; `const void *` does not do that.

### CStreamTextureManager::UpdateStreamTexture (w06, round 38, still open, 7 words)

- An inlined constructor that leaves no code still ends the block in front of the next call, and does not change that block's estimate.

### Character::canSeeTarget (w15, round 40, still open, 113 words)

- The names that negated tests release also number the parts of a vector that SRA splits, so a test far away can exchange its registers.
- With equal frequencies, a block comes first if its neighbour starts a trace of its own.
- (w07, round 45, World::UpdateStreaming) `used` does not delay the expansion of a helper that is no larger than a call: GCC still expands it
  before the branches are estimated.

### Application::Init (orchestrator, read in retail, still open)

- Nothing in retail calls the base destructor of std::string (0xc6ecc4); all callers use the complete one (0xc6ec74). So no class of the
  game is derived from std::string, and the one more call of _M_dispose() that the replay asks for has another source.

### DestructibleInfo::BackupGeometry (w08, round 39, still open, 2 words)

- GCC does not copy a plain pointer into a name declared `__restrict`, but it copies in the other direction. That stops the replacement
  in dom2 and keeps what dom2 knows about the value. A fitted form; not accepted in a match so far.

### SSegmentExt::CreateWallCollisionsList (w04, round 48, still open, 91 words to 14)

- Two tests of one count in a release give 29 in place of 39 percent. `<= 1` tested directly gives 27 percent, 36.6 together with an early
  return, and 50 through a bool.
- A test that GCC removes still counts as cost for the inliner, so it can change which callee is expanded first.

### PVRTCDecompress (w03, round 46) and GetTriangleFromPos (w09, round 49), both still open

- If a published text of the original exists, prefer it as the base even if it has more wrong words. An early return that was added to fit the
  size had hidden the right order of nine stack slots.
- The last block of a loop numbers the values that live through it by their pseudo register.
- (w14, round 36, GPS::_filterPath) The place of a declaration can correct operands far away: two vectors declared in front of the loop in place of
  inside it corrected a product and a comparison. Look at the whole list of open words after each change, or the next attempt is wasted.
- (w16, round 46, PhysicAttributes::CreateCollisionForTri) A bool or a helper for a test at the head of a function can raise the weight of the
  entry (here 1742 to 2500). All later blocks then become colder in relation to it, without a change of their own.

### SpawnMgr::GetValidPosition (w10, round 36, still open, 107 words)

- GCC keeps block frequencies as whole numbers. At a low entry count two blocks with different probabilities can have the same frequency, and no
  limit of bb-reorder can then part them. Look for a source that gives the function a higher entry count, or one block one unit more.
- A block with a frequency below 10 counts as cold at an entry scale of 10,000, so a search at the end of a function can lose its loop form.

### Airplane::UpdatePhysic (w12, round 29, still open)

- A late helper that returns at once in one arm lowers the arm with the work from 29 to 20.7 percent. GCC expands a helper with one caller
  early and the effect is gone. `-fdump-ipa-inline-details` prints the priorities, so read there whether a kept copy can be expanded at all.

### updateWaitingToBeBoundTextures (w13, round 51, still open, 1,804 of 1,824 bytes)

- The members of a base class at offset 0 are reached through a cast that GCC does not fold, so they are read through a pointer. If retail reads
  the first members of an object through a register of its own, and the later ones from the frame, look for a base class.
- A constructor that is expanded early leaves a label. The label parts a following call from its block, and the block loses the 29 percent that
  GCC gives to a block with a call.

### ScriptManager::loadScriptFile (w11, round 52, still open, 1 word)

- The pass uncprop puts a tested variable in place of a constant 0 only if the variable and the result have one type and become one variable. If
  retail returns the null that it has just tested (`mov r0, r3`), the tested value and the result have the same type in the source.
- The estimate at a caller's null test shows whether the callee returns a pointer. Test a changed return type with all callers.

### CCustomFileSystem::addCustomPakArchive (w06, round 39, still open, 43 words to 13)

- Before you fit a vector by hand, try the one in LibraryContainers.h: it solved all registers and operands here at once.
- size() is expanded late only if its call runs at least 0.1 times for each run of the function.
- A call in the first block of a vector's growth gives that block 6.7 percent, otherwise 15. A temporary allocator in max_size() ends the block
  before the call.
- (w05, round 38, correspondTocl) A const pointee does not keep two pointers apart: `T *const *` and `T **` are one type for copyrename, so a
  const_iterator does not separate anything. `const void *` does.
- (w10, round 37, SpawnMgr::GetValidPosition) The frequency of an expanded function is scaled by its caller's block and rounded, so 0.96 becomes 1 and
  1.66 becomes 2. A whole search can count as cold or not by such a step. A search written in place keeps its own numbers.
- A null test gives 85 percent, 69.8 with a visible call behind it, 89.9 with an early return in the other arm, and 78.3 with an early return
  behind it. The last one needs a function of its own that is expanded late.

### GS3DStuff::draw (w01, round 47, matched, 16,024 bytes)

- Where a cold arm stands when registers are allocated changes the sums of the values around it. `if (test) return true; return false;` in a small
  helper puts the arm behind its block through jump threading; the plain comparison does not. A `goto` shows quickly whether that is the cause.
- ivopts gives a converted counter the name of a conversion that it no longer needs. So the number of narrowing steps (int, unsigned short, short)
  in front of an earlier loop decides the operand order in the next one. Steps that only widen do not count. Types of inlined parameters
  are enough; they leave no instruction.
- A result named in the function in place of a helper changes what the early inliner leaves, and so an operand order far behind it.

### Character::checkDestination (w02, round 28, matched, 7,716 bytes)

- If both arms of a helper lead straight to the return, the arm written first gets 39 percent. A result held in a variable makes it 50 to 50.
- Parameters by value of a helper that is expanded late get new SSA names, so they change operand orders.
- "No word differs without relocations" can still hide a wrong string. Compare the text of literals with retail's.

### DestructibleInfo::BackupGeometry (w08, round 40, still open, 2 words)

- The missing condition is an integer test with a load and a mask that vrp2 threads and that leaves no code. With two such tests in front, as a
  diagnosis, all instructions are retail's but one comparison. `__restrict` from round 39 led nowhere.

### PhysicAttributes::FillPointsFromZone (w16, round 47) and GPS::_filterPath (w14, round 37), both still open

- A loop over a local that is never read changes the block frequencies and leaves no code. Use it as a diagnosis only, not as source.
- PRE moves a computation into a block only if the block's frequency is about 10 or more.
- Test the older fitted flags again after each large gain: -fno-unit-at-a-time was no longer needed in _filterPath, and without it eight words came right.
- (w11, round 53) After a test on a pointer that is cast from an integer, GCC does not replace the integer by 0. Such a test keeps the pointer's
  estimate, while the integer itself can share its value with an integer result.
- (w11, round 54, ScriptManager::loadScriptFile, matched) ivopts takes the released names last in, first out. Loads of a local whose address is
  taken stay as copies until copyprop4 if they stand before the first call, and lengthen that list. A local pointer of its own removes them.

### World::UpdateStreaming (w12, round 30, still open, 17 words to 12)

- If two arms have equal edges, bb-reorder lets the block with the lower frequency fall through, if it is lower by more than a tenth. An
  `else if` with the same condition, which the compiler removes, halves the frequency of that arm.
- (w15, round 41, Character::canSeeTarget, 113 words to 25) The same test written through a helper and written out gets different estimates, so two
  blocks that tie can be parted by writing one of two equal tests in the other form.
- A helper marked as used that contains getInstance() makes GCC expand getInstance() first.
- (w13, round 52, updateWaitingToBeBoundTextures) `(flags & mask) == mask` with the mask as a parameter is predicted at 28 percent and still gives the
  same `tst`. A throw in a callee that is expanded early counts as an exit of the loop around it. If a function has only one caller, GCC
  moves its only copy there without scaling the frequencies.
- (w06, round 41, addCustomPakArchive, still open) size() inside a late _M_insert_aux() is expanded at 15 percent of that function, not of its caller.
  insert() at the end does not make the store in place rare: its room test keeps 85 percent on the edge that bb-reorder follows.
- (w07, round 46, UpdateStreamTexture) The frequency of a loop's preheader is that of the header less that of the back edge. A test of a bool counts
  50 percent.
- (w10, round 38, SpawnMgr::GetValidPosition, 318 of 335 instructions to 323) A shared helper of 13 instructions with three callers is expanded late
  without a mark: the hot call first, then the cold ones, which cost no growth. At 15 instructions the cold calls remain.
- (w05, round 39, SpawnMgr::UpdateSpawnZones, 14 words open) `if (size != 0) finish = start` in retail can be `resize(0)` and not clear(). Its growth branch
  dies only in dom1, and the names that it frees change the operands that PRE gives to later comparisons.
- (w09, round 50, GetTriangleFromPos) The first value that is named after a variable keeps the variable. Later ones become copies, and the parts of a
  vector are numbered Y before X there.
- (w14, round 38, GPS::_filterPath, 42 words to 11) Jump threading takes weight from the block in which two tests join. With the test in a static
  function of its own, the block keeps its full weight (180 and not 90), which changes the order of colouring. Compare the weights of
  the blocks before and after vrp1.
- (w16, round 48, BackupGeometry, still open) The source of the missing test is a second test of the count at the start of a helper. A load and a
  conversion in front of the repeated test keep dom1 from threading it; vrp2 then does, and no code is left.
- (w07, round 47) `<` between two pointers counts 50 percent and `!=` 85; a difference of pointers tested with `< 0` counts 27. A mark as used does
  not delay the expansion of small helpers.
- (w04, round 49, CreateWallCollisionsList, 14 words to 4) The details of the .pre dump list the SSA names that PRE takes, in order. A tool that
  shifts this list shows how many names retail has released more or fewer before PRE.
- (w12, round 31, FillPointsFromZone) A small helper that is used so often that it is still a call when the branches are estimated halves the branch
  that leads to it (call heuristic). Reading a value of the vector before the lengths restores it.
- (w10, round 39, GetValidPosition, resting) If several constants are stored to one spilled variable, reload hands out their registers in the order
  of the blocks before bb-reorder. So retail's registers show the order in which the source sets them (there 3, 4, 0, 2, 1).
- (w02, round 29, Character::pollForCover, resting) Expand forms the address of a member at an offset in two steps, the object and the sum. gcse1
  shares the first one if the object's address has been formed before; only if it does not, combine joins both into one `add`.
- (w03, round 47, PVRTCDecompress) A compound assignment on an array that is split later can cost one SSA name for each element.
- (w13, round 53, updateWaitingToBeBoundTextures, resting) The inliner stops only after its growth limit has been exceeded, so one more call is expanded
  than the limit allows. A second user of a helper makes it dearer in the queue (size(): 302 to 377), because its body is no longer free.
- (w14, round 39, GPS::_filterPath, 11 words to 1) Two pool constants that seem exchanged can be misread source: compare each load with the place where
  the value is used. Of two addresses with equal weight, the one whose last load stands last gets its register first.
- (w11, round 55, NativeGetString, still open) On an edge where a comparison is true, dom records "left operand = right operand". So `h == empty` and
  `empty == h` give different lookups behind it, and PRE may turn one into the other between dom1 and dom2. Expand puts pointer registers
  before integer ones in comparisons.
- (w07, round 48, CStreamTextureManager::UpdateStreamTexture, matched, 1,452 bytes) One redundant value more or less, which the copy propagation in front of
  ivopts removes, turns the operands of a loop's compare. Here `const size_t next = position + 1`, used for the compare and for the step, did it.
- (w12, round 32, FillPointsFromZone, size right, registers and one section open) Stores through an array of pointers make GCC partition the memory for the
  alias analysis. A helper that returns three corners through such an array replaced two fitted alias parameters.
- (w01, round 48, FillIAPArray, resting) A threaded copy of a block that holds only a jump is removed as a forwarder, so its arm stays in place.
- (w08, round 41, CCustomCuller::cullStart, 45 words to 41) Whether a late helper takes a parameter by reference or by value turns compares, also far from
  its call.
- (w03, round 48, PVRTCDecompress, matched, 7,900 bytes) A test of a file-local static that is never written is removed after the inlining but keeps its
  estimate; a `static const` has no effect. Here it was the SDK's own switch, which published copies of the SDK confirm. Look for such
  switches in known library sources before a test is called fitted.
- (w15, round 42, canSeeTarget, 25 words open) PRE reaches a low released name only if it takes enough names first.
- (w16, round 49, BackupGeometry, resting) vrp2 adds an assertion behind a load through a pointer, and that counts towards the limit of its threading.
- (w05, round 40, UpdateSpawnZones, 14 words to 2) PHI nodes at the end of a loop take the names that copyprop2 has released, the last one first.
  -fdump-tree-all-vops shows them.
- (w04, round 50, CreateWallCollisionsList, resting with 4 words) A replay of all names that PRE takes shows whether any shift at all gives retail's order.
  If none does, the number of names between the wrong places must change, and a change at the start of the function cannot help.
- (w11, round 56, NativeGetString, resting) dom2 alone skips the test of a count if PRE makes a PHI for the pointer but none for the count. That needs the
  pointer calculated again behind a store and used by the caller.
- (w09, round 51, GetTriangleFromPos, 38 words to 2) Copies of an unrolled loop body lose their labels, so blocks join and the scheduler moves
  instructions across the old border. Values for the first pass that are computed in front of the loop keep the order. The unrolled
  copies take released SSA names again, which decides operands of products in the second and third pass.
- (w13, round 54, Application::Init, matched, 5,460 bytes) Calls with equal priority leave the inliner's queue in an order that depends on the history of
  its heap, so on the other functions of the original file. An explicit instance of a library function that calls the helper once more
  (here std::string::assign) keeps one more call in the queue. Such a set of stand-ins is fitted and no evidence for the original file.
- (w12, round 33, FillPointsFromZone) If a loop's counter indexes an array of fixed size N, GCC guesses N passes for the loop, cut at 100. This also holds
  for the last member of a class, for an access in only one arm, and for an arm that is removed later. The counter's type alone gives no guess.
- (w14, round 40, GPS::_filterPath, 1 word open) The second scalar replacement takes released names in the order Z, Y, X for a vector, and of two vectors
  the one declared first takes the first names.
- (w10, round 40, World::UpdateStreaming, resting with 12 words) Within one round of the block order the heavier start of a trace comes first.
- (w06, round 42, Airplane::UpdatePhysic) If two tied blocks stand the wrong way round, search the replay for a change elsewhere: the order of earlier
  traces decides ties, and one change can turn several pairs.
- (w01, round 49, CreateCollisionForTri, resting) The estimate for a loop's exit overrides the estimate for a call in one of the arms.
- (w12, round 34, FillPointsFromZone, resting) The guess of a loop's passes from a fixed array needs a read in the loop's own body that the counter itself
  indexes. An array behind a pointer counts and gives the same code; an index taken from a bit field does not count.
- (w15, round 43, SpawnDebugs::onSetValue) A helper with two returns inside `&&` makes the whole condition 50 percent. A trailing `continue` in an outer loop
  disables the estimate for the inner loop's exit.
- (w14, round 41, GPS::_filterPath, matched, 3,604 bytes) An empty loop that destroys plain elements leaves no code but releases SSA names, and this can
  exchange the operands of a later product. An empty destructor of the vector cured it; libstdc++ has the loop, so this form is fitted.
- (w13, round 56, addCustomPakArchive, resting with 13 words) Shares of a block in a test file: a call that does not return or is cold gives 0, a loop's exit
  9 percent divided by the number of exits, and the other predictors tested at least 19. push_back() in a loop that runs once gives 3 percent and retail's
  block order there, but retail shows no loop.
- (w05, round 41, SpawnMgr::UpdateSpawnZones, matched, 2,308 bytes) Each read of a local whose address is taken releases one SSA name. A count compared
  without its conversion to int, and a searched value as a const local of its own, set the order of names behind it.
- (w09, round 52, PhysicAttributes::GetTriangleFromPos, matched, 1,288 bytes) The unrolled copy of a loop takes released names in this order: PHI nodes of
  the header, statements of the header, then the block. The lowest version of a variable keeps the variable. A predicate in the opposite sense
  (isOutside in place of isInside) saves one name.
- (w07, round 49, updateWaitingToBeBoundTextures, open) The path of a vector's growth must run less than once per call of the function for retail's
  block order; the throw in _M_check_len() is a second loop exit in the profile and changes that.
- (w06, round 43, Airplane::UpdatePhysic, open) A helper marked "used" waits in the queue behind smaller calls, so a higher limit admits others first. A
  constant parameter can leave a copy that is called once, and the unit limit does not stop its expansion.
- (w04, round 51, Character::pollForCover, 2 words open) cse1 does not join the address of a stack object and an offset into it, even in one block.
- (w15, round 44, SpawnDebugs::onSetValue, size right, 93 words open) A `break` and a flag that is tested behind the inner loop give the outer loop's end a
  greater weight than a `goto`. Two tests held in one bool count 50 percent, not the product of both.
- (w11, round 57, CreateWallCollisionsList, 3 words open) The body of a small expanded helper, for example a local for a member that is read twice, can change
  the list of released names and with it the operands of later products without any other change of the code.
- (w02, round 30, SpawnMgr::GetValidPosition, 1 word open) The blocks that load the constants of a PHI node stand in the order of its incoming edges. If GCC
  removes an empty join block, the last edge takes its place, so a `break`, a last `else` or `?:` changes that order and reload's registers.
- (w13, round 57, FillPointsFromZone, open) This corrects the entry of round 33 about the array. A call that does not return (__throw_length_error,
  __throw_bad_alloc in a vector's growth) counts as an exit of the loop around it. The exits share the estimate of 9 percent, so the loop gets more
  passes (33 in place of 11), and the calls themselves may disappear later. Worth a test in every loop with a push_back().
- (w03, round 49, Character::canSeeTarget, 21 words open) PRE's list of released names also holds the names of virtual operands (-fdump-tree-all-vops shows
  them). Inferred, not checked in GCC's source: an expanded operator new marks variables as no-tbaa, and GCC does not copy between a marked and an
  unmarked one.
- (w12, round 35, correspondTo::operator(), matched, 364 bytes) If the iterators' operator- is expanded late, its reference arguments keep `first` of
  std::find() in memory past the early passes. Each way out of the search then has its own block and PHI node, in retail "add ip, r3, #n; mov r3, ip".
  SpawnMgr::Remove, GetTrackingData and EngineCar::notifyDespawned show the same.
- (w12, round 35) A call that runs less than 0.1 times per call of its function is not expanded if the code grows. --param hot-bb-frequency-fraction moves that
  limit (1000 is the default); it is a stand-in and needs a comment.
- (w02, round 31, SpawnMgr::GetValidPosition, matched, 1,340 bytes) GCC puts the older SSA name first in a comparison. A local that only copies an expanded
  size() takes the younger name of its result; computed in the function itself (end().base() - begin().base()) it keeps its own older name.
- (w10, round 41, DestructibleInfo::BackupGeometry, 1 word open) When a test is threaded, the target of the first incoming edge keeps the original block
  and its weight. A value that is set behind a call in one arm keeps that arm as a block of its own, so vrp2 threads it as one edge.
- (w01, round 50, World::UpdateStreaming, 12 words open) GCC 4.4 finds a static function to be pure, but not an inline member, so two calls of the same
  getLength() both stay.
- (w05, round 42, Character::pollForCover, resting with 2 words) An aggregate argument is always set by statements in front of its call. Before the number
  of dependents, sched1 compares the relation to the last scheduled instruction, here the call in front.
- (w13, round 58, FillPointsFromZone, 451 of 524 instructions equal) A loop inside code that GCC removes later still scales the estimates around it. Here it is
  the assignment of a quaternion, a loop over four components, in the part of _M_insert_aux() that moves elements.
- (w15, round 45, SpawnDebugs::onSetValue, 1 word open) The order in which locals are declared sets the order of their first values and their registers. A
  load that seems to stand in the wrong loop can be a spill of the register allocator: a variable of its own for a loop's count cured it here.
- (w08, round 42, CCustomCuller::cullStart, 41 words open) The numbers of the PIC labels count through the whole file and enter the cost of an address in
  GCC 4.4 for ARM. From 256 to 1,023 only multiples of 4 are cheap, and the loop pass moves the dearer addresses out of a loop first. Texts that retail
  keeps or reloads in an odd order therefore say how many addresses stand in front of the function in its original file.
- (w14, round 42, NativeGetString, 948 of 972 bytes) Retail's second copy of a string's header address also stands in CGUITTFont::draw(), drawInTexture() and two
  functions of VoxUtils. GCC makes it from plain library bodies when they stand in a loop.
- (w10, round 42, DestructibleInfo::BackupGeometry, matched) Where a comparison has two reads of the same member, PRE puts the older of its names first, and a local
  in the source does not change that. Small bodies that GCC expands late move these names; one neutral change alone may move them too little, so calculate the distance
  and combine the changes.
- (w01, round 51, World::UpdateStreaming, 9 words open) A pointer that is tested once before a call and once behind a speed test needs only one fitted test, if
  both read the same local: vrp1 removes the second one, and the block order follows.
- (w12, round 36, CCustomFileSystem::addCustomPakArchive, 13 words open) The limit for the expansion of rarely made calls (0.1) moves with `--param
  hot-bb-frequency-fraction`. A form that was rejected only because `size()` stayed a call deserves another test with that parameter.
- (w15, round 46, SpawnDebugs::onSetValue, matched) ivopts writes the test of a loop as `counter != bound`; dom2 then replaces the bound by an equal older value, and the
  order follows the SSA names. A `size_t` counter kept the count as the first operand; an `int` counter with `!=` does not. Accessors with a real meaning can take the
  place of a fitted test.
- (w14, round 43, NativeGetString) GCC 4.4 leaves an outer loop of two passes around another loop in place, so a doubled body with an inner loop does not come from
  such a loop.
- (w07, round 50, updateWaitingToBeBoundTextures, 15 words open) `-O2 -ftree-vectorize -fgcse-after-reload` fits retail's file better than `-O3`: `-fgcse-after-reload` turns
  reloads into copies, and the other passes of `-O3` change the loops.
- (w01, round 52, World::UpdateStreaming) The conversion of a loaded value to float adds nothing to its cost in the register allocator; only the load counts.
- (w04, round 52, CharacterTab) GameString's `_M_dispose()` is a candidate for expansion in retail: with the library's body ~CharacterTab() gets its 312 bytes. The operators +
  and - of Vector3 are candidates too. One doubtful element changed at a time moves the number of wrong sites between 30 and 46, so a single good
  number in such a unit is chance.
- (w16, round 50, FillIAPArray, 37 words open) The body of a small expanded test, such as an `equals()` with one expression or with two returns, can decide the order of
  compare operands at other places. Vary it together with the helpers that call it.
- (w12, round 37, CCustomFileSystem::addCustomPakArchive, 13 words, resting) Two blocks that round to cold weights are placed by weight. The branch hint gives 0.04 percent, a null
  test with a negative return behind it 0.7 percent, and the exit of a loop 9 percent divided by the number of exits. A block that retail places between
  such blocks says which predictor made it.
- (w11, round 58, SSegmentExt::CreateWallCollisionsList, 2 words open) A flag that ends an outer loop can move the names that PRE and copy propagation take, even if GCC removes
  its test.
- (w07, round 51, updateWaitingToBeBoundTextures) The order of a comparison's operands can show which library function was expanded late: here `_M_fill_insert()`, by an
  `extern template` of that one member.
- (w13, round 59, FillPointsFromZone, list growth open) A statement that stays in a block whose test vrp1 folds passes the frequency of that block on to the joined block. So
  the place where an iterator is stored can decide the order of the blocks behind it.
- (w14, round 44, Character::pollForCover, 2 words, resting) A cast pointer to a whole local gives its address in one step and in front of later argument values. For a member behind the
  start of an object the address still takes two steps, and gcse1 shares the first one.
- (w06, round 44, PhysicAttributes::CreateCollisionForTri, 361 words open) A container's destructor with its element loop is expanded after the branch estimates. So jumps to its
  block count as early returns (39 percent), which an empty or missing loop does not give.
- (w13, round 60, PhysicAttributes::FillPointsFromZone, matched) Rebuild a library function whole. Here the growth of the list, taken complete from the library's form
  (`_M_check_len()`, `copy_backward()` with a counter, the free `operator-` of iterators, the copy with an allocator argument), matched at once, and eight stand-ins for its
  pieces, tuned one by one over many rounds, became unnecessary.
- (w07, round 52, updateWaitingToBeBoundTextures, matched) The constructor of a base class that is expanded early leaves a label behind, which hides the next call from GCC's
  branch estimates. A structure without that base, with implicit copies, gave the right weights, and four fitted forms became unnecessary. The mangled name of a
  library instance also shows its template parameters: two iterator types in `__uninitialized_move_a` mean the library's own declaration.
- (w09, round 53, Airplane::UpdatePhysic, 7 words open of 229) A call directly behind a test sets its estimate (29 percent). If retail needs that weight for a nested test, only the
  call stands inside it, and the rest can follow under a flag. Four bytes of difference in the size may be nothing but the padding of a literal pool.
- (from the work on SpawnMgr as one unit) If every call of a library helper in a file passes the same constant, GCC makes a copy for that constant and expands it. One call with
  another value prevents this: a second list with elements of another size kept `__deque_buf_size()` a call in SpawnMgr::CheckDelayed.
- (from LevelObject::updateShaderTechnique) When the inliner expands the last call of a function, the unused body is dropped and its size returns to the growth limit. One step
  more of the limit can therefore expand a call of another function as well, as with the two `operator->` there. Then no limit fits, and the body of a real caller has to be added.
- (w15, round 47, NativeGetString) The test that GCC keeps although its result is known: vrp2 skips the test of the count, and then dom2 must be unable to prove the comparison, for
  example because one side is read through the base class. A constructor that is expanded late leaves a label that splits a join from its test, so no jump is threaded.
- (w08, round 43, CCustomCuller::cullStart) GCC writes the members that stand behind a function in the source first, so their addresses count in front of it. Different pointer types
  for one address are merged by gcse1, but under a higher register number.
- (w03, round 50, Character::canSeeTarget) The zeros of a default constructor that are overwritten later release three SSA names per vector. loop2_invariant moved at most nine
  registers out of this loop; one constant fewer admits another and can change reload's slots.
- (orchestrator) The counter of address labels, tested with padding functions written behind the function, changes nothing in canSeeTarget, pollForCover, CreateCollisionForTri,
  addCustomPakArchive and NativeGetString. Padding in front of the function can be void as a test, because GCC writes later functions first; check the order in the assembly.
- (w01, round 53, FillIAPArray) A stored bool is one more name that forwprop3 frees, which shifts later PRE names. Helper forms that do nothing alone can solve a place together.
- (w16, round 51, World::UpdateStreaming) A tiny predicate is expanded late only if it takes no arguments and is marked `used`; with an argument it is expanded early.
- (w10, round 43) Real slot names in a virtual table come from retail's relocations in that table. Code can depend on the number of declarations in a class: JetpackSounds.cpp
  matched with the corrected Airplane.h only after two helpers that no retail code shows had been removed from it.
- (w07, round 53, CCustomFileSystem::addCustomPakArchive, MATCH) The store of push_back() behind the growth: push_back() as a member of the list whose path with room calls a late
  member for the store and returns -1. The predictors 85, 29 and 4 percent combine to 8.8. The late member must receive the finish pointer, otherwise VRP and DOM exchange
  finish and end; `end() + 1` in place of `++finish` avoids an extra `moveq`. A `used` member larger than a call stays a call at the estimate. `hot-bb-frequency-fraction`
  cannot help here. The result -1 that nobody reads counts as the one branch hint of the function.
