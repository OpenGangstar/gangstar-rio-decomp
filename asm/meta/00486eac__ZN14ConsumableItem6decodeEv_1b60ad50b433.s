/* _ZN14ConsumableItem6decodeEv
 * ConsumableItem::decode()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34524
 * Address: 0x00486eac  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ConsumableItem
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34524
 * Status: analysis listing
 */

00486eac <_ZN14ConsumableItem6decodeEv>:
  486eac:	e92d4010 	push	{r4, lr}
  486eb0:	e1a04000 	mov	r4, r0
  486eb4:	e5900008 	ldr	r0, [r0, #8]
  486eb8:	e5941004 	ldr	r1, [r4, #4]
  486ebc:	ebfbe99b 	bl	381530 <__aeabi_idiv>
  486ec0:	e5943010 	ldr	r3, [r4, #16]
  486ec4:	e1530000 	cmp	r3, r0
  486ec8:	15840010 	strne	r0, [r4, #16]
  486ecc:	e8bd8010 	pop	{r4, pc}
