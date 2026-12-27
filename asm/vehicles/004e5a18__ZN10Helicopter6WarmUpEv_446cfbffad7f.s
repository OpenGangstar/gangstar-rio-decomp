/* _ZN10Helicopter6WarmUpEv
 * Helicopter::WarmUp()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12368
 * Address: 0x004e5a18  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Helicopter; source candidate from embedded path
 * Source file candidate: Helicopter.cpp
 * Section: .text
 * Alias symbol indices: 12368
 * Status: analysis listing
 */

004e5a18 <_ZN10Helicopter6WarmUpEv>:
  4e5a18:	e92d4070 	push	{r4, r5, r6, lr}
  4e5a1c:	e1a04000 	mov	r4, r0
  4e5a20:	ebfb969c 	bl	3cb498 <_ZN11LevelObject6WarmUpEv>
  4e5a24:	e1a00004 	mov	r0, r4
  4e5a28:	ebfb97e1 	bl	3cb9b4 <_ZNK11LevelObject11hasNodePoolEv>
  4e5a2c:	e3500000 	cmp	r0, #0	; 0x0
  4e5a30:	08bd8070 	popeq	{r4, r5, r6, pc}
  4e5a34:	ebfbff6b 	bl	3e57e8 <_ZN16SceneNodeManager11getInstanceEv>
  4e5a38:	e1a05000 	mov	r5, r0
  4e5a3c:	e1a00004 	mov	r0, r4
  4e5a40:	ebfb97e5 	bl	3cb9dc <_ZNK11LevelObject13getNodePoolIDEv>
  4e5a44:	e1a02004 	mov	r2, r4
  4e5a48:	e3a03025 	mov	r3, #37	; 0x25
  4e5a4c:	e1a01000 	mov	r1, r0
  4e5a50:	e1a00005 	mov	r0, r5
  4e5a54:	e8bd4070 	pop	{r4, r5, r6, lr}
  4e5a58:	eafc0227 	b	3e62fc <_ZN16SceneNodeManager6manageEiP11LevelObjecti>
