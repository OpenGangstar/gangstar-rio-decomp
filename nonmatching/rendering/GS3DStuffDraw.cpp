// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// NONMATCHING: GS3DStuff::draw, 16,024 bytes for 16,024. Both functions make the same 132 calls, and since
// round 35 all of them stand in retail's order. The stack frame is equal
// (1,476 bytes), and most slots above the spill area have retail's offsets.
// Proved by trial:
// - The partitions of the stack slots equal retail's. This fixes which locals are named and in which scope they
//   stand: the path point is a named local, and the lines of a human are in a nested block, not after a continue.
// - A neighbor of the current triangle is drawn in two branches with three lines each, one for the neighbors in the
//   triangle and one for the further neighbors. The arrows of the crossing edge are 60 units above the ground.
// - The middle of a wrong way edge is computed before the center. The compiler hoists at most nine constants out of a
//   loop, the first occurrence first, and only this order hoists the factor of the division by three. (Round 27: this
//   holds for all three edges. Round 32: corrected, only the corners of the middle come before the center.)
// - The color is a union of four bit fields and one word, filled in the body of the constructor.
// - GCC scales the block frequencies to the hottest loop, here the corners of the heightmap. That makes the entry of
//   the function about 1, and rounding decides the order of the sections. Retail runs the path loop warm and the loop
//   over the bodies cold. Two named flags and a heightmap test without a call in its condition give both.
// - limitToByte returns a byte. The path destination, the destination of a character and the center of an intersection
//   are returned by value and advanced in place. The yellow of the path lines is a temporary in the loop.
// - The player's axes and the paths are functions of their own, expanded here. That puts the axes before the paths and
//   the first call for the waypoints inside them, as in retail.
// Open: the second getWaypoint() call, and the police cars and jump markers, which retail places before the current
// triangle. Spill slots and registers differ in nearly every section, most in the wrong way edges.
// Round 10 (5 attempts, 85 forms): plain vector operators with explicit instances, in place of the helpers translated(),
// scaled() and difference(), leave exactly the calls to the operators that retail has, if the camera target and the axes
// are functions too. So GCC decided by block frequency which ones to expand. That form has fewer equal words (1280), so
// the draft keeps the helpers. Other sections as functions, and limits for the growth of functions, are further away.
// Attempts: round 8 about 60 forms. Round 9 about 130 forms: 7 attempts for the block order and the heightmap test,
// 4 for the colors, 1 each for the flags, the bodies, the queue and the axes. Without the branch hint on
// hasIntersections the frame falls to 1,468 bytes and the slots move; a condition in the loop head is further away.
// Round 11 (6 attempts, 254 forms compiled, for the first section only; none is exact): retail keeps the address of the
// global offset table at sp+44, this draft at sp+52. The slots follow the use counts of all spilled values, so the
// first section depends on the hot loops of the heightmap and the wrong way edges. Retail's slot and frame come out if
// the layer of a wrong way edge is gPhysicMgr.segments[i].layers[j] instead of segment.layers[j], with the counter j of
// the heightmap as size_t, the counter j of the wrong way edges as int and wrongWay as a reference. That form has 15,804
// bytes, but only 1733 equal words, so the draft does not use it. In it, "driver" still stands at sp+128 (retail sp+124)
// and the first section has other registers. The segment pointer of the heightmap is used more often here than in retail.
// Round 13 (comparison of the instances, 1 run of 8 forms): the calls to the vector operators, makeIdentity and the
// release of the material agree with retail in number, and retail keeps all of them as separate functions. The matrix
// copies go to a function without a name in retail. So no instance is missing or wrong. Retail gives no information on
// "used" at drawPlayerAxes. Helpers that copy the left side and change the copy make the code of the player's axes
// nearly equal (98 of 101 words) and raise the equal words to 1852, but lower the same shape to 3151 (15,836 bytes).
// Round 14 (1 attempt, 30 builds): a lower limit for the growth of the unit, which many neighbours need, does not help
// here; every limit that changes the code makes it worse. In one file with the other functions of the class the size is
// 15,532 to 15,560 bytes.
// Round 18 (9 runs, about 120 forms, at most five runs for one section). Without the literal pools retail has 3,947
// instructions and this draft 3,894 (3,893 before the round); the pools have 59 and 53 words. Both make the same calls,
// and no section of retail was found to be missing. The difference is mostly ldr (32) and str (22), so it is probably
// spilled registers. Where the 53 instructions are, counted between two calls that both functions have (retail
// addresses, positive: missing here):
//   3adda4-3ae318 wrong way, up to the first arrow +8        3ae334-3ae5d4 blue edge +16
//   3ae5d4-3ae86c marked edge +9                             3ae86c-3aed3c red edge and arrows of the marked edge -22
//   3aed58-3aeecc cold ends of the arrow loops, queue +10    3af370-3af62c end, player axes, start of the paths +22
//   3af62c-3b0078 paths +9                                   other sections, +1 in sum
// What helped: (1) a function marked "used" that has a constant argument is copied for that argument, and GCC expands the
// copy late. Without the argument drawPaths() stays a call; with it and its own test at the start it is expanded. With
// the test in the caller it stays a call again. (2) translated(), scaled() and difference() change a copy of the left
// side, which makes the player's axes nearly equal (round 13 left that out for the whole function).
// (3) The current triangle is fetched again for each use.
// What did not: the same function form for the triangles, police cars, markers, camera, boxes, queue, wrong way and
// contacts, with the test inside or in the caller; functions for an edge, a middle or a center; fields of wrongWay used
// directly; the round 11 counters; named neighbors, a copy of the triangle number. Before round 18 the table below had
// 3178 words of the same shape and 1746 equal ones.
// Round 19 (12 runs, about 200 forms: heightmap 4, boxes 3, camera 1, wrong way edges 4) measured the stack frame and the
// use of the spill slots. The draft now has 3,909 instructions, and the address of the global offset table is at sp+44
// as in retail ("driver" is still at sp+128, retail sp+124). The frame stays at 1,476 bytes. What helped:
// (1) the triangle counter of the wrong way edges is an int; (2) the last test of an edge reads the materials from the
// segment reference that is alive already; (3) "marked" is read after the red edge; (4) the first object of the list
// has a local of its own, and the loop starts from it.
// What did not: in the heightmap, other counter types, sizes read once, no segment reference, a color reference, other
// forms of the two tests; in the boxes, named corners, a temporary box, one box outside the loop, a local for the
// player; for the camera, a reference to the camera target, a local for the node, named axes; in the edges, the fields
// used directly, "blue" read late, the triangle fetched from the layer. Retail has the edges in the order crossing,
// crossing arrows, blue, marked, red, marked arrows; the draft has red, marked, blue, crossing. Tests with "> 0" in
// place of a plain condition move these blocks, but none of 20 combinations gives retail's order.
// The table had 3238 words of the same shape and 1942 equal ones before round 19.
// Round 20 (8 runs, about 145 forms: block order of the wrong way edges 6, slot of "driver" 2) solved the order of the
// edges; "driver" is at sp+124 and the global offset table at sp+44, as in retail. The draft has 3,916 instructions.
// (1) The last test of an edge reads the materials through gPhysicMgr again, not through the segment reference (round 19
// had that the other way). Then the loop turns so that the test of material 4 falls into the crossing edge, as in
// retail. (2) The three other edges have equal frequencies, so their order follows from the shape of the heap of GCC's
// block reordering. The frequency of a block in the heightmap decides it: both tests of the material there are one
// condition. (3) "marked" is read with the other fields, before the red edge, as the code of retail shows. (4) The size
// of the layers is read through gPhysicMgr in the loop of the wrong way edges. That leaves the segment reference fewer
// uses, so its slot stands behind "driver". The layer of the heightmap comes from gPhysicMgr too, which keeps sp+44.
// A function for the last test gives the order of the edges as well, but with material 5 behind material 4. The player's
// axes now have retail's code. Heightmap registers and the waypoints of the path are further away than before.
// Round 21 (11 runs, about 305 forms: constructor of TriangleUID 1, heightmap 4, wrong way edges 6) gave the two front
// sections retail's shape, so several notes above are out of date. The draft has 3,906 instructions, 41 fewer than retail.
// (1) Heightmap: the two tests of the material are nested, and the layer comes from the segment reference. With that the
// loop over the layers is retail's except for registers and the order of a few instructions. (2) Wrong way: the size of
// the layers is read through the segment reference too. Then GCC loads the segments again at the end of each edge, as in
// retail, and not once at the head of the loop. These loads were the missing group of the crossing edge. (3) The branch
// hint on hasIntersections is not needed any more; the plain test gives the block order and the better registers.
// (4) Corrected in round 27: in all three edges the sum for the middle starts with the corner "n - 1", and the middle is
// calculated before the center. The center first in the red edge lowers the frame to 1,468 bytes.
// Still open in front: the address of the global offset table is at sp+48 (retail sp+44). "if (!a && !b) continue" for the
// flags of the heightmap puts it at sp+44 and gives 15,992 bytes and 3,935 instructions, but about 220 fewer equal
// words, most of them in the paths. That form is the next one to look at together with the paths.
// Missing instructions by section, counted between two equal calls (positive: missing here; the offsets are retail's):
//   +0x118 heightmap +2                       +0x61c loops, crossing edge and its arrows +2
//   +0xbac blue edge -3                       +0xe4c marked edge -1
//   +0x10e4 red edge +2                       +0x160c ends of the arrow loops, queue -2
//   +0x1a74 contacts 0                        +0x1be8 end of the contacts, player axes, start of the paths +22
//   +0x1ea4 path, lines between nodes +4      +0x2460 path, remaining lines +5
//   +0x38cc bounding boxes -2                 other sections stand in another order, so their calls cannot be paired
// Round 22 (nine runs, about 200 forms): the player's axes and the heightmap. Retail has 3 more axes words than round 21,
// and both these and the +22 group at the axes are an effect of the block frequencies. GCC scales them to the hottest loop
// (the corners in getPositions), so the blocks outside all loops have about 1.4 of 10,000 and are rounded to 0, 1 or 2.
// The axes' block is 1 here. At 0 the axes are exact again (101 of 101) and stand behind the end of the function, as in
// retail, with the two blocks that load the constants of the first tests between them. So nothing is missing there.
// What moved them in round 21: the nested material test makes the corner loop rarer, so the outer blocks went up to 1.
// (1) A do loop over the corners in getPositions and a named bool for the material test are closer: the address of the
// global offset table is at sp+44 as in retail, and "cmp" in the layer loop has retail's order.
// (2) Frequency of the first block of the material loop: 13 here. With 8 to 12 the axes are exact, but then the block for
// gDebugCollisionFatAABB is rounded to 0 too, and the first tests take another order (82 instead of 84 words). Its share
// is 0.355 and that of the axes 0.39 (call 0.71 against early return 0.39), so no frequency gives both. Retail's axes
// need less than 0.355, for example 0.29, the share of a call without the early return.
// (3) That share needs a guard whose skipped side does not lead to the end of its function. Tried: the test at the call
// (the axes are not expanded, 15,364 bytes), axes and paths in one function (frame 1,564), a function that calls both
// (the paths are not expanded, about 12,680 bytes), the two functions without "used" (16,100 bytes).
// (4) Other forms and that frequency: "if (gDebugAllHeightmap || ...)" around the body 8, with the do loop 11; a helper that
// returns true or false for the material of a layer 11 (15,824 bytes, axes exact, 2,228 equal); hasMaterial as int 8.
// Checked: a helper that GCC copies and expands late (see round 18) is not what the heightmap or the waypoints lack. Both
// make retail's calls, and no call is missing there. The waypoints have the earlier shape again (107 of 112 words).
// No effect: the triangle set before the segment in the constructor of TriangleUID, "unsigned short" parameters there, a
// member function for hasMaterial, named corners, 1.0f / 3. Worse: "unsigned int" parameters there, size_t counters,
// the layer or the triangle of an edge fetched in another way, "marked" or "blue" read late, interpolated() for a middle,
// another order of the three corners of a center. The table had 3276 words of the same shape and 2095 equal ones before.
// Round 23 (six runs, about 60 forms): the guard of the player's axes. Their block now has a frequency of 0, the block for
// gDebugCollisionFatAABB keeps 1, and the function ends at +0x1c68 (retail +0x1c6c). Size 15,848 bytes, 3,909 instructions.
// (1) What helped: drawPlayerAxes() without "used" and with an if around its body. GCC then expands it early.
// (2) A call in a block of frequency 0 is not expanded late. translated() and scaled() would stay calls in the axes (16,104
// bytes), so the ends of the two arrows use the operators of Vector3. The axes have 96 of 101 words of the same shape,
// 84 equal (98 and 98 before); only the order of the sums differs.
// (3) Still open: retail has the axes before the paths, this draft behind them. If drawPaths() also ends with the test of
// "driver", the axes block has 1 again. Axes, paths and that test in one function, with always_inline helpers, give both
// blocks 0, but the axes still come last, and the heightmap has fewer equal words.
// Worse: a function around the axes, the paths and that test (12,676 bytes), the axes called from drawPaths() (15,364 to
// 16,056), translated() and scaled() with other bodies (15,812 to 16,228), named ends (frame 1,452 or 1,468).
// Missing now: 38 instructions. The largest group with equal calls on both sides is +0x2460, the remaining lines of the
// path, +6 in 201; next come the heightmap, the crossing edge and the red edge with +2 each.
// Round 24 (11 runs, about 150 forms): 15,992 bytes and 3,932 instructions. Several notes above are out of date.
// (1) The axes stand before the paths in the source: retail tests gDebugCollisionShape first and gDebugPathFinding after it.
// Where the two bodies stand behind the end of the function is only the placement of cold blocks.
// (2) Retail's outer blocks are rarer than in the rounds before. There, the multiplications of both branches of the current
// triangle are for small size (mul, mla), so both blocks are below 10 of 10,000. A plain for loop in getPositions() and
// "if (gDebugAllHeightmap || gDebugHeightmap[material])" around the body, without a named bool, give that. The axes then
// come before the paths, and the triangle lines of the heightmap, the bodies, the first contacts and the further corners
// of the current triangle have retail's shape. The function ends at +0x1c70 (retail +0x1c6c). The do loop and the named
// bool of round 22 only fitted the address of the global offset table.
// (3) The price: that address is at sp+36 and the frame has 1,468 bytes (retail sp+44 and 1,476), so two spilled values are
// missing and nearly all slots are off by 8. That lowers the equal words from 2323 to 1944. Same shape: 3354 before, 3383 now.
// (4) With the same outer blocks, "do" in getPositions() or nested material tests give sp+44 and 1,476 bytes, but only 3243
// words of the same shape. Changes of the counters, of the segment reference and of "marked" leave the frame at 1,468.
// (5) Order of the bodies behind the end. Retail: axes, paths, camera, material, police cars, jump markers, current
// triangle, boxes. Here: axes, police cars, paths, current triangle, boxes, camera, jump markers, material. All these
// blocks have the same key in GCC's heap, so the order depends on the number of insertions before them.
// (6) Tried without gain: getPositions() without a loop (1,160 to 1,364 equal words); axes and paths written in draw()
// itself; other orders of the two branches for a neighbor; getNeighbor() for both branches; operators of Vector3 in place
// of translated() for the camera.
// The next thing to look for is the two missing spilled values.
// Round 25 (11 runs, about 85 forms): 15,956 bytes and 3,932 instructions. The address of the global offset table is at
// sp+44 again, as in retail; the frame still has 1,468 bytes.
// (1) Only one spilled value is really missing, not two: retail has 57 slots, sp+28 to sp+252, and four bytes of padding;
// the draft of round 24 had 56. The missing one is retail's sp+36, in the path: the start of gPhysicMgr.segments, kept
// while the first corner of a node is read.
// (2) Retail optimizes the loop over the nodes of a path for speed (shifts), so its frequency is 10 or more. Here it was 7.
// drawPathLines() as a function expanded late gives 11, sp+36 and most of the gain. Retail's stack offsets of the path's
// locals speak for lines written in place, so the real source probably has another reason for the frequency.
// (3) Crossing edge: the previous corner is "current == 0 ? 2 : current - 1" in the loop. All 114 words have retail's shape.
// (4) Next lead: nested material tests and "i >= 3" as the first branch of the current triangle give 1,476 bytes, sp+44, the
// axes with 100 of 101 equal words, the camera with 103 of 113 and the boxes with 184. Retail's layout also has "bgt" there.
// But then the loop of the path has frequency 9 (needed: 10) and the corners of the current triangle 12 (needed: below 10).
// (5) Tried without gain: a plain or a non-static inline function for the lines of a path or for the current triangle, "used"
// for the current triangle (3,254 to 3,270 instructions), "used" on getMoreNeighbors(), getNeighbor(), getPosition() and
// getTriangle(), a hint for "i < 3" (frame 1,564), continue in either branch; for the red edge, the center first (frame
// 1,460), named or advanced ends (frame 1,452); for the wrong way edges, k or j as size_t or unsigned.
// Round 26 (7 runs, about 85 forms): 15,960 bytes and 3,930 instructions. The frame has 1,476 bytes and the address of the
// global offset table is at sp+44, both as in retail. Notes (2) and (4) of round 25 are out of date.
// (1) Measured in retail: a factor for an index by mul or mla is for size (frequency below 10), by shifts for speed (10 or
// more). Divisions by the size of an element use mul on both sides and say nothing.
//   nodes of a path: 10 or more               current triangle, end of the loop: 10 or more
//   current triangle, lines of a neighbor in the triangle, of a further neighbor, and of the triangle itself: below 10
//   police cars, metatype: below 10           heightmap and wrong way loops: 10 or more
// (2) With the plain material condition and the test "i < 3" the outer blocks satisfy all of this except the nodes of a path
// (18, 5, 9 and 2 for the current triangle; 7 for the path). So the scale is right and only the path is too rare by 1.4.
// Nested material tests ("the next lead" of round 25) raise the corners of the current triangle above 10: wrong.
// (3) "(int)path.size() > 0" gives the path 13. Then the frame, the axes (101 of 101 words equal), the camera (105 of 113)
// and most of the wrong way edges follow, and drawPathLines() with "used" is not needed any more. The red edge has all of
// its instructions.
// (4) Still open there: retail compares the shifted size with 0 and has the lines of the path behind the end of the
// function, so the branch to them has a share of 0.42 to 0.50. A plain size test has 0.29 (a call follows), the signed
// one 0.53. Look for a natural form in between.
// (5) Tried without gain: getNeighborPosition() for the further neighbors; drawPaths() with "used", without "inline" or with
// the test in the caller; a function for each object (frame 1,564 or not expanded); size() >= 1, a named bool, empty() by
// size() (all 7), empty() by the two ends (17, other instructions); a null test of the object or its attributes around the
// lines of the path (8 at most); the corners of a middle the other way round.
// Round 27 (11 runs, about 50 forms): still 15,960 bytes, 3,930 instructions, frame 1,476 and sp+44, with more equal words.
// (1) The size test of a path is plain now and has retail's "lsrs". getPathIndex() starts with a null test, so the compiler
// no longer sees that a call follows; the branch gets a share of 0.50 and the loop over the nodes a frequency of 12.
// (2) Correction to note (4) of round 26: 0.50 is not enough for the layout. Within 10 percent the compiler lets the rarer
// successor follow the test. So the share is about 0.40 to 0.47, or the lines are more frequent than the test for a human.
// A call (0.29) with a constant result of a late helper (0.67) would give 0.45; no natural form of that is known.
// (3) Wrong way edges: the middle is the sum of the corners "n - 1" and "n % 3" in this order, and it comes before the
// center in all three. The blue edge has the shape of all 161 words now, and its calculations stand in retail's order.
// (4) The red edge calculates the same values as retail in one block; only their order and the registers differ.
// (5) The 17 missing instructions: 8 in the lines of the paths, 2 in the current triangle, and 7 in the flag tests, the
// reloads of the flags and the short blocks behind the end. The boxes and the jump markers have retail's number.
// (6) Tried without gain. Path: a second null test in the condition or around the lines (the loop falls to 10 and the lines
// stay in place), a null test with "&&" (retail does not test the attributes again), the test for a human first. Edges:
// named corners, "+=" and "*=" for the middle or the center, a named sum, the third corner first. Red edge: the field as
// unsigned int or unsigned char, or read again at each use.
// Round 28 (14 searches, about 60 forms): 3,940 instructions, frame 1,476 and sp+44. The paths have all 677 instructions of
// retail now, and their blocks stand in retail's order. getPathIndex() and the height as a parameter are gone.
// (1) The size test of a path is an early return in a function that GCC expands late. That gives the lines a share of 0.39.
// A share below 0.40 is not followed in the first round of the block reordering, so the lines move behind the end of the
// function; and the loop over the nodes keeps a frequency of 12. So the bound of 0.40 in note (2) of round 27 was wrong.
// (2) The lines of a character are a second late function. Without it the locals of the nodes get the later slots and the
// frame falls to 1,468 bytes. Its call would lower its block to 0.29, so a null test of the converted pointer hides it.
// (3) The offset from the destination to the physical position is calculated before the first line of a character.
// (4) The index of a node is advanced in the call of GetPathPos(): retail keeps the index and the next one side by side.
// (5) The drive destination is a copy from a getter. Advanced in place or read directly, it has two stores too many.
// (6) The 7 missing instructions: heightmap 2 (a copy of the zero, a reloaded pointer), queue 3 (the offset of gPhysicMgr is
// spilled and loaded again), current triangle 2 (see below). The first five come from the register allocation. The flag
// tests, the axes, the camera, the police cars, the markers and the boxes have retail's number.
// (7) Current triangle: retail does not rotate the loop over the neighbors, and the further neighbors stand behind the end.
// By calculation, GCC rotates a loop if its back edge has more than 80 percent; here it has 91.
// So the lead is a loop with fewer iterations whose head still has a frequency of 10 or more.
// (8) Tried without gain. Current triangle: the further neighbors first (3,939 instructions, 60 fewer words of the same
// shape), late functions for a neighbor, with the early return on either side (some stay calls), a do loop, "i - 3 < count",
// size_t, "!=", a break. Paths: "used" on only one of the two functions, the test for a human inside its function, the
// comparison with the player in six forms, a named position or point for GetPathPos(). Red edge: a copy of the edge flags,
// another order of the fields, the layer reference.
// Still open in the paths: retail compares the index with the length, not the other way round, subtracts the object from
// the player, and has the slots of the two vectors of each GetPathPos() call exchanged.
// Round 29 (7 searches or probes, 19 forms): 15,944 bytes and 3,929 instructions, 11 fewer than round 28, but 41 more words
// of the same shape and 19 more equal ones. The current triangle gained most: 572 words of the same shape (551 before).
// (1) The neighbors in a triangle are plain words, compared with -1. That makes the test an access to an array of three
// elements. GCC derives a bound of four turns from it, so the back edge of the loop has 75 percent, not 91, and the further
// neighbors stand behind the end, with "bgt" as in retail. isValid() through a pointer cast hides the array. A union of the
// fields and a word in TriangleUID gives the same 75 percent, but then the fields are read by ldr and ubfx; retail has ldrh.
// (2) Still open there: the head of the loop has a frequency of 7. Below 10 GCC does not copy the test in front of the loop,
// so it enters the loop by a jump and multiplies by mla at its end. That explains most of the missing instructions.
// (3) The loop over the objects has 91 percent and a frequency of 2 here. In a static function of its own, without "used",
// nextOrPlayer() is expanded before the estimates: the loop has two exits, 95.5 percent and a frequency of 4, and the
// neighbors get 11, 6 and 6, all as measured in retail (3,945 instructions, 586 words of the same shape for the triangle).
// But that function moves the slots: 300 fewer equal words in all, and the axes are no longer exact. So the draft does not
// use it. The lead is an early expansion of nextOrPlayer() in draw() itself, with the section written in place.
// (4) With nested material tests the head has 9, but the address of the global offset table moves to sp+40.
// (5) Queue: the offset of gPhysicMgr is spilled here too, with the same cost (30), as the dump of the register allocator
// shows. Retail's reload takes the register that the constant 0xaaaaaaab gets next, so the value must be stored and loaded
// again. Here it takes a free one and drops both. So no weight is wrong; the 3 instructions follow from the other registers.
// The reloaded pointer of the heightmap looks like the same effect. The copy of the zero there is in place now.
// (6) Tried without gain. Current triangle: a do loop, a function for each object or for the neighbors, "used" on these
// (they stay calls, 3,257 to 3,481 instructions).
// Round 30 (10 searches or probes, 31 forms): 16,012 bytes and 3,946 instructions; 96 more words of the same shape and 255
// more equal ones. All sections of the current triangle but the last have retail's shape, and the queue is exact.
// (1) The step to the next object assigns "object" in each branch here. Then the head of the loop has several back edges
// before the estimates, and GCC finds two exits (95.5 percent, frequency 4, neighbors 11, 6 and 6, as measured in retail).
// nextOrPlayer() is expanded as early in draw(), but it returns through a variable, so the branches meet before the head.
// drawPaths() does not need this, because it is expanded into draw() after its own clean-up has merged them.
// (2) The test and the neighbors in the triangle read the identifier from "ground", the further neighbors and the corners
// through "uid". Of the forms tried, only this keeps them apart, so GCC calculates the triangle again for the further ones,
// as retail does. The reason in the real source is not known; a method with int parameters for one of them was further away.
// (3) neighbors[] holds TriangleUID again (the crossing edge needs it: 114 of 114 words have retail's shape), and only the
// test reads words, through a reference to an array of three. That keeps the bound of round 29.
// (4) The extra spill of the offset of gPhysicMgr in the queue came by itself with this. So note (5) of round 29 was right.
// (5) Red and marked edge: one value decides the registers. In retail the z of the third corner of the center shares s7 with
// the sum; here it gets s13, because the constant 30 is set after the last sum of the center (before it in retail), and the
// two other corners exchange their registers. In the blue edge the constant is set early. Without effect or gain: the
// center written in the call (same code), a named offset of 30 units (3,924 instructions).
// (6) Tried without gain. Current triangle: a do loop with the new step (3,953), a named offset for the further neighbors
// (3,942), copies of the identifier (3,872 to 3,975), the attributes read again (3,995).
// Round 31 (18 searches or probes, about 200 forms): 16,020 bytes and 3,946 instructions; 138 more words of the same
// shape and 325 more equal ones. All blocks stand in retail's order now, and the boxes are exact but for three words.
// (1) First tests: the condition is an inline function, needsDriver(). In place, its first branch has 71 percent, because a
// call follows; in a function it has 50. Then the next block is rounded to a frequency of 0, and the two successors of the
// second test are equal, so the one that loads the constants follows the test. This also gave the order of all later blocks.
// (2) Boxes: the object from GetFirst() is the variable of the loop. So note (4) of round 19 is out of date.
// (3) Heightmap: the segment reference comes before hasMaterial, and the tests of the materials read through it. That gives
// retail's copy of the zero. The test of a layer needs no named value any more.
// (4) Reversed comparison in a path: a height with a name in the red and the marked edge shifts the SSA names. Only the
// number of names matters (two of these, or one with the blue or the crossing edge), so the place is not proven.
// (5) The last missing instruction: after two tests of the materials retail loads the segment pointer again ("ldr r7"). Here
// the reload pass inherits it. hasMaterial is at sp+108 in retail. The order of the slots follows from the frequencies in the
// allocator, which means less than 15 for it there; here it has 17, like the counter i. Declared outside the loop over the
// segments, it gives the counter retail's slot sp+60 (3 more equal words), but not the rest.
// (6) Two reversed comparisons are left, i in the heightmap and j in the wrong way loops. The loop optimizer makes a new name
// for the converted counter and takes the name released last. Retail has an old (low) name there; here the inner loop
// releases only one, and the counter needs the third. Without effect: 40 forms of the constructor of TriangleUID and local
// references to the vectors. Worse: size_t for either counter.
// (7) Red and marked edge, without effect: the named height in front of the center, the offset as the first operand. Worse: a
// center or middle that holds the height already, or "+=" for the height (frame 1,428 or 1,452).
// (8) Contacts, color of the second line: retail stores red and green at once, and only blue lacks the uxtb, so blue goes
// straight into its field. Tried: 24 orders, types and setters for the stores, 12 orders of the calculation, 4 forms for the
// points of a line (retail loads x before y in the first line).
// Round 32 (16 searches or probes, about 110 forms): 16,024 bytes and 3,947 instructions, both equal to retail; 42 more
// words of the same shape and 151 more equal ones. The red, the marked and the blue edge are exact but for spill slots.
// (1) The reload of the segment pointer: hasMaterial = hasMaterial || materials[j] < 8, in a loop without an exit. The
// compiler leaves the same tests as with a break, but the reload pass loads the pointer again after the second one.
// (2) All three edges: the two corners are named values, then comes the center, then the middle. In the blue edge the
// corners hold the 5 units of height already. This replaces the remarks above that the middle comes before the center.
// (3) Arrows: normalize() is a statement of its own in both loops. That gives retail's registers for the direction, and
// both together also gave the comparison of i in the heightmap its order (a shift of the SSA names).
// (4) hasMaterial outside the loop over the segments gives the counter i retail's slot. hasMaterial itself still has a
// sum of 17 in the allocator, 13 of it from the test in the layer loop (frequency 138). See round 33: the sum is right.
// Eight helpers for the test of a layer kept 138 or changed the code.
// (5) First section: its different words have one cause. The address of the temporary material and the materials manager
// both cost 40, and the tie goes to the manager. If getSolidMaterial() returns from both arms, the address costs more
// and the part up to the call of makeIdentity is exact, but the two calls of getMaterialInstance() are not merged,
// because GCC moves the address in the cold arm in front of the first call (4 equal instructions, 5 needed): 5 or 6
// instructions too many. Without effect: getSolidRenderer(), a named manager, eight forms of setMaterial(material). A
// named material: 3,938.
// (6) Contacts: the dimmed color as a named value gives 7 more equal words and 5 fewer of the same shape. The body of
// operator* in ten other forms: no effect, or 3 and more instructions too few. Named ends of a line: 3,925 to 3,976.
// (7) Paths, without effect: five forms of the comparison with the player, one function for the position on the path,
// start and end declared the other way round. Named results of GetPathPos(): 3,931 to 3,976.
// (8) Heightmap, tried for (1): loops with an index, a counter that runs down, the first material apart, functions of
// the segment. An index as the result has 3,961. The comparison of j in the wrong way loops: ten forms of named values.
// Round 33: 16,024 bytes, 3,947 instructions. The condition of the crossing edge is a function, isCrossing(), that returns
// early inside "if (arrows)". Its block keeps a frequency of 93 that way (45 in place), so the offset of the layer has a
// sum of 16 in the allocator, above the 15 of the corners, and shares the slot sp+108 with hasMaterial, as in retail.
// So hasMaterial did not need a smaller sum. It is declared inside the loop over the segments again.
// Contacts, first line: the ends come from toWorld(), which takes the point by value and assigns the three fields one by
// one. The line is exact with that (x is loaded before y). By reference it has 7 instructions too many, and a constructor
// call loads y first.
// Contacts, color of the second line: the product is written in place. Red, green and alpha are named values, blue is
// calculated in its assignment, and the fields are assigned in the order red, green, blue, alpha. This gives the masks of
// retail (only blue without uxtb). The same statements in a function keep red in its assignment, one instruction too few.
// Open, slots sp+52 and sp+56 of the heightmap: the counter of the layers and the offset of the segment are exchanged. A
// function for the test of a layer gives retail's slots, but 8 instructions too many; a counter as hasMaterial is worse.
// Open, first section: all seven forms of getSolidMaterial() that return from both arms make it exact (43 of 43 words) and
// have 6 instructions too many, because the address of the temporary moves in front of the first call in the cold arm.
// Open, points of the second contact line: retail loads x before the step of the pointer. Sixteen forms.
// Open, paths: retail has the temporaries of each call in the order of their identifiers and subtracts the object from the
// player, as written. A copy by the inliner reverses both. So the lines probably stand in draw() itself in retail. That form
// has "subs ip, ip, r4", but the loop over the nodes has a frequency of 5 (12 here) and four calls of translated() stay;
// with these inlined it has 3,951 instructions and a frame of 1,460 bytes. The frequencies are the next lead.
// Round 34 (9 probes or searches, no change of the code below): how retail's paths are written, and what is still missing.
// (1) The lines of the paths stand in draw() itself, and the step to the next object assigns "object" in each branch, as in
// the section of the current triangle. The loop then has 95.5 percent, and its lines a frequency of 11.
// (2) The axes of the player stand in draw() too, in an if. Identifiers, and with them the stack slots, follow the source.
// (3) With both, and no function marked "used", the code from +0x1e74 to +0x28f8 is retail's but for one comparison and the
// slots of six colors: both vectors of each GetPathPos() call and "subs ip, ip, r4" are right. The
// number of instructions (3,947) and the frame (1,476) stay retail's.
// (4) Why it is not the draft: the block of the axes has a share of 0.29 and a frequency of 0, as in retail (round 22), and
// GCC does not expand translated() and scaled() late in such a block. With a branch hint they are expanded, but the axes and
// the paths change places. The lead is a helper with just these two calls: it does not make the code grow, so it can be
// expanded in a cold block.
// (5) Colors at sp+200 to sp+252: a named color for the police cars and an operator* that returns SColor(...) give all 14
// slots together with (1) and (2). The body that gives the masks of the second contact line (red, green and alpha named,
// then "SColor result;" and the four fields) keeps its slot at sp+252 instead of sp+200, which moves all 14.
// Round 35: the code is on a new base, 19 of 4,006 words differ (114 before). No function is marked "used" any more, and the
// fitted null test of the character is gone. 16,024 bytes, frame 1,476.
// The axes and the paths stand in draw() itself, as round 34 describes. The axes are exact with pointAlong(). GCC expands a
// call in a block of frequency 0 only if the code does not grow over all calls. translated() and scaled() have 9
// instructions, each call saves 4, and two cold calls are left: 2 * 5 - 9 = 1, one instruction too many. A function around
// these two calls does not help, because GCC expands it first and is left with the same two calls, also if it is called once.
// The estimate for a call contains three words for a vector by value. pointAlong() takes the direction that way, calculates
// the sums itself and does not grow. Twenty-nine forms: with the point by value or a constructor call the stack slots differ.
// Colors at sp+200 to sp+252: all in place, with the named color of the police cars and an unnamed result in operator*.
// Contacts: exact. Both lines take their ends from toWorld(). In operator*, red, green and alpha are named values and blue is
// calculated between the stores. On ARM a constructor returns "this" behind a label, and the label ends the basic block, so
// red is not moved into its store. A named result has this label too, but GCC gives the variables of a scope their slots
// last (sp+252). "SColor()" filled by setters that return the color has the label and no name (sp+200, as retail).
// Comparisons: GCC puts the SSA name with the lower version first. A length from a function gets its name when the function is
// expanded, so it is younger than the index, and retail's order follows: getPathLength() at all four places in the paths
// gives +0x2860 and, through the names that are free again, +0x1a7c. With path.size() > 0 or hasPath() it is the same.
// Open: the first section (14 words). The address of the temporary needs one reference more than the manager (both 40, the
// higher number wins). With setMaterial() in both arms of the technique test it has 50 and gets r5 as in retail, but the arms
// are not merged again (7 instructions too many). A named material moves to sp+432, so retail has a temporary. A named
// manager and four forms of getSolidRenderer() have no effect.
// Open: +0x8f8. GCC sorts the sides when it expands isCrossing(). If the value of the test is also returned ("if (crossing)
// return crossing;"), the order is retail's, but the branch has 39 percent instead of 28 and the slots sp+48 and sp+52 are
// exchanged. 51 forms of the function in two searches. +0x6a8 and +0x13a4: the index gets a new name in the pass ivopts.
// Other types of the counters (38 forms) change much more.
// Slots sp+52 and sp+56: right. The counter of the layers had a sum of 252, the offset of the segment 254. The block of the
// layer test weighs more if the test of hasMaterial is taken less often: "!(hasMaterial > 0)" gives that. It is the one
// branch hint of this function. A plain source for the same estimate is still to be found.
// Notes of rounds 9 to 34 about "used", drawPlayerAxes(), drawPathLines() and the colors of the contacts are history.
// Round 36 (two searches, 54 new forms, and two probes; no change of the code but the comment of the hint). The sides of the
// three open comparisons come from two passes:
// (1) +0x6a8 (counter i) and +0x13a4 (counter j): ivopts writes the converted counter again and takes the name that was
// released last. The new counters of the loop take two names first. So the loop inside, which is done before, must release
// three old names or more, and it releases one here (a conversion of k in the constructor of TriangleUID). The names below it
// are virtual ones from 4,588 to 4,611, all younger than the sizes (925 to 1,025). Twenty-eight types and bodies of the
// constructor give the same code. What would do it: a size_t counter that ivopts puts in the place of k.
// (2) +0x8f8: the early inliner folds the comparison in isCrossing() and puts j (356) in front of the layer (965).
// References, other integer types and a segment as the argument: the same order or a length that is wrong.
// First section: the temporary's address and the manager both have a sum of 40, and the address has the lower allocno number
// (301 and 305), so it is colored second. It needs 50. Two calls of getMaterialInstance() give that, but the scheduler lifts
// the address over createMaterialRenderer(), which retail does not show. Two calls of setMaterial() give it too, but the move
// of the technique has to wait for getTechnique() in one arm only, so the arms cannot be merged.
// Sections of retail with the words that have the same shape (instruction without registers and offsets) and
// the words that are fully equal, each against the best window of this draft:
//   3ad788-3ad8e4 debug flags, material, world transform, circles: different (87 words, 84 same shape, 76 equal)
//   3ad8e4-3ad994 color table: exact (44 words, 44 same shape, 44 equal)
//   3ad994-3adbbc heightmap, choice of segments and layers: exact (138 words, 138 same shape, 138 equal)
//   3adbbc-3ade94 heightmap, triangle lines: different (167 words, 166 same shape, 165 equal)
//   3ade94-3ae070 wrong way, loops and flags: exact (119 words, 119 same shape, 119 equal)
//   3ae070-3ae238 wrong way, crossing edge: same shape, other registers (114 words, 114 same shape, 113 equal)
//   3ae238-3ae368 wrong way, arrows of the crossing edge: exact (76 words, 76 same shape, 76 equal)
//   3ae368-3ae5f4 wrong way, blue edge: exact (161 words, 161 same shape, 161 equal)
//   3ae5f4-3ae890 wrong way, marked edge: exact (167 words, 167 same shape, 167 equal)
//   3ae890-3aeb3c wrong way, red edge: different (171 words, 170 same shape, 169 equal)
//   3aeb3c-3aee30 wrong way, arrows of the marked edge: exact (189 words, 189 same shape, 189 equal)
//   3aee30-3aef20 intersection queue: exact (60 words, 60 same shape, 60 equal)
//   3aef20-3af000 bodies: exact (41 words, 41 same shape, 41 equal)
//   3af000-3af1c0 contacts, points of the first body: exact (112 words, 112 same shape, 112 equal)
//   3af1c0-3af394 contacts, normals and points: exact (117 words, 117 same shape, 117 equal)
//   3af394-3af44c end and flag tests: exact (46 words, 46 same shape, 46 equal)
//   3af44c-3af5fc player axes: exact (101 words, 101 same shape, 101 equal)
//   3af5fc-3af7c0 path, node list: exact (113 words, 113 same shape, 113 equal)
//   3af7c0-3af980 path, lines between nodes: exact (112 words, 112 same shape, 112 equal)
//   3af980-3afb20 path, destination: exact (104 words, 104 same shape, 104 equal)
//   3afb20-3afce0 path, waypoints: exact (112 words, 112 same shape, 112 equal)
//   3afce0-3afeb0 path, drive destination: exact (116 words, 116 same shape, 116 equal)
//   3afeb0-3b0080 path, remaining lines: exact (116 words, 116 same shape, 116 equal)
//   3b0080-3b0244 camera target: same shape, other registers (113 words, 113 same shape, 109 equal)
//   3b0244-3b0344 police cars, flag tests: exact (64 words, 64 same shape, 64 equal)
//   3b0344-3b0430 jump markers: exact (50 words, 50 same shape, 50 equal)
//   3b0430-3b0620 current triangle, neighbor count and first corner: exact (124 words, 124 same shape, 124 equal)
//   3b0620-3b0810 current triangle, further corners: exact (124 words, 124 same shape, 124 equal)
//   3b0810-3b0a00 current triangle, more neighbors: exact (124 words, 124 same shape, 124 equal)
//   3b0a00-3b0c00 current triangle, positions: exact (128 words, 128 same shape, 128 equal)
//   3b0c00-3b0efc current triangle, lines: exact (185 words, 185 same shape, 185 equal)
//   3b0efc-3b10c0 bounding boxes, first player boxes: exact (113 words, 113 same shape, 113 equal)
//   3b10c0-3b1280 bounding boxes, other player boxes: exact (112 words, 112 same shape, 112 equal)
//   3b1280-3b1440 bounding boxes, object loop: exact (112 words, 112 same shape, 112 equal)
//   3b1440-3b1620 bounding boxes, vehicles: exact (115 words, 115 same shape, 115 equal)
// 35 sections, 30 exact, 2 same shape; 3947 words, 3942 same shape, 3927 equal
//
// GS3DStuff::draw. The outline of the bounding boxes, the bodies and the player's axes follows gangstar-mv-decomp,
// src/game/rendering/GS3DStuff.cpp; the path section follows Character::debugPathFinding. The class views declare only
// what the function uses, and members and slots named unknown_ have no confirmed use.
//
// The b2 types are altered partial declarations.
// Copyright (c) 2006-2009 Erin Catto http://www.gphysics.com
// This software is provided 'as-is', without any express or implied
// warranty. In no event will the authors be held liable for any damages
// arising from the use of this software.
// Permission is granted to anyone to use this software for any purpose,
// including commercial applications, and to alter it and redistribute it
// freely, subject to the following restrictions:
// 1. The origin of this software must not be misrepresented; you must not
// claim that you wrote the original software. If you use this software
// in a product, an acknowledgement in the product documentation would be
// appreciated but is not required.
// 2. Altered source versions must be plainly marked as such, and must not be
// misrepresented as being the original software.
// 3. This notice may not be removed or altered from any source distribution.
typedef __SIZE_TYPE__ size_t;

extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);

// Slots of a virtual table whose functions are not needed here.
#define UNKNOWN_SLOTS_4(n) \
    virtual void unknown_##n##_0(); \
    virtual void unknown_##n##_4(); \
    virtual void unknown_##n##_8(); \
    virtual void unknown_##n##_c();
#define UNKNOWN_SLOTS_16(n) UNKNOWN_SLOTS_4(n##0) UNKNOWN_SLOTS_4(n##1) UNKNOWN_SLOTS_4(n##2) UNKNOWN_SLOTS_4(n##3)

template <class T> class GameAllocator {};

namespace std {
template <class T, class Allocator = GameAllocator<T> > class vector {
public:
    size_t size() const { return last - first; }
    T &operator[](size_t index) { return first[index]; }
    const T &operator[](size_t index) const { return first[index]; }

private:
    T *first;
    T *last;
    T *limit;
};
}

namespace boost {
template <class T> class intrusive_ptr {
public:
    ~intrusive_ptr();
    T *get() const { return px; }

private:
    T *px;
};
}

namespace glitch {
namespace core {
template <class T> class vector3d {
public:
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d &other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d &operator=(const vector3d &other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }
    vector3d operator+(const vector3d &other) const;
    vector3d operator-(const vector3d &other) const;
    vector3d operator*(T scale) const;
    vector3d &operator+=(const vector3d &other)
    {
        X += other.X;
        Y += other.Y;
        Z += other.Z;
        return *this;
    }
    vector3d &operator*=(T scale)
    {
        X *= scale;
        Y *= scale;
        Z *= scale;
        return *this;
    }
    vector3d &normalize()
    {
        T length = X * X + Y * Y + Z * Z;
        if (length != 0) {
            length = T(1) / __builtin_sqrtf(length);
            X *= length;
            Y *= length;
            Z *= length;
        }
        return *this;
    }

    T X, Y, Z;
};

template <class T> class aabbox3d {
public:
    aabbox3d() : MinEdge(3.40282347e+38f, 3.40282347e+38f, 3.40282347e+38f),
                 MaxEdge(-3.40282347e+38f, -3.40282347e+38f, -3.40282347e+38f) {}
    aabbox3d(const vector3d<T> &low, const vector3d<T> &high) : MinEdge(low), MaxEdge(high) {}
    aabbox3d(const aabbox3d &other) : MinEdge(other.MinEdge), MaxEdge(other.MaxEdge) {}
    aabbox3d &operator=(const aabbox3d &other)
    {
        MinEdge = other.MinEdge;
        MaxEdge = other.MaxEdge;
        return *this;
    }

    vector3d<T> MinEdge;
    vector3d<T> MaxEdge;
};

template <class T> class CMatrix4 {
public:
    CMatrix4() : isIdentity(false) { makeIdentity(); }
    CMatrix4(const CMatrix4 &other);
    CMatrix4 &makeIdentity();
    T &operator()(int row, int column)
    {
        isIdentity = false;
        return M[row * 4 + column];
    }

    T M[16];
    bool isIdentity; // the name is inferred
};
}

namespace collada {
class CColladaFactory;
}

namespace video {
enum E_MATERIAL_TYPE { EMT_SOLID = 0 };
enum E_TRANSFORMATION_STATE { ETS_WORLD = 0 };

class SColor {
public:
    SColor() {}
    SColor(unsigned int red, unsigned int green, unsigned int blue, unsigned int alpha)
    {
        r = red;
        g = green;
        b = blue;
        a = alpha;
    }
    unsigned int getRed() const { return r; }
    unsigned int getGreen() const { return g; }
    unsigned int getBlue() const { return b; }
    unsigned int getAlpha() const { return a; }
    // The setters that return the color are inferred from the code of operator*.
    SColor &setRed(unsigned int red) { r = red; return *this; }
    SColor &setGreen(unsigned int green) { g = green; return *this; }
    SColor &setBlue(unsigned int blue) { b = blue; return *this; }
    SColor &setAlpha(unsigned int alpha) { a = alpha; return *this; }
    SColor operator*(float scale) const;

