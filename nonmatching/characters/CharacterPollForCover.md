# Character::pollForCover, open

The draft is in `Character.cpp`: 2 of 344 words differ, first at +0x264. Retail forms the address of the cover segment
(`add r3, sp, #64`) before the colour (`mov ip, #255`) for `drawSegment()`. Round 20 (w02), four attempts:

- The address comes first only if it is a pointer of its own in front of the colour. Expand then splits it into `&callback`
  and `+ 52`, and gcse1 shares `&callback` with the constructor call: 36 words.
- Tried: 13 places of the segment in the callback, 6 pointer sums, 7 forms with a second base class, 11 late templates.
  Every other form keeps the 2 words or changes the size.

Round 33 (w03), 5 attempts, no gain:

- Behind each of the 69 `src/game/characters/Character*.cpp` files (one did not compile): 57 give the same 2 words, the others another size.
- Helpers for the colour, the segment and the call, by value and by reference, early and late (25 forms): 2 words, 5 words or
  another size. Nine forms of `SColor` in a scratch copy of the header and nine of the arguments: the same or worse.
- The order of the four colour members (24 forms): the address comes first as soon as the colour needs one step less, as in
  `movw`, `movt`, `bfc`. Then the colour is not built as in retail (`mov`, `bfc`, `bfc`, `orr`). All forms with retail's
  four steps and the store have the colour first. So retail has the same chain, but creates the address earlier.

Round 30 (w10), 2 attempts, no gain. The two words are neither registers, slots, a compare operand nor a block: both instructions
have the same priority and the same number of dependents in sched1, so the order in which expand created them decides.

- 1: the address as `&callback` plus 52, in the call and as a named pointer, each with 14 compiler settings (30 builds). The tree
  passes fold the sum back into the member: 2 words without a setting, 8 or more different instructions with those that have an effect.
- 2: four pointer and copy forms, read in the dumps. A pointer that is not folded becomes `&callback` and `+ 52`. fwprop1 does not join them,
  because it only inserts registers and constants, and gcse1 then shares `&callback` with the constructor call. Retail does not
  share it: r5 holds `&callback` only up to `QueryAABB()`.
- A copy of the segment in front of the colour creates the address first and in one step, as in retail, but leaves a store of four
  words and 16 bytes of stack (1,384 bytes). So retail needs a statement that forms this address in one step without such a copy.

Round 38 (w15), 3 attempts, no gain. The pass is sched1. With equal priority it compares, in this order: the register weight (registers set
minus registers that die), the relation to the last instruction, the number of dependents and the order of creation. Both
instructions have weight 1, the same relation and two dependents, so the order of creation decides.

- A pointer to the segment that is not folded, built with `-fno-gcse`, gives retail's sequence from `drawShape()` to `drawSegment()`
  word for word, with `add r3, sp, #64` first. The rest of the function then differs (1,384 bytes), because retail needs gcse1
  for the address of the area and for the cover fixture. So this is evidence for a pointer in the source, not a solution.
- What is missing is a reason why gcse1 does not share `&callback` with `QueryAABB()`. Without sharing, a later pass joins
  `&callback` and `+ 52` into one step in front of the colour.
- 1: an inline helper that returns the address of the segment, or 0 without a cover fixture. Expand still forms `&callback` and
  `+ 52`, the base is shared, and the test stays in the code (1,388 bytes).
- 2: the unfolded pointer without a setting and with 17 compiler settings (one was rejected). None matches; the plain form and seven settings have 36 words.
- 3: the same pointer with the drawing block marked as unlikely, as a diagnosis only. The cheaper constants of a cold block do not make
  cse1 fold the sum (1,380 bytes).

Round 46 (w01), 2 attempts (two single forms and one search of 42), no gain; the code is unchanged. Scratch: `build/workers/w01/r46/`.

- Passes: expand creates the address while it loads the register arguments, behind the whole colour. Combine leaves both alone, and sched1
  issues both at once in the order of creation. So the address has to be created by a statement in front of the colour.
