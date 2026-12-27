/* _ZN23AnimatorTreeNodeBlenderIS_I19AnimatorTreeNodeSetS0_ES0_ED1Ev
 * AnimatorTreeNodeBlender<AnimatorTreeNodeBlender<AnimatorTreeNodeSet, AnimatorTreeNodeSet>, AnimatorTreeNodeSet>::~AnimatorTreeNodeBlender()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3615
 * Address: 0x0051946c  Size: 0xb0
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimatorTreeNodeBlender
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 3615
 * Status: analysis listing
 */

0051946c <_ZN23AnimatorTreeNodeBlenderIS_I19AnimatorTreeNodeSetS0_ES0_ED1Ev>:
  51946c:	e92d4070 	push	{r4, r5, r6, lr}
  519470:	e59f5090 	ldr	r5, [pc, #144]	; 519508 <_ZN23AnimatorTreeNodeBlenderIS_I19AnimatorTreeNodeSetS0_ES0_ED1Ev+0x9c>
  519474:	e59f1090 	ldr	r1, [pc, #144]	; 51950c <_ZN23AnimatorTreeNodeBlenderIS_I19AnimatorTreeNodeSetS0_ES0_ED1Ev+0xa0>
  519478:	e1a03000 	mov	r3, r0
  51947c:	e59f208c 	ldr	r2, [pc, #140]	; 519510 <_ZN23AnimatorTreeNodeBlenderIS_I19AnimatorTreeNodeSetS0_ES0_ED1Ev+0xa4>
  519480:	e08f5005 	add	r5, pc, r5
  519484:	e1a04000 	mov	r4, r0
  519488:	e7951001 	ldr	r1, [r5, r1]
  51948c:	e7952002 	ldr	r2, [r5, r2]
  519490:	e2811008 	add	r1, r1, #8	; 0x8
  519494:	e4831020 	str	r1, [r3], #32
  519498:	e2822008 	add	r2, r2, #8	; 0x8
  51949c:	e5802020 	str	r2, [r0, #32]
  5194a0:	e5933004 	ldr	r3, [r3, #4]
  5194a4:	e3530000 	cmp	r3, #0	; 0x0
  5194a8:	0a000003 	beq	5194bc <_ZN23AnimatorTreeNodeBlenderIS_I19AnimatorTreeNodeSetS0_ES0_ED1Ev+0x50>
  5194ac:	e5932000 	ldr	r2, [r3]
  5194b0:	e512000c 	ldr	r0, [r2, #-12]
  5194b4:	e0830000 	add	r0, r3, r0
  5194b8:	ebf9c047 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  5194bc:	e59f3050 	ldr	r3, [pc, #80]	; 519514 <_ZN23AnimatorTreeNodeBlenderIS_I19AnimatorTreeNodeSetS0_ES0_ED1Ev+0xa8>
  5194c0:	e2840008 	add	r0, r4, #8	; 0x8
  5194c4:	e7953003 	ldr	r3, [r5, r3]
  5194c8:	e2833008 	add	r3, r3, #8	; 0x8
  5194cc:	e5843020 	str	r3, [r4, #32]
  5194d0:	ebffffa7 	bl	519374 <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS0_ED1Ev>
  5194d4:	e59f303c 	ldr	r3, [pc, #60]	; 519518 <_ZN23AnimatorTreeNodeBlenderIS_I19AnimatorTreeNodeSetS0_ES0_ED1Ev+0xac>
  5194d8:	e5942004 	ldr	r2, [r4, #4]
  5194dc:	e7953003 	ldr	r3, [r5, r3]
  5194e0:	e3520000 	cmp	r2, #0	; 0x0
  5194e4:	e2833008 	add	r3, r3, #8	; 0x8
  5194e8:	e5843000 	str	r3, [r4]
  5194ec:	0a000003 	beq	519500 <_ZN23AnimatorTreeNodeBlenderIS_I19AnimatorTreeNodeSetS0_ES0_ED1Ev+0x94>
  5194f0:	e5923000 	ldr	r3, [r2]
  5194f4:	e513000c 	ldr	r0, [r3, #-12]
  5194f8:	e0820000 	add	r0, r2, r0
  5194fc:	ebf9c036 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  519500:	e1a00004 	mov	r0, r4
  519504:	e8bd8070 	pop	{r4, r5, r6, pc}
  519508:	0096c024 	.word	0x0096c024
  51950c:	0000474c 	.word	0x0000474c
  519510:	00002934 	.word	0x00002934
  519514:	00004280 	.word	0x00004280
  519518:	00001850 	.word	0x00001850
