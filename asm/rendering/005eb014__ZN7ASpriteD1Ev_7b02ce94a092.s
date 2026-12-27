/* _ZN7ASpriteD1Ev
 * ASprite::~ASprite()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7287
 * Address: 0x005eb014  Size: 0x130
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASprite; source candidate from embedded path
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Alias symbol indices: 7287
 * Status: analysis listing
 */

005eb014 <_ZN7ASpriteD1Ev>:
  5eb014:	e59f3120 	ldr	r3, [pc, #288]	; 5eb13c <_ZN7ASpriteD1Ev+0x128>
  5eb018:	e59f2120 	ldr	r2, [pc, #288]	; 5eb140 <_ZN7ASpriteD1Ev+0x12c>
  5eb01c:	e92d4030 	push	{r4, r5, lr}
  5eb020:	e08f3003 	add	r3, pc, r3
  5eb024:	e5901010 	ldr	r1, [r0, #16]
  5eb028:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5eb02c:	e7932002 	ldr	r2, [r3, r2]
  5eb030:	e1a04000 	mov	r4, r0
  5eb034:	e3510000 	cmp	r1, #0	; 0x0
  5eb038:	e2822008 	add	r2, r2, #8	; 0x8
  5eb03c:	e5802000 	str	r2, [r0]
  5eb040:	0a000010 	beq	5eb088 <_ZN7ASpriteD1Ev+0x74>
  5eb044:	ebf69963 	bl	3915d8 <_Z17GetTextureManagerv>
  5eb048:	e2841010 	add	r1, r4, #16	; 0x10
  5eb04c:	eb05c4fd 	bl	75c448 <_ZN6glitch5video15CTextureManager13removeTextureERN5boost13intrusive_ptrINS0_8ITextureEEE>
  5eb050:	e5945010 	ldr	r5, [r4, #16]
  5eb054:	e3a03000 	mov	r3, #0	; 0x0
  5eb058:	e5843010 	str	r3, [r4, #16]
  5eb05c:	e1550003 	cmp	r5, r3
  5eb060:	0a000008 	beq	5eb088 <_ZN7ASpriteD1Ev+0x74>
  5eb064:	e2850004 	add	r0, r5, #4	; 0x4
  5eb068:	e3a01001 	mov	r1, #1	; 0x1
  5eb06c:	ebf66f01 	bl	386c78 <__aeabi_uwrite8+0x648>
  5eb070:	e3500000 	cmp	r0, #0	; 0x0
  5eb074:	1a000022 	bne	5eb104 <_ZN7ASpriteD1Ev+0xf0>
  5eb078:	e1a00005 	mov	r0, r5
  5eb07c:	e5953000 	ldr	r3, [r5]
  5eb080:	e1a0e00f 	mov	lr, pc
  5eb084:	e593f004 	ldr	pc, [r3, #4]
  5eb088:	e1a00004 	mov	r0, r4
  5eb08c:	eb000034 	bl	5eb164 <_ZN7ASprite9_erasePtrEv>
  5eb090:	e5945010 	ldr	r5, [r4, #16]
  5eb094:	e3550000 	cmp	r5, #0	; 0x0
  5eb098:	0a000008 	beq	5eb0c0 <_ZN7ASpriteD1Ev+0xac>
  5eb09c:	e2850004 	add	r0, r5, #4	; 0x4
  5eb0a0:	e3a01001 	mov	r1, #1	; 0x1
  5eb0a4:	ebf66ef3 	bl	386c78 <__aeabi_uwrite8+0x648>
  5eb0a8:	e3500000 	cmp	r0, #0	; 0x0
  5eb0ac:	1a000006 	bne	5eb0cc <_ZN7ASpriteD1Ev+0xb8>
  5eb0b0:	e1a00005 	mov	r0, r5
  5eb0b4:	e5953000 	ldr	r3, [r5]
  5eb0b8:	e1a0e00f 	mov	lr, pc
  5eb0bc:	e593f004 	ldr	pc, [r3, #4]
  5eb0c0:	e1a00004 	mov	r0, r4
  5eb0c4:	e28dd00c 	add	sp, sp, #12	; 0xc
  5eb0c8:	e8bd8030 	pop	{r4, r5, pc}
  5eb0cc:	e5951004 	ldr	r1, [r5, #4]
  5eb0d0:	e3510001 	cmp	r1, #1	; 0x1
  5eb0d4:	1afffff9 	bne	5eb0c0 <_ZN7ASpriteD1Ev+0xac>
  5eb0d8:	e5950050 	ldr	r0, [r5, #80]
  5eb0dc:	e3500000 	cmp	r0, #0	; 0x0
  5eb0e0:	e58d0004 	str	r0, [sp, #4]
  5eb0e4:	0a000001 	beq	5eb0f0 <_ZN7ASpriteD1Ev+0xdc>
  5eb0e8:	e2800004 	add	r0, r0, #4	; 0x4
  5eb0ec:	ebf66ed3 	bl	386c40 <__aeabi_uwrite8+0x610>
  5eb0f0:	e1a00005 	mov	r0, r5
  5eb0f4:	eb05d211 	bl	75f940 <_ZNK6glitch5video8ITexture24removeFromTextureManagerEv>
  5eb0f8:	e28d0004 	add	r0, sp, #4	; 0x4
  5eb0fc:	ebf8262a 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  5eb100:	eaffffee 	b	5eb0c0 <_ZN7ASpriteD1Ev+0xac>
  5eb104:	e5951004 	ldr	r1, [r5, #4]
  5eb108:	e3510001 	cmp	r1, #1	; 0x1
  5eb10c:	1affffdd 	bne	5eb088 <_ZN7ASpriteD1Ev+0x74>
  5eb110:	e5950050 	ldr	r0, [r5, #80]
  5eb114:	e3500000 	cmp	r0, #0	; 0x0
  5eb118:	e58d0004 	str	r0, [sp, #4]
  5eb11c:	0a000001 	beq	5eb128 <_ZN7ASpriteD1Ev+0x114>
  5eb120:	e2800004 	add	r0, r0, #4	; 0x4
  5eb124:	ebf66ec5 	bl	386c40 <__aeabi_uwrite8+0x610>
  5eb128:	e1a00005 	mov	r0, r5
  5eb12c:	eb05d203 	bl	75f940 <_ZNK6glitch5video8ITexture24removeFromTextureManagerEv>
  5eb130:	e28d0004 	add	r0, sp, #4	; 0x4
  5eb134:	ebf8261c 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  5eb138:	eaffffd2 	b	5eb088 <_ZN7ASpriteD1Ev+0x74>
  5eb13c:	0089a484 	.word	0x0089a484
  5eb140:	00000e44 	.word	0x00000e44
