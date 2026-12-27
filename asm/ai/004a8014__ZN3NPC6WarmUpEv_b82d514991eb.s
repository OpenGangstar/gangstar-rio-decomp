/* _ZN3NPC6WarmUpEv
 * NPC::WarmUp()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1611
 * Address: 0x004a8014  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:NPC
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 1611
 * Status: analysis listing
 */

004a8014 <_ZN3NPC6WarmUpEv>:
  4a8014:	e92d4070 	push	{r4, r5, r6, lr}
  4a8018:	e1a04000 	mov	r4, r0
  4a801c:	ebfc8d1d 	bl	3cb498 <_ZN11LevelObject6WarmUpEv>
  4a8020:	e1a00004 	mov	r0, r4
  4a8024:	ebfc8e62 	bl	3cb9b4 <_ZNK11LevelObject11hasNodePoolEv>
  4a8028:	e3500000 	cmp	r0, #0	; 0x0
  4a802c:	08bd8070 	popeq	{r4, r5, r6, pc}
  4a8030:	ebfcf5ec 	bl	3e57e8 <_ZN16SceneNodeManager11getInstanceEv>
  4a8034:	e1a05000 	mov	r5, r0
  4a8038:	e1a00004 	mov	r0, r4
  4a803c:	ebfc8e66 	bl	3cb9dc <_ZNK11LevelObject13getNodePoolIDEv>
  4a8040:	e1a02004 	mov	r2, r4
  4a8044:	e3a0300b 	mov	r3, #11	; 0xb
  4a8048:	e1a01000 	mov	r1, r0
  4a804c:	e1a00005 	mov	r0, r5
  4a8050:	e8bd4070 	pop	{r4, r5, r6, lr}
  4a8054:	eafcf8a8 	b	3e62fc <_ZN16SceneNodeManager6manageEiP11LevelObjecti>
