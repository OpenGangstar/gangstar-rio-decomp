/* _ZN23AnimatorTreeNodeBlenderIS_I19AnimatorTreeNodeSetS0_ES0_ED0Ev
 * AnimatorTreeNodeBlender<AnimatorTreeNodeBlender<AnimatorTreeNodeSet, AnimatorTreeNodeSet>, AnimatorTreeNodeSet>::~AnimatorTreeNodeBlender()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27971
 * Address: 0x0051951c  Size: 0xb8
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimatorTreeNodeBlender
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 27971
 * Status: analysis listing
 */

0051951c <_ZN23AnimatorTreeNodeBlenderIS_I19AnimatorTreeNodeSetS0_ES0_ED0Ev>:
  51951c:	e92d4070 	push	{r4, r5, r6, lr}
  519520:	e59f5098 	ldr	r5, [pc, #152]	; 5195c0 <_ZN23AnimatorTreeNodeBlenderIS_I19AnimatorTreeNodeSetS0_ES0_ED0Ev+0xa4>
  519524:	e59f1098 	ldr	r1, [pc, #152]	; 5195c4 <_ZN23AnimatorTreeNodeBlenderIS_I19AnimatorTreeNodeSetS0_ES0_ED0Ev+0xa8>
  519528:	e1a03000 	mov	r3, r0
  51952c:	e59f2094 	ldr	r2, [pc, #148]	; 5195c8 <_ZN23AnimatorTreeNodeBlenderIS_I19AnimatorTreeNodeSetS0_ES0_ED0Ev+0xac>
  519530:	e08f5005 	add	r5, pc, r5
  519534:	e1a04000 	mov	r4, r0
  519538:	e7951001 	ldr	r1, [r5, r1]
  51953c:	e7952002 	ldr	r2, [r5, r2]
  519540:	e2811008 	add	r1, r1, #8	; 0x8
  519544:	e4831020 	str	r1, [r3], #32
  519548:	e2822008 	add	r2, r2, #8	; 0x8
  51954c:	e5802020 	str	r2, [r0, #32]
  519550:	e5933004 	ldr	r3, [r3, #4]
  519554:	e3530000 	cmp	r3, #0	; 0x0
  519558:	0a000003 	beq	51956c <_ZN23AnimatorTreeNodeBlenderIS_I19AnimatorTreeNodeSetS0_ES0_ED0Ev+0x50>
  51955c:	e5932000 	ldr	r2, [r3]
  519560:	e512000c 	ldr	r0, [r2, #-12]
  519564:	e0830000 	add	r0, r3, r0
  519568:	ebf9c01b 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  51956c:	e59f3058 	ldr	r3, [pc, #88]	; 5195cc <_ZN23AnimatorTreeNodeBlenderIS_I19AnimatorTreeNodeSetS0_ES0_ED0Ev+0xb0>
  519570:	e2840008 	add	r0, r4, #8	; 0x8
  519574:	e7953003 	ldr	r3, [r5, r3]
  519578:	e2833008 	add	r3, r3, #8	; 0x8
  51957c:	e5843020 	str	r3, [r4, #32]
  519580:	ebffff7b 	bl	519374 <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS0_ED1Ev>
  519584:	e59f3044 	ldr	r3, [pc, #68]	; 5195d0 <_ZN23AnimatorTreeNodeBlenderIS_I19AnimatorTreeNodeSetS0_ES0_ED0Ev+0xb4>
  519588:	e5942004 	ldr	r2, [r4, #4]
  51958c:	e7953003 	ldr	r3, [r5, r3]
  519590:	e3520000 	cmp	r2, #0	; 0x0
  519594:	e2833008 	add	r3, r3, #8	; 0x8
  519598:	e5843000 	str	r3, [r4]
  51959c:	0a000003 	beq	5195b0 <_ZN23AnimatorTreeNodeBlenderIS_I19AnimatorTreeNodeSetS0_ES0_ED0Ev+0x94>
  5195a0:	e5923000 	ldr	r3, [r2]
  5195a4:	e513000c 	ldr	r0, [r3, #-12]
  5195a8:	e0820000 	add	r0, r2, r0
  5195ac:	ebf9c00a 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  5195b0:	e1a00004 	mov	r0, r4
  5195b4:	ebf9cc2a 	bl	38c664 <_ZdlPv>
  5195b8:	e1a00004 	mov	r0, r4
  5195bc:	e8bd8070 	pop	{r4, r5, r6, pc}
  5195c0:	0096bf74 	.word	0x0096bf74
  5195c4:	0000474c 	.word	0x0000474c
  5195c8:	00002934 	.word	0x00002934
  5195cc:	00004280 	.word	0x00004280
  5195d0:	00001850 	.word	0x00001850
