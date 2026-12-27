/* _ZN10DataStream16ReadUnsignedByteEv
 * DataStream::ReadUnsignedByte()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6345
 * Address: 0x00535378  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:DataStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 6345
 * Status: analysis listing
 */

00535378 <_ZN10DataStream16ReadUnsignedByteEv>:
  535378:	e92d4010 	push	{r4, lr}
  53537c:	e5900008 	ldr	r0, [r0, #8]
  535380:	eb000412 	bl	5363d0 <_ZN6Stream4ReadEv>
  535384:	e6ef0070 	uxtb	r0, r0
  535388:	e8bd8010 	pop	{r4, pc}
