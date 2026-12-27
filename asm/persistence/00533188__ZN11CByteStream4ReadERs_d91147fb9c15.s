/* _ZN11CByteStream4ReadERs
 * CByteStream::Read(short&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34181
 * Address: 0x00533188  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:CByteStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34181
 * Status: analysis listing
 */

00533188 <_ZN11CByteStream4ReadERs>:
  533188:	e590200c 	ldr	r2, [r0, #12]
  53318c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  533190:	e5904000 	ldr	r4, [r0]
  533194:	e2823001 	add	r3, r2, #1	; 0x1
  533198:	e283c001 	add	ip, r3, #1	; 0x1
  53319c:	e19420d2 	ldrsb	r2, [r4, r2]
  5331a0:	e1a02402 	lsl	r2, r2, #8
  5331a4:	e1c120b0 	strh	r2, [r1]
  5331a8:	e5904000 	ldr	r4, [r0]
  5331ac:	e580300c 	str	r3, [r0, #12]
  5331b0:	e1d120b0 	ldrh	r2, [r1]
  5331b4:	e7d43003 	ldrb	r3, [r4, r3]
  5331b8:	e1833002 	orr	r3, r3, r2
  5331bc:	e1c130b0 	strh	r3, [r1]
  5331c0:	e580c00c 	str	ip, [r0, #12]
  5331c4:	e8bd0010 	pop	{r4}
  5331c8:	e12fff1e 	bx	lr
