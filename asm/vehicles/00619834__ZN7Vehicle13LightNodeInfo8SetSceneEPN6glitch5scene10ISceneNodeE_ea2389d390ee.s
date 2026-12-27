/* _ZN7Vehicle13LightNodeInfo8SetSceneEPN6glitch5scene10ISceneNodeE
 * Vehicle::LightNodeInfo::SetScene(glitch::scene::ISceneNode*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9325
 * Address: 0x00619834  Size: 0xf4
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 9325
 * Status: analysis listing
 */

00619834 <_ZN7Vehicle13LightNodeInfo8SetSceneEPN6glitch5scene10ISceneNodeE>:
  619834:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  619838:	e3510000 	cmp	r1, #0	; 0x0
  61983c:	e1a04000 	mov	r4, r0
  619840:	e24dd00c 	sub	sp, sp, #12	; 0xc
  619844:	e1a05001 	mov	r5, r1
  619848:	e5841004 	str	r1, [r4, #4]
  61984c:	0a000033 	beq	619920 <_ZN7Vehicle13LightNodeInfo8SetSceneEPN6glitch5scene10ISceneNodeE+0xec>
  619850:	e28d6004 	add	r6, sp, #4	; 0x4
  619854:	e5902008 	ldr	r2, [r0, #8]
  619858:	e1a00006 	mov	r0, r6
  61985c:	eb01fc57 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  619860:	e59d7004 	ldr	r7, [sp, #4]
  619864:	e3570000 	cmp	r7, #0	; 0x0
  619868:	e5847010 	str	r7, [r4, #16]
  61986c:	0a000007 	beq	619890 <_ZN7Vehicle13LightNodeInfo8SetSceneEPN6glitch5scene10ISceneNodeE+0x5c>
  619870:	e5973000 	ldr	r3, [r7]
  619874:	e3a01001 	mov	r1, #1	; 0x1
  619878:	e513a00c 	ldr	sl, [r3, #-12]
  61987c:	e087800a 	add	r8, r7, sl
  619880:	e2880004 	add	r0, r8, #4	; 0x4
  619884:	ebf5b4fb 	bl	386c78 <__aeabi_uwrite8+0x648>
  619888:	e3500000 	cmp	r0, #0	; 0x0
  61988c:	0a00001a 	beq	6198fc <_ZN7Vehicle13LightNodeInfo8SetSceneEPN6glitch5scene10ISceneNodeE+0xc8>
  619890:	e1a01005 	mov	r1, r5
  619894:	e1a00006 	mov	r0, r6
  619898:	e5942014 	ldr	r2, [r4, #20]
  61989c:	eb01fc47 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  6198a0:	e59d5004 	ldr	r5, [sp, #4]
  6198a4:	e3550000 	cmp	r5, #0	; 0x0
  6198a8:	e584501c 	str	r5, [r4, #28]
  6198ac:	0a000007 	beq	6198d0 <_ZN7Vehicle13LightNodeInfo8SetSceneEPN6glitch5scene10ISceneNodeE+0x9c>
  6198b0:	e5953000 	ldr	r3, [r5]
  6198b4:	e3a01001 	mov	r1, #1	; 0x1
  6198b8:	e513600c 	ldr	r6, [r3, #-12]
  6198bc:	e0854006 	add	r4, r5, r6
  6198c0:	e2840004 	add	r0, r4, #4	; 0x4
  6198c4:	ebf5b4eb 	bl	386c78 <__aeabi_uwrite8+0x648>
  6198c8:	e3500000 	cmp	r0, #0	; 0x0
  6198cc:	0a000001 	beq	6198d8 <_ZN7Vehicle13LightNodeInfo8SetSceneEPN6glitch5scene10ISceneNodeE+0xa4>
  6198d0:	e28dd00c 	add	sp, sp, #12	; 0xc
  6198d4:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  6198d8:	e1a00004 	mov	r0, r4
  6198dc:	e7953006 	ldr	r3, [r5, r6]
  6198e0:	e1a0e00f 	mov	lr, pc
  6198e4:	e593f008 	ldr	pc, [r3, #8]
  6198e8:	e7953006 	ldr	r3, [r5, r6]
  6198ec:	e1a00004 	mov	r0, r4
  6198f0:	e1a0e00f 	mov	lr, pc
  6198f4:	e593f004 	ldr	pc, [r3, #4]
  6198f8:	eafffff4 	b	6198d0 <_ZN7Vehicle13LightNodeInfo8SetSceneEPN6glitch5scene10ISceneNodeE+0x9c>
  6198fc:	e1a00008 	mov	r0, r8
  619900:	e797300a 	ldr	r3, [r7, sl]
  619904:	e1a0e00f 	mov	lr, pc
  619908:	e593f008 	ldr	pc, [r3, #8]
  61990c:	e797300a 	ldr	r3, [r7, sl]
  619910:	e1a00008 	mov	r0, r8
  619914:	e1a0e00f 	mov	lr, pc
  619918:	e593f004 	ldr	pc, [r3, #4]
  61991c:	eaffffdb 	b	619890 <_ZN7Vehicle13LightNodeInfo8SetSceneEPN6glitch5scene10ISceneNodeE+0x5c>
  619920:	eb000000 	bl	619928 <_ZN7Vehicle13LightNodeInfo6EnableEb>
  619924:	eaffffe9 	b	6198d0 <_ZN7Vehicle13LightNodeInfo8SetSceneEPN6glitch5scene10ISceneNodeE+0x9c>
