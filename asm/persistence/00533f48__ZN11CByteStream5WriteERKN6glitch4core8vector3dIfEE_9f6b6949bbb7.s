/* _ZN11CByteStream5WriteERKN6glitch4core8vector3dIfEE
 * CByteStream::Write(glitch::core::vector3d<float> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6789
 * Address: 0x00533f48  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:CByteStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 6789
 * Status: analysis listing
 */

00533f48 <_ZN11CByteStream5WriteERKN6glitch4core8vector3dIfEE>:
  533f48:	e92d4070 	push	{r4, r5, r6, lr}
  533f4c:	e1a04001 	mov	r4, r1
  533f50:	e1a05000 	mov	r5, r0
  533f54:	e5911000 	ldr	r1, [r1]
  533f58:	ebfffd67 	bl	5334fc <_ZN11CByteStream10WriteFloatEf>
  533f5c:	e1a00005 	mov	r0, r5
  533f60:	e5941004 	ldr	r1, [r4, #4]
  533f64:	ebfffd64 	bl	5334fc <_ZN11CByteStream10WriteFloatEf>
  533f68:	e1a00005 	mov	r0, r5
  533f6c:	e5941008 	ldr	r1, [r4, #8]
  533f70:	e8bd4070 	pop	{r4, r5, r6, lr}
  533f74:	eafffd60 	b	5334fc <_ZN11CByteStream10WriteFloatEf>
