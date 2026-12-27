/* _ZN21TypedAnimatorTreeNodeI35CustomSceneNodeAnimatorTrackBlenderED0Ev
 * TypedAnimatorTreeNode<CustomSceneNodeAnimatorTrackBlender>::~TypedAnimatorTreeNode()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8448
 * Address: 0x00519280  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:TypedAnimatorTreeNode
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8448
 * Status: analysis listing
 */

00519280 <_ZN21TypedAnimatorTreeNodeI35CustomSceneNodeAnimatorTrackBlenderED0Ev>:
  519280:	e59f3044 	ldr	r3, [pc, #68]	; 5192cc <_ZN21TypedAnimatorTreeNodeI35CustomSceneNodeAnimatorTrackBlenderED0Ev+0x4c>
  519284:	e59f2044 	ldr	r2, [pc, #68]	; 5192d0 <_ZN21TypedAnimatorTreeNodeI35CustomSceneNodeAnimatorTrackBlenderED0Ev+0x50>
  519288:	e92d4010 	push	{r4, lr}
  51928c:	e08f3003 	add	r3, pc, r3
  519290:	e5901004 	ldr	r1, [r0, #4]
  519294:	e1a04000 	mov	r4, r0
  519298:	e7932002 	ldr	r2, [r3, r2]
  51929c:	e3510000 	cmp	r1, #0	; 0x0
  5192a0:	e2822008 	add	r2, r2, #8	; 0x8
  5192a4:	e5802000 	str	r2, [r0]
  5192a8:	0a000003 	beq	5192bc <_ZN21TypedAnimatorTreeNodeI35CustomSceneNodeAnimatorTrackBlenderED0Ev+0x3c>
  5192ac:	e5913000 	ldr	r3, [r1]
  5192b0:	e513000c 	ldr	r0, [r3, #-12]
  5192b4:	e0810000 	add	r0, r1, r0
  5192b8:	ebf9c0c7 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  5192bc:	e1a00004 	mov	r0, r4
  5192c0:	ebf9cce7 	bl	38c664 <_ZdlPv>
  5192c4:	e1a00004 	mov	r0, r4
  5192c8:	e8bd8010 	pop	{r4, pc}
  5192cc:	0096c218 	.word	0x0096c218
  5192d0:	00001fc4 	.word	0x00001fc4
