/* _ZN7ASpriteD2Ev
 * ASprite::~ASprite()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19178
 * Address: 0x005eaee4  Size: 0x130
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASprite; source candidate from embedded path
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Alias symbol indices: 19178
 * Status: analysis listing
 */

005eaee4 <_ZN7ASpriteD2Ev>:
  5eaee4:	e59f3120 	ldr	r3, [pc, #288]	; 5eb00c <_ZN7ASpriteD2Ev+0x128>
  5eaee8:	e59f2120 	ldr	r2, [pc, #288]	; 5eb010 <_ZN7ASpriteD2Ev+0x12c>
  5eaeec:	e92d4030 	push	{r4, r5, lr}
  5eaef0:	e08f3003 	add	r3, pc, r3
  5eaef4:	e5901010 	ldr	r1, [r0, #16]
  5eaef8:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5eaefc:	e7932002 	ldr	r2, [r3, r2]
  5eaf00:	e1a04000 	mov	r4, r0
  5eaf04:	e3510000 	cmp	r1, #0	; 0x0
  5eaf08:	e2822008 	add	r2, r2, #8	; 0x8
  5eaf0c:	e5802000 	str	r2, [r0]
  5eaf10:	0a000010 	beq	5eaf58 <_ZN7ASpriteD2Ev+0x74>
  5eaf14:	ebf699af 	bl	3915d8 <_Z17GetTextureManagerv>
  5eaf18:	e2841010 	add	r1, r4, #16	; 0x10
  5eaf1c:	eb05c549 	bl	75c448 <_ZN6glitch5video15CTextureManager13removeTextureERN5boost13intrusive_ptrINS0_8ITextureEEE>
  5eaf20:	e5945010 	ldr	r5, [r4, #16]
  5eaf24:	e3a03000 	mov	r3, #0	; 0x0
  5eaf28:	e5843010 	str	r3, [r4, #16]
  5eaf2c:	e1550003 	cmp	r5, r3
  5eaf30:	0a000008 	beq	5eaf58 <_ZN7ASpriteD2Ev+0x74>
  5eaf34:	e2850004 	add	r0, r5, #4	; 0x4
  5eaf38:	e3a01001 	mov	r1, #1	; 0x1
  5eaf3c:	ebf66f4d 	bl	386c78 <__aeabi_uwrite8+0x648>
  5eaf40:	e3500000 	cmp	r0, #0	; 0x0
  5eaf44:	1a000022 	bne	5eafd4 <_ZN7ASpriteD2Ev+0xf0>
  5eaf48:	e1a00005 	mov	r0, r5
  5eaf4c:	e5953000 	ldr	r3, [r5]
  5eaf50:	e1a0e00f 	mov	lr, pc
  5eaf54:	e593f004 	ldr	pc, [r3, #4]
  5eaf58:	e1a00004 	mov	r0, r4
  5eaf5c:	eb000080 	bl	5eb164 <_ZN7ASprite9_erasePtrEv>
  5eaf60:	e5945010 	ldr	r5, [r4, #16]
  5eaf64:	e3550000 	cmp	r5, #0	; 0x0
  5eaf68:	0a000008 	beq	5eaf90 <_ZN7ASpriteD2Ev+0xac>
  5eaf6c:	e2850004 	add	r0, r5, #4	; 0x4
  5eaf70:	e3a01001 	mov	r1, #1	; 0x1
  5eaf74:	ebf66f3f 	bl	386c78 <__aeabi_uwrite8+0x648>
  5eaf78:	e3500000 	cmp	r0, #0	; 0x0
  5eaf7c:	1a000006 	bne	5eaf9c <_ZN7ASpriteD2Ev+0xb8>
  5eaf80:	e1a00005 	mov	r0, r5
  5eaf84:	e5953000 	ldr	r3, [r5]
  5eaf88:	e1a0e00f 	mov	lr, pc
  5eaf8c:	e593f004 	ldr	pc, [r3, #4]
  5eaf90:	e1a00004 	mov	r0, r4
  5eaf94:	e28dd00c 	add	sp, sp, #12	; 0xc
  5eaf98:	e8bd8030 	pop	{r4, r5, pc}
  5eaf9c:	e5951004 	ldr	r1, [r5, #4]
  5eafa0:	e3510001 	cmp	r1, #1	; 0x1
  5eafa4:	1afffff9 	bne	5eaf90 <_ZN7ASpriteD2Ev+0xac>
  5eafa8:	e5950050 	ldr	r0, [r5, #80]
  5eafac:	e3500000 	cmp	r0, #0	; 0x0
  5eafb0:	e58d0004 	str	r0, [sp, #4]
  5eafb4:	0a000001 	beq	5eafc0 <_ZN7ASpriteD2Ev+0xdc>
  5eafb8:	e2800004 	add	r0, r0, #4	; 0x4
  5eafbc:	ebf66f1f 	bl	386c40 <__aeabi_uwrite8+0x610>
  5eafc0:	e1a00005 	mov	r0, r5
  5eafc4:	eb05d25d 	bl	75f940 <_ZNK6glitch5video8ITexture24removeFromTextureManagerEv>
  5eafc8:	e28d0004 	add	r0, sp, #4	; 0x4
  5eafcc:	ebf82676 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  5eafd0:	eaffffee 	b	5eaf90 <_ZN7ASpriteD2Ev+0xac>
  5eafd4:	e5951004 	ldr	r1, [r5, #4]
  5eafd8:	e3510001 	cmp	r1, #1	; 0x1
  5eafdc:	1affffdd 	bne	5eaf58 <_ZN7ASpriteD2Ev+0x74>
  5eafe0:	e5950050 	ldr	r0, [r5, #80]
  5eafe4:	e3500000 	cmp	r0, #0	; 0x0
  5eafe8:	e58d0004 	str	r0, [sp, #4]
  5eafec:	0a000001 	beq	5eaff8 <_ZN7ASpriteD2Ev+0x114>
  5eaff0:	e2800004 	add	r0, r0, #4	; 0x4
  5eaff4:	ebf66f11 	bl	386c40 <__aeabi_uwrite8+0x610>
  5eaff8:	e1a00005 	mov	r0, r5
  5eaffc:	eb05d24f 	bl	75f940 <_ZNK6glitch5video8ITexture24removeFromTextureManagerEv>
  5eb000:	e28d0004 	add	r0, sp, #4	; 0x4
  5eb004:	ebf82668 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  5eb008:	eaffffd2 	b	5eaf58 <_ZN7ASpriteD2Ev+0x74>
  5eb00c:	0089a5b4 	.word	0x0089a5b4
  5eb010:	00000e44 	.word	0x00000e44
