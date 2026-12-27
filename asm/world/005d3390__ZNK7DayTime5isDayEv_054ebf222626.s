/* _ZNK7DayTime5isDayEv
 * DayTime::isDay() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25142
 * Address: 0x005d3390  Size: 0x84
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:DayTime; source candidate from embedded path
 * Source file candidate: DayTime.cpp
 * Section: .text
 * Alias symbol indices: 25142
 * Status: analysis listing
 */

005d3390 <_ZNK7DayTime5isDayEv>:
  5d3390:	e3052c00 	movw	r2, #23552	; 0x5c00
  5d3394:	e3a03000 	mov	r3, #0	; 0x0
  5d3398:	e92d4070 	push	{r4, r5, r6, lr}
  5d339c:	e3402526 	movt	r2, #1318	; 0x526
  5d33a0:	e1c001d0 	ldrd	r0, [r0, #16]
  5d33a4:	ebf6bea1 	bl	382e30 <__aeabi_ldivmod>
  5d33a8:	e59f105c 	ldr	r1, [pc, #92]	; 5d340c <_ZNK7DayTime5isDayEv+0x7c>
  5d33ac:	e79f1001 	ldr	r1, [pc, r1]
  5d33b0:	e5910000 	ldr	r0, [r1]
  5d33b4:	e1a01fc0 	asr	r1, r0, #31
  5d33b8:	e1510003 	cmp	r1, r3
  5d33bc:	ca00000c 	bgt	5d33f4 <_ZNK7DayTime5isDayEv+0x64>
  5d33c0:	0a000009 	beq	5d33ec <_ZNK7DayTime5isDayEv+0x5c>
  5d33c4:	e59f1044 	ldr	r1, [pc, #68]	; 5d3410 <_ZNK7DayTime5isDayEv+0x80>
  5d33c8:	e3a00000 	mov	r0, #0	; 0x0
  5d33cc:	e79f1001 	ldr	r1, [pc, r1]
  5d33d0:	e5914000 	ldr	r4, [r1]
  5d33d4:	e1a05fc4 	asr	r5, r4, #31
  5d33d8:	e1550003 	cmp	r5, r3
  5d33dc:	da000006 	ble	5d33fc <_ZNK7DayTime5isDayEv+0x6c>
  5d33e0:	e3a00001 	mov	r0, #1	; 0x1
  5d33e4:	e6ef0070 	uxtb	r0, r0
  5d33e8:	e8bd8070 	pop	{r4, r5, r6, pc}
  5d33ec:	e1500002 	cmp	r0, r2
  5d33f0:	9afffff3 	bls	5d33c4 <_ZNK7DayTime5isDayEv+0x34>
  5d33f4:	e3a00000 	mov	r0, #0	; 0x0
  5d33f8:	e8bd8070 	pop	{r4, r5, r6, pc}
  5d33fc:	1afffff8 	bne	5d33e4 <_ZNK7DayTime5isDayEv+0x54>
  5d3400:	e1540002 	cmp	r4, r2
  5d3404:	9afffff6 	bls	5d33e4 <_ZNK7DayTime5isDayEv+0x54>
  5d3408:	eafffff4 	b	5d33e0 <_ZNK7DayTime5isDayEv+0x50>
  5d340c:	008b2ac0 	.word	0x008b2ac0
  5d3410:	008b6b3c 	.word	0x008b6b3c
