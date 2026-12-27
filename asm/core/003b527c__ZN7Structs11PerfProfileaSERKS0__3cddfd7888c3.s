/* _ZN7Structs11PerfProfileaSERKS0_
 * Structs::PerfProfile::operator=(Structs::PerfProfile const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19872
 * Address: 0x003b527c  Size: 0xd54
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Structs
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19872
 * Status: analysis listing
 */

003b527c <_ZN7Structs11PerfProfileaSERKS0_>:
  3b527c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3b5280:	e1a04000 	mov	r4, r0
  3b5284:	e1a05001 	mov	r5, r1
  3b5288:	e24dd054 	sub	sp, sp, #84	; 0x54
  3b528c:	eb0105dd 	bl	3f6a08 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EEaSERKS6_>
  3b5290:	e285100c 	add	r1, r5, #12	; 0xc
  3b5294:	e284000c 	add	r0, r4, #12	; 0xc
  3b5298:	e59fad28 	ldr	sl, [pc, #3368]	; 3b5fc8 <_ZN7Structs11PerfProfileaSERKS0_+0xd4c>
  3b529c:	eb0105d9 	bl	3f6a08 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EEaSERKS6_>
  3b52a0:	e2851018 	add	r1, r5, #24	; 0x18
  3b52a4:	e2840018 	add	r0, r4, #24	; 0x18
  3b52a8:	e08fa00a 	add	sl, pc, sl
  3b52ac:	eb0106c8 	bl	3f6dd4 <_ZNSt6vectorIi13GameAllocatorIiEEaSERKS2_>
  3b52b0:	e2840024 	add	r0, r4, #36	; 0x24
  3b52b4:	e2851024 	add	r1, r5, #36	; 0x24
  3b52b8:	eb0105d2 	bl	3f6a08 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EEaSERKS6_>
  3b52bc:	e5950030 	ldr	r0, [r5, #48]
  3b52c0:	e5943030 	ldr	r3, [r4, #48]
  3b52c4:	e1530000 	cmp	r3, r0
  3b52c8:	0a00000a 	beq	3b52f8 <_ZN7Structs11PerfProfileaSERKS0_+0x7c>
  3b52cc:	e28d602c 	add	r6, sp, #44	; 0x2c
  3b52d0:	e28d204c 	add	r2, sp, #76	; 0x4c
  3b52d4:	e1a01006 	mov	r1, r6
  3b52d8:	e240000c 	sub	r0, r0, #12	; 0xc
  3b52dc:	eb013f6f 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3b52e0:	e1a01006 	mov	r1, r6
  3b52e4:	e1a07000 	mov	r7, r0
  3b52e8:	e5940030 	ldr	r0, [r4, #48]
  3b52ec:	e240000c 	sub	r0, r0, #12	; 0xc
  3b52f0:	eb013f5a 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  3b52f4:	e5847030 	str	r7, [r4, #48]
  3b52f8:	e2851034 	add	r1, r5, #52	; 0x34
  3b52fc:	e2840034 	add	r0, r4, #52	; 0x34
  3b5300:	eb0106b3 	bl	3f6dd4 <_ZNSt6vectorIi13GameAllocatorIiEEaSERKS2_>
  3b5304:	e2840040 	add	r0, r4, #64	; 0x40
  3b5308:	e2851040 	add	r1, r5, #64	; 0x40
  3b530c:	eb0106b0 	bl	3f6dd4 <_ZNSt6vectorIi13GameAllocatorIiEEaSERKS2_>
  3b5310:	e595204c 	ldr	r2, [r5, #76]
  3b5314:	e5943050 	ldr	r3, [r4, #80]
  3b5318:	e584204c 	str	r2, [r4, #76]
  3b531c:	e5950050 	ldr	r0, [r5, #80]
  3b5320:	e1530000 	cmp	r3, r0
  3b5324:	0a00000a 	beq	3b5354 <_ZN7Structs11PerfProfileaSERKS0_+0xd8>
  3b5328:	e28d602c 	add	r6, sp, #44	; 0x2c
  3b532c:	e28d2048 	add	r2, sp, #72	; 0x48
  3b5330:	e1a01006 	mov	r1, r6
  3b5334:	e240000c 	sub	r0, r0, #12	; 0xc
  3b5338:	eb013f58 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3b533c:	e1a01006 	mov	r1, r6
  3b5340:	e1a07000 	mov	r7, r0
  3b5344:	e5940050 	ldr	r0, [r4, #80]
  3b5348:	e240000c 	sub	r0, r0, #12	; 0xc
  3b534c:	eb013f43 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  3b5350:	e5847050 	str	r7, [r4, #80]
  3b5354:	e5d53054 	ldrb	r3, [r5, #84]
  3b5358:	e2848078 	add	r8, r4, #120	; 0x78
  3b535c:	e2852078 	add	r2, r5, #120	; 0x78
  3b5360:	e1580002 	cmp	r8, r2
  3b5364:	e5c43054 	strb	r3, [r4, #84]
  3b5368:	e5953058 	ldr	r3, [r5, #88]
  3b536c:	e5843058 	str	r3, [r4, #88]
  3b5370:	e595305c 	ldr	r3, [r5, #92]
  3b5374:	e584305c 	str	r3, [r4, #92]
  3b5378:	e5953060 	ldr	r3, [r5, #96]
  3b537c:	e5843060 	str	r3, [r4, #96]
  3b5380:	edd57a19 	flds	s15, [r5, #100]
  3b5384:	edc47a19 	fsts	s15, [r4, #100]
  3b5388:	e5953068 	ldr	r3, [r5, #104]
  3b538c:	e5843068 	str	r3, [r4, #104]
  3b5390:	e595306c 	ldr	r3, [r5, #108]
  3b5394:	e584306c 	str	r3, [r4, #108]
  3b5398:	edd57a1c 	flds	s15, [r5, #112]
  3b539c:	edc47a1c 	fsts	s15, [r4, #112]
  3b53a0:	e5953074 	ldr	r3, [r5, #116]
  3b53a4:	e5843074 	str	r3, [r4, #116]
  3b53a8:	0a000096 	beq	3b5608 <_ZN7Structs11PerfProfileaSERKS0_+0x38c>
  3b53ac:	e595907c 	ldr	r9, [r5, #124]
  3b53b0:	e3066db7 	movw	r6, #28087	; 0x6db7
  3b53b4:	e5957078 	ldr	r7, [r5, #120]
  3b53b8:	e34b66db 	movt	r6, #46811	; 0xb6db
  3b53bc:	e5941080 	ldr	r1, [r4, #128]
  3b53c0:	e5943078 	ldr	r3, [r4, #120]
  3b53c4:	e0672009 	rsb	r2, r7, r9
  3b53c8:	e0633001 	rsb	r3, r3, r1
  3b53cc:	e1a02142 	asr	r2, r2, #2
  3b53d0:	e1a03143 	asr	r3, r3, #2
  3b53d4:	e0020296 	mul	r2, r6, r2
  3b53d8:	e0030396 	mul	r3, r6, r3
  3b53dc:	e1530002 	cmp	r3, r2
  3b53e0:	e58d2004 	str	r2, [sp, #4]
  3b53e4:	2a000137 	bcs	3b58c8 <_ZN7Structs11PerfProfileaSERKS0_+0x64c>
  3b53e8:	e3520000 	cmp	r2, #0	; 0x0
  3b53ec:	01a01002 	moveq	r1, r2
  3b53f0:	058d1008 	streq	r1, [sp, #8]
  3b53f4:	1a000291 	bne	3b5e40 <_ZN7Structs11PerfProfileaSERKS0_+0xbc4>
  3b53f8:	e1590007 	cmp	r9, r7
  3b53fc:	0a00005c 	beq	3b5574 <_ZN7Structs11PerfProfileaSERKS0_+0x2f8>
  3b5400:	e59f3bc4 	ldr	r3, [pc, #3012]	; 3b5fcc <_ZN7Structs11PerfProfileaSERKS0_+0xd50>
  3b5404:	e287701c 	add	r7, r7, #28	; 0x1c
  3b5408:	e59d6008 	ldr	r6, [sp, #8]
  3b540c:	e3a08000 	mov	r8, #0	; 0x0
  3b5410:	e58d4010 	str	r4, [sp, #16]
  3b5414:	e1a04003 	mov	r4, r3
  3b5418:	e28d1044 	add	r1, sp, #68	; 0x44
  3b541c:	e58d100c 	str	r1, [sp, #12]
  3b5420:	e3560000 	cmp	r6, #0	; 0x0
  3b5424:	0a00004d 	beq	3b5560 <_ZN7Structs11PerfProfileaSERKS0_+0x2e4>
  3b5428:	e517b01c 	ldr	fp, [r7, #-28]
  3b542c:	e24bb00c 	sub	fp, fp, #12	; 0xc
  3b5430:	e59b3008 	ldr	r3, [fp, #8]
  3b5434:	e3530000 	cmp	r3, #0	; 0x0
  3b5438:	ba000186 	blt	3b5a58 <_ZN7Structs11PerfProfileaSERKS0_+0x7dc>
  3b543c:	e79a3004 	ldr	r3, [sl, r4]
  3b5440:	e15b0003 	cmp	fp, r3
  3b5444:	1a0002ce 	bne	3b5f84 <_ZN7Structs11PerfProfileaSERKS0_+0xd08>
  3b5448:	e28b000c 	add	r0, fp, #12	; 0xc
  3b544c:	e5860000 	str	r0, [r6]
  3b5450:	e517b014 	ldr	fp, [r7, #-20]
  3b5454:	e5173018 	ldr	r3, [r7, #-24]
  3b5458:	e5868004 	str	r8, [r6, #4]
  3b545c:	e063b00b 	rsb	fp, r3, fp
  3b5460:	e5868008 	str	r8, [r6, #8]
  3b5464:	e586800c 	str	r8, [r6, #12]
  3b5468:	e1b0b14b 	asrs	fp, fp, #2
  3b546c:	01a0b008 	moveq	fp, r8
  3b5470:	01a00008 	moveq	r0, r8
  3b5474:	1a00016f 	bne	3b5a38 <_ZN7Structs11PerfProfileaSERKS0_+0x7bc>
  3b5478:	e5860004 	str	r0, [r6, #4]
  3b547c:	e080b00b 	add	fp, r0, fp
  3b5480:	e5860008 	str	r0, [r6, #8]
  3b5484:	e586b00c 	str	fp, [r6, #12]
  3b5488:	e5171018 	ldr	r1, [r7, #-24]
  3b548c:	e5172014 	ldr	r2, [r7, #-20]
  3b5490:	e1510002 	cmp	r1, r2
  3b5494:	0a00000e 	beq	3b54d4 <_ZN7Structs11PerfProfileaSERKS0_+0x258>
  3b5498:	e281c004 	add	ip, r1, #4	; 0x4
  3b549c:	e3a03000 	mov	r3, #0	; 0x0
  3b54a0:	e06cc002 	rsb	ip, ip, r2
  3b54a4:	e3ccc003 	bic	ip, ip, #3	; 0x3
  3b54a8:	e28cc004 	add	ip, ip, #4	; 0x4
  3b54ac:	e0802003 	add	r2, r0, r3
  3b54b0:	e3520000 	cmp	r2, #0	; 0x0
  3b54b4:	10812003 	addne	r2, r1, r3
  3b54b8:	1dd27a00 	fldsne	s15, [r2]
  3b54bc:	1e172a90 	fmrsne	r2, s15
  3b54c0:	17802003 	strne	r2, [r0, r3]
  3b54c4:	e2833004 	add	r3, r3, #4	; 0x4
  3b54c8:	e153000c 	cmp	r3, ip
  3b54cc:	1afffff6 	bne	3b54ac <_ZN7Structs11PerfProfileaSERKS0_+0x230>
  3b54d0:	e0800003 	add	r0, r0, r3
  3b54d4:	e5860008 	str	r0, [r6, #8]
  3b54d8:	e517b008 	ldr	fp, [r7, #-8]
  3b54dc:	e517300c 	ldr	r3, [r7, #-12]
  3b54e0:	e5868010 	str	r8, [r6, #16]
  3b54e4:	e063b00b 	rsb	fp, r3, fp
  3b54e8:	e5868014 	str	r8, [r6, #20]
  3b54ec:	e5868018 	str	r8, [r6, #24]
  3b54f0:	e1b0b14b 	asrs	fp, fp, #2
  3b54f4:	01a0b008 	moveq	fp, r8
  3b54f8:	01a00008 	moveq	r0, r8
  3b54fc:	1a000151 	bne	3b5a48 <_ZN7Structs11PerfProfileaSERKS0_+0x7cc>
  3b5500:	e5860010 	str	r0, [r6, #16]
  3b5504:	e080b00b 	add	fp, r0, fp
  3b5508:	e5860014 	str	r0, [r6, #20]
  3b550c:	e586b018 	str	fp, [r6, #24]
  3b5510:	e517100c 	ldr	r1, [r7, #-12]
  3b5514:	e5172008 	ldr	r2, [r7, #-8]
  3b5518:	e1510002 	cmp	r1, r2
  3b551c:	0a00000e 	beq	3b555c <_ZN7Structs11PerfProfileaSERKS0_+0x2e0>
  3b5520:	e281c004 	add	ip, r1, #4	; 0x4
  3b5524:	e3a03000 	mov	r3, #0	; 0x0
  3b5528:	e06cc002 	rsb	ip, ip, r2
  3b552c:	e3ccc003 	bic	ip, ip, #3	; 0x3
  3b5530:	e28cc004 	add	ip, ip, #4	; 0x4
  3b5534:	e0802003 	add	r2, r0, r3
  3b5538:	e3520000 	cmp	r2, #0	; 0x0
  3b553c:	10812003 	addne	r2, r1, r3
  3b5540:	1dd27a00 	fldsne	s15, [r2]
  3b5544:	1e172a90 	fmrsne	r2, s15
  3b5548:	17802003 	strne	r2, [r0, r3]
  3b554c:	e2833004 	add	r3, r3, #4	; 0x4
  3b5550:	e153000c 	cmp	r3, ip
  3b5554:	1afffff6 	bne	3b5534 <_ZN7Structs11PerfProfileaSERKS0_+0x2b8>
  3b5558:	e0800003 	add	r0, r0, r3
  3b555c:	e5860014 	str	r0, [r6, #20]
  3b5560:	e1590007 	cmp	r9, r7
  3b5564:	1286601c 	addne	r6, r6, #28	; 0x1c
  3b5568:	1287701c 	addne	r7, r7, #28	; 0x1c
  3b556c:	1affffab 	bne	3b5420 <_ZN7Structs11PerfProfileaSERKS0_+0x1a4>
  3b5570:	e59d4010 	ldr	r4, [sp, #16]
  3b5574:	e5946078 	ldr	r6, [r4, #120]
  3b5578:	e594807c 	ldr	r8, [r4, #124]
  3b557c:	e1a00006 	mov	r0, r6
  3b5580:	e1560008 	cmp	r6, r8
  3b5584:	0a000015 	beq	3b55e0 <_ZN7Structs11PerfProfileaSERKS0_+0x364>
  3b5588:	e59f3a3c 	ldr	r3, [pc, #2620]	; 3b5fcc <_ZN7Structs11PerfProfileaSERKS0_+0xd50>
  3b558c:	e79a9003 	ldr	r9, [sl, r3]
  3b5590:	e5963010 	ldr	r3, [r6, #16]
  3b5594:	e3a01000 	mov	r1, #0	; 0x0
  3b5598:	e1530001 	cmp	r3, r1
  3b559c:	e1a00003 	mov	r0, r3
  3b55a0:	0a000000 	beq	3b55a8 <_ZN7Structs11PerfProfileaSERKS0_+0x32c>
  3b55a4:	ebff5b75 	bl	38c380 <_Z10CustomFreePvi>
  3b55a8:	e5963004 	ldr	r3, [r6, #4]
  3b55ac:	e3a01000 	mov	r1, #0	; 0x0
  3b55b0:	e1530001 	cmp	r3, r1
  3b55b4:	e1a00003 	mov	r0, r3
  3b55b8:	0a000000 	beq	3b55c0 <_ZN7Structs11PerfProfileaSERKS0_+0x344>
  3b55bc:	ebff5b6f 	bl	38c380 <_Z10CustomFreePvi>
  3b55c0:	e5967000 	ldr	r7, [r6]
  3b55c4:	e286601c 	add	r6, r6, #28	; 0x1c
  3b55c8:	e247700c 	sub	r7, r7, #12	; 0xc
  3b55cc:	e1590007 	cmp	r9, r7
  3b55d0:	1a00026f 	bne	3b5f94 <_ZN7Structs11PerfProfileaSERKS0_+0xd18>
  3b55d4:	e1580006 	cmp	r8, r6
  3b55d8:	1affffec 	bne	3b5590 <_ZN7Structs11PerfProfileaSERKS0_+0x314>
  3b55dc:	e5940078 	ldr	r0, [r4, #120]
  3b55e0:	e3500000 	cmp	r0, #0	; 0x0
  3b55e4:	0a000001 	beq	3b55f0 <_ZN7Structs11PerfProfileaSERKS0_+0x374>
  3b55e8:	e3a01000 	mov	r1, #0	; 0x0
  3b55ec:	ebff5b63 	bl	38c380 <_Z10CustomFreePvi>
  3b55f0:	e59d1008 	ldr	r1, [sp, #8]
  3b55f4:	e59d2004 	ldr	r2, [sp, #4]
  3b55f8:	e5841078 	str	r1, [r4, #120]
  3b55fc:	e0813002 	add	r3, r1, r2
  3b5600:	e5843080 	str	r3, [r4, #128]
  3b5604:	e584307c 	str	r3, [r4, #124]
  3b5608:	e5953084 	ldr	r3, [r5, #132]
  3b560c:	e28400ac 	add	r0, r4, #172	; 0xac
  3b5610:	e28510ac 	add	r1, r5, #172	; 0xac
  3b5614:	e5843084 	str	r3, [r4, #132]
  3b5618:	e5953088 	ldr	r3, [r5, #136]
  3b561c:	e5843088 	str	r3, [r4, #136]
  3b5620:	e595308c 	ldr	r3, [r5, #140]
  3b5624:	e584308c 	str	r3, [r4, #140]
  3b5628:	e5953090 	ldr	r3, [r5, #144]
  3b562c:	e5843090 	str	r3, [r4, #144]
  3b5630:	e5953094 	ldr	r3, [r5, #148]
  3b5634:	e5843094 	str	r3, [r4, #148]
  3b5638:	e5953098 	ldr	r3, [r5, #152]
  3b563c:	e5843098 	str	r3, [r4, #152]
  3b5640:	e595309c 	ldr	r3, [r5, #156]
  3b5644:	e584309c 	str	r3, [r4, #156]
  3b5648:	e59530a0 	ldr	r3, [r5, #160]
  3b564c:	e58430a0 	str	r3, [r4, #160]
  3b5650:	e59530a4 	ldr	r3, [r5, #164]
  3b5654:	e58430a4 	str	r3, [r4, #164]
  3b5658:	e59530a8 	ldr	r3, [r5, #168]
  3b565c:	e58430a8 	str	r3, [r4, #168]
  3b5660:	eb0104e8 	bl	3f6a08 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EEaSERKS6_>
  3b5664:	e59520b8 	ldr	r2, [r5, #184]
  3b5668:	e59430c4 	ldr	r3, [r4, #196]
  3b566c:	e58420b8 	str	r2, [r4, #184]
  3b5670:	e59520bc 	ldr	r2, [r5, #188]
  3b5674:	e58420bc 	str	r2, [r4, #188]
  3b5678:	e59520c0 	ldr	r2, [r5, #192]
  3b567c:	e58420c0 	str	r2, [r4, #192]
  3b5680:	e59500c4 	ldr	r0, [r5, #196]
  3b5684:	e1530000 	cmp	r3, r0
  3b5688:	0a00000a 	beq	3b56b8 <_ZN7Structs11PerfProfileaSERKS0_+0x43c>
  3b568c:	e28d602c 	add	r6, sp, #44	; 0x2c
  3b5690:	e28d2034 	add	r2, sp, #52	; 0x34
  3b5694:	e1a01006 	mov	r1, r6
  3b5698:	e240000c 	sub	r0, r0, #12	; 0xc
  3b569c:	eb013e7f 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3b56a0:	e1a01006 	mov	r1, r6
  3b56a4:	e1a07000 	mov	r7, r0
  3b56a8:	e59400c4 	ldr	r0, [r4, #196]
  3b56ac:	e240000c 	sub	r0, r0, #12	; 0xc
  3b56b0:	eb013e6a 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  3b56b4:	e58470c4 	str	r7, [r4, #196]
  3b56b8:	e59530c8 	ldr	r3, [r5, #200]
  3b56bc:	e28460f0 	add	r6, r4, #240	; 0xf0
  3b56c0:	e28520f0 	add	r2, r5, #240	; 0xf0
  3b56c4:	e1560002 	cmp	r6, r2
  3b56c8:	e58430c8 	str	r3, [r4, #200]
  3b56cc:	e59530cc 	ldr	r3, [r5, #204]
  3b56d0:	e58430cc 	str	r3, [r4, #204]
  3b56d4:	edd57a34 	flds	s15, [r5, #208]
  3b56d8:	edc47a34 	fsts	s15, [r4, #208]
  3b56dc:	e59530d4 	ldr	r3, [r5, #212]
  3b56e0:	e58430d4 	str	r3, [r4, #212]
  3b56e4:	edd57a36 	flds	s15, [r5, #216]
  3b56e8:	edc47a36 	fsts	s15, [r4, #216]
  3b56ec:	e59530dc 	ldr	r3, [r5, #220]
  3b56f0:	e58430dc 	str	r3, [r4, #220]
  3b56f4:	e59530e0 	ldr	r3, [r5, #224]
  3b56f8:	e58430e0 	str	r3, [r4, #224]
  3b56fc:	e59530e4 	ldr	r3, [r5, #228]
  3b5700:	e58430e4 	str	r3, [r4, #228]
  3b5704:	e59530e8 	ldr	r3, [r5, #232]
  3b5708:	e58430e8 	str	r3, [r4, #232]
  3b570c:	e59530ec 	ldr	r3, [r5, #236]
  3b5710:	e58430ec 	str	r3, [r4, #236]
  3b5714:	0a000043 	beq	3b5828 <_ZN7Structs11PerfProfileaSERKS0_+0x5ac>
  3b5718:	e59530f4 	ldr	r3, [r5, #244]
  3b571c:	e59580f0 	ldr	r8, [r5, #240]
  3b5720:	e59400f8 	ldr	r0, [r4, #248]
  3b5724:	e59420f0 	ldr	r2, [r4, #240]
  3b5728:	e0681003 	rsb	r1, r8, r3
  3b572c:	e0622000 	rsb	r2, r2, r0
  3b5730:	e1a011c1 	asr	r1, r1, #3
  3b5734:	e58d1004 	str	r1, [sp, #4]
  3b5738:	e15101c2 	cmp	r1, r2, asr #3
  3b573c:	9a0000ca 	bls	3b5a6c <_ZN7Structs11PerfProfileaSERKS0_+0x7f0>
  3b5740:	e3510000 	cmp	r1, #0	; 0x0
  3b5744:	01a07001 	moveq	r7, r1
  3b5748:	1a000106 	bne	3b5b68 <_ZN7Structs11PerfProfileaSERKS0_+0x8ec>
  3b574c:	e1530008 	cmp	r3, r8
  3b5750:	0a00001c 	beq	3b57c8 <_ZN7Structs11PerfProfileaSERKS0_+0x54c>
  3b5754:	e59fc870 	ldr	ip, [pc, #2160]	; 3b5fcc <_ZN7Structs11PerfProfileaSERKS0_+0xd50>
  3b5758:	e3a06000 	mov	r6, #0	; 0x0
  3b575c:	e58d5010 	str	r5, [sp, #16]
  3b5760:	e1a05003 	mov	r5, r3
  3b5764:	e1a0900c 	mov	r9, ip
  3b5768:	e28d1030 	add	r1, sp, #48	; 0x30
  3b576c:	e58d400c 	str	r4, [sp, #12]
  3b5770:	e58d1008 	str	r1, [sp, #8]
  3b5774:	e0974006 	adds	r4, r7, r6
  3b5778:	0a00000c 	beq	3b57b0 <_ZN7Structs11PerfProfileaSERKS0_+0x534>
  3b577c:	e798b006 	ldr	fp, [r8, r6]
  3b5780:	e24bb00c 	sub	fp, fp, #12	; 0xc
  3b5784:	e59b3008 	ldr	r3, [fp, #8]
  3b5788:	e3530000 	cmp	r3, #0	; 0x0
  3b578c:	ba000048 	blt	3b58b4 <_ZN7Structs11PerfProfileaSERKS0_+0x638>
  3b5790:	e79a3009 	ldr	r3, [sl, r9]
  3b5794:	e15b0003 	cmp	fp, r3
  3b5798:	1a000206 	bne	3b5fb8 <_ZN7Structs11PerfProfileaSERKS0_+0xd3c>
  3b579c:	e28b000c 	add	r0, fp, #12	; 0xc
  3b57a0:	e0883006 	add	r3, r8, r6
  3b57a4:	e7870006 	str	r0, [r7, r6]
  3b57a8:	e5933004 	ldr	r3, [r3, #4]
  3b57ac:	e5843004 	str	r3, [r4, #4]
  3b57b0:	e2866008 	add	r6, r6, #8	; 0x8
  3b57b4:	e0883006 	add	r3, r8, r6
  3b57b8:	e1550003 	cmp	r5, r3
  3b57bc:	1affffec 	bne	3b5774 <_ZN7Structs11PerfProfileaSERKS0_+0x4f8>
  3b57c0:	e59d400c 	ldr	r4, [sp, #12]
  3b57c4:	e59d5010 	ldr	r5, [sp, #16]
  3b57c8:	e59460f0 	ldr	r6, [r4, #240]
  3b57cc:	e59490f4 	ldr	r9, [r4, #244]
  3b57d0:	e1a00006 	mov	r0, r6
  3b57d4:	e1560009 	cmp	r6, r9
  3b57d8:	0a000009 	beq	3b5804 <_ZN7Structs11PerfProfileaSERKS0_+0x588>
  3b57dc:	e59f37e8 	ldr	r3, [pc, #2024]	; 3b5fcc <_ZN7Structs11PerfProfileaSERKS0_+0xd50>
  3b57e0:	e79aa003 	ldr	sl, [sl, r3]
  3b57e4:	e5968000 	ldr	r8, [r6]
  3b57e8:	e2866008 	add	r6, r6, #8	; 0x8
  3b57ec:	e248800c 	sub	r8, r8, #12	; 0xc
  3b57f0:	e158000a 	cmp	r8, sl
  3b57f4:	1a0001c9 	bne	3b5f20 <_ZN7Structs11PerfProfileaSERKS0_+0xca4>
  3b57f8:	e1590006 	cmp	r9, r6
  3b57fc:	1afffff8 	bne	3b57e4 <_ZN7Structs11PerfProfileaSERKS0_+0x568>
  3b5800:	e59400f0 	ldr	r0, [r4, #240]
  3b5804:	e3500000 	cmp	r0, #0	; 0x0
  3b5808:	0a000001 	beq	3b5814 <_ZN7Structs11PerfProfileaSERKS0_+0x598>
  3b580c:	e3a01000 	mov	r1, #0	; 0x0
  3b5810:	ebff5ada 	bl	38c380 <_Z10CustomFreePvi>
  3b5814:	e59d2004 	ldr	r2, [sp, #4]
  3b5818:	e58470f0 	str	r7, [r4, #240]
  3b581c:	e0873002 	add	r3, r7, r2
  3b5820:	e58430f8 	str	r3, [r4, #248]
  3b5824:	e58430f4 	str	r3, [r4, #244]
  3b5828:	e59530fc 	ldr	r3, [r5, #252]
  3b582c:	e1a00004 	mov	r0, r4
  3b5830:	e58430fc 	str	r3, [r4, #252]
  3b5834:	edd57a40 	flds	s15, [r5, #256]
  3b5838:	edc47a40 	fsts	s15, [r4, #256]
  3b583c:	edd57a41 	flds	s15, [r5, #260]
  3b5840:	edc47a41 	fsts	s15, [r4, #260]
  3b5844:	e5d53108 	ldrb	r3, [r5, #264]
  3b5848:	e5c43108 	strb	r3, [r4, #264]
  3b584c:	e5d53109 	ldrb	r3, [r5, #265]
  3b5850:	e5c43109 	strb	r3, [r4, #265]
  3b5854:	e5d5310a 	ldrb	r3, [r5, #266]
  3b5858:	e5c4310a 	strb	r3, [r4, #266]
  3b585c:	e5d5310b 	ldrb	r3, [r5, #267]
  3b5860:	e5c4310b 	strb	r3, [r4, #267]
  3b5864:	e5d5310c 	ldrb	r3, [r5, #268]
  3b5868:	e5c4310c 	strb	r3, [r4, #268]
  3b586c:	e5d5310d 	ldrb	r3, [r5, #269]
  3b5870:	e5c4310d 	strb	r3, [r4, #269]
  3b5874:	e5d5310e 	ldrb	r3, [r5, #270]
  3b5878:	e5c4310e 	strb	r3, [r4, #270]
  3b587c:	e5d5310f 	ldrb	r3, [r5, #271]
  3b5880:	e5c4310f 	strb	r3, [r4, #271]
  3b5884:	e5d53110 	ldrb	r3, [r5, #272]
  3b5888:	e5c43110 	strb	r3, [r4, #272]
  3b588c:	e5953114 	ldr	r3, [r5, #276]
  3b5890:	e5843114 	str	r3, [r4, #276]
  3b5894:	edd57a46 	flds	s15, [r5, #280]
  3b5898:	edc47a46 	fsts	s15, [r4, #280]
  3b589c:	edd57a47 	flds	s15, [r5, #284]
  3b58a0:	edc47a47 	fsts	s15, [r4, #284]
  3b58a4:	edd57a48 	flds	s15, [r5, #288]
  3b58a8:	edc47a48 	fsts	s15, [r4, #288]
  3b58ac:	e28dd054 	add	sp, sp, #84	; 0x54
  3b58b0:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3b58b4:	e1a0000b 	mov	r0, fp
  3b58b8:	e59d1008 	ldr	r1, [sp, #8]
  3b58bc:	e3a02000 	mov	r2, #0	; 0x0
  3b58c0:	eb01533e 	bl	40a5c0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep8_M_cloneERKS2_j>
  3b58c4:	eaffffb5 	b	3b57a0 <_ZN7Structs11PerfProfileaSERKS0_+0x524>
  3b58c8:	e1a00008 	mov	r0, r8
  3b58cc:	eb0102cb 	bl	3f6400 <_ZNKSt6vectorIN7Structs12ALodOverrideE13GameAllocatorIS1_EE4sizeEv>
  3b58d0:	e59d3004 	ldr	r3, [sp, #4]
  3b58d4:	e1500003 	cmp	r0, r3
  3b58d8:	3a0000ee 	bcc	3b5c98 <_ZN7Structs11PerfProfileaSERKS0_+0xa1c>
  3b58dc:	e5952078 	ldr	r2, [r5, #120]
  3b58e0:	e595307c 	ldr	r3, [r5, #124]
  3b58e4:	e5947078 	ldr	r7, [r4, #120]
  3b58e8:	e0623003 	rsb	r3, r2, r3
  3b58ec:	e1a03143 	asr	r3, r3, #2
  3b58f0:	e0030396 	mul	r3, r6, r3
  3b58f4:	e3530000 	cmp	r3, #0	; 0x0
  3b58f8:	e58d3010 	str	r3, [sp, #16]
  3b58fc:	da00002d 	ble	3b59b8 <_ZN7Structs11PerfProfileaSERKS0_+0x73c>
  3b5900:	e59f16c4 	ldr	r1, [pc, #1732]	; 3b5fcc <_ZN7Structs11PerfProfileaSERKS0_+0xd50>
  3b5904:	e3a06000 	mov	r6, #0	; 0x0
  3b5908:	e58d4018 	str	r4, [sp, #24]
  3b590c:	e1a04003 	mov	r4, r3
  3b5910:	e58da008 	str	sl, [sp, #8]
  3b5914:	e1a0a002 	mov	sl, r2
  3b5918:	e58d100c 	str	r1, [sp, #12]
  3b591c:	e28d102c 	add	r1, sp, #44	; 0x2c
  3b5920:	e58d501c 	str	r5, [sp, #28]
  3b5924:	e58d1014 	str	r1, [sp, #20]
  3b5928:	e7972006 	ldr	r2, [r7, r6]
  3b592c:	e08a5006 	add	r5, sl, r6
  3b5930:	e79ab006 	ldr	fp, [sl, r6]
  3b5934:	e0878006 	add	r8, r7, r6
  3b5938:	e152000b 	cmp	r2, fp
  3b593c:	0a00000d 	beq	3b5978 <_ZN7Structs11PerfProfileaSERKS0_+0x6fc>
  3b5940:	e24bb00c 	sub	fp, fp, #12	; 0xc
  3b5944:	e59b3008 	ldr	r3, [fp, #8]
  3b5948:	e3530000 	cmp	r3, #0	; 0x0
  3b594c:	ba000131 	blt	3b5e18 <_ZN7Structs11PerfProfileaSERKS0_+0xb9c>
  3b5950:	e59d1008 	ldr	r1, [sp, #8]
  3b5954:	e59d300c 	ldr	r3, [sp, #12]
  3b5958:	e7919003 	ldr	r9, [r1, r3]
  3b595c:	e15b0009 	cmp	fp, r9
  3b5960:	1a000148 	bne	3b5e88 <_ZN7Structs11PerfProfileaSERKS0_+0xc0c>
  3b5964:	e28b300c 	add	r3, fp, #12	; 0xc
  3b5968:	e242b00c 	sub	fp, r2, #12	; 0xc
  3b596c:	e15b0009 	cmp	fp, r9
  3b5970:	1a000155 	bne	3b5ecc <_ZN7Structs11PerfProfileaSERKS0_+0xc50>
  3b5974:	e7873006 	str	r3, [r7, r6]
  3b5978:	e2851004 	add	r1, r5, #4	; 0x4
  3b597c:	e2880004 	add	r0, r8, #4	; 0x4
  3b5980:	eb0174c2 	bl	412c90 <_ZNSt6vectorIf13GameAllocatorIfEEaSERKS2_>
  3b5984:	e2880010 	add	r0, r8, #16	; 0x10
  3b5988:	e2851010 	add	r1, r5, #16	; 0x10
  3b598c:	e286601c 	add	r6, r6, #28	; 0x1c
  3b5990:	eb0174be 	bl	412c90 <_ZNSt6vectorIf13GameAllocatorIfEEaSERKS2_>
  3b5994:	e2544001 	subs	r4, r4, #1	; 0x1
  3b5998:	1affffe2 	bne	3b5928 <_ZN7Structs11PerfProfileaSERKS0_+0x6ac>
  3b599c:	e59d2010 	ldr	r2, [sp, #16]
  3b59a0:	e59d4018 	ldr	r4, [sp, #24]
  3b59a4:	e59d501c 	ldr	r5, [sp, #28]
  3b59a8:	e1a03282 	lsl	r3, r2, #5
  3b59ac:	e59da008 	ldr	sl, [sp, #8]
  3b59b0:	e0433102 	sub	r3, r3, r2, lsl #2
  3b59b4:	e0877003 	add	r7, r7, r3
  3b59b8:	e594807c 	ldr	r8, [r4, #124]
  3b59bc:	e1580007 	cmp	r8, r7
  3b59c0:	0a00012a 	beq	3b5e70 <_ZN7Structs11PerfProfileaSERKS0_+0xbf4>
  3b59c4:	e59f3600 	ldr	r3, [pc, #1536]	; 3b5fcc <_ZN7Structs11PerfProfileaSERKS0_+0xd50>
  3b59c8:	e79a9003 	ldr	r9, [sl, r3]
  3b59cc:	e5973010 	ldr	r3, [r7, #16]
  3b59d0:	e3a01000 	mov	r1, #0	; 0x0
  3b59d4:	e1530001 	cmp	r3, r1
  3b59d8:	e1a00003 	mov	r0, r3
  3b59dc:	0a000000 	beq	3b59e4 <_ZN7Structs11PerfProfileaSERKS0_+0x768>
  3b59e0:	ebff5a66 	bl	38c380 <_Z10CustomFreePvi>
  3b59e4:	e5973004 	ldr	r3, [r7, #4]
  3b59e8:	e3a01000 	mov	r1, #0	; 0x0
  3b59ec:	e1530001 	cmp	r3, r1
  3b59f0:	e1a00003 	mov	r0, r3
  3b59f4:	0a000000 	beq	3b59fc <_ZN7Structs11PerfProfileaSERKS0_+0x780>
  3b59f8:	ebff5a60 	bl	38c380 <_Z10CustomFreePvi>
  3b59fc:	e5976000 	ldr	r6, [r7]
  3b5a00:	e287701c 	add	r7, r7, #28	; 0x1c
  3b5a04:	e246600c 	sub	r6, r6, #12	; 0xc
  3b5a08:	e1560009 	cmp	r6, r9
  3b5a0c:	1a00014c 	bne	3b5f44 <_ZN7Structs11PerfProfileaSERKS0_+0xcc8>
  3b5a10:	e1580007 	cmp	r8, r7
  3b5a14:	1affffec 	bne	3b59cc <_ZN7Structs11PerfProfileaSERKS0_+0x750>
  3b5a18:	e59d2004 	ldr	r2, [sp, #4]
  3b5a1c:	e59d1004 	ldr	r1, [sp, #4]
  3b5a20:	e1a03282 	lsl	r3, r2, #5
  3b5a24:	e5942078 	ldr	r2, [r4, #120]
  3b5a28:	e0433101 	sub	r3, r3, r1, lsl #2
  3b5a2c:	e0823003 	add	r3, r2, r3
  3b5a30:	e584307c 	str	r3, [r4, #124]
  3b5a34:	eafffef3 	b	3b5608 <_ZN7Structs11PerfProfileaSERKS0_+0x38c>
  3b5a38:	e1a0b10b 	lsl	fp, fp, #2
  3b5a3c:	e1a0000b 	mov	r0, fp
  3b5a40:	ebff5a48 	bl	38c368 <_Z11CustomAllocj>
  3b5a44:	eafffe8b 	b	3b5478 <_ZN7Structs11PerfProfileaSERKS0_+0x1fc>
  3b5a48:	e1a0b10b 	lsl	fp, fp, #2
  3b5a4c:	e1a0000b 	mov	r0, fp
  3b5a50:	ebff5a44 	bl	38c368 <_Z11CustomAllocj>
  3b5a54:	eafffea9 	b	3b5500 <_ZN7Structs11PerfProfileaSERKS0_+0x284>
  3b5a58:	e1a0000b 	mov	r0, fp
  3b5a5c:	e59d100c 	ldr	r1, [sp, #12]
  3b5a60:	e3a02000 	mov	r2, #0	; 0x0
  3b5a64:	eb0152d5 	bl	40a5c0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep8_M_cloneERKS2_j>
  3b5a68:	eafffe77 	b	3b544c <_ZN7Structs11PerfProfileaSERKS0_+0x1d0>
  3b5a6c:	e1a00006 	mov	r0, r6
  3b5a70:	eb01026a 	bl	3f6420 <_ZNKSt6vectorIN7Structs8ATexInfoE13GameAllocatorIS1_EE4sizeEv>
  3b5a74:	e59d3004 	ldr	r3, [sp, #4]
  3b5a78:	e1500003 	cmp	r0, r3
  3b5a7c:	3a000042 	bcc	3b5b8c <_ZN7Structs11PerfProfileaSERKS0_+0x910>
  3b5a80:	e59580f0 	ldr	r8, [r5, #240]
  3b5a84:	e59530f4 	ldr	r3, [r5, #244]
  3b5a88:	e59470f0 	ldr	r7, [r4, #240]
  3b5a8c:	e0683003 	rsb	r3, r8, r3
  3b5a90:	e1a031c3 	asr	r3, r3, #3
  3b5a94:	e58d3008 	str	r3, [sp, #8]
  3b5a98:	e3530000 	cmp	r3, #0	; 0x0
  3b5a9c:	da000021 	ble	3b5b28 <_ZN7Structs11PerfProfileaSERKS0_+0x8ac>
  3b5aa0:	e59fc524 	ldr	ip, [pc, #1316]	; 3b5fcc <_ZN7Structs11PerfProfileaSERKS0_+0xd50>
  3b5aa4:	e3a06000 	mov	r6, #0	; 0x0
  3b5aa8:	e58d4010 	str	r4, [sp, #16]
  3b5aac:	e1a04003 	mov	r4, r3
  3b5ab0:	e28d102c 	add	r1, sp, #44	; 0x2c
  3b5ab4:	e58d5014 	str	r5, [sp, #20]
  3b5ab8:	e58d100c 	str	r1, [sp, #12]
  3b5abc:	e7979006 	ldr	r9, [r7, r6]
  3b5ac0:	e798b006 	ldr	fp, [r8, r6]
  3b5ac4:	e159000b 	cmp	r9, fp
  3b5ac8:	0a00000b 	beq	3b5afc <_ZN7Structs11PerfProfileaSERKS0_+0x880>
  3b5acc:	e24bb00c 	sub	fp, fp, #12	; 0xc
  3b5ad0:	e59b3008 	ldr	r3, [fp, #8]
  3b5ad4:	e3530000 	cmp	r3, #0	; 0x0
  3b5ad8:	ba0000c4 	blt	3b5df0 <_ZN7Structs11PerfProfileaSERKS0_+0xb74>
  3b5adc:	e79a500c 	ldr	r5, [sl, ip]
  3b5ae0:	e15b0005 	cmp	fp, r5
  3b5ae4:	1a00011f 	bne	3b5f68 <_ZN7Structs11PerfProfileaSERKS0_+0xcec>
  3b5ae8:	e28bb00c 	add	fp, fp, #12	; 0xc
  3b5aec:	e249900c 	sub	r9, r9, #12	; 0xc
  3b5af0:	e1590005 	cmp	r9, r5
  3b5af4:	1a0000e8 	bne	3b5e9c <_ZN7Structs11PerfProfileaSERKS0_+0xc20>
  3b5af8:	e787b006 	str	fp, [r7, r6]
  3b5afc:	e0882006 	add	r2, r8, r6
  3b5b00:	e0873006 	add	r3, r7, r6
  3b5b04:	e2544001 	subs	r4, r4, #1	; 0x1
  3b5b08:	e2866008 	add	r6, r6, #8	; 0x8
  3b5b0c:	e5922004 	ldr	r2, [r2, #4]
  3b5b10:	e5832004 	str	r2, [r3, #4]
  3b5b14:	1affffe8 	bne	3b5abc <_ZN7Structs11PerfProfileaSERKS0_+0x840>
  3b5b18:	e59d2008 	ldr	r2, [sp, #8]
  3b5b1c:	e59d4010 	ldr	r4, [sp, #16]
  3b5b20:	e59d5014 	ldr	r5, [sp, #20]
  3b5b24:	e0877182 	add	r7, r7, r2, lsl #3
  3b5b28:	e59480f4 	ldr	r8, [r4, #244]
  3b5b2c:	e1580007 	cmp	r8, r7
  3b5b30:	0a0000ca 	beq	3b5e60 <_ZN7Structs11PerfProfileaSERKS0_+0xbe4>
  3b5b34:	e59f3490 	ldr	r3, [pc, #1168]	; 3b5fcc <_ZN7Structs11PerfProfileaSERKS0_+0xd50>
  3b5b38:	e79aa003 	ldr	sl, [sl, r3]
  3b5b3c:	e5976000 	ldr	r6, [r7]
  3b5b40:	e2877008 	add	r7, r7, #8	; 0x8
  3b5b44:	e246600c 	sub	r6, r6, #12	; 0xc
  3b5b48:	e156000a 	cmp	r6, sl
  3b5b4c:	1a0000ea 	bne	3b5efc <_ZN7Structs11PerfProfileaSERKS0_+0xc80>
  3b5b50:	e1580007 	cmp	r8, r7
  3b5b54:	1afffff8 	bne	3b5b3c <_ZN7Structs11PerfProfileaSERKS0_+0x8c0>
  3b5b58:	e59d2004 	ldr	r2, [sp, #4]
  3b5b5c:	e59430f0 	ldr	r3, [r4, #240]
  3b5b60:	e0833182 	add	r3, r3, r2, lsl #3
  3b5b64:	eaffff2e 	b	3b5824 <_ZN7Structs11PerfProfileaSERKS0_+0x5a8>
  3b5b68:	e59d2004 	ldr	r2, [sp, #4]
  3b5b6c:	e58d3000 	str	r3, [sp]
  3b5b70:	e1a02182 	lsl	r2, r2, #3
  3b5b74:	e58d2004 	str	r2, [sp, #4]
  3b5b78:	e1a00002 	mov	r0, r2
  3b5b7c:	ebff59f9 	bl	38c368 <_Z11CustomAllocj>
  3b5b80:	e59d3000 	ldr	r3, [sp]
  3b5b84:	e1a07000 	mov	r7, r0
  3b5b88:	eafffeef 	b	3b574c <_ZN7Structs11PerfProfileaSERKS0_+0x4d0>
  3b5b8c:	e1a00006 	mov	r0, r6
  3b5b90:	e595a0f0 	ldr	sl, [r5, #240]
  3b5b94:	eb010221 	bl	3f6420 <_ZNKSt6vectorIN7Structs8ATexInfoE13GameAllocatorIS1_EE4sizeEv>
  3b5b98:	e59480f0 	ldr	r8, [r4, #240]
  3b5b9c:	e7bc9050 	sbfx	r9, r0, #0, #29
  3b5ba0:	e3590000 	cmp	r9, #0	; 0x0
  3b5ba4:	da00001c 	ble	3b5c1c <_ZN7Structs11PerfProfileaSERKS0_+0x9a0>
  3b5ba8:	e28d3028 	add	r3, sp, #40	; 0x28
  3b5bac:	e58d400c 	str	r4, [sp, #12]
  3b5bb0:	e3a07000 	mov	r7, #0	; 0x0
  3b5bb4:	e28db02c 	add	fp, sp, #44	; 0x2c
  3b5bb8:	e1a04003 	mov	r4, r3
  3b5bbc:	e58d6008 	str	r6, [sp, #8]
  3b5bc0:	e79a3007 	ldr	r3, [sl, r7]
  3b5bc4:	e1a0100b 	mov	r1, fp
  3b5bc8:	e798c007 	ldr	ip, [r8, r7]
  3b5bcc:	e1a02004 	mov	r2, r4
  3b5bd0:	e243000c 	sub	r0, r3, #12	; 0xc
  3b5bd4:	e15c0003 	cmp	ip, r3
  3b5bd8:	0a000006 	beq	3b5bf8 <_ZN7Structs11PerfProfileaSERKS0_+0x97c>
  3b5bdc:	eb013d2f 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3b5be0:	e1a0100b 	mov	r1, fp
  3b5be4:	e1a06000 	mov	r6, r0
  3b5be8:	e7980007 	ldr	r0, [r8, r7]
  3b5bec:	e240000c 	sub	r0, r0, #12	; 0xc
  3b5bf0:	eb013d1a 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  3b5bf4:	e7886007 	str	r6, [r8, r7]
  3b5bf8:	e08a2007 	add	r2, sl, r7
  3b5bfc:	e0883007 	add	r3, r8, r7
  3b5c00:	e2599001 	subs	r9, r9, #1	; 0x1
  3b5c04:	e2877008 	add	r7, r7, #8	; 0x8
  3b5c08:	e5922004 	ldr	r2, [r2, #4]
  3b5c0c:	e5832004 	str	r2, [r3, #4]
  3b5c10:	1affffea 	bne	3b5bc0 <_ZN7Structs11PerfProfileaSERKS0_+0x944>
  3b5c14:	e59d6008 	ldr	r6, [sp, #8]
  3b5c18:	e59d400c 	ldr	r4, [sp, #12]
  3b5c1c:	e1a00006 	mov	r0, r6
  3b5c20:	e59580f0 	ldr	r8, [r5, #240]
  3b5c24:	eb0101fd 	bl	3f6420 <_ZNKSt6vectorIN7Structs8ATexInfoE13GameAllocatorIS1_EE4sizeEv>
  3b5c28:	e595b0f4 	ldr	fp, [r5, #244]
  3b5c2c:	e594a0f4 	ldr	sl, [r4, #244]
  3b5c30:	e0888180 	add	r8, r8, r0, lsl #3
  3b5c34:	e158000b 	cmp	r8, fp
  3b5c38:	0a000088 	beq	3b5e60 <_ZN7Structs11PerfProfileaSERKS0_+0xbe4>
  3b5c3c:	e3a06000 	mov	r6, #0	; 0x0
  3b5c40:	e28d9020 	add	r9, sp, #32	; 0x20
  3b5c44:	e28d7024 	add	r7, sp, #36	; 0x24
  3b5c48:	e58d4008 	str	r4, [sp, #8]
  3b5c4c:	e58d500c 	str	r5, [sp, #12]
  3b5c50:	e09a5006 	adds	r5, sl, r6
  3b5c54:	e1a04008 	mov	r4, r8
  3b5c58:	e1a01009 	mov	r1, r9
  3b5c5c:	e1a02007 	mov	r2, r7
  3b5c60:	0a000005 	beq	3b5c7c <_ZN7Structs11PerfProfileaSERKS0_+0xa00>
  3b5c64:	e7b40006 	ldr	r0, [r4, r6]!
  3b5c68:	e240000c 	sub	r0, r0, #12	; 0xc
  3b5c6c:	eb013d0b 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3b5c70:	e78a0006 	str	r0, [sl, r6]
  3b5c74:	e5943004 	ldr	r3, [r4, #4]
  3b5c78:	e5853004 	str	r3, [r5, #4]
  3b5c7c:	e2866008 	add	r6, r6, #8	; 0x8
  3b5c80:	e0883006 	add	r3, r8, r6
  3b5c84:	e15b0003 	cmp	fp, r3
  3b5c88:	1afffff0 	bne	3b5c50 <_ZN7Structs11PerfProfileaSERKS0_+0x9d4>
  3b5c8c:	e59d4008 	ldr	r4, [sp, #8]
  3b5c90:	e59d500c 	ldr	r5, [sp, #12]
  3b5c94:	eaffffaf 	b	3b5b58 <_ZN7Structs11PerfProfileaSERKS0_+0x8dc>
  3b5c98:	e1a00008 	mov	r0, r8
  3b5c9c:	e5959078 	ldr	r9, [r5, #120]
  3b5ca0:	eb0101d6 	bl	3f6400 <_ZNKSt6vectorIN7Structs12ALodOverrideE13GameAllocatorIS1_EE4sizeEv>
  3b5ca4:	e5947078 	ldr	r7, [r4, #120]
  3b5ca8:	e1a03100 	lsl	r3, r0, #2
  3b5cac:	e0633280 	rsb	r3, r3, r0, lsl #5
  3b5cb0:	e1a03143 	asr	r3, r3, #2
  3b5cb4:	e0030396 	mul	r3, r6, r3
  3b5cb8:	e3530000 	cmp	r3, #0	; 0x0
  3b5cbc:	da000025 	ble	3b5d58 <_ZN7Structs11PerfProfileaSERKS0_+0xadc>
  3b5cc0:	e28d202c 	add	r2, sp, #44	; 0x2c
  3b5cc4:	e58d4010 	str	r4, [sp, #16]
  3b5cc8:	e58da018 	str	sl, [sp, #24]
  3b5ccc:	e3a06000 	mov	r6, #0	; 0x0
  3b5cd0:	e1a04003 	mov	r4, r3
  3b5cd4:	e1a0a002 	mov	sl, r2
  3b5cd8:	e28d1040 	add	r1, sp, #64	; 0x40
  3b5cdc:	e58d800c 	str	r8, [sp, #12]
  3b5ce0:	e58d1008 	str	r1, [sp, #8]
  3b5ce4:	e58d5014 	str	r5, [sp, #20]
  3b5ce8:	e7993006 	ldr	r3, [r9, r6]
  3b5cec:	e1a0100a 	mov	r1, sl
  3b5cf0:	e797c006 	ldr	ip, [r7, r6]
  3b5cf4:	e0895006 	add	r5, r9, r6
  3b5cf8:	e59d2008 	ldr	r2, [sp, #8]
  3b5cfc:	e243000c 	sub	r0, r3, #12	; 0xc
  3b5d00:	e15c0003 	cmp	ip, r3
  3b5d04:	e0878006 	add	r8, r7, r6
  3b5d08:	0a000006 	beq	3b5d28 <_ZN7Structs11PerfProfileaSERKS0_+0xaac>
  3b5d0c:	eb013ce3 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3b5d10:	e1a0100a 	mov	r1, sl
  3b5d14:	e1a0b000 	mov	fp, r0
  3b5d18:	e7970006 	ldr	r0, [r7, r6]
  3b5d1c:	e240000c 	sub	r0, r0, #12	; 0xc
  3b5d20:	eb013cce 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  3b5d24:	e787b006 	str	fp, [r7, r6]
  3b5d28:	e2851004 	add	r1, r5, #4	; 0x4
  3b5d2c:	e2880004 	add	r0, r8, #4	; 0x4
  3b5d30:	eb0173d6 	bl	412c90 <_ZNSt6vectorIf13GameAllocatorIfEEaSERKS2_>
  3b5d34:	e2880010 	add	r0, r8, #16	; 0x10
  3b5d38:	e2851010 	add	r1, r5, #16	; 0x10
  3b5d3c:	e286601c 	add	r6, r6, #28	; 0x1c
  3b5d40:	eb0173d2 	bl	412c90 <_ZNSt6vectorIf13GameAllocatorIfEEaSERKS2_>
  3b5d44:	e2544001 	subs	r4, r4, #1	; 0x1
  3b5d48:	1affffe6 	bne	3b5ce8 <_ZN7Structs11PerfProfileaSERKS0_+0xa6c>
  3b5d4c:	e59d800c 	ldr	r8, [sp, #12]
  3b5d50:	e28d4010 	add	r4, sp, #16	; 0x10
  3b5d54:	e8940430 	ldm	r4, {r4, r5, sl}
  3b5d58:	e1a00008 	mov	r0, r8
  3b5d5c:	e5956078 	ldr	r6, [r5, #120]
  3b5d60:	eb0101a6 	bl	3f6400 <_ZNKSt6vectorIN7Structs12ALodOverrideE13GameAllocatorIS1_EE4sizeEv>
  3b5d64:	e595907c 	ldr	r9, [r5, #124]
  3b5d68:	e594707c 	ldr	r7, [r4, #124]
  3b5d6c:	e1a03100 	lsl	r3, r0, #2
  3b5d70:	e0633280 	rsb	r3, r3, r0, lsl #5
  3b5d74:	e0866003 	add	r6, r6, r3
  3b5d78:	e1560009 	cmp	r6, r9
  3b5d7c:	0a00003b 	beq	3b5e70 <_ZN7Structs11PerfProfileaSERKS0_+0xbf4>
  3b5d80:	e28d303c 	add	r3, sp, #60	; 0x3c
  3b5d84:	e1a08005 	mov	r8, r5
  3b5d88:	e28db038 	add	fp, sp, #56	; 0x38
  3b5d8c:	e1a05003 	mov	r5, r3
  3b5d90:	e58d4008 	str	r4, [sp, #8]
  3b5d94:	e3570000 	cmp	r7, #0	; 0x0
  3b5d98:	e1a04006 	mov	r4, r6
  3b5d9c:	e1a0100b 	mov	r1, fp
  3b5da0:	e1a02005 	mov	r2, r5
  3b5da4:	0a00000a 	beq	3b5dd4 <_ZN7Structs11PerfProfileaSERKS0_+0xb58>
  3b5da8:	e4940004 	ldr	r0, [r4], #4
  3b5dac:	e240000c 	sub	r0, r0, #12	; 0xc
  3b5db0:	eb013cba 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3b5db4:	e1a03007 	mov	r3, r7
  3b5db8:	e1a01004 	mov	r1, r4
  3b5dbc:	e4830004 	str	r0, [r3], #4
  3b5dc0:	e1a00003 	mov	r0, r3
  3b5dc4:	eb010165 	bl	3f6360 <_ZNSt6vectorIf13GameAllocatorIfEEC1ERKS2_>
  3b5dc8:	e2861010 	add	r1, r6, #16	; 0x10
  3b5dcc:	e2870010 	add	r0, r7, #16	; 0x10
  3b5dd0:	eb010162 	bl	3f6360 <_ZNSt6vectorIf13GameAllocatorIfEEC1ERKS2_>
  3b5dd4:	e286601c 	add	r6, r6, #28	; 0x1c
  3b5dd8:	e287701c 	add	r7, r7, #28	; 0x1c
  3b5ddc:	e1590006 	cmp	r9, r6
  3b5de0:	1affffeb 	bne	3b5d94 <_ZN7Structs11PerfProfileaSERKS0_+0xb18>
  3b5de4:	e59d4008 	ldr	r4, [sp, #8]
  3b5de8:	e1a05008 	mov	r5, r8
  3b5dec:	eaffff09 	b	3b5a18 <_ZN7Structs11PerfProfileaSERKS0_+0x79c>
  3b5df0:	e1a0000b 	mov	r0, fp
  3b5df4:	e59d100c 	ldr	r1, [sp, #12]
  3b5df8:	e3a02000 	mov	r2, #0	; 0x0
  3b5dfc:	e58dc000 	str	ip, [sp]
  3b5e00:	eb0151ee 	bl	40a5c0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep8_M_cloneERKS2_j>
  3b5e04:	e59dc000 	ldr	ip, [sp]
  3b5e08:	e7979006 	ldr	r9, [r7, r6]
  3b5e0c:	e79a500c 	ldr	r5, [sl, ip]
  3b5e10:	e1a0b000 	mov	fp, r0
  3b5e14:	eaffff34 	b	3b5aec <_ZN7Structs11PerfProfileaSERKS0_+0x870>
  3b5e18:	e59d1014 	ldr	r1, [sp, #20]
  3b5e1c:	e3a02000 	mov	r2, #0	; 0x0
  3b5e20:	e1a0000b 	mov	r0, fp
  3b5e24:	eb0151e5 	bl	40a5c0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep8_M_cloneERKS2_j>
  3b5e28:	e59d200c 	ldr	r2, [sp, #12]
  3b5e2c:	e59d1008 	ldr	r1, [sp, #8]
  3b5e30:	e7919002 	ldr	r9, [r1, r2]
  3b5e34:	e7972006 	ldr	r2, [r7, r6]
  3b5e38:	e1a03000 	mov	r3, r0
  3b5e3c:	eafffec9 	b	3b5968 <_ZN7Structs11PerfProfileaSERKS0_+0x6ec>
  3b5e40:	e59d2004 	ldr	r2, [sp, #4]
  3b5e44:	e1a03282 	lsl	r3, r2, #5
  3b5e48:	e0433102 	sub	r3, r3, r2, lsl #2
  3b5e4c:	e58d3004 	str	r3, [sp, #4]
  3b5e50:	e1a00003 	mov	r0, r3
  3b5e54:	ebff5943 	bl	38c368 <_Z11CustomAllocj>
  3b5e58:	e58d0008 	str	r0, [sp, #8]
  3b5e5c:	eafffd65 	b	3b53f8 <_ZN7Structs11PerfProfileaSERKS0_+0x17c>
  3b5e60:	e59d1004 	ldr	r1, [sp, #4]
  3b5e64:	e59430f0 	ldr	r3, [r4, #240]
  3b5e68:	e0833181 	add	r3, r3, r1, lsl #3
  3b5e6c:	eafffe6c 	b	3b5824 <_ZN7Structs11PerfProfileaSERKS0_+0x5a8>
  3b5e70:	e59d1004 	ldr	r1, [sp, #4]
  3b5e74:	e3a0201c 	mov	r2, #28	; 0x1c
  3b5e78:	e5943078 	ldr	r3, [r4, #120]
  3b5e7c:	e0233192 	mla	r3, r2, r1, r3
  3b5e80:	e584307c 	str	r3, [r4, #124]
  3b5e84:	eafffddf 	b	3b5608 <_ZN7Structs11PerfProfileaSERKS0_+0x38c>
  3b5e88:	e28b0008 	add	r0, fp, #8	; 0x8
  3b5e8c:	e3a01001 	mov	r1, #1	; 0x1
  3b5e90:	eb23385b 	bl	c84004 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bec8>
  3b5e94:	e7972006 	ldr	r2, [r7, r6]
  3b5e98:	eafffeb1 	b	3b5964 <_ZN7Structs11PerfProfileaSERKS0_+0x6e8>
  3b5e9c:	e2890008 	add	r0, r9, #8	; 0x8
  3b5ea0:	e3e01000 	mvn	r1, #0	; 0x0
  3b5ea4:	e58dc000 	str	ip, [sp]
  3b5ea8:	eb23380c 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3b5eac:	e59dc000 	ldr	ip, [sp]
  3b5eb0:	e3500000 	cmp	r0, #0	; 0x0
  3b5eb4:	caffff0f 	bgt	3b5af8 <_ZN7Structs11PerfProfileaSERKS0_+0x87c>
  3b5eb8:	e1a00009 	mov	r0, r9
  3b5ebc:	e3a01000 	mov	r1, #0	; 0x0
  3b5ec0:	ebff592e 	bl	38c380 <_Z10CustomFreePvi>
  3b5ec4:	e59dc000 	ldr	ip, [sp]
  3b5ec8:	eaffff0a 	b	3b5af8 <_ZN7Structs11PerfProfileaSERKS0_+0x87c>
  3b5ecc:	e28b0008 	add	r0, fp, #8	; 0x8
  3b5ed0:	e3e01000 	mvn	r1, #0	; 0x0
  3b5ed4:	e58d3000 	str	r3, [sp]
  3b5ed8:	eb233800 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3b5edc:	e59d3000 	ldr	r3, [sp]
  3b5ee0:	e3500000 	cmp	r0, #0	; 0x0
  3b5ee4:	cafffea2 	bgt	3b5974 <_ZN7Structs11PerfProfileaSERKS0_+0x6f8>
  3b5ee8:	e1a0000b 	mov	r0, fp
  3b5eec:	e3a01000 	mov	r1, #0	; 0x0
  3b5ef0:	ebff5922 	bl	38c380 <_Z10CustomFreePvi>
  3b5ef4:	e59d3000 	ldr	r3, [sp]
  3b5ef8:	eafffe9d 	b	3b5974 <_ZN7Structs11PerfProfileaSERKS0_+0x6f8>
  3b5efc:	e3e01000 	mvn	r1, #0	; 0x0
  3b5f00:	e2860008 	add	r0, r6, #8	; 0x8
  3b5f04:	eb2337f5 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3b5f08:	e3500000 	cmp	r0, #0	; 0x0
  3b5f0c:	caffff0f 	bgt	3b5b50 <_ZN7Structs11PerfProfileaSERKS0_+0x8d4>
  3b5f10:	e1a00006 	mov	r0, r6
  3b5f14:	e3a01000 	mov	r1, #0	; 0x0
  3b5f18:	ebff5918 	bl	38c380 <_Z10CustomFreePvi>
  3b5f1c:	eaffff0b 	b	3b5b50 <_ZN7Structs11PerfProfileaSERKS0_+0x8d4>
  3b5f20:	e3e01000 	mvn	r1, #0	; 0x0
  3b5f24:	e2880008 	add	r0, r8, #8	; 0x8
  3b5f28:	eb2337ec 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3b5f2c:	e3500000 	cmp	r0, #0	; 0x0
  3b5f30:	cafffe30 	bgt	3b57f8 <_ZN7Structs11PerfProfileaSERKS0_+0x57c>
  3b5f34:	e1a00008 	mov	r0, r8
  3b5f38:	e3a01000 	mov	r1, #0	; 0x0
  3b5f3c:	ebff590f 	bl	38c380 <_Z10CustomFreePvi>
  3b5f40:	eafffe2c 	b	3b57f8 <_ZN7Structs11PerfProfileaSERKS0_+0x57c>
  3b5f44:	e3e01000 	mvn	r1, #0	; 0x0
  3b5f48:	e2860008 	add	r0, r6, #8	; 0x8
  3b5f4c:	eb2337e3 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3b5f50:	e3500000 	cmp	r0, #0	; 0x0
  3b5f54:	cafffead 	bgt	3b5a10 <_ZN7Structs11PerfProfileaSERKS0_+0x794>
  3b5f58:	e1a00006 	mov	r0, r6
  3b5f5c:	e3a01000 	mov	r1, #0	; 0x0
  3b5f60:	ebff5906 	bl	38c380 <_Z10CustomFreePvi>
  3b5f64:	eafffea9 	b	3b5a10 <_ZN7Structs11PerfProfileaSERKS0_+0x794>
  3b5f68:	e28b0008 	add	r0, fp, #8	; 0x8
  3b5f6c:	e3a01001 	mov	r1, #1	; 0x1
  3b5f70:	e58dc000 	str	ip, [sp]
  3b5f74:	eb233822 	bl	c84004 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bec8>
  3b5f78:	e7979006 	ldr	r9, [r7, r6]
  3b5f7c:	e59dc000 	ldr	ip, [sp]
  3b5f80:	eafffed8 	b	3b5ae8 <_ZN7Structs11PerfProfileaSERKS0_+0x86c>
  3b5f84:	e28b0008 	add	r0, fp, #8	; 0x8
  3b5f88:	e3a01001 	mov	r1, #1	; 0x1
  3b5f8c:	eb23381c 	bl	c84004 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bec8>
  3b5f90:	eafffd2c 	b	3b5448 <_ZN7Structs11PerfProfileaSERKS0_+0x1cc>
  3b5f94:	e3e01000 	mvn	r1, #0	; 0x0
  3b5f98:	e2870008 	add	r0, r7, #8	; 0x8
  3b5f9c:	eb2337cf 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3b5fa0:	e3500000 	cmp	r0, #0	; 0x0
  3b5fa4:	cafffd8a 	bgt	3b55d4 <_ZN7Structs11PerfProfileaSERKS0_+0x358>
  3b5fa8:	e1a00007 	mov	r0, r7
  3b5fac:	e3a01000 	mov	r1, #0	; 0x0
  3b5fb0:	ebff58f2 	bl	38c380 <_Z10CustomFreePvi>
  3b5fb4:	eafffd86 	b	3b55d4 <_ZN7Structs11PerfProfileaSERKS0_+0x358>
  3b5fb8:	e28b0008 	add	r0, fp, #8	; 0x8
  3b5fbc:	e3a01001 	mov	r1, #1	; 0x1
  3b5fc0:	eb23380f 	bl	c84004 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bec8>
  3b5fc4:	eafffdf4 	b	3b579c <_ZN7Structs11PerfProfileaSERKS0_+0x520>
  3b5fc8:	00ad01fc 	.word	0x00ad01fc
  3b5fcc:	000041b8 	.word	0x000041b8
