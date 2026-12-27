/* _ZN7Jetpack6WarmUpEv
 * Jetpack::WarmUp()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30456
 * Address: 0x004ebfd8  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Jetpack; source candidate from embedded path
 * Source file candidate: Jetpack.cpp
 * Section: .text
 * Alias symbol indices: 30456
 * Status: analysis listing
 */

004ebfd8 <_ZN7Jetpack6WarmUpEv>:
  4ebfd8:	e92d4070 	push	{r4, r5, r6, lr}
  4ebfdc:	e1a04000 	mov	r4, r0
  4ebfe0:	ebfb7d2c 	bl	3cb498 <_ZN11LevelObject6WarmUpEv>
  4ebfe4:	e1a00004 	mov	r0, r4
  4ebfe8:	ebfb7e71 	bl	3cb9b4 <_ZNK11LevelObject11hasNodePoolEv>
  4ebfec:	e3500000 	cmp	r0, #0	; 0x0
  4ebff0:	08bd8070 	popeq	{r4, r5, r6, pc}
  4ebff4:	ebfbe5fb 	bl	3e57e8 <_ZN16SceneNodeManager11getInstanceEv>
  4ebff8:	e1a05000 	mov	r5, r0
  4ebffc:	e1a00004 	mov	r0, r4
  4ec000:	ebfb7e75 	bl	3cb9dc <_ZNK11LevelObject13getNodePoolIDEv>
  4ec004:	e1a02004 	mov	r2, r4
  4ec008:	e3a0301b 	mov	r3, #27	; 0x1b
  4ec00c:	e1a01000 	mov	r1, r0
  4ec010:	e1a00005 	mov	r0, r5
  4ec014:	e8bd4070 	pop	{r4, r5, r6, lr}
  4ec018:	eafbe8b7 	b	3e62fc <_ZN16SceneNodeManager6manageEiP11LevelObjecti>
