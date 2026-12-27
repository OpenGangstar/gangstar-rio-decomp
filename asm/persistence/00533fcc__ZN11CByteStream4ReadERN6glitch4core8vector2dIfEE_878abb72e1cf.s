/* _ZN11CByteStream4ReadERN6glitch4core8vector2dIfEE
 * CByteStream::Read(glitch::core::vector2d<float>&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22679
 * Address: 0x00533fcc  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:CByteStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22679
 * Status: analysis listing
 */

00533fcc <_ZN11CByteStream4ReadERN6glitch4core8vector2dIfEE>:
  533fcc:	e92d4070 	push	{r4, r5, r6, lr}
  533fd0:	e1a04001 	mov	r4, r1
  533fd4:	e1a05000 	mov	r5, r0
  533fd8:	ebfffd63 	bl	53356c <_ZN11CByteStream9ReadFloatEv>
  533fdc:	e5840000 	str	r0, [r4]
  533fe0:	e1a00005 	mov	r0, r5
  533fe4:	ebfffd60 	bl	53356c <_ZN11CByteStream9ReadFloatEv>
  533fe8:	e5840004 	str	r0, [r4, #4]
  533fec:	e8bd8070 	pop	{r4, r5, r6, pc}
