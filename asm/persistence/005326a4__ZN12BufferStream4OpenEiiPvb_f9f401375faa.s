/* _ZN12BufferStream4OpenEiiPvb
 * BufferStream::Open(int, int, void*, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3697
 * Address: 0x005326a4  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:BufferStream; source candidate from embedded path
 * Source file candidate: BufferStream.cpp
 * Section: .text
 * Alias symbol indices: 3697
 * Status: analysis listing
 */

005326a4 <_ZN12BufferStream4OpenEiiPvb>:
  5326a4:	e92d4070 	push	{r4, r5, r6, lr}
  5326a8:	e5dd5010 	ldrb	r5, [sp, #16]
  5326ac:	e1a04000 	mov	r4, r0
  5326b0:	eb000001 	bl	5326bc <_ZN12BufferStream4OpenEiiPv>
  5326b4:	e5c4541c 	strb	r5, [r4, #1052]
  5326b8:	e8bd8070 	pop	{r4, r5, r6, pc}
