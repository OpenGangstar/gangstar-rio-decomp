/* _ZN11CByteStream4ReadERi
 * CByteStream::Read(int&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7462
 * Address: 0x00533394  Size: 0x7c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:CByteStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7462
 * Status: analysis listing
 */

00533394 <_ZN11CByteStream4ReadERi>:
  533394:	e590300c 	ldr	r3, [r0, #12]
  533398:	e92d0070 	push	{r4, r5, r6}
  53339c:	e5904000 	ldr	r4, [r0]
  5333a0:	e283c001 	add	ip, r3, #1	; 0x1
  5333a4:	e28c2001 	add	r2, ip, #1	; 0x1
  5333a8:	e19450d3 	ldrsb	r5, [r4, r3]
  5333ac:	e2823001 	add	r3, r2, #1	; 0x1
  5333b0:	e2834001 	add	r4, r3, #1	; 0x1
  5333b4:	e1a05c05 	lsl	r5, r5, #24
  5333b8:	e5815000 	str	r5, [r1]
  5333bc:	e5906000 	ldr	r6, [r0]
  5333c0:	e580c00c 	str	ip, [r0, #12]
  5333c4:	e5915000 	ldr	r5, [r1]
  5333c8:	e7d6c00c 	ldrb	ip, [r6, ip]
  5333cc:	e185c80c 	orr	ip, r5, ip, lsl #16
  5333d0:	e581c000 	str	ip, [r1]
  5333d4:	e5905000 	ldr	r5, [r0]
  5333d8:	e580200c 	str	r2, [r0, #12]
  5333dc:	e591c000 	ldr	ip, [r1]
  5333e0:	e7d52002 	ldrb	r2, [r5, r2]
  5333e4:	e18c2402 	orr	r2, ip, r2, lsl #8
  5333e8:	e5812000 	str	r2, [r1]
  5333ec:	e590c000 	ldr	ip, [r0]
  5333f0:	e580300c 	str	r3, [r0, #12]
  5333f4:	e5912000 	ldr	r2, [r1]
  5333f8:	e7dc3003 	ldrb	r3, [ip, r3]
  5333fc:	e1823003 	orr	r3, r2, r3
  533400:	e5813000 	str	r3, [r1]
  533404:	e580400c 	str	r4, [r0, #12]
  533408:	e8bd0070 	pop	{r4, r5, r6}
  53340c:	e12fff1e 	bx	lr
