/* _ZN21TypedAnimatorTreeNodeI26CustomSceneNodeAnimatorSetED1Ev
 * TypedAnimatorTreeNode<CustomSceneNodeAnimatorSet>::~TypedAnimatorTreeNode()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12701
 * Address: 0x00513d84  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:TypedAnimatorTreeNode
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 12701
 * Status: analysis listing
 */

00513d84 <_ZN21TypedAnimatorTreeNodeI26CustomSceneNodeAnimatorSetED1Ev>:
  513d84:	e59f303c 	ldr	r3, [pc, #60]	; 513dc8 <_ZN21TypedAnimatorTreeNodeI26CustomSceneNodeAnimatorSetED1Ev+0x44>
  513d88:	e59f203c 	ldr	r2, [pc, #60]	; 513dcc <_ZN21TypedAnimatorTreeNodeI26CustomSceneNodeAnimatorSetED1Ev+0x48>
  513d8c:	e92d4010 	push	{r4, lr}
  513d90:	e08f3003 	add	r3, pc, r3
  513d94:	e5901004 	ldr	r1, [r0, #4]
  513d98:	e1a04000 	mov	r4, r0
  513d9c:	e7932002 	ldr	r2, [r3, r2]
  513da0:	e3510000 	cmp	r1, #0	; 0x0
  513da4:	e2822008 	add	r2, r2, #8	; 0x8
  513da8:	e5802000 	str	r2, [r0]
  513dac:	0a000003 	beq	513dc0 <_ZN21TypedAnimatorTreeNodeI26CustomSceneNodeAnimatorSetED1Ev+0x3c>
  513db0:	e5913000 	ldr	r3, [r1]
  513db4:	e513000c 	ldr	r0, [r3, #-12]
  513db8:	e0810000 	add	r0, r1, r0
  513dbc:	ebf9d606 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  513dc0:	e1a00004 	mov	r0, r4
  513dc4:	e8bd8010 	pop	{r4, pc}
  513dc8:	00971714 	.word	0x00971714
  513dcc:	00002934 	.word	0x00002934
