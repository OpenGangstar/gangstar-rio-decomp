/* _ZN11SSegmentExt13setCollisionsEPN6glitch5scene10ISceneNodeEb
 * SSegmentExt::setCollisions(glitch::scene::ISceneNode*, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26397
 * Address: 0x0052bda8  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SSegmentExt
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 26397
 * Status: analysis listing
 */

0052bda8 <_ZN11SSegmentExt13setCollisionsEPN6glitch5scene10ISceneNodeEb>:
  52bda8:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  52bdac:	e1a06001 	mov	r6, r1
  52bdb0:	e59f1038 	ldr	r1, [pc, #56]	; 52bdf0 <_ZN11SSegmentExt13setCollisionsEPN6glitch5scene10ISceneNodeEb+0x48>
  52bdb4:	e1a04000 	mov	r4, r0
  52bdb8:	e1a05002 	mov	r5, r2
  52bdbc:	e3a03001 	mov	r3, #1	; 0x1
  52bdc0:	e08f1001 	add	r1, pc, r1
  52bdc4:	e3a02047 	mov	r2, #71	; 0x47
  52bdc8:	e3a00048 	mov	r0, #72	; 0x48
  52bdcc:	ebf98136 	bl	38c2ac <_Z11CustomAllocjPKcii>
  52bdd0:	e1a07000 	mov	r7, r0
  52bdd4:	ebfff695 	bl	529830 <_ZN16CollisionBodyDefC1Ev>
  52bdd8:	e584701c 	str	r7, [r4, #28]
  52bddc:	e1a00004 	mov	r0, r4
  52bde0:	e1a01006 	mov	r1, r6
  52bde4:	e1a02005 	mov	r2, r5
  52bde8:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  52bdec:	ea0006a4 	b	52d884 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEb>
  52bdf0:	0081a150 	.word	0x0081a150
