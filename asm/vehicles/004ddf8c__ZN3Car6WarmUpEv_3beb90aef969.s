/* _ZN3Car6WarmUpEv
 * Car::WarmUp()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25191
 * Address: 0x004ddf8c  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Car; source candidate from embedded path
 * Source file candidate: Car.cpp
 * Section: .text
 * Alias symbol indices: 25191
 * Status: analysis listing
 */

004ddf8c <_ZN3Car6WarmUpEv>:
  4ddf8c:	e92d4070 	push	{r4, r5, r6, lr}
  4ddf90:	e1a04000 	mov	r4, r0
  4ddf94:	ebfbb53f 	bl	3cb498 <_ZN11LevelObject6WarmUpEv>
  4ddf98:	e1a00004 	mov	r0, r4
  4ddf9c:	ebfbb684 	bl	3cb9b4 <_ZNK11LevelObject11hasNodePoolEv>
  4ddfa0:	e3500000 	cmp	r0, #0	; 0x0
  4ddfa4:	08bd8070 	popeq	{r4, r5, r6, pc}
  4ddfa8:	ebfc1e0e 	bl	3e57e8 <_ZN16SceneNodeManager11getInstanceEv>
  4ddfac:	e1a05000 	mov	r5, r0
  4ddfb0:	e1a00004 	mov	r0, r4
  4ddfb4:	ebfbb688 	bl	3cb9dc <_ZNK11LevelObject13getNodePoolIDEv>
  4ddfb8:	e1a02004 	mov	r2, r4
  4ddfbc:	e3a03021 	mov	r3, #33	; 0x21
  4ddfc0:	e1a01000 	mov	r1, r0
  4ddfc4:	e1a00005 	mov	r0, r5
  4ddfc8:	e8bd4070 	pop	{r4, r5, r6, lr}
  4ddfcc:	eafc20ca 	b	3e62fc <_ZN16SceneNodeManager6manageEiP11LevelObjecti>
