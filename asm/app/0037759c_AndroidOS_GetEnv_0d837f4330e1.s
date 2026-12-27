/* AndroidOS_GetEnv
 * AndroidOS_GetEnv
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21857
 * Address: 0x0037759c  Size: 0xb8
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: Android platform glue
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 21857
 * Status: analysis listing
 */

0037759c <AndroidOS_GetEnv>:
  37759c:	e59f30a0 	ldr	r3, [pc, #160]	; 377644 <AndroidOS_GetEnv+0xa8>
  3775a0:	e3a02000 	mov	r2, #0	; 0x0
  3775a4:	e92d4010 	push	{r4, lr}
  3775a8:	e08f3003 	add	r3, pc, r3
  3775ac:	e24dd008 	sub	sp, sp, #8	; 0x8
  3775b0:	e5930000 	ldr	r0, [r3]
  3775b4:	e58d2004 	str	r2, [sp, #4]
  3775b8:	e1500002 	cmp	r0, r2
  3775bc:	0a000007 	beq	3775e0 <AndroidOS_GetEnv+0x44>
  3775c0:	ebffe50d 	bl	3709fc <_ZN3glf11GlobalsBaseD1Ev-0xb4c>
  3775c4:	e1a04000 	mov	r4, r0
  3775c8:	e58d0004 	str	r0, [sp, #4]
  3775cc:	e3540000 	cmp	r4, #0	; 0x0
  3775d0:	0a000008 	beq	3775f8 <AndroidOS_GetEnv+0x5c>
  3775d4:	e1a00004 	mov	r0, r4
  3775d8:	e28dd008 	add	sp, sp, #8	; 0x8
  3775dc:	e8bd8010 	pop	{r4, pc}
  3775e0:	e1a00003 	mov	r0, r3
  3775e4:	e59f305c 	ldr	r3, [pc, #92]	; 377648 <AndroidOS_GetEnv+0xac>
  3775e8:	e79f1003 	ldr	r1, [pc, r3]
  3775ec:	ebffe4b4 	bl	3708c4 <_ZN3glf11GlobalsBaseD1Ev-0xc84>
  3775f0:	e59d4004 	ldr	r4, [sp, #4]
  3775f4:	eafffff4 	b	3775cc <AndroidOS_GetEnv+0x30>
  3775f8:	e59f304c 	ldr	r3, [pc, #76]	; 37764c <AndroidOS_GetEnv+0xb0>
  3775fc:	e28d1004 	add	r1, sp, #4	; 0x4
  377600:	e1a02004 	mov	r2, r4
  377604:	e79f3003 	ldr	r3, [pc, r3]
  377608:	e5933000 	ldr	r3, [r3]
  37760c:	e1a00003 	mov	r0, r3
  377610:	e5933000 	ldr	r3, [r3]
  377614:	e1a0e00f 	mov	lr, pc
  377618:	e593f010 	ldr	pc, [r3, #16]
  37761c:	e3500000 	cmp	r0, #0	; 0x0
  377620:	1affffeb 	bne	3775d4 <AndroidOS_GetEnv+0x38>
  377624:	e59d1004 	ldr	r1, [sp, #4]
  377628:	e3510000 	cmp	r1, #0	; 0x0
  37762c:	0affffe8 	beq	3775d4 <AndroidOS_GetEnv+0x38>
  377630:	e59f3018 	ldr	r3, [pc, #24]	; 377650 <AndroidOS_GetEnv+0xb4>
  377634:	e79f0003 	ldr	r0, [pc, r3]
  377638:	ebffe780 	bl	371440 <_ZN3glf11GlobalsBaseD1Ev-0x108>
  37763c:	e59d4004 	ldr	r4, [sp, #4]
  377640:	eaffffe3 	b	3775d4 <AndroidOS_GetEnv+0x38>
  377644:	00b25020 	.word	0x00b25020
  377648:	00b0fd1c 	.word	0x00b0fd1c
  37764c:	00b10f64 	.word	0x00b10f64
  377650:	00b24f94 	.word	0x00b24f94
