/* _ZN3MapD1Ev
 * Map::~Map()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15529
 * Address: 0x00433950  Size: 0xd0
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:Map
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 15529
 * Status: analysis listing
 */

00433950 <_ZN3MapD1Ev>:
  433950:	e92d4030 	push	{r4, r5, lr}
  433954:	e1a05000 	mov	r5, r0
  433958:	e24dd00c 	sub	sp, sp, #12	; 0xc
  43395c:	eb00002f 	bl	433a20 <_ZN3Map5cleanEv>
  433960:	e5954050 	ldr	r4, [r5, #80]
  433964:	e3540000 	cmp	r4, #0	; 0x0
  433968:	0a000007 	beq	43398c <_ZN3MapD1Ev+0x3c>
  43396c:	e5943000 	ldr	r3, [r4]
  433970:	e3530002 	cmp	r3, #2	; 0x2
  433974:	0a000026 	beq	433a14 <_ZN3MapD1Ev+0xc4>
  433978:	e1a00004 	mov	r0, r4
  43397c:	e3a01001 	mov	r1, #1	; 0x1
  433980:	ebfd4cbc 	bl	386c78 <__aeabi_uwrite8+0x648>
  433984:	e3500000 	cmp	r0, #0	; 0x0
  433988:	0a00001c 	beq	433a00 <_ZN3MapD1Ev+0xb0>
  43398c:	e5954000 	ldr	r4, [r5]
  433990:	e3540000 	cmp	r4, #0	; 0x0
  433994:	0a000008 	beq	4339bc <_ZN3MapD1Ev+0x6c>
  433998:	e2840004 	add	r0, r4, #4	; 0x4
  43399c:	e3a01001 	mov	r1, #1	; 0x1
  4339a0:	ebfd4cb4 	bl	386c78 <__aeabi_uwrite8+0x648>
  4339a4:	e3500000 	cmp	r0, #0	; 0x0
  4339a8:	1a000006 	bne	4339c8 <_ZN3MapD1Ev+0x78>
  4339ac:	e1a00004 	mov	r0, r4
  4339b0:	e5943000 	ldr	r3, [r4]
  4339b4:	e1a0e00f 	mov	lr, pc
  4339b8:	e593f004 	ldr	pc, [r3, #4]
  4339bc:	e1a00005 	mov	r0, r5
  4339c0:	e28dd00c 	add	sp, sp, #12	; 0xc
  4339c4:	e8bd8030 	pop	{r4, r5, pc}
  4339c8:	e5941004 	ldr	r1, [r4, #4]
  4339cc:	e3510001 	cmp	r1, #1	; 0x1
  4339d0:	1afffff9 	bne	4339bc <_ZN3MapD1Ev+0x6c>
  4339d4:	e5940050 	ldr	r0, [r4, #80]
  4339d8:	e3500000 	cmp	r0, #0	; 0x0
  4339dc:	e58d0004 	str	r0, [sp, #4]
  4339e0:	0a000001 	beq	4339ec <_ZN3MapD1Ev+0x9c>
  4339e4:	e2800004 	add	r0, r0, #4	; 0x4
  4339e8:	ebfd4c94 	bl	386c40 <__aeabi_uwrite8+0x610>
  4339ec:	e1a00004 	mov	r0, r4
  4339f0:	eb0cafd2 	bl	75f940 <_ZNK6glitch5video8ITexture24removeFromTextureManagerEv>
  4339f4:	e28d0004 	add	r0, sp, #4	; 0x4
  4339f8:	ebff03eb 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  4339fc:	eaffffee 	b	4339bc <_ZN3MapD1Ev+0x6c>
  433a00:	e1a00004 	mov	r0, r4
  433a04:	eb0c5e6e 	bl	74b3c4 <_ZN6glitch5video9CMaterialD1Ev>
  433a08:	e1a00004 	mov	r0, r4
  433a0c:	ebfd6314 	bl	38c664 <_ZdlPv>
  433a10:	eaffffdd 	b	43398c <_ZN3MapD1Ev+0x3c>
  433a14:	e1a00004 	mov	r0, r4
  433a18:	eb0c64f4 	bl	74cdf0 <_ZNK6glitch5video9CMaterial23removeFromRootSceneNodeEv>
  433a1c:	eaffffd5 	b	433978 <_ZN3MapD1Ev+0x28>
