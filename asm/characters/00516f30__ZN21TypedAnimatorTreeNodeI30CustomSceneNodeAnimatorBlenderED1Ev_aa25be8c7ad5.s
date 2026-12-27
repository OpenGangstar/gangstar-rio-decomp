/* _ZN21TypedAnimatorTreeNodeI30CustomSceneNodeAnimatorBlenderED1Ev
 * TypedAnimatorTreeNode<CustomSceneNodeAnimatorBlender>::~TypedAnimatorTreeNode()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8918
 * Address: 0x00516f30  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:TypedAnimatorTreeNode
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8918
 * Status: analysis listing
 */

00516f30 <_ZN21TypedAnimatorTreeNodeI30CustomSceneNodeAnimatorBlenderED1Ev>:
  516f30:	e59f303c 	ldr	r3, [pc, #60]	; 516f74 <_ZN21TypedAnimatorTreeNodeI30CustomSceneNodeAnimatorBlenderED1Ev+0x44>
  516f34:	e59f203c 	ldr	r2, [pc, #60]	; 516f78 <_ZN21TypedAnimatorTreeNodeI30CustomSceneNodeAnimatorBlenderED1Ev+0x48>
  516f38:	e92d4010 	push	{r4, lr}
  516f3c:	e08f3003 	add	r3, pc, r3
  516f40:	e5901004 	ldr	r1, [r0, #4]
  516f44:	e1a04000 	mov	r4, r0
  516f48:	e7932002 	ldr	r2, [r3, r2]
  516f4c:	e3510000 	cmp	r1, #0	; 0x0
  516f50:	e2822008 	add	r2, r2, #8	; 0x8
  516f54:	e5802000 	str	r2, [r0]
  516f58:	0a000003 	beq	516f6c <_ZN21TypedAnimatorTreeNodeI30CustomSceneNodeAnimatorBlenderED1Ev+0x3c>
  516f5c:	e5913000 	ldr	r3, [r1]
  516f60:	e513000c 	ldr	r0, [r3, #-12]
  516f64:	e0810000 	add	r0, r1, r0
  516f68:	ebf9c99b 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  516f6c:	e1a00004 	mov	r0, r4
  516f70:	e8bd8010 	pop	{r4, pc}
  516f74:	0096e568 	.word	0x0096e568
  516f78:	00001850 	.word	0x00001850
