/* _ZN9Character13loadSceneNodeEb
 * Character::loadSceneNode(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34418
 * Address: 0x00573b2c  Size: 0x88
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 34418
 * Status: analysis listing
 */

00573b2c <_ZN9Character13loadSceneNodeEb>:
  573b2c:	e92d4070 	push	{r4, r5, r6, lr}
  573b30:	e1a05001 	mov	r5, r1
  573b34:	e1a04000 	mov	r4, r0
  573b38:	ebf95f9d 	bl	3cb9b4 <_ZNK11LevelObject11hasNodePoolEv>
  573b3c:	e3500000 	cmp	r0, #0	; 0x0
  573b40:	08bd8070 	popeq	{r4, r5, r6, pc}
  573b44:	e5942024 	ldr	r2, [r4, #36]
  573b48:	e3520000 	cmp	r2, #0	; 0x0
  573b4c:	18bd8070 	popne	{r4, r5, r6, pc}
  573b50:	e1a01005 	mov	r1, r5
  573b54:	e594c000 	ldr	ip, [r4]
  573b58:	e1a00004 	mov	r0, r4
  573b5c:	e3a03001 	mov	r3, #1	; 0x1
  573b60:	e1a0e00f 	mov	lr, pc
  573b64:	e59cf004 	ldr	pc, [ip, #4]
  573b68:	e2505000 	subs	r5, r0, #0	; 0x0
  573b6c:	0a000005 	beq	573b88 <_ZN9Character13loadSceneNodeEb+0x5c>
  573b70:	e5953000 	ldr	r3, [r5]
  573b74:	e3a01001 	mov	r1, #1	; 0x1
  573b78:	e513000c 	ldr	r0, [r3, #-12]
  573b7c:	e2800004 	add	r0, r0, #4	; 0x4
  573b80:	e0850000 	add	r0, r5, r0
  573b84:	ebf84c2d 	bl	386c40 <__aeabi_uwrite8+0x610>
  573b88:	e5943024 	ldr	r3, [r4, #36]
  573b8c:	e5845024 	str	r5, [r4, #36]
  573b90:	e3530000 	cmp	r3, #0	; 0x0
  573b94:	0a000003 	beq	573ba8 <_ZN9Character13loadSceneNodeEb+0x7c>
  573b98:	e5932000 	ldr	r2, [r3]
  573b9c:	e512000c 	ldr	r0, [r2, #-12]
  573ba0:	e0830000 	add	r0, r3, r0
  573ba4:	ebf8568c 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  573ba8:	e1a00004 	mov	r0, r4
  573bac:	e8bd4070 	pop	{r4, r5, r6, lr}
  573bb0:	eaf95fa7 	b	3cba54 <_ZN11LevelObject16initSunOcclusionEv>
