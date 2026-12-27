/* _ZN8Airplane4LoadERKN7Structs8AirplaneE
 * Airplane::Load(Structs::Airplane const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18243
 * Address: 0x004d025c  Size: 0x3cc
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Airplane; source candidate from embedded path
 * Source file candidate: Airplane.cpp
 * Section: .text
 * Alias symbol indices: 18243
 * Status: analysis listing
 */

004d025c <_ZN8Airplane4LoadERKN7Structs8AirplaneE>:
  4d025c:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  4d0260:	e1a05001 	mov	r5, r1
  4d0264:	e24dd00c 	sub	sp, sp, #12	; 0xc
  4d0268:	e1a04000 	mov	r4, r0
  4d026c:	eb0535c7 	bl	61d990 <_ZN7Vehicle4LoadERKN7Structs7VehicleE>
  4d0270:	e5d53114 	ldrb	r3, [r5, #276]
  4d0274:	e59f13a0 	ldr	r1, [pc, #928]	; 4d061c <_ZN8Airplane4LoadERKN7Structs8AirplaneE+0x3c0>
  4d0278:	e3a02004 	mov	r2, #4	; 0x4
  4d027c:	e3a00d05 	mov	r0, #320	; 0x140
  4d0280:	e58422dc 	str	r2, [r4, #732]
  4d0284:	e08f1001 	add	r1, pc, r1
  4d0288:	e3a020d2 	mov	r2, #210	; 0xd2
  4d028c:	e5c43962 	strb	r3, [r4, #2402]
  4d0290:	e3a03002 	mov	r3, #2	; 0x2
  4d0294:	ebfaf004 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4d0298:	eddf7adc 	flds	s15, [pc, #880]
  4d029c:	e3a01000 	mov	r1, #0	; 0x0
  4d02a0:	e59f6378 	ldr	r6, [pc, #888]	; 4d0620 <_ZN8Airplane4LoadERKN7Structs8AirplaneE+0x3c4>
  4d02a4:	e08f6006 	add	r6, pc, r6
  4d02a8:	e28030f0 	add	r3, r0, #240	; 0xf0
  4d02ac:	e280c050 	add	ip, r0, #80	; 0x50
  4d02b0:	e28020a0 	add	r2, r0, #160	; 0xa0
  4d02b4:	edc07a03 	fsts	s15, [r0, #12]
  4d02b8:	edc07a04 	fsts	s15, [r0, #16]
  4d02bc:	edc07a05 	fsts	s15, [r0, #20]
  4d02c0:	edc07a06 	fsts	s15, [r0, #24]
  4d02c4:	edc07a07 	fsts	s15, [r0, #28]
  4d02c8:	edc07a08 	fsts	s15, [r0, #32]
  4d02cc:	edc07a09 	fsts	s15, [r0, #36]
  4d02d0:	edc07a0a 	fsts	s15, [r0, #40]
  4d02d4:	edc07a0b 	fsts	s15, [r0, #44]
  4d02d8:	edc07a0c 	fsts	s15, [r0, #48]
  4d02dc:	edc07a0e 	fsts	s15, [r0, #56]
  4d02e0:	edc07a0f 	fsts	s15, [r0, #60]
  4d02e4:	edc07a10 	fsts	s15, [r0, #64]
  4d02e8:	edc07a13 	fsts	s15, [r0, #76]
  4d02ec:	e5801000 	str	r1, [r0]
  4d02f0:	e5801004 	str	r1, [r0, #4]
  4d02f4:	e5c01008 	strb	r1, [r0, #8]
  4d02f8:	e5c01034 	strb	r1, [r0, #52]
  4d02fc:	e5801044 	str	r1, [r0, #68]
  4d0300:	e5c01048 	strb	r1, [r0, #72]
  4d0304:	e5801050 	str	r1, [r0, #80]
  4d0308:	edcc7a03 	fsts	s15, [ip, #12]
  4d030c:	e58c1004 	str	r1, [ip, #4]
  4d0310:	edcc7a04 	fsts	s15, [ip, #16]
  4d0314:	e5cc1008 	strb	r1, [ip, #8]
  4d0318:	edcc7a05 	fsts	s15, [ip, #20]
  4d031c:	edcc7a06 	fsts	s15, [ip, #24]
  4d0320:	edcc7a07 	fsts	s15, [ip, #28]
  4d0324:	edcc7a08 	fsts	s15, [ip, #32]
  4d0328:	edcc7a09 	fsts	s15, [ip, #36]
  4d032c:	edcc7a0a 	fsts	s15, [ip, #40]
  4d0330:	edcc7a0b 	fsts	s15, [ip, #44]
  4d0334:	edcc7a0c 	fsts	s15, [ip, #48]
  4d0338:	e5cc1034 	strb	r1, [ip, #52]
  4d033c:	edcc7a13 	fsts	s15, [ip, #76]
  4d0340:	edcc7a0e 	fsts	s15, [ip, #56]
  4d0344:	edcc7a0f 	fsts	s15, [ip, #60]
  4d0348:	edcc7a10 	fsts	s15, [ip, #64]
  4d034c:	e58c1044 	str	r1, [ip, #68]
  4d0350:	e5cc1048 	strb	r1, [ip, #72]
  4d0354:	e58010a0 	str	r1, [r0, #160]
  4d0358:	edc27a13 	fsts	s15, [r2, #76]
  4d035c:	e5821004 	str	r1, [r2, #4]
  4d0360:	edc27a03 	fsts	s15, [r2, #12]
  4d0364:	e5c21008 	strb	r1, [r2, #8]
  4d0368:	edc27a04 	fsts	s15, [r2, #16]
  4d036c:	edc27a05 	fsts	s15, [r2, #20]
  4d0370:	edc27a06 	fsts	s15, [r2, #24]
  4d0374:	edc27a07 	fsts	s15, [r2, #28]
  4d0378:	edc27a08 	fsts	s15, [r2, #32]
  4d037c:	edc27a09 	fsts	s15, [r2, #36]
  4d0380:	edc27a0a 	fsts	s15, [r2, #40]
  4d0384:	edc27a0b 	fsts	s15, [r2, #44]
  4d0388:	edc27a0c 	fsts	s15, [r2, #48]
  4d038c:	e5c21034 	strb	r1, [r2, #52]
  4d0390:	edc27a0e 	fsts	s15, [r2, #56]
  4d0394:	edc27a0f 	fsts	s15, [r2, #60]
  4d0398:	edc27a10 	fsts	s15, [r2, #64]
  4d039c:	e5821044 	str	r1, [r2, #68]
  4d03a0:	e5c21048 	strb	r1, [r2, #72]
  4d03a4:	e58010f0 	str	r1, [r0, #240]
  4d03a8:	edc37a03 	fsts	s15, [r3, #12]
  4d03ac:	e5831004 	str	r1, [r3, #4]
  4d03b0:	edc37a04 	fsts	s15, [r3, #16]
  4d03b4:	e5c31008 	strb	r1, [r3, #8]
  4d03b8:	edc37a05 	fsts	s15, [r3, #20]
  4d03bc:	edc37a06 	fsts	s15, [r3, #24]
  4d03c0:	edc37a07 	fsts	s15, [r3, #28]
  4d03c4:	edc37a13 	fsts	s15, [r3, #76]
  4d03c8:	edc37a08 	fsts	s15, [r3, #32]
  4d03cc:	edc37a09 	fsts	s15, [r3, #36]
  4d03d0:	edc37a0a 	fsts	s15, [r3, #40]
  4d03d4:	edc37a0b 	fsts	s15, [r3, #44]
  4d03d8:	edc37a0c 	fsts	s15, [r3, #48]
  4d03dc:	e5c31034 	strb	r1, [r3, #52]
  4d03e0:	edc37a0e 	fsts	s15, [r3, #56]
  4d03e4:	edc37a0f 	fsts	s15, [r3, #60]
  4d03e8:	edc37a10 	fsts	s15, [r3, #64]
  4d03ec:	e5831044 	str	r1, [r3, #68]
  4d03f0:	e5c31048 	strb	r1, [r3, #72]
  4d03f4:	e59432dc 	ldr	r3, [r4, #732]
  4d03f8:	e58402e0 	str	r0, [r4, #736]
  4d03fc:	e1530001 	cmp	r3, r1
  4d0400:	da00001d 	ble	4d047c <_ZN8Airplane4LoadERKN7Structs8AirplaneE+0x220>
  4d0404:	e1a0c001 	mov	ip, r1
  4d0408:	e1a02001 	mov	r2, r1
  4d040c:	ea000000 	b	4d0414 <_ZN8Airplane4LoadERKN7Structs8AirplaneE+0x1b8>
  4d0410:	e59402e0 	ldr	r0, [r4, #736]
  4d0414:	e0803001 	add	r3, r0, r1
  4d0418:	e7802001 	str	r2, [r0, r1]
  4d041c:	edc37a13 	fsts	s15, [r3, #76]
  4d0420:	edc37a03 	fsts	s15, [r3, #12]
  4d0424:	e5832004 	str	r2, [r3, #4]
  4d0428:	edc37a04 	fsts	s15, [r3, #16]
  4d042c:	e5c32008 	strb	r2, [r3, #8]
  4d0430:	edc37a05 	fsts	s15, [r3, #20]
  4d0434:	edc37a06 	fsts	s15, [r3, #24]
  4d0438:	edc37a07 	fsts	s15, [r3, #28]
  4d043c:	edc37a08 	fsts	s15, [r3, #32]
  4d0440:	edc37a09 	fsts	s15, [r3, #36]
  4d0444:	edc37a0a 	fsts	s15, [r3, #40]
  4d0448:	edc37a0b 	fsts	s15, [r3, #44]
  4d044c:	edc37a0c 	fsts	s15, [r3, #48]
  4d0450:	e5c32034 	strb	r2, [r3, #52]
  4d0454:	edc37a10 	fsts	s15, [r3, #64]
  4d0458:	edc37a0f 	fsts	s15, [r3, #60]
  4d045c:	edc37a0e 	fsts	s15, [r3, #56]
  4d0460:	e5832044 	str	r2, [r3, #68]
  4d0464:	e5c32048 	strb	r2, [r3, #72]
  4d0468:	e28cc001 	add	ip, ip, #1	; 0x1
  4d046c:	e59432dc 	ldr	r3, [r4, #732]
  4d0470:	e2811050 	add	r1, r1, #80	; 0x50
  4d0474:	e153000c 	cmp	r3, ip
  4d0478:	caffffe4 	bgt	4d0410 <_ZN8Airplane4LoadERKN7Structs8AirplaneE+0x1b4>
  4d047c:	edd56a5f 	flds	s13, [r5, #380]
  4d0480:	eef86ae6 	fsitos	s13, s13
  4d0484:	ed9f7a62 	flds	s14, [pc, #392]
  4d0488:	eddf7a62 	flds	s15, [pc, #392]
  4d048c:	e594a964 	ldr	sl, [r4, #2404]
  4d0490:	ee267a87 	fmuls	s14, s13, s14
  4d0494:	ee173a10 	fmrs	r3, s14
  4d0498:	e584382c 	str	r3, [r4, #2092]
  4d049c:	ed957a5b 	flds	s14, [r5, #364]
  4d04a0:	eeb87ac7 	fsitos	s14, s14
  4d04a4:	ee277a27 	fmuls	s14, s14, s15
  4d04a8:	ee173a10 	fmrs	r3, s14
  4d04ac:	e5843834 	str	r3, [r4, #2100]
  4d04b0:	ed957a5c 	flds	s14, [r5, #368]
  4d04b4:	eeb87ac7 	fsitos	s14, s14
  4d04b8:	ee677a27 	fmuls	s15, s14, s15
  4d04bc:	ee173a90 	fmrs	r3, s15
  4d04c0:	e5843830 	str	r3, [r4, #2096]
  4d04c4:	e5d53168 	ldrb	r3, [r5, #360]
  4d04c8:	e5c43961 	strb	r3, [r4, #2401]
  4d04cc:	e5957178 	ldr	r7, [r5, #376]
  4d04d0:	e15a0007 	cmp	sl, r7
  4d04d4:	0a00000c 	beq	4d050c <_ZN8Airplane4LoadERKN7Structs8AirplaneE+0x2b0>
  4d04d8:	e247700c 	sub	r7, r7, #12	; 0xc
  4d04dc:	e5973008 	ldr	r3, [r7, #8]
  4d04e0:	e3530000 	cmp	r3, #0	; 0x0
  4d04e4:	ba00001b 	blt	4d0558 <_ZN8Airplane4LoadERKN7Structs8AirplaneE+0x2fc>
  4d04e8:	e59f3134 	ldr	r3, [pc, #308]	; 4d0624 <_ZN8Airplane4LoadERKN7Structs8AirplaneE+0x3c8>
  4d04ec:	e7968003 	ldr	r8, [r6, r3]
  4d04f0:	e1570008 	cmp	r7, r8
  4d04f4:	1a000029 	bne	4d05a0 <_ZN8Airplane4LoadERKN7Structs8AirplaneE+0x344>
  4d04f8:	e287700c 	add	r7, r7, #12	; 0xc
  4d04fc:	e24aa00c 	sub	sl, sl, #12	; 0xc
  4d0500:	e15a0008 	cmp	sl, r8
  4d0504:	1a00002f 	bne	4d05c8 <_ZN8Airplane4LoadERKN7Structs8AirplaneE+0x36c>
  4d0508:	e5847964 	str	r7, [r4, #2404]
  4d050c:	e5955174 	ldr	r5, [r5, #372]
  4d0510:	e5947968 	ldr	r7, [r4, #2408]
  4d0514:	e1570005 	cmp	r7, r5
  4d0518:	0a00000c 	beq	4d0550 <_ZN8Airplane4LoadERKN7Structs8AirplaneE+0x2f4>
  4d051c:	e245500c 	sub	r5, r5, #12	; 0xc
  4d0520:	e5953008 	ldr	r3, [r5, #8]
  4d0524:	e3530000 	cmp	r3, #0	; 0x0
  4d0528:	ba000013 	blt	4d057c <_ZN8Airplane4LoadERKN7Structs8AirplaneE+0x320>
  4d052c:	e59f30f0 	ldr	r3, [pc, #240]	; 4d0624 <_ZN8Airplane4LoadERKN7Structs8AirplaneE+0x3c8>
  4d0530:	e7966003 	ldr	r6, [r6, r3]
  4d0534:	e1550006 	cmp	r5, r6
  4d0538:	1a00001d 	bne	4d05b4 <_ZN8Airplane4LoadERKN7Structs8AirplaneE+0x358>
  4d053c:	e285500c 	add	r5, r5, #12	; 0xc
  4d0540:	e247700c 	sub	r7, r7, #12	; 0xc
  4d0544:	e1570006 	cmp	r7, r6
  4d0548:	1a000027 	bne	4d05ec <_ZN8Airplane4LoadERKN7Structs8AirplaneE+0x390>
  4d054c:	e5845968 	str	r5, [r4, #2408]
  4d0550:	e28dd00c 	add	sp, sp, #12	; 0xc
  4d0554:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  4d0558:	e1a00007 	mov	r0, r7
  4d055c:	e28d1004 	add	r1, sp, #4	; 0x4
  4d0560:	e3a02000 	mov	r2, #0	; 0x0
  4d0564:	ebfce815 	bl	40a5c0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep8_M_cloneERKS2_j>
  4d0568:	e59f30b4 	ldr	r3, [pc, #180]	; 4d0624 <_ZN8Airplane4LoadERKN7Structs8AirplaneE+0x3c8>
  4d056c:	e594a964 	ldr	sl, [r4, #2404]
  4d0570:	e7968003 	ldr	r8, [r6, r3]
  4d0574:	e1a07000 	mov	r7, r0
  4d0578:	eaffffdf 	b	4d04fc <_ZN8Airplane4LoadERKN7Structs8AirplaneE+0x2a0>
  4d057c:	e1a00005 	mov	r0, r5
  4d0580:	e28d1004 	add	r1, sp, #4	; 0x4
  4d0584:	e3a02000 	mov	r2, #0	; 0x0
  4d0588:	ebfce80c 	bl	40a5c0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep8_M_cloneERKS2_j>
  4d058c:	e59f3090 	ldr	r3, [pc, #144]	; 4d0624 <_ZN8Airplane4LoadERKN7Structs8AirplaneE+0x3c8>
  4d0590:	e5947968 	ldr	r7, [r4, #2408]
  4d0594:	e7966003 	ldr	r6, [r6, r3]
  4d0598:	e1a05000 	mov	r5, r0
  4d059c:	eaffffe7 	b	4d0540 <_ZN8Airplane4LoadERKN7Structs8AirplaneE+0x2e4>
  4d05a0:	e2870008 	add	r0, r7, #8	; 0x8
  4d05a4:	e3a01001 	mov	r1, #1	; 0x1
  4d05a8:	eb1ece95 	bl	c84004 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bec8>
  4d05ac:	e594a964 	ldr	sl, [r4, #2404]
  4d05b0:	eaffffd0 	b	4d04f8 <_ZN8Airplane4LoadERKN7Structs8AirplaneE+0x29c>
  4d05b4:	e2850008 	add	r0, r5, #8	; 0x8
  4d05b8:	e3a01001 	mov	r1, #1	; 0x1
  4d05bc:	eb1ece90 	bl	c84004 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bec8>
  4d05c0:	e5947968 	ldr	r7, [r4, #2408]
  4d05c4:	eaffffdc 	b	4d053c <_ZN8Airplane4LoadERKN7Structs8AirplaneE+0x2e0>
  4d05c8:	e28a0008 	add	r0, sl, #8	; 0x8
  4d05cc:	e3e01000 	mvn	r1, #0	; 0x0
  4d05d0:	eb1ece42 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4d05d4:	e3500000 	cmp	r0, #0	; 0x0
  4d05d8:	caffffca 	bgt	4d0508 <_ZN8Airplane4LoadERKN7Structs8AirplaneE+0x2ac>
  4d05dc:	e1a0000a 	mov	r0, sl
  4d05e0:	e3a01000 	mov	r1, #0	; 0x0
  4d05e4:	ebfaef65 	bl	38c380 <_Z10CustomFreePvi>
  4d05e8:	eaffffc6 	b	4d0508 <_ZN8Airplane4LoadERKN7Structs8AirplaneE+0x2ac>
  4d05ec:	e2870008 	add	r0, r7, #8	; 0x8
  4d05f0:	e3e01000 	mvn	r1, #0	; 0x0
  4d05f4:	eb1ece39 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4d05f8:	e3500000 	cmp	r0, #0	; 0x0
  4d05fc:	caffffd2 	bgt	4d054c <_ZN8Airplane4LoadERKN7Structs8AirplaneE+0x2f0>
  4d0600:	e1a00007 	mov	r0, r7
  4d0604:	e3a01000 	mov	r1, #0	; 0x0
  4d0608:	ebfaef5c 	bl	38c380 <_Z10CustomFreePvi>
  4d060c:	eaffffce 	b	4d054c <_ZN8Airplane4LoadERKN7Structs8AirplaneE+0x2f0>
  4d0610:	00000000 	.word	0x00000000
  4d0614:	3e8e38e4 	.word	0x3e8e38e4
  4d0618:	3c8efa35 	.word	0x3c8efa35
  4d061c:	00873264 	.word	0x00873264
  4d0620:	009b5200 	.word	0x009b5200
  4d0624:	000041b8 	.word	0x000041b8
