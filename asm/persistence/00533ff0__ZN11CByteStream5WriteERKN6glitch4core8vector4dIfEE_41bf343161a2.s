/* _ZN11CByteStream5WriteERKN6glitch4core8vector4dIfEE
 * CByteStream::Write(glitch::core::vector4d<float> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34518
 * Address: 0x00533ff0  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:CByteStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34518
 * Status: analysis listing
 */

00533ff0 <_ZN11CByteStream5WriteERKN6glitch4core8vector4dIfEE>:
  533ff0:	e92d4070 	push	{r4, r5, r6, lr}
  533ff4:	e1a04001 	mov	r4, r1
  533ff8:	e1a05000 	mov	r5, r0
  533ffc:	e5911000 	ldr	r1, [r1]
  534000:	ebfffd3d 	bl	5334fc <_ZN11CByteStream10WriteFloatEf>
  534004:	e1a00005 	mov	r0, r5
  534008:	e5941004 	ldr	r1, [r4, #4]
  53400c:	ebfffd3a 	bl	5334fc <_ZN11CByteStream10WriteFloatEf>
  534010:	e1a00005 	mov	r0, r5
  534014:	e5941008 	ldr	r1, [r4, #8]
  534018:	ebfffd37 	bl	5334fc <_ZN11CByteStream10WriteFloatEf>
  53401c:	e1a00005 	mov	r0, r5
  534020:	e594100c 	ldr	r1, [r4, #12]
  534024:	e8bd4070 	pop	{r4, r5, r6, lr}
  534028:	eafffd33 	b	5334fc <_ZN11CByteStream10WriteFloatEf>
