/* _ZN11CByteStream4ReadERb
 * CByteStream::Read(bool&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12877
 * Address: 0x00532f28  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:CByteStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 12877
 * Status: analysis listing
 */

00532f28 <_ZN11CByteStream4ReadERb>:
  532f28:	e590300c 	ldr	r3, [r0, #12]
  532f2c:	e590c000 	ldr	ip, [r0]
  532f30:	e2832001 	add	r2, r3, #1	; 0x1
  532f34:	e19c30d3 	ldrsb	r3, [ip, r3]
  532f38:	e2533000 	subs	r3, r3, #0	; 0x0
  532f3c:	13a03001 	movne	r3, #1	; 0x1
  532f40:	e5c13000 	strb	r3, [r1]
  532f44:	e580200c 	str	r2, [r0, #12]
  532f48:	e12fff1e 	bx	lr
