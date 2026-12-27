/* _Z12CheckTexVramPN6glitch5video8ITextureE
 * CheckTexVram(glitch::video::ITexture*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23161
 * Address: 0x004754b8  Size: 0x94
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CheckTexVram
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23161
 * Status: analysis listing
 */

004754b8 <_Z12CheckTexVramPN6glitch5video8ITextureE>:
  4754b8:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  4754bc:	e590304c 	ldr	r3, [r0, #76]
  4754c0:	e24dd008 	sub	sp, sp, #8	; 0x8
  4754c4:	e3530000 	cmp	r3, #0	; 0x0
  4754c8:	11a00003 	movne	r0, r3
  4754cc:	e5d0603b 	ldrb	r6, [r0, #59]
  4754d0:	e5907030 	ldr	r7, [r0, #48]
  4754d4:	e3560000 	cmp	r6, #0	; 0x0
  4754d8:	e5908018 	ldr	r8, [r0, #24]
  4754dc:	e7e572d7 	ubfx	r7, r7, #5, #6
  4754e0:	e590a01c 	ldr	sl, [r0, #28]
  4754e4:	0a00000f 	beq	475528 <_Z12CheckTexVramPN6glitch5video8ITextureE+0x70>
  4754e8:	e3a04000 	mov	r4, #0	; 0x0
  4754ec:	e1a05004 	mov	r5, r4
  4754f0:	e1a09004 	mov	r9, r4
  4754f4:	e6ef3074 	uxtb	r3, r4
  4754f8:	e1a00007 	mov	r0, r7
  4754fc:	e1a01008 	mov	r1, r8
  475500:	e1a0200a 	mov	r2, sl
  475504:	e58d9000 	str	r9, [sp]
  475508:	eb072e01 	bl	640d14 <_ZN6glitch5video12pixel_format24computeMipmapSizeInBytesENS0_14E_PIXEL_FORMATEjjhb>
  47550c:	e2844001 	add	r4, r4, #1	; 0x1
  475510:	e1560004 	cmp	r6, r4
  475514:	e0855000 	add	r5, r5, r0
  475518:	cafffff5 	bgt	4754f4 <_Z12CheckTexVramPN6glitch5video8ITextureE+0x3c>
  47551c:	e1a00005 	mov	r0, r5
  475520:	e28dd008 	add	sp, sp, #8	; 0x8
  475524:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  475528:	e59f3018 	ldr	r3, [pc, #24]	; 475548 <_Z12CheckTexVramPN6glitch5video8ITextureE+0x90>
  47552c:	e0877107 	add	r7, r7, r7, lsl #2
  475530:	e0080a98 	mul	r8, r8, sl
  475534:	e79f3003 	ldr	r3, [pc, r3]
  475538:	e0837187 	add	r7, r3, r7, lsl #3
  47553c:	e5d75015 	ldrb	r5, [r7, #21]
  475540:	e0050895 	mul	r5, r5, r8
  475544:	eafffff4 	b	47551c <_Z12CheckTexVramPN6glitch5video8ITextureE+0x64>
  475548:	00a11e5c 	.word	0x00a11e5c
