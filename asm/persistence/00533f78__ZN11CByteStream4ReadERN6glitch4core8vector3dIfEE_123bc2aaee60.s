/* _ZN11CByteStream4ReadERN6glitch4core8vector3dIfEE
 * CByteStream::Read(glitch::core::vector3d<float>&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14567
 * Address: 0x00533f78  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:CByteStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14567
 * Status: analysis listing
 */

00533f78 <_ZN11CByteStream4ReadERN6glitch4core8vector3dIfEE>:
  533f78:	e92d4070 	push	{r4, r5, r6, lr}
  533f7c:	e1a04001 	mov	r4, r1
  533f80:	e1a05000 	mov	r5, r0
  533f84:	ebfffd78 	bl	53356c <_ZN11CByteStream9ReadFloatEv>
  533f88:	e5840000 	str	r0, [r4]
  533f8c:	e1a00005 	mov	r0, r5
  533f90:	ebfffd75 	bl	53356c <_ZN11CByteStream9ReadFloatEv>
  533f94:	e5840004 	str	r0, [r4, #4]
  533f98:	e1a00005 	mov	r0, r5
  533f9c:	ebfffd72 	bl	53356c <_ZN11CByteStream9ReadFloatEv>
  533fa0:	e5840008 	str	r0, [r4, #8]
  533fa4:	e8bd8070 	pop	{r4, r5, r6, pc}
