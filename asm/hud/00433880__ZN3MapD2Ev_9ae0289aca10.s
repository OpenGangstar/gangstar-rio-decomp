/* _ZN3MapD2Ev
 * Map::~Map()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8118
 * Address: 0x00433880  Size: 0xd0
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:Map
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8118
 * Status: analysis listing
 */

00433880 <_ZN3MapD2Ev>:
  433880:	e92d4030 	push	{r4, r5, lr}
  433884:	e1a05000 	mov	r5, r0
  433888:	e24dd00c 	sub	sp, sp, #12	; 0xc
  43388c:	eb000063 	bl	433a20 <_ZN3Map5cleanEv>
  433890:	e5954050 	ldr	r4, [r5, #80]
  433894:	e3540000 	cmp	r4, #0	; 0x0
  433898:	0a000007 	beq	4338bc <_ZN3MapD2Ev+0x3c>
  43389c:	e5943000 	ldr	r3, [r4]
  4338a0:	e3530002 	cmp	r3, #2	; 0x2
  4338a4:	0a000026 	beq	433944 <_ZN3MapD2Ev+0xc4>
  4338a8:	e1a00004 	mov	r0, r4
  4338ac:	e3a01001 	mov	r1, #1	; 0x1
  4338b0:	ebfd4cf0 	bl	386c78 <__aeabi_uwrite8+0x648>
  4338b4:	e3500000 	cmp	r0, #0	; 0x0
  4338b8:	0a00001c 	beq	433930 <_ZN3MapD2Ev+0xb0>
  4338bc:	e5954000 	ldr	r4, [r5]
  4338c0:	e3540000 	cmp	r4, #0	; 0x0
  4338c4:	0a000008 	beq	4338ec <_ZN3MapD2Ev+0x6c>
  4338c8:	e2840004 	add	r0, r4, #4	; 0x4
  4338cc:	e3a01001 	mov	r1, #1	; 0x1
  4338d0:	ebfd4ce8 	bl	386c78 <__aeabi_uwrite8+0x648>
  4338d4:	e3500000 	cmp	r0, #0	; 0x0
  4338d8:	1a000006 	bne	4338f8 <_ZN3MapD2Ev+0x78>
  4338dc:	e1a00004 	mov	r0, r4
  4338e0:	e5943000 	ldr	r3, [r4]
  4338e4:	e1a0e00f 	mov	lr, pc
  4338e8:	e593f004 	ldr	pc, [r3, #4]
  4338ec:	e1a00005 	mov	r0, r5
  4338f0:	e28dd00c 	add	sp, sp, #12	; 0xc
  4338f4:	e8bd8030 	pop	{r4, r5, pc}
  4338f8:	e5941004 	ldr	r1, [r4, #4]
  4338fc:	e3510001 	cmp	r1, #1	; 0x1
  433900:	1afffff9 	bne	4338ec <_ZN3MapD2Ev+0x6c>
  433904:	e5940050 	ldr	r0, [r4, #80]
  433908:	e3500000 	cmp	r0, #0	; 0x0
  43390c:	e58d0004 	str	r0, [sp, #4]
  433910:	0a000001 	beq	43391c <_ZN3MapD2Ev+0x9c>
  433914:	e2800004 	add	r0, r0, #4	; 0x4
  433918:	ebfd4cc8 	bl	386c40 <__aeabi_uwrite8+0x610>
  43391c:	e1a00004 	mov	r0, r4
  433920:	eb0cb006 	bl	75f940 <_ZNK6glitch5video8ITexture24removeFromTextureManagerEv>
  433924:	e28d0004 	add	r0, sp, #4	; 0x4
  433928:	ebff041f 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  43392c:	eaffffee 	b	4338ec <_ZN3MapD2Ev+0x6c>
  433930:	e1a00004 	mov	r0, r4
  433934:	eb0c5ea2 	bl	74b3c4 <_ZN6glitch5video9CMaterialD1Ev>
  433938:	e1a00004 	mov	r0, r4
  43393c:	ebfd6348 	bl	38c664 <_ZdlPv>
  433940:	eaffffdd 	b	4338bc <_ZN3MapD2Ev+0x3c>
  433944:	e1a00004 	mov	r0, r4
  433948:	eb0c6528 	bl	74cdf0 <_ZNK6glitch5video9CMaterial23removeFromRootSceneNodeEv>
  43394c:	eaffffd5 	b	4338a8 <_ZN3MapD2Ev+0x28>
