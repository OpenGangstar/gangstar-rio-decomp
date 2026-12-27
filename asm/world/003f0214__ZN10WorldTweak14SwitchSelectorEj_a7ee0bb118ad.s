/* _ZN10WorldTweak14SwitchSelectorEj
 * WorldTweak::SwitchSelector(unsigned int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17156
 * Address: 0x003f0214  Size: 0xa30
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:WorldTweak
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 17156
 * Status: analysis listing
 */

003f0214 <_ZN10WorldTweak14SwitchSelectorEj>:
  3f0214:	e59f34d0 	ldr	r3, [pc, #1232]	; 3f06ec <_ZN10WorldTweak14SwitchSelectorEj+0x4d8>
  3f0218:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3f021c:	ed2d8b02 	vstmdb	sp!, {d8}
  3f0220:	e24ddf91 	sub	sp, sp, #580	; 0x244
  3f0224:	e59f24c4 	ldr	r2, [pc, #1220]	; 3f06f0 <_ZN10WorldTweak14SwitchSelectorEj+0x4dc>
  3f0228:	e58d307c 	str	r3, [sp, #124]
  3f022c:	e59d407c 	ldr	r4, [sp, #124]
  3f0230:	e08f2002 	add	r2, pc, r2
  3f0234:	e58d206c 	str	r2, [sp, #108]
  3f0238:	e58d000c 	str	r0, [sp, #12]
  3f023c:	e7922004 	ldr	r2, [r2, r4]
  3f0240:	e5903078 	ldr	r3, [r0, #120]
  3f0244:	e590007c 	ldr	r0, [r0, #124]
  3f0248:	e5922000 	ldr	r2, [r2]
  3f024c:	e1530000 	cmp	r3, r0
  3f0250:	e58d223c 	str	r2, [sp, #572]
  3f0254:	0a0001ca 	beq	3f0984 <_ZN10WorldTweak14SwitchSelectorEj+0x770>
  3f0258:	e59dc00c 	ldr	ip, [sp, #12]
  3f025c:	e0833101 	add	r3, r3, r1, lsl #2
  3f0260:	e58d3084 	str	r3, [sp, #132]
  3f0264:	e28dbf87 	add	fp, sp, #540	; 0x21c
  3f0268:	e28c0060 	add	r0, ip, #96	; 0x60
  3f026c:	e58c1058 	str	r1, [ip, #88]
  3f0270:	e59d1084 	ldr	r1, [sp, #132]
  3f0274:	eb0052ae 	bl	404d34 <_ZNSt3mapISsP11MyLodRangesSt4lessISsESaISt4pairIKSsS1_EEEixERS5_>
  3f0278:	e59d100c 	ldr	r1, [sp, #12]
  3f027c:	e3a03000 	mov	r3, #0	; 0x0
  3f0280:	e28dc0c4 	add	ip, sp, #196	; 0xc4
  3f0284:	e58d3004 	str	r3, [sp, #4]
  3f0288:	e2812004 	add	r2, r1, #4	; 0x4
  3f028c:	e58dc03c 	str	ip, [sp, #60]
  3f0290:	e28d3f46 	add	r3, sp, #280	; 0x118
  3f0294:	e58d2020 	str	r2, [sp, #32]
  3f0298:	e28dc09c 	add	ip, sp, #156	; 0x9c
  3f029c:	e58d3054 	str	r3, [sp, #84]
  3f02a0:	e28d20c8 	add	r2, sp, #200	; 0xc8
  3f02a4:	e58dc02c 	str	ip, [sp, #44]
  3f02a8:	e28d30f8 	add	r3, sp, #248	; 0xf8
  3f02ac:	e58d2024 	str	r2, [sp, #36]
  3f02b0:	e28dc0b4 	add	ip, sp, #180	; 0xb4
  3f02b4:	e58d304c 	str	r3, [sp, #76]
  3f02b8:	e28d20bc 	add	r2, sp, #188	; 0xbc
  3f02bc:	e58dc05c 	str	ip, [sp, #92]
  3f02c0:	e28d30f0 	add	r3, sp, #240	; 0xf0
  3f02c4:	e58d2038 	str	r2, [sp, #56]
  3f02c8:	e28dc08c 	add	ip, sp, #140	; 0x8c
  3f02cc:	e58d3048 	str	r3, [sp, #72]
  3f02d0:	e28d20b8 	add	r2, sp, #184	; 0xb8
  3f02d4:	e58dc028 	str	ip, [sp, #40]
  3f02d8:	e28d30c0 	add	r3, sp, #192	; 0xc0
  3f02dc:	e58d2030 	str	r2, [sp, #48]
  3f02e0:	e28dce11 	add	ip, sp, #272	; 0x110
  3f02e4:	e58d3078 	str	r3, [sp, #120]
  3f02e8:	e28d20d0 	add	r2, sp, #208	; 0xd0
  3f02ec:	e58dc080 	str	ip, [sp, #128]
  3f02f0:	e2814008 	add	r4, r1, #8	; 0x8
  3f02f4:	e58d2040 	str	r2, [sp, #64]
  3f02f8:	e28d1f45 	add	r1, sp, #276	; 0x114
  3f02fc:	e58d1050 	str	r1, [sp, #80]
  3f0300:	e28d1f47 	add	r1, sp, #284	; 0x11c
  3f0304:	e58d1010 	str	r1, [sp, #16]
  3f0308:	e28d10ec 	add	r1, sp, #236	; 0xec
  3f030c:	e58d1044 	str	r1, [sp, #68]
  3f0310:	e28d10ac 	add	r1, sp, #172	; 0xac
  3f0314:	e58d1058 	str	r1, [sp, #88]
  3f0318:	e59d100c 	ldr	r1, [sp, #12]
  3f031c:	e5900000 	ldr	r0, [r0]
  3f0320:	e58d001c 	str	r0, [sp, #28]
  3f0324:	e58d0008 	str	r0, [sp, #8]
  3f0328:	e581005c 	str	r0, [r1, #92]
  3f032c:	ebfede56 	bl	3a7c8c <_Z24GetHiResFarPlaneDistancev>
  3f0330:	eddf7aec 	flds	s15, [pc, #944]
  3f0334:	e59f33b8 	ldr	r3, [pc, #952]	; 3f06f4 <_ZN10WorldTweak14SwitchSelectorEj+0x4e0>
  3f0338:	e59dc06c 	ldr	ip, [sp, #108]
  3f033c:	e79c2003 	ldr	r2, [ip, r3]
  3f0340:	e59f33b0 	ldr	r3, [pc, #944]	; 3f06f8 <_ZN10WorldTweak14SwitchSelectorEj+0x4e4>
  3f0344:	e1a09002 	mov	r9, r2
  3f0348:	e282200c 	add	r2, r2, #12	; 0xc
  3f034c:	e08f3003 	add	r3, pc, r3
  3f0350:	e58d3060 	str	r3, [sp, #96]
  3f0354:	e59f33a0 	ldr	r3, [pc, #928]	; 3f06fc <_ZN10WorldTweak14SwitchSelectorEj+0x4e8>
  3f0358:	e58d2014 	str	r2, [sp, #20]
  3f035c:	e08f3003 	add	r3, pc, r3
  3f0360:	e58d3064 	str	r3, [sp, #100]
  3f0364:	e59f3394 	ldr	r3, [pc, #916]	; 3f0700 <_ZN10WorldTweak14SwitchSelectorEj+0x4ec>
  3f0368:	e59d2004 	ldr	r2, [sp, #4]
  3f036c:	e08f3003 	add	r3, pc, r3
  3f0370:	e58d3068 	str	r3, [sp, #104]
  3f0374:	e59f3388 	ldr	r3, [pc, #904]	; 3f0704 <_ZN10WorldTweak14SwitchSelectorEj+0x4f0>
  3f0378:	e08f3003 	add	r3, pc, r3
  3f037c:	e58d3070 	str	r3, [sp, #112]
  3f0380:	e59f3380 	ldr	r3, [pc, #896]	; 3f0708 <_ZN10WorldTweak14SwitchSelectorEj+0x4f4>
  3f0384:	e08f3003 	add	r3, pc, r3
  3f0388:	e58d3074 	str	r3, [sp, #116]
  3f038c:	ee080a10 	fmsr	s16, r0
  3f0390:	eec87a27 	fdivs	s15, s16, s15
  3f0394:	eefd7ae7 	ftosizs	s15, s15
  3f0398:	edcd7a0d 	fsts	s15, [sp, #52]
  3f039c:	e59d1060 	ldr	r1, [sp, #96]
  3f03a0:	e1a0000b 	mov	r0, fp
  3f03a4:	ebfe0398 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  3f03a8:	e59d1008 	ldr	r1, [sp, #8]
  3f03ac:	edd17a0e 	flds	s15, [r1, #56]
  3f03b0:	eeb48ae7 	fcmpes	s16, s15
  3f03b4:	e59d2004 	ldr	r2, [sp, #4]
  3f03b8:	e1a0100b 	mov	r1, fp
  3f03bc:	e59dc01c 	ldr	ip, [sp, #28]
  3f03c0:	e282300e 	add	r3, r2, #14	; 0xe
  3f03c4:	e59d003c 	ldr	r0, [sp, #60]
  3f03c8:	eef1fa10 	fmstat
  3f03cc:	def07a48 	fcpysle	s15, s16
  3f03d0:	e08c3103 	add	r3, ip, r3, lsl #2
  3f03d4:	e59d2050 	ldr	r2, [sp, #80]
  3f03d8:	e58d3018 	str	r3, [sp, #24]
  3f03dc:	e59d3008 	ldr	r3, [sp, #8]
  3f03e0:	edc37a0e 	fsts	s15, [r3, #56]
  3f03e4:	eb21f94c 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  3f03e8:	e59dc00c 	ldr	ip, [sp, #12]
  3f03ec:	e59c500c 	ldr	r5, [ip, #12]
  3f03f0:	e3550000 	cmp	r5, #0	; 0x0
  3f03f4:	0a0001ad 	beq	3f0ab0 <_ZN10WorldTweak14SwitchSelectorEj+0x89c>
  3f03f8:	e59d80c4 	ldr	r8, [sp, #196]
  3f03fc:	e1a0a004 	mov	sl, r4
  3f0400:	e1a06004 	mov	r6, r4
  3f0404:	e248200c 	sub	r2, r8, #12	; 0xc
  3f0408:	e58d2000 	str	r2, [sp]
  3f040c:	e518700c 	ldr	r7, [r8, #-12]
  3f0410:	ea000001 	b	3f041c <_ZN10WorldTweak14SwitchSelectorEj+0x208>
  3f0414:	e1a0a005 	mov	sl, r5
  3f0418:	e1a05003 	mov	r5, r3
  3f041c:	e5953010 	ldr	r3, [r5, #16]
  3f0420:	e1a01008 	mov	r1, r8
  3f0424:	e1a00003 	mov	r0, r3
  3f0428:	e513400c 	ldr	r4, [r3, #-12]
  3f042c:	e1570004 	cmp	r7, r4
  3f0430:	31a02007 	movcc	r2, r7
  3f0434:	21a02004 	movcs	r2, r4
  3f0438:	ebfe0235 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  3f043c:	e3500000 	cmp	r0, #0	; 0x0
  3f0440:	00670004 	rsbeq	r0, r7, r4
  3f0444:	e3500000 	cmp	r0, #0	; 0x0
  3f0448:	b595300c 	ldrlt	r3, [r5, #12]
  3f044c:	b1a0500a 	movlt	r5, sl
  3f0450:	a5953008 	ldrge	r3, [r5, #8]
  3f0454:	e3530000 	cmp	r3, #0	; 0x0
  3f0458:	1affffed 	bne	3f0414 <_ZN10WorldTweak14SwitchSelectorEj+0x200>
  3f045c:	e1a04006 	mov	r4, r6
  3f0460:	e1540005 	cmp	r4, r5
  3f0464:	e1a06005 	mov	r6, r5
  3f0468:	0a000153 	beq	3f09bc <_ZN10WorldTweak14SwitchSelectorEj+0x7a8>
  3f046c:	e5953010 	ldr	r3, [r5, #16]
  3f0470:	e1a00008 	mov	r0, r8
  3f0474:	e59dc000 	ldr	ip, [sp]
  3f0478:	e1a01003 	mov	r1, r3
  3f047c:	e513700c 	ldr	r7, [r3, #-12]
  3f0480:	e59c5000 	ldr	r5, [ip]
  3f0484:	e1570005 	cmp	r7, r5
  3f0488:	31a02007 	movcc	r2, r7
  3f048c:	21a02005 	movcs	r2, r5
  3f0490:	ebfe021f 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  3f0494:	e3500000 	cmp	r0, #0	; 0x0
  3f0498:	00670005 	rsbeq	r0, r7, r5
  3f049c:	e3500000 	cmp	r0, #0	; 0x0
  3f04a0:	ba000145 	blt	3f09bc <_ZN10WorldTweak14SwitchSelectorEj+0x7a8>
  3f04a4:	e59d1000 	ldr	r1, [sp]
  3f04a8:	e1590001 	cmp	r9, r1
  3f04ac:	1a000189 	bne	3f0ad8 <_ZN10WorldTweak14SwitchSelectorEj+0x8c4>
  3f04b0:	e1540006 	cmp	r4, r6
  3f04b4:	0a000144 	beq	3f09cc <_ZN10WorldTweak14SwitchSelectorEj+0x7b8>
  3f04b8:	e59d2054 	ldr	r2, [sp, #84]
  3f04bc:	e1a0100b 	mov	r1, fp
  3f04c0:	e59d0024 	ldr	r0, [sp, #36]
  3f04c4:	eb21f914 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  3f04c8:	e59d1024 	ldr	r1, [sp, #36]
  3f04cc:	e59d0020 	ldr	r0, [sp, #32]
  3f04d0:	eb00132a 	bl	3f5180 <_ZNSt3mapISsN3glf8debugger9Tweakable7MappingESt4lessISsESaISt4pairIKSsS3_EEEixERS7_>
  3f04d4:	e59dc014 	ldr	ip, [sp, #20]
  3f04d8:	e59d3018 	ldr	r3, [sp, #24]
  3f04dc:	e59d202c 	ldr	r2, [sp, #44]
  3f04e0:	e58dc0a4 	str	ip, [sp, #164]
  3f04e4:	e58d30a0 	str	r3, [sp, #160]
  3f04e8:	e3a03002 	mov	r3, #2	; 0x2
  3f04ec:	e58dc0a8 	str	ip, [sp, #168]
  3f04f0:	e2821008 	add	r1, r2, #8	; 0x8
  3f04f4:	e58d309c 	str	r3, [sp, #156]
  3f04f8:	e1a05000 	mov	r5, r0
  3f04fc:	e2800008 	add	r0, r0, #8	; 0x8
  3f0500:	e5853000 	str	r3, [r5]
  3f0504:	e59d30a0 	ldr	r3, [sp, #160]
  3f0508:	e5853004 	str	r3, [r5, #4]
  3f050c:	eb21fc5a 	bl	c6f67c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37540>
  3f0510:	e59d302c 	ldr	r3, [sp, #44]
  3f0514:	e285000c 	add	r0, r5, #12	; 0xc
  3f0518:	e283100c 	add	r1, r3, #12	; 0xc
  3f051c:	eb21fc56 	bl	c6f67c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37540>
  3f0520:	e59d50a8 	ldr	r5, [sp, #168]
  3f0524:	e245500c 	sub	r5, r5, #12	; 0xc
  3f0528:	e1550009 	cmp	r5, r9
  3f052c:	1a0001bb 	bne	3f0c20 <_ZN10WorldTweak14SwitchSelectorEj+0xa0c>
  3f0530:	e59d50a4 	ldr	r5, [sp, #164]
  3f0534:	e245500c 	sub	r5, r5, #12	; 0xc
  3f0538:	e1550009 	cmp	r5, r9
  3f053c:	1a0001ae 	bne	3f0bfc <_ZN10WorldTweak14SwitchSelectorEj+0x9e8>
  3f0540:	e59d50c8 	ldr	r5, [sp, #200]
  3f0544:	e245500c 	sub	r5, r5, #12	; 0xc
  3f0548:	e1550009 	cmp	r5, r9
  3f054c:	1a0001a1 	bne	3f0bd8 <_ZN10WorldTweak14SwitchSelectorEj+0x9c4>
  3f0550:	e59d3034 	ldr	r3, [sp, #52]
  3f0554:	e3a02000 	mov	r2, #0	; 0x0
  3f0558:	e59d1064 	ldr	r1, [sp, #100]
  3f055c:	e59d0010 	ldr	r0, [sp, #16]
  3f0560:	ebfe0329 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  3f0564:	e59d0038 	ldr	r0, [sp, #56]
  3f0568:	e1a0100b 	mov	r1, fp
  3f056c:	e59d204c 	ldr	r2, [sp, #76]
  3f0570:	eb21f8e9 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  3f0574:	e59dc00c 	ldr	ip, [sp, #12]
  3f0578:	e59c500c 	ldr	r5, [ip, #12]
  3f057c:	e3550000 	cmp	r5, #0	; 0x0
  3f0580:	0a000140 	beq	3f0a88 <_ZN10WorldTweak14SwitchSelectorEj+0x874>
  3f0584:	e59d80bc 	ldr	r8, [sp, #188]
  3f0588:	e1a0a004 	mov	sl, r4
  3f058c:	e1a06004 	mov	r6, r4
  3f0590:	e248200c 	sub	r2, r8, #12	; 0xc
  3f0594:	e58d2000 	str	r2, [sp]
  3f0598:	e518700c 	ldr	r7, [r8, #-12]
  3f059c:	ea000001 	b	3f05a8 <_ZN10WorldTweak14SwitchSelectorEj+0x394>
  3f05a0:	e1a0a005 	mov	sl, r5
  3f05a4:	e1a05003 	mov	r5, r3
  3f05a8:	e5953010 	ldr	r3, [r5, #16]
  3f05ac:	e1a01008 	mov	r1, r8
  3f05b0:	e1a00003 	mov	r0, r3
  3f05b4:	e513400c 	ldr	r4, [r3, #-12]
  3f05b8:	e1540007 	cmp	r4, r7
  3f05bc:	31a02004 	movcc	r2, r4
  3f05c0:	21a02007 	movcs	r2, r7
  3f05c4:	ebfe01d2 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  3f05c8:	e3500000 	cmp	r0, #0	; 0x0
  3f05cc:	00670004 	rsbeq	r0, r7, r4
  3f05d0:	e3500000 	cmp	r0, #0	; 0x0
  3f05d4:	b595300c 	ldrlt	r3, [r5, #12]
  3f05d8:	b1a0500a 	movlt	r5, sl
  3f05dc:	a5953008 	ldrge	r3, [r5, #8]
  3f05e0:	e3530000 	cmp	r3, #0	; 0x0
  3f05e4:	1affffed 	bne	3f05a0 <_ZN10WorldTweak14SwitchSelectorEj+0x38c>
  3f05e8:	e1a04006 	mov	r4, r6
  3f05ec:	e1540005 	cmp	r4, r5
  3f05f0:	e1a06005 	mov	r6, r5
  3f05f4:	0a0000f2 	beq	3f09c4 <_ZN10WorldTweak14SwitchSelectorEj+0x7b0>
  3f05f8:	e5953010 	ldr	r3, [r5, #16]
  3f05fc:	e1a00008 	mov	r0, r8
  3f0600:	e59dc000 	ldr	ip, [sp]
  3f0604:	e1a01003 	mov	r1, r3
  3f0608:	e513700c 	ldr	r7, [r3, #-12]
  3f060c:	e59c5000 	ldr	r5, [ip]
  3f0610:	e1570005 	cmp	r7, r5
  3f0614:	31a02007 	movcc	r2, r7
  3f0618:	21a02005 	movcs	r2, r5
  3f061c:	ebfe01bc 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  3f0620:	e3500000 	cmp	r0, #0	; 0x0
  3f0624:	00670005 	rsbeq	r0, r7, r5
  3f0628:	e3500000 	cmp	r0, #0	; 0x0
  3f062c:	ba0000e4 	blt	3f09c4 <_ZN10WorldTweak14SwitchSelectorEj+0x7b0>
  3f0630:	e59d1000 	ldr	r1, [sp]
  3f0634:	e1590001 	cmp	r9, r1
  3f0638:	1a00015d 	bne	3f0bb4 <_ZN10WorldTweak14SwitchSelectorEj+0x9a0>
  3f063c:	e1540006 	cmp	r4, r6
  3f0640:	0a000009 	beq	3f066c <_ZN10WorldTweak14SwitchSelectorEj+0x458>
  3f0644:	e59d0010 	ldr	r0, [sp, #16]
  3f0648:	ebfdffc5 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  3f064c:	e59d1010 	ldr	r1, [sp, #16]
  3f0650:	e1a02000 	mov	r2, r0
  3f0654:	e286001c 	add	r0, r6, #28	; 0x1c
  3f0658:	eb21fdca 	bl	c6fd88 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37c4c>
  3f065c:	e2860020 	add	r0, r6, #32	; 0x20
  3f0660:	e59d1070 	ldr	r1, [sp, #112]
  3f0664:	e3a02000 	mov	r2, #0	; 0x0
  3f0668:	eb21fdc6 	bl	c6fd88 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37c4c>
  3f066c:	e59d1068 	ldr	r1, [sp, #104]
  3f0670:	e1a0000b 	mov	r0, fp
  3f0674:	e59d2004 	ldr	r2, [sp, #4]
  3f0678:	ebfe02e3 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  3f067c:	e59d2008 	ldr	r2, [sp, #8]
  3f0680:	edd27a18 	flds	s15, [r2, #96]
  3f0684:	eeb48ae7 	fcmpes	s16, s15
  3f0688:	e59dc004 	ldr	ip, [sp, #4]
  3f068c:	e1a0100b 	mov	r1, fp
  3f0690:	e59d005c 	ldr	r0, [sp, #92]
  3f0694:	e28c3018 	add	r3, ip, #24	; 0x18
  3f0698:	e59dc01c 	ldr	ip, [sp, #28]
  3f069c:	eef1fa10 	fmstat
  3f06a0:	def07a48 	fcpysle	s15, s16
  3f06a4:	e08c3103 	add	r3, ip, r3, lsl #2
  3f06a8:	e59d2044 	ldr	r2, [sp, #68]
  3f06ac:	e58d3018 	str	r3, [sp, #24]
  3f06b0:	e59d3008 	ldr	r3, [sp, #8]
  3f06b4:	edc37a18 	fsts	s15, [r3, #96]
  3f06b8:	eb21f897 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  3f06bc:	e59dc00c 	ldr	ip, [sp, #12]
  3f06c0:	e59c500c 	ldr	r5, [ip, #12]
  3f06c4:	e3550000 	cmp	r5, #0	; 0x0
  3f06c8:	0a0000fd 	beq	3f0ac4 <_ZN10WorldTweak14SwitchSelectorEj+0x8b0>
  3f06cc:	e59d80b4 	ldr	r8, [sp, #180]
  3f06d0:	e1a0a004 	mov	sl, r4
  3f06d4:	e1a06004 	mov	r6, r4
  3f06d8:	e248200c 	sub	r2, r8, #12	; 0xc
  3f06dc:	e58d2000 	str	r2, [sp]
  3f06e0:	e518700c 	ldr	r7, [r8, #-12]
  3f06e4:	ea00000b 	b	3f0718 <_ZN10WorldTweak14SwitchSelectorEj+0x504>
  3f06e8:	42c80000 	.word	0x42c80000
  3f06ec:	00004038 	.word	0x00004038
  3f06f0:	00a95274 	.word	0x00a95274
  3f06f4:	00004b4c 	.word	0x00004b4c
  3f06f8:	0093e150 	.word	0x0093e150
  3f06fc:	0093ca88 	.word	0x0093ca88
  3f0700:	0093e138 	.word	0x0093e138
  3f0704:	0098416c 	.word	0x0098416c
  3f0708:	00984160 	.word	0x00984160
  3f070c:	000025b4 	.word	0x000025b4
  3f0710:	e1a0a005 	mov	sl, r5
  3f0714:	e1a05003 	mov	r5, r3
  3f0718:	e5953010 	ldr	r3, [r5, #16]
  3f071c:	e1a01008 	mov	r1, r8
  3f0720:	e1a00003 	mov	r0, r3
  3f0724:	e513400c 	ldr	r4, [r3, #-12]
  3f0728:	e1570004 	cmp	r7, r4
  3f072c:	31a02007 	movcc	r2, r7
  3f0730:	21a02004 	movcs	r2, r4
  3f0734:	ebfe0176 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  3f0738:	e3500000 	cmp	r0, #0	; 0x0
  3f073c:	00670004 	rsbeq	r0, r7, r4
  3f0740:	e3500000 	cmp	r0, #0	; 0x0
  3f0744:	b595300c 	ldrlt	r3, [r5, #12]
  3f0748:	b1a0500a 	movlt	r5, sl
  3f074c:	a5953008 	ldrge	r3, [r5, #8]
  3f0750:	e3530000 	cmp	r3, #0	; 0x0
  3f0754:	1affffed 	bne	3f0710 <_ZN10WorldTweak14SwitchSelectorEj+0x4fc>
  3f0758:	e1a04006 	mov	r4, r6
  3f075c:	e1540005 	cmp	r4, r5
  3f0760:	e1a06005 	mov	r6, r5
  3f0764:	0a000092 	beq	3f09b4 <_ZN10WorldTweak14SwitchSelectorEj+0x7a0>
  3f0768:	e5953010 	ldr	r3, [r5, #16]
  3f076c:	e1a00008 	mov	r0, r8
  3f0770:	e59dc000 	ldr	ip, [sp]
  3f0774:	e1a01003 	mov	r1, r3
  3f0778:	e513700c 	ldr	r7, [r3, #-12]
  3f077c:	e59c5000 	ldr	r5, [ip]
  3f0780:	e1570005 	cmp	r7, r5
  3f0784:	31a02007 	movcc	r2, r7
  3f0788:	21a02005 	movcs	r2, r5
  3f078c:	ebfe0160 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  3f0790:	e3500000 	cmp	r0, #0	; 0x0
  3f0794:	00670005 	rsbeq	r0, r7, r5
  3f0798:	e3500000 	cmp	r0, #0	; 0x0
  3f079c:	ba000084 	blt	3f09b4 <_ZN10WorldTweak14SwitchSelectorEj+0x7a0>
  3f07a0:	e59d1000 	ldr	r1, [sp]
  3f07a4:	e1590001 	cmp	r9, r1
  3f07a8:	1a0000f8 	bne	3f0b90 <_ZN10WorldTweak14SwitchSelectorEj+0x97c>
  3f07ac:	e1540006 	cmp	r4, r6
  3f07b0:	0a00009c 	beq	3f0a28 <_ZN10WorldTweak14SwitchSelectorEj+0x814>
  3f07b4:	e59d2048 	ldr	r2, [sp, #72]
  3f07b8:	e1a0100b 	mov	r1, fp
  3f07bc:	e59d0030 	ldr	r0, [sp, #48]
  3f07c0:	eb21f855 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  3f07c4:	e59d1030 	ldr	r1, [sp, #48]
  3f07c8:	e59d0020 	ldr	r0, [sp, #32]
  3f07cc:	eb00126b 	bl	3f5180 <_ZNSt3mapISsN3glf8debugger9Tweakable7MappingESt4lessISsESaISt4pairIKSsS3_EEEixERS7_>
  3f07d0:	e59dc014 	ldr	ip, [sp, #20]
  3f07d4:	e59d3018 	ldr	r3, [sp, #24]
  3f07d8:	e59d2028 	ldr	r2, [sp, #40]
  3f07dc:	e58dc094 	str	ip, [sp, #148]
  3f07e0:	e58d3090 	str	r3, [sp, #144]
  3f07e4:	e3a03002 	mov	r3, #2	; 0x2
  3f07e8:	e58dc098 	str	ip, [sp, #152]
  3f07ec:	e2821008 	add	r1, r2, #8	; 0x8
  3f07f0:	e58d308c 	str	r3, [sp, #140]
  3f07f4:	e1a05000 	mov	r5, r0
  3f07f8:	e2800008 	add	r0, r0, #8	; 0x8
  3f07fc:	e5853000 	str	r3, [r5]
  3f0800:	e59d3090 	ldr	r3, [sp, #144]
  3f0804:	e5853004 	str	r3, [r5, #4]
  3f0808:	eb21fb9b 	bl	c6f67c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37540>
  3f080c:	e59d3028 	ldr	r3, [sp, #40]
  3f0810:	e285000c 	add	r0, r5, #12	; 0xc
  3f0814:	e283100c 	add	r1, r3, #12	; 0xc
  3f0818:	eb21fb97 	bl	c6f67c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37540>
  3f081c:	e59d5098 	ldr	r5, [sp, #152]
  3f0820:	e245500c 	sub	r5, r5, #12	; 0xc
  3f0824:	e1590005 	cmp	r9, r5
  3f0828:	1a0000cf 	bne	3f0b6c <_ZN10WorldTweak14SwitchSelectorEj+0x958>
  3f082c:	e59d5094 	ldr	r5, [sp, #148]
  3f0830:	e245500c 	sub	r5, r5, #12	; 0xc
  3f0834:	e1590005 	cmp	r9, r5
  3f0838:	1a0000c2 	bne	3f0b48 <_ZN10WorldTweak14SwitchSelectorEj+0x934>
  3f083c:	e59d50b8 	ldr	r5, [sp, #184]
  3f0840:	e245500c 	sub	r5, r5, #12	; 0xc
  3f0844:	e1590005 	cmp	r9, r5
  3f0848:	1a0000b5 	bne	3f0b24 <_ZN10WorldTweak14SwitchSelectorEj+0x910>
  3f084c:	e59d0058 	ldr	r0, [sp, #88]
  3f0850:	e1a0100b 	mov	r1, fp
  3f0854:	e59d2040 	ldr	r2, [sp, #64]
  3f0858:	eb21f82f 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  3f085c:	e59dc00c 	ldr	ip, [sp, #12]
  3f0860:	e59c500c 	ldr	r5, [ip, #12]
  3f0864:	e3550000 	cmp	r5, #0	; 0x0
  3f0868:	0a00008b 	beq	3f0a9c <_ZN10WorldTweak14SwitchSelectorEj+0x888>
  3f086c:	e59d80ac 	ldr	r8, [sp, #172]
  3f0870:	e1a0a004 	mov	sl, r4
  3f0874:	e1a06004 	mov	r6, r4
  3f0878:	e248200c 	sub	r2, r8, #12	; 0xc
  3f087c:	e58d2000 	str	r2, [sp]
  3f0880:	e518700c 	ldr	r7, [r8, #-12]
  3f0884:	ea000001 	b	3f0890 <_ZN10WorldTweak14SwitchSelectorEj+0x67c>
  3f0888:	e1a0a005 	mov	sl, r5
  3f088c:	e1a05003 	mov	r5, r3
  3f0890:	e5953010 	ldr	r3, [r5, #16]
  3f0894:	e1a01008 	mov	r1, r8
  3f0898:	e1a00003 	mov	r0, r3
  3f089c:	e513400c 	ldr	r4, [r3, #-12]
  3f08a0:	e1570004 	cmp	r7, r4
  3f08a4:	31a02007 	movcc	r2, r7
  3f08a8:	21a02004 	movcs	r2, r4
  3f08ac:	ebfe0118 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  3f08b0:	e3500000 	cmp	r0, #0	; 0x0
  3f08b4:	00670004 	rsbeq	r0, r7, r4
  3f08b8:	e3500000 	cmp	r0, #0	; 0x0
  3f08bc:	b595300c 	ldrlt	r3, [r5, #12]
  3f08c0:	b1a0500a 	movlt	r5, sl
  3f08c4:	a5953008 	ldrge	r3, [r5, #8]
  3f08c8:	e3530000 	cmp	r3, #0	; 0x0
  3f08cc:	1affffed 	bne	3f0888 <_ZN10WorldTweak14SwitchSelectorEj+0x674>
  3f08d0:	e1a04006 	mov	r4, r6
  3f08d4:	e1540005 	cmp	r4, r5
  3f08d8:	e1a06005 	mov	r6, r5
  3f08dc:	0a000032 	beq	3f09ac <_ZN10WorldTweak14SwitchSelectorEj+0x798>
  3f08e0:	e5953010 	ldr	r3, [r5, #16]
  3f08e4:	e1a00008 	mov	r0, r8
  3f08e8:	e59dc000 	ldr	ip, [sp]
  3f08ec:	e1a01003 	mov	r1, r3
  3f08f0:	e513700c 	ldr	r7, [r3, #-12]
  3f08f4:	e59c5000 	ldr	r5, [ip]
  3f08f8:	e1570005 	cmp	r7, r5
  3f08fc:	31a02007 	movcc	r2, r7
  3f0900:	21a02005 	movcs	r2, r5
  3f0904:	ebfe0102 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  3f0908:	e3500000 	cmp	r0, #0	; 0x0
  3f090c:	00670005 	rsbeq	r0, r7, r5
  3f0910:	e3500000 	cmp	r0, #0	; 0x0
  3f0914:	ba000024 	blt	3f09ac <_ZN10WorldTweak14SwitchSelectorEj+0x798>
  3f0918:	e59d1000 	ldr	r1, [sp]
  3f091c:	e1590001 	cmp	r9, r1
  3f0920:	1a000076 	bne	3f0b00 <_ZN10WorldTweak14SwitchSelectorEj+0x8ec>
  3f0924:	e1540006 	cmp	r4, r6
  3f0928:	0a000009 	beq	3f0954 <_ZN10WorldTweak14SwitchSelectorEj+0x740>
  3f092c:	e59d0010 	ldr	r0, [sp, #16]
  3f0930:	ebfdff0b 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  3f0934:	e59d1010 	ldr	r1, [sp, #16]
  3f0938:	e1a02000 	mov	r2, r0
  3f093c:	e286001c 	add	r0, r6, #28	; 0x1c
  3f0940:	eb21fd10 	bl	c6fd88 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37c4c>
  3f0944:	e2860020 	add	r0, r6, #32	; 0x20
  3f0948:	e59d1074 	ldr	r1, [sp, #116]
  3f094c:	e3a02000 	mov	r2, #0	; 0x0
  3f0950:	eb21fd0c 	bl	c6fd88 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37c4c>
  3f0954:	e99d000c 	ldmib	sp, {r2, r3}
  3f0958:	e2822001 	add	r2, r2, #1	; 0x1
  3f095c:	e58d2004 	str	r2, [sp, #4]
  3f0960:	e352000a 	cmp	r2, #10	; 0xa
  3f0964:	e2833004 	add	r3, r3, #4	; 0x4
  3f0968:	e58d3008 	str	r3, [sp, #8]
  3f096c:	1afffe8a 	bne	3f039c <_ZN10WorldTweak14SwitchSelectorEj+0x188>
  3f0970:	e51f326c 	ldr	r3, [pc, #-620]	; 3f070c <_ZN10WorldTweak14SwitchSelectorEj+0x4f8>
  3f0974:	e59d406c 	ldr	r4, [sp, #108]
  3f0978:	e59d1084 	ldr	r1, [sp, #132]
  3f097c:	e7940003 	ldr	r0, [r4, r3]
  3f0980:	ebfffd9f 	bl	3f0004 <_ZN5World15UpdateSelectorsERKSs>
  3f0984:	e59d106c 	ldr	r1, [sp, #108]
  3f0988:	e59dc07c 	ldr	ip, [sp, #124]
  3f098c:	e59d223c 	ldr	r2, [sp, #572]
  3f0990:	e791300c 	ldr	r3, [r1, ip]
  3f0994:	e5933000 	ldr	r3, [r3]
  3f0998:	e1520003 	cmp	r2, r3
  3f099c:	1a000056 	bne	3f0afc <_ZN10WorldTweak14SwitchSelectorEj+0x8e8>
  3f09a0:	e28ddf91 	add	sp, sp, #580	; 0x244
  3f09a4:	ecbd8b02 	vldmia	sp!, {d8}
  3f09a8:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3f09ac:	e1a06004 	mov	r6, r4
  3f09b0:	eaffffd8 	b	3f0918 <_ZN10WorldTweak14SwitchSelectorEj+0x704>
  3f09b4:	e1a06004 	mov	r6, r4
  3f09b8:	eaffff78 	b	3f07a0 <_ZN10WorldTweak14SwitchSelectorEj+0x58c>
  3f09bc:	e1a06004 	mov	r6, r4
  3f09c0:	eafffeb7 	b	3f04a4 <_ZN10WorldTweak14SwitchSelectorEj+0x290>
  3f09c4:	e1a06004 	mov	r6, r4
  3f09c8:	eaffff18 	b	3f0630 <_ZN10WorldTweak14SwitchSelectorEj+0x41c>
  3f09cc:	e59d200c 	ldr	r2, [sp, #12]
  3f09d0:	e1a0100b 	mov	r1, fp
  3f09d4:	e59d0078 	ldr	r0, [sp, #120]
  3f09d8:	e592503c 	ldr	r5, [r2, #60]
  3f09dc:	e59d2080 	ldr	r2, [sp, #128]
  3f09e0:	e2855004 	add	r5, r5, #4	; 0x4
  3f09e4:	eb21f7cc 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  3f09e8:	e1a00005 	mov	r0, r5
  3f09ec:	e59d1078 	ldr	r1, [sp, #120]
  3f09f0:	eb0012a8 	bl	3f5498 <_ZNSt6vectorISsSaISsEE9push_backERKSs>
  3f09f4:	e59d50c0 	ldr	r5, [sp, #192]
  3f09f8:	e245500c 	sub	r5, r5, #12	; 0xc
  3f09fc:	e1550009 	cmp	r5, r9
  3f0a00:	0afffeac 	beq	3f04b8 <_ZN10WorldTweak14SwitchSelectorEj+0x2a4>
  3f0a04:	e2850008 	add	r0, r5, #8	; 0x8
  3f0a08:	e3e01000 	mvn	r1, #0	; 0x0
  3f0a0c:	eb224d33 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3f0a10:	e3500000 	cmp	r0, #0	; 0x0
  3f0a14:	cafffea7 	bgt	3f04b8 <_ZN10WorldTweak14SwitchSelectorEj+0x2a4>
  3f0a18:	e1a00005 	mov	r0, r5
  3f0a1c:	e28d1f42 	add	r1, sp, #264	; 0x108
  3f0a20:	eb21f553 	bl	c6df74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e38>
  3f0a24:	eafffea3 	b	3f04b8 <_ZN10WorldTweak14SwitchSelectorEj+0x2a4>
  3f0a28:	e59d200c 	ldr	r2, [sp, #12]
  3f0a2c:	e28d60b0 	add	r6, sp, #176	; 0xb0
  3f0a30:	e1a0100b 	mov	r1, fp
  3f0a34:	e1a00006 	mov	r0, r6
  3f0a38:	e592503c 	ldr	r5, [r2, #60]
  3f0a3c:	e28d20e8 	add	r2, sp, #232	; 0xe8
  3f0a40:	eb21f7b5 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  3f0a44:	e1a01006 	mov	r1, r6
  3f0a48:	e2855004 	add	r5, r5, #4	; 0x4
  3f0a4c:	e1a00005 	mov	r0, r5
  3f0a50:	eb001290 	bl	3f5498 <_ZNSt6vectorISsSaISsEE9push_backERKSs>
  3f0a54:	e59d50b0 	ldr	r5, [sp, #176]
  3f0a58:	e245500c 	sub	r5, r5, #12	; 0xc
  3f0a5c:	e1590005 	cmp	r9, r5
  3f0a60:	0affff53 	beq	3f07b4 <_ZN10WorldTweak14SwitchSelectorEj+0x5a0>
  3f0a64:	e2850008 	add	r0, r5, #8	; 0x8
  3f0a68:	e3e01000 	mvn	r1, #0	; 0x0
  3f0a6c:	eb224d1b 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3f0a70:	e3500000 	cmp	r0, #0	; 0x0
  3f0a74:	caffff4e 	bgt	3f07b4 <_ZN10WorldTweak14SwitchSelectorEj+0x5a0>
  3f0a78:	e1a00005 	mov	r0, r5
  3f0a7c:	e28d10e0 	add	r1, sp, #224	; 0xe0
  3f0a80:	eb21f53b 	bl	c6df74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e38>
  3f0a84:	eaffff4a 	b	3f07b4 <_ZN10WorldTweak14SwitchSelectorEj+0x5a0>
  3f0a88:	e59d80bc 	ldr	r8, [sp, #188]
  3f0a8c:	e1a05004 	mov	r5, r4
  3f0a90:	e248100c 	sub	r1, r8, #12	; 0xc
  3f0a94:	e58d1000 	str	r1, [sp]
  3f0a98:	eafffed3 	b	3f05ec <_ZN10WorldTweak14SwitchSelectorEj+0x3d8>
  3f0a9c:	e59d80ac 	ldr	r8, [sp, #172]
  3f0aa0:	e1a05004 	mov	r5, r4
  3f0aa4:	e248100c 	sub	r1, r8, #12	; 0xc
  3f0aa8:	e58d1000 	str	r1, [sp]
  3f0aac:	eaffff88 	b	3f08d4 <_ZN10WorldTweak14SwitchSelectorEj+0x6c0>
  3f0ab0:	e59d80c4 	ldr	r8, [sp, #196]
  3f0ab4:	e1a05004 	mov	r5, r4
  3f0ab8:	e248100c 	sub	r1, r8, #12	; 0xc
  3f0abc:	e58d1000 	str	r1, [sp]
  3f0ac0:	eafffe66 	b	3f0460 <_ZN10WorldTweak14SwitchSelectorEj+0x24c>
  3f0ac4:	e59d80b4 	ldr	r8, [sp, #180]
  3f0ac8:	e1a05004 	mov	r5, r4
  3f0acc:	e248100c 	sub	r1, r8, #12	; 0xc
  3f0ad0:	e58d1000 	str	r1, [sp]
  3f0ad4:	eaffff20 	b	3f075c <_ZN10WorldTweak14SwitchSelectorEj+0x548>
  3f0ad8:	e2810008 	add	r0, r1, #8	; 0x8
  3f0adc:	e3e01000 	mvn	r1, #0	; 0x0
  3f0ae0:	eb224cfe 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3f0ae4:	e3500000 	cmp	r0, #0	; 0x0
  3f0ae8:	cafffe70 	bgt	3f04b0 <_ZN10WorldTweak14SwitchSelectorEj+0x29c>
  3f0aec:	e59d0000 	ldr	r0, [sp]
  3f0af0:	e28d1f43 	add	r1, sp, #268	; 0x10c
  3f0af4:	eb21f51e 	bl	c6df74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e38>
  3f0af8:	eafffe6c 	b	3f04b0 <_ZN10WorldTweak14SwitchSelectorEj+0x29c>
  3f0afc:	ebfdffca 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  3f0b00:	e2810008 	add	r0, r1, #8	; 0x8
  3f0b04:	e3e01000 	mvn	r1, #0	; 0x0
  3f0b08:	eb224cf4 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3f0b0c:	e3500000 	cmp	r0, #0	; 0x0
  3f0b10:	caffff83 	bgt	3f0924 <_ZN10WorldTweak14SwitchSelectorEj+0x710>
  3f0b14:	e59d0000 	ldr	r0, [sp]
  3f0b18:	e28d10cc 	add	r1, sp, #204	; 0xcc
  3f0b1c:	eb21f514 	bl	c6df74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e38>
  3f0b20:	eaffff7f 	b	3f0924 <_ZN10WorldTweak14SwitchSelectorEj+0x710>
  3f0b24:	e2850008 	add	r0, r5, #8	; 0x8
  3f0b28:	e3e01000 	mvn	r1, #0	; 0x0
  3f0b2c:	eb224ceb 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3f0b30:	e3500000 	cmp	r0, #0	; 0x0
  3f0b34:	caffff44 	bgt	3f084c <_ZN10WorldTweak14SwitchSelectorEj+0x638>
  3f0b38:	e1a00005 	mov	r0, r5
  3f0b3c:	e28d10d4 	add	r1, sp, #212	; 0xd4
  3f0b40:	eb21f50b 	bl	c6df74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e38>
  3f0b44:	eaffff40 	b	3f084c <_ZN10WorldTweak14SwitchSelectorEj+0x638>
  3f0b48:	e2850008 	add	r0, r5, #8	; 0x8
  3f0b4c:	e3e01000 	mvn	r1, #0	; 0x0
  3f0b50:	eb224ce2 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3f0b54:	e3500000 	cmp	r0, #0	; 0x0
  3f0b58:	caffff37 	bgt	3f083c <_ZN10WorldTweak14SwitchSelectorEj+0x628>
  3f0b5c:	e1a00005 	mov	r0, r5
  3f0b60:	e28d10d8 	add	r1, sp, #216	; 0xd8
  3f0b64:	eb21f502 	bl	c6df74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e38>
  3f0b68:	eaffff33 	b	3f083c <_ZN10WorldTweak14SwitchSelectorEj+0x628>
  3f0b6c:	e2850008 	add	r0, r5, #8	; 0x8
  3f0b70:	e3e01000 	mvn	r1, #0	; 0x0
  3f0b74:	eb224cd9 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3f0b78:	e3500000 	cmp	r0, #0	; 0x0
  3f0b7c:	caffff2a 	bgt	3f082c <_ZN10WorldTweak14SwitchSelectorEj+0x618>
  3f0b80:	e1a00005 	mov	r0, r5
  3f0b84:	e28d10dc 	add	r1, sp, #220	; 0xdc
  3f0b88:	eb21f4f9 	bl	c6df74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e38>
  3f0b8c:	eaffff26 	b	3f082c <_ZN10WorldTweak14SwitchSelectorEj+0x618>
  3f0b90:	e2810008 	add	r0, r1, #8	; 0x8
  3f0b94:	e3e01000 	mvn	r1, #0	; 0x0
  3f0b98:	eb224cd0 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3f0b9c:	e3500000 	cmp	r0, #0	; 0x0
  3f0ba0:	caffff01 	bgt	3f07ac <_ZN10WorldTweak14SwitchSelectorEj+0x598>
  3f0ba4:	e59d0000 	ldr	r0, [sp]
  3f0ba8:	e28d10e4 	add	r1, sp, #228	; 0xe4
  3f0bac:	eb21f4f0 	bl	c6df74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e38>
  3f0bb0:	eafffefd 	b	3f07ac <_ZN10WorldTweak14SwitchSelectorEj+0x598>
  3f0bb4:	e2810008 	add	r0, r1, #8	; 0x8
  3f0bb8:	e3e01000 	mvn	r1, #0	; 0x0
  3f0bbc:	eb224cc7 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3f0bc0:	e3500000 	cmp	r0, #0	; 0x0
  3f0bc4:	cafffe9c 	bgt	3f063c <_ZN10WorldTweak14SwitchSelectorEj+0x428>
  3f0bc8:	e59d0000 	ldr	r0, [sp]
  3f0bcc:	e28d10f4 	add	r1, sp, #244	; 0xf4
  3f0bd0:	eb21f4e7 	bl	c6df74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e38>
  3f0bd4:	eafffe98 	b	3f063c <_ZN10WorldTweak14SwitchSelectorEj+0x428>
  3f0bd8:	e2850008 	add	r0, r5, #8	; 0x8
  3f0bdc:	e3e01000 	mvn	r1, #0	; 0x0
  3f0be0:	eb224cbe 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3f0be4:	e3500000 	cmp	r0, #0	; 0x0
  3f0be8:	cafffe58 	bgt	3f0550 <_ZN10WorldTweak14SwitchSelectorEj+0x33c>
  3f0bec:	e1a00005 	mov	r0, r5
  3f0bf0:	e28d10fc 	add	r1, sp, #252	; 0xfc
  3f0bf4:	eb21f4de 	bl	c6df74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e38>
  3f0bf8:	eafffe54 	b	3f0550 <_ZN10WorldTweak14SwitchSelectorEj+0x33c>
  3f0bfc:	e2850008 	add	r0, r5, #8	; 0x8
  3f0c00:	e3e01000 	mvn	r1, #0	; 0x0
  3f0c04:	eb224cb5 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3f0c08:	e3500000 	cmp	r0, #0	; 0x0
  3f0c0c:	cafffe4b 	bgt	3f0540 <_ZN10WorldTweak14SwitchSelectorEj+0x32c>
  3f0c10:	e1a00005 	mov	r0, r5
  3f0c14:	e28d1c01 	add	r1, sp, #256	; 0x100
  3f0c18:	eb21f4d5 	bl	c6df74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e38>
  3f0c1c:	eafffe47 	b	3f0540 <_ZN10WorldTweak14SwitchSelectorEj+0x32c>
  3f0c20:	e2850008 	add	r0, r5, #8	; 0x8
  3f0c24:	e3e01000 	mvn	r1, #0	; 0x0
  3f0c28:	eb224cac 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3f0c2c:	e3500000 	cmp	r0, #0	; 0x0
  3f0c30:	cafffe3e 	bgt	3f0530 <_ZN10WorldTweak14SwitchSelectorEj+0x31c>
  3f0c34:	e1a00005 	mov	r0, r5
  3f0c38:	e28d1f41 	add	r1, sp, #260	; 0x104
  3f0c3c:	eb21f4cc 	bl	c6df74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e38>
  3f0c40:	eafffe3a 	b	3f0530 <_ZN10WorldTweak14SwitchSelectorEj+0x31c>
