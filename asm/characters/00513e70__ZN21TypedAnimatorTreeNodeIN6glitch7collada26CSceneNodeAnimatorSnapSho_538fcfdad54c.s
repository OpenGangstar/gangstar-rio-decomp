/* _ZN21TypedAnimatorTreeNodeIN6glitch7collada26CSceneNodeAnimatorSnapShotEED0Ev
 * TypedAnimatorTreeNode<glitch::collada::CSceneNodeAnimatorSnapShot>::~TypedAnimatorTreeNode()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23482
 * Address: 0x00513e70  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:TypedAnimatorTreeNode
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23482
 * Status: analysis listing
 */

00513e70 <_ZN21TypedAnimatorTreeNodeIN6glitch7collada26CSceneNodeAnimatorSnapShotEED0Ev>:
  513e70:	e59f3044 	ldr	r3, [pc, #68]	; 513ebc <_ZN21TypedAnimatorTreeNodeIN6glitch7collada26CSceneNodeAnimatorSnapShotEED0Ev+0x4c>
  513e74:	e59f2044 	ldr	r2, [pc, #68]	; 513ec0 <_ZN21TypedAnimatorTreeNodeIN6glitch7collada26CSceneNodeAnimatorSnapShotEED0Ev+0x50>
  513e78:	e92d4010 	push	{r4, lr}
  513e7c:	e08f3003 	add	r3, pc, r3
  513e80:	e5901004 	ldr	r1, [r0, #4]
  513e84:	e1a04000 	mov	r4, r0
  513e88:	e7932002 	ldr	r2, [r3, r2]
  513e8c:	e3510000 	cmp	r1, #0	; 0x0
  513e90:	e2822008 	add	r2, r2, #8	; 0x8
  513e94:	e5802000 	str	r2, [r0]
  513e98:	0a000003 	beq	513eac <_ZN21TypedAnimatorTreeNodeIN6glitch7collada26CSceneNodeAnimatorSnapShotEED0Ev+0x3c>
  513e9c:	e5913000 	ldr	r3, [r1]
  513ea0:	e513000c 	ldr	r0, [r3, #-12]
  513ea4:	e0810000 	add	r0, r1, r0
  513ea8:	ebf9d5cb 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  513eac:	e1a00004 	mov	r0, r4
  513eb0:	ebf9e1eb 	bl	38c664 <_ZdlPv>
  513eb4:	e1a00004 	mov	r0, r4
  513eb8:	e8bd8010 	pop	{r4, pc}
  513ebc:	00971628 	.word	0x00971628
  513ec0:	000042a8 	.word	0x000042a8
