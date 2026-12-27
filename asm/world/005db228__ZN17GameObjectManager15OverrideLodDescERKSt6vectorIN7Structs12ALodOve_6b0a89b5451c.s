/* _ZN17GameObjectManager15OverrideLodDescERKSt6vectorIN7Structs12ALodOverrideE13GameAllocatorIS2_EE
 * GameObjectManager::OverrideLodDesc(std::vector<Structs::ALodOverride, GameAllocator<Structs::ALodOverride> > const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5495
 * Address: 0x005db228  Size: 0x3dc
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager; source candidate from embedded path
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Alias symbol indices: 5495
 * Status: analysis listing
 */

005db228 <_ZN17GameObjectManager15OverrideLodDescERKSt6vectorIN7Structs12ALodOverrideE13GameAllocatorIS2_EE>:
  5db228:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5db22c:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  5db230:	e1a09001 	mov	r9, r1
  5db234:	e58d000c 	str	r0, [sp, #12]
  5db238:	e59030c0 	ldr	r3, [r0, #192]
  5db23c:	e59020c4 	ldr	r2, [r0, #196]
  5db240:	e1530002 	cmp	r3, r2
  5db244:	0a00003f 	beq	5db348 <_ZN17GameObjectManager15OverrideLodDescERKSt6vectorIN7Structs12ALodOverrideE13GameAllocatorIS2_EE+0x120>
  5db248:	e59080b4 	ldr	r8, [r0, #180]
  5db24c:	e59060b8 	ldr	r6, [r0, #184]
  5db250:	e1580006 	cmp	r8, r6
  5db254:	0a00002a 	beq	5db304 <_ZN17GameObjectManager15OverrideLodDescERKSt6vectorIN7Structs12ALodOverrideE13GameAllocatorIS2_EE+0xdc>
  5db258:	e59f3398 	ldr	r3, [pc, #920]	; 5db5f8 <_ZN17GameObjectManager15OverrideLodDescERKSt6vectorIN7Structs12ALodOverrideE13GameAllocatorIS2_EE+0x3d0>
  5db25c:	e1a04008 	mov	r4, r8
  5db260:	e79f7003 	ldr	r7, [pc, r3]
  5db264:	e5940054 	ldr	r0, [r4, #84]
  5db268:	e3500000 	cmp	r0, #0	; 0x0
  5db26c:	0a000001 	beq	5db278 <_ZN17GameObjectManager15OverrideLodDescERKSt6vectorIN7Structs12ALodOverrideE13GameAllocatorIS2_EE+0x50>
  5db270:	e3a01000 	mov	r1, #0	; 0x0
  5db274:	ebf6c441 	bl	38c380 <_Z10CustomFreePvi>
  5db278:	e5940040 	ldr	r0, [r4, #64]
  5db27c:	e3500000 	cmp	r0, #0	; 0x0
  5db280:	0a000001 	beq	5db28c <_ZN17GameObjectManager15OverrideLodDescERKSt6vectorIN7Structs12ALodOverrideE13GameAllocatorIS2_EE+0x64>
  5db284:	e3a01000 	mov	r1, #0	; 0x0
  5db288:	ebf6c43c 	bl	38c380 <_Z10CustomFreePvi>
  5db28c:	e594002c 	ldr	r0, [r4, #44]
  5db290:	e3500000 	cmp	r0, #0	; 0x0
  5db294:	0a000001 	beq	5db2a0 <_ZN17GameObjectManager15OverrideLodDescERKSt6vectorIN7Structs12ALodOverrideE13GameAllocatorIS2_EE+0x78>
  5db298:	e3a01000 	mov	r1, #0	; 0x0
  5db29c:	ebf6c437 	bl	38c380 <_Z10CustomFreePvi>
  5db2a0:	e5940020 	ldr	r0, [r4, #32]
  5db2a4:	e3500000 	cmp	r0, #0	; 0x0
  5db2a8:	0a000001 	beq	5db2b4 <_ZN17GameObjectManager15OverrideLodDescERKSt6vectorIN7Structs12ALodOverrideE13GameAllocatorIS2_EE+0x8c>
  5db2ac:	e3a01000 	mov	r1, #0	; 0x0
  5db2b0:	ebf6c432 	bl	38c380 <_Z10CustomFreePvi>
  5db2b4:	e5940014 	ldr	r0, [r4, #20]
  5db2b8:	e3500000 	cmp	r0, #0	; 0x0
  5db2bc:	0a000001 	beq	5db2c8 <_ZN17GameObjectManager15OverrideLodDescERKSt6vectorIN7Structs12ALodOverrideE13GameAllocatorIS2_EE+0xa0>
  5db2c0:	e3a01000 	mov	r1, #0	; 0x0
  5db2c4:	ebf6c42d 	bl	38c380 <_Z10CustomFreePvi>
  5db2c8:	e5945010 	ldr	r5, [r4, #16]
  5db2cc:	e245500c 	sub	r5, r5, #12	; 0xc
  5db2d0:	e1570005 	cmp	r7, r5
  5db2d4:	1a0000b8 	bne	5db5bc <_ZN17GameObjectManager15OverrideLodDescERKSt6vectorIN7Structs12ALodOverrideE13GameAllocatorIS2_EE+0x394>
  5db2d8:	e5940004 	ldr	r0, [r4, #4]
  5db2dc:	e3500000 	cmp	r0, #0	; 0x0
  5db2e0:	0a000001 	beq	5db2ec <_ZN17GameObjectManager15OverrideLodDescERKSt6vectorIN7Structs12ALodOverrideE13GameAllocatorIS2_EE+0xc4>
  5db2e4:	e3a01000 	mov	r1, #0	; 0x0
  5db2e8:	ebf6c424 	bl	38c380 <_Z10CustomFreePvi>
  5db2ec:	e2844060 	add	r4, r4, #96	; 0x60
  5db2f0:	e1560004 	cmp	r6, r4
  5db2f4:	1affffda 	bne	5db264 <_ZN17GameObjectManager15OverrideLodDescERKSt6vectorIN7Structs12ALodOverrideE13GameAllocatorIS2_EE+0x3c>
  5db2f8:	e59d000c 	ldr	r0, [sp, #12]
  5db2fc:	e59030c0 	ldr	r3, [r0, #192]
  5db300:	e59020c4 	ldr	r2, [r0, #196]
  5db304:	e0633002 	rsb	r3, r3, r2
  5db308:	e59d100c 	ldr	r1, [sp, #12]
  5db30c:	e1a032c3 	asr	r3, r3, #5
  5db310:	e28140b4 	add	r4, r1, #180	; 0xb4
  5db314:	e58180b8 	str	r8, [r1, #184]
  5db318:	e1a00004 	mov	r0, r4
  5db31c:	e0832103 	add	r2, r3, r3, lsl #2
  5db320:	e0822202 	add	r2, r2, r2, lsl #4
  5db324:	e0822402 	add	r2, r2, r2, lsl #8
  5db328:	e0822802 	add	r2, r2, r2, lsl #16
  5db32c:	e0831082 	add	r1, r3, r2, lsl #1
  5db330:	eb0012f5 	bl	5dff0c <_ZNSt6vectorIN7Structs7LodDescE13GameAllocatorIS1_EE7reserveEj>
  5db334:	e59d300c 	ldr	r3, [sp, #12]
  5db338:	e1a02004 	mov	r2, r4
  5db33c:	e59300c0 	ldr	r0, [r3, #192]
  5db340:	e59310c4 	ldr	r1, [r3, #196]
  5db344:	eb001339 	bl	5e0030 <_ZSt4copyIN9__gnu_cxx17__normal_iteratorIPN7Structs7LodDescESt6vectorIS3_13GameAllocatorIS3_EEEESt20back_insert_iteratorIS8_EET0_T_SD_SC_>
  5db348:	e5990000 	ldr	r0, [r9]
  5db34c:	e3062db7 	movw	r2, #28087	; 0x6db7
  5db350:	e34b26db 	movt	r2, #46811	; 0xb6db
  5db354:	e58d0010 	str	r0, [sp, #16]
  5db358:	e5991004 	ldr	r1, [r9, #4]
  5db35c:	e0603001 	rsb	r3, r0, r1
  5db360:	e58d1014 	str	r1, [sp, #20]
  5db364:	e1a03143 	asr	r3, r3, #2
  5db368:	e0030392 	mul	r3, r2, r3
  5db36c:	e3530000 	cmp	r3, #0	; 0x0
  5db370:	0a000049 	beq	5db49c <_ZN17GameObjectManager15OverrideLodDescERKSt6vectorIN7Structs12ALodOverrideE13GameAllocatorIS2_EE+0x274>
  5db374:	e3a03000 	mov	r3, #0	; 0x0
  5db378:	e1a0a003 	mov	sl, r3
  5db37c:	e1a0b283 	lsl	fp, r3, #5
  5db380:	e59d200c 	ldr	r2, [sp, #12]
  5db384:	e04bb103 	sub	fp, fp, r3, lsl #2
  5db388:	e59d3010 	ldr	r3, [sp, #16]
  5db38c:	e59270b8 	ldr	r7, [r2, #184]
  5db390:	e59240b4 	ldr	r4, [r2, #180]
  5db394:	e083800b 	add	r8, r3, fp
  5db398:	e1570004 	cmp	r7, r4
  5db39c:	0a000033 	beq	5db470 <_ZN17GameObjectManager15OverrideLodDescERKSt6vectorIN7Structs12ALodOverrideE13GameAllocatorIS2_EE+0x248>
  5db3a0:	e5942010 	ldr	r2, [r4, #16]
  5db3a4:	e5983000 	ldr	r3, [r8]
  5db3a8:	e1a00002 	mov	r0, r2
  5db3ac:	e512600c 	ldr	r6, [r2, #-12]
  5db3b0:	e1a01003 	mov	r1, r3
  5db3b4:	e513500c 	ldr	r5, [r3, #-12]
  5db3b8:	e1550006 	cmp	r5, r6
  5db3bc:	31a02005 	movcc	r2, r5
  5db3c0:	21a02006 	movcs	r2, r6
  5db3c4:	ebf65652 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  5db3c8:	e3500000 	cmp	r0, #0	; 0x0
  5db3cc:	1a000001 	bne	5db3d8 <_ZN17GameObjectManager15OverrideLodDescERKSt6vectorIN7Structs12ALodOverrideE13GameAllocatorIS2_EE+0x1b0>
  5db3d0:	e1560005 	cmp	r6, r5
  5db3d4:	0a000001 	beq	5db3e0 <_ZN17GameObjectManager15OverrideLodDescERKSt6vectorIN7Structs12ALodOverrideE13GameAllocatorIS2_EE+0x1b8>
  5db3d8:	e2844060 	add	r4, r4, #96	; 0x60
  5db3dc:	eaffffed 	b	5db398 <_ZN17GameObjectManager15OverrideLodDescERKSt6vectorIN7Structs12ALodOverrideE13GameAllocatorIS2_EE+0x170>
  5db3e0:	e5943014 	ldr	r3, [r4, #20]
  5db3e4:	e5843018 	str	r3, [r4, #24]
  5db3e8:	e5992000 	ldr	r2, [r9]
  5db3ec:	e082200b 	add	r2, r2, fp
  5db3f0:	e9920003 	ldmib	r2, {r0, r1}
  5db3f4:	e0606001 	rsb	r6, r0, r1
  5db3f8:	e1a06146 	asr	r6, r6, #2
  5db3fc:	e3760107 	cmn	r6, #-1073741823	; 0xc0000001
  5db400:	8a000079 	bhi	5db5ec <_ZN17GameObjectManager15OverrideLodDescERKSt6vectorIN7Structs12ALodOverrideE13GameAllocatorIS2_EE+0x3c4>
  5db404:	e594201c 	ldr	r2, [r4, #28]
  5db408:	e0633002 	rsb	r3, r3, r2
  5db40c:	e1560143 	cmp	r6, r3, asr #2
  5db410:	8a00004c 	bhi	5db548 <_ZN17GameObjectManager15OverrideLodDescERKSt6vectorIN7Structs12ALodOverrideE13GameAllocatorIS2_EE+0x320>
  5db414:	e2842014 	add	r2, r4, #20	; 0x14
  5db418:	eb001373 	bl	5e01ec <_ZSt4copyIN9__gnu_cxx17__normal_iteratorIPfSt6vectorIf13GameAllocatorIfEEEESt20back_insert_iteratorIS6_EET0_T_SB_SA_>
  5db41c:	e5942020 	ldr	r2, [r4, #32]
  5db420:	e5842024 	str	r2, [r4, #36]
  5db424:	e5993000 	ldr	r3, [r9]
  5db428:	e083300b 	add	r3, r3, fp
  5db42c:	e5930010 	ldr	r0, [r3, #16]
  5db430:	e5931014 	ldr	r1, [r3, #20]
  5db434:	e0607001 	rsb	r7, r0, r1
  5db438:	e1a07147 	asr	r7, r7, #2
  5db43c:	e3770107 	cmn	r7, #-1073741823	; 0xc0000001
  5db440:	8a000066 	bhi	5db5e0 <_ZN17GameObjectManager15OverrideLodDescERKSt6vectorIN7Structs12ALodOverrideE13GameAllocatorIS2_EE+0x3b8>
  5db444:	e5943028 	ldr	r3, [r4, #40]
  5db448:	e2846020 	add	r6, r4, #32	; 0x20
  5db44c:	e0622003 	rsb	r2, r2, r3
  5db450:	e1570142 	cmp	r7, r2, asr #2
  5db454:	8a000012 	bhi	5db4a4 <_ZN17GameObjectManager15OverrideLodDescERKSt6vectorIN7Structs12ALodOverrideE13GameAllocatorIS2_EE+0x27c>
  5db458:	e1a02006 	mov	r2, r6
  5db45c:	eb001362 	bl	5e01ec <_ZSt4copyIN9__gnu_cxx17__normal_iteratorIPfSt6vectorIf13GameAllocatorIfEEEESt20back_insert_iteratorIS6_EET0_T_SB_SA_>
  5db460:	e5990000 	ldr	r0, [r9]
  5db464:	e58d0010 	str	r0, [sp, #16]
  5db468:	e5991004 	ldr	r1, [r9, #4]
  5db46c:	e58d1014 	str	r1, [sp, #20]
  5db470:	e59d3014 	ldr	r3, [sp, #20]
  5db474:	e3061db7 	movw	r1, #28087	; 0x6db7
  5db478:	e59d0010 	ldr	r0, [sp, #16]
  5db47c:	e34b16db 	movt	r1, #46811	; 0xb6db
  5db480:	e28aa001 	add	sl, sl, #1	; 0x1
  5db484:	e0602003 	rsb	r2, r0, r3
  5db488:	e1a0300a 	mov	r3, sl
  5db48c:	e1a02142 	asr	r2, r2, #2
  5db490:	e0020291 	mul	r2, r1, r2
  5db494:	e15a0002 	cmp	sl, r2
  5db498:	3affffb7 	bcc	5db37c <_ZN17GameObjectManager15OverrideLodDescERKSt6vectorIN7Structs12ALodOverrideE13GameAllocatorIS2_EE+0x154>
  5db49c:	e28dd01c 	add	sp, sp, #28	; 0x1c
  5db4a0:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5db4a4:	e1a00006 	mov	r0, r6
  5db4a8:	ebf869c0 	bl	3f5bb0 <_ZNKSt6vectorIf13GameAllocatorIfEE4sizeEv>
  5db4ac:	e3570000 	cmp	r7, #0	; 0x0
  5db4b0:	e5948020 	ldr	r8, [r4, #32]
  5db4b4:	01a05007 	moveq	r5, r7
  5db4b8:	e5943024 	ldr	r3, [r4, #36]
  5db4bc:	e1a02000 	mov	r2, r0
  5db4c0:	1a000035 	bne	5db59c <_ZN17GameObjectManager15OverrideLodDescERKSt6vectorIN7Structs12ALodOverrideE13GameAllocatorIS2_EE+0x374>
  5db4c4:	e1580003 	cmp	r8, r3
  5db4c8:	0a00000d 	beq	5db504 <_ZN17GameObjectManager15OverrideLodDescERKSt6vectorIN7Structs12ALodOverrideE13GameAllocatorIS2_EE+0x2dc>
  5db4cc:	e2880004 	add	r0, r8, #4	; 0x4
  5db4d0:	e3a01000 	mov	r1, #0	; 0x0
  5db4d4:	e0603003 	rsb	r3, r0, r3
  5db4d8:	e3c30003 	bic	r0, r3, #3	; 0x3
  5db4dc:	e2800004 	add	r0, r0, #4	; 0x4
  5db4e0:	e0853001 	add	r3, r5, r1
  5db4e4:	e3530000 	cmp	r3, #0	; 0x0
  5db4e8:	10883001 	addne	r3, r8, r1
  5db4ec:	1dd37a00 	fldsne	s15, [r3]
  5db4f0:	1e173a90 	fmrsne	r3, s15
  5db4f4:	17853001 	strne	r3, [r5, r1]
  5db4f8:	e2811004 	add	r1, r1, #4	; 0x4
  5db4fc:	e1510000 	cmp	r1, r0
  5db500:	1afffff6 	bne	5db4e0 <_ZN17GameObjectManager15OverrideLodDescERKSt6vectorIN7Structs12ALodOverrideE13GameAllocatorIS2_EE+0x2b8>
  5db504:	e5940020 	ldr	r0, [r4, #32]
  5db508:	e3500000 	cmp	r0, #0	; 0x0
  5db50c:	0a000003 	beq	5db520 <_ZN17GameObjectManager15OverrideLodDescERKSt6vectorIN7Structs12ALodOverrideE13GameAllocatorIS2_EE+0x2f8>
  5db510:	e3a01000 	mov	r1, #0	; 0x0
  5db514:	e58d2004 	str	r2, [sp, #4]
  5db518:	ebf6c398 	bl	38c380 <_Z10CustomFreePvi>
  5db51c:	e59d2004 	ldr	r2, [sp, #4]
  5db520:	e5845020 	str	r5, [r4, #32]
  5db524:	e0857007 	add	r7, r5, r7
  5db528:	e0852102 	add	r2, r5, r2, lsl #2
  5db52c:	e5847028 	str	r7, [r4, #40]
  5db530:	e5842024 	str	r2, [r4, #36]
  5db534:	e5993000 	ldr	r3, [r9]
  5db538:	e083b00b 	add	fp, r3, fp
  5db53c:	e59b1014 	ldr	r1, [fp, #20]
  5db540:	e59b0010 	ldr	r0, [fp, #16]
  5db544:	eaffffc3 	b	5db458 <_ZN17GameObjectManager15OverrideLodDescERKSt6vectorIN7Structs12ALodOverrideE13GameAllocatorIS2_EE+0x230>
  5db548:	e3560000 	cmp	r6, #0	; 0x0
  5db54c:	01a05006 	moveq	r5, r6
  5db550:	1a00000c 	bne	5db588 <_ZN17GameObjectManager15OverrideLodDescERKSt6vectorIN7Structs12ALodOverrideE13GameAllocatorIS2_EE+0x360>
  5db554:	e5940014 	ldr	r0, [r4, #20]
  5db558:	e3500000 	cmp	r0, #0	; 0x0
  5db55c:	0a000001 	beq	5db568 <_ZN17GameObjectManager15OverrideLodDescERKSt6vectorIN7Structs12ALodOverrideE13GameAllocatorIS2_EE+0x340>
  5db560:	e3a01000 	mov	r1, #0	; 0x0
  5db564:	ebf6c385 	bl	38c380 <_Z10CustomFreePvi>
  5db568:	e5845014 	str	r5, [r4, #20]
  5db56c:	e0856006 	add	r6, r5, r6
  5db570:	e5845018 	str	r5, [r4, #24]
  5db574:	e584601c 	str	r6, [r4, #28]
  5db578:	e5993000 	ldr	r3, [r9]
  5db57c:	e083300b 	add	r3, r3, fp
  5db580:	e9930003 	ldmib	r3, {r0, r1}
  5db584:	eaffffa2 	b	5db414 <_ZN17GameObjectManager15OverrideLodDescERKSt6vectorIN7Structs12ALodOverrideE13GameAllocatorIS2_EE+0x1ec>
  5db588:	e1a06106 	lsl	r6, r6, #2
  5db58c:	e1a00006 	mov	r0, r6
  5db590:	ebf6c374 	bl	38c368 <_Z11CustomAllocj>
  5db594:	e1a05000 	mov	r5, r0
  5db598:	eaffffed 	b	5db554 <_ZN17GameObjectManager15OverrideLodDescERKSt6vectorIN7Structs12ALodOverrideE13GameAllocatorIS2_EE+0x32c>
  5db59c:	e1a07107 	lsl	r7, r7, #2
  5db5a0:	e58d2004 	str	r2, [sp, #4]
  5db5a4:	e1a00007 	mov	r0, r7
  5db5a8:	e58d3008 	str	r3, [sp, #8]
  5db5ac:	ebf6c36d 	bl	38c368 <_Z11CustomAllocj>
  5db5b0:	e99d000c 	ldmib	sp, {r2, r3}
  5db5b4:	e1a05000 	mov	r5, r0
  5db5b8:	eaffffc1 	b	5db4c4 <_ZN17GameObjectManager15OverrideLodDescERKSt6vectorIN7Structs12ALodOverrideE13GameAllocatorIS2_EE+0x29c>
  5db5bc:	e2850008 	add	r0, r5, #8	; 0x8
  5db5c0:	e3e01000 	mvn	r1, #0	; 0x0
  5db5c4:	eb1aa245 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5db5c8:	e3500000 	cmp	r0, #0	; 0x0
  5db5cc:	caffff41 	bgt	5db2d8 <_ZN17GameObjectManager15OverrideLodDescERKSt6vectorIN7Structs12ALodOverrideE13GameAllocatorIS2_EE+0xb0>
  5db5d0:	e1a00005 	mov	r0, r5
  5db5d4:	e3a01000 	mov	r1, #0	; 0x0
  5db5d8:	ebf6c368 	bl	38c380 <_Z10CustomFreePvi>
  5db5dc:	eaffff3d 	b	5db2d8 <_ZN17GameObjectManager15OverrideLodDescERKSt6vectorIN7Structs12ALodOverrideE13GameAllocatorIS2_EE+0xb0>
  5db5e0:	e59f0014 	ldr	r0, [pc, #20]	; 5db5fc <_ZN17GameObjectManager15OverrideLodDescERKSt6vectorIN7Structs12ALodOverrideE13GameAllocatorIS2_EE+0x3d4>
  5db5e4:	e08f0000 	add	r0, pc, r0
  5db5e8:	eb1977d0 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  5db5ec:	e59f000c 	ldr	r0, [pc, #12]	; 5db600 <_ZN17GameObjectManager15OverrideLodDescERKSt6vectorIN7Structs12ALodOverrideE13GameAllocatorIS2_EE+0x3d8>
  5db5f0:	e08f0000 	add	r0, pc, r0
  5db5f4:	eb1977cd 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  5db5f8:	008ae3fc 	.word	0x008ae3fc
  5db5fc:	007524e8 	.word	0x007524e8
  5db600:	007524dc 	.word	0x007524dc
