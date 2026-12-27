/* _ZN11CByteStream4ReadERc
 * CByteStream::Read(char&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35577
 * Address: 0x00532fe8  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:CByteStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 35577
 * Status: analysis listing
 */

00532fe8 <_ZN11CByteStream4ReadERc>:
  532fe8:	e590300c 	ldr	r3, [r0, #12]
  532fec:	e590c000 	ldr	ip, [r0]
  532ff0:	e2832001 	add	r2, r3, #1	; 0x1
  532ff4:	e7dc3003 	ldrb	r3, [ip, r3]
  532ff8:	e5c13000 	strb	r3, [r1]
  532ffc:	e580200c 	str	r2, [r0, #12]
  533000:	e12fff1e 	bx	lr
