/* _ZN13LightZoneInfoD1Ev
 * LightZoneInfo::~LightZoneInfo()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15775
 * Address: 0x005112a8  Size: 0xf8
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:LightZoneInfo
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 15775
 * Status: analysis listing
 */

005112a8 <_ZN13LightZoneInfoD1Ev>:
  5112a8:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  5112ac:	e5904018 	ldr	r4, [r0, #24]
  5112b0:	e590501c 	ldr	r5, [r0, #28]
  5112b4:	e1a08000 	mov	r8, r0
  5112b8:	e1540005 	cmp	r4, r5
  5112bc:	0a000006 	beq	5112dc <_ZN13LightZoneInfoD1Ev+0x34>
  5112c0:	e5943010 	ldr	r3, [r4, #16]
  5112c4:	e28440d8 	add	r4, r4, #216	; 0xd8
  5112c8:	e2530000 	subs	r0, r3, #0	; 0x0
  5112cc:	0a000000 	beq	5112d4 <_ZN13LightZoneInfoD1Ev+0x2c>
  5112d0:	ebf9ece3 	bl	38c664 <_ZdlPv>
  5112d4:	e1550004 	cmp	r5, r4
  5112d8:	1afffff8 	bne	5112c0 <_ZN13LightZoneInfoD1Ev+0x18>
  5112dc:	e5980018 	ldr	r0, [r8, #24]
  5112e0:	e3500000 	cmp	r0, #0	; 0x0
  5112e4:	0a000000 	beq	5112ec <_ZN13LightZoneInfoD1Ev+0x44>
  5112e8:	ebf9ecdd 	bl	38c664 <_ZdlPv>
  5112ec:	e598400c 	ldr	r4, [r8, #12]
  5112f0:	e5986010 	ldr	r6, [r8, #16]
  5112f4:	e1540006 	cmp	r4, r6
  5112f8:	0a000011 	beq	511344 <_ZN13LightZoneInfoD1Ev+0x9c>
  5112fc:	e59f3094 	ldr	r3, [pc, #148]	; 511398 <_ZN13LightZoneInfoD1Ev+0xf0>
  511300:	e79f7003 	ldr	r7, [pc, r3]
  511304:	e4945004 	ldr	r5, [r4], #4
  511308:	e245500c 	sub	r5, r5, #12	; 0xc
  51130c:	e1550007 	cmp	r5, r7
  511310:	1a00000e 	bne	511350 <_ZN13LightZoneInfoD1Ev+0xa8>
  511314:	e1560004 	cmp	r6, r4
  511318:	1afffff9 	bne	511304 <_ZN13LightZoneInfoD1Ev+0x5c>
  51131c:	e598000c 	ldr	r0, [r8, #12]
  511320:	e3500000 	cmp	r0, #0	; 0x0
  511324:	0a000000 	beq	51132c <_ZN13LightZoneInfoD1Ev+0x84>
  511328:	ebf9eccd 	bl	38c664 <_ZdlPv>
  51132c:	e5984004 	ldr	r4, [r8, #4]
  511330:	e244400c 	sub	r4, r4, #12	; 0xc
  511334:	e1540007 	cmp	r4, r7
  511338:	1a00000d 	bne	511374 <_ZN13LightZoneInfoD1Ev+0xcc>
  51133c:	e1a00008 	mov	r0, r8
  511340:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  511344:	e59f3050 	ldr	r3, [pc, #80]	; 51139c <_ZN13LightZoneInfoD1Ev+0xf4>
  511348:	e79f7003 	ldr	r7, [pc, r3]
  51134c:	eafffff2 	b	51131c <_ZN13LightZoneInfoD1Ev+0x74>
  511350:	e3e01000 	mvn	r1, #0	; 0x0
  511354:	e2850008 	add	r0, r5, #8	; 0x8
  511358:	eb1dcae0 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  51135c:	e3500000 	cmp	r0, #0	; 0x0
  511360:	caffffeb 	bgt	511314 <_ZN13LightZoneInfoD1Ev+0x6c>
  511364:	e1a00005 	mov	r0, r5
  511368:	e3a01000 	mov	r1, #0	; 0x0
  51136c:	ebf9ec03 	bl	38c380 <_Z10CustomFreePvi>
  511370:	eaffffe7 	b	511314 <_ZN13LightZoneInfoD1Ev+0x6c>
  511374:	e2840008 	add	r0, r4, #8	; 0x8
  511378:	e3e01000 	mvn	r1, #0	; 0x0
  51137c:	eb1dcad7 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  511380:	e3500000 	cmp	r0, #0	; 0x0
  511384:	caffffec 	bgt	51133c <_ZN13LightZoneInfoD1Ev+0x94>
  511388:	e1a00004 	mov	r0, r4
  51138c:	e3a01000 	mov	r1, #0	; 0x0
  511390:	ebf9ebfa 	bl	38c380 <_Z10CustomFreePvi>
  511394:	eaffffe8 	b	51133c <_ZN13LightZoneInfoD1Ev+0x94>
  511398:	0097835c 	.word	0x0097835c
  51139c:	00978314 	.word	0x00978314
