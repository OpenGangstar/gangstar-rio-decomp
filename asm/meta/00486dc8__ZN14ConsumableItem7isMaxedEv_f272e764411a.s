/* _ZN14ConsumableItem7isMaxedEv
 * ConsumableItem::isMaxed()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9616
 * Address: 0x00486dc8  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ConsumableItem
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 9616
 * Status: analysis listing
 */

00486dc8 <_ZN14ConsumableItem7isMaxedEv>:
  486dc8:	e92d4010 	push	{r4, lr}
  486dcc:	e1a04000 	mov	r4, r0
  486dd0:	eb000035 	bl	486eac <_ZN14ConsumableItem6decodeEv>
  486dd4:	e5940010 	ldr	r0, [r4, #16]
  486dd8:	e3500005 	cmp	r0, #5	; 0x5
  486ddc:	13a00000 	movne	r0, #0	; 0x0
  486de0:	03a00001 	moveq	r0, #1	; 0x1
  486de4:	e8bd8010 	pop	{r4, pc}
