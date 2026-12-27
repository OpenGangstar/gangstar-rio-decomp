/* _ZNK7ASprite15GetFrameMarkersEiPi
 * ASprite::GetFrameMarkers(int, int*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23869
 * Address: 0x005eb334  Size: 0xe4
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASprite; source candidate from embedded path
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Alias symbol indices: 23869
 * Status: analysis listing
 */

005eb334 <_ZNK7ASprite15GetFrameMarkersEiPi>:
  5eb334:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  5eb338:	e1a08002 	mov	r8, r2
  5eb33c:	e1a07000 	mov	r7, r0
  5eb340:	ebffffad 	bl	5eb1fc <_ZNK7ASprite8GetFrameEi>
  5eb344:	e5d02001 	ldrb	r2, [r0, #1]
  5eb348:	e1a04000 	mov	r4, r0
  5eb34c:	e5d03000 	ldrb	r3, [r0]
  5eb350:	e1833402 	orr	r3, r3, r2, lsl #8
  5eb354:	e6bf3073 	sxth	r3, r3
  5eb358:	e3530000 	cmp	r3, #0	; 0x0
  5eb35c:	d8bd81f0 	pople	{r4, r5, r6, r7, r8, pc}
  5eb360:	e3a05000 	mov	r5, #0	; 0x0
  5eb364:	ea000005 	b	5eb380 <_ZNK7ASprite15GetFrameMarkersEiPi+0x4c>
  5eb368:	e5d42001 	ldrb	r2, [r4, #1]
  5eb36c:	e5d43000 	ldrb	r3, [r4]
  5eb370:	e1833402 	orr	r3, r3, r2, lsl #8
  5eb374:	e6bf3073 	sxth	r3, r3
  5eb378:	e1530005 	cmp	r3, r5
  5eb37c:	da000024 	ble	5eb414 <_ZNK7ASprite15GetFrameMarkersEiPi+0xe0>
  5eb380:	e5d41015 	ldrb	r1, [r4, #21]
  5eb384:	e1a00007 	mov	r0, r7
  5eb388:	e5d43014 	ldrb	r3, [r4, #20]
  5eb38c:	e1831401 	orr	r1, r3, r1, lsl #8
  5eb390:	e6b51071 	sxtah	r1, r5, r1
  5eb394:	e2855001 	add	r5, r5, #1	; 0x1
  5eb398:	ebffff9e 	bl	5eb218 <_ZNK7ASprite10GetFModuleEi>
  5eb39c:	e5d03007 	ldrb	r3, [r0, #7]
  5eb3a0:	e1a06000 	mov	r6, r0
  5eb3a4:	e3130008 	tst	r3, #8	; 0x8
  5eb3a8:	1affffee 	bne	5eb368 <_ZNK7ASprite15GetFrameMarkersEiPi+0x34>
  5eb3ac:	e5d01001 	ldrb	r1, [r0, #1]
  5eb3b0:	e1a00007 	mov	r0, r7
  5eb3b4:	e5d63000 	ldrb	r3, [r6]
  5eb3b8:	e1831401 	orr	r1, r3, r1, lsl #8
  5eb3bc:	ebffff9a 	bl	5eb22c <_ZNK7ASprite9GetModuleEi>
  5eb3c0:	e5d03000 	ldrb	r3, [r0]
  5eb3c4:	e3530005 	cmp	r3, #5	; 0x5
  5eb3c8:	1affffe6 	bne	5eb368 <_ZNK7ASprite15GetFrameMarkersEiPi+0x34>
  5eb3cc:	e5d61003 	ldrb	r1, [r6, #3]
  5eb3d0:	e1a03008 	mov	r3, r8
  5eb3d4:	e5d62002 	ldrb	r2, [r6, #2]
  5eb3d8:	e1822401 	orr	r2, r2, r1, lsl #8
  5eb3dc:	e6bf2072 	sxth	r2, r2
  5eb3e0:	e4832004 	str	r2, [r3], #4
  5eb3e4:	e5d61005 	ldrb	r1, [r6, #5]
  5eb3e8:	e5d62004 	ldrb	r2, [r6, #4]
  5eb3ec:	e1822401 	orr	r2, r2, r1, lsl #8
  5eb3f0:	e6bf2072 	sxth	r2, r2
  5eb3f4:	e5882004 	str	r2, [r8, #4]
  5eb3f8:	e5d42001 	ldrb	r2, [r4, #1]
  5eb3fc:	e2838004 	add	r8, r3, #4	; 0x4
  5eb400:	e5d43000 	ldrb	r3, [r4]
  5eb404:	e1833402 	orr	r3, r3, r2, lsl #8
  5eb408:	e6bf3073 	sxth	r3, r3
  5eb40c:	e1530005 	cmp	r3, r5
  5eb410:	caffffda 	bgt	5eb380 <_ZNK7ASprite15GetFrameMarkersEiPi+0x4c>
  5eb414:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
