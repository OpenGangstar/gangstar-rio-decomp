/* _ZN14ConsumableItem9setAmountEi
 * ConsumableItem::setAmount(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14829
 * Address: 0x00486dfc  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ConsumableItem
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14829
 * Status: analysis listing
 */

00486dfc <_ZN14ConsumableItem9setAmountEi>:
  486dfc:	e92d4070 	push	{r4, r5, r6, lr}
  486e00:	e1a04000 	mov	r4, r0
  486e04:	e1a05001 	mov	r5, r1
  486e08:	eb000027 	bl	486eac <_ZN14ConsumableItem6decodeEv>
  486e0c:	e1a00004 	mov	r0, r4
  486e10:	e5845010 	str	r5, [r4, #16]
  486e14:	e8bd4070 	pop	{r4, r5, r6, lr}
  486e18:	ea000006 	b	486e38 <_ZN14ConsumableItem6encodeEv>