- A pointer sum (`&callback` as bytes, plus 52) in a scratch class without a `b2Segment` member at that place stays unfolded in the tree
  passes, but expand still splits it into `&callback` and `+ 52`. cse1 does not join the two, and gcse1 takes `&callback` from the first
  block. Combine would join them, but then `&callback` is no longer set in the same block (36 words).
- Six ways to write that pointer (sum of bytes, floats or integers, from the first point, behind the fixture, in front of the cover
  point) at seven places, from the constructor to the call: 36 words each, 51 in front of `height`. Declared at the constructor, the
  address is moved back into the drawing block by the tree sink pass, and then stands inside the call, behind the colour.
- So the place and the type of the expression do not keep gcse1 from sharing. Not built: a call between them (`&callback` is a sum
  on the frame register, which no call changes) and a condition tested twice.

Round 29 (w02), 4 attempts, no gain; the code is unchanged. Scratch: `build/workers/w02/r29/`.

- 1: 21 forms of the segment as an array element, base class, wrapper, aligned or aliasing type, or a pointer used twice. What the tree
  passes can fold keeps the 2 words, a pointer they cannot fold has 36, the rest 31 or another size. Four union forms did not compile, because `b2Vec2` has a constructor.
- 2: 15 forms that carry the colour inside the argument. GCC still sets it in statements in front of the call: 2 words, 5 or another size.
- 3 and 4: the unfolded pointer with `-fno-gcse`, then with locals for the fixture and the area: 1,384 and 1,368 bytes. The load of
  `coverEdge`, among others, needs gcse1, so this is no way out.
- The other two callers of `drawSegment()`, both matched, hold the address in a register already and say nothing about the order.

Round 51 (w04), 4 attempts of one probe each, no gain; the code is unchanged. Scratch: `build/workers/w04/r51/`. All probes use the
scratch class without a `b2Segment` member, so they are diagnoses and not candidates.

- Occurrences: the address is formed first as the `this` argument of the constructor, in a register of its own (`sfp - 236`), and cse1 gives
  the same register to `QueryAABB()`. That is a plain single set, so gcse1 counts it and finds it available in the drawing block.
  PRE then reports the drawing block's `&callback` as redundant. Each form seen in the dumps starts with the address of the whole
  object, also for a pointer behind its start, so another member or base as the starting point is shared as well.
- cse1 leaves `&callback` and `+ 52` apart even within one block (small test file). The likely reason is that the ARM back end rates an
  address on the frame register as dearer; this is not checked in the source of GCC.
- 1: the pointer formed behind the constructor, with a second use for `coverEnd`: 117 words. It is moved down to the cover block and
  occupies a register from there on.
- 2: a test of the address as an integer in front of the pointer, to get two occurrences into one block: 1,384 bytes. cse1 does not
  resolve the test, and both occurrences are replaced.
- 3: a pointer to `source` (+ 8), used for its store, and the segment as that pointer + 44. Here gcse1 no longer shares `&callback` with the
  drawing block, as wanted, but the new pointer itself stays in a register up to there: 1,380 bytes, one more saved register.
- 4: the same pointer formed in front of the constructor call, so that combine could make it one step: combine leaves it, 1,380 bytes.
- Still open: a form as in 3 whose pointer is one step from the frame register and has a single later use. The register allocator may then
  move it to that use. This is a guess; no form that reaches it was found.

Orchestrator's reading after round 29. GCC 4.4 expands the address of a member at an offset in two steps, first the object and then the sum, and
in one step only if the offset is zero or if the sum is part of a memory reference. In the second case no instruction stands in front of the
colour. So a pointer in the source gives retail's order only if gcse1 does not share `&callback`; combine then joins the two steps. Still not known:
a source form in which the first `&callback`, which retail keeps in r5, is not available to gcse1. Search there and not at the segment.

Round 42 (w05), 1 attempt (one probe and 16 forms), no gain; the code is unchanged. Scratch: `build/workers/w05/r42/`.

- Who makes the address: the last step of the call, where the register arguments are loaded. The ARM expander for a load of several
  registers needs the address in a register (insn 371, load 372). The colour and the height are stack arguments and are stored before that.
