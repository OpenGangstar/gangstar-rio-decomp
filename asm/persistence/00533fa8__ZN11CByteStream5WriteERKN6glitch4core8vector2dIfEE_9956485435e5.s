/* _ZN11CByteStream5WriteERKN6glitch4core8vector2dIfEE
 * CByteStream::Write(glitch::core::vector2d<float> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11643
 * Address: 0x00533fa8  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:CByteStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 11643
 * Status: analysis listing
 */

00533fa8 <_ZN11CByteStream5WriteERKN6glitch4core8vector2dIfEE>:
  533fa8:	e92d4070 	push	{r4, r5, r6, lr}
  533fac:	e1a04001 	mov	r4, r1
  533fb0:	e5911000 	ldr	r1, [r1]
  533fb4:	e1a05000 	mov	r5, r0
  533fb8:	ebfffd4f 	bl	5334fc <_ZN11CByteStream10WriteFloatEf>
  533fbc:	e1a00005 	mov	r0, r5
  533fc0:	e5941004 	ldr	r1, [r4, #4]
  533fc4:	e8bd4070 	pop	{r4, r5, r6, lr}
  533fc8:	eafffd4b 	b	5334fc <_ZN11CByteStream10WriteFloatEf>
