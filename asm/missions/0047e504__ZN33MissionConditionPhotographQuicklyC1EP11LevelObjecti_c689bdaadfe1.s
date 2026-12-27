/* _ZN33MissionConditionPhotographQuicklyC1EP11LevelObjecti
 * MissionConditionPhotographQuickly::MissionConditionPhotographQuickly(LevelObject*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11275
 * Address: 0x0047e504  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:MissionConditionPhotographQuickly
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 11275
 * Status: analysis listing
 */

0047e504 <_ZN33MissionConditionPhotographQuicklyC1EP11LevelObjecti>:
  47e504:	e92d4010 	push	{r4, lr}
  47e508:	e1a04000 	mov	r4, r0
  47e50c:	e59f3038 	ldr	r3, [pc, #56]	; 47e54c <_ZN33MissionConditionPhotographQuicklyC1EP11LevelObjecti+0x48>
  47e510:	e5842004 	str	r2, [r4, #4]
  47e514:	e59f2034 	ldr	r2, [pc, #52]	; 47e550 <_ZN33MissionConditionPhotographQuicklyC1EP11LevelObjecti+0x4c>
  47e518:	e08f3003 	add	r3, pc, r3
  47e51c:	e59f0030 	ldr	r0, [pc, #48]	; 47e554 <_ZN33MissionConditionPhotographQuicklyC1EP11LevelObjecti+0x50>
  47e520:	e584100c 	str	r1, [r4, #12]
  47e524:	e7932002 	ldr	r2, [r3, r2]
  47e528:	e7930000 	ldr	r0, [r3, r0]
  47e52c:	e3a03000 	mov	r3, #0	; 0x0
  47e530:	e5c43008 	strb	r3, [r4, #8]
  47e534:	e2800008 	add	r0, r0, #8	; 0x8
  47e538:	e5840000 	str	r0, [r4]
  47e53c:	e5920000 	ldr	r0, [r2]
  47e540:	eb00dd88 	bl	4b5b68 <_ZN6Player14addPhotoTargetEP11LevelObject>
  47e544:	e1a00004 	mov	r0, r4
  47e548:	e8bd8010 	pop	{r4, pc}
  47e54c:	00a06f8c 	.word	0x00a06f8c
  47e550:	00003748 	.word	0x00003748
  47e554:	00003938 	.word	0x00003938
