/* _ZN7ASprite14CreateRendererEN5boost13intrusive_ptrIN6glitch5video8ITextureEEE
 * ASprite::CreateRenderer(boost::intrusive_ptr<glitch::video::ITexture>)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26373
 * Address: 0x005e76e4  Size: 0xcc
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASprite; source candidate from embedded path
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Alias symbol indices: 26373
 * Status: analysis listing
 */

005e76e4 <_ZN7ASprite14CreateRendererEN5boost13intrusive_ptrIN6glitch5video8ITextureEEE>:
  5e76e4:	e92d4030 	push	{r4, r5, lr}
  5e76e8:	e5900000 	ldr	r0, [r0]
  5e76ec:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5e76f0:	e3500000 	cmp	r0, #0	; 0x0
  5e76f4:	e58d0004 	str	r0, [sp, #4]
  5e76f8:	0a000002 	beq	5e7708 <_ZN7ASprite14CreateRendererEN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x24>
  5e76fc:	e2800004 	add	r0, r0, #4	; 0x4
  5e7700:	e3a01001 	mov	r1, #1	; 0x1
  5e7704:	ebf67d4d 	bl	386c40 <__aeabi_uwrite8+0x610>
  5e7708:	e59f1098 	ldr	r1, [pc, #152]	; 5e77a8 <_ZN7ASprite14CreateRendererEN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0xc4>
  5e770c:	e3a03001 	mov	r3, #1	; 0x1
  5e7710:	e3a0201e 	mov	r2, #30	; 0x1e
  5e7714:	e3a0001c 	mov	r0, #28	; 0x1c
  5e7718:	e08f1001 	add	r1, pc, r1
  5e771c:	ebf692e2 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5e7720:	e28d1004 	add	r1, sp, #4	; 0x4
  5e7724:	e1a05000 	mov	r5, r0
  5e7728:	eb00025b 	bl	5e809c <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE>
  5e772c:	e59d4004 	ldr	r4, [sp, #4]
  5e7730:	e59f3074 	ldr	r3, [pc, #116]	; 5e77ac <_ZN7ASprite14CreateRendererEN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0xc8>
  5e7734:	e3540000 	cmp	r4, #0	; 0x0
  5e7738:	e79f3003 	ldr	r3, [pc, r3]
  5e773c:	e5835000 	str	r5, [r3]
  5e7740:	0a000008 	beq	5e7768 <_ZN7ASprite14CreateRendererEN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x84>
  5e7744:	e2840004 	add	r0, r4, #4	; 0x4
  5e7748:	e3a01001 	mov	r1, #1	; 0x1
  5e774c:	ebf67d49 	bl	386c78 <__aeabi_uwrite8+0x648>
  5e7750:	e3500000 	cmp	r0, #0	; 0x0
  5e7754:	1a000005 	bne	5e7770 <_ZN7ASprite14CreateRendererEN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x8c>
  5e7758:	e1a00004 	mov	r0, r4
  5e775c:	e5943000 	ldr	r3, [r4]
  5e7760:	e1a0e00f 	mov	lr, pc
  5e7764:	e593f004 	ldr	pc, [r3, #4]
  5e7768:	e28dd00c 	add	sp, sp, #12	; 0xc
  5e776c:	e8bd8030 	pop	{r4, r5, pc}
  5e7770:	e5941004 	ldr	r1, [r4, #4]
  5e7774:	e3510001 	cmp	r1, #1	; 0x1
  5e7778:	1afffffa 	bne	5e7768 <_ZN7ASprite14CreateRendererEN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x84>
  5e777c:	e5940050 	ldr	r0, [r4, #80]
  5e7780:	e3500000 	cmp	r0, #0	; 0x0
  5e7784:	e58d0000 	str	r0, [sp]
  5e7788:	0a000001 	beq	5e7794 <_ZN7ASprite14CreateRendererEN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0xb0>
  5e778c:	e2800004 	add	r0, r0, #4	; 0x4
  5e7790:	ebf67d2a 	bl	386c40 <__aeabi_uwrite8+0x610>
  5e7794:	e1a00004 	mov	r0, r4
  5e7798:	eb05e068 	bl	75f940 <_ZNK6glitch5video8ITexture24removeFromTextureManagerEv>
  5e779c:	e1a0000d 	mov	r0, sp
  5e77a0:	ebf83481 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  5e77a4:	eaffffef 	b	5e7768 <_ZN7ASprite14CreateRendererEN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x84>
  5e77a8:	0076b968 	.word	0x0076b968
  5e77ac:	008a1228 	.word	0x008a1228
