/* _ZN14UnderlayLayoutC2Ev
 * UnderlayLayout::UnderlayLayout()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25792
 * Address: 0x005bf80c  Size: 0xcc
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:UnderlayLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25792
 * Status: analysis listing
 */

005bf80c <_ZN14UnderlayLayoutC2Ev>:
  5bf80c:	e59f10ac 	ldr	r1, [pc, #172]	; 5bf8c0 <_ZN14UnderlayLayoutC2Ev+0xb4>
  5bf810:	e3a03001 	mov	r3, #1	; 0x1
  5bf814:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5bf818:	e300267b 	movw	r2, #1659	; 0x67b
  5bf81c:	e1a04000 	mov	r4, r0
  5bf820:	e24dd014 	sub	sp, sp, #20	; 0x14
  5bf824:	e08f1001 	add	r1, pc, r1
  5bf828:	e3a00f46 	mov	r0, #280	; 0x118
  5bf82c:	ebf7329e 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5bf830:	e59f508c 	ldr	r5, [pc, #140]	; 5bf8c4 <_ZN14UnderlayLayoutC2Ev+0xb8>
  5bf834:	e59f108c 	ldr	r1, [pc, #140]	; 5bf8c8 <_ZN14UnderlayLayoutC2Ev+0xbc>
  5bf838:	e08f5005 	add	r5, pc, r5
  5bf83c:	e59f6088 	ldr	r6, [pc, #136]	; 5bf8cc <_ZN14UnderlayLayoutC2Ev+0xc0>
  5bf840:	e08f1001 	add	r1, pc, r1
  5bf844:	e1a02005 	mov	r2, r5
  5bf848:	e08f6006 	add	r6, pc, r6
  5bf84c:	e1a07000 	mov	r7, r0
  5bf850:	ebffe76e 	bl	5b9610 <_ZN9MenuFlashC1EPKcS1_>
  5bf854:	e59f2074 	ldr	r2, [pc, #116]	; 5bf8d0 <_ZN14UnderlayLayoutC2Ev+0xc4>
  5bf858:	e3a01001 	mov	r1, #1	; 0x1
  5bf85c:	e59f3070 	ldr	r3, [pc, #112]	; 5bf8d4 <_ZN14UnderlayLayoutC2Ev+0xc8>
  5bf860:	e5847004 	str	r7, [r4, #4]
  5bf864:	e7962002 	ldr	r2, [r6, r2]
  5bf868:	e7963003 	ldr	r3, [r6, r3]
  5bf86c:	e5c41008 	strb	r1, [r4, #8]
  5bf870:	e2833008 	add	r3, r3, #8	; 0x8
  5bf874:	e5843000 	str	r3, [r4]
  5bf878:	e5d23000 	ldrb	r3, [r2]
  5bf87c:	e3530000 	cmp	r3, #0	; 0x0
  5bf880:	0a00000b 	beq	5bf8b4 <_ZN14UnderlayLayoutC2Ev+0xa8>
  5bf884:	e28d6004 	add	r6, sp, #4	; 0x4
  5bf888:	e1a01005 	mov	r1, r5
  5bf88c:	e28d200c 	add	r2, sp, #12	; 0xc
  5bf890:	e1a00006 	mov	r0, r6
  5bf894:	eb1abc20 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  5bf898:	e1a00006 	mov	r0, r6
  5bf89c:	e5941004 	ldr	r1, [r4, #4]
  5bf8a0:	ebffe152 	bl	5b7df0 <_Z17RescaleForIPhone5SsP9MenuFlash>
  5bf8a4:	e59d0004 	ldr	r0, [sp, #4]
  5bf8a8:	e28d1008 	add	r1, sp, #8	; 0x8
  5bf8ac:	e240000c 	sub	r0, r0, #12	; 0xc
  5bf8b0:	eb1ab9b0 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  5bf8b4:	e1a00004 	mov	r0, r4
  5bf8b8:	e28dd014 	add	sp, sp, #20	; 0x14
  5bf8bc:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  5bf8c0:	00791f94 	.word	0x00791f94
  5bf8c4:	007922e8 	.word	0x007922e8
  5bf8c8:	007922d0 	.word	0x007922d0
  5bf8cc:	008c5c5c 	.word	0x008c5c5c
  5bf8d0:	00000794 	.word	0x00000794
  5bf8d4:	00003fc8 	.word	0x00003fc8