    union {
        struct {
            unsigned int r : 8;
            unsigned int g : 8;
            unsigned int b : 8;
            unsigned int a : 8;
        };
        unsigned int value;
    };
};

inline unsigned char limitToByte(unsigned int value) { return value < 255 ? value : 255; }

inline SColor SColor::operator*(float scale) const
{
    const unsigned char red = limitToByte((unsigned int)(getRed() * scale));
    const unsigned char green = limitToByte((unsigned int)(getGreen() * scale));
    const unsigned char alpha = limitToByte((unsigned int)(getAlpha() * scale));
    return SColor().setRed(red).setGreen(green).setBlue(limitToByte((unsigned int)(getBlue() * scale))).setAlpha(alpha);
}

class CMaterial {
public:
    unsigned char getTechnique() const;
};

class CVertexAttributeMap;

class CMaterialRendererManager {
public:
    unsigned short createMaterialRenderer(E_MATERIAL_TYPE type, collada::CColladaFactory *factory);
    boost::intrusive_ptr<CMaterial> getMaterialInstance(unsigned short renderer, bool unknown);
    boost::intrusive_ptr<CMaterial> getSolidMaterial(bool unknown)
    {
        unsigned short renderer = solidRenderer;
        if (renderer == 0xffff)
            renderer = createMaterialRenderer(EMT_SOLID, 0);
        return getMaterialInstance(renderer, unknown);
    }

