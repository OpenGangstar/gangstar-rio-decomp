/* _ZN14ConsumableItem7isEmptyEv
 * ConsumableItem::isEmpty()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10119
 * Address: 0x00486e1c  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ConsumableItem
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 10119
 * Status: analysis listing
 */

00486e1c <_ZN14ConsumableItem7isEmptyEv>:
  486e1c:	e92d4010 	push	{r4, lr}
  486e20:	e1a04000 	mov	r4, r0
  486e24:	eb000020 	bl	486eac <_ZN14ConsumableItem6decodeEv>
  486e28:	e5940010 	ldr	r0, [r4, #16]
  486e2c:	e2700001 	rsbs	r0, r0, #1	; 0x1
  486e30:	33a00000 	movcc	r0, #0	; 0x0
  486e34:	e8bd8010 	pop	{r4, pc}
