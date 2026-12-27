/* _ZN5World4LoadEPKc
 * World::Load(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16762
 * Address: 0x003ee200  Size: 0x994
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:World; source candidate from embedded path
 * Source file candidate: World.cpp
 * Section: .text
 * Alias symbol indices: 16762
 * Status: analysis listing
 */

003ee200 <_ZN5World4LoadEPKc>:
  3ee200:	e59f24e0 	ldr	r2, [pc, #1248]	; 3ee6e8 <_ZN5World4LoadEPKc+0x4e8>
  3ee204:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3ee208:	ed2d8b02 	vstmdb	sp!, {d8}
  3ee20c:	e59f34d8 	ldr	r3, [pc, #1240]	; 3ee6ec <_ZN5World4LoadEPKc+0x4ec>
  3ee210:	e24dde51 	sub	sp, sp, #1296	; 0x510
  3ee214:	e08f2002 	add	r2, pc, r2
  3ee218:	e24dd004 	sub	sp, sp, #4	; 0x4
  3ee21c:	e1a08001 	mov	r8, r1
  3ee220:	e1a05000 	mov	r5, r0
  3ee224:	e28d40f0 	add	r4, sp, #240	; 0xf0
  3ee228:	e58d3044 	str	r3, [sp, #68]
  3ee22c:	e2446008 	sub	r6, r4, #8	; 0x8
  3ee230:	e7923003 	ldr	r3, [r2, r3]
  3ee234:	e58d2028 	str	r2, [sp, #40]
  3ee238:	e5933000 	ldr	r3, [r3]
  3ee23c:	e58d350c 	str	r3, [sp, #1292]
  3ee240:	eb0006a5 	bl	3efcdc <_ZN5World6UnloadEv>
  3ee244:	ebfe8cd7 	bl	3915a8 <_Z9GetDevicev>
  3ee248:	e590a018 	ldr	sl, [r0, #24]
  3ee24c:	e59a3000 	ldr	r3, [sl]
  3ee250:	e5937060 	ldr	r7, [r3, #96]
  3ee254:	ebfe8cd3 	bl	3915a8 <_Z9GetDevicev>
  3ee258:	e59f2490 	ldr	r2, [pc, #1168]	; 3ee6f0 <_ZN5World4LoadEPKc+0x4f0>
  3ee25c:	e1a0100a 	mov	r1, sl
  3ee260:	e08f2002 	add	r2, pc, r2
  3ee264:	e5903018 	ldr	r3, [r0, #24]
  3ee268:	e1a00006 	mov	r0, r6
  3ee26c:	e5933004 	ldr	r3, [r3, #4]
  3ee270:	e12fff37 	blx	r7
  3ee274:	e1a01006 	mov	r1, r6
  3ee278:	e28500bc 	add	r0, r5, #188	; 0xbc
  3ee27c:	eb0020d4 	bl	3f65d4 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEaSERKS4_>
  3ee280:	e59d30e8 	ldr	r3, [sp, #232]
  3ee284:	e3530000 	cmp	r3, #0	; 0x0
  3ee288:	0a000003 	beq	3ee29c <_ZN5World4LoadEPKc+0x9c>
  3ee28c:	e5932000 	ldr	r2, [r3]
  3ee290:	e512000c 	ldr	r0, [r2, #-12]
  3ee294:	e0830000 	add	r0, r3, r0
  3ee298:	ebfe6ccf 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  3ee29c:	e59f3450 	ldr	r3, [pc, #1104]	; 3ee6f4 <_ZN5World4LoadEPKc+0x4f4>
  3ee2a0:	e59db028 	ldr	fp, [sp, #40]
  3ee2a4:	e79b6003 	ldr	r6, [fp, r3]
  3ee2a8:	e5969000 	ldr	r9, [r6]
  3ee2ac:	e3590000 	cmp	r9, #0	; 0x0
  3ee2b0:	0a000204 	beq	3eeac8 <_ZN5World4LoadEPKc+0x8c8>
  3ee2b4:	e2444004 	sub	r4, r4, #4	; 0x4
  3ee2b8:	e58d4040 	str	r4, [sp, #64]
  3ee2bc:	e1a00004 	mov	r0, r4
  3ee2c0:	e28d40e0 	add	r4, sp, #224	; 0xe0
  3ee2c4:	e1a01008 	mov	r1, r8
  3ee2c8:	e3a02001 	mov	r2, #1	; 0x1
  3ee2cc:	e244400c 	sub	r4, r4, #12	; 0xc
  3ee2d0:	eb051fd8 	bl	536238 <_ZN9ResStreamC1EPKci>
  3ee2d4:	e59d1040 	ldr	r1, [sp, #64]
  3ee2d8:	e3a02000 	mov	r2, #0	; 0x0
  3ee2dc:	e1a00004 	mov	r0, r4
  3ee2e0:	e3a06f4f 	mov	r6, #316	; 0x13c
  3ee2e4:	eb051be0 	bl	53526c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  3ee2e8:	e1a00004 	mov	r0, r4
  3ee2ec:	eb051c3d 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3ee2f0:	e59f1400 	ldr	r1, [pc, #1024]	; 3ee6f8 <_ZN5World4LoadEPKc+0x4f8>
  3ee2f4:	e30024a4 	movw	r2, #1188	; 0x4a4
  3ee2f8:	e3a03002 	mov	r3, #2	; 0x2
  3ee2fc:	e08f1001 	add	r1, pc, r1
  3ee300:	e58d001c 	str	r0, [sp, #28]
  3ee304:	e5850018 	str	r0, [r5, #24]
  3ee308:	e59dc01c 	ldr	ip, [sp, #28]
  3ee30c:	e0000c96 	mul	r0, r6, ip
  3ee310:	e2800008 	add	r0, r0, #8	; 0x8
  3ee314:	ebfe77e4 	bl	38c2ac <_Z11CustomAllocjPKcii>
  3ee318:	e59de01c 	ldr	lr, [sp, #28]
  3ee31c:	e35e0000 	cmp	lr, #0	; 0x0
  3ee320:	e2801008 	add	r1, r0, #8	; 0x8
  3ee324:	e58d103c 	str	r1, [sp, #60]
  3ee328:	e8804040 	stm	r0, {r6, lr}
  3ee32c:	0a000156 	beq	3ee88c <_ZN5World4LoadEPKc+0x68c>
  3ee330:	e59db028 	ldr	fp, [sp, #40]
  3ee334:	e28d0080 	add	r0, sp, #128	; 0x80
  3ee338:	e59f23bc 	ldr	r2, [pc, #956]	; 3ee6fc <_ZN5World4LoadEPKc+0x4fc>
  3ee33c:	e3a0c000 	mov	ip, #0	; 0x0
  3ee340:	e58d0024 	str	r0, [sp, #36]
  3ee344:	e28da0c0 	add	sl, sp, #192	; 0xc0
  3ee348:	e59f03b0 	ldr	r0, [pc, #944]	; 3ee700 <_ZN5World4LoadEPKc+0x500>
  3ee34c:	e28d80b0 	add	r8, sp, #176	; 0xb0
  3ee350:	e79b9002 	ldr	r9, [fp, r2]
  3ee354:	e24aa00c 	sub	sl, sl, #12	; 0xc
  3ee358:	e59f23a4 	ldr	r2, [pc, #932]	; 3ee704 <_ZN5World4LoadEPKc+0x504>
  3ee35c:	e248800c 	sub	r8, r8, #12	; 0xc
  3ee360:	e79b0000 	ldr	r0, [fp, r0]
  3ee364:	e289900c 	add	r9, r9, #12	; 0xc
  3ee368:	e59d603c 	ldr	r6, [sp, #60]
  3ee36c:	e1a0700c 	mov	r7, ip
  3ee370:	e79b1002 	ldr	r1, [fp, r2]
  3ee374:	e2800008 	add	r0, r0, #8	; 0x8
  3ee378:	e59f2388 	ldr	r2, [pc, #904]	; 3ee708 <_ZN5World4LoadEPKc+0x508>
  3ee37c:	e28d3060 	add	r3, sp, #96	; 0x60
  3ee380:	e58d5048 	str	r5, [sp, #72]
  3ee384:	e1a05000 	mov	r5, r0
  3ee388:	e58d404c 	str	r4, [sp, #76]
  3ee38c:	e1a0400c 	mov	r4, ip
  3ee390:	e79b2002 	ldr	r2, [fp, r2]
  3ee394:	e243e00c 	sub	lr, r3, #12	; 0xc
  3ee398:	e59db024 	ldr	fp, [sp, #36]
  3ee39c:	e2811008 	add	r1, r1, #8	; 0x8
  3ee3a0:	e58de020 	str	lr, [sp, #32]
  3ee3a4:	e2822008 	add	r2, r2, #8	; 0x8
  3ee3a8:	e243e004 	sub	lr, r3, #4	; 0x4
  3ee3ac:	e24bb004 	sub	fp, fp, #4	; 0x4
  3ee3b0:	e283300c 	add	r3, r3, #12	; 0xc
  3ee3b4:	e58db024 	str	fp, [sp, #36]
  3ee3b8:	e58d102c 	str	r1, [sp, #44]
  3ee3bc:	ed9f8ac8 	flds	s16, [pc, #800]
  3ee3c0:	e58d2030 	str	r2, [sp, #48]
  3ee3c4:	e58de038 	str	lr, [sp, #56]
  3ee3c8:	e58d3034 	str	r3, [sp, #52]
  3ee3cc:	e59d0020 	ldr	r0, [sp, #32]
  3ee3d0:	e2863060 	add	r3, r6, #96	; 0x60
  3ee3d4:	e5869008 	str	r9, [r6, #8]
  3ee3d8:	e1a01007 	mov	r1, r7
  3ee3dc:	e586306c 	str	r3, [r6, #108]
  3ee3e0:	e3a0c001 	mov	ip, #1	; 0x1
  3ee3e4:	e5863068 	str	r3, [r6, #104]
  3ee3e8:	e286b074 	add	fp, r6, #116	; 0x74
  3ee3ec:	e586900c 	str	r9, [r6, #12]
  3ee3f0:	e5869010 	str	r9, [r6, #16]
  3ee3f4:	e5869018 	str	r9, [r6, #24]
  3ee3f8:	e59d202c 	ldr	r2, [sp, #44]
  3ee3fc:	e586701c 	str	r7, [r6, #28]
  3ee400:	e5867020 	str	r7, [r6, #32]
  3ee404:	e5862000 	str	r2, [r6]
  3ee408:	e5867024 	str	r7, [r6, #36]
  3ee40c:	e5867028 	str	r7, [r6, #40]
  3ee410:	e586702c 	str	r7, [r6, #44]
  3ee414:	e59d3030 	ldr	r3, [sp, #48]
  3ee418:	e586c050 	str	ip, [r6, #80]
  3ee41c:	e5867034 	str	r7, [r6, #52]
  3ee420:	e5863030 	str	r3, [r6, #48]
  3ee424:	e5867038 	str	r7, [r6, #56]
  3ee428:	e586703c 	str	r7, [r6, #60]
  3ee42c:	e5865040 	str	r5, [r6, #64]
  3ee430:	e5867044 	str	r7, [r6, #68]
  3ee434:	e5866048 	str	r6, [r6, #72]
  3ee438:	e586504c 	str	r5, [r6, #76]
  3ee43c:	e5866054 	str	r6, [r6, #84]
  3ee440:	e5869058 	str	r9, [r6, #88]
  3ee444:	e5867060 	str	r7, [r6, #96]
  3ee448:	e5867064 	str	r7, [r6, #100]
  3ee44c:	e5867070 	str	r7, [r6, #112]
  3ee450:	e58d7054 	str	r7, [sp, #84]
  3ee454:	e58d7058 	str	r7, [sp, #88]
  3ee458:	e58d705c 	str	r7, [sp, #92]
  3ee45c:	e58d7060 	str	r7, [sp, #96]
  3ee460:	e58d7064 	str	r7, [sp, #100]
  3ee464:	e58d7068 	str	r7, [sp, #104]
  3ee468:	e58d706c 	str	r7, [sp, #108]
  3ee46c:	e58d7070 	str	r7, [sp, #112]
  3ee470:	e58d7074 	str	r7, [sp, #116]
  3ee474:	e58d7078 	str	r7, [sp, #120]
  3ee478:	eb008436 	bl	40f558 <_ZNSt11_Deque_baseIP11SSegmentExtSaIS1_EE17_M_initialize_mapEj>
  3ee47c:	e59d1038 	ldr	r1, [sp, #56]
  3ee480:	e59d0034 	ldr	r0, [sp, #52]
  3ee484:	eb006e56 	bl	409de4 <_ZStmiIP11SSegmentExtRS1_PS1_ENSt15_Deque_iteratorIT_T0_T1_E15difference_typeERKS8_SB_>
  3ee488:	e5867074 	str	r7, [r6, #116]
  3ee48c:	e5867078 	str	r7, [r6, #120]
  3ee490:	e586707c 	str	r7, [r6, #124]
  3ee494:	e5867080 	str	r7, [r6, #128]
  3ee498:	e5867084 	str	r7, [r6, #132]
  3ee49c:	e5867088 	str	r7, [r6, #136]
  3ee4a0:	e586708c 	str	r7, [r6, #140]
  3ee4a4:	e5867090 	str	r7, [r6, #144]
  3ee4a8:	e5867094 	str	r7, [r6, #148]
  3ee4ac:	e5867098 	str	r7, [r6, #152]
  3ee4b0:	e1a01000 	mov	r1, r0
  3ee4b4:	e1a0000b 	mov	r0, fp
  3ee4b8:	eb008426 	bl	40f558 <_ZNSt11_Deque_baseIP11SSegmentExtSaIS1_EE17_M_initialize_mapEj>
  3ee4bc:	e59d3070 	ldr	r3, [sp, #112]
  3ee4c0:	e59db06c 	ldr	fp, [sp, #108]
  3ee4c4:	e59d105c 	ldr	r1, [sp, #92]
  3ee4c8:	e59d0064 	ldr	r0, [sp, #100]
  3ee4cc:	e063b00b 	rsb	fp, r3, fp
  3ee4d0:	e59dc068 	ldr	ip, [sp, #104]
  3ee4d4:	e0613000 	rsb	r3, r1, r0
  3ee4d8:	e1a0b14b 	asr	fp, fp, #2
  3ee4dc:	e59de078 	ldr	lr, [sp, #120]
  3ee4e0:	e596207c 	ldr	r2, [r6, #124]
  3ee4e4:	e58d3018 	str	r3, [sp, #24]
  3ee4e8:	e08b3143 	add	r3, fp, r3, asr #2
  3ee4ec:	e596b084 	ldr	fp, [r6, #132]
  3ee4f0:	e06ce00e 	rsb	lr, ip, lr
  3ee4f4:	e1a0e14e 	asr	lr, lr, #2
  3ee4f8:	e58db018 	str	fp, [sp, #24]
  3ee4fc:	e24ee001 	sub	lr, lr, #1	; 0x1
  3ee500:	e596b080 	ldr	fp, [r6, #128]
  3ee504:	e083338e 	add	r3, r3, lr, lsl #7
  3ee508:	e596e088 	ldr	lr, [r6, #136]
  3ee50c:	e3530000 	cmp	r3, #0	; 0x0
  3ee510:	e58d20b4 	str	r2, [sp, #180]
  3ee514:	e58db0b8 	str	fp, [sp, #184]
  3ee518:	e59db018 	ldr	fp, [sp, #24]
  3ee51c:	e58de0c0 	str	lr, [sp, #192]
  3ee520:	e58db0bc 	str	fp, [sp, #188]
  3ee524:	ca000003 	bgt	3ee538 <_ZN5World4LoadEPKc+0x338>
  3ee528:	ea000017 	b	3ee58c <_ZN5World4LoadEPKc+0x38c>
  3ee52c:	e2533001 	subs	r3, r3, #1	; 0x1
  3ee530:	0a000015 	beq	3ee58c <_ZN5World4LoadEPKc+0x38c>
  3ee534:	e59d20b4 	ldr	r2, [sp, #180]
  3ee538:	e491e004 	ldr	lr, [r1], #4
  3ee53c:	e1510000 	cmp	r1, r0
  3ee540:	e582e000 	str	lr, [r2]
  3ee544:	e59a2000 	ldr	r2, [sl]
  3ee548:	05bc1004 	ldreq	r1, [ip, #4]!
  3ee54c:	e59ae008 	ldr	lr, [sl, #8]
  3ee550:	e2822004 	add	r2, r2, #4	; 0x4
  3ee554:	02810c02 	addeq	r0, r1, #512	; 0x200
  3ee558:	e58a2000 	str	r2, [sl]
  3ee55c:	e152000e 	cmp	r2, lr
  3ee560:	1afffff1 	bne	3ee52c <_ZN5World4LoadEPKc+0x32c>
  3ee564:	e59a200c 	ldr	r2, [sl, #12]
  3ee568:	e2533001 	subs	r3, r3, #1	; 0x1
  3ee56c:	e282e004 	add	lr, r2, #4	; 0x4
  3ee570:	e58ae00c 	str	lr, [sl, #12]
  3ee574:	e5922004 	ldr	r2, [r2, #4]
  3ee578:	e282ec02 	add	lr, r2, #512	; 0x200
  3ee57c:	e58ae008 	str	lr, [sl, #8]
  3ee580:	e58a2000 	str	r2, [sl]
  3ee584:	e58a2004 	str	r2, [sl, #4]
  3ee588:	1affffe9 	bne	3ee534 <_ZN5World4LoadEPKc+0x334>
  3ee58c:	e59d0054 	ldr	r0, [sp, #84]
  3ee590:	e3500000 	cmp	r0, #0	; 0x0
  3ee594:	0a00000f 	beq	3ee5d8 <_ZN5World4LoadEPKc+0x3d8>
  3ee598:	e59d3078 	ldr	r3, [sp, #120]
  3ee59c:	e59db068 	ldr	fp, [sp, #104]
  3ee5a0:	e2833004 	add	r3, r3, #4	; 0x4
  3ee5a4:	e15b0003 	cmp	fp, r3
  3ee5a8:	2a000009 	bcs	3ee5d4 <_ZN5World4LoadEPKc+0x3d4>
  3ee5ac:	e58d5018 	str	r5, [sp, #24]
  3ee5b0:	e1a05004 	mov	r5, r4
  3ee5b4:	e1a04003 	mov	r4, r3
  3ee5b8:	e49b0004 	ldr	r0, [fp], #4
  3ee5bc:	ebfe7828 	bl	38c664 <_ZdlPv>
  3ee5c0:	e154000b 	cmp	r4, fp
  3ee5c4:	8afffffb 	bhi	3ee5b8 <_ZN5World4LoadEPKc+0x3b8>
  3ee5c8:	e1a04005 	mov	r4, r5
  3ee5cc:	e59d0054 	ldr	r0, [sp, #84]
  3ee5d0:	e59d5018 	ldr	r5, [sp, #24]
  3ee5d4:	ebfe7822 	bl	38c664 <_ZdlPv>
  3ee5d8:	e59d0024 	ldr	r0, [sp, #36]
  3ee5dc:	e1a01007 	mov	r1, r7
  3ee5e0:	e58d707c 	str	r7, [sp, #124]
  3ee5e4:	e58d7080 	str	r7, [sp, #128]
  3ee5e8:	e58d7084 	str	r7, [sp, #132]
  3ee5ec:	e58d7088 	str	r7, [sp, #136]
  3ee5f0:	e58d708c 	str	r7, [sp, #140]
  3ee5f4:	e58d7090 	str	r7, [sp, #144]
  3ee5f8:	e58d7094 	str	r7, [sp, #148]
  3ee5fc:	e58d7098 	str	r7, [sp, #152]
  3ee600:	e58d709c 	str	r7, [sp, #156]
  3ee604:	e58d70a0 	str	r7, [sp, #160]
  3ee608:	eb0083d2 	bl	40f558 <_ZNSt11_Deque_baseIP11SSegmentExtSaIS1_EE17_M_initialize_mapEj>
  3ee60c:	e59d3090 	ldr	r3, [sp, #144]
  3ee610:	e286009c 	add	r0, r6, #156	; 0x9c
  3ee614:	e59d10a0 	ldr	r1, [sp, #160]
  3ee618:	e59de094 	ldr	lr, [sp, #148]
  3ee61c:	e59dc098 	ldr	ip, [sp, #152]
  3ee620:	e0631001 	rsb	r1, r3, r1
  3ee624:	e59d208c 	ldr	r2, [sp, #140]
  3ee628:	e59d3084 	ldr	r3, [sp, #132]
  3ee62c:	e06cc00e 	rsb	ip, ip, lr
  3ee630:	e1a01141 	asr	r1, r1, #2
  3ee634:	e586709c 	str	r7, [r6, #156]
  3ee638:	e0633002 	rsb	r3, r3, r2
  3ee63c:	e1a0c14c 	asr	ip, ip, #2
  3ee640:	e2411001 	sub	r1, r1, #1	; 0x1
  3ee644:	e58670a0 	str	r7, [r6, #160]
  3ee648:	e08c3143 	add	r3, ip, r3, asr #2
  3ee64c:	e58670a4 	str	r7, [r6, #164]
  3ee650:	e0831381 	add	r1, r3, r1, lsl #7
  3ee654:	e58670a8 	str	r7, [r6, #168]
  3ee658:	e58670ac 	str	r7, [r6, #172]
  3ee65c:	e58670b0 	str	r7, [r6, #176]
  3ee660:	e58670b4 	str	r7, [r6, #180]
  3ee664:	e58670b8 	str	r7, [r6, #184]
  3ee668:	e58670bc 	str	r7, [r6, #188]
  3ee66c:	e58670c0 	str	r7, [r6, #192]
  3ee670:	eb0083b8 	bl	40f558 <_ZNSt11_Deque_baseIP11SSegmentExtSaIS1_EE17_M_initialize_mapEj>
  3ee674:	e59d3098 	ldr	r3, [sp, #152]
  3ee678:	e59db094 	ldr	fp, [sp, #148]
  3ee67c:	e59d1084 	ldr	r1, [sp, #132]
  3ee680:	e59d008c 	ldr	r0, [sp, #140]
  3ee684:	e063b00b 	rsb	fp, r3, fp
  3ee688:	e59dc090 	ldr	ip, [sp, #144]
  3ee68c:	e0613000 	rsb	r3, r1, r0
  3ee690:	e1a0b14b 	asr	fp, fp, #2
  3ee694:	e59de0a0 	ldr	lr, [sp, #160]
  3ee698:	e59620a4 	ldr	r2, [r6, #164]
  3ee69c:	e58d3018 	str	r3, [sp, #24]
  3ee6a0:	e08b3143 	add	r3, fp, r3, asr #2
  3ee6a4:	e596b0ac 	ldr	fp, [r6, #172]
  3ee6a8:	e06ce00e 	rsb	lr, ip, lr
  3ee6ac:	e1a0e14e 	asr	lr, lr, #2
  3ee6b0:	e58db018 	str	fp, [sp, #24]
  3ee6b4:	e24ee001 	sub	lr, lr, #1	; 0x1
  3ee6b8:	e596b0a8 	ldr	fp, [r6, #168]
  3ee6bc:	e083338e 	add	r3, r3, lr, lsl #7
  3ee6c0:	e596e0b0 	ldr	lr, [r6, #176]
  3ee6c4:	e3530000 	cmp	r3, #0	; 0x0
  3ee6c8:	e58d20a4 	str	r2, [sp, #164]
  3ee6cc:	e58db0a8 	str	fp, [sp, #168]
  3ee6d0:	e59db018 	ldr	fp, [sp, #24]
  3ee6d4:	e58de0b0 	str	lr, [sp, #176]
  3ee6d8:	e58db0ac 	str	fp, [sp, #172]
  3ee6dc:	ca00001a 	bgt	3ee74c <_ZN5World4LoadEPKc+0x54c>
  3ee6e0:	ea00002e 	b	3ee7a0 <_ZN5World4LoadEPKc+0x5a0>
  3ee6e4:	00000000 	.word	0x00000000
  3ee6e8:	00a97290 	.word	0x00a97290
  3ee6ec:	00004038 	.word	0x00004038
  3ee6f0:	00940220 	.word	0x00940220
  3ee6f4:	000027cc 	.word	0x000027cc
  3ee6f8:	00940064 	.word	0x00940064
  3ee6fc:	000041b8 	.word	0x000041b8
  3ee700:	00002a2c 	.word	0x00002a2c
  3ee704:	00002458 	.word	0x00002458
  3ee708:	000009e4 	.word	0x000009e4
  3ee70c:	00003600 	.word	0x00003600
  3ee710:	00003058 	.word	0x00003058
  3ee714:	000019f8 	.word	0x000019f8
  3ee718:	0093b244 	.word	0x0093b244
  3ee71c:	00944060 	.word	0x00944060
  3ee720:	0093b278 	.word	0x0093b278
  3ee724:	0093b21c 	.word	0x0093b21c
  3ee728:	00944038 	.word	0x00944038
  3ee72c:	0093b250 	.word	0x0093b250
  3ee730:	48136cc5 	.word	0x48136cc5
  3ee734:	c812af85 	.word	0xc812af85
  3ee738:	c8194bee 	.word	0xc8194bee
  3ee73c:	4812af85 	.word	0x4812af85
  3ee740:	e2533001 	subs	r3, r3, #1	; 0x1
  3ee744:	0a000015 	beq	3ee7a0 <_ZN5World4LoadEPKc+0x5a0>
  3ee748:	e59d20a4 	ldr	r2, [sp, #164]
  3ee74c:	e491e004 	ldr	lr, [r1], #4
  3ee750:	e1510000 	cmp	r1, r0
  3ee754:	e582e000 	str	lr, [r2]
  3ee758:	e5982000 	ldr	r2, [r8]
  3ee75c:	05bc1004 	ldreq	r1, [ip, #4]!
  3ee760:	e598e008 	ldr	lr, [r8, #8]
  3ee764:	e2822004 	add	r2, r2, #4	; 0x4
  3ee768:	02810c02 	addeq	r0, r1, #512	; 0x200
  3ee76c:	e5882000 	str	r2, [r8]
  3ee770:	e152000e 	cmp	r2, lr
  3ee774:	1afffff1 	bne	3ee740 <_ZN5World4LoadEPKc+0x540>
  3ee778:	e598200c 	ldr	r2, [r8, #12]
  3ee77c:	e2533001 	subs	r3, r3, #1	; 0x1
  3ee780:	e282e004 	add	lr, r2, #4	; 0x4
  3ee784:	e588e00c 	str	lr, [r8, #12]
  3ee788:	e5922004 	ldr	r2, [r2, #4]
  3ee78c:	e282ec02 	add	lr, r2, #512	; 0x200
  3ee790:	e588e008 	str	lr, [r8, #8]
  3ee794:	e5882000 	str	r2, [r8]
  3ee798:	e5882004 	str	r2, [r8, #4]
  3ee79c:	1affffe9 	bne	3ee748 <_ZN5World4LoadEPKc+0x548>
  3ee7a0:	e59d007c 	ldr	r0, [sp, #124]
  3ee7a4:	e3500000 	cmp	r0, #0	; 0x0
  3ee7a8:	0a00000f 	beq	3ee7ec <_ZN5World4LoadEPKc+0x5ec>
  3ee7ac:	e59d30a0 	ldr	r3, [sp, #160]
  3ee7b0:	e59db090 	ldr	fp, [sp, #144]
  3ee7b4:	e2833004 	add	r3, r3, #4	; 0x4
  3ee7b8:	e15b0003 	cmp	fp, r3
  3ee7bc:	2a000009 	bcs	3ee7e8 <_ZN5World4LoadEPKc+0x5e8>
  3ee7c0:	e58d5018 	str	r5, [sp, #24]
  3ee7c4:	e1a05004 	mov	r5, r4
  3ee7c8:	e1a04003 	mov	r4, r3
  3ee7cc:	e49b0004 	ldr	r0, [fp], #4
  3ee7d0:	ebfe77a3 	bl	38c664 <_ZdlPv>
  3ee7d4:	e154000b 	cmp	r4, fp
  3ee7d8:	8afffffb 	bhi	3ee7cc <_ZN5World4LoadEPKc+0x5cc>
  3ee7dc:	e1a04005 	mov	r4, r5
  3ee7e0:	e59d007c 	ldr	r0, [sp, #124]
  3ee7e4:	e59d5018 	ldr	r5, [sp, #24]
  3ee7e8:	ebfe779d 	bl	38c664 <_ZdlPv>
  3ee7ec:	e28600c4 	add	r0, r6, #196	; 0xc4
  3ee7f0:	e58670c4 	str	r7, [r6, #196]
  3ee7f4:	e58670c8 	str	r7, [r6, #200]
  3ee7f8:	e1a01007 	mov	r1, r7
  3ee7fc:	e58670cc 	str	r7, [r6, #204]
  3ee800:	e2844001 	add	r4, r4, #1	; 0x1
  3ee804:	e58670d0 	str	r7, [r6, #208]
  3ee808:	e58670d4 	str	r7, [r6, #212]
  3ee80c:	e58670d8 	str	r7, [r6, #216]
  3ee810:	e58670dc 	str	r7, [r6, #220]
  3ee814:	e58670e0 	str	r7, [r6, #224]
  3ee818:	e58670e4 	str	r7, [r6, #228]
  3ee81c:	e58670e8 	str	r7, [r6, #232]
  3ee820:	eb00834c 	bl	40f558 <_ZNSt11_Deque_baseIP11SSegmentExtSaIS1_EE17_M_initialize_mapEj>
  3ee824:	e58670ec 	str	r7, [r6, #236]
  3ee828:	e58670f0 	str	r7, [r6, #240]
  3ee82c:	e28600ec 	add	r0, r6, #236	; 0xec
  3ee830:	e58670f4 	str	r7, [r6, #244]
  3ee834:	e1a01007 	mov	r1, r7
  3ee838:	e58670f8 	str	r7, [r6, #248]
  3ee83c:	e58670fc 	str	r7, [r6, #252]
  3ee840:	e5867100 	str	r7, [r6, #256]
  3ee844:	e5867104 	str	r7, [r6, #260]
  3ee848:	e5867108 	str	r7, [r6, #264]
  3ee84c:	e586710c 	str	r7, [r6, #268]
  3ee850:	e5867110 	str	r7, [r6, #272]
  3ee854:	eb00833f 	bl	40f558 <_ZNSt11_Deque_baseIP11SSegmentExtSaIS1_EE17_M_initialize_mapEj>
  3ee858:	e59dc01c 	ldr	ip, [sp, #28]
  3ee85c:	ed868a45 	fsts	s16, [r6, #276]
  3ee860:	ed868a46 	fsts	s16, [r6, #280]
  3ee864:	e15c0004 	cmp	ip, r4
  3ee868:	ed868a47 	fsts	s16, [r6, #284]
  3ee86c:	ed868a48 	fsts	s16, [r6, #288]
  3ee870:	ed868a49 	fsts	s16, [r6, #292]
  3ee874:	ed868a4a 	fsts	s16, [r6, #296]
  3ee878:	e5c67138 	strb	r7, [r6, #312]
  3ee87c:	e2866f4f 	add	r6, r6, #316	; 0x13c
  3ee880:	1afffed1 	bne	3ee3cc <_ZN5World4LoadEPKc+0x1cc>
  3ee884:	e59d5048 	ldr	r5, [sp, #72]
  3ee888:	e59d404c 	ldr	r4, [sp, #76]
  3ee88c:	e5953018 	ldr	r3, [r5, #24]
  3ee890:	e59de03c 	ldr	lr, [sp, #60]
  3ee894:	e3530000 	cmp	r3, #0	; 0x0
  3ee898:	e585e01c 	str	lr, [r5, #28]
  3ee89c:	0a00001f 	beq	3ee920 <_ZN5World4LoadEPKc+0x720>
  3ee8a0:	e3a08000 	mov	r8, #0	; 0x0
  3ee8a4:	e3a07f4f 	mov	r7, #316	; 0x13c
  3ee8a8:	e1a06008 	mov	r6, r8
  3ee8ac:	e59d303c 	ldr	r3, [sp, #60]
  3ee8b0:	ea000000 	b	3ee8b8 <_ZN5World4LoadEPKc+0x6b8>
  3ee8b4:	e595301c 	ldr	r3, [r5, #28]
  3ee8b8:	e1a00004 	mov	r0, r4
  3ee8bc:	e2866001 	add	r6, r6, #1	; 0x1
  3ee8c0:	e0283897 	mla	r8, r7, r8, r3
  3ee8c4:	eb051ac7 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3ee8c8:	e1a00004 	mov	r0, r4
  3ee8cc:	eb051ac5 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3ee8d0:	e2881008 	add	r1, r8, #8	; 0x8
  3ee8d4:	e5880004 	str	r0, [r8, #4]
  3ee8d8:	e1a00004 	mov	r0, r4
  3ee8dc:	eb051b5c 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  3ee8e0:	e288100c 	add	r1, r8, #12	; 0xc
  3ee8e4:	e1a00004 	mov	r0, r4
  3ee8e8:	eb051b59 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  3ee8ec:	e2881010 	add	r1, r8, #16	; 0x10
  3ee8f0:	e1a00004 	mov	r0, r4
  3ee8f4:	eb051b56 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  3ee8f8:	e1a00004 	mov	r0, r4
  3ee8fc:	eb051ab9 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3ee900:	e2881018 	add	r1, r8, #24	; 0x18
  3ee904:	e5880014 	str	r0, [r8, #20]
  3ee908:	e1a00004 	mov	r0, r4
  3ee90c:	eb051b50 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  3ee910:	e5953018 	ldr	r3, [r5, #24]
  3ee914:	e1a08006 	mov	r8, r6
  3ee918:	e1530006 	cmp	r3, r6
  3ee91c:	8affffe4 	bhi	3ee8b4 <_ZN5World4LoadEPKc+0x6b4>
  3ee920:	eb022803 	bl	478934 <_ZN21CStreamTextureManager3GetEv>
  3ee924:	e3a07001 	mov	r7, #1	; 0x1
  3ee928:	e5c07008 	strb	r7, [r0, #8]
  3ee92c:	e5953018 	ldr	r3, [r5, #24]
  3ee930:	e3530000 	cmp	r3, #0	; 0x0
  3ee934:	0a000013 	beq	3ee988 <_ZN5World4LoadEPKc+0x788>
  3ee938:	e3a03000 	mov	r3, #0	; 0x0
  3ee93c:	e3a08f4f 	mov	r8, #316	; 0x13c
  3ee940:	e1a04003 	mov	r4, r3
  3ee944:	e595601c 	ldr	r6, [r5, #28]
  3ee948:	e0266398 	mla	r6, r8, r3, r6
  3ee94c:	e1a00006 	mov	r0, r6
  3ee950:	ebfff07e 	bl	3eab50 <_ZN9WorldPart16LoadGraphicalMapEv>
  3ee954:	e3570000 	cmp	r7, #0	; 0x0
  3ee958:	0a000005 	beq	3ee974 <_ZN5World4LoadEPKc+0x774>
  3ee95c:	e5960018 	ldr	r0, [r6, #24]
  3ee960:	e510300c 	ldr	r3, [r0, #-12]
  3ee964:	e3530000 	cmp	r3, #0	; 0x0
  3ee968:	0a000001 	beq	3ee974 <_ZN5World4LoadEPKc+0x774>
  3ee96c:	e3a07000 	mov	r7, #0	; 0x0
  3ee970:	ebffb440 	bl	3dba78 <_ZN16PhysicAttributes10LoadArraysEPKc>
  3ee974:	e5952018 	ldr	r2, [r5, #24]
  3ee978:	e2844001 	add	r4, r4, #1	; 0x1
  3ee97c:	e1a03004 	mov	r3, r4
  3ee980:	e1520004 	cmp	r2, r4
  3ee984:	8affffee 	bhi	3ee944 <_ZN5World4LoadEPKc+0x744>
  3ee988:	e595401c 	ldr	r4, [r5, #28]
  3ee98c:	e5854020 	str	r4, [r5, #32]
  3ee990:	e5943020 	ldr	r3, [r4, #32]
  3ee994:	e3530000 	cmp	r3, #0	; 0x0
  3ee998:	0a000068 	beq	3eeb40 <_ZN5World4LoadEPKc+0x940>
  3ee99c:	e1a00003 	mov	r0, r3
  3ee9a0:	e5933000 	ldr	r3, [r3]
  3ee9a4:	e1a0e00f 	mov	lr, pc
  3ee9a8:	e593f024 	ldr	pc, [r3, #36]
  3ee9ac:	e595401c 	ldr	r4, [r5, #28]
  3ee9b0:	e2844f4f 	add	r4, r4, #316	; 0x13c
  3ee9b4:	e5943020 	ldr	r3, [r4, #32]
  3ee9b8:	e3530000 	cmp	r3, #0	; 0x0
  3ee9bc:	0a000069 	beq	3eeb68 <_ZN5World4LoadEPKc+0x968>
  3ee9c0:	e1a00003 	mov	r0, r3
  3ee9c4:	e5933000 	ldr	r3, [r3]
  3ee9c8:	e1a0e00f 	mov	lr, pc
  3ee9cc:	e593f024 	ldr	pc, [r3, #36]
  3ee9d0:	e28d1e51 	add	r1, sp, #1296	; 0x510
  3ee9d4:	ed5f7aab 	flds	s15, [pc, #-684]
  3ee9d8:	e59db028 	ldr	fp, [sp, #40]
  3ee9dc:	ee170a90 	fmrs	r0, s15
  3ee9e0:	e5210440 	str	r0, [r1, #-1088]!
  3ee9e4:	e51f02e0 	ldr	r0, [pc, #-736]	; 3ee70c <_ZN5World4LoadEPKc+0x50c>
  3ee9e8:	e3a02064 	mov	r2, #100	; 0x64
  3ee9ec:	e1a03002 	mov	r3, r2
  3ee9f0:	e241100c 	sub	r1, r1, #12	; 0xc
  3ee9f4:	ed5f7ab2 	flds	s15, [pc, #-712]
  3ee9f8:	edcd7a31 	fsts	s15, [sp, #196]
  3ee9fc:	e79b0000 	ldr	r0, [fp, r0]
  3eea00:	ed5f7ab4 	flds	s15, [pc, #-720]
  3eea04:	edcd7a32 	fsts	s15, [sp, #200]
  3eea08:	ed5f7ab5 	flds	s15, [pc, #-724]
  3eea0c:	edcd7a33 	fsts	s15, [sp, #204]
  3eea10:	eb07aca1 	bl	5d9c9c <_ZN17GameObjectManager8initGridERKN6glitch4core4rectIfEEii>
  3eea14:	ebffc8cb 	bl	3e0d48 <_ZN16PhysicAttributes9InitWorldEv>
  3eea18:	e5952018 	ldr	r2, [r5, #24]
  3eea1c:	e3520000 	cmp	r2, #0	; 0x0
  3eea20:	0a000016 	beq	3eea80 <_ZN5World4LoadEPKc+0x880>
  3eea24:	e3a03000 	mov	r3, #0	; 0x0
  3eea28:	e3a06f4f 	mov	r6, #316	; 0x13c
  3eea2c:	e1a04003 	mov	r4, r3
  3eea30:	ea000003 	b	3eea44 <_ZN5World4LoadEPKc+0x844>
  3eea34:	e2844001 	add	r4, r4, #1	; 0x1
  3eea38:	e1520004 	cmp	r2, r4
  3eea3c:	e1a03004 	mov	r3, r4
  3eea40:	9a00000e 	bls	3eea80 <_ZN5World4LoadEPKc+0x880>
  3eea44:	e595101c 	ldr	r1, [r5, #28]
  3eea48:	e0211396 	mla	r1, r6, r3, r1
  3eea4c:	e5913008 	ldr	r3, [r1, #8]
  3eea50:	e513300c 	ldr	r3, [r3, #-12]
  3eea54:	e3530000 	cmp	r3, #0	; 0x0
  3eea58:	0afffff5 	beq	3eea34 <_ZN5World4LoadEPKc+0x834>
  3eea5c:	e3a02001 	mov	r2, #1	; 0x1
  3eea60:	e2811004 	add	r1, r1, #4	; 0x4
  3eea64:	e1a00005 	mov	r0, r5
  3eea68:	e2844001 	add	r4, r4, #1	; 0x1
  3eea6c:	eb0004cb 	bl	3efda0 <_ZN5World17AddFromDescriptorERKN7Structs15WorldDescriptorEb>
  3eea70:	e5952018 	ldr	r2, [r5, #24]
  3eea74:	e1a03004 	mov	r3, r4
  3eea78:	e1520004 	cmp	r2, r4
  3eea7c:	8afffff0 	bhi	3eea44 <_ZN5World4LoadEPKc+0x844>
  3eea80:	e59dc028 	ldr	ip, [sp, #40]
  3eea84:	e51f337c 	ldr	r3, [pc, #-892]	; 3ee710 <_ZN5World4LoadEPKc+0x510>
  3eea88:	e59d0040 	ldr	r0, [sp, #64]
  3eea8c:	e79c3003 	ldr	r3, [ip, r3]
  3eea90:	e2833008 	add	r3, r3, #8	; 0x8
  3eea94:	e58d30d4 	str	r3, [sp, #212]
  3eea98:	eb051e19 	bl	536304 <_ZN9ResStreamD1Ev>
  3eea9c:	e59d1028 	ldr	r1, [sp, #40]
  3eeaa0:	e59d0044 	ldr	r0, [sp, #68]
  3eeaa4:	e59d250c 	ldr	r2, [sp, #1292]
  3eeaa8:	e7913000 	ldr	r3, [r1, r0]
  3eeaac:	e5933000 	ldr	r3, [r3]
  3eeab0:	e1520003 	cmp	r2, r3
  3eeab4:	1a000035 	bne	3eeb90 <_ZN5World4LoadEPKc+0x990>
  3eeab8:	e28ddf45 	add	sp, sp, #276	; 0x114
  3eeabc:	e28ddb01 	add	sp, sp, #1024	; 0x400
  3eeac0:	ecbd8b02 	vldmia	sp!, {d8}
  3eeac4:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3eeac8:	e59d2028 	ldr	r2, [sp, #40]
  3eeacc:	e1a01009 	mov	r1, r9
  3eead0:	e51f33c4 	ldr	r3, [pc, #-964]	; 3ee714 <_ZN5World4LoadEPKc+0x514>
  3eead4:	e244a00c 	sub	sl, r4, #12	; 0xc
  3eead8:	e7923003 	ldr	r3, [r2, r3]
  3eeadc:	e5933000 	ldr	r3, [r3]
  3eeae0:	e5937058 	ldr	r7, [r3, #88]
  3eeae4:	e1a07507 	lsl	r7, r7, #10
  3eeae8:	e1a00007 	mov	r0, r7
  3eeaec:	ebfe766f 	bl	38c4b0 <_Z11GlitchAllocjN6glitch6memory13E_MEMORY_HINTE>
  3eeaf0:	e1a0b000 	mov	fp, r0
  3eeaf4:	ebfe8ab3 	bl	3915c8 <_Z14GetVideoDriverv>
  3eeaf8:	e1a02009 	mov	r2, r9
  3eeafc:	e3a0c001 	mov	ip, #1	; 0x1
  3eeb00:	e3a03004 	mov	r3, #4	; 0x4
  3eeb04:	e5909000 	ldr	r9, [r0]
  3eeb08:	e1a01000 	mov	r1, r0
  3eeb0c:	e58dc008 	str	ip, [sp, #8]
  3eeb10:	e1a0000a 	mov	r0, sl
  3eeb14:	e88d0880 	stm	sp, {r7, fp}
  3eeb18:	e1a0e00f 	mov	lr, pc
  3eeb1c:	e599f058 	ldr	pc, [r9, #88]
  3eeb20:	e1a00006 	mov	r0, r6
  3eeb24:	e1a0100a 	mov	r1, sl
  3eeb28:	eb00177a 	bl	3f4918 <_ZN5boost13intrusive_ptrIN6glitch5video7IBufferEEaSERKS4_>
  3eeb2c:	e59d00e4 	ldr	r0, [sp, #228]
  3eeb30:	e3500000 	cmp	r0, #0	; 0x0
  3eeb34:	0afffdde 	beq	3ee2b4 <_ZN5World4LoadEPKc+0xb4>
  3eeb38:	ebfe6aa7 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  3eeb3c:	eafffddc 	b	3ee2b4 <_ZN5World4LoadEPKc+0xb4>
  3eeb40:	e51f0430 	ldr	r0, [pc, #-1072]	; 3ee718 <_ZN5World4LoadEPKc+0x518>
  3eeb44:	e3a010a6 	mov	r1, #166	; 0xa6
  3eeb48:	e51f2434 	ldr	r2, [pc, #-1076]	; 3ee71c <_ZN5World4LoadEPKc+0x51c>
  3eeb4c:	e51f3434 	ldr	r3, [pc, #-1076]	; 3ee720 <_ZN5World4LoadEPKc+0x520>
  3eeb50:	e08f0000 	add	r0, pc, r0
  3eeb54:	e08f2002 	add	r2, pc, r2
  3eeb58:	e08f3003 	add	r3, pc, r3
  3eeb5c:	ebfe0a07 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3eeb60:	e5943020 	ldr	r3, [r4, #32]
  3eeb64:	eaffff8c 	b	3ee99c <_ZN5World4LoadEPKc+0x79c>
  3eeb68:	e51f044c 	ldr	r0, [pc, #-1100]	; 3ee724 <_ZN5World4LoadEPKc+0x524>
  3eeb6c:	e3a010a6 	mov	r1, #166	; 0xa6
  3eeb70:	e51f2450 	ldr	r2, [pc, #-1104]	; 3ee728 <_ZN5World4LoadEPKc+0x528>
  3eeb74:	e51f3450 	ldr	r3, [pc, #-1104]	; 3ee72c <_ZN5World4LoadEPKc+0x52c>
  3eeb78:	e08f0000 	add	r0, pc, r0
  3eeb7c:	e08f2002 	add	r2, pc, r2
  3eeb80:	e08f3003 	add	r3, pc, r3
  3eeb84:	ebfe09fd 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3eeb88:	e5943020 	ldr	r3, [r4, #32]
  3eeb8c:	eaffff8b 	b	3ee9c0 <_ZN5World4LoadEPKc+0x7c0>
  3eeb90:	ebfe07a5 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
