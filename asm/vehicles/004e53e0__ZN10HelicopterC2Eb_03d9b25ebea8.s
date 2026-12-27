/* _ZN10HelicopterC2Eb
 * Helicopter::Helicopter(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27184
 * Address: 0x004e53e0  Size: 0x31c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Helicopter; source candidate from embedded path
 * Source file candidate: Helicopter.cpp
 * Section: .text
 * Alias symbol indices: 27184
 * Status: analysis listing
 */

004e53e0 <_ZN10HelicopterC2Eb>:
  4e53e0:	e92d4370 	push	{r4, r5, r6, r8, r9, lr}
  4e53e4:	ed2d8b02 	vstmdb	sp!, {d8}
  4e53e8:	e59f62f8 	ldr	r6, [pc, #760]	; 4e56e8 <_ZN10HelicopterC2Eb+0x308>
  4e53ec:	ed9f8abb 	flds	s16, [pc, #748]
  4e53f0:	e1a04000 	mov	r4, r0
  4e53f4:	eb04d274 	bl	619dcc <_ZN7VehicleC2Eb>
  4e53f8:	e59f32ec 	ldr	r3, [pc, #748]	; 4e56ec <_ZN10HelicopterC2Eb+0x30c>
  4e53fc:	e08f6006 	add	r6, pc, r6
  4e5400:	e59f12e8 	ldr	r1, [pc, #744]	; 4e56f0 <_ZN10HelicopterC2Eb+0x310>
  4e5404:	e3e08000 	mvn	r8, #0	; 0x0
  4e5408:	e3e09000 	mvn	r9, #0	; 0x0
  4e540c:	e59fc2e0 	ldr	ip, [pc, #736]	; 4e56f4 <_ZN10HelicopterC2Eb+0x314>
  4e5410:	e7963003 	ldr	r3, [r6, r3]
  4e5414:	e3a05000 	mov	r5, #0	; 0x0
  4e5418:	e7961001 	ldr	r1, [r6, r1]
  4e541c:	ee18ea10 	fmrs	lr, s16
  4e5420:	e2832f79 	add	r2, r3, #484	; 0x1e4
  4e5424:	e5842004 	str	r2, [r4, #4]
  4e5428:	ee182a10 	fmrs	r2, s16
  4e542c:	e584281c 	str	r2, [r4, #2076]
  4e5430:	e5842820 	str	r2, [r4, #2080]
  4e5434:	e3002898 	movw	r2, #2200	; 0x898
  4e5438:	e2811008 	add	r1, r1, #8	; 0x8
  4e543c:	e5841840 	str	r1, [r4, #2112]
  4e5440:	e5841868 	str	r1, [r4, #2152]
  4e5444:	e2833008 	add	r3, r3, #8	; 0x8
  4e5448:	e18480f2 	strd	r8, [r4, r2]
  4e544c:	e3002848 	movw	r2, #2120	; 0x848
  4e5450:	eddf7aa3 	flds	s15, [pc, #652]
  4e5454:	e3a00d05 	mov	r0, #320	; 0x140
  4e5458:	e18480f2 	strd	r8, [r4, r2]
  4e545c:	e3a02052 	mov	r2, #82	; 0x52
  4e5460:	e5843000 	str	r3, [r4]
  4e5464:	e3a03e87 	mov	r3, #2160	; 0x870
  4e5468:	e18480f3 	strd	r8, [r4, r3]
  4e546c:	e3a03002 	mov	r3, #2	; 0x2
  4e5470:	e584e82c 	str	lr, [r4, #2092]
  4e5474:	e584e830 	str	lr, [r4, #2096]
  4e5478:	e584e834 	str	lr, [r4, #2100]
  4e547c:	e584e83c 	str	lr, [r4, #2108]
  4e5480:	e5845824 	str	r5, [r4, #2084]
  4e5484:	e5845828 	str	r5, [r4, #2088]
  4e5488:	e5845838 	str	r5, [r4, #2104]
  4e548c:	e5845850 	str	r5, [r4, #2128]
  4e5490:	e5845854 	str	r5, [r4, #2132]
  4e5494:	e5845858 	str	r5, [r4, #2136]
  4e5498:	e584585c 	str	r5, [r4, #2140]
  4e549c:	e5845860 	str	r5, [r4, #2144]
  4e54a0:	e5845878 	str	r5, [r4, #2168]
  4e54a4:	e584587c 	str	r5, [r4, #2172]
  4e54a8:	e5845880 	str	r5, [r4, #2176]
  4e54ac:	e5845884 	str	r5, [r4, #2180]
  4e54b0:	e5845888 	str	r5, [r4, #2184]
  4e54b4:	e58458a0 	str	r5, [r4, #2208]
  4e54b8:	e58458a4 	str	r5, [r4, #2212]
  4e54bc:	e58458a8 	str	r5, [r4, #2216]
  4e54c0:	e58458ac 	str	r5, [r4, #2220]
  4e54c4:	e58458b0 	str	r5, [r4, #2224]
  4e54c8:	e5841890 	str	r1, [r4, #2192]
  4e54cc:	ee171a90 	fmrs	r1, s15
  4e54d0:	e796c00c 	ldr	ip, [r6, ip]
  4e54d4:	e58418b8 	str	r1, [r4, #2232]
  4e54d8:	e3a01004 	mov	r1, #4	; 0x4
  4e54dc:	e58412dc 	str	r1, [r4, #732]
  4e54e0:	e28cc00c 	add	ip, ip, #12	; 0xc
  4e54e4:	e59f120c 	ldr	r1, [pc, #524]	; 4e56f8 <_ZN10HelicopterC2Eb+0x318>
  4e54e8:	e584c8c4 	str	ip, [r4, #2244]
  4e54ec:	e08f1001 	add	r1, pc, r1
  4e54f0:	e584c8c0 	str	ip, [r4, #2240]
  4e54f4:	e584e8cc 	str	lr, [r4, #2252]
  4e54f8:	e5c45324 	strb	r5, [r4, #804]
  4e54fc:	ebfa9b6a 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4e5500:	e28030f0 	add	r3, r0, #240	; 0xf0
  4e5504:	e2801050 	add	r1, r0, #80	; 0x50
  4e5508:	e28020a0 	add	r2, r0, #160	; 0xa0
  4e550c:	e5805000 	str	r5, [r0]
  4e5510:	e5805004 	str	r5, [r0, #4]
  4e5514:	ed808a03 	fsts	s16, [r0, #12]
  4e5518:	e5c05008 	strb	r5, [r0, #8]
  4e551c:	ed808a04 	fsts	s16, [r0, #16]
  4e5520:	ed808a05 	fsts	s16, [r0, #20]
  4e5524:	ed808a06 	fsts	s16, [r0, #24]
  4e5528:	ed808a07 	fsts	s16, [r0, #28]
  4e552c:	ed808a08 	fsts	s16, [r0, #32]
  4e5530:	ed808a09 	fsts	s16, [r0, #36]
  4e5534:	ed808a0a 	fsts	s16, [r0, #40]
  4e5538:	ed808a0b 	fsts	s16, [r0, #44]
  4e553c:	ed808a0c 	fsts	s16, [r0, #48]
  4e5540:	e5c05034 	strb	r5, [r0, #52]
  4e5544:	ed808a0e 	fsts	s16, [r0, #56]
  4e5548:	ed808a0f 	fsts	s16, [r0, #60]
  4e554c:	ed808a10 	fsts	s16, [r0, #64]
  4e5550:	e5805044 	str	r5, [r0, #68]
  4e5554:	ed808a13 	fsts	s16, [r0, #76]
  4e5558:	e5c05048 	strb	r5, [r0, #72]
  4e555c:	e5805050 	str	r5, [r0, #80]
  4e5560:	ed818a03 	fsts	s16, [r1, #12]
  4e5564:	e5815004 	str	r5, [r1, #4]
  4e5568:	ed818a04 	fsts	s16, [r1, #16]
  4e556c:	e5c15008 	strb	r5, [r1, #8]
  4e5570:	ed818a05 	fsts	s16, [r1, #20]
  4e5574:	ed818a06 	fsts	s16, [r1, #24]
  4e5578:	ed818a07 	fsts	s16, [r1, #28]
  4e557c:	ed818a08 	fsts	s16, [r1, #32]
  4e5580:	ed818a09 	fsts	s16, [r1, #36]
  4e5584:	ed818a0a 	fsts	s16, [r1, #40]
  4e5588:	ed818a0b 	fsts	s16, [r1, #44]
  4e558c:	ed818a0c 	fsts	s16, [r1, #48]
  4e5590:	e5c15034 	strb	r5, [r1, #52]
  4e5594:	ed818a13 	fsts	s16, [r1, #76]
  4e5598:	ed818a0e 	fsts	s16, [r1, #56]
  4e559c:	ed818a0f 	fsts	s16, [r1, #60]
  4e55a0:	ed818a10 	fsts	s16, [r1, #64]
  4e55a4:	e5815044 	str	r5, [r1, #68]
  4e55a8:	e5c15048 	strb	r5, [r1, #72]
  4e55ac:	e58050a0 	str	r5, [r0, #160]
  4e55b0:	ed828a13 	fsts	s16, [r2, #76]
  4e55b4:	e5825004 	str	r5, [r2, #4]
  4e55b8:	ed828a03 	fsts	s16, [r2, #12]
  4e55bc:	e5c25008 	strb	r5, [r2, #8]
  4e55c0:	ed828a04 	fsts	s16, [r2, #16]
  4e55c4:	ed828a05 	fsts	s16, [r2, #20]
  4e55c8:	ed828a06 	fsts	s16, [r2, #24]
  4e55cc:	ed828a07 	fsts	s16, [r2, #28]
  4e55d0:	ed828a08 	fsts	s16, [r2, #32]
  4e55d4:	ed828a09 	fsts	s16, [r2, #36]
  4e55d8:	ed828a0a 	fsts	s16, [r2, #40]
  4e55dc:	ed828a0b 	fsts	s16, [r2, #44]
  4e55e0:	ed828a0c 	fsts	s16, [r2, #48]
  4e55e4:	e5c25034 	strb	r5, [r2, #52]
  4e55e8:	ed828a0e 	fsts	s16, [r2, #56]
  4e55ec:	ed828a0f 	fsts	s16, [r2, #60]
  4e55f0:	ed828a10 	fsts	s16, [r2, #64]
  4e55f4:	e5825044 	str	r5, [r2, #68]
  4e55f8:	e5c25048 	strb	r5, [r2, #72]
  4e55fc:	e58050f0 	str	r5, [r0, #240]
  4e5600:	ed838a03 	fsts	s16, [r3, #12]
  4e5604:	e5835004 	str	r5, [r3, #4]
  4e5608:	ed838a04 	fsts	s16, [r3, #16]
  4e560c:	e5c35008 	strb	r5, [r3, #8]
  4e5610:	ed838a05 	fsts	s16, [r3, #20]
  4e5614:	ed838a06 	fsts	s16, [r3, #24]
  4e5618:	ed838a07 	fsts	s16, [r3, #28]
  4e561c:	ed838a13 	fsts	s16, [r3, #76]
  4e5620:	ed838a08 	fsts	s16, [r3, #32]
  4e5624:	ed838a09 	fsts	s16, [r3, #36]
  4e5628:	ed838a0a 	fsts	s16, [r3, #40]
  4e562c:	ed838a0b 	fsts	s16, [r3, #44]
  4e5630:	ed838a0c 	fsts	s16, [r3, #48]
  4e5634:	e5c35034 	strb	r5, [r3, #52]
  4e5638:	ed838a0e 	fsts	s16, [r3, #56]
  4e563c:	ed838a0f 	fsts	s16, [r3, #60]
  4e5640:	ed838a10 	fsts	s16, [r3, #64]
  4e5644:	e5835044 	str	r5, [r3, #68]
  4e5648:	e5c35048 	strb	r5, [r3, #72]
  4e564c:	e59432dc 	ldr	r3, [r4, #732]
  4e5650:	e58402e0 	str	r0, [r4, #736]
  4e5654:	e1530005 	cmp	r3, r5
  4e5658:	da00001d 	ble	4e56d4 <_ZN10HelicopterC2Eb+0x2f4>
  4e565c:	e1a01005 	mov	r1, r5
  4e5660:	e1a02005 	mov	r2, r5
  4e5664:	ea000000 	b	4e566c <_ZN10HelicopterC2Eb+0x28c>
  4e5668:	e59402e0 	ldr	r0, [r4, #736]
  4e566c:	e0803005 	add	r3, r0, r5
  4e5670:	e7802005 	str	r2, [r0, r5]
  4e5674:	ed838a13 	fsts	s16, [r3, #76]
  4e5678:	ed838a03 	fsts	s16, [r3, #12]
  4e567c:	e5832004 	str	r2, [r3, #4]
  4e5680:	ed838a04 	fsts	s16, [r3, #16]
  4e5684:	e5c32008 	strb	r2, [r3, #8]
  4e5688:	ed838a05 	fsts	s16, [r3, #20]
  4e568c:	ed838a06 	fsts	s16, [r3, #24]
  4e5690:	ed838a07 	fsts	s16, [r3, #28]
  4e5694:	ed838a08 	fsts	s16, [r3, #32]
  4e5698:	ed838a09 	fsts	s16, [r3, #36]
  4e569c:	ed838a0a 	fsts	s16, [r3, #40]
  4e56a0:	ed838a0b 	fsts	s16, [r3, #44]
  4e56a4:	ed838a0c 	fsts	s16, [r3, #48]
  4e56a8:	e5c32034 	strb	r2, [r3, #52]
  4e56ac:	ed838a10 	fsts	s16, [r3, #64]
  4e56b0:	ed838a0f 	fsts	s16, [r3, #60]
  4e56b4:	ed838a0e 	fsts	s16, [r3, #56]
  4e56b8:	e5832044 	str	r2, [r3, #68]
  4e56bc:	e5c32048 	strb	r2, [r3, #72]
  4e56c0:	e2811001 	add	r1, r1, #1	; 0x1
  4e56c4:	e59432dc 	ldr	r3, [r4, #732]
  4e56c8:	e2855050 	add	r5, r5, #80	; 0x50
  4e56cc:	e1530001 	cmp	r3, r1
  4e56d0:	caffffe4 	bgt	4e5668 <_ZN10HelicopterC2Eb+0x288>
  4e56d4:	e1a00004 	mov	r0, r4
  4e56d8:	ecbd8b02 	vldmia	sp!, {d8}
  4e56dc:	e8bd8370 	pop	{r4, r5, r6, r8, r9, pc}
  4e56e0:	00000000 	.word	0x00000000
  4e56e4:	3cf5c28f 	.word	0x3cf5c28f
  4e56e8:	009a00a8 	.word	0x009a00a8
  4e56ec:	00000a80 	.word	0x00000a80
  4e56f0:	00002e28 	.word	0x00002e28
  4e56f4:	000041b8 	.word	0x000041b8
  4e56f8:	0085e494 	.word	0x0085e494
