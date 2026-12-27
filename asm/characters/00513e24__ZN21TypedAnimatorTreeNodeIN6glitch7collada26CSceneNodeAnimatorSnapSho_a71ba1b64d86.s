/* _ZN21TypedAnimatorTreeNodeIN6glitch7collada26CSceneNodeAnimatorSnapShotEED1Ev
 * TypedAnimatorTreeNode<glitch::collada::CSceneNodeAnimatorSnapShot>::~TypedAnimatorTreeNode()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18806
 * Address: 0x00513e24  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:TypedAnimatorTreeNode
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 18806
 * Status: analysis listing
 */

00513e24 <_ZN21TypedAnimatorTreeNodeIN6glitch7collada26CSceneNodeAnimatorSnapShotEED1Ev>:
  513e24:	e59f303c 	ldr	r3, [pc, #60]	; 513e68 <_ZN21TypedAnimatorTreeNodeIN6glitch7collada26CSceneNodeAnimatorSnapShotEED1Ev+0x44>
  513e28:	e59f203c 	ldr	r2, [pc, #60]	; 513e6c <_ZN21TypedAnimatorTreeNodeIN6glitch7collada26CSceneNodeAnimatorSnapShotEED1Ev+0x48>
  513e2c:	e92d4010 	push	{r4, lr}
  513e30:	e08f3003 	add	r3, pc, r3
  513e34:	e5901004 	ldr	r1, [r0, #4]
  513e38:	e1a04000 	mov	r4, r0
  513e3c:	e7932002 	ldr	r2, [r3, r2]
  513e40:	e3510000 	cmp	r1, #0	; 0x0
  513e44:	e2822008 	add	r2, r2, #8	; 0x8
  513e48:	e5802000 	str	r2, [r0]
  513e4c:	0a000003 	beq	513e60 <_ZN21TypedAnimatorTreeNodeIN6glitch7collada26CSceneNodeAnimatorSnapShotEED1Ev+0x3c>
  513e50:	e5913000 	ldr	r3, [r1]
  513e54:	e513000c 	ldr	r0, [r3, #-12]
  513e58:	e0810000 	add	r0, r1, r0
  513e5c:	ebf9d5de 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  513e60:	e1a00004 	mov	r0, r4
  513e64:	e8bd8010 	pop	{r4, pc}
  513e68:	00971674 	.word	0x00971674
  513e6c:	000042a8 	.word	0x000042a8
