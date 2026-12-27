/* _ZN4Item6WarmUpEv
 * Item::WarmUp()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18098
 * Address: 0x0048b080  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:Item
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 18098
 * Status: analysis listing
 */

0048b080 <_ZN4Item6WarmUpEv>:
  48b080:	e92d4070 	push	{r4, r5, r6, lr}
  48b084:	e1a04000 	mov	r4, r0
  48b088:	ebfd0102 	bl	3cb498 <_ZN11LevelObject6WarmUpEv>
  48b08c:	e1a00004 	mov	r0, r4
  48b090:	ebfd0247 	bl	3cb9b4 <_ZNK11LevelObject11hasNodePoolEv>
  48b094:	e3500000 	cmp	r0, #0	; 0x0
  48b098:	08bd8070 	popeq	{r4, r5, r6, pc}
  48b09c:	ebfd69d1 	bl	3e57e8 <_ZN16SceneNodeManager11getInstanceEv>
  48b0a0:	e1a05000 	mov	r5, r0
  48b0a4:	e1a00004 	mov	r0, r4
  48b0a8:	ebfd024b 	bl	3cb9dc <_ZNK11LevelObject13getNodePoolIDEv>
  48b0ac:	e1a02004 	mov	r2, r4
  48b0b0:	e3a03000 	mov	r3, #0	; 0x0
  48b0b4:	e1a01000 	mov	r1, r0
  48b0b8:	e1a00005 	mov	r0, r5
  48b0bc:	e8bd4070 	pop	{r4, r5, r6, lr}
  48b0c0:	eafd6c8d 	b	3e62fc <_ZN16SceneNodeManager6manageEiP11LevelObjecti>
