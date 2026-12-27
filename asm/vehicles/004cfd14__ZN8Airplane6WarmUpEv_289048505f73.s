/* _ZN8Airplane6WarmUpEv
 * Airplane::WarmUp()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35783
 * Address: 0x004cfd14  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Airplane; source candidate from embedded path
 * Source file candidate: Airplane.cpp
 * Section: .text
 * Alias symbol indices: 35783
 * Status: analysis listing
 */

004cfd14 <_ZN8Airplane6WarmUpEv>:
  4cfd14:	e92d4070 	push	{r4, r5, r6, lr}
  4cfd18:	e1a04000 	mov	r4, r0
  4cfd1c:	ebfbeddd 	bl	3cb498 <_ZN11LevelObject6WarmUpEv>
  4cfd20:	e1a00004 	mov	r0, r4
  4cfd24:	ebfbef22 	bl	3cb9b4 <_ZNK11LevelObject11hasNodePoolEv>
  4cfd28:	e3500000 	cmp	r0, #0	; 0x0
  4cfd2c:	08bd8070 	popeq	{r4, r5, r6, pc}
  4cfd30:	ebfc56ac 	bl	3e57e8 <_ZN16SceneNodeManager11getInstanceEv>
  4cfd34:	e1a05000 	mov	r5, r0
  4cfd38:	e1a00004 	mov	r0, r4
  4cfd3c:	ebfbef26 	bl	3cb9dc <_ZNK11LevelObject13getNodePoolIDEv>
  4cfd40:	e1a02004 	mov	r2, r4
  4cfd44:	e3a03020 	mov	r3, #32	; 0x20
  4cfd48:	e1a01000 	mov	r1, r0
  4cfd4c:	e1a00005 	mov	r0, r5
  4cfd50:	e8bd4070 	pop	{r4, r5, r6, lr}
  4cfd54:	eafc5968 	b	3e62fc <_ZN16SceneNodeManager6manageEiP11LevelObjecti>
