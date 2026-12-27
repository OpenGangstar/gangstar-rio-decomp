/* _ZN11CByteStream4ReadERt
 * CByteStream::Read(unsigned short&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2326
 * Address: 0x0053321c  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:CByteStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 2326
 * Status: analysis listing
 */

0053321c <_ZN11CByteStream4ReadERt>:
  53321c:	e590200c 	ldr	r2, [r0, #12]
  533220:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  533224:	e5904000 	ldr	r4, [r0]
  533228:	e2823001 	add	r3, r2, #1	; 0x1
  53322c:	e283c001 	add	ip, r3, #1	; 0x1
  533230:	e19420d2 	ldrsb	r2, [r4, r2]
  533234:	e1a02402 	lsl	r2, r2, #8
  533238:	e1c120b0 	strh	r2, [r1]
  53323c:	e5904000 	ldr	r4, [r0]
  533240:	e580300c 	str	r3, [r0, #12]
  533244:	e1d120b0 	ldrh	r2, [r1]
  533248:	e7d43003 	ldrb	r3, [r4, r3]
  53324c:	e1833002 	orr	r3, r3, r2
  533250:	e1c130b0 	strh	r3, [r1]
  533254:	e580c00c 	str	ip, [r0, #12]
  533258:	e8bd0010 	pop	{r4}
  53325c:	e12fff1e 	bx	lr
