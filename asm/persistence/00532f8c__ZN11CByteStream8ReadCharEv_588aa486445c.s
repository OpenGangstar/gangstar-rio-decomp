/* _ZN11CByteStream8ReadCharEv
 * CByteStream::ReadChar()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34195
 * Address: 0x00532f8c  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:CByteStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34195
 * Status: analysis listing
 */

00532f8c <_ZN11CByteStream8ReadCharEv>:
  532f8c:	e590300c 	ldr	r3, [r0, #12]
  532f90:	e5901000 	ldr	r1, [r0]
  532f94:	e2832001 	add	r2, r3, #1	; 0x1
  532f98:	e7d13003 	ldrb	r3, [r1, r3]
  532f9c:	e580200c 	str	r2, [r0, #12]
  532fa0:	e6af0073 	sxtb	r0, r3
  532fa4:	e12fff1e 	bx	lr
