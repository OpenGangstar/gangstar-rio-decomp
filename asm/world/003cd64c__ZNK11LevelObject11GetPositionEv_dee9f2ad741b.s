/* _ZNK11LevelObject11GetPositionEv
 * LevelObject::GetPosition() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27393
 * Address: 0x003cd64c  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject; source candidate from embedded path
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Alias symbol indices: 27393
 * Status: analysis listing
 */

003cd64c <_ZNK11LevelObject11GetPositionEv>:
  3cd64c:	e92d4010 	push	{r4, lr}
  3cd650:	e5911024 	ldr	r1, [r1, #36]
  3cd654:	e1a04000 	mov	r4, r0
  3cd658:	e3510000 	cmp	r1, #0	; 0x0
  3cd65c:	0a000002 	beq	3cd66c <_ZNK11LevelObject11GetPositionEv+0x20>
  3cd660:	eb0b2c9e 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  3cd664:	e1a00004 	mov	r0, r4
  3cd668:	e8bd8010 	pop	{r4, pc}
  3cd66c:	eddf7a04 	flds	s15, [pc, #16]
  3cd670:	edc07a02 	fsts	s15, [r0, #8]
  3cd674:	edc07a00 	fsts	s15, [r0]
  3cd678:	edc07a01 	fsts	s15, [r0, #4]
  3cd67c:	e1a00004 	mov	r0, r4
  3cd680:	e8bd8010 	pop	{r4, pc}
  3cd684:	00000000 	.word	0x00000000
