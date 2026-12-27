/* _ZN21TypedAnimatorTreeNodeI35CustomSceneNodeAnimatorTrackBlenderED1Ev
 * TypedAnimatorTreeNode<CustomSceneNodeAnimatorTrackBlender>::~TypedAnimatorTreeNode()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3630
 * Address: 0x00519234  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:TypedAnimatorTreeNode
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 3630
 * Status: analysis listing
 */

00519234 <_ZN21TypedAnimatorTreeNodeI35CustomSceneNodeAnimatorTrackBlenderED1Ev>:
  519234:	e59f303c 	ldr	r3, [pc, #60]	; 519278 <_ZN21TypedAnimatorTreeNodeI35CustomSceneNodeAnimatorTrackBlenderED1Ev+0x44>
  519238:	e59f203c 	ldr	r2, [pc, #60]	; 51927c <_ZN21TypedAnimatorTreeNodeI35CustomSceneNodeAnimatorTrackBlenderED1Ev+0x48>
  51923c:	e92d4010 	push	{r4, lr}
  519240:	e08f3003 	add	r3, pc, r3
  519244:	e5901004 	ldr	r1, [r0, #4]
  519248:	e1a04000 	mov	r4, r0
  51924c:	e7932002 	ldr	r2, [r3, r2]
  519250:	e3510000 	cmp	r1, #0	; 0x0
  519254:	e2822008 	add	r2, r2, #8	; 0x8
  519258:	e5802000 	str	r2, [r0]
  51925c:	0a000003 	beq	519270 <_ZN21TypedAnimatorTreeNodeI35CustomSceneNodeAnimatorTrackBlenderED1Ev+0x3c>
  519260:	e5913000 	ldr	r3, [r1]
  519264:	e513000c 	ldr	r0, [r3, #-12]
  519268:	e0810000 	add	r0, r1, r0
  51926c:	ebf9c0da 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  519270:	e1a00004 	mov	r0, r4
  519274:	e8bd8010 	pop	{r4, pc}
  519278:	0096c264 	.word	0x0096c264
  51927c:	00001fc4 	.word	0x00001fc4
