/* _ZN11CByteStream4ReadERh
 * CByteStream::Read(unsigned char&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22015
 * Address: 0x005330a0  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:CByteStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22015
 * Status: analysis listing
 */

005330a0 <_ZN11CByteStream4ReadERh>:
  5330a0:	e590300c 	ldr	r3, [r0, #12]
  5330a4:	e590c000 	ldr	ip, [r0]
  5330a8:	e2832001 	add	r2, r3, #1	; 0x1
  5330ac:	e7dc3003 	ldrb	r3, [ip, r3]
  5330b0:	e5c13000 	strb	r3, [r1]
  5330b4:	e580200c 	str	r2, [r0, #12]
  5330b8:	e12fff1e 	bx	lr
