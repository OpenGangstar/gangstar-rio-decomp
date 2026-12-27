/* _ZN13VirtualButton6updateEd
 * VirtualButton::update(double)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34804
 * Address: 0x0043c4ac  Size: 0x12c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:VirtualButton
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34804
 * Status: analysis listing
 */

0043c4ac <_ZN13VirtualButton6updateEd>:
  43c4ac:	e92d4070 	push	{r4, r5, r6, lr}
  43c4b0:	e5903024 	ldr	r3, [r0, #36]
  43c4b4:	e24dd018 	sub	sp, sp, #24	; 0x18
  43c4b8:	e1a04000 	mov	r4, r0
  43c4bc:	e3130001 	tst	r3, #1	; 0x1
  43c4c0:	1a000001 	bne	43c4cc <_ZN13VirtualButton6updateEd+0x20>
  43c4c4:	e28dd018 	add	sp, sp, #24	; 0x18
  43c4c8:	e8bd8070 	pop	{r4, r5, r6, pc}
  43c4cc:	e59f30fc 	ldr	r3, [pc, #252]	; 43c5d0 <_ZN13VirtualButton6updateEd+0x124>
  43c4d0:	e28d1014 	add	r1, sp, #20	; 0x14
  43c4d4:	e28d2010 	add	r2, sp, #16	; 0x10
  43c4d8:	eddf7a3b 	flds	s15, [pc, #236]
  43c4dc:	e79f3003 	ldr	r3, [pc, r3]
  43c4e0:	edcd7a04 	fsts	s15, [sp, #16]
  43c4e4:	edcd7a05 	fsts	s15, [sp, #20]
  43c4e8:	e1a0500d 	mov	r5, sp
  43c4ec:	e5930000 	ldr	r0, [r3]
  43c4f0:	ebfd714f 	bl	398a34 <_ZNK11Application21GetScreenScaleFactorsERfS0_>
  43c4f4:	ed946a18 	flds	s12, [r4, #96]
  43c4f8:	edd45a16 	flds	s11, [r4, #88]
  43c4fc:	edd46a17 	flds	s13, [r4, #92]
  43c500:	ed9d7a05 	flds	s14, [sp, #20]
  43c504:	eddd7a04 	flds	s15, [sp, #16]
  43c508:	ee275a06 	fmuls	s10, s14, s12
  43c50c:	ed946a19 	flds	s12, [r4, #100]
  43c510:	e59f30bc 	ldr	r3, [pc, #188]	; 43c5d4 <_ZN13VirtualButton6updateEd+0x128>
  43c514:	e1a0100d 	mov	r1, sp
  43c518:	e79f3003 	ldr	r3, [pc, r3]
  43c51c:	e5936000 	ldr	r6, [r3]
  43c520:	e1a00006 	mov	r0, r6
  43c524:	ee276a86 	fmuls	s12, s15, s12
  43c528:	ed8d5a02 	fsts	s10, [sp, #8]
  43c52c:	ee277a25 	fmuls	s14, s14, s11
  43c530:	ed8d6a03 	fsts	s12, [sp, #12]
  43c534:	ee677aa6 	fmuls	s15, s15, s13
  43c538:	ed8d7a00 	fsts	s14, [sp]
  43c53c:	edcd7a01 	fsts	s15, [sp, #4]
  43c540:	e5963000 	ldr	r3, [r6]
  43c544:	e1a0e00f 	mov	lr, pc
  43c548:	e593f034 	ldr	pc, [r3, #52]
  43c54c:	e3700001 	cmn	r0, #1	; 0x1
  43c550:	0a000012 	beq	43c5a0 <_ZN13VirtualButton6updateEd+0xf4>
  43c554:	e1a01000 	mov	r1, r0
  43c558:	e5943000 	ldr	r3, [r4]
  43c55c:	e1a00004 	mov	r0, r4
  43c560:	e1a0e00f 	mov	lr, pc
  43c564:	e593f030 	ldr	pc, [r3, #48]
  43c568:	e5963000 	ldr	r3, [r6]
  43c56c:	e1a00006 	mov	r0, r6
  43c570:	e1a0100d 	mov	r1, sp
  43c574:	e1a0e00f 	mov	lr, pc
  43c578:	e593f038 	ldr	pc, [r3, #56]
  43c57c:	e5943074 	ldr	r3, [r4, #116]
  43c580:	e2900001 	adds	r0, r0, #1	; 0x1
  43c584:	13a00001 	movne	r0, #1	; 0x1
  43c588:	e3530000 	cmp	r3, #0	; 0x0
  43c58c:	e5c40028 	strb	r0, [r4, #40]
  43c590:	0affffcb 	beq	43c4c4 <_ZN13VirtualButton6updateEd+0x18>
  43c594:	e1a00004 	mov	r0, r4
  43c598:	e12fff33 	blx	r3
  43c59c:	eaffffc8 	b	43c4c4 <_ZN13VirtualButton6updateEd+0x18>
  43c5a0:	e5943000 	ldr	r3, [r4]
  43c5a4:	e1a00004 	mov	r0, r4
  43c5a8:	e1a0e00f 	mov	lr, pc
  43c5ac:	e593f038 	ldr	pc, [r3, #56]
  43c5b0:	e3500000 	cmp	r0, #0	; 0x0
  43c5b4:	0affffeb 	beq	43c568 <_ZN13VirtualButton6updateEd+0xbc>
  43c5b8:	e5943000 	ldr	r3, [r4]
  43c5bc:	e1a00004 	mov	r0, r4
  43c5c0:	e1a0e00f 	mov	lr, pc
  43c5c4:	e593f034 	ldr	pc, [r3, #52]
  43c5c8:	eaffffe6 	b	43c568 <_ZN13VirtualButton6updateEd+0xbc>
  43c5cc:	00000000 	.word	0x00000000
  43c5d0:	00a4d7a8 	.word	0x00a4d7a8
  43c5d4:	00a495e0 	.word	0x00a495e0
