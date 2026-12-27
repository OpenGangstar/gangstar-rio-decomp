/* _ZN4Boat6WarmUpEv
 * Boat::WarmUp()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25834
 * Address: 0x004d85e0  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Boat; source candidate from embedded path
 * Source file candidate: Boat.cpp
 * Section: .text
 * Alias symbol indices: 25834
 * Status: analysis listing
 */

004d85e0 <_ZN4Boat6WarmUpEv>:
  4d85e0:	e92d4070 	push	{r4, r5, r6, lr}
  4d85e4:	e1a04000 	mov	r4, r0
  4d85e8:	ebfbcbaa 	bl	3cb498 <_ZN11LevelObject6WarmUpEv>
  4d85ec:	e1a00004 	mov	r0, r4
  4d85f0:	ebfbccef 	bl	3cb9b4 <_ZNK11LevelObject11hasNodePoolEv>
  4d85f4:	e3500000 	cmp	r0, #0	; 0x0
  4d85f8:	08bd8070 	popeq	{r4, r5, r6, pc}
  4d85fc:	ebfc3479 	bl	3e57e8 <_ZN16SceneNodeManager11getInstanceEv>
  4d8600:	e1a05000 	mov	r5, r0
  4d8604:	e1a00004 	mov	r0, r4
  4d8608:	ebfbccf3 	bl	3cb9dc <_ZNK11LevelObject13getNodePoolIDEv>
  4d860c:	e1a02004 	mov	r2, r4
  4d8610:	e3a03021 	mov	r3, #33	; 0x21
  4d8614:	e1a01000 	mov	r1, r0
  4d8618:	e1a00005 	mov	r0, r5
  4d861c:	e8bd4070 	pop	{r4, r5, r6, lr}
  4d8620:	eafc3735 	b	3e62fc <_ZN16SceneNodeManager6manageEiP11LevelObjecti>
