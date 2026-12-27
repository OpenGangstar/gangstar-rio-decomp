/* _ZN11InteractionC2EP11LevelObjectiiiif
 * Interaction::Interaction(LevelObject*, int, int, int, int, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35260
 * Address: 0x005d9410  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Interaction
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 35260
 * Status: analysis listing
 */

005d9410 <_ZN11InteractionC2EP11LevelObjectiiiif>:
  5d9410:	e5803008 	str	r3, [r0, #8]
  5d9414:	eddd7a02 	flds	s15, [sp, #8]
  5d9418:	e59d3000 	ldr	r3, [sp]
  5d941c:	edc07a05 	fsts	s15, [r0, #20]
  5d9420:	e8800006 	stm	r0, {r1, r2}
  5d9424:	e580300c 	str	r3, [r0, #12]
  5d9428:	e59d3004 	ldr	r3, [sp, #4]
  5d942c:	e5803010 	str	r3, [r0, #16]
  5d9430:	e12fff1e 	bx	lr
