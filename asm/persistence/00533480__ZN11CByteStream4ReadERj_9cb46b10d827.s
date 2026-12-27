/* _ZN11CByteStream4ReadERj
 * CByteStream::Read(unsigned int&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12072
 * Address: 0x00533480  Size: 0x7c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:CByteStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 12072
 * Status: analysis listing
 */

00533480 <_ZN11CByteStream4ReadERj>:
  533480:	e590300c 	ldr	r3, [r0, #12]
  533484:	e92d0070 	push	{r4, r5, r6}
  533488:	e5904000 	ldr	r4, [r0]
  53348c:	e283c001 	add	ip, r3, #1	; 0x1
  533490:	e28c2001 	add	r2, ip, #1	; 0x1
  533494:	e19450d3 	ldrsb	r5, [r4, r3]
  533498:	e2823001 	add	r3, r2, #1	; 0x1
  53349c:	e2834001 	add	r4, r3, #1	; 0x1
  5334a0:	e1a05c05 	lsl	r5, r5, #24
  5334a4:	e5815000 	str	r5, [r1]
  5334a8:	e5906000 	ldr	r6, [r0]
  5334ac:	e580c00c 	str	ip, [r0, #12]
  5334b0:	e5915000 	ldr	r5, [r1]
  5334b4:	e7d6c00c 	ldrb	ip, [r6, ip]
  5334b8:	e185c80c 	orr	ip, r5, ip, lsl #16
  5334bc:	e581c000 	str	ip, [r1]
  5334c0:	e5905000 	ldr	r5, [r0]
  5334c4:	e580200c 	str	r2, [r0, #12]
  5334c8:	e591c000 	ldr	ip, [r1]
  5334cc:	e7d52002 	ldrb	r2, [r5, r2]
  5334d0:	e18c2402 	orr	r2, ip, r2, lsl #8
  5334d4:	e5812000 	str	r2, [r1]
  5334d8:	e590c000 	ldr	ip, [r0]
  5334dc:	e580300c 	str	r3, [r0, #12]
  5334e0:	e5912000 	ldr	r2, [r1]
  5334e4:	e7dc3003 	ldrb	r3, [ip, r3]
  5334e8:	e1823003 	orr	r3, r2, r3
  5334ec:	e5813000 	str	r3, [r1]
  5334f0:	e580400c 	str	r4, [r0, #12]
  5334f4:	e8bd0070 	pop	{r4, r5, r6}
  5334f8:	e12fff1e 	bx	lr