- Why the colour cannot come later: an aggregate argument is a variable in the tree form, so its value is set by statements in front of the
  call in every spelling. Retail's `mov`, `bfc`, `bfc`, `orr` are the four field stores of these statements. An expression inside the call
  would have to be a scalar, and that gives `movw`, `movt`.
- The matched callers say nothing about the order. `canMoveInCover()` has the address in r5 and no new colour there. The other calls with this colour here pass
  a `Vector3` by reference, whose address has a lower priority.
- `height += 1.0f` and `drawShape()` do not fix the place of the colour; its first instruction comes from its own statement behind that call.
- The comparison in sched1 in numbers: both have priority 63, weight 1 and two dependents. The rule in front of the number of dependents, the
  relation to the last scheduled instruction, is a tie only because both have the same link to the call of `drawShape()`. From the rules of
  the scheduler, not tested, two things would turn it and leave no trace in the code: an address that is set in front of `drawShape()`,
  which sched1 then moves behind the call, or a clobber of the colour's register, which vanishes later.
- The first needs the address in one step in front of `drawShape()`. The pointers tried in the earlier rounds do not give that (see above).
- For the second, GCC clobbers the register only for an aggregate constant that lives until expand. Eight initialisations of `SColor` as an
  aggregate (literal, local, named parts, first member only, empty, assigned, copied, bound to a reference), each with bit fields and with
  bytes: no clobber. Bit fields give the 2 words again or another colour sequence, bytes put the colour in memory.

Round 44 (w14), 1 attempt (six diagnoses, no candidate), no gain; the code is unchanged. Scratch: `build/workers/w14/pc*.py`.

- Is the segment really a member of the callback? Yes. `ReportFixture()` writes its 16 bytes itself, to `this + 52` (`add r8, r4, #52` at +0xba4,
  `stm r8, {r0, r1, r2, r3}` at +0xbb8), between the fixture (+48) and the cover point (+68). The constructor writes up to +0x94, so the object
  has 152 bytes, from sp + 12 to the area at sp + 164. The callback holds no pointer or reference to a structure of results.
- The frame leaves no room for another local: 12 bytes for arguments and padding, 152 for the callback, 24 for the area and five vectors of 12
  make the 248 bytes. So neither a local segment nor a copy of it exists in retail.
- As a diagnosis the segment as a local of its own, beside the callback: named directly, by a pointer, by a reference, and by a helper that
  takes the reference and builds the colour. All four still have the colour first. So the place of the segment alone explains nothing.
- The same local as an array of two points, read through a pointer with a cast: the address comes first, in one step, and the sequence up to
  `drawSegment()` is that of retail apart from the offset. So the order needs a pointer that the tree passes do not fold, and the single step needs
  an object that starts at its own declaration. The member at +52 cannot give the second.

Round 61 (w13), 5 attempts (three diagnoses, one table probe and one search of 14), no gain; the code is unchanged.
Scratch: `build/workers/w13/r61/`.

- All calls of the `GS3DStuff::draw` functions in retail were compared. No other call has an address in front of a new colour as its
  first instruction. In the whole file no other `add rN, sp` with a colour behind it feeds an `ldm` of r0 to r3, so retail has no model.
- 1: the pointer as an `int` that gets 48 and then 4 in statements of its own. The tree passes add the two: 36 words, as before.
- 2: a small file with an object of 40, 152 or 300 bytes and five offsets. cse1 never joins `&object` and the offset, whatever the numbers are.
- 3 and 4: the colour from a constant table. This is the first form that puts the address first and keeps the member as it is. GCC
  expands the element only during expand: a table element as the argument is read from memory inside the call (`ldr`), and a copy of it
  is set from the constant initializer, which gives `movw`, `movt`. Fourteen forms of the table (local, single, member, nested, by a
  function, by a reference, assigned) give one of these two or another size. They need an `SColor` without a constructor.
- The reason for `movw`, `movt`: for an initializer that is static, GCC first sets the register to zero and can then fold the fields.
  From the rules of expand, not tested: for an initializer that is not static it clobbers the register and stores field by field. That is the
  clobber which round 42 was looking for. No source form with such an initializer was found.
