/* _ZN11InteractionC1EP11LevelObjectiiiif
 * Interaction::Interaction(LevelObject*, int, int, int, int, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13892
 * Address: 0x005d9434  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Interaction
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 13892
 * Status: analysis listing
 */

005d9434 <_ZN11InteractionC1EP11LevelObjectiiiif>:
  5d9434:	e5803008 	str	r3, [r0, #8]
  5d9438:	eddd7a02 	flds	s15, [sp, #8]
  5d943c:	e59d3000 	ldr	r3, [sp]
  5d9440:	edc07a05 	fsts	s15, [r0, #20]
  5d9444:	e8800006 	stm	r0, {r1, r2}
  5d9448:	e580300c 	str	r3, [r0, #12]
  5d944c:	e59d3004 	ldr	r3, [sp, #4]
  5d9450:	e5803010 	str	r3, [r0, #16]
  5d9454:	e12fff1e 	bx	lr
