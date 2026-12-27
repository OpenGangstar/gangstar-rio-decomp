/* _ZN11CByteStream4ReadERf
 * CByteStream::Read(float&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31081
 * Address: 0x0053364c  Size: 0x7c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:CByteStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31081
 * Status: analysis listing
 */

0053364c <_ZN11CByteStream4ReadERf>:
  53364c:	e590300c 	ldr	r3, [r0, #12]
  533650:	e92d0070 	push	{r4, r5, r6}
  533654:	e5904000 	ldr	r4, [r0]
  533658:	e283c001 	add	ip, r3, #1	; 0x1
  53365c:	e28c2001 	add	r2, ip, #1	; 0x1
  533660:	e19450d3 	ldrsb	r5, [r4, r3]
  533664:	e2823001 	add	r3, r2, #1	; 0x1
  533668:	e2834001 	add	r4, r3, #1	; 0x1
  53366c:	e1a05c05 	lsl	r5, r5, #24
  533670:	e5815000 	str	r5, [r1]
  533674:	e5906000 	ldr	r6, [r0]
  533678:	e580c00c 	str	ip, [r0, #12]
  53367c:	e5915000 	ldr	r5, [r1]
  533680:	e7d6c00c 	ldrb	ip, [r6, ip]
  533684:	e185c80c 	orr	ip, r5, ip, lsl #16
  533688:	e581c000 	str	ip, [r1]
  53368c:	e5905000 	ldr	r5, [r0]
  533690:	e580200c 	str	r2, [r0, #12]
  533694:	e591c000 	ldr	ip, [r1]
  533698:	e7d52002 	ldrb	r2, [r5, r2]
  53369c:	e18c2402 	orr	r2, ip, r2, lsl #8
  5336a0:	e5812000 	str	r2, [r1]
  5336a4:	e590c000 	ldr	ip, [r0]
  5336a8:	e580300c 	str	r3, [r0, #12]
  5336ac:	e5912000 	ldr	r2, [r1]
  5336b0:	e7dc3003 	ldrb	r3, [ip, r3]
  5336b4:	e1823003 	orr	r3, r2, r3
  5336b8:	e5813000 	str	r3, [r1]
  5336bc:	e580400c 	str	r4, [r0, #12]
  5336c0:	e8bd0070 	pop	{r4, r5, r6}
  5336c4:	e12fff1e 	bx	lr