    unsigned char unknown_00[96];
    unsigned short solidRenderer;
};

class IVideoDriver {
public:
    UNKNOWN_SLOTS_16(0)
    virtual void unknown_40();
    virtual void unknown_44();
    virtual void unknown_48();
    virtual void setTransform(E_TRANSFORMATION_STATE state, const core::CMatrix4<float> &matrix);
    UNKNOWN_SLOTS_4(5)
    UNKNOWN_SLOTS_4(6)
    UNKNOWN_SLOTS_4(7)
    virtual void unknown_80();
    virtual void setOption(int option, bool enabled);

    void setMaterial(const boost::intrusive_ptr<CMaterial> &material, unsigned char technique,
                     const boost::intrusive_ptr<CVertexAttributeMap> *attributes);
    void setMaterial(const boost::intrusive_ptr<CMaterial> &material)
    {
        setMaterial(material, material.get() ? material.get()->getTechnique() : 0xff, 0);
    }

    unsigned char unknown_04[192];
    CMaterialRendererManager *materials;
};
}

namespace scene {
class ISceneNode {
public:
    UNKNOWN_SLOTS_16(0)
    virtual void unknown_40();
    virtual void unknown_44();
    virtual const core::aabbox3d<float> &getTransformedBoundingBox() const;
    virtual void unknown_4c();
    virtual const core::CMatrix4<float> &getAbsoluteTransformation() const;
};
}
}

