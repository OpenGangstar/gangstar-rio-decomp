/* _ZN11CByteStream7ReadIntEv
 * CByteStream::ReadInt()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34119
 * Address: 0x005332d0  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:CByteStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34119
 * Status: analysis listing
 */

005332d0 <_ZN11CByteStream7ReadIntEv>:
  5332d0:	e92d0070 	push	{r4, r5, r6}
  5332d4:	e590200c 	ldr	r2, [r0, #12]
  5332d8:	e5903000 	ldr	r3, [r0]
  5332dc:	e282c001 	add	ip, r2, #1	; 0x1
  5332e0:	e28c1001 	add	r1, ip, #1	; 0x1
  5332e4:	e19350d2 	ldrsb	r5, [r3, r2]
  5332e8:	e2812001 	add	r2, r1, #1	; 0x1
  5332ec:	e580c00c 	str	ip, [r0, #12]
  5332f0:	e2824001 	add	r4, r2, #1	; 0x1
  5332f4:	e7d3600c 	ldrb	r6, [r3, ip]
  5332f8:	e580100c 	str	r1, [r0, #12]
  5332fc:	e7d3c001 	ldrb	ip, [r3, r1]
  533300:	e1a01806 	lsl	r1, r6, #16
  533304:	e580200c 	str	r2, [r0, #12]
  533308:	e1811c05 	orr	r1, r1, r5, lsl #24
  53330c:	e7d33002 	ldrb	r3, [r3, r2]
  533310:	e181240c 	orr	r2, r1, ip, lsl #8
  533314:	e580400c 	str	r4, [r0, #12]
  533318:	e1820003 	orr	r0, r2, r3
  53331c:	e8bd0070 	pop	{r4, r5, r6}
  533320:	e12fff1e 	bx	lr
