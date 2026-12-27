/* _ZN9SpawnZone5SpawnEN9SpawnType4EnumEb
 * SpawnZone::Spawn(SpawnType::Enum, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18661
 * Address: 0x004c6298  Size: 0x700
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnZone
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 18661
 * Status: analysis listing
 */

004c6298 <_ZN9SpawnZone5SpawnEN9SpawnType4EnumEb>:
  4c6298:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4c629c:	ed2d8b02 	vstmdb	sp!, {d8}
  4c62a0:	e24ddf43 	sub	sp, sp, #268	; 0x10c
  4c62a4:	e59f8124 	ldr	r8, [pc, #292]	; 4c63d0 <_ZN9SpawnZone5SpawnEN9SpawnType4EnumEb+0x138>
  4c62a8:	e1a05000 	mov	r5, r0
  4c62ac:	e58d200c 	str	r2, [sp, #12]
  4c62b0:	e5903088 	ldr	r3, [r0, #136]
  4c62b4:	e08f8008 	add	r8, pc, r8
  4c62b8:	e1530001 	cmp	r3, r1
  4c62bc:	0a000003 	beq	4c62d0 <_ZN9SpawnZone5SpawnEN9SpawnType4EnumEb+0x38>
  4c62c0:	e3a00000 	mov	r0, #0	; 0x0
  4c62c4:	e28ddf43 	add	sp, sp, #268	; 0x10c
  4c62c8:	ecbd8b02 	vldmia	sp!, {d8}
  4c62cc:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4c62d0:	ebfaac84 	bl	3714e8 <_ZN3glf11GlobalsBaseD1Ev-0x60>
  4c62d4:	e59f30f8 	ldr	r3, [pc, #248]	; 4c63d4 <_ZN9SpawnZone5SpawnEN9SpawnType4EnumEb+0x13c>
  4c62d8:	e59f90f8 	ldr	r9, [pc, #248]	; 4c63d8 <_ZN9SpawnZone5SpawnEN9SpawnType4EnumEb+0x140>
  4c62dc:	e28d00f8 	add	r0, sp, #248	; 0xf8
  4c62e0:	e7983003 	ldr	r3, [r8, r3]
  4c62e4:	e5933000 	ldr	r3, [r3]
  4c62e8:	e1a01003 	mov	r1, r3
  4c62ec:	e5933000 	ldr	r3, [r3]
  4c62f0:	e1a0e00f 	mov	lr, pc
  4c62f4:	e593f06c 	ldr	pc, [r3, #108]
  4c62f8:	e7983009 	ldr	r3, [r8, r9]
  4c62fc:	e3e01000 	mvn	r1, #0	; 0x0
  4c6300:	e58d1094 	str	r1, [sp, #148]
  4c6304:	eeb77a00 	fconsts	s14, #112
  4c6308:	eddf7a2e 	flds	s15, [pc, #184]
  4c630c:	e5930004 	ldr	r0, [r3, #4]
  4c6310:	edcd7a2c 	fsts	s15, [sp, #176]
  4c6314:	e5932000 	ldr	r2, [r3]
  4c6318:	edcd7a1d 	fsts	s15, [sp, #116]
  4c631c:	edcd7a1e 	fsts	s15, [sp, #120]
  4c6320:	edcd7a1f 	fsts	s15, [sp, #124]
  4c6324:	e0621000 	rsb	r1, r2, r0
  4c6328:	edcd7a20 	fsts	s15, [sp, #128]
  4c632c:	edcd7a21 	fsts	s15, [sp, #132]
  4c6330:	edcd7a22 	fsts	s15, [sp, #136]
  4c6334:	e1a01141 	asr	r1, r1, #2
  4c6338:	edcd7a27 	fsts	s15, [sp, #156]
  4c633c:	edcd7a28 	fsts	s15, [sp, #160]
  4c6340:	edcd7a29 	fsts	s15, [sp, #164]
  4c6344:	e0811081 	add	r1, r1, r1, lsl #1
  4c6348:	edcd7a2a 	fsts	s15, [sp, #168]
  4c634c:	edcd7a2b 	fsts	s15, [sp, #172]
  4c6350:	e0811181 	add	r1, r1, r1, lsl #3
  4c6354:	ed8d7a23 	fsts	s14, [sp, #140]
  4c6358:	e0611481 	rsb	r1, r1, r1, lsl #9
  4c635c:	e0811901 	add	r1, r1, r1, lsl #18
  4c6360:	e2611000 	rsb	r1, r1, #0	; 0x0
  4c6364:	e3510000 	cmp	r1, #0	; 0x0
  4c6368:	1a000140 	bne	4c6870 <_ZN9SpawnZone5SpawnEN9SpawnType4EnumEb+0x5d8>
  4c636c:	e28d2070 	add	r2, sp, #112	; 0x70
  4c6370:	eb0160d1 	bl	51e6bc <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x3800>
  4c6374:	e59530b0 	ldr	r3, [r5, #176]
  4c6378:	e59520b4 	ldr	r2, [r5, #180]
  4c637c:	e0632002 	rsb	r2, r3, r2
  4c6380:	e1b02122 	lsrs	r2, r2, #2
  4c6384:	0a000092 	beq	4c65d4 <_ZN9SpawnZone5SpawnEN9SpawnType4EnumEb+0x33c>
  4c6388:	e59f104c 	ldr	r1, [pc, #76]	; 4c63dc <_ZN9SpawnZone5SpawnEN9SpawnType4EnumEb+0x144>
  4c638c:	e28d20ec 	add	r2, sp, #236	; 0xec
  4c6390:	e58d9008 	str	r9, [sp, #8]
  4c6394:	e3a06000 	mov	r6, #0	; 0x0
  4c6398:	ed9f8a0a 	flds	s16, [pc, #40]
  4c639c:	eddf8a0a 	flds	s17, [pc, #40]
  4c63a0:	e58d1010 	str	r1, [sp, #16]
  4c63a4:	e1a0b002 	mov	fp, r2
  4c63a8:	e28d10c8 	add	r1, sp, #200	; 0xc8
  4c63ac:	e1a09008 	mov	r9, r8
  4c63b0:	e58d1018 	str	r1, [sp, #24]
  4c63b4:	e28d10bc 	add	r1, sp, #188	; 0xbc
  4c63b8:	e58d101c 	str	r1, [sp, #28]
  4c63bc:	e28d1f41 	add	r1, sp, #260	; 0x104
  4c63c0:	e58d1014 	str	r1, [sp, #20]
  4c63c4:	ea00000b 	b	4c63f8 <_ZN9SpawnZone5SpawnEN9SpawnType4EnumEb+0x160>
  4c63c8:	00000000 	.word	0x00000000
  4c63cc:	30000000 	.word	0x30000000
  4c63d0:	009bf1f0 	.word	0x009bf1f0
  4c63d4:	00003748 	.word	0x00003748
  4c63d8:	000015b4 	.word	0x000015b4
  4c63dc:	00003d68 	.word	0x00003d68
  4c63e0:	e59530b0 	ldr	r3, [r5, #176]
  4c63e4:	e2866001 	add	r6, r6, #1	; 0x1
  4c63e8:	e59520b4 	ldr	r2, [r5, #180]
  4c63ec:	e0632002 	rsb	r2, r3, r2
  4c63f0:	e1560142 	cmp	r6, r2, asr #2
  4c63f4:	2a000074 	bcs	4c65cc <_ZN9SpawnZone5SpawnEN9SpawnType4EnumEb+0x334>
  4c63f8:	e7934106 	ldr	r4, [r3, r6, lsl #2]
  4c63fc:	ed8d8a3b 	fsts	s16, [sp, #236]
  4c6400:	ed8d8a3c 	fsts	s16, [sp, #240]
  4c6404:	ed8d8a3d 	fsts	s16, [sp, #244]
  4c6408:	e5d47000 	ldrb	r7, [r4]
  4c640c:	e3570001 	cmp	r7, #1	; 0x1
  4c6410:	0a000133 	beq	4c68e4 <_ZN9SpawnZone5SpawnEN9SpawnType4EnumEb+0x64c>
  4c6414:	e3570003 	cmp	r7, #3	; 0x3
  4c6418:	0a000116 	beq	4c6878 <_ZN9SpawnZone5SpawnEN9SpawnType4EnumEb+0x5e0>
  4c641c:	e3570002 	cmp	r7, #2	; 0x2
  4c6420:	0a00013a 	beq	4c6910 <_ZN9SpawnZone5SpawnEN9SpawnType4EnumEb+0x678>
  4c6424:	e3a07001 	mov	r7, #1	; 0x1
  4c6428:	edd47a01 	flds	s15, [r4, #4]
  4c642c:	e1a08007 	mov	r8, r7
  4c6430:	edcd7a3b 	fsts	s15, [sp, #236]
  4c6434:	edd47a02 	flds	s15, [r4, #8]
  4c6438:	edcd7a3c 	fsts	s15, [sp, #240]
  4c643c:	edd47a03 	flds	s15, [r4, #12]
  4c6440:	edcd7a3d 	fsts	s15, [sp, #244]
  4c6444:	e1a00005 	mov	r0, r5
  4c6448:	e1a01004 	mov	r1, r4
  4c644c:	e1a0200b 	mov	r2, fp
  4c6450:	e1a03008 	mov	r3, r8
  4c6454:	e58d7000 	str	r7, [sp]
  4c6458:	ebfff6ca 	bl	4c3f88 <_ZNK9SpawnZone8canSpawnERK14SpawnPointInfoRKN6glitch4core8vector3dIfEEii>
  4c645c:	e3500000 	cmp	r0, #0	; 0x0
  4c6460:	0affffde 	beq	4c63e0 <_ZN9SpawnZone5SpawnEN9SpawnType4EnumEb+0x148>
  4c6464:	e59d1008 	ldr	r1, [sp, #8]
  4c6468:	e3e03000 	mvn	r3, #0	; 0x0
  4c646c:	e58d3048 	str	r3, [sp, #72]
  4c6470:	eef77a00 	fconsts	s15, #112
  4c6474:	ed8d8a0a 	fsts	s16, [sp, #40]
  4c6478:	ed8d8a0b 	fsts	s16, [sp, #44]
  4c647c:	e799a001 	ldr	sl, [r9, r1]
  4c6480:	ed8d8a0c 	fsts	s16, [sp, #48]
  4c6484:	ed8d8a0d 	fsts	s16, [sp, #52]
  4c6488:	ed8d8a0e 	fsts	s16, [sp, #56]
  4c648c:	ed8d8a0f 	fsts	s16, [sp, #60]
  4c6490:	ed8d8a14 	fsts	s16, [sp, #80]
  4c6494:	e59a0004 	ldr	r0, [sl, #4]
  4c6498:	ed8d8a15 	fsts	s16, [sp, #84]
  4c649c:	e59a2000 	ldr	r2, [sl]
  4c64a0:	ed8d8a16 	fsts	s16, [sp, #88]
  4c64a4:	ed8d8a17 	fsts	s16, [sp, #92]
  4c64a8:	ed8d8a18 	fsts	s16, [sp, #96]
  4c64ac:	e0623000 	rsb	r3, r2, r0
  4c64b0:	ed8d8a19 	fsts	s16, [sp, #100]
  4c64b4:	e1a03143 	asr	r3, r3, #2
  4c64b8:	edcd7a10 	fsts	s15, [sp, #64]
  4c64bc:	e0833083 	add	r3, r3, r3, lsl #1
  4c64c0:	e0833183 	add	r3, r3, r3, lsl #3
  4c64c4:	e0633483 	rsb	r3, r3, r3, lsl #9
  4c64c8:	e0833903 	add	r3, r3, r3, lsl #18
  4c64cc:	e2633000 	rsb	r3, r3, #0	; 0x0
  4c64d0:	e2933001 	adds	r3, r3, #1	; 0x1
  4c64d4:	3a0000fd 	bcc	4c68d0 <_ZN9SpawnZone5SpawnEN9SpawnType4EnumEb+0x638>
  4c64d8:	e3a0104c 	mov	r1, #76	; 0x4c
  4c64dc:	e0232391 	mla	r3, r1, r3, r2
  4c64e0:	e58a3004 	str	r3, [sl, #4]
  4c64e4:	e5d42000 	ldrb	r2, [r4]
  4c64e8:	e243004c 	sub	r0, r3, #76	; 0x4c
  4c64ec:	e543204c 	strb	r2, [r3, #-76]
  4c64f0:	edd47a01 	flds	s15, [r4, #4]
  4c64f4:	edc07a01 	fsts	s15, [r0, #4]
  4c64f8:	edd47a02 	flds	s15, [r4, #8]
  4c64fc:	edc07a02 	fsts	s15, [r0, #8]
  4c6500:	edd47a03 	flds	s15, [r4, #12]
  4c6504:	edc07a03 	fsts	s15, [r0, #12]
  4c6508:	edd47a04 	flds	s15, [r4, #16]
  4c650c:	edc07a04 	fsts	s15, [r0, #16]
  4c6510:	edd47a05 	flds	s15, [r4, #20]
  4c6514:	edc07a05 	fsts	s15, [r0, #20]
  4c6518:	edd47a06 	flds	s15, [r4, #24]
  4c651c:	edc07a06 	fsts	s15, [r0, #24]
  4c6520:	edd47a07 	flds	s15, [r4, #28]
  4c6524:	edc07a07 	fsts	s15, [r0, #28]
  4c6528:	e5943020 	ldr	r3, [r4, #32]
  4c652c:	e5803020 	str	r3, [r0, #32]
  4c6530:	e5943024 	ldr	r3, [r4, #36]
  4c6534:	e5803024 	str	r3, [r0, #36]
  4c6538:	edd47a0a 	flds	s15, [r4, #40]
  4c653c:	edc07a0a 	fsts	s15, [r0, #40]
  4c6540:	eddd7a3b 	flds	s15, [sp, #236]
  4c6544:	edc07a0b 	fsts	s15, [r0, #44]
  4c6548:	eddd7a3c 	flds	s15, [sp, #240]
  4c654c:	edc07a0c 	fsts	s15, [r0, #48]
  4c6550:	eddd7a3d 	flds	s15, [sp, #244]
  4c6554:	edc07a0d 	fsts	s15, [r0, #52]
  4c6558:	eddd7a3e 	flds	s15, [sp, #248]
  4c655c:	ed9d6a3b 	flds	s12, [sp, #236]
  4c6560:	ee366a67 	fsubs	s12, s12, s15
  4c6564:	eddd6a3d 	flds	s13, [sp, #244]
  4c6568:	eddd7a40 	flds	s15, [sp, #256]
  4c656c:	ed9d7a3f 	flds	s14, [sp, #252]
  4c6570:	eddd5a3c 	flds	s11, [sp, #240]
  4c6574:	ee767ae7 	fsubs	s15, s13, s15
  4c6578:	ed806a0e 	fsts	s12, [r0, #56]
  4c657c:	e59d2008 	ldr	r2, [sp, #8]
  4c6580:	e5807048 	str	r7, [r0, #72]
  4c6584:	e5808044 	str	r8, [r0, #68]
  4c6588:	e59d1010 	ldr	r1, [sp, #16]
  4c658c:	e7993002 	ldr	r3, [r9, r2]
  4c6590:	e7992001 	ldr	r2, [r9, r1]
  4c6594:	ee357ac7 	fsubs	s14, s11, s14
  4c6598:	edc07a10 	fsts	s15, [r0, #64]
  4c659c:	ed807a0f 	fsts	s14, [r0, #60]
  4c65a0:	e893000a 	ldm	r3, {r1, r3}
  4c65a4:	e5922000 	ldr	r2, [r2]
  4c65a8:	e0613003 	rsb	r3, r1, r3
  4c65ac:	e1a03143 	asr	r3, r3, #2
  4c65b0:	e0833083 	add	r3, r3, r3, lsl #1
  4c65b4:	e0833183 	add	r3, r3, r3, lsl #3
  4c65b8:	e0633483 	rsb	r3, r3, r3, lsl #9
  4c65bc:	e0833903 	add	r3, r3, r3, lsl #18
  4c65c0:	e2633000 	rsb	r3, r3, #0	; 0x0
  4c65c4:	e1520003 	cmp	r2, r3
  4c65c8:	8affff84 	bhi	4c63e0 <_ZN9SpawnZone5SpawnEN9SpawnType4EnumEb+0x148>
  4c65cc:	e1a08009 	mov	r8, r9
  4c65d0:	e59d9008 	ldr	r9, [sp, #8]
  4c65d4:	e7986009 	ldr	r6, [r8, r9]
  4c65d8:	e8960090 	ldm	r6, {r4, r7}
  4c65dc:	e1540007 	cmp	r4, r7
  4c65e0:	0a00007a 	beq	4c67d0 <_ZN9SpawnZone5SpawnEN9SpawnType4EnumEb+0x538>
  4c65e4:	e064a007 	rsb	sl, r4, r7
  4c65e8:	e1a00004 	mov	r0, r4
  4c65ec:	e1a01007 	mov	r1, r7
  4c65f0:	e1a0314a 	asr	r3, sl, #2
  4c65f4:	e0833083 	add	r3, r3, r3, lsl #1
  4c65f8:	e0833183 	add	r3, r3, r3, lsl #3
  4c65fc:	e0633483 	rsb	r3, r3, r3, lsl #9
  4c6600:	e0833903 	add	r3, r3, r3, lsl #18
  4c6604:	e2632000 	rsb	r2, r3, #0	; 0x0
  4c6608:	e16f2f12 	clz	r2, r2
  4c660c:	e262201f 	rsb	r2, r2, #31	; 0x1f
  4c6610:	e1a02082 	lsl	r2, r2, #1
  4c6614:	eb014109 	bl	516a40 <_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIP13PossibleSpawnSt6vectorIS2_13GameAllocatorIS2_EEEEiEvT_S9_T0_>
  4c6618:	e300350b 	movw	r3, #1291	; 0x50b
  4c661c:	e15a0003 	cmp	sl, r3
  4c6620:	da0000d6 	ble	4c6980 <_ZN9SpawnZone5SpawnEN9SpawnType4EnumEb+0x6e8>
  4c6624:	e284ad13 	add	sl, r4, #1216	; 0x4c0
  4c6628:	e1a00004 	mov	r0, r4
  4c662c:	e1a0100a 	mov	r1, sl
  4c6630:	eb014993 	bl	518c84 <_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIP13PossibleSpawnSt6vectorIS2_13GameAllocatorIS2_EEEEEvT_S9_>
  4c6634:	e157000a 	cmp	r7, sl
  4c6638:	11a0100a 	movne	r1, sl
  4c663c:	158d5008 	strne	r5, [sp, #8]
  4c6640:	11a0b008 	movne	fp, r8
  4c6644:	0a0000d0 	beq	4c698c <_ZN9SpawnZone5SpawnEN9SpawnType4EnumEb+0x6f4>
  4c6648:	ed917a10 	flds	s14, [r1, #64]
  4c664c:	ed517a03 	flds	s15, [r1, #-12]
  4c6650:	eef47ac7 	fcmpes	s15, s14
  4c6654:	e1a02001 	mov	r2, r1
  4c6658:	e5d18000 	ldrb	r8, [r1]
  4c665c:	edd10a01 	flds	s1, [r1, #4]
  4c6660:	ed911a02 	flds	s2, [r1, #8]
  4c6664:	edd11a03 	flds	s3, [r1, #12]
  4c6668:	edd13a07 	flds	s7, [r1, #28]
  4c666c:	ed913a06 	flds	s6, [r1, #24]
  4c6670:	eef1fa10 	fmstat
  4c6674:	edd12a05 	flds	s5, [r1, #20]
  4c6678:	ed912a04 	flds	s4, [r1, #16]
  4c667c:	e5916020 	ldr	r6, [r1, #32]
  4c6680:	e5915024 	ldr	r5, [r1, #36]
  4c6684:	ed914a0a 	flds	s8, [r1, #40]
  4c6688:	edd14a0b 	flds	s9, [r1, #44]
  4c668c:	ed915a0c 	flds	s10, [r1, #48]
  4c6690:	edd15a0d 	flds	s11, [r1, #52]
  4c6694:	ed916a0e 	flds	s12, [r1, #56]
  4c6698:	edd16a0f 	flds	s13, [r1, #60]
  4c669c:	e5914044 	ldr	r4, [r1, #68]
  4c66a0:	e591a048 	ldr	sl, [r1, #72]
  4c66a4:	5a00002e 	bpl	4c6764 <_ZN9SpawnZone5SpawnEN9SpawnType4EnumEb+0x4cc>
  4c66a8:	e241304c 	sub	r3, r1, #76	; 0x4c
  4c66ac:	e1a0c001 	mov	ip, r1
  4c66b0:	e5d31000 	ldrb	r1, [r3]
  4c66b4:	e5c21000 	strb	r1, [r2]
  4c66b8:	edd37a01 	flds	s15, [r3, #4]
  4c66bc:	edc27a01 	fsts	s15, [r2, #4]
  4c66c0:	edd37a02 	flds	s15, [r3, #8]
  4c66c4:	edc27a02 	fsts	s15, [r2, #8]
  4c66c8:	edd37a03 	flds	s15, [r3, #12]
  4c66cc:	edc27a03 	fsts	s15, [r2, #12]
  4c66d0:	edd37a04 	flds	s15, [r3, #16]
  4c66d4:	edc27a04 	fsts	s15, [r2, #16]
  4c66d8:	edd37a05 	flds	s15, [r3, #20]
  4c66dc:	edc27a05 	fsts	s15, [r2, #20]
  4c66e0:	edd37a06 	flds	s15, [r3, #24]
  4c66e4:	edc27a06 	fsts	s15, [r2, #24]
  4c66e8:	edd37a07 	flds	s15, [r3, #28]
  4c66ec:	edc27a07 	fsts	s15, [r2, #28]
  4c66f0:	e5931020 	ldr	r1, [r3, #32]
  4c66f4:	e5821020 	str	r1, [r2, #32]
  4c66f8:	e5931024 	ldr	r1, [r3, #36]
  4c66fc:	e5821024 	str	r1, [r2, #36]
  4c6700:	edd37a0a 	flds	s15, [r3, #40]
  4c6704:	edc27a0a 	fsts	s15, [r2, #40]
  4c6708:	edd37a0b 	flds	s15, [r3, #44]
  4c670c:	edc27a0b 	fsts	s15, [r2, #44]
  4c6710:	edd37a0c 	flds	s15, [r3, #48]
  4c6714:	edc27a0c 	fsts	s15, [r2, #48]
  4c6718:	edd37a0d 	flds	s15, [r3, #52]
  4c671c:	edc27a0d 	fsts	s15, [r2, #52]
  4c6720:	edd37a0e 	flds	s15, [r3, #56]
  4c6724:	edc27a0e 	fsts	s15, [r2, #56]
  4c6728:	edd37a0f 	flds	s15, [r3, #60]
  4c672c:	edc27a0f 	fsts	s15, [r2, #60]
  4c6730:	edd37a10 	flds	s15, [r3, #64]
  4c6734:	edc27a10 	fsts	s15, [r2, #64]
  4c6738:	e5931044 	ldr	r1, [r3, #68]
  4c673c:	e5821044 	str	r1, [r2, #68]
  4c6740:	e5931048 	ldr	r1, [r3, #72]
  4c6744:	e5821048 	str	r1, [r2, #72]
  4c6748:	ed537a03 	flds	s15, [r3, #-12]
  4c674c:	eef47ac7 	fcmpes	s15, s14
  4c6750:	e1a02003 	mov	r2, r3
  4c6754:	e243304c 	sub	r3, r3, #76	; 0x4c
  4c6758:	eef1fa10 	fmstat
  4c675c:	4affffd3 	bmi	4c66b0 <_ZN9SpawnZone5SpawnEN9SpawnType4EnumEb+0x418>
  4c6760:	e1a0100c 	mov	r1, ip
  4c6764:	e281104c 	add	r1, r1, #76	; 0x4c
  4c6768:	e582a048 	str	sl, [r2, #72]
  4c676c:	e1570001 	cmp	r7, r1
  4c6770:	e5c28000 	strb	r8, [r2]
  4c6774:	edc20a01 	fsts	s1, [r2, #4]
  4c6778:	ed821a02 	fsts	s2, [r2, #8]
  4c677c:	edc21a03 	fsts	s3, [r2, #12]
  4c6780:	ed822a04 	fsts	s4, [r2, #16]
  4c6784:	edc22a05 	fsts	s5, [r2, #20]
  4c6788:	ed823a06 	fsts	s6, [r2, #24]
  4c678c:	edc23a07 	fsts	s7, [r2, #28]
  4c6790:	e5826020 	str	r6, [r2, #32]
  4c6794:	e5825024 	str	r5, [r2, #36]
  4c6798:	ed824a0a 	fsts	s8, [r2, #40]
  4c679c:	edc24a0b 	fsts	s9, [r2, #44]
  4c67a0:	ed825a0c 	fsts	s10, [r2, #48]
  4c67a4:	edc25a0d 	fsts	s11, [r2, #52]
  4c67a8:	ed826a0e 	fsts	s12, [r2, #56]
  4c67ac:	edc26a0f 	fsts	s13, [r2, #60]
  4c67b0:	ed827a10 	fsts	s14, [r2, #64]
  4c67b4:	e5824044 	str	r4, [r2, #68]
  4c67b8:	1affffa2 	bne	4c6648 <_ZN9SpawnZone5SpawnEN9SpawnType4EnumEb+0x3b0>
  4c67bc:	e79b3009 	ldr	r3, [fp, r9]
  4c67c0:	e1a0800b 	mov	r8, fp
  4c67c4:	e59d5008 	ldr	r5, [sp, #8]
  4c67c8:	e5934004 	ldr	r4, [r3, #4]
  4c67cc:	e5937000 	ldr	r7, [r3]
  4c67d0:	e0673004 	rsb	r3, r7, r4
  4c67d4:	e1a03143 	asr	r3, r3, #2
  4c67d8:	e0833083 	add	r3, r3, r3, lsl #1
  4c67dc:	e0833183 	add	r3, r3, r3, lsl #3
  4c67e0:	e0633483 	rsb	r3, r3, r3, lsl #9
  4c67e4:	e0833903 	add	r3, r3, r3, lsl #18
  4c67e8:	e3530000 	cmp	r3, #0	; 0x0
  4c67ec:	0afffeb3 	beq	4c62c0 <_ZN9SpawnZone5SpawnEN9SpawnType4EnumEb+0x28>
  4c67f0:	e3a03000 	mov	r3, #0	; 0x0
  4c67f4:	e3a0604c 	mov	r6, #76	; 0x4c
  4c67f8:	e1a04003 	mov	r4, r3
  4c67fc:	e1a0c007 	mov	ip, r7
  4c6800:	e59da00c 	ldr	sl, [sp, #12]
  4c6804:	ea00000b 	b	4c6838 <_ZN9SpawnZone5SpawnEN9SpawnType4EnumEb+0x5a0>
  4c6808:	e7981009 	ldr	r1, [r8, r9]
  4c680c:	e5912004 	ldr	r2, [r1, #4]
  4c6810:	e591c000 	ldr	ip, [r1]
  4c6814:	e06c2002 	rsb	r2, ip, r2
  4c6818:	e1a02142 	asr	r2, r2, #2
  4c681c:	e0822082 	add	r2, r2, r2, lsl #1
  4c6820:	e0822182 	add	r2, r2, r2, lsl #3
  4c6824:	e0622482 	rsb	r2, r2, r2, lsl #9
  4c6828:	e0822902 	add	r2, r2, r2, lsl #18
  4c682c:	e2622000 	rsb	r2, r2, #0	; 0x0
  4c6830:	e1540002 	cmp	r4, r2
  4c6834:	2afffea2 	bcs	4c62c4 <_ZN9SpawnZone5SpawnEN9SpawnType4EnumEb+0x2c>
  4c6838:	e02cc396 	mla	ip, r6, r3, ip
  4c683c:	e1a00005 	mov	r0, r5
  4c6840:	e2844001 	add	r4, r4, #1	; 0x1
  4c6844:	e1a0100c 	mov	r1, ip
  4c6848:	e28c202c 	add	r2, ip, #44	; 0x2c
  4c684c:	e59c3044 	ldr	r3, [ip, #68]
  4c6850:	e59cc048 	ldr	ip, [ip, #72]
  4c6854:	e58da004 	str	sl, [sp, #4]
  4c6858:	e58dc000 	str	ip, [sp]
  4c685c:	ebfffde5 	bl	4c5ff8 <_ZN9SpawnZone5SpawnERK14SpawnPointInfoRKN6glitch4core8vector3dIfEEiib>
  4c6860:	e1a03004 	mov	r3, r4
  4c6864:	e3500000 	cmp	r0, #0	; 0x0
  4c6868:	0affffe6 	beq	4c6808 <_ZN9SpawnZone5SpawnEN9SpawnType4EnumEb+0x570>
  4c686c:	eafffe94 	b	4c62c4 <_ZN9SpawnZone5SpawnEN9SpawnType4EnumEb+0x2c>
  4c6870:	e5832004 	str	r2, [r3, #4]
  4c6874:	eafffebe 	b	4c6374 <_ZN9SpawnZone5SpawnEN9SpawnType4EnumEb+0xdc>
  4c6878:	e5943024 	ldr	r3, [r4, #36]
  4c687c:	e1a00005 	mov	r0, r5
  4c6880:	e59d1014 	ldr	r1, [sp, #20]
  4c6884:	e58d3104 	str	r3, [sp, #260]
  4c6888:	ebfffe51 	bl	4c61d4 <_ZN9SpawnZone16ComputeLaneCountE11TriangleUID>
  4c688c:	e1a07000 	mov	r7, r0
  4c6890:	eb0d53bb 	bl	81b784 <_ZN6glitch2os10Randomizer4randEv>
  4c6894:	e1a01007 	mov	r1, r7
  4c6898:	ebfaeb5b 	bl	38160c <__aeabi_idivmod>
  4c689c:	e28d00d4 	add	r0, sp, #212	; 0xd4
  4c68a0:	e1a02004 	mov	r2, r4
  4c68a4:	e2818001 	add	r8, r1, #1	; 0x1
  4c68a8:	e1a01005 	mov	r1, r5
  4c68ac:	e1a03008 	mov	r3, r8
  4c68b0:	ebfff6ef 	bl	4c4474 <_ZN9SpawnZone15GetMovingCarPosERK14SpawnPointInfoi>
  4c68b4:	eddd7a35 	flds	s15, [sp, #212]
  4c68b8:	edcd7a3b 	fsts	s15, [sp, #236]
  4c68bc:	eddd7a36 	flds	s15, [sp, #216]
  4c68c0:	edcd7a3c 	fsts	s15, [sp, #240]
  4c68c4:	eddd7a37 	flds	s15, [sp, #220]
  4c68c8:	edcd7a3d 	fsts	s15, [sp, #244]
  4c68cc:	eafffedc 	b	4c6444 <_ZN9SpawnZone5SpawnEN9SpawnType4EnumEb+0x1ac>
  4c68d0:	e3a01001 	mov	r1, #1	; 0x1
  4c68d4:	e28d2024 	add	r2, sp, #36	; 0x24
  4c68d8:	eb015f77 	bl	51e6bc <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x3800>
  4c68dc:	e59a3004 	ldr	r3, [sl, #4]
  4c68e0:	eafffeff 	b	4c64e4 <_ZN9SpawnZone5SpawnEN9SpawnType4EnumEb+0x24c>
  4c68e4:	e28d00e0 	add	r0, sp, #224	; 0xe0
  4c68e8:	e2841024 	add	r1, r4, #36	; 0x24
  4c68ec:	ebfff26d 	bl	4c32a8 <_Z26GetRandomPosInsideTriangleRK11TriangleUID>
  4c68f0:	e1a08007 	mov	r8, r7
  4c68f4:	eddd7a38 	flds	s15, [sp, #224]
  4c68f8:	edcd7a3b 	fsts	s15, [sp, #236]
  4c68fc:	eddd7a39 	flds	s15, [sp, #228]
  4c6900:	edcd7a3c 	fsts	s15, [sp, #240]
  4c6904:	eddd7a3a 	flds	s15, [sp, #232]
  4c6908:	edcd7a3d 	fsts	s15, [sp, #244]
  4c690c:	eafffecc 	b	4c6444 <_ZN9SpawnZone5SpawnEN9SpawnType4EnumEb+0x1ac>
  4c6910:	e2841024 	add	r1, r4, #36	; 0x24
  4c6914:	e59d0018 	ldr	r0, [sp, #24]
  4c6918:	ebfff262 	bl	4c32a8 <_Z26GetRandomPosInsideTriangleRK11TriangleUID>
  4c691c:	eddd7a32 	flds	s15, [sp, #200]
  4c6920:	edcd7a3b 	fsts	s15, [sp, #236]
  4c6924:	eddd7a33 	flds	s15, [sp, #204]
  4c6928:	edcd7a3c 	fsts	s15, [sp, #240]
  4c692c:	eddd7a34 	flds	s15, [sp, #208]
  4c6930:	edcd7a3d 	fsts	s15, [sp, #244]
  4c6934:	ebfaaaeb 	bl	3714e8 <_ZN3glf11GlobalsBaseD1Ev-0x60>
  4c6938:	e3a07001 	mov	r7, #1	; 0x1
  4c693c:	e1a01005 	mov	r1, r5
  4c6940:	e1a02004 	mov	r2, r4
  4c6944:	e58d7000 	str	r7, [sp]
  4c6948:	e1a08007 	mov	r8, r7
  4c694c:	ee070a10 	fmsr	s14, r0
  4c6950:	eef87ac7 	fsitos	s15, s14
  4c6954:	e59d001c 	ldr	r0, [sp, #28]
  4c6958:	ee277aa8 	fmuls	s14, s15, s17
  4c695c:	ee173a10 	fmrs	r3, s14
  4c6960:	ebfff79f 	bl	4c47e4 <_ZN9SpawnZone16GetPedestrianPosERK14SpawnPointInfofb>
  4c6964:	eddd7a2f 	flds	s15, [sp, #188]
  4c6968:	edcd7a3b 	fsts	s15, [sp, #236]
  4c696c:	eddd7a30 	flds	s15, [sp, #192]
  4c6970:	edcd7a3c 	fsts	s15, [sp, #240]
  4c6974:	eddd7a31 	flds	s15, [sp, #196]
  4c6978:	edcd7a3d 	fsts	s15, [sp, #244]
  4c697c:	eafffeb0 	b	4c6444 <_ZN9SpawnZone5SpawnEN9SpawnType4EnumEb+0x1ac>
  4c6980:	e1a00004 	mov	r0, r4
  4c6984:	e1a01007 	mov	r1, r7
  4c6988:	eb0148bd 	bl	518c84 <_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIP13PossibleSpawnSt6vectorIS2_13GameAllocatorIS2_EEEEEvT_S9_>
  4c698c:	e5964004 	ldr	r4, [r6, #4]
  4c6990:	e5967000 	ldr	r7, [r6]
  4c6994:	eaffff8d 	b	4c67d0 <_ZN9SpawnZone5SpawnEN9SpawnType4EnumEb+0x538>
