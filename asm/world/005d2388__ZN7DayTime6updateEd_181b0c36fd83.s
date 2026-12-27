/* _ZN7DayTime6updateEd
 * DayTime::update(double)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8550
 * Address: 0x005d2388  Size: 0xec
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:DayTime; source candidate from embedded path
 * Source file candidate: DayTime.cpp
 * Section: .text
 * Alias symbol indices: 8550
 * Status: analysis listing
 */

005d2388 <_ZN7DayTime6updateEd>:
  5d2388:	ed9f7b36 	vldr	d7, [pc, #216]	; 5d2468 <_ZN7DayTime6updateEd+0xe0>
  5d238c:	e92d4010 	push	{r4, lr}
  5d2390:	ed2d8b02 	vstmdb	sp!, {d8}
  5d2394:	ec432b18 	vmov	d8, r2, r3
  5d2398:	e1a04000 	mov	r4, r0
  5d239c:	eeb48b47 	fcmpd	d8, d7
  5d23a0:	eef1fa10 	fmstat
  5d23a4:	ceb08b47 	fcpydgt	d8, d7
  5d23a8:	ebffff1f 	bl	5d202c <_ZN7DayTime10adjustTimeEv>
  5d23ac:	ec510b18 	vmov	r0, r1, d8
  5d23b0:	ebf6ca9a 	bl	384e20 <__aeabi_d2lz>
  5d23b4:	e5d43034 	ldrb	r3, [r4, #52]
  5d23b8:	e3530000 	cmp	r3, #0	; 0x0
  5d23bc:	e1c402f8 	strd	r0, [r4, #40]
  5d23c0:	1a00000a 	bne	5d23f0 <_ZN7DayTime6updateEd+0x68>
  5d23c4:	e5d41041 	ldrb	r1, [r4, #65]
  5d23c8:	e1c421d0 	ldrd	r2, [r4, #16]
  5d23cc:	e3510000 	cmp	r1, #0	; 0x0
  5d23d0:	e1c421f8 	strd	r2, [r4, #24]
  5d23d4:	0a000009 	beq	5d2400 <_ZN7DayTime6updateEd+0x78>
  5d23d8:	ed947a11 	flds	s14, [r4, #68]
  5d23dc:	eddf7a23 	flds	s15, [pc, #140]
  5d23e0:	ee275a27 	fmuls	s10, s14, s15
  5d23e4:	ee150a10 	fmrs	r0, s10
  5d23e8:	ebf6ca7c 	bl	384de0 <__aeabi_f2lz>
  5d23ec:	e1c401f0 	strd	r0, [r4, #16]
  5d23f0:	e1a00004 	mov	r0, r4
  5d23f4:	ecbd8b02 	vldmia	sp!, {d8}
  5d23f8:	e8bd4010 	pop	{r4, lr}
  5d23fc:	ea000587 	b	5d3a20 <_ZN7DayTime10UpdateInfoEv>
  5d2400:	ebfcfa46 	bl	510d20 <_ZN13LightsManager11GetInstanceEv>
  5d2404:	e5d0300c 	ldrb	r3, [r0, #12]
  5d2408:	e3530000 	cmp	r3, #0	; 0x0
  5d240c:	1a00000c 	bne	5d2444 <_ZN7DayTime6updateEd+0xbc>
  5d2410:	eeb36b04 	fconstd	d6, #52
  5d2414:	ed947a0c 	flds	s14, [r4, #48]
  5d2418:	ee286b06 	fmuld	d6, d8, d6
  5d241c:	eeb77ac7 	fcvtds	d7, s14
  5d2420:	ee265b07 	fmuld	d5, d6, d7
  5d2424:	ec510b15 	vmov	r0, r1, d5
  5d2428:	ebf6ca7c 	bl	384e20 <__aeabi_d2lz>
  5d242c:	e1c421d0 	ldrd	r2, [r4, #16]
  5d2430:	e0922000 	adds	r2, r2, r0
  5d2434:	e1c402f0 	strd	r0, [r4, #32]
  5d2438:	e0a33001 	adc	r3, r3, r1
  5d243c:	e1c421f0 	strd	r2, [r4, #16]
  5d2440:	eaffffea 	b	5d23f0 <_ZN7DayTime6updateEd+0x68>
  5d2444:	ebfcfa35 	bl	510d20 <_ZN13LightsManager11GetInstanceEv>
  5d2448:	eddf7a08 	flds	s15, [pc, #32]
  5d244c:	ed907a04 	flds	s14, [r0, #16]
  5d2450:	ee675a27 	fmuls	s11, s14, s15
  5d2454:	ee150a90 	fmrs	r0, s11
  5d2458:	ebf6ca60 	bl	384de0 <__aeabi_f2lz>
  5d245c:	e1c401f0 	strd	r0, [r4, #16]
  5d2460:	eaffffe2 	b	5d23f0 <_ZN7DayTime6updateEd+0x68>
  5d2464:	e320f000 	nop	{0}
  5d2468:	00000000 	.word	0x00000000
  5d246c:	40590000 	.word	0x40590000
  5d2470:	4a5bba00 	.word	0x4a5bba00
