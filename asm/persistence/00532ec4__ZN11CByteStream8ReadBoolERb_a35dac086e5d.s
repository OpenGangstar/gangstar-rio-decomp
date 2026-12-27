/* _ZN11CByteStream8ReadBoolERb
 * CByteStream::ReadBool(bool&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15422
 * Address: 0x00532ec4  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:CByteStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 15422
 * Status: analysis listing
 */

00532ec4 <_ZN11CByteStream8ReadBoolERb>:
  532ec4:	e590300c 	ldr	r3, [r0, #12]
  532ec8:	e590c000 	ldr	ip, [r0]
  532ecc:	e2832001 	add	r2, r3, #1	; 0x1
  532ed0:	e19c30d3 	ldrsb	r3, [ip, r3]
  532ed4:	e2533000 	subs	r3, r3, #0	; 0x0
  532ed8:	13a03001 	movne	r3, #1	; 0x1
  532edc:	e5c13000 	strb	r3, [r1]
  532ee0:	e580200c 	str	r2, [r0, #12]
  532ee4:	e12fff1e 	bx	lr
