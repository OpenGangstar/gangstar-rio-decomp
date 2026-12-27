/* _ZN9Character11initCatchUpEP11LevelObjectiii
 * Character::initCatchUp(LevelObject*, int, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13724
 * Address: 0x00593340  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 13724
 * Status: analysis listing
 */

00593340 <_ZN9Character11initCatchUpEP11LevelObjectiii>:
  593340:	ee072a90 	fmsr	s15, r2
  593344:	eeb87ae7 	fsitos	s14, s15
  593348:	eddf7a0a 	flds	s15, [pc, #40]
  59334c:	e58036a0 	str	r3, [r0, #1696]
  593350:	e59d3000 	ldr	r3, [sp]
  593354:	e5801698 	str	r1, [r0, #1688]
  593358:	e58036a4 	str	r3, [r0, #1700]
  59335c:	eec77a27 	fdivs	s15, s14, s15
  593360:	ee173a90 	fmrs	r3, s15
  593364:	eef77a00 	fconsts	s15, #112
  593368:	e580369c 	str	r3, [r0, #1692]
  59336c:	ee173a90 	fmrs	r3, s15
  593370:	e5803524 	str	r3, [r0, #1316]
  593374:	e12fff1e 	bx	lr
  593378:	42c80000 	.word	0x42c80000