typedef glitch::core::vector3d<float> Vector3;
typedef glitch::core::aabbox3d<float> BoundingBox;
using glitch::video::SColor;

struct b2Vec2 {
    float x, y;
};

struct b2Transform {
    b2Vec2 position;
    b2Vec2 column1; // rotation matrix
    b2Vec2 column2;
};

struct b2AABB {
    b2Vec2 lowerBound;
    b2Vec2 upperBound;
    float bottom;
    float top;
};

class b2Shape {
public:
    virtual ~b2Shape();

    int type;
    float radius;
};

struct BodyOwner;

class b2Body {
public:
    const b2Transform &GetTransform() const { return transform; }
    b2Vec2 GetZSpanFromPoint(b2Shape *shape, const b2Vec2 &point) const;

    int unknown_00[3];
    b2Transform transform;
    unsigned char unknown_24[80];
    b2Body *next;
    unsigned char unknown_78[44];
    BodyOwner *owner; // the user data
};

class b2Fixture {
public:
    b2Body *GetBody() const { return body; }
    b2Shape *GetShape() const { return shape; }

    b2AABB aabb;
    unsigned char unknown_18[8];
    b2Body *body;
    b2Shape *shape;
};

struct b2Manifold {
    unsigned char unknown_00[60];
    int pointCount;
};

struct b2WorldManifold {
    void Initialize(const b2Manifold *manifold, const b2Transform &transformA, float radiusA,
                    const b2Transform &transformB, float radiusB);

    b2Vec2 normal;
    b2Vec2 points[2];
};

class b2Contact {
public:
    void GetWorldManifold(b2WorldManifold *worldManifold) const
    {
        const b2Body *bodyA = fixtureA->GetBody();
        const b2Body *bodyB = fixtureB->GetBody();
        const b2Shape *shapeA = fixtureA->GetShape();
        const b2Shape *shapeB = fixtureB->GetShape();
        worldManifold->Initialize(&manifold, bodyA->GetTransform(), shapeA->radius, bodyB->GetTransform(),
                                  shapeB->radius);
    }

    unsigned char unknown_00[12];
    b2Contact *next;
    unsigned char unknown_10[32];
    b2Fixture *fixtureA;
    b2Fixture *fixtureB;
    b2Manifold manifold;
};

class b2World {
public:
    unsigned char unknown_00[0x19214];
    b2Contact *contacts;
    unsigned char unknown_19218[16];
    b2Body *bodies;
};

// World units per physics unit.
static const float PHYSICS_SCALE = 100.0f;

struct HeightmapTriangle;
struct HeightmapSegment;
struct HeightmapLayer;

// Names one triangle of the height map. All bits set means no triangle.
class TriangleUID {
public:
    TriangleUID() {}
    TriangleUID(int segment, int layer, int triangle)
        : unknown_00(1), triangle(triangle), layer(layer), segment(segment) {}

    bool isValid() const { return *reinterpret_cast<const int *>(this) != -1; }
    bool isIntersection() const;
    bool isInMainLayer() const;
    const HeightmapSegment &getSegment() const;
    const HeightmapLayer &getLayer() const;
    const HeightmapTriangle &getTriangle() const;
    Vector3 getPosition(int corner) const;
    void getPositions(Vector3 &a, Vector3 &b, Vector3 &c) const;
    const TriangleUID &getNeighbor(int index) const;

    unsigned short unknown_00 : 1;
    unsigned short triangle : 15;
    unsigned short layer : 3;
    unsigned short segment : 13;
};

// Position within the height map; X and Y are stored in units of four.
struct HeightmapVertex {
    Vector3 getPosition() const { return Vector3(x * 4, y * 4, z); }

    short x;
    short y;
    short z;
};

// Edges of a triangle by number, 1 to 3, or 0 for none. The names are inferred from what draw shows.
struct WrongWay {
    unsigned char red : 2;
    unsigned char marked : 2; // with arrows along the next edge
    unsigned char blue : 2;
    unsigned char arrows : 2; // number of arrows
};

struct HeightmapTriangle {
    // Neighbors beyond the three edges.
    const TriangleUID *getMoreNeighbors() const;
    // All bits of the identifier are set if there is no neighbor.
    bool hasNeighbor(int index) const { return reinterpret_cast<const int (&)[3]>(neighbors)[index] != -1; }

