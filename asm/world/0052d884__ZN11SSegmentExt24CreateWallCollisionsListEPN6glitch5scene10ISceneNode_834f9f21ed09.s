/* _ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEb
 * SSegmentExt::CreateWallCollisionsList(glitch::scene::ISceneNode*, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8681
 * Address: 0x0052d884  Size: 0x78
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SSegmentExt
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8681
 * Status: analysis listing
 */

0052d884 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEb>:
  52d884:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  52d888:	e1a04001 	mov	r4, r1
  52d88c:	e24dd00c 	sub	sp, sp, #12	; 0xc
  52d890:	e3a01000 	mov	r1, #0	; 0x0
  52d894:	e5943000 	ldr	r3, [r4]
  52d898:	e1a06000 	mov	r6, r0
  52d89c:	e1a00004 	mov	r0, r4
  52d8a0:	e1a05002 	mov	r5, r2
  52d8a4:	e1a0e00f 	mov	lr, pc
  52d8a8:	e593f054 	ldr	pc, [r3, #84]
  52d8ac:	e1a00004 	mov	r0, r4
  52d8b0:	e3a01000 	mov	r1, #0	; 0x0
  52d8b4:	eb05ad11 	bl	698d00 <_ZN6glitch5scene10ISceneNode22updateAbsolutePositionEb>
  52d8b8:	e5943000 	ldr	r3, [r4]
  52d8bc:	e28d0004 	add	r0, sp, #4	; 0x4
  52d8c0:	e1a01004 	mov	r1, r4
  52d8c4:	e1a0e00f 	mov	lr, pc
  52d8c8:	e593f0f8 	ldr	pc, [r3, #248]
  52d8cc:	e59d7004 	ldr	r7, [sp, #4]
  52d8d0:	e3570000 	cmp	r7, #0	; 0x0
  52d8d4:	0a000001 	beq	52d8e0 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEb+0x5c>
  52d8d8:	e1a00007 	mov	r0, r7
  52d8dc:	ebf96f3e 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  52d8e0:	e1a00006 	mov	r0, r6
  52d8e4:	e1a01004 	mov	r1, r4
  52d8e8:	e1a02007 	mov	r2, r7
  52d8ec:	e1a03005 	mov	r3, r5
  52d8f0:	ebfff93f 	bl	52bdf4 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb>
  52d8f4:	e28dd00c 	add	sp, sp, #12	; 0xc
  52d8f8:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
