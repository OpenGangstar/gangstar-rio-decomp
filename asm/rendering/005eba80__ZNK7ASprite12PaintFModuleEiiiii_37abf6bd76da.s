/* _ZNK7ASprite12PaintFModuleEiiiii
 * ASprite::PaintFModule(int, int, int, int, int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29527
 * Address: 0x005eba80  Size: 0x168
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASprite; source candidate from embedded path
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Alias symbol indices: 29527
 * Status: analysis listing
 */

005eba80 <_ZNK7ASprite12PaintFModuleEiiiii>:
  5eba80:	e92d07f0 	push	{r4, r5, r6, r7, r8, r9, sl}
  5eba84:	e5908004 	ldr	r8, [r0, #4]
  5eba88:	e1a0c101 	lsl	ip, r1, #2
  5eba8c:	e1a04000 	mov	r4, r0
  5eba90:	e06cc281 	rsb	ip, ip, r1, lsl #5
  5eba94:	e59d601c 	ldr	r6, [sp, #28]
  5eba98:	e5985028 	ldr	r5, [r8, #40]
  5eba9c:	e088700c 	add	r7, r8, ip
  5ebaa0:	e598102c 	ldr	r1, [r8, #44]
  5ebaa4:	e0875005 	add	r5, r7, r5
  5ebaa8:	e59dc020 	ldr	ip, [sp, #32]
  5ebaac:	e0881001 	add	r1, r8, r1
  5ebab0:	e5d57015 	ldrb	r7, [r5, #21]
  5ebab4:	e5d55014 	ldrb	r5, [r5, #20]
  5ebab8:	e1855407 	orr	r5, r5, r7, lsl #8
  5ebabc:	e6b22075 	sxtah	r2, r2, r5
  5ebac0:	e0817182 	add	r7, r1, r2, lsl #3
  5ebac4:	e7d12182 	ldrb	r2, [r1, r2, lsl #3]
  5ebac8:	e5d75007 	ldrb	r5, [r7, #7]
  5ebacc:	e5d71001 	ldrb	r1, [r7, #1]
  5ebad0:	e1a05205 	lsl	r5, r5, #4
  5ebad4:	e3150080 	tst	r5, #128	; 0x80
  5ebad8:	e1821401 	orr	r1, r2, r1, lsl #8
  5ebadc:	1a000034 	bne	5ebbb4 <_ZNK7ASprite12PaintFModuleEiiiii+0x134>
  5ebae0:	e21ca010 	ands	sl, ip, #16	; 0x10
  5ebae4:	1a000026 	bne	5ebb84 <_ZNK7ASprite12PaintFModuleEiiiii+0x104>
  5ebae8:	e5d70003 	ldrb	r0, [r7, #3]
  5ebaec:	e5d72002 	ldrb	r2, [r7, #2]
  5ebaf0:	e1822400 	orr	r2, r2, r0, lsl #8
  5ebaf4:	e21c0020 	ands	r0, ip, #32	; 0x20
  5ebaf8:	e6b32072 	sxtah	r2, r3, r2
  5ebafc:	0a000027 	beq	5ebba0 <_ZNK7ASprite12PaintFModuleEiiiii+0x120>
  5ebb00:	e5d79005 	ldrb	r9, [r7, #5]
  5ebb04:	e5d73004 	ldrb	r3, [r7, #4]
  5ebb08:	e1833409 	orr	r3, r3, r9, lsl #8
  5ebb0c:	e6bf3073 	sxth	r3, r3
  5ebb10:	e0633006 	rsb	r3, r3, r6
  5ebb14:	e35a0000 	cmp	sl, #0	; 0x0
  5ebb18:	0a000008 	beq	5ebb40 <_ZNK7ASprite12PaintFModuleEiiiii+0xc0>
  5ebb1c:	e0816101 	add	r6, r1, r1, lsl #2
  5ebb20:	e5987020 	ldr	r7, [r8, #32]
  5ebb24:	e0886086 	add	r6, r8, r6, lsl #1
  5ebb28:	e0866007 	add	r6, r6, r7
  5ebb2c:	e5d67007 	ldrb	r7, [r6, #7]
  5ebb30:	e5d66006 	ldrb	r6, [r6, #6]
  5ebb34:	e1866407 	orr	r6, r6, r7, lsl #8
  5ebb38:	e6bf6076 	sxth	r6, r6
  5ebb3c:	e0662002 	rsb	r2, r6, r2
  5ebb40:	e3500000 	cmp	r0, #0	; 0x0
  5ebb44:	0a000008 	beq	5ebb6c <_ZNK7ASprite12PaintFModuleEiiiii+0xec>
  5ebb48:	e0816101 	add	r6, r1, r1, lsl #2
  5ebb4c:	e5980020 	ldr	r0, [r8, #32]
  5ebb50:	e0888086 	add	r8, r8, r6, lsl #1
  5ebb54:	e0888000 	add	r8, r8, r0
  5ebb58:	e5d86009 	ldrb	r6, [r8, #9]
  5ebb5c:	e5d80008 	ldrb	r0, [r8, #8]
  5ebb60:	e1800406 	orr	r0, r0, r6, lsl #8
  5ebb64:	e6bf0070 	sxth	r0, r0
  5ebb68:	e0603003 	rsb	r3, r0, r3
  5ebb6c:	e6ef5075 	uxtb	r5, r5
  5ebb70:	e1a00004 	mov	r0, r4
  5ebb74:	e02cc005 	eor	ip, ip, r5
  5ebb78:	e58dc01c 	str	ip, [sp, #28]
  5ebb7c:	e8bd07f0 	pop	{r4, r5, r6, r7, r8, r9, sl}
  5ebb80:	ea000018 	b	5ebbe8 <_ZNK7ASprite11PaintModuleEiiii>
  5ebb84:	e5d70003 	ldrb	r0, [r7, #3]
  5ebb88:	e5d72002 	ldrb	r2, [r7, #2]
  5ebb8c:	e1822400 	orr	r2, r2, r0, lsl #8
  5ebb90:	e21c0020 	ands	r0, ip, #32	; 0x20
  5ebb94:	e6bf2072 	sxth	r2, r2
  5ebb98:	e0622003 	rsb	r2, r2, r3
  5ebb9c:	1affffd7 	bne	5ebb00 <_ZNK7ASprite12PaintFModuleEiiiii+0x80>
  5ebba0:	e5d79005 	ldrb	r9, [r7, #5]
  5ebba4:	e5d73004 	ldrb	r3, [r7, #4]
  5ebba8:	e1833409 	orr	r3, r3, r9, lsl #8
  5ebbac:	e6b63073 	sxtah	r3, r6, r3
  5ebbb0:	eaffffd7 	b	5ebb14 <_ZNK7ASprite12PaintFModuleEiiiii+0x94>
  5ebbb4:	e5d74005 	ldrb	r4, [r7, #5]
  5ebbb8:	e6ef5075 	uxtb	r5, r5
  5ebbbc:	e5d72003 	ldrb	r2, [r7, #3]
  5ebbc0:	e02c5005 	eor	r5, ip, r5
  5ebbc4:	e5d78002 	ldrb	r8, [r7, #2]
  5ebbc8:	e5d7c004 	ldrb	ip, [r7, #4]
  5ebbcc:	e1882402 	orr	r2, r8, r2, lsl #8
  5ebbd0:	e58d501c 	str	r5, [sp, #28]
  5ebbd4:	e18cc404 	orr	ip, ip, r4, lsl #8
  5ebbd8:	e6b32072 	sxtah	r2, r3, r2
  5ebbdc:	e6b6307c 	sxtah	r3, r6, ip
  5ebbe0:	e8bd07f0 	pop	{r4, r5, r6, r7, r8, r9, sl}
  5ebbe4:	eaffff86 	b	5eba04 <_ZNK7ASprite10PaintFrameEiiii>