    TriangleUID neighbors[3];
    unsigned short vertices[3];
    WrongWay wrongWay;
    unsigned char unknown_13[5];
    int firstMoreNeighbor;
    unsigned short moreNeighborCount;
};

struct HeightmapLayer {
    std::vector<HeightmapTriangle> triangles;
    unsigned char unknown_0c[12];
    bool hasIntersections;
};

struct HeightmapSegment {
    unsigned char materials[8]; // the layer of each material; the first one is the main layer
    std::vector<HeightmapLayer> layers;
    std::vector<HeightmapVertex> vertices;
    int unknown_20;
};

// An entry of the queues for crossings. The names are inferred.
struct Intersection {
    Vector3 getCenter() const { return center; }

    unsigned char unknown_00[8];
    Vector3 center;
    float squaredRadius;
};

struct PhysicMgr {
    std::vector<Intersection> intersections;
    std::vector<HeightmapSegment> segments;
    unsigned char unknown_18[8];
    TriangleUID *moreNeighbors;
};

extern PhysicMgr gPhysicMgr;

inline const TriangleUID *HeightmapTriangle::getMoreNeighbors() const
{
    return moreNeighborCount ? gPhysicMgr.moreNeighbors + firstMoreNeighbor : 0;
}

inline const HeightmapSegment &TriangleUID::getSegment() const { return gPhysicMgr.segments[segment]; }
inline const HeightmapLayer &TriangleUID::getLayer() const { return getSegment().layers[layer]; }
inline const HeightmapTriangle &TriangleUID::getTriangle() const { return getLayer().triangles[triangle]; }
inline bool TriangleUID::isInMainLayer() const { return layer == getSegment().materials[0]; }
inline bool TriangleUID::isIntersection() const
{
    if (!isValid())
        return false;
    return getLayer().hasIntersections && !isInMainLayer();
}
inline Vector3 TriangleUID::getPosition(int corner) const
{
    const unsigned short *vertices = getTriangle().vertices;
    return getSegment().vertices[vertices[corner]].getPosition();
}
inline void TriangleUID::getPositions(Vector3 &a, Vector3 &b, Vector3 &c) const
{
    Vector3 *positions[3] = { &a, &b, &c };
    const HeightmapSegment &owner = getSegment();
    const unsigned short *vertices = getTriangle().vertices;
    for (int i = 0; i < 3; ++i)
        *positions[i] = owner.vertices[vertices[i]].getPosition();
}
inline const TriangleUID &TriangleUID::getNeighbor(int index) const
{
    if (index < 3)
        return getTriangle().neighbors[index];
    return getTriangle().getMoreNeighbors()[index - 3];
}

class PhysicAttributes {
public:
    // Inferred, like the function of the same name in CharacterDebug.cpp: retail compares the index first.
    int getPathLength() const { return pathLength; }
    Vector3 GetPathPos(int index, Vector3 position, bool useLane);

    Vector3 getPathDestination() const { return pathDestination; }

    static b2World *s_world;

    // Uncertain purpose.
    struct Ground {
        TriangleUID triangle;
    };

    unsigned char unknown_00[48];
    std::vector<TriangleUID> path;
    unsigned char unknown_3c[12];
    Vector3 pathDestination;
    int unknown_54;
    int pathLength;
    int pathIndex;
    float pathProgress;
    unsigned char unknown_64[4];
    b2Vec2 physicPosition; // the name is inferred
    unsigned char unknown_70[36];
    Ground *ground;
};

class Path {
public:
    bool getWaypoint(int index, Vector3 &position) const;
    int getWaypointCount() const { return waypoints.size(); }

    unsigned char unknown_00[164];
    std::vector<Vector3> waypoints;
};

struct ObjectInfo {
    unsigned char unknown_00[24];
    unsigned long long flags;
    bool isVehicle;
};

class LevelObject {
public:
    UNKNOWN_SLOTS_16(0)
    UNKNOWN_SLOTS_4(4)
    UNKNOWN_SLOTS_4(5)
    virtual void unknown_60();
    virtual void unknown_64();
    virtual bool IsVisible() const;
    virtual Vector3 GetPosition() const;
    virtual void unknown_70();
    virtual Vector3 GetRight() const;
    virtual Vector3 GetFront() const;
    virtual void unknown_7c();
    virtual void unknown_80();
    virtual void unknown_84();
    virtual void unknown_88();
    virtual b2Body *getBody() const;
    UNKNOWN_SLOTS_4(9)
    UNKNOWN_SLOTS_4(a)
    virtual void unknown_b0();
    virtual void unknown_b4();
    virtual void unknown_b8();
    virtual const BoundingBox &getBoundingBox();

    bool isVehicle() const { return info->isVehicle; }
    bool isHuman() const { return (info->flags & 2) != 0; }

    unsigned char unknown_04[16];
    LevelObject *next;
    unsigned char unknown_18[20];
    PhysicAttributes *physicAttributes;
    unsigned char unknown_30[28];
    const ObjectInfo *info;
    int metatype;
};

struct BodyOwner {
    LevelObject *object;
};

class CollisionMesh {
public:
    const BoundingBox &getAABB() const;
};

class Vehicle : public LevelObject {
public:
    glitch::scene::ISceneNode *getMesh();

    unsigned char unknown_54[76];
    CollisionMesh collisionMesh;
};

class Character : public LevelObject {
public:
    Vector3 getDestination() const { return destination; }
    Vector3 getDriveDestination() const { return driveDestination; }

    unsigned char unknown_54[2056];
    Vector3 destination;
    unsigned char unknown_868[172];
    Path *path;
    unsigned char unknown_918[484];
    Vector3 driveDestination;
};

class Player : public Character {
public:
    static Player *s_player;
};

// A place where the player can jump, with two linked areas. All names are inferred.
class JumpMarker : public LevelObject {
public:
    enum { METATYPE = 291 };

    struct Link {
        JumpMarker *marker;
        unsigned char unknown_04[28];
    };

    unsigned char unknown_54[64];
    Link *links;
    int linkCount;
    BoundingBox area;
};

class GameObjectManager {
public:
    LevelObject *GetFirst(int list) const;

    struct Group {
        unsigned char unknown_00[36];
        int *begin;
        int *end;
        unsigned char unknown_2c[12];
    };

    // Whether objects of this metatype share the police force's knowledge.
    static bool isCop(int metatype)
    {
        const Group &group = sGom.groups[metatype];
        return group.begin != group.end && *group.begin >= 0;
    }

    unsigned char unknown_00[16];
    Group *groups;

    static GameObjectManager sGom;
};

class SpawnMgr {
public:
    void DbgDrawCircles();
};

extern SpawnMgr gSpawnMgr;

class Camera {
public:
    class LookAt {
    public:
        Vector3 getPosition() const;

        glitch::scene::ISceneNode *node;
    };
};

class CameraManager {
public:
    static CameraManager *getInstance();

    unsigned char unknown_00[48];
    Camera::LookAt lookAt;
};

glitch::video::IVideoDriver *GetVideoDriver();

extern bool gDebugCollisionShape;
extern bool gDebugCollisionAABB;
extern bool gDebugCollisionFatAABB;
extern bool gDebugCollisionContactPair;
extern bool gDebugBoundingBoxes;
extern bool g_debugLookAt;
extern bool gDebugJumpMarkers;
extern bool gDebugAllHeightmap;
extern bool gDebugHeightmap[];
extern bool gDebugWrongWay;
extern bool gDebugCurrentTriangle;
extern bool gDebugIntersectionQueue;
extern bool gDebugCopPosition;
extern bool gDebugPathFinding;
extern float g_collisionFrontDistance;
extern float g_collisionUpperDistance;

class GS3DStuff {
public:
    static void draw();

    static void drawBody(b2Body *body, SColor color);
    static void drawPoint(Vector3 position, float heightOffset, float size, SColor color);
    static void drawCircle(const Vector3 &center, float radius, unsigned int segments, const SColor &color);
    static void drawBox(const BoundingBox &box);
    static void drawBox(const BoundingBox &box, const SColor &color);
    static void draw3DLineBuffered(const Vector3 &start, const Vector3 &end, SColor color);

    static GameObjectManager *gom;
};

// The names of the four helpers are inferred, as in CharacterInternal.h.
static inline Vector3 translated(const Vector3 &point, const Vector3 &offset)
{
    Vector3 sum(point);
    sum.X += offset.X;
    sum.Y += offset.Y;
    sum.Z += offset.Z;
    return sum;
}

static inline Vector3 scaled(const Vector3 &vector, float scale)
{
    Vector3 product(vector);
    product.X *= scale;
    product.Y *= scale;
    product.Z *= scale;
    return product;
}

static inline Vector3 difference(const Vector3 &left, const Vector3 &right)
{
    Vector3 result(left);
    result.X -= right.X;
    result.Y -= right.Y;
    result.Z -= right.Z;
    return result;
}

static inline Vector3 interpolated(const Vector3 &start, const Vector3 &end, float amount)
{
    return translated(start, scaled(difference(end, start), amount));
}

// The point at a distance from another one in a direction. This function and its name are inferred: retail has the axes of
// the player expanded in a block of frequency 0. GCC does that only if the code does not grow over all calls. The direction by
// value makes the call dear enough for that (see round 35 above), and the sums on a copy of the point load x first.
static inline Vector3 pointAlong(const Vector3 &point, Vector3 direction, float length)
{
    Vector3 end(point);
    end.X += direction.X * length;
    end.Y += direction.Y * length;
    end.Z += direction.Z * length;
    return end;
}

static inline Vector3 centerOf(const b2AABB &box)
{
    return Vector3((box.lowerBound.x + box.upperBound.x) * 0.5f * PHYSICS_SCALE,
                   (box.lowerBound.y + box.upperBound.y) * 0.5f * PHYSICS_SCALE,
                   (box.top + box.bottom) * PHYSICS_SCALE * 0.5f);
}

// Whether anything that needs the video driver is switched on. The name is inferred.
static inline bool needsDriver()
{
    return gDebugCollisionShape || gDebugCollisionAABB || gDebugCollisionFatAABB || gDebugCollisionContactPair
        || gDebugBoundingBoxes || g_debugLookAt;
}

// Whether the edge to the next layer is drawn. The name is inferred. The early return gives its block retail's frequency.
static inline bool isCrossing(int arrows, int i, int j)
{
    if (arrows) {
        if (gPhysicMgr.segments[i].materials[4] == j)
            return true;
    }
    return gPhysicMgr.segments[i].materials[5] == j;
}

// Changes a contact point to world units. The copy of the point and the single assignments give both lines their code.
static inline Vector3 toWorld(b2Vec2 point, float height)
{
    Vector3 result;
    result.X = point.x * PHYSICS_SCALE;
    result.Y = point.y * PHYSICS_SCALE;
    result.Z = height * PHYSICS_SCALE;
    return result;
}

