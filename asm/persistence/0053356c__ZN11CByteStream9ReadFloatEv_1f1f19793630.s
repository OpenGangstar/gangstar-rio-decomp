/* _ZN11CByteStream9ReadFloatEv
 * CByteStream::ReadFloat()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3439
 * Address: 0x0053356c  Size: 0x70
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:CByteStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 3439
 * Status: analysis listing
 */

0053356c <_ZN11CByteStream9ReadFloatEv>:
  53356c:	e92d0030 	push	{r4, r5}
  533570:	e590200c 	ldr	r2, [r0, #12]
  533574:	e5903000 	ldr	r3, [r0]
  533578:	e24dd008 	sub	sp, sp, #8	; 0x8
  53357c:	e282c001 	add	ip, r2, #1	; 0x1
  533580:	e28c1001 	add	r1, ip, #1	; 0x1
  533584:	e19340d2 	ldrsb	r4, [r3, r2]
  533588:	e2812001 	add	r2, r1, #1	; 0x1
  53358c:	e580c00c 	str	ip, [r0, #12]
  533590:	e2825001 	add	r5, r2, #1	; 0x1
  533594:	e1a04c04 	lsl	r4, r4, #24
  533598:	e58d4004 	str	r4, [sp, #4]
  53359c:	e7d3c00c 	ldrb	ip, [r3, ip]
  5335a0:	e580100c 	str	r1, [r0, #12]
  5335a4:	e184c80c 	orr	ip, r4, ip, lsl #16
  5335a8:	e58dc004 	str	ip, [sp, #4]
  5335ac:	e7d31001 	ldrb	r1, [r3, r1]
  5335b0:	e580200c 	str	r2, [r0, #12]
  5335b4:	e18c1401 	orr	r1, ip, r1, lsl #8
  5335b8:	e58d1004 	str	r1, [sp, #4]
  5335bc:	e7d33002 	ldrb	r3, [r3, r2]
  5335c0:	e580500c 	str	r5, [r0, #12]
  5335c4:	e1831001 	orr	r1, r3, r1
  5335c8:	e58d1004 	str	r1, [sp, #4]
  5335cc:	e59d0004 	ldr	r0, [sp, #4]
  5335d0:	e28dd008 	add	sp, sp, #8	; 0x8
  5335d4:	e8bd0030 	pop	{r4, r5}
  5335d8:	e12fff1e 	bx	lr
