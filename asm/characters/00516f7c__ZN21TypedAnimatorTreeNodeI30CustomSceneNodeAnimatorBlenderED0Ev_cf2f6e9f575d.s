/* _ZN21TypedAnimatorTreeNodeI30CustomSceneNodeAnimatorBlenderED0Ev
 * TypedAnimatorTreeNode<CustomSceneNodeAnimatorBlender>::~TypedAnimatorTreeNode()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3998
 * Address: 0x00516f7c  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:TypedAnimatorTreeNode
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 3998
 * Status: analysis listing
 */

00516f7c <_ZN21TypedAnimatorTreeNodeI30CustomSceneNodeAnimatorBlenderED0Ev>:
  516f7c:	e59f3044 	ldr	r3, [pc, #68]	; 516fc8 <_ZN21TypedAnimatorTreeNodeI30CustomSceneNodeAnimatorBlenderED0Ev+0x4c>
  516f80:	e59f2044 	ldr	r2, [pc, #68]	; 516fcc <_ZN21TypedAnimatorTreeNodeI30CustomSceneNodeAnimatorBlenderED0Ev+0x50>
  516f84:	e92d4010 	push	{r4, lr}
  516f88:	e08f3003 	add	r3, pc, r3
  516f8c:	e5901004 	ldr	r1, [r0, #4]
  516f90:	e1a04000 	mov	r4, r0
  516f94:	e7932002 	ldr	r2, [r3, r2]
  516f98:	e3510000 	cmp	r1, #0	; 0x0
  516f9c:	e2822008 	add	r2, r2, #8	; 0x8
  516fa0:	e5802000 	str	r2, [r0]
  516fa4:	0a000003 	beq	516fb8 <_ZN21TypedAnimatorTreeNodeI30CustomSceneNodeAnimatorBlenderED0Ev+0x3c>
  516fa8:	e5913000 	ldr	r3, [r1]
  516fac:	e513000c 	ldr	r0, [r3, #-12]
  516fb0:	e0810000 	add	r0, r1, r0
  516fb4:	ebf9c988 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  516fb8:	e1a00004 	mov	r0, r4
  516fbc:	ebf9d5a8 	bl	38c664 <_ZdlPv>
  516fc0:	e1a00004 	mov	r0, r4
  516fc4:	e8bd8010 	pop	{r4, pc}
  516fc8:	0096e51c 	.word	0x0096e51c
  516fcc:	00001850 	.word	0x00001850
