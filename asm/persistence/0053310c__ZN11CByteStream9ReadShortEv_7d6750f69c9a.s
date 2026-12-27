/* _ZN11CByteStream9ReadShortEv
 * CByteStream::ReadShort()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1449
 * Address: 0x0053310c  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:CByteStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 1449
 * Status: analysis listing
 */

0053310c <_ZN11CByteStream9ReadShortEv>:
  53310c:	e590100c 	ldr	r1, [r0, #12]
  533110:	e5902000 	ldr	r2, [r0]
  533114:	e2813001 	add	r3, r1, #1	; 0x1
  533118:	e283c001 	add	ip, r3, #1	; 0x1
  53311c:	e7d21001 	ldrb	r1, [r2, r1]
  533120:	e580300c 	str	r3, [r0, #12]
  533124:	e7d23003 	ldrb	r3, [r2, r3]
  533128:	e580c00c 	str	ip, [r0, #12]
  53312c:	e1830401 	orr	r0, r3, r1, lsl #8
  533130:	e6bf0070 	sxth	r0, r0
  533134:	e12fff1e 	bx	lr
