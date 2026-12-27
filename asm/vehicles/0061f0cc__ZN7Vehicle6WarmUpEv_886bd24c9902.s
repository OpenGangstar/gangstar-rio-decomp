/* _ZN7Vehicle6WarmUpEv
 * Vehicle::WarmUp()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33886
 * Address: 0x0061f0cc  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 33886
 * Status: analysis listing
 */

0061f0cc <_ZN7Vehicle6WarmUpEv>:
  61f0cc:	e92d4070 	push	{r4, r5, r6, lr}
  61f0d0:	e1a04000 	mov	r4, r0
  61f0d4:	ebf6b0ef 	bl	3cb498 <_ZN11LevelObject6WarmUpEv>
  61f0d8:	e1a00004 	mov	r0, r4
  61f0dc:	ebf6b234 	bl	3cb9b4 <_ZNK11LevelObject11hasNodePoolEv>
  61f0e0:	e3500000 	cmp	r0, #0	; 0x0
  61f0e4:	08bd8070 	popeq	{r4, r5, r6, pc}
  61f0e8:	ebf719be 	bl	3e57e8 <_ZN16SceneNodeManager11getInstanceEv>
  61f0ec:	e1a05000 	mov	r5, r0
  61f0f0:	e1a00004 	mov	r0, r4
  61f0f4:	ebf6b238 	bl	3cb9dc <_ZNK11LevelObject13getNodePoolIDEv>
  61f0f8:	e1a02004 	mov	r2, r4
  61f0fc:	e3a03018 	mov	r3, #24	; 0x18
  61f100:	e1a01000 	mov	r1, r0
  61f104:	e1a00005 	mov	r0, r5
  61f108:	e8bd4070 	pop	{r4, r5, r6, lr}
  61f10c:	eaf71c7a 	b	3e62fc <_ZN16SceneNodeManager6manageEiP11LevelObjecti>