// Draws everything that the debug menu has switched on.
void GS3DStuff::draw()
{
    glitch::video::IVideoDriver *driver = 0;
    if (needsDriver()) {
        driver = GetVideoDriver();
        driver->setMaterial(driver->materials->getSolidMaterial(true));
        driver->setTransform(glitch::video::ETS_WORLD, glitch::core::CMatrix4<float>());
        driver->setOption(4, true);
    }

    gSpawnMgr.DbgDrawCircles();

    if (gDebugBoundingBoxes) {
        LevelObject *object = GameObjectManager::sGom.GetFirst(0);
        if (Player::s_player->IsVisible()) {
            Vector3 position = Player::s_player->GetPosition()
                + Player::s_player->GetFront() * g_collisionFrontDistance + Vector3(0.0f, 0.0f, g_collisionUpperDistance);
            {
                const BoundingBox box(position - Vector3(10.0f, 10.0f, 10.0f), position + Vector3(10.0f, 10.0f, 10.0f));
                drawBox(box);
            }
            position = Player::s_player->GetPosition() + Vector3(0.0f, 0.0f, g_collisionUpperDistance)
                - Player::s_player->GetFront() * 30.0f;
            {
                const BoundingBox box(position - Vector3(10.0f, 10.0f, 10.0f), position + Vector3(10.0f, 10.0f, 10.0f));
                drawBox(box);
            }
            position = Player::s_player->GetPosition();
            {
                const BoundingBox box(position - Vector3(10.0f, 10.0f, 10.0f), position + Vector3(10.0f, 10.0f, 10.0f));
                drawBox(box);
            }
            position = Player::s_player->GetPosition() + Vector3(0.0f, 0.0f, -100.0f);
            {
                const BoundingBox box(position - Vector3(10.0f, 10.0f, 10.0f), position + Vector3(10.0f, 10.0f, 10.0f));
                drawBox(box);
            }
            drawBox(Player::s_player->getBoundingBox());
        }
        for (; object; object = object->next) {
            BoundingBox box;
            if (object->isVehicle()) {
                Vehicle *vehicle = static_cast<Vehicle *>(object);
                box = vehicle->collisionMesh.getAABB();
                drawBox(box, SColor(255, 0, 0, 255));
                box = vehicle->getMesh()->getTransformedBoundingBox();
            } else if (object->isHuman()) {
                box = object->getBody()->owner->object->getBoundingBox();
            }
            drawBox(box);
        }
    }

    if (gDebugJumpMarkers) {
        for (LevelObject *object = GameObjectManager::sGom.GetFirst(0); object; object = object->next) {
            if (object->metatype == JumpMarker::METATYPE) {
                JumpMarker *marker = static_cast<JumpMarker *>(object);
                if (marker->linkCount > 0) {
                    drawBox(marker->area, SColor(0, 0, 255, 255));
                    drawBox(marker->links[1].marker->area, SColor(0, 0, 255, 255));
                    drawBox(marker->links[2].marker->area, SColor(0, 0, 255, 255));
                }
            }
        }
    }

    if (g_debugLookAt) {
        CameraManager *cameras = CameraManager::getInstance();
        const Vector3 position = cameras->lookAt.getPosition();
        {
            glitch::core::CMatrix4<float> matrix(cameras->lookAt.node->getAbsoluteTransformation());
            draw3DLineBuffered(position,
                difference(position, scaled(Vector3(matrix(1, 0), matrix(1, 1), matrix(1, 2)), 100.0f)), SColor(255, 0, 0, 255));
        }
        {
            glitch::core::CMatrix4<float> matrix(cameras->lookAt.node->getAbsoluteTransformation());
            draw3DLineBuffered(position,
                translated(position, scaled(Vector3(matrix(0, 0), matrix(0, 1), matrix(0, 2)), 100.0f)), SColor(0, 255, 0, 255));
        }
        {
            glitch::core::CMatrix4<float> matrix(cameras->lookAt.node->getAbsoluteTransformation());
            draw3DLineBuffered(position,
                translated(position, scaled(Vector3(matrix(2, 0), matrix(2, 1), matrix(2, 2)), 100.0f)), SColor(0, 0, 255, 255));
        }
    }

    const SColor colors[9] = {
        SColor(255, 0, 0, 255), SColor(255, 255, 255, 255), SColor(0, 255, 0, 255),
        SColor(15, 15, 15, 255), SColor(15, 0, 0, 255), SColor(0, 0, 0, 255),
        SColor(0, 0, 255, 255), SColor(0, 0, 15, 255), SColor(255, 255, 0, 255)
    };
    for (int material = 0; material < 9; ++material) {
        if (gDebugAllHeightmap || gDebugHeightmap[material]) {
            for (int i = 0; i < gPhysicMgr.segments.size(); ++i) {
                const HeightmapSegment &segment = gPhysicMgr.segments[i];
                bool hasMaterial = false;
                for (int j = 0; j < 8; ++j) {
                    hasMaterial = hasMaterial || segment.materials[j] < 8;
                }
                for (int j = 0; j < segment.layers.size(); ++j) {
                    // The last color shows the segments without any material.
                    // Branch hint, the only one in this function: "> 0" on a bool means the same as the plain value.
                    // GCC estimates 27 percent for it, not 50, which puts two stack slots of this loop in retail's order.
                    if ((material == 8 && !(hasMaterial > 0)) || gPhysicMgr.segments[i].materials[material] == j)
                    {
                        const HeightmapLayer &layer = segment.layers[j];
                        for (int k = 0; k < layer.triangles.size(); ++k) {
                            const TriangleUID uid(i, j, k);
                            Vector3 a;
                            Vector3 b;
                            Vector3 c;
                            uid.getPositions(a, b, c);
                            a += Vector3(0.0f, 0.0f, 30.0f);
                            b += Vector3(0.0f, 0.0f, 30.0f);
                            c += Vector3(0.0f, 0.0f, 30.0f);
                            draw3DLineBuffered(a, b, colors[material]);
                            draw3DLineBuffered(b, c, colors[material]);
                            draw3DLineBuffered(c, a, colors[material]);
                        }
                    }
                }
            }
        }
    }

    if (gDebugWrongWay) {
        for (size_t i = 0; i < gPhysicMgr.segments.size(); ++i) {
            const HeightmapSegment &segment = gPhysicMgr.segments[i];
            for (int j = 0; j < segment.layers.size(); ++j) {
                const HeightmapLayer &layer = segment.layers[j];
                if (!layer.hasIntersections)
                    continue;
                for (int k = 0; k < layer.triangles.size(); ++k) {
                    const TriangleUID uid(i, j, k);
                    const WrongWay &wrongWay = uid.getTriangle().wrongWay;
                    const int red = wrongWay.red;
                    const int marked = wrongWay.marked;
                    const int blue = wrongWay.blue;
                    const int arrows = wrongWay.arrows;
                    if (red) {
                        const Vector3 first = uid.getPosition(red - 1);
                        const Vector3 second = uid.getPosition(red % 3);
                        const Vector3 center = scaled(translated(translated(uid.getPosition(0), uid.getPosition(1)), uid.getPosition(2)), 0.333333343f);
                        const Vector3 middle = scaled(translated(first, second), 0.5f);
                        const Vector3 up(0.0f, 0.0f, 30.0f);
                        draw3DLineBuffered(
                            translated(center, up), translated(middle, up),
                            SColor(255, 0, 0, 255));
                    }
                    if (marked) {
                        const Vector3 first = uid.getPosition(marked - 1);
                        const Vector3 second = uid.getPosition(marked % 3);
                        const Vector3 center = scaled(translated(translated(uid.getPosition(0), uid.getPosition(1)), uid.getPosition(2)), 0.333333343f);
                        const Vector3 middle = scaled(translated(first, second), 0.5f);
                        const Vector3 up(0.0f, 0.0f, 30.0f);
                        draw3DLineBuffered(
                            translated(center, up), translated(middle, up),
                            SColor(255, 0, 0, 255));
                        if (arrows) {
                            const Vector3 start = uid.getPosition(marked % 3);
                            Vector3 direction = difference(uid.getPosition((marked % 3 + 1) % 3), start);
                            direction.normalize();
                            for (int arrow = 0; arrow < arrows; ++arrow) {
                                draw3DLineBuffered(
                                    translated(translated(start, scaled(scaled(direction, arrow), 500.0f)), Vector3(0.0f, 0.0f, 30.0f)),
                                    translated(translated(start, scaled(scaled(direction, arrow + 1), 500.0f)), Vector3(0.0f, 0.0f, 30.0f)),
                                    SColor(0, arrow * 255 / arrows, 0, 255));
                            }
                        }
                    }
                    if (blue) {
                        const Vector3 first = translated(uid.getPosition(blue - 1), Vector3(0.0f, 0.0f, 5.0f));
                        const Vector3 second = translated(uid.getPosition(blue % 3), Vector3(0.0f, 0.0f, 5.0f));
                        const Vector3 center = scaled(translated(translated(uid.getPosition(0), uid.getPosition(1)), uid.getPosition(2)), 0.333333343f);
                        const Vector3 middle = scaled(translated(first, second), 0.5f);
                        draw3DLineBuffered(
                            translated(center, Vector3(0.0f, 0.0f, 30.0f)), translated(middle, Vector3(0.0f, 0.0f, 30.0f)),
                            SColor(0, 0, 255, 255));
                    }
                    if (isCrossing(arrows, i, j)) {
                        const HeightmapTriangle &triangle = gPhysicMgr.segments[i].layers[j].triangles[k];
                        for (int current = 0; current < 3; ++current) {
                            const TriangleUID &neighbor = triangle.neighbors[current];
                            if (neighbor.isIntersection()) {
                                const int previous = current == 0 ? 2 : current - 1;
                                const Vector3 start = uid.getPosition(previous);
                                Vector3 direction = difference(uid.getPosition(current), start);
                                direction.normalize();
                                for (int arrow = 0; arrow < arrows; ++arrow) {
                                    draw3DLineBuffered(
                                        translated(translated(start, scaled(scaled(direction, arrow), 500.0f)), Vector3(0.0f, 0.0f, 60.0f)),
                                        translated(translated(start, scaled(scaled(direction, arrow + 1), 500.0f)), Vector3(0.0f, 0.0f, 60.0f)),
                                        SColor(0, arrow * 255 / arrows, 0, 255));
                                }
                                break;
                            }
                        }
                    }
                }
            }
        }
    }

    if (gDebugCurrentTriangle) {
        for (LevelObject *object = gom->GetFirst(0); object;) {
            if (object->physicAttributes) {
                // Two ways to the same identifier keep the two kinds of neighbors apart. See round 30 above.
                const PhysicAttributes::Ground *ground = object->physicAttributes->ground;
                const TriangleUID &uid = ground->triangle;
                for (int i = 0; i < ground->triangle.getTriangle().moreNeighborCount + 3; ++i) {
                    if (i < 3) {
                        if (!ground->triangle.getTriangle().hasNeighbor(i))
                            continue;
                        const Vector3 a = translated(ground->triangle.getTriangle().neighbors[i].getPosition(0), Vector3(0.0f, 0.0f, 3.0f));
                        const Vector3 b = translated(ground->triangle.getTriangle().neighbors[i].getPosition(1), Vector3(0.0f, 0.0f, 3.0f));
                        const Vector3 c = translated(ground->triangle.getTriangle().neighbors[i].getPosition(2), Vector3(0.0f, 0.0f, 3.0f));
                        draw3DLineBuffered(a, b, SColor(255, 0, 0, 255));
                        draw3DLineBuffered(b, c, SColor(255, 0, 0, 255));
                        draw3DLineBuffered(c, a, SColor(255, 0, 0, 255));
                    } else {
                        const Vector3 a = translated(uid.getTriangle().getMoreNeighbors()[i - 3].getPosition(0), Vector3(0.0f, 0.0f, 3.0f));
                        const Vector3 b = translated(uid.getTriangle().getMoreNeighbors()[i - 3].getPosition(1), Vector3(0.0f, 0.0f, 3.0f));
                        const Vector3 c = translated(uid.getTriangle().getMoreNeighbors()[i - 3].getPosition(2), Vector3(0.0f, 0.0f, 3.0f));
                        draw3DLineBuffered(a, b, SColor(255, 0, 0, 255));
                        draw3DLineBuffered(b, c, SColor(255, 0, 0, 255));
                        draw3DLineBuffered(c, a, SColor(255, 0, 0, 255));
                    }
                }
                const Vector3 a = translated(uid.getPosition(0), Vector3(0.0f, 0.0f, 3.0f));
                const Vector3 b = translated(uid.getPosition(1), Vector3(0.0f, 0.0f, 3.0f));
                const Vector3 c = translated(uid.getPosition(2), Vector3(0.0f, 0.0f, 3.0f));
                draw3DLineBuffered(a, b, SColor(0, 0, 255, 255));
                draw3DLineBuffered(b, c, SColor(0, 0, 255, 255));
                draw3DLineBuffered(c, a, SColor(0, 0, 255, 255));
                draw3DLineBuffered(object->GetPosition(), scaled(translated(translated(a, b), c), 0.333333343f), SColor(0, 0, 255, 255));
            }
            // As in nextOrPlayer(), but each branch assigns the object itself. See round 30 above.
            if (object == Player::s_player)
                object = 0;
            else if (object->next)
                object = object->next;
            else
                object = Player::s_player;
        }
    }

    if (gDebugIntersectionQueue) {
        for (size_t i = 0; i < gPhysicMgr.intersections.size(); ++i) {
            const Intersection &intersection = gPhysicMgr.intersections[i];
            drawCircle(intersection.getCenter() += Vector3(0.0f, 0.0f, 50.0f), __builtin_sqrtf(intersection.squaredRadius), 360,
                SColor(255, 255, 255, 255));
        }
    }

    const bool debugBodies = gDebugCollisionShape || gDebugCollisionAABB || gDebugCollisionFatAABB;
    if (debugBodies) {
        for (b2Body *body = PhysicAttributes::s_world->bodies; body; body = body->next)
            drawBody(body, SColor(0, 0, 0, 255));
    }

    if (gDebugCopPosition) {
        for (LevelObject *object = GameObjectManager::sGom.GetFirst(0); object; object = object->next) {
            if (GameObjectManager::isCop(object->metatype)) {
                Vector3 start = Player::s_player->GetPosition();
                Vector3 end = object->GetPosition();
                start.Z += 100.0f;
                end.Z += 100.0f;
                const SColor color(0, 0, 0, 255);
                draw3DLineBuffered(start, end, color);
            }
        }
    }

    if (gDebugCollisionContactPair) {
        for (b2Contact *contact = PhysicAttributes::s_world->contacts; contact; contact = contact->next) {
            const b2Fixture *fixtureA = contact->fixtureA;
            const b2Fixture *fixtureB = contact->fixtureB;
            SColor color(255, 0, 0, 255);
            const Vector3 centerA = centerOf(fixtureA->aabb);
            const Vector3 centerB = centerOf(fixtureB->aabb);
            draw3DLineBuffered(centerA, centerB, SColor(255, 0, 0, 255));
            b2WorldManifold manifold;
            contact->GetWorldManifold(&manifold);
            for (int i = 0; i < contact->manifold.pointCount; ++i) {
                const b2Vec2 spanA = fixtureA->GetBody()->GetZSpanFromPoint(fixtureA->GetShape(), manifold.points[i]);
                const b2Vec2 spanB = fixtureB->GetBody()->GetZSpanFromPoint(fixtureB->GetShape(), manifold.points[i]);
                if (spanA.x > spanB.y || spanA.y < spanB.x)
                    color = SColor(0, 255, 0, 255);
                draw3DLineBuffered(toWorld(manifold.points[i], spanA.x), toWorld(manifold.points[i], spanA.y), color);
                draw3DLineBuffered(toWorld(manifold.points[i], spanB.x), toWorld(manifold.points[i], spanB.y), color * 0.5f);
            }
        }
    }

    if (gDebugCollisionShape) {
        const Vector3 front = Player::s_player->GetFront();
        const Vector3 right = Player::s_player->GetRight();
        Vector3 position = Player::s_player->GetPosition();
        {
            const Vector3 west(position.X - 100.0f, position.Y, position.Z);
            const Vector3 east(position.X + 100.0f, position.Y, position.Z);
            const Vector3 south(position.X, position.Y - 100.0f, position.Z);
            const Vector3 north(position.X, position.Y + 100.0f, position.Z);
            draw3DLineBuffered(west, east, SColor(0, 0, 0, 255));
            draw3DLineBuffered(south, north, SColor(0, 0, 0, 255));
        }
        position.Z += 200.0f;
        draw3DLineBuffered(position, pointAlong(position, front, 100.0f), SColor(255, 0, 0, 255));
        draw3DLineBuffered(position, pointAlong(position, right, 100.0f), SColor(0, 255, 0, 255));
    }

    if (gDebugPathFinding) {
        for (LevelObject *object = gom->GetFirst(0); object;) {
            if (object->physicAttributes) {
                if (object->physicAttributes->path.size()) {
                    int i = object->physicAttributes->pathIndex;
                    Vector3 last = object->GetPosition();
                    while (i < object->physicAttributes->getPathLength()) {
                        const Vector3 a = translated(object->physicAttributes->path[i].getPosition(0), Vector3(0.0f, 0.0f, 50.0f));
                        const Vector3 b = translated(object->physicAttributes->path[i].getPosition(1), Vector3(0.0f, 0.0f, 50.0f));
                        const Vector3 c = translated(object->physicAttributes->path[i].getPosition(2), Vector3(0.0f, 0.0f, 50.0f));
                        draw3DLineBuffered(a, b, SColor(0, 0, 255, 255));
                        draw3DLineBuffered(b, c, SColor(0, 0, 255, 255));
                        draw3DLineBuffered(c, a, SColor(0, 0, 255, 255));
                        Vector3 point;
                        point = object->physicAttributes->GetPathPos(i++, object->GetPosition(), Player::s_player != object);
                        draw3DLineBuffered(translated(last, Vector3(0.0f, 0.0f, 50.0f)), translated(point, Vector3(0.0f, 0.0f, 50.0f)),
                            SColor(255, 255, 0, 255));
                        last = point;
                    }
                    draw3DLineBuffered(translated(last, Vector3(0.0f, 0.0f, 50.0f)),
                        object->physicAttributes->getPathDestination() += Vector3(0.0f, 0.0f, 50.0f), SColor(255, 255, 0, 255));
                }
                if (object->isHuman()) {
                    Character *const character = static_cast<Character *>(object);
                    const Vector3 offset = difference(Vector3(character->physicAttributes->physicPosition.x * PHYSICS_SCALE,
                        character->physicAttributes->physicPosition.y * PHYSICS_SCALE, character->destination.Z), character->destination);
                    draw3DLineBuffered(character->getDestination() += Vector3(0.0f, 0.0f, 50.0f),
                        translated(translated(character->destination, offset), Vector3(0.0f, 0.0f, 50.0f)), SColor(0, 255, 0, 255));
                    drawPoint(Vector3(character->physicAttributes->physicPosition.x * PHYSICS_SCALE,
                                      character->physicAttributes->physicPosition.y * PHYSICS_SCALE, character->destination.Z),
                        0.0f, 10.0f, SColor(0, 255, 0, 255));
                    draw3DLineBuffered(translated(character->GetPosition(), Vector3(0.0f, 0.0f, 50.0f)),
                        translated(character->getDriveDestination(), Vector3(0.0f, 0.0f, 50.0f)), SColor(0, 0, 255, 255));
                    draw3DLineBuffered(translated(character->GetPosition(), Vector3(0.0f, 0.0f, 50.0f)),
                        character->getDestination() += Vector3(0.0f, 0.0f, 50.0f), SColor(0, 0, 255, 255));
                    drawPoint(character->destination, 0.0f, 10.0f, SColor(0, 0, 255, 255));

                    Vector3 start;
                    Vector3 end;
                    if (character->physicAttributes->getPathLength() > 0) {
                        if (character->physicAttributes->pathIndex == 0)
                            start = translated(character->GetPosition(), Vector3(0.0f, 0.0f, 50.0f));
                        else
                            start = translated(character->physicAttributes->GetPathPos(character->physicAttributes->pathIndex - 1, character->GetPosition(),
                                                   Player::s_player != character),
                                Vector3(0.0f, 0.0f, 50.0f));
                        end = translated(character->physicAttributes->GetPathPos(character->physicAttributes->pathIndex, character->GetPosition(),
                                             Player::s_player != character),
                            Vector3(0.0f, 0.0f, 50.0f));
                    } else if (character->path && character->path->getWaypointCount() > 0) {
                        if (character->physicAttributes->pathIndex == 0)
                            start = character->GetPosition() + Vector3(0.0f, 0.0f, 50.0f);
                        else
                            character->path->getWaypoint(character->physicAttributes->pathIndex - 1, start);
                        character->path->getWaypoint(character->physicAttributes->pathIndex, end);
                        start += Vector3(0.0f, 0.0f, 50.0f);
                        end += Vector3(0.0f, 0.0f, 50.0f);
                    }
                    drawPoint(interpolated(start, end, character->physicAttributes->pathProgress), 0.0f, 10.0f, SColor(255, 255, 0, 255));
                }
            }
            if (object == Player::s_player)
                object = 0;
            else if (object->next)
                object = object->next;
            else
                object = Player::s_player;
        }
    }

    if (driver)
        driver->setOption(4, false);
}