- 5: the callback as a member at +4 of a larger local, with the unfolded pointer (three forms, 1,380 bytes). gcse1 then shares the address of the larger object.
- What would also give retail, not reached: a register with `&callback` that has one setting and one use. The register allocator moves
  such a setting to its use, where both steps become one. In every form seen the constructor call uses the same register too.

Round 62 (w13), 2 attempts, no gain; the code is unchanged, and the function rests. Scratch: `build/workers/w13/r62/`.

- 1: a copy of the segment, as a by-value parameter of an inline helper and as a named local. Both give the same code: the address first and in one
  step, as in retail, then a block move (`ldm` and `stm` of four registers), not four single moves. 1,384 bytes, 16 more bytes of stack.
- With `area` in a block of its own the copy does share its slot and the 16 bytes disappear (1,380 bytes). For this the callback had to be
  constructed in front of the area, which retail does not do, so it is a diagnosis. The `stm` stays in all four builds.
- The likely reason, from the rules of the pass and not from a dump: dse1 treats a call that is not constant as a read of all memory, and
  `drawSegment()` follows directly. Then it does not matter whether the slot is shared or its address escapes.
- 2: the vectors. The five slots lie exactly 12 bytes apart (188 to 236) up to the end of the frame, so none of them can hold a segment of
  16 bytes. Three belong to the drawing block (`drawPoint()` and `drawLine()`), two to `GetPosition()`. A helper that builds the segment from
  two points and returns it by value copies four single floats: 1,412 bytes.

Round 60 (w11), 1 attempt (a single probe), no gain; the code is unchanged. Scratch: `build/workers/w11/r60/`. The premises were checked.

- The call is right. The retail symbol is `drawSegment(b2Segment, float, glitch::video::SColor)`, and the three callers in retail are this function,
  `canMoveInCover()` and `AABBQueryCallback::ReportFixture()`. A colour with its own copy constructor would arrive as an address, but
  retail passes the value 0xff0000ff. The name leaves no room for a further argument.
- gangstar-mv-decomp writes the same call: a `b2Segment` by value, the height, and a colour that is a temporary or a local. There the
  segment is always a local. No caller was found in gangstar-wch.
- The segment as a member at +52 was settled in round 44 and was not measured again.
- All of retail was scanned for `add rN, sp, #k` with an `ldm` of r0 to r3 through that register behind it and no branch between: 30
  places, this function among them, 21 with other instructions in between. Read from the scan, and five of them in the code: the others are
  copies or reads of a local, and none is an argument whose address stands in front of another argument's value. The closest is the copy
  of the key in `SaveGame::LoadValueFromFile()` (0x459c98): call, address, another load, `ldm`. It is matched, and its source is a plain
  assignment of 16 bytes to a global. That fits round 62 (w13): a copy forms the address first and in one step. But it leaves an
  `stm`, which retail does not have here.
- Expand, by instruction number in the draft: 361 to 366 build the colour in a block of their own (42). The call is in the next
  block: 369 and 370 store the height and the colour, 371 forms the address in one step (-184 from the frame), 372 is the `ldm`. The
  address belongs to no statement, so a spelling of the argument that folds to the member cannot move it.
- Probe: the segment through a pointer to member (`callback.*segment`). It folds to the plain member: the same 2 words.

Round 58 of w09, no attempt: an explanation was written down before this list was read, and then compared with it. Scratch: `build/workers/w09/r58/`.

- The order comes from expand. The colour is a statement in front of the call (insns 361 to 366), the address is made inside the call (371) for the `ldm` (372).
  No pass in front of sched1 moves them, sched1 issues them in the order of creation, and IRA, sched2 and the later passes keep that order.
- Three explanations: a pointer that GCC cannot fold (rounds 20, 30, 38, 46, 51, 61), a colour that is expanded inside the call (rounds 29, 42, 61), and another object, as a copy,
  a local or a result slot (rounds 44, 61, 62). All three are measured above, so nothing was built. The function rests.
