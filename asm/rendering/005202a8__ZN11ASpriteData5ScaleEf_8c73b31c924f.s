/* _ZN11ASpriteData5ScaleEf
 * ASpriteData::Scale(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14579
 * Address: 0x005202a8  Size: 0x504
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASpriteData
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14579
 * Status: analysis listing
 */

005202a8 <_ZN11ASpriteData5ScaleEf>:
  5202a8:	e5903000 	ldr	r3, [r0]
  5202ac:	ee071a90 	fmsr	s15, r1
  5202b0:	e92d07f0 	push	{r4, r5, r6, r7, r8, r9, sl}
  5202b4:	e3530000 	cmp	r3, #0	; 0x0
  5202b8:	da00002f 	ble	52037c <_ZN11ASpriteData5ScaleEf+0xd4>
  5202bc:	e3a02000 	mov	r2, #0	; 0x0
  5202c0:	e1a04002 	mov	r4, r2
  5202c4:	e590c01c 	ldr	ip, [r0, #28]
  5202c8:	e2844001 	add	r4, r4, #1	; 0x1
  5202cc:	e080c00c 	add	ip, r0, ip
  5202d0:	e08c3002 	add	r3, ip, r2
  5202d4:	e7dc1002 	ldrb	r1, [ip, r2]
  5202d8:	e5d37001 	ldrb	r7, [r3, #1]
  5202dc:	e5d36002 	ldrb	r6, [r3, #2]
  5202e0:	e5d35003 	ldrb	r5, [r3, #3]
  5202e4:	e1811407 	orr	r1, r1, r7, lsl #8
  5202e8:	e1811806 	orr	r1, r1, r6, lsl #16
  5202ec:	e1815c05 	orr	r5, r1, r5, lsl #24
  5202f0:	ee075a10 	fmsr	s14, r5
  5202f4:	eeb87a47 	fuitos	s14, s14
  5202f8:	ee277a27 	fmuls	s14, s14, s15
  5202fc:	eebc7ac7 	ftouizs	s14, s14
  520300:	ee171a10 	fmrs	r1, s14
  520304:	e7cc1002 	strb	r1, [ip, r2]
  520308:	e5d3a005 	ldrb	sl, [r3, #5]
  52030c:	e1a0cc21 	lsr	ip, r1, #24
  520310:	e5d35004 	ldrb	r5, [r3, #4]
  520314:	e7e78451 	ubfx	r8, r1, #8, #8
  520318:	e5d37006 	ldrb	r7, [r3, #6]
  52031c:	e7e71851 	ubfx	r1, r1, #16, #8
  520320:	e5d36007 	ldrb	r6, [r3, #7]
  520324:	e185540a 	orr	r5, r5, sl, lsl #8
  520328:	e5c31002 	strb	r1, [r3, #2]
  52032c:	e2822014 	add	r2, r2, #20	; 0x14
  520330:	e1855807 	orr	r5, r5, r7, lsl #16
  520334:	e5c3c003 	strb	ip, [r3, #3]
  520338:	e1856c06 	orr	r6, r5, r6, lsl #24
  52033c:	ee076a10 	fmsr	s14, r6
  520340:	eeb87a47 	fuitos	s14, s14
  520344:	e5c38001 	strb	r8, [r3, #1]
  520348:	ee277a27 	fmuls	s14, s14, s15
  52034c:	eebc7ac7 	ftouizs	s14, s14
  520350:	ee171a10 	fmrs	r1, s14
  520354:	e1a0cc21 	lsr	ip, r1, #24
  520358:	e5c31004 	strb	r1, [r3, #4]
  52035c:	e5c3c007 	strb	ip, [r3, #7]
  520360:	e7e7c451 	ubfx	ip, r1, #8, #8
  520364:	e7e71851 	ubfx	r1, r1, #16, #8
  520368:	e5c3c005 	strb	ip, [r3, #5]
  52036c:	e5c31006 	strb	r1, [r3, #6]
  520370:	e5903000 	ldr	r3, [r0]
  520374:	e1530004 	cmp	r3, r4
  520378:	caffffd1 	bgt	5202c4 <_ZN11ASpriteData5ScaleEf+0x1c>
  52037c:	e5903004 	ldr	r3, [r0, #4]
  520380:	e3530000 	cmp	r3, #0	; 0x0
  520384:	da000040 	ble	52048c <_ZN11ASpriteData5ScaleEf+0x1e4>
  520388:	e3a02000 	mov	r2, #0	; 0x0
  52038c:	e1a01002 	mov	r1, r2
  520390:	e590c020 	ldr	ip, [r0, #32]
  520394:	e2811001 	add	r1, r1, #1	; 0x1
  520398:	e080c00c 	add	ip, r0, ip
  52039c:	e08c3002 	add	r3, ip, r2
  5203a0:	e7dcc002 	ldrb	ip, [ip, r2]
  5203a4:	e282200a 	add	r2, r2, #10	; 0xa
  5203a8:	e35c0000 	cmp	ip, #0	; 0x0
  5203ac:	1a000019 	bne	520418 <_ZN11ASpriteData5ScaleEf+0x170>
  5203b0:	e5d36003 	ldrb	r6, [r3, #3]
  5203b4:	e5d35005 	ldrb	r5, [r3, #5]
  5203b8:	e5d34002 	ldrb	r4, [r3, #2]
  5203bc:	e5d3c004 	ldrb	ip, [r3, #4]
  5203c0:	e1844406 	orr	r4, r4, r6, lsl #8
  5203c4:	e18cc405 	orr	ip, ip, r5, lsl #8
  5203c8:	e6bf4074 	sxth	r4, r4
  5203cc:	ee064a90 	fmsr	s13, r4
  5203d0:	e6bfc07c 	sxth	ip, ip
  5203d4:	eef86ae6 	fsitos	s13, s13
  5203d8:	ee07ca10 	fmsr	s14, ip
  5203dc:	eeb87ac7 	fsitos	s14, s14
  5203e0:	ee666aa7 	fmuls	s13, s13, s15
  5203e4:	ee277a27 	fmuls	s14, s14, s15
  5203e8:	eefd6ae6 	ftosizs	s13, s13
  5203ec:	eebd7ac7 	ftosizs	s14, s14
  5203f0:	ee164a90 	fmrs	r4, s13
  5203f4:	e6ff4074 	uxth	r4, r4
  5203f8:	e5c34002 	strb	r4, [r3, #2]
  5203fc:	e1a04424 	lsr	r4, r4, #8
  520400:	e5c34003 	strb	r4, [r3, #3]
  520404:	ee17ca10 	fmrs	ip, s14
  520408:	e6ffc07c 	uxth	ip, ip
  52040c:	e5c3c004 	strb	ip, [r3, #4]
  520410:	e1a0c42c 	lsr	ip, ip, #8
  520414:	e5c3c005 	strb	ip, [r3, #5]
  520418:	e5d36007 	ldrb	r6, [r3, #7]
  52041c:	e5d35009 	ldrb	r5, [r3, #9]
  520420:	e5d34006 	ldrb	r4, [r3, #6]
  520424:	e5d3c008 	ldrb	ip, [r3, #8]
  520428:	e1844406 	orr	r4, r4, r6, lsl #8
  52042c:	e18cc405 	orr	ip, ip, r5, lsl #8
  520430:	e6bf4074 	sxth	r4, r4
  520434:	ee064a90 	fmsr	s13, r4
  520438:	e6bfc07c 	sxth	ip, ip
  52043c:	eef86ae6 	fsitos	s13, s13
  520440:	ee07ca10 	fmsr	s14, ip
  520444:	eeb87ac7 	fsitos	s14, s14
  520448:	ee666aa7 	fmuls	s13, s13, s15
  52044c:	ee277a27 	fmuls	s14, s14, s15
  520450:	eefd6ae6 	ftosizs	s13, s13
  520454:	eebd7ac7 	ftosizs	s14, s14
  520458:	ee164a90 	fmrs	r4, s13
  52045c:	e6ff4074 	uxth	r4, r4
  520460:	e5c34006 	strb	r4, [r3, #6]
  520464:	e1a04424 	lsr	r4, r4, #8
  520468:	e5c34007 	strb	r4, [r3, #7]
  52046c:	ee17ca10 	fmrs	ip, s14
  520470:	e6ffc07c 	uxth	ip, ip
  520474:	e5c3c008 	strb	ip, [r3, #8]
  520478:	e1a0c42c 	lsr	ip, ip, #8
  52047c:	e5c3c009 	strb	ip, [r3, #9]
  520480:	e5903004 	ldr	r3, [r0, #4]
  520484:	e1530001 	cmp	r3, r1
  520488:	caffffc0 	bgt	520390 <_ZN11ASpriteData5ScaleEf+0xe8>
  52048c:	e5903008 	ldr	r3, [r0, #8]
  520490:	e3530000 	cmp	r3, #0	; 0x0
  520494:	da00001d 	ble	520510 <_ZN11ASpriteData5ScaleEf+0x268>
  520498:	e3a02000 	mov	r2, #0	; 0x0
  52049c:	e5901024 	ldr	r1, [r0, #36]
  5204a0:	e0801001 	add	r1, r0, r1
  5204a4:	e0813202 	add	r3, r1, r2, lsl #4
  5204a8:	e791c202 	ldr	ip, [r1, r2, lsl #4]
  5204ac:	ee07ca10 	fmsr	s14, ip
  5204b0:	eeb87ac7 	fsitos	s14, s14
  5204b4:	ee277a27 	fmuls	s14, s14, s15
  5204b8:	eebd7ac7 	ftosizs	s14, s14
  5204bc:	ee17ca10 	fmrs	ip, s14
  5204c0:	e781c202 	str	ip, [r1, r2, lsl #4]
  5204c4:	ed936a01 	flds	s12, [r3, #4]
  5204c8:	edd36a02 	flds	s13, [r3, #8]
  5204cc:	ed937a03 	flds	s14, [r3, #12]
  5204d0:	eeb86ac6 	fsitos	s12, s12
  5204d4:	e2822001 	add	r2, r2, #1	; 0x1
  5204d8:	eef86ae6 	fsitos	s13, s13
  5204dc:	eeb87ac7 	fsitos	s14, s14
  5204e0:	ee266a27 	fmuls	s12, s12, s15
  5204e4:	ee666aa7 	fmuls	s13, s13, s15
  5204e8:	ee277a27 	fmuls	s14, s14, s15
  5204ec:	eebd6ac6 	ftosizs	s12, s12
  5204f0:	eefd6ae6 	ftosizs	s13, s13
  5204f4:	ed836a01 	fsts	s12, [r3, #4]
  5204f8:	eebd7ac7 	ftosizs	s14, s14
  5204fc:	edc36a02 	fsts	s13, [r3, #8]
  520500:	ed837a03 	fsts	s14, [r3, #12]
  520504:	e5903008 	ldr	r3, [r0, #8]
  520508:	e1530002 	cmp	r3, r2
  52050c:	caffffe2 	bgt	52049c <_ZN11ASpriteData5ScaleEf+0x1f4>
  520510:	e590300c 	ldr	r3, [r0, #12]
  520514:	e3530000 	cmp	r3, #0	; 0x0
  520518:	da000055 	ble	520674 <_ZN11ASpriteData5ScaleEf+0x3cc>
  52051c:	e3a0c000 	mov	ip, #0	; 0x0
  520520:	e1a0400c 	mov	r4, ip
  520524:	e5903028 	ldr	r3, [r0, #40]
  520528:	e2844001 	add	r4, r4, #1	; 0x1
  52052c:	e0803003 	add	r3, r0, r3
  520530:	e083300c 	add	r3, r3, ip
  520534:	e28cc01c 	add	ip, ip, #28	; 0x1c
  520538:	e5d3a005 	ldrb	sl, [r3, #5]
  52053c:	e5d31004 	ldrb	r1, [r3, #4]
  520540:	e5d32006 	ldrb	r2, [r3, #6]
  520544:	e5d37009 	ldrb	r7, [r3, #9]
  520548:	e181a40a 	orr	sl, r1, sl, lsl #8
  52054c:	e5d3500d 	ldrb	r5, [r3, #13]
  520550:	e5d36008 	ldrb	r6, [r3, #8]
  520554:	e18aa802 	orr	sl, sl, r2, lsl #16
  520558:	e5d3100c 	ldrb	r1, [r3, #12]
  52055c:	e5d38011 	ldrb	r8, [r3, #17]
  520560:	e1867407 	orr	r7, r6, r7, lsl #8
  520564:	e5d3900a 	ldrb	r9, [r3, #10]
  520568:	e1815405 	orr	r5, r1, r5, lsl #8
  52056c:	e5d3600e 	ldrb	r6, [r3, #14]
  520570:	e5d31012 	ldrb	r1, [r3, #18]
  520574:	e5d32010 	ldrb	r2, [r3, #16]
  520578:	e1877809 	orr	r7, r7, r9, lsl #16
  52057c:	e1855806 	orr	r5, r5, r6, lsl #16
  520580:	e5d39007 	ldrb	r9, [r3, #7]
  520584:	e1822408 	orr	r2, r2, r8, lsl #8
  520588:	e5d3600f 	ldrb	r6, [r3, #15]
  52058c:	e5d3800b 	ldrb	r8, [r3, #11]
  520590:	e1822801 	orr	r2, r2, r1, lsl #16
  520594:	e5d31013 	ldrb	r1, [r3, #19]
  520598:	e18a9c09 	orr	r9, sl, r9, lsl #24
  52059c:	e1856c06 	orr	r6, r5, r6, lsl #24
  5205a0:	ee059a90 	fmsr	s11, r9
  5205a4:	e1878c08 	orr	r8, r7, r8, lsl #24
  5205a8:	ee066a90 	fmsr	s13, r6
  5205ac:	e1821c01 	orr	r1, r2, r1, lsl #24
  5205b0:	ee068a10 	fmsr	s12, r8
  5205b4:	ee071a10 	fmsr	s14, r1
  5205b8:	eef85ae5 	fsitos	s11, s11
  5205bc:	eeb86ac6 	fsitos	s12, s12
  5205c0:	eef86ae6 	fsitos	s13, s13
  5205c4:	eeb87ac7 	fsitos	s14, s14
  5205c8:	ee655aa7 	fmuls	s11, s11, s15
  5205cc:	ee266a27 	fmuls	s12, s12, s15
  5205d0:	ee666aa7 	fmuls	s13, s13, s15
  5205d4:	ee277a27 	fmuls	s14, s14, s15
  5205d8:	eefd5ae5 	ftosizs	s11, s11
  5205dc:	eebd6ac6 	ftosizs	s12, s12
  5205e0:	ee151a90 	fmrs	r1, s11
  5205e4:	e1a05c21 	lsr	r5, r1, #24
  5205e8:	e5c31004 	strb	r1, [r3, #4]
  5205ec:	e5c35007 	strb	r5, [r3, #7]
  5205f0:	e7e75451 	ubfx	r5, r1, #8, #8
  5205f4:	e7e71851 	ubfx	r1, r1, #16, #8
  5205f8:	e5c35005 	strb	r5, [r3, #5]
  5205fc:	e5c31006 	strb	r1, [r3, #6]
  520600:	eefd6ae6 	ftosizs	s13, s13
  520604:	ee162a10 	fmrs	r2, s12
  520608:	e1a05c22 	lsr	r5, r2, #24
  52060c:	e5c32008 	strb	r2, [r3, #8]
  520610:	e5c3500b 	strb	r5, [r3, #11]
  520614:	e7e75452 	ubfx	r5, r2, #8, #8
  520618:	e7e72852 	ubfx	r2, r2, #16, #8
  52061c:	e5c35009 	strb	r5, [r3, #9]
  520620:	e5c3200a 	strb	r2, [r3, #10]
  520624:	eebd7ac7 	ftosizs	s14, s14
  520628:	ee161a90 	fmrs	r1, s13
  52062c:	e1a05c21 	lsr	r5, r1, #24
  520630:	e5c3100c 	strb	r1, [r3, #12]
  520634:	e5c3500f 	strb	r5, [r3, #15]
  520638:	e7e75451 	ubfx	r5, r1, #8, #8
  52063c:	e7e71851 	ubfx	r1, r1, #16, #8
  520640:	e5c3500d 	strb	r5, [r3, #13]
  520644:	e5c3100e 	strb	r1, [r3, #14]
  520648:	ee172a10 	fmrs	r2, s14
  52064c:	e1a01c22 	lsr	r1, r2, #24
  520650:	e5c32010 	strb	r2, [r3, #16]
  520654:	e5c31013 	strb	r1, [r3, #19]
  520658:	e7e71452 	ubfx	r1, r2, #8, #8
  52065c:	e7e72852 	ubfx	r2, r2, #16, #8
  520660:	e5c31011 	strb	r1, [r3, #17]
  520664:	e5c32012 	strb	r2, [r3, #18]
  520668:	e590300c 	ldr	r3, [r0, #12]
  52066c:	e1530004 	cmp	r3, r4
  520670:	caffffab 	bgt	520524 <_ZN11ASpriteData5ScaleEf+0x27c>
  520674:	e5903010 	ldr	r3, [r0, #16]
  520678:	e3530000 	cmp	r3, #0	; 0x0
  52067c:	da000021 	ble	520708 <_ZN11ASpriteData5ScaleEf+0x460>
  520680:	e3a02000 	mov	r2, #0	; 0x0
  520684:	e590302c 	ldr	r3, [r0, #44]
  520688:	e0803003 	add	r3, r0, r3
  52068c:	e0833182 	add	r3, r3, r2, lsl #3
  520690:	e2822001 	add	r2, r2, #1	; 0x1
  520694:	e5d35003 	ldrb	r5, [r3, #3]
  520698:	e5d34005 	ldrb	r4, [r3, #5]
  52069c:	e5d3c002 	ldrb	ip, [r3, #2]
  5206a0:	e5d31004 	ldrb	r1, [r3, #4]
  5206a4:	e18cc405 	orr	ip, ip, r5, lsl #8
  5206a8:	e1811404 	orr	r1, r1, r4, lsl #8
  5206ac:	e6bfc07c 	sxth	ip, ip
  5206b0:	ee06ca90 	fmsr	s13, ip
  5206b4:	e6bf1071 	sxth	r1, r1
  5206b8:	eef86ae6 	fsitos	s13, s13
  5206bc:	ee071a10 	fmsr	s14, r1
  5206c0:	eeb87ac7 	fsitos	s14, s14
  5206c4:	ee666aa7 	fmuls	s13, s13, s15
  5206c8:	ee277a27 	fmuls	s14, s14, s15
  5206cc:	eefd6ae6 	ftosizs	s13, s13
  5206d0:	eebd7ac7 	ftosizs	s14, s14
  5206d4:	ee16ca90 	fmrs	ip, s13
  5206d8:	e6ffc07c 	uxth	ip, ip
  5206dc:	e5c3c002 	strb	ip, [r3, #2]
  5206e0:	e1a0c42c 	lsr	ip, ip, #8
  5206e4:	e5c3c003 	strb	ip, [r3, #3]
  5206e8:	ee171a10 	fmrs	r1, s14
  5206ec:	e6ff1071 	uxth	r1, r1
  5206f0:	e5c31004 	strb	r1, [r3, #4]
  5206f4:	e1a01421 	lsr	r1, r1, #8
  5206f8:	e5c31005 	strb	r1, [r3, #5]
  5206fc:	e5903010 	ldr	r3, [r0, #16]
  520700:	e1530002 	cmp	r3, r2
  520704:	caffffde 	bgt	520684 <_ZN11ASpriteData5ScaleEf+0x3dc>
  520708:	e5903018 	ldr	r3, [r0, #24]
  52070c:	e3530000 	cmp	r3, #0	; 0x0
  520710:	da000023 	ble	5207a4 <_ZN11ASpriteData5ScaleEf+0x4fc>
  520714:	e3a02000 	mov	r2, #0	; 0x0
  520718:	e1a01002 	mov	r1, r2
  52071c:	e5903034 	ldr	r3, [r0, #52]
  520720:	e2811001 	add	r1, r1, #1	; 0x1
  520724:	e0803003 	add	r3, r0, r3
  520728:	e0833002 	add	r3, r3, r2
  52072c:	e2822009 	add	r2, r2, #9	; 0x9
  520730:	e5d36005 	ldrb	r6, [r3, #5]
  520734:	e5d35007 	ldrb	r5, [r3, #7]
  520738:	e5d34004 	ldrb	r4, [r3, #4]
  52073c:	e5d3c006 	ldrb	ip, [r3, #6]
  520740:	e1844406 	orr	r4, r4, r6, lsl #8
  520744:	e18cc405 	orr	ip, ip, r5, lsl #8
  520748:	e6bf4074 	sxth	r4, r4
  52074c:	ee064a90 	fmsr	s13, r4
  520750:	e6bfc07c 	sxth	ip, ip
  520754:	eef86ae6 	fsitos	s13, s13
  520758:	ee07ca10 	fmsr	s14, ip
  52075c:	eeb87ac7 	fsitos	s14, s14
  520760:	ee666aa7 	fmuls	s13, s13, s15
  520764:	ee277a27 	fmuls	s14, s14, s15
  520768:	eefd6ae6 	ftosizs	s13, s13
  52076c:	eebd7ac7 	ftosizs	s14, s14
  520770:	ee164a90 	fmrs	r4, s13
  520774:	e6ff4074 	uxth	r4, r4
  520778:	e5c34004 	strb	r4, [r3, #4]
  52077c:	e1a04424 	lsr	r4, r4, #8
  520780:	e5c34005 	strb	r4, [r3, #5]
  520784:	ee17ca10 	fmrs	ip, s14
  520788:	e6ffc07c 	uxth	ip, ip
  52078c:	e5c3c006 	strb	ip, [r3, #6]
  520790:	e1a0c42c 	lsr	ip, ip, #8
  520794:	e5c3c007 	strb	ip, [r3, #7]
  520798:	e5903018 	ldr	r3, [r0, #24]
  52079c:	e1530001 	cmp	r3, r1
  5207a0:	caffffdd 	bgt	52071c <_ZN11ASpriteData5ScaleEf+0x474>
  5207a4:	e8bd07f0 	pop	{r4, r5, r6, r7, r8, r9, sl}
  5207a8:	e12fff1e 	bx	lr
