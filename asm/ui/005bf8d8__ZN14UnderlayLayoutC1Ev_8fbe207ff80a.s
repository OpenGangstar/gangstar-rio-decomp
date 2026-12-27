/* _ZN14UnderlayLayoutC1Ev
 * UnderlayLayout::UnderlayLayout()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14607
 * Address: 0x005bf8d8  Size: 0xcc
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:UnderlayLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14607
 * Status: analysis listing
 */

005bf8d8 <_ZN14UnderlayLayoutC1Ev>:
  5bf8d8:	e59f10ac 	ldr	r1, [pc, #172]	; 5bf98c <_ZN14UnderlayLayoutC1Ev+0xb4>
  5bf8dc:	e3a03001 	mov	r3, #1	; 0x1
  5bf8e0:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5bf8e4:	e300267b 	movw	r2, #1659	; 0x67b
  5bf8e8:	e1a04000 	mov	r4, r0
  5bf8ec:	e24dd014 	sub	sp, sp, #20	; 0x14
  5bf8f0:	e08f1001 	add	r1, pc, r1
  5bf8f4:	e3a00f46 	mov	r0, #280	; 0x118
  5bf8f8:	ebf7326b 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5bf8fc:	e59f508c 	ldr	r5, [pc, #140]	; 5bf990 <_ZN14UnderlayLayoutC1Ev+0xb8>
  5bf900:	e59f108c 	ldr	r1, [pc, #140]	; 5bf994 <_ZN14UnderlayLayoutC1Ev+0xbc>
  5bf904:	e08f5005 	add	r5, pc, r5
  5bf908:	e59f6088 	ldr	r6, [pc, #136]	; 5bf998 <_ZN14UnderlayLayoutC1Ev+0xc0>
  5bf90c:	e08f1001 	add	r1, pc, r1
  5bf910:	e1a02005 	mov	r2, r5
  5bf914:	e08f6006 	add	r6, pc, r6
  5bf918:	e1a07000 	mov	r7, r0
  5bf91c:	ebffe73b 	bl	5b9610 <_ZN9MenuFlashC1EPKcS1_>
  5bf920:	e59f2074 	ldr	r2, [pc, #116]	; 5bf99c <_ZN14UnderlayLayoutC1Ev+0xc4>
  5bf924:	e3a01001 	mov	r1, #1	; 0x1
  5bf928:	e59f3070 	ldr	r3, [pc, #112]	; 5bf9a0 <_ZN14UnderlayLayoutC1Ev+0xc8>
  5bf92c:	e5847004 	str	r7, [r4, #4]
  5bf930:	e7962002 	ldr	r2, [r6, r2]
  5bf934:	e7963003 	ldr	r3, [r6, r3]
  5bf938:	e5c41008 	strb	r1, [r4, #8]
  5bf93c:	e2833008 	add	r3, r3, #8	; 0x8
  5bf940:	e5843000 	str	r3, [r4]
  5bf944:	e5d23000 	ldrb	r3, [r2]
  5bf948:	e3530000 	cmp	r3, #0	; 0x0
  5bf94c:	0a00000b 	beq	5bf980 <_ZN14UnderlayLayoutC1Ev+0xa8>
  5bf950:	e28d6004 	add	r6, sp, #4	; 0x4
  5bf954:	e1a01005 	mov	r1, r5
  5bf958:	e28d200c 	add	r2, sp, #12	; 0xc
  5bf95c:	e1a00006 	mov	r0, r6
  5bf960:	eb1abbed 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  5bf964:	e1a00006 	mov	r0, r6
  5bf968:	e5941004 	ldr	r1, [r4, #4]
  5bf96c:	ebffe11f 	bl	5b7df0 <_Z17RescaleForIPhone5SsP9MenuFlash>
  5bf970:	e59d0004 	ldr	r0, [sp, #4]
  5bf974:	e28d1008 	add	r1, sp, #8	; 0x8
  5bf978:	e240000c 	sub	r0, r0, #12	; 0xc
  5bf97c:	eb1ab97d 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  5bf980:	e1a00004 	mov	r0, r4
  5bf984:	e28dd014 	add	sp, sp, #20	; 0x14
  5bf988:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  5bf98c:	00791ec8 	.word	0x00791ec8
  5bf990:	0079221c 	.word	0x0079221c
  5bf994:	00792204 	.word	0x00792204
  5bf998:	008c5b90 	.word	0x008c5b90
  5bf99c:	00000794 	.word	0x00000794
  5bf9a0:	00003fc8 	.word	0x00003fc8
