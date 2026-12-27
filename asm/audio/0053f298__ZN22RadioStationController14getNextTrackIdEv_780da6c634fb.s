/* _ZN22RadioStationController14getNextTrackIdEv
 * RadioStationController::getNextTrackId()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26195
 * Address: 0x0053f298  Size: 0x134
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:RadioStationController; source candidate from embedded path
 * Source file candidate: RadioStationController.cpp
 * Section: .text
 * Alias symbol indices: 26195
 * Status: analysis listing
 */

0053f298 <_ZN22RadioStationController14getNextTrackIdEv>:
  53f298:	e92d4070 	push	{r4, r5, r6, lr}
  53f29c:	e5903044 	ldr	r3, [r0, #68]
  53f2a0:	e1a04000 	mov	r4, r0
  53f2a4:	e3530000 	cmp	r3, #0	; 0x0
  53f2a8:	0a000029 	beq	53f354 <_ZN22RadioStationController14getNextTrackIdEv+0xbc>
  53f2ac:	eb0b7134 	bl	81b784 <_ZN6glitch2os10Randomizer4randEv>
  53f2b0:	e5945044 	ldr	r5, [r4, #68]
  53f2b4:	e1a01005 	mov	r1, r5
  53f2b8:	ebf908d3 	bl	38160c <__aeabi_idivmod>
  53f2bc:	e5943040 	ldr	r3, [r4, #64]
  53f2c0:	e7932101 	ldr	r2, [r3, r1, lsl #2]
  53f2c4:	e3520002 	cmp	r2, #2	; 0x2
  53f2c8:	11a06002 	movne	r6, r2
  53f2cc:	0a000022 	beq	53f35c <_ZN22RadioStationController14getNextTrackIdEv+0xc4>
  53f2d0:	e2455001 	sub	r5, r5, #1	; 0x1
  53f2d4:	e5845044 	str	r5, [r4, #68]
  53f2d8:	e1510005 	cmp	r1, r5
  53f2dc:	aa00000d 	bge	53f318 <_ZN22RadioStationController14getNextTrackIdEv+0x80>
  53f2e0:	e2812001 	add	r2, r1, #1	; 0x1
  53f2e4:	e1a00001 	mov	r0, r1
  53f2e8:	e1a01101 	lsl	r1, r1, #2
  53f2ec:	e1a02102 	lsl	r2, r2, #2
  53f2f0:	ea000000 	b	53f2f8 <_ZN22RadioStationController14getNextTrackIdEv+0x60>
  53f2f4:	e5943040 	ldr	r3, [r4, #64]
  53f2f8:	e793c002 	ldr	ip, [r3, r2]
  53f2fc:	e2800001 	add	r0, r0, #1	; 0x1
  53f300:	e2822004 	add	r2, r2, #4	; 0x4
  53f304:	e783c001 	str	ip, [r3, r1]
  53f308:	e2811004 	add	r1, r1, #4	; 0x4
  53f30c:	e5943044 	ldr	r3, [r4, #68]
  53f310:	e1530000 	cmp	r3, r0
  53f314:	cafffff6 	bgt	53f2f4 <_ZN22RadioStationController14getNextTrackIdEv+0x5c>
  53f318:	e3560000 	cmp	r6, #0	; 0x0
  53f31c:	1a000003 	bne	53f330 <_ZN22RadioStationController14getNextTrackIdEv+0x98>
  53f320:	e1a00004 	mov	r0, r4
  53f324:	e5941048 	ldr	r1, [r4, #72]
  53f328:	e8bd4070 	pop	{r4, r5, r6, lr}
  53f32c:	eafffefc 	b	53ef24 <_ZN22RadioStationController16selectRandomSongEi>
  53f330:	e3560001 	cmp	r6, #1	; 0x1
  53f334:	0a000003 	beq	53f348 <_ZN22RadioStationController14getNextTrackIdEv+0xb0>
  53f338:	e1a00004 	mov	r0, r4
  53f33c:	e5941048 	ldr	r1, [r4, #72]
  53f340:	e8bd4070 	pop	{r4, r5, r6, lr}
  53f344:	eaffff48 	b	53f06c <_ZN22RadioStationController18selectRandomJingleEi>
  53f348:	e1a00004 	mov	r0, r4
  53f34c:	e8bd4070 	pop	{r4, r5, r6, lr}
  53f350:	eaffff9b 	b	53f1c4 <_ZN22RadioStationController14selectRandomAdEv>
  53f354:	eb00001c 	bl	53f3cc <_ZN22RadioStationController17_resetFrequenciesEv>
  53f358:	eaffffd3 	b	53f2ac <_ZN22RadioStationController14getNextTrackIdEv+0x14>
  53f35c:	e5d4004c 	ldrb	r0, [r4, #76]
  53f360:	e3500000 	cmp	r0, #0	; 0x0
  53f364:	01a06002 	moveq	r6, r2
  53f368:	03a02001 	moveq	r2, #1	; 0x1
  53f36c:	05c4204c 	strbeq	r2, [r4, #76]
  53f370:	0affffd6 	beq	53f2d0 <_ZN22RadioStationController14getNextTrackIdEv+0x38>
  53f374:	e3550001 	cmp	r5, #1	; 0x1
  53f378:	0a000008 	beq	53f3a0 <_ZN22RadioStationController14getNextTrackIdEv+0x108>
  53f37c:	e2811001 	add	r1, r1, #1	; 0x1
  53f380:	e1510005 	cmp	r1, r5
  53f384:	a3a01000 	movge	r1, #0	; 0x0
  53f388:	b1a02101 	lsllt	r2, r1, #2
  53f38c:	a1a02001 	movge	r2, r1
  53f390:	e7936002 	ldr	r6, [r3, r2]
  53f394:	e3a02000 	mov	r2, #0	; 0x0
  53f398:	e5c4204c 	strb	r2, [r4, #76]
  53f39c:	eaffffcb 	b	53f2d0 <_ZN22RadioStationController14getNextTrackIdEv+0x38>
  53f3a0:	e1a00004 	mov	r0, r4
  53f3a4:	eb000008 	bl	53f3cc <_ZN22RadioStationController17_resetFrequenciesEv>
  53f3a8:	eb0b70f5 	bl	81b784 <_ZN6glitch2os10Randomizer4randEv>
  53f3ac:	e5945044 	ldr	r5, [r4, #68]
  53f3b0:	e1a01005 	mov	r1, r5
  53f3b4:	ebf90894 	bl	38160c <__aeabi_idivmod>
  53f3b8:	e5943040 	ldr	r3, [r4, #64]
  53f3bc:	e7936101 	ldr	r6, [r3, r1, lsl #2]
  53f3c0:	e3560002 	cmp	r6, #2	; 0x2
  53f3c4:	1afffff2 	bne	53f394 <_ZN22RadioStationController14getNextTrackIdEv+0xfc>
  53f3c8:	eaffffeb 	b	53f37c <_ZN22RadioStationController14getNextTrackIdEv+0xe4>
