/* _ZN4MotoC1Eb
 * Moto::Moto(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19435
 * Address: 0x004f13b4  Size: 0x1b8
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Moto; source candidate from embedded path
 * Source file candidate: Moto.cpp
 * Section: .text
 * Alias symbol indices: 19435
 * Status: analysis listing
 */

004f13b4 <_ZN4MotoC1Eb>:
  4f13b4:	e92d4070 	push	{r4, r5, r6, lr}
  4f13b8:	ed2d8b02 	vstmdb	sp!, {d8}
  4f13bc:	e59f619c 	ldr	r6, [pc, #412]	; 4f1560 <_ZN4MotoC1Eb+0x1ac>
  4f13c0:	ed9f8a65 	flds	s16, [pc, #404]
  4f13c4:	e1a04000 	mov	r4, r0
  4f13c8:	eb04a27f 	bl	619dcc <_ZN7VehicleC2Eb>
  4f13cc:	e59f2190 	ldr	r2, [pc, #400]	; 4f1564 <_ZN4MotoC1Eb+0x1b0>
  4f13d0:	e08f6006 	add	r6, pc, r6
  4f13d4:	e59f118c 	ldr	r1, [pc, #396]	; 4f1568 <_ZN4MotoC1Eb+0x1b4>
  4f13d8:	e3a05000 	mov	r5, #0	; 0x0
  4f13dc:	e3a03002 	mov	r3, #2	; 0x2
  4f13e0:	e5c45834 	strb	r5, [r4, #2100]
  4f13e4:	e7962002 	ldr	r2, [r6, r2]
  4f13e8:	e08f1001 	add	r1, pc, r1
  4f13ec:	e58432dc 	str	r3, [r4, #732]
  4f13f0:	e2820f7a 	add	r0, r2, #488	; 0x1e8
  4f13f4:	e2822008 	add	r2, r2, #8	; 0x8
  4f13f8:	e5840004 	str	r0, [r4, #4]
  4f13fc:	ee180a10 	fmrs	r0, s16
  4f1400:	e5842000 	str	r2, [r4]
  4f1404:	e3a0203d 	mov	r2, #61	; 0x3d
  4f1408:	e584081c 	str	r0, [r4, #2076]
  4f140c:	e5840820 	str	r0, [r4, #2080]
  4f1410:	e3a000a0 	mov	r0, #160	; 0xa0
  4f1414:	ebfa6ba4 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4f1418:	e2803050 	add	r3, r0, #80	; 0x50
  4f141c:	ed808a03 	fsts	s16, [r0, #12]
  4f1420:	e5805000 	str	r5, [r0]
  4f1424:	ed808a04 	fsts	s16, [r0, #16]
  4f1428:	e5805004 	str	r5, [r0, #4]
  4f142c:	ed808a05 	fsts	s16, [r0, #20]
  4f1430:	e5c05008 	strb	r5, [r0, #8]
  4f1434:	ed808a06 	fsts	s16, [r0, #24]
  4f1438:	ed808a07 	fsts	s16, [r0, #28]
  4f143c:	ed808a08 	fsts	s16, [r0, #32]
  4f1440:	ed808a09 	fsts	s16, [r0, #36]
  4f1444:	ed808a0a 	fsts	s16, [r0, #40]
  4f1448:	ed808a0b 	fsts	s16, [r0, #44]
  4f144c:	ed808a0c 	fsts	s16, [r0, #48]
  4f1450:	e5c05034 	strb	r5, [r0, #52]
  4f1454:	ed808a0e 	fsts	s16, [r0, #56]
  4f1458:	ed808a0f 	fsts	s16, [r0, #60]
  4f145c:	ed808a10 	fsts	s16, [r0, #64]
  4f1460:	e5805044 	str	r5, [r0, #68]
  4f1464:	ed808a13 	fsts	s16, [r0, #76]
  4f1468:	e5c05048 	strb	r5, [r0, #72]
  4f146c:	e5805050 	str	r5, [r0, #80]
  4f1470:	ed838a03 	fsts	s16, [r3, #12]
  4f1474:	e5835004 	str	r5, [r3, #4]
  4f1478:	ed838a04 	fsts	s16, [r3, #16]
  4f147c:	e5c35008 	strb	r5, [r3, #8]
  4f1480:	ed838a05 	fsts	s16, [r3, #20]
  4f1484:	ed838a06 	fsts	s16, [r3, #24]
  4f1488:	ed838a07 	fsts	s16, [r3, #28]
  4f148c:	ed838a08 	fsts	s16, [r3, #32]
  4f1490:	ed838a09 	fsts	s16, [r3, #36]
  4f1494:	ed838a0a 	fsts	s16, [r3, #40]
  4f1498:	ed838a0b 	fsts	s16, [r3, #44]
  4f149c:	ed838a0c 	fsts	s16, [r3, #48]
  4f14a0:	e5c35034 	strb	r5, [r3, #52]
  4f14a4:	ed838a13 	fsts	s16, [r3, #76]
  4f14a8:	ed838a0e 	fsts	s16, [r3, #56]
  4f14ac:	ed838a0f 	fsts	s16, [r3, #60]
  4f14b0:	ed838a10 	fsts	s16, [r3, #64]
  4f14b4:	e5835044 	str	r5, [r3, #68]
  4f14b8:	e5c35048 	strb	r5, [r3, #72]
  4f14bc:	e59432dc 	ldr	r3, [r4, #732]
  4f14c0:	e58402e0 	str	r0, [r4, #736]
  4f14c4:	e1530005 	cmp	r3, r5
  4f14c8:	da00001d 	ble	4f1544 <_ZN4MotoC1Eb+0x190>
  4f14cc:	e1a01005 	mov	r1, r5
  4f14d0:	e1a02005 	mov	r2, r5
  4f14d4:	ea000000 	b	4f14dc <_ZN4MotoC1Eb+0x128>
  4f14d8:	e59402e0 	ldr	r0, [r4, #736]
  4f14dc:	e0803005 	add	r3, r0, r5
  4f14e0:	e7802005 	str	r2, [r0, r5]
  4f14e4:	ed838a13 	fsts	s16, [r3, #76]
  4f14e8:	ed838a03 	fsts	s16, [r3, #12]
  4f14ec:	e5832004 	str	r2, [r3, #4]
  4f14f0:	ed838a04 	fsts	s16, [r3, #16]
  4f14f4:	e5c32008 	strb	r2, [r3, #8]
  4f14f8:	ed838a05 	fsts	s16, [r3, #20]
  4f14fc:	ed838a06 	fsts	s16, [r3, #24]
  4f1500:	ed838a07 	fsts	s16, [r3, #28]
  4f1504:	ed838a08 	fsts	s16, [r3, #32]
  4f1508:	ed838a09 	fsts	s16, [r3, #36]
  4f150c:	ed838a0a 	fsts	s16, [r3, #40]
  4f1510:	ed838a0b 	fsts	s16, [r3, #44]
  4f1514:	ed838a0c 	fsts	s16, [r3, #48]
  4f1518:	e5c32034 	strb	r2, [r3, #52]
  4f151c:	ed838a10 	fsts	s16, [r3, #64]
  4f1520:	ed838a0f 	fsts	s16, [r3, #60]
  4f1524:	ed838a0e 	fsts	s16, [r3, #56]
  4f1528:	e5832044 	str	r2, [r3, #68]
  4f152c:	e5c32048 	strb	r2, [r3, #72]
  4f1530:	e2811001 	add	r1, r1, #1	; 0x1
  4f1534:	e59432dc 	ldr	r3, [r4, #732]
  4f1538:	e2855050 	add	r5, r5, #80	; 0x50
  4f153c:	e1530001 	cmp	r3, r1
  4f1540:	caffffe4 	bgt	4f14d8 <_ZN4MotoC1Eb+0x124>
  4f1544:	eddf7a04 	flds	s15, [pc, #16]
  4f1548:	e1a00004 	mov	r0, r4
  4f154c:	ee173a90 	fmrs	r3, s15
  4f1550:	e584383c 	str	r3, [r4, #2108]
  4f1554:	ecbd8b02 	vldmia	sp!, {d8}
  4f1558:	e8bd8070 	pop	{r4, r5, r6, pc}
  4f155c:	00000000 	.word	0x00000000
  4f1560:	009940d4 	.word	0x009940d4
  4f1564:	00003560 	.word	0x00003560
  4f1568:	008527a8 	.word	0x008527a8
