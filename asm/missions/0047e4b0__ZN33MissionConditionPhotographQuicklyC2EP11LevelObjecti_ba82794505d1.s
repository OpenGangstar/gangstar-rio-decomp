/* _ZN33MissionConditionPhotographQuicklyC2EP11LevelObjecti
 * MissionConditionPhotographQuickly::MissionConditionPhotographQuickly(LevelObject*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19216
 * Address: 0x0047e4b0  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:MissionConditionPhotographQuickly
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19216
 * Status: analysis listing
 */

0047e4b0 <_ZN33MissionConditionPhotographQuicklyC2EP11LevelObjecti>:
  47e4b0:	e92d4010 	push	{r4, lr}
  47e4b4:	e1a04000 	mov	r4, r0
  47e4b8:	e59f3038 	ldr	r3, [pc, #56]	; 47e4f8 <_ZN33MissionConditionPhotographQuicklyC2EP11LevelObjecti+0x48>
  47e4bc:	e5842004 	str	r2, [r4, #4]
  47e4c0:	e59f2034 	ldr	r2, [pc, #52]	; 47e4fc <_ZN33MissionConditionPhotographQuicklyC2EP11LevelObjecti+0x4c>
  47e4c4:	e08f3003 	add	r3, pc, r3
  47e4c8:	e59f0030 	ldr	r0, [pc, #48]	; 47e500 <_ZN33MissionConditionPhotographQuicklyC2EP11LevelObjecti+0x50>
  47e4cc:	e584100c 	str	r1, [r4, #12]
  47e4d0:	e7932002 	ldr	r2, [r3, r2]
  47e4d4:	e7930000 	ldr	r0, [r3, r0]
  47e4d8:	e3a03000 	mov	r3, #0	; 0x0
  47e4dc:	e5c43008 	strb	r3, [r4, #8]
  47e4e0:	e2800008 	add	r0, r0, #8	; 0x8
  47e4e4:	e5840000 	str	r0, [r4]
  47e4e8:	e5920000 	ldr	r0, [r2]
  47e4ec:	eb00dd9d 	bl	4b5b68 <_ZN6Player14addPhotoTargetEP11LevelObject>
  47e4f0:	e1a00004 	mov	r0, r4
  47e4f4:	e8bd8010 	pop	{r4, pc}
  47e4f8:	00a06fe0 	.word	0x00a06fe0
  47e4fc:	00003748 	.word	0x00003748
  47e500:	00003938 	.word	0x00003938
