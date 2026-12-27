/* _ZN14ConsumableItem6subOneEv
 * ConsumableItem::subOne()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2211
 * Address: 0x00486da0  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ConsumableItem
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 2211
 * Status: analysis listing
 */

00486da0 <_ZN14ConsumableItem6subOneEv>:
  486da0:	e92d4010 	push	{r4, lr}
  486da4:	e1a04000 	mov	r4, r0
  486da8:	eb00003f 	bl	486eac <_ZN14ConsumableItem6decodeEv>
  486dac:	e1a00004 	mov	r0, r4
  486db0:	e5943010 	ldr	r3, [r4, #16]
  486db4:	e2433001 	sub	r3, r3, #1	; 0x1
  486db8:	e5843010 	str	r3, [r4, #16]
  486dbc:	eb00001d 	bl	486e38 <_ZN14ConsumableItem6encodeEv>
  486dc0:	e3a00001 	mov	r0, #1	; 0x1
  486dc4:	e8bd8010 	pop	{r4, pc}
