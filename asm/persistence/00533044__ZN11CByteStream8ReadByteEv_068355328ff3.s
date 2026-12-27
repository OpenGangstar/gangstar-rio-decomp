/* _ZN11CByteStream8ReadByteEv
 * CByteStream::ReadByte()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6833
 * Address: 0x00533044  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:CByteStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 6833
 * Status: analysis listing
 */

00533044 <_ZN11CByteStream8ReadByteEv>:
  533044:	e590200c 	ldr	r2, [r0, #12]
  533048:	e1a03000 	mov	r3, r0
  53304c:	e5900000 	ldr	r0, [r0]
  533050:	e2821001 	add	r1, r2, #1	; 0x1
  533054:	e7d00002 	ldrb	r0, [r0, r2]
  533058:	e583100c 	str	r1, [r3, #12]
  53305c:	e12fff1e 	bx	lr
