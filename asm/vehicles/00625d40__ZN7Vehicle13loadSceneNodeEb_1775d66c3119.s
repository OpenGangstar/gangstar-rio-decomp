/* _ZN7Vehicle13loadSceneNodeEb
 * Vehicle::loadSceneNode(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21901
 * Address: 0x00625d40  Size: 0x88
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 21901
 * Status: analysis listing
 */

00625d40 <_ZN7Vehicle13loadSceneNodeEb>:
  625d40:	e92d4070 	push	{r4, r5, r6, lr}
  625d44:	e1a05001 	mov	r5, r1
  625d48:	e1a04000 	mov	r4, r0
  625d4c:	ebf69718 	bl	3cb9b4 <_ZNK11LevelObject11hasNodePoolEv>
  625d50:	e3500000 	cmp	r0, #0	; 0x0
  625d54:	08bd8070 	popeq	{r4, r5, r6, pc}
  625d58:	e5941024 	ldr	r1, [r4, #36]
  625d5c:	e3510000 	cmp	r1, #0	; 0x0
  625d60:	18bd8070 	popne	{r4, r5, r6, pc}
  625d64:	e1a03005 	mov	r3, r5
  625d68:	e594c000 	ldr	ip, [r4]
  625d6c:	e1a00004 	mov	r0, r4
  625d70:	e1a02001 	mov	r2, r1
  625d74:	e1a0e00f 	mov	lr, pc
  625d78:	e59cf004 	ldr	pc, [ip, #4]
  625d7c:	e2505000 	subs	r5, r0, #0	; 0x0
  625d80:	0a000005 	beq	625d9c <_ZN7Vehicle13loadSceneNodeEb+0x5c>
  625d84:	e5953000 	ldr	r3, [r5]
  625d88:	e3a01001 	mov	r1, #1	; 0x1
  625d8c:	e513000c 	ldr	r0, [r3, #-12]
  625d90:	e2800004 	add	r0, r0, #4	; 0x4
  625d94:	e0850000 	add	r0, r5, r0
  625d98:	ebf583a8 	bl	386c40 <__aeabi_uwrite8+0x610>
  625d9c:	e5943024 	ldr	r3, [r4, #36]
  625da0:	e5845024 	str	r5, [r4, #36]
  625da4:	e3530000 	cmp	r3, #0	; 0x0
  625da8:	0a000003 	beq	625dbc <_ZN7Vehicle13loadSceneNodeEb+0x7c>
  625dac:	e5932000 	ldr	r2, [r3]
  625db0:	e512000c 	ldr	r0, [r2, #-12]
  625db4:	e0830000 	add	r0, r3, r0
  625db8:	ebf58e07 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  625dbc:	e1a00004 	mov	r0, r4
  625dc0:	e8bd4070 	pop	{r4, r5, r6, lr}
  625dc4:	eaf69722 	b	3cba54 <_ZN11LevelObject16initSunOcclusionEv>
