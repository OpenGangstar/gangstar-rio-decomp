/* _ZN14ConsumableItem9getAmountEv
 * ConsumableItem::getAmount()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 319
 * Address: 0x00486de8  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ConsumableItem
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 319
 * Status: analysis listing
 */

00486de8 <_ZN14ConsumableItem9getAmountEv>:
  486de8:	e92d4010 	push	{r4, lr}
  486dec:	e1a04000 	mov	r4, r0
  486df0:	eb00002d 	bl	486eac <_ZN14ConsumableItem6decodeEv>
  486df4:	e5940010 	ldr	r0, [r4, #16]
  486df8:	e8bd8010 	pop	{r4, pc}
