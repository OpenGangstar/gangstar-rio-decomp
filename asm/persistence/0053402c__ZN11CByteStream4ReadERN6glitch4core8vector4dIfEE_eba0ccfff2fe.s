/* _ZN11CByteStream4ReadERN6glitch4core8vector4dIfEE
 * CByteStream::Read(glitch::core::vector4d<float>&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16994
 * Address: 0x0053402c  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:CByteStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 16994
 * Status: analysis listing
 */

0053402c <_ZN11CByteStream4ReadERN6glitch4core8vector4dIfEE>:
  53402c:	e92d4070 	push	{r4, r5, r6, lr}
  534030:	e1a04001 	mov	r4, r1
  534034:	e1a05000 	mov	r5, r0
  534038:	ebfffd4b 	bl	53356c <_ZN11CByteStream9ReadFloatEv>
  53403c:	e5840000 	str	r0, [r4]
  534040:	e1a00005 	mov	r0, r5
  534044:	ebfffd48 	bl	53356c <_ZN11CByteStream9ReadFloatEv>
  534048:	e5840004 	str	r0, [r4, #4]
  53404c:	e1a00005 	mov	r0, r5
  534050:	ebfffd45 	bl	53356c <_ZN11CByteStream9ReadFloatEv>
  534054:	e5840008 	str	r0, [r4, #8]
  534058:	e1a00005 	mov	r0, r5
  53405c:	ebfffd42 	bl	53356c <_ZN11CByteStream9ReadFloatEv>
  534060:	e584000c 	str	r0, [r4, #12]
  534064:	e8bd8070 	pop	{r4, r5, r6, pc}
