/* _ZN9Character21collisionWithTrainCarEP8TrainCarN6glitch4core8vector3dIfEE
 * Character::collisionWithTrainCar(TrainCar*, glitch::core::vector3d<float>)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10073
 * Address: 0x00570144  Size: 0x4f8
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 10073
 * Status: analysis listing
 */

00570144 <_ZN9Character21collisionWithTrainCarEP8TrainCarN6glitch4core8vector3dIfEE>:
  570144:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  570148:	ed2d8b02 	vstmdb	sp!, {d8}
  57014c:	e5d03775 	ldrb	r3, [r0, #1909]
  570150:	e24dd054 	sub	sp, sp, #84	; 0x54
  570154:	e1a04000 	mov	r4, r0
  570158:	e3530000 	cmp	r3, #0	; 0x0
  57015c:	e1a05001 	mov	r5, r1
  570160:	e1a0a002 	mov	sl, r2
  570164:	0a00000a 	beq	570194 <_ZN9Character21collisionWithTrainCarEP8TrainCarN6glitch4core8vector3dIfEE+0x50>
  570168:	e30038b8 	movw	r3, #2232	; 0x8b8
  57016c:	e3a06000 	mov	r6, #0	; 0x0
  570170:	e3a07002 	mov	r7, #2	; 0x2
  570174:	e18000d3 	ldrd	r0, [r0, r3]
  570178:	e0002006 	and	r2, r0, r6
  57017c:	e0013007 	and	r3, r1, r7
  570180:	e3520000 	cmp	r2, #0	; 0x0
  570184:	0a000005 	beq	5701a0 <_ZN9Character21collisionWithTrainCarEP8TrainCarN6glitch4core8vector3dIfEE+0x5c>
  570188:	e5943888 	ldr	r3, [r4, #2184]
  57018c:	e3530000 	cmp	r3, #0	; 0x0
  570190:	0a000007 	beq	5701b4 <_ZN9Character21collisionWithTrainCarEP8TrainCarN6glitch4core8vector3dIfEE+0x70>
  570194:	e28dd054 	add	sp, sp, #84	; 0x54
  570198:	ecbd8b02 	vldmia	sp!, {d8}
  57019c:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5701a0:	e3530002 	cmp	r3, #2	; 0x2
  5701a4:	0afffffa 	beq	570194 <_ZN9Character21collisionWithTrainCarEP8TrainCarN6glitch4core8vector3dIfEE+0x50>
  5701a8:	e5943888 	ldr	r3, [r4, #2184]
  5701ac:	e3530000 	cmp	r3, #0	; 0x0
  5701b0:	1afffff7 	bne	570194 <_ZN9Character21collisionWithTrainCarEP8TrainCarN6glitch4core8vector3dIfEE+0x50>
  5701b4:	e594388c 	ldr	r3, [r4, #2188]
  5701b8:	e3530000 	cmp	r3, #0	; 0x0
  5701bc:	1afffff4 	bne	570194 <_ZN9Character21collisionWithTrainCarEP8TrainCarN6glitch4core8vector3dIfEE+0x50>
  5701c0:	e3a06102 	mov	r6, #-2147483648	; 0x80000000
  5701c4:	e3a07000 	mov	r7, #0	; 0x0
  5701c8:	e0002006 	and	r2, r0, r6
  5701cc:	e0013007 	and	r3, r1, r7
  5701d0:	e3520102 	cmp	r2, #-2147483648	; 0x80000000
  5701d4:	0a000115 	beq	570630 <_ZN9Character21collisionWithTrainCarEP8TrainCarN6glitch4core8vector3dIfEE+0x4ec>
  5701d8:	e3a06000 	mov	r6, #0	; 0x0
  5701dc:	e3a07001 	mov	r7, #1	; 0x1
  5701e0:	e0002006 	and	r2, r0, r6
  5701e4:	e0013007 	and	r3, r1, r7
  5701e8:	e3520000 	cmp	r2, #0	; 0x0
  5701ec:	1a000001 	bne	5701f8 <_ZN9Character21collisionWithTrainCarEP8TrainCarN6glitch4core8vector3dIfEE+0xb4>
  5701f0:	e3530001 	cmp	r3, #1	; 0x1
  5701f4:	0affffe6 	beq	570194 <_ZN9Character21collisionWithTrainCarEP8TrainCarN6glitch4core8vector3dIfEE+0x50>
  5701f8:	e5946778 	ldr	r6, [r4, #1912]
  5701fc:	e3560000 	cmp	r6, #0	; 0x0
  570200:	1affffe3 	bne	570194 <_ZN9Character21collisionWithTrainCarEP8TrainCarN6glitch4core8vector3dIfEE+0x50>
  570204:	e1a00005 	mov	r0, r5
  570208:	ebfe2748 	bl	4f9f30 <_ZN8TrainCar17getMasterTrainCarEv>
  57020c:	e2507000 	subs	r7, r0, #0	; 0x0
  570210:	0affffdf 	beq	570194 <_ZN9Character21collisionWithTrainCarEP8TrainCarN6glitch4core8vector3dIfEE+0x50>
  570214:	ebfe2f97 	bl	4fc078 <_ZN9EngineCar8isMovingEv>
  570218:	e3500000 	cmp	r0, #0	; 0x0
  57021c:	0affffdc 	beq	570194 <_ZN9Character21collisionWithTrainCarEP8TrainCarN6glitch4core8vector3dIfEE+0x50>
  570220:	edda7a01 	flds	s15, [sl, #4]
  570224:	ee677aa7 	fmuls	s15, s15, s15
  570228:	edda6a00 	flds	s13, [sl]
  57022c:	ed9a7a02 	flds	s14, [sl, #8]
  570230:	e1a00007 	mov	r0, r7
  570234:	ee467aa6 	fmacs	s15, s13, s13
  570238:	ee477a07 	fmacs	s15, s14, s14
  57023c:	ed9f7aea 	flds	s14, [pc, #936]
  570240:	eef17ae7 	fsqrts	s15, s15
  570244:	ee877a87 	fdivs	s14, s15, s14
  570248:	eddf7ae8 	flds	s15, [pc, #928]
  57024c:	ee278a27 	fmuls	s16, s14, s15
  570250:	ebfe2e73 	bl	4fbc24 <_ZNK9EngineCar17getLastKnownSpeedEv>
  570254:	eddf7ae6 	flds	s15, [pc, #920]
  570258:	ee070a10 	fmsr	s14, r0
  57025c:	ee078a27 	fmacs	s16, s14, s15
  570260:	eef37a02 	fconsts	s15, #50
  570264:	eeb48ae7 	fcmpes	s16, s15
  570268:	eef1fa10 	fmstat
  57026c:	daffffc8 	ble	570194 <_ZN9Character21collisionWithTrainCarEP8TrainCarN6glitch4core8vector3dIfEE+0x50>
  570270:	eddf7ae0 	flds	s15, [pc, #896]
  570274:	eeb48ae7 	fcmpes	s16, s15
  570278:	eef1fa10 	fmstat
  57027c:	4a00009d 	bmi	5704f8 <_ZN9Character21collisionWithTrainCarEP8TrainCarN6glitch4core8vector3dIfEE+0x3b4>
  570280:	b1a07006 	movlt	r7, r6
  570284:	aa0000ac 	bge	57053c <_ZN9Character21collisionWithTrainCarEP8TrainCarN6glitch4core8vector3dIfEE+0x3f8>
  570288:	e1a00004 	mov	r0, r4
  57028c:	ebffe57c 	bl	569884 <_ZNK9Character13isInDeepWaterEv>
  570290:	e3500000 	cmp	r0, #0	; 0x0
  570294:	0a00001a 	beq	570304 <_ZN9Character21collisionWithTrainCarEP8TrainCarN6glitch4core8vector3dIfEE+0x1c0>
  570298:	e594c000 	ldr	ip, [r4]
  57029c:	e1a01007 	mov	r1, r7
  5702a0:	e584588c 	str	r5, [r4, #2188]
  5702a4:	e3a0200a 	mov	r2, #10	; 0xa
  5702a8:	e3a03000 	mov	r3, #0	; 0x0
  5702ac:	e3e00000 	mvn	r0, #0	; 0x0
  5702b0:	e58d0000 	str	r0, [sp]
  5702b4:	e1a00004 	mov	r0, r4
  5702b8:	e1a0e00f 	mov	lr, pc
  5702bc:	e59cf0d0 	ldr	pc, [ip, #208]
  5702c0:	e1a00004 	mov	r0, r4
  5702c4:	ebffea8e 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  5702c8:	e3500000 	cmp	r0, #0	; 0x0
  5702cc:	0a000009 	beq	5702f8 <_ZN9Character21collisionWithTrainCarEP8TrainCarN6glitch4core8vector3dIfEE+0x1b4>
  5702d0:	e1a00004 	mov	r0, r4
  5702d4:	ebffe56a 	bl	569884 <_ZNK9Character13isInDeepWaterEv>
  5702d8:	e3500000 	cmp	r0, #0	; 0x0
  5702dc:	0a0000a6 	beq	57057c <_ZN9Character21collisionWithTrainCarEP8TrainCarN6glitch4core8vector3dIfEE+0x438>
  5702e0:	e1a00004 	mov	r0, r4
  5702e4:	e5943000 	ldr	r3, [r4]
  5702e8:	e3a01013 	mov	r1, #19	; 0x13
  5702ec:	e1a0e00f 	mov	lr, pc
  5702f0:	e593f0d8 	ldr	pc, [r3, #216]
  5702f4:	eaffffa6 	b	570194 <_ZN9Character21collisionWithTrainCarEP8TrainCarN6glitch4core8vector3dIfEE+0x50>
  5702f8:	e1a00004 	mov	r0, r4
  5702fc:	eb002511 	bl	579748 <_ZN9Character12stopShootingEv>
  570300:	eaffffa3 	b	570194 <_ZN9Character21collisionWithTrainCarEP8TrainCarN6glitch4core8vector3dIfEE+0x50>
  570304:	e28d0044 	add	r0, sp, #68	; 0x44
  570308:	e1a01004 	mov	r1, r4
  57030c:	e5943000 	ldr	r3, [r4]
  570310:	e1a0e00f 	mov	lr, pc
  570314:	e593f078 	ldr	pc, [r3, #120]
  570318:	e28d0038 	add	r0, sp, #56	; 0x38
  57031c:	e1a0100a 	mov	r1, sl
  570320:	ebfe8e8d 	bl	513d5c <_ZNK6glitch4core8vector3dIfEngEv>
  570324:	eddd7a0f 	flds	s15, [sp, #60]
  570328:	ed9d7a12 	flds	s14, [sp, #72]
  57032c:	ee278a27 	fmuls	s16, s14, s15
  570330:	eddd7a0e 	flds	s15, [sp, #56]
  570334:	ed9d7a11 	flds	s14, [sp, #68]
  570338:	ee078a27 	fmacs	s16, s14, s15
  57033c:	eddd7a10 	flds	s15, [sp, #64]
  570340:	ed9d7a13 	flds	s14, [sp, #76]
  570344:	ee078a27 	fmacs	s16, s14, s15
  570348:	eeb58ac0 	fcmpezs	s16
  57034c:	eef1fa10 	fmstat
  570350:	ca00008e 	bgt	570590 <_ZN9Character21collisionWithTrainCarEP8TrainCarN6glitch4core8vector3dIfEE+0x44c>
  570354:	e3a0b020 	mov	fp, #32	; 0x20
  570358:	e3a08021 	mov	r8, #33	; 0x21
  57035c:	e3a0901f 	mov	r9, #31	; 0x1f
  570360:	ed9f8aa5 	flds	s16, [pc, #660]
  570364:	e28d002c 	add	r0, sp, #44	; 0x2c
  570368:	e1a01004 	mov	r1, r4
  57036c:	e5943000 	ldr	r3, [r4]
  570370:	e1a0e00f 	mov	lr, pc
  570374:	e593f074 	ldr	pc, [r3, #116]
  570378:	e28d0020 	add	r0, sp, #32	; 0x20
  57037c:	e1a0100a 	mov	r1, sl
  570380:	ebfe8e75 	bl	513d5c <_ZNK6glitch4core8vector3dIfEngEv>
  570384:	ed9d7a0c 	flds	s14, [sp, #48]
  570388:	eddd7a09 	flds	s15, [sp, #36]
  57038c:	ee677a27 	fmuls	s15, s14, s15
  570390:	eddd6a0b 	flds	s13, [sp, #44]
  570394:	ed9d7a08 	flds	s14, [sp, #32]
  570398:	ee467a87 	fmacs	s15, s13, s14
  57039c:	ed9d7a0a 	flds	s14, [sp, #40]
  5703a0:	eddd6a0d 	flds	s13, [sp, #52]
  5703a4:	ee467a87 	fmacs	s15, s13, s14
  5703a8:	eeb48ae7 	fcmpes	s16, s15
  5703ac:	eef1fa10 	fmstat
  5703b0:	5a000007 	bpl	5703d4 <_ZN9Character21collisionWithTrainCarEP8TrainCarN6glitch4core8vector3dIfEE+0x290>
  5703b4:	eeb08a67 	fcpys	s16, s15
  5703b8:	e3a0b023 	mov	fp, #35	; 0x23
  5703bc:	e3a08024 	mov	r8, #36	; 0x24
  5703c0:	e3a09022 	mov	r9, #34	; 0x22
  5703c4:	e3560000 	cmp	r6, #0	; 0x0
  5703c8:	13a03008 	movne	r3, #8	; 0x8
  5703cc:	03a03007 	moveq	r3, #7	; 0x7
  5703d0:	e5843890 	str	r3, [r4, #2192]
  5703d4:	e5943000 	ldr	r3, [r4]
  5703d8:	e28d0014 	add	r0, sp, #20	; 0x14
  5703dc:	e1a01004 	mov	r1, r4
  5703e0:	e1a0e00f 	mov	lr, pc
  5703e4:	e593f078 	ldr	pc, [r3, #120]
  5703e8:	ed9d7a06 	flds	s14, [sp, #24]
  5703ec:	edda7a01 	flds	s15, [sl, #4]
  5703f0:	ee677a27 	fmuls	s15, s14, s15
  5703f4:	edda6a00 	flds	s13, [sl]
  5703f8:	ed9d6a05 	flds	s12, [sp, #20]
  5703fc:	ed9a7a02 	flds	s14, [sl, #8]
  570400:	ee467a26 	fmacs	s15, s12, s13
  570404:	eddd6a07 	flds	s13, [sp, #28]
  570408:	ee467a87 	fmacs	s15, s13, s14
  57040c:	eeb48ae7 	fcmpes	s16, s15
  570410:	eef1fa10 	fmstat
  570414:	5a000007 	bpl	570438 <_ZN9Character21collisionWithTrainCarEP8TrainCarN6glitch4core8vector3dIfEE+0x2f4>
  570418:	eeb08a67 	fcpys	s16, s15
  57041c:	e3a0b020 	mov	fp, #32	; 0x20
  570420:	e3a08021 	mov	r8, #33	; 0x21
  570424:	e3a0901f 	mov	r9, #31	; 0x1f
  570428:	e3560000 	cmp	r6, #0	; 0x0
  57042c:	13a03002 	movne	r3, #2	; 0x2
  570430:	03a03001 	moveq	r3, #1	; 0x1
  570434:	e5843890 	str	r3, [r4, #2192]
  570438:	e5943000 	ldr	r3, [r4]
  57043c:	e28d0008 	add	r0, sp, #8	; 0x8
  570440:	e1a01004 	mov	r1, r4
  570444:	e1a0e00f 	mov	lr, pc
  570448:	e593f074 	ldr	pc, [r3, #116]
  57044c:	ed9d7a03 	flds	s14, [sp, #12]
  570450:	edda7a01 	flds	s15, [sl, #4]
  570454:	ee677a27 	fmuls	s15, s14, s15
  570458:	edda6a00 	flds	s13, [sl]
  57045c:	ed9d6a02 	flds	s12, [sp, #8]
  570460:	ed9a7a02 	flds	s14, [sl, #8]
  570464:	ee467a26 	fmacs	s15, s12, s13
  570468:	eddd6a04 	flds	s13, [sp, #16]
  57046c:	ee467a87 	fmacs	s15, s13, s14
  570470:	eeb48ae7 	fcmpes	s16, s15
  570474:	eef1fa10 	fmstat
  570478:	5a000006 	bpl	570498 <_ZN9Character21collisionWithTrainCarEP8TrainCarN6glitch4core8vector3dIfEE+0x354>
  57047c:	e3a0b026 	mov	fp, #38	; 0x26
  570480:	e3a08027 	mov	r8, #39	; 0x27
  570484:	e3a09025 	mov	r9, #37	; 0x25
  570488:	e3560000 	cmp	r6, #0	; 0x0
  57048c:	13a03006 	movne	r3, #6	; 0x6
  570490:	03a03005 	moveq	r3, #5	; 0x5
  570494:	e5843890 	str	r3, [r4, #2192]
  570498:	e1a02009 	mov	r2, r9
  57049c:	e3a01046 	mov	r1, #70	; 0x46
  5704a0:	e1a00004 	mov	r0, r4
  5704a4:	eb001b40 	bl	5771ac <_ZN9Character9setActionEii>
  5704a8:	e1a00004 	mov	r0, r4
  5704ac:	e1a02008 	mov	r2, r8
  5704b0:	e3a01041 	mov	r1, #65	; 0x41
  5704b4:	eb001b3c 	bl	5771ac <_ZN9Character9setActionEii>
  5704b8:	e1a00004 	mov	r0, r4
  5704bc:	e1a0200b 	mov	r2, fp
  5704c0:	e3a01043 	mov	r1, #67	; 0x43
  5704c4:	eb001b38 	bl	5771ac <_ZN9Character9setActionEii>
  5704c8:	eeb77a08 	fconsts	s14, #120
  5704cc:	e3560000 	cmp	r6, #0	; 0x0
  5704d0:	e1a00004 	mov	r0, r4
  5704d4:	eef77a00 	fconsts	s15, #112
  5704d8:	1ef07a47 	fcpysne	s15, s14
  5704dc:	ee173a90 	fmrs	r3, s15
  5704e0:	e5843468 	str	r3, [r4, #1128]
  5704e4:	eb00345b 	bl	57d658 <_ZN9Character8fallDownEv>
  5704e8:	e3a03000 	mov	r3, #0	; 0x0
  5704ec:	e5c436ea 	strb	r3, [r4, #1770]
  5704f0:	e58439c0 	str	r3, [r4, #2496]
  5704f4:	eaffff67 	b	570298 <_ZN9Character21collisionWithTrainCarEP8TrainCarN6glitch4core8vector3dIfEE+0x154>
  5704f8:	e1a00004 	mov	r0, r4
  5704fc:	ebffe9fa 	bl	56acec <_ZNK9Character8isPlayerEv>
  570500:	e2507000 	subs	r7, r0, #0	; 0x0
  570504:	0a00002c 	beq	5705bc <_ZN9Character21collisionWithTrainCarEP8TrainCarN6glitch4core8vector3dIfEE+0x478>
  570508:	e5943000 	ldr	r3, [r4]
  57050c:	e1a00004 	mov	r0, r4
  570510:	e1a0e00f 	mov	lr, pc
  570514:	e593f090 	ldr	pc, [r3, #144]
  570518:	ee070a90 	fmsr	s15, r0
  57051c:	eeb87ae7 	fsitos	s14, s15
  570520:	eef07a08 	fconsts	s15, #8
  570524:	ee877a27 	fdivs	s14, s14, s15
  570528:	eddf7a34 	flds	s15, [pc, #208]
  57052c:	ee677a27 	fmuls	s15, s14, s15
  570530:	eefd7ae7 	ftosizs	s15, s15
  570534:	ee177a90 	fmrs	r7, s15
  570538:	eaffff52 	b	570288 <_ZN9Character21collisionWithTrainCarEP8TrainCarN6glitch4core8vector3dIfEE+0x144>
  57053c:	e1a00004 	mov	r0, r4
  570540:	ebffe9e9 	bl	56acec <_ZNK9Character8isPlayerEv>
  570544:	e3500000 	cmp	r0, #0	; 0x0
  570548:	0a00002e 	beq	570608 <_ZN9Character21collisionWithTrainCarEP8TrainCarN6glitch4core8vector3dIfEE+0x4c4>
  57054c:	e5943000 	ldr	r3, [r4]
  570550:	e1a00004 	mov	r0, r4
  570554:	e1a0e00f 	mov	lr, pc
  570558:	e593f090 	ldr	pc, [r3, #144]
  57055c:	e3a06001 	mov	r6, #1	; 0x1
  570560:	ee070a90 	fmsr	s15, r0
  570564:	eeb87ae7 	fsitos	s14, s15
  570568:	eef07a08 	fconsts	s15, #8
  57056c:	eec77a27 	fdivs	s15, s14, s15
  570570:	eefd7ae7 	ftosizs	s15, s15
  570574:	ee177a90 	fmrs	r7, s15
  570578:	eaffff42 	b	570288 <_ZN9Character21collisionWithTrainCarEP8TrainCarN6glitch4core8vector3dIfEE+0x144>
  57057c:	e59f3080 	ldr	r3, [pc, #128]	; 570604 <_ZN9Character21collisionWithTrainCarEP8TrainCarN6glitch4core8vector3dIfEE+0x4c0>
  570580:	e79f3003 	ldr	r3, [pc, r3]
  570584:	e5930000 	ldr	r0, [r3]
  570588:	eb00246e 	bl	579748 <_ZN9Character12stopShootingEv>
  57058c:	eaffff53 	b	5702e0 <_ZN9Character21collisionWithTrainCarEP8TrainCarN6glitch4core8vector3dIfEE+0x19c>
  570590:	e3560000 	cmp	r6, #0	; 0x0
  570594:	03a03003 	moveq	r3, #3	; 0x3
  570598:	13a03004 	movne	r3, #4	; 0x4
  57059c:	03a0b01c 	moveq	fp, #28	; 0x1c
  5705a0:	13a0b01b 	movne	fp, #27	; 0x1b
  5705a4:	03a0801e 	moveq	r8, #30	; 0x1e
  5705a8:	13a0801d 	movne	r8, #29	; 0x1d
  5705ac:	03a0901a 	moveq	r9, #26	; 0x1a
  5705b0:	13a09019 	movne	r9, #25	; 0x19
  5705b4:	e5843890 	str	r3, [r4, #2192]
  5705b8:	eaffff69 	b	570364 <_ZN9Character21collisionWithTrainCarEP8TrainCarN6glitch4core8vector3dIfEE+0x220>
  5705bc:	e5943000 	ldr	r3, [r4]
  5705c0:	e1a00004 	mov	r0, r4
  5705c4:	e1a0e00f 	mov	lr, pc
  5705c8:	e593f090 	ldr	pc, [r3, #144]
  5705cc:	e1a06007 	mov	r6, r7
  5705d0:	ee070a90 	fmsr	s15, r0
  5705d4:	eeb87ae7 	fsitos	s14, s15
  5705d8:	eddf7a08 	flds	s15, [pc, #32]
  5705dc:	ee677a27 	fmuls	s15, s14, s15
  5705e0:	eefd7ae7 	ftosizs	s15, s15
  5705e4:	ee177a90 	fmrs	r7, s15
  5705e8:	eaffff26 	b	570288 <_ZN9Character21collisionWithTrainCarEP8TrainCarN6glitch4core8vector3dIfEE+0x144>
  5705ec:	447a0000 	.word	0x447a0000
  5705f0:	45610000 	.word	0x45610000
  5705f4:	42c80000 	.word	0x42c80000
  5705f8:	42480000 	.word	0x42480000
  5705fc:	00000000 	.word	0x00000000
  570600:	3e999999 	.word	0x3e999999
  570604:	0091866c 	.word	0x0091866c
  570608:	e5943000 	ldr	r3, [r4]
  57060c:	e1a00004 	mov	r0, r4
  570610:	e1a0e00f 	mov	lr, pc
  570614:	e593f090 	ldr	pc, [r3, #144]
  570618:	e3a06001 	mov	r6, #1	; 0x1
  57061c:	ee070a10 	fmsr	s14, r0
  570620:	eef87ac7 	fsitos	s15, s14
  570624:	eefd7ae7 	ftosizs	s15, s15
  570628:	ee177a90 	fmrs	r7, s15
  57062c:	eaffff15 	b	570288 <_ZN9Character21collisionWithTrainCarEP8TrainCarN6glitch4core8vector3dIfEE+0x144>
  570630:	e3530000 	cmp	r3, #0	; 0x0
  570634:	0afffed6 	beq	570194 <_ZN9Character21collisionWithTrainCarEP8TrainCarN6glitch4core8vector3dIfEE+0x50>
  570638:	eafffee6 	b	5701d8 <_ZN9Character21collisionWithTrainCarEP8TrainCarN6glitch4core8vector3dIfEE+0x94>
