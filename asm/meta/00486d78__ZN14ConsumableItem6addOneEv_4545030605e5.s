/* _ZN14ConsumableItem6addOneEv
 * ConsumableItem::addOne()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27307
 * Address: 0x00486d78  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ConsumableItem
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 27307
 * Status: analysis listing
 */

00486d78 <_ZN14ConsumableItem6addOneEv>:
  486d78:	e92d4010 	push	{r4, lr}
  486d7c:	e1a04000 	mov	r4, r0
  486d80:	eb000049 	bl	486eac <_ZN14ConsumableItem6decodeEv>
  486d84:	e1a00004 	mov	r0, r4
  486d88:	e5943010 	ldr	r3, [r4, #16]
  486d8c:	e2833001 	add	r3, r3, #1	; 0x1
  486d90:	e5843010 	str	r3, [r4, #16]
  486d94:	eb000027 	bl	486e38 <_ZN14ConsumableItem6encodeEv>
  486d98:	e3a00001 	mov	r0, #1	; 0x1
  486d9c:	e8bd8010 	pop	{r4, pc}
