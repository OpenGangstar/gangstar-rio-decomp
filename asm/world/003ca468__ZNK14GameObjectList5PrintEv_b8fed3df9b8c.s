/* _ZNK14GameObjectList5PrintEv
 * GameObjectList::Print() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8
 * Address: 0x003ca468  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectList
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8
 * Status: analysis listing
 */

003ca468 <_ZNK14GameObjectList5PrintEv>:
  3ca468:	e92d4070 	push	{r4, r5, r6, lr}
  3ca46c:	e5904008 	ldr	r4, [r0, #8]
  3ca470:	e3540000 	cmp	r4, #0	; 0x0
  3ca474:	08bd8070 	popeq	{r4, r5, r6, pc}
  3ca478:	e59f5020 	ldr	r5, [pc, #32]	; 3ca4a0 <_ZNK14GameObjectList5PrintEv+0x38>
  3ca47c:	e08f5005 	add	r5, pc, r5
  3ca480:	e1a00005 	mov	r0, r5
  3ca484:	eb14ea9f 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  3ca488:	e1a00004 	mov	r0, r4
  3ca48c:	eb000d2c 	bl	3cd944 <_ZN11LevelObject5PrintEv>
  3ca490:	e5944014 	ldr	r4, [r4, #20]
  3ca494:	e3540000 	cmp	r4, #0	; 0x0
  3ca498:	1afffff8 	bne	3ca480 <_ZNK14GameObjectList5PrintEv+0x18>
  3ca49c:	e8bd8070 	pop	{r4, r5, r6, pc}
  3ca4a0:	0096342c 	.word	0x0096342c
