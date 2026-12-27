/* _ZN21TypedAnimatorTreeNodeI26CustomSceneNodeAnimatorSetED0Ev
 * TypedAnimatorTreeNode<CustomSceneNodeAnimatorSet>::~TypedAnimatorTreeNode()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5155
 * Address: 0x00513dd0  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:TypedAnimatorTreeNode
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 5155
 * Status: analysis listing
 */

00513dd0 <_ZN21TypedAnimatorTreeNodeI26CustomSceneNodeAnimatorSetED0Ev>:
  513dd0:	e59f3044 	ldr	r3, [pc, #68]	; 513e1c <_ZN21TypedAnimatorTreeNodeI26CustomSceneNodeAnimatorSetED0Ev+0x4c>
  513dd4:	e59f2044 	ldr	r2, [pc, #68]	; 513e20 <_ZN21TypedAnimatorTreeNodeI26CustomSceneNodeAnimatorSetED0Ev+0x50>
  513dd8:	e92d4010 	push	{r4, lr}
  513ddc:	e08f3003 	add	r3, pc, r3
  513de0:	e5901004 	ldr	r1, [r0, #4]
  513de4:	e1a04000 	mov	r4, r0
  513de8:	e7932002 	ldr	r2, [r3, r2]
  513dec:	e3510000 	cmp	r1, #0	; 0x0
  513df0:	e2822008 	add	r2, r2, #8	; 0x8
  513df4:	e5802000 	str	r2, [r0]
  513df8:	0a000003 	beq	513e0c <_ZN21TypedAnimatorTreeNodeI26CustomSceneNodeAnimatorSetED0Ev+0x3c>
  513dfc:	e5913000 	ldr	r3, [r1]
  513e00:	e513000c 	ldr	r0, [r3, #-12]
  513e04:	e0810000 	add	r0, r1, r0
  513e08:	ebf9d5f3 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  513e0c:	e1a00004 	mov	r0, r4
  513e10:	ebf9e213 	bl	38c664 <_ZdlPv>
  513e14:	e1a00004 	mov	r0, r4
  513e18:	e8bd8010 	pop	{r4, pc}
  513e1c:	009716c8 	.word	0x009716c8
  513e20:	00002934 	.word	0x00002934
