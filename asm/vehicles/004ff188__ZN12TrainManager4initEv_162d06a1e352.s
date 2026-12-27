/* _ZN12TrainManager4initEv
 * TrainManager::init()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16564
 * Address: 0x004ff188  Size: 0x908
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:TrainManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 16564
 * Status: analysis listing
 */

004ff188 <_ZN12TrainManager4initEv>:
  4ff188:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4ff18c:	e1a04000 	mov	r4, r0
  4ff190:	e5d00024 	ldrb	r0, [r0, #36]
  4ff194:	e24dd0bc 	sub	sp, sp, #188	; 0xbc
  4ff198:	e59f58b0 	ldr	r5, [pc, #2224]	; 4ffa50 <_ZN12TrainManager4initEv+0x8c8>
  4ff19c:	e3500000 	cmp	r0, #0	; 0x0
  4ff1a0:	e08f5005 	add	r5, pc, r5
  4ff1a4:	0a000001 	beq	4ff1b0 <_ZN12TrainManager4initEv+0x28>
  4ff1a8:	e28dd0bc 	add	sp, sp, #188	; 0xbc
  4ff1ac:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4ff1b0:	e59f089c 	ldr	r0, [pc, #2204]	; 4ffa54 <_ZN12TrainManager4initEv+0x8cc>
  4ff1b4:	e28d60ac 	add	r6, sp, #172	; 0xac
  4ff1b8:	e59f1898 	ldr	r1, [pc, #2200]	; 4ffa58 <_ZN12TrainManager4initEv+0x8d0>
  4ff1bc:	e7953000 	ldr	r3, [r5, r0]
  4ff1c0:	e08f1001 	add	r1, pc, r1
  4ff1c4:	e58d002c 	str	r0, [sp, #44]
  4ff1c8:	e5933000 	ldr	r3, [r3]
  4ff1cc:	e1a00003 	mov	r0, r3
  4ff1d0:	e5933000 	ldr	r3, [r3]
  4ff1d4:	e1a0e00f 	mov	lr, pc
  4ff1d8:	e593f01c 	ldr	pc, [r3, #28]
  4ff1dc:	e3a03000 	mov	r3, #0	; 0x0
  4ff1e0:	e1a01006 	mov	r1, r6
  4ff1e4:	e3a02004 	mov	r2, #4	; 0x4
  4ff1e8:	e58d00b0 	str	r0, [sp, #176]
  4ff1ec:	e590c000 	ldr	ip, [r0]
  4ff1f0:	e1a0e00f 	mov	lr, pc
  4ff1f4:	e59cf014 	ldr	pc, [ip, #20]
  4ff1f8:	e3a03001 	mov	r3, #1	; 0x1
  4ff1fc:	e3530000 	cmp	r3, #0	; 0x0
  4ff200:	e58d30a0 	str	r3, [sp, #160]
  4ff204:	1a00000f 	bne	4ff248 <_ZN12TrainManager4initEv+0xc0>
  4ff208:	e2863002 	add	r3, r6, #2	; 0x2
  4ff20c:	e2866001 	add	r6, r6, #1	; 0x1
  4ff210:	e5d31001 	ldrb	r1, [r3, #1]
  4ff214:	e1560003 	cmp	r6, r3
  4ff218:	e5562001 	ldrb	r2, [r6, #-1]
  4ff21c:	e0212002 	eor	r2, r1, r2
  4ff220:	e5462001 	strb	r2, [r6, #-1]
  4ff224:	e5d31001 	ldrb	r1, [r3, #1]
  4ff228:	e0222001 	eor	r2, r2, r1
  4ff22c:	e5c32001 	strb	r2, [r3, #1]
  4ff230:	e5561001 	ldrb	r1, [r6, #-1]
  4ff234:	e2433001 	sub	r3, r3, #1	; 0x1
  4ff238:	e0222001 	eor	r2, r2, r1
  4ff23c:	e5462001 	strb	r2, [r6, #-1]
  4ff240:	e2866001 	add	r6, r6, #1	; 0x1
  4ff244:	3afffff1 	bcc	4ff210 <_ZN12TrainManager4initEv+0x88>
  4ff248:	e59f280c 	ldr	r2, [pc, #2060]	; 4ffa5c <_ZN12TrainManager4initEv+0x8d4>
  4ff24c:	e59f180c 	ldr	r1, [pc, #2060]	; 4ffa60 <_ZN12TrainManager4initEv+0x8d8>
  4ff250:	e59d30ac 	ldr	r3, [sp, #172]
  4ff254:	e58d200c 	str	r2, [sp, #12]
  4ff258:	e59d000c 	ldr	r0, [sp, #12]
  4ff25c:	e3530000 	cmp	r3, #0	; 0x0
  4ff260:	e7952001 	ldr	r2, [r5, r1]
  4ff264:	e58d1030 	str	r1, [sp, #48]
  4ff268:	e7953000 	ldr	r3, [r5, r0]
  4ff26c:	e2822008 	add	r2, r2, #8	; 0x8
  4ff270:	e58d2094 	str	r2, [sp, #148]
  4ff274:	e283300c 	add	r3, r3, #12	; 0xc
  4ff278:	e58d301c 	str	r3, [sp, #28]
  4ff27c:	e58d3098 	str	r3, [sp, #152]
  4ff280:	da0000f4 	ble	4ff658 <_ZN12TrainManager4initEv+0x4d0>
  4ff284:	e59f37d8 	ldr	r3, [pc, #2008]	; 4ffa64 <_ZN12TrainManager4initEv+0x8dc>
  4ff288:	e28d90a0 	add	r9, sp, #160	; 0xa0
  4ff28c:	e59f27d4 	ldr	r2, [pc, #2004]	; 4ffa68 <_ZN12TrainManager4initEv+0x8e0>
  4ff290:	e3a08000 	mov	r8, #0	; 0x0
  4ff294:	e08f3003 	add	r3, pc, r3
  4ff298:	e58d3028 	str	r3, [sp, #40]
  4ff29c:	e59f37c8 	ldr	r3, [pc, #1992]	; 4ffa6c <_ZN12TrainManager4initEv+0x8e4>
  4ff2a0:	e2841018 	add	r1, r4, #24	; 0x18
  4ff2a4:	e58d2010 	str	r2, [sp, #16]
  4ff2a8:	e08f3003 	add	r3, pc, r3
  4ff2ac:	e58d3014 	str	r3, [sp, #20]
  4ff2b0:	e59f37b8 	ldr	r3, [pc, #1976]	; 4ffa70 <_ZN12TrainManager4initEv+0x8e8>
  4ff2b4:	e58d1020 	str	r1, [sp, #32]
  4ff2b8:	e08f3003 	add	r3, pc, r3
  4ff2bc:	e58d3024 	str	r3, [sp, #36]
  4ff2c0:	e28d3098 	add	r3, sp, #152	; 0x98
  4ff2c4:	e58d3018 	str	r3, [sp, #24]
  4ff2c8:	e59d60b0 	ldr	r6, [sp, #176]
  4ff2cc:	e3a03000 	mov	r3, #0	; 0x0
  4ff2d0:	e1a01009 	mov	r1, r9
  4ff2d4:	e3a02004 	mov	r2, #4	; 0x4
  4ff2d8:	e1a00006 	mov	r0, r6
  4ff2dc:	e596c000 	ldr	ip, [r6]
  4ff2e0:	e1a0e00f 	mov	lr, pc
  4ff2e4:	e59cf014 	ldr	pc, [ip, #20]
  4ff2e8:	e3a03001 	mov	r3, #1	; 0x1
  4ff2ec:	e3530000 	cmp	r3, #0	; 0x0
  4ff2f0:	e58d309c 	str	r3, [sp, #156]
  4ff2f4:	1a00000f 	bne	4ff338 <_ZN12TrainManager4initEv+0x1b0>
  4ff2f8:	e0893003 	add	r3, r9, r3
  4ff2fc:	e2892002 	add	r2, r9, #2	; 0x2
  4ff300:	e5d20001 	ldrb	r0, [r2, #1]
  4ff304:	e1530002 	cmp	r3, r2
  4ff308:	e5531001 	ldrb	r1, [r3, #-1]
  4ff30c:	e0201001 	eor	r1, r0, r1
  4ff310:	e5431001 	strb	r1, [r3, #-1]
  4ff314:	e5d20001 	ldrb	r0, [r2, #1]
  4ff318:	e0211000 	eor	r1, r1, r0
  4ff31c:	e5c21001 	strb	r1, [r2, #1]
  4ff320:	e5530001 	ldrb	r0, [r3, #-1]
  4ff324:	e2422001 	sub	r2, r2, #1	; 0x1
  4ff328:	e0211000 	eor	r1, r1, r0
  4ff32c:	e5431001 	strb	r1, [r3, #-1]
  4ff330:	e2833001 	add	r3, r3, #1	; 0x1
  4ff334:	3afffff1 	bcc	4ff300 <_ZN12TrainManager4initEv+0x178>
  4ff338:	e59da0a0 	ldr	sl, [sp, #160]
  4ff33c:	e59d1098 	ldr	r1, [sp, #152]
  4ff340:	e37a0113 	cmn	sl, #-1073741820	; 0xc0000004
  4ff344:	e241300c 	sub	r3, r1, #12	; 0xc
  4ff348:	e511200c 	ldr	r2, [r1, #-12]
  4ff34c:	8a00019b 	bhi	4ff9c0 <_ZN12TrainManager4initEv+0x838>
  4ff350:	e15a0002 	cmp	sl, r2
  4ff354:	9a0000d5 	bls	4ff6b0 <_ZN12TrainManager4initEv+0x528>
  4ff358:	e05aa002 	subs	sl, sl, r2
  4ff35c:	0a000021 	beq	4ff3e8 <_ZN12TrainManager4initEv+0x260>
  4ff360:	e30f0ffc 	movw	r0, #65532	; 0xfffc
  4ff364:	e3430fff 	movt	r0, #16383	; 0x3fff
  4ff368:	e0620000 	rsb	r0, r2, r0
  4ff36c:	e15a0000 	cmp	sl, r0
  4ff370:	8a0001a1 	bhi	4ff9fc <_ZN12TrainManager4initEv+0x874>
  4ff374:	e5930004 	ldr	r0, [r3, #4]
  4ff378:	e08a7002 	add	r7, sl, r2
  4ff37c:	e1570000 	cmp	r7, r0
  4ff380:	8a000002 	bhi	4ff390 <_ZN12TrainManager4initEv+0x208>
  4ff384:	e5933008 	ldr	r3, [r3, #8]
  4ff388:	e3530000 	cmp	r3, #0	; 0x0
  4ff38c:	da000004 	ble	4ff3a4 <_ZN12TrainManager4initEv+0x21c>
  4ff390:	e1a01007 	mov	r1, r7
  4ff394:	e59d0018 	ldr	r0, [sp, #24]
  4ff398:	ebfc4336 	bl	410078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE7reserveEj>
  4ff39c:	e59d1098 	ldr	r1, [sp, #152]
  4ff3a0:	e511200c 	ldr	r2, [r1, #-12]
  4ff3a4:	e35a0001 	cmp	sl, #1	; 0x1
  4ff3a8:	e0810002 	add	r0, r1, r2
  4ff3ac:	03a03000 	moveq	r3, #0	; 0x0
  4ff3b0:	07c13002 	strbeq	r3, [r1, r2]
  4ff3b4:	0a000002 	beq	4ff3c4 <_ZN12TrainManager4initEv+0x23c>
  4ff3b8:	e1a0200a 	mov	r2, sl
  4ff3bc:	e3a01000 	mov	r1, #0	; 0x0
  4ff3c0:	ebf9c5ea 	bl	370b70 <_ZN3glf11GlobalsBaseD1Ev-0x9d8>
  4ff3c4:	e59d2098 	ldr	r2, [sp, #152]
  4ff3c8:	e3a03000 	mov	r3, #0	; 0x0
  4ff3cc:	e242100c 	sub	r1, r2, #12	; 0xc
  4ff3d0:	e0810007 	add	r0, r1, r7
  4ff3d4:	e5813008 	str	r3, [r1, #8]
  4ff3d8:	e502700c 	str	r7, [r2, #-12]
  4ff3dc:	e5c0300c 	strb	r3, [r0, #12]
  4ff3e0:	e59d1098 	ldr	r1, [sp, #152]
  4ff3e4:	e241300c 	sub	r3, r1, #12	; 0xc
  4ff3e8:	e5932008 	ldr	r2, [r3, #8]
  4ff3ec:	e3520000 	cmp	r2, #0	; 0x0
  4ff3f0:	ba000038 	blt	4ff4d8 <_ZN12TrainManager4initEv+0x350>
  4ff3f4:	e59d000c 	ldr	r0, [sp, #12]
  4ff3f8:	e7957000 	ldr	r7, [r5, r0]
  4ff3fc:	e1530007 	cmp	r3, r7
  4ff400:	0a000034 	beq	4ff4d8 <_ZN12TrainManager4initEv+0x350>
  4ff404:	e3520000 	cmp	r2, #0	; 0x0
  4ff408:	0a00002f 	beq	4ff4cc <_ZN12TrainManager4initEv+0x344>
  4ff40c:	e593a000 	ldr	sl, [r3]
  4ff410:	e5933004 	ldr	r3, [r3, #4]
  4ff414:	e37a0113 	cmn	sl, #-1073741820	; 0xc0000004
  4ff418:	8a00017a 	bhi	4ffa08 <_ZN12TrainManager4initEv+0x880>
  4ff41c:	e15a0003 	cmp	sl, r3
  4ff420:	91a0b00a 	movls	fp, sl
  4ff424:	9a000002 	bls	4ff434 <_ZN12TrainManager4initEv+0x2ac>
  4ff428:	e1a0b083 	lsl	fp, r3, #1
  4ff42c:	e15b000a 	cmp	fp, sl
  4ff430:	31a0b00a 	movcc	fp, sl
  4ff434:	e28b201d 	add	r2, fp, #29	; 0x1d
  4ff438:	e28b000d 	add	r0, fp, #13	; 0xd
  4ff43c:	e3520a01 	cmp	r2, #4096	; 0x1000
  4ff440:	93a01000 	movls	r1, #0	; 0x0
  4ff444:	83a01001 	movhi	r1, #1	; 0x1
  4ff448:	e153000b 	cmp	r3, fp
  4ff44c:	23a01000 	movcs	r1, #0	; 0x0
  4ff450:	e3510000 	cmp	r1, #0	; 0x0
  4ff454:	0a000008 	beq	4ff47c <_ZN12TrainManager4initEv+0x2f4>
  4ff458:	e1a02a02 	lsl	r2, r2, #20
  4ff45c:	e28bba01 	add	fp, fp, #4096	; 0x1000
  4ff460:	e3e0310f 	mvn	r3, #-1073741821	; 0xc0000003
  4ff464:	e1a02a22 	lsr	r2, r2, #20
  4ff468:	e062200b 	rsb	r2, r2, fp
  4ff46c:	e1520003 	cmp	r2, r3
  4ff470:	31a0b002 	movcc	fp, r2
  4ff474:	21a0b003 	movcs	fp, r3
  4ff478:	e28b000d 	add	r0, fp, #13	; 0xd
  4ff47c:	ebfa33b9 	bl	38c368 <_Z11CustomAllocj>
  4ff480:	e35a0000 	cmp	sl, #0	; 0x0
  4ff484:	e3a03000 	mov	r3, #0	; 0x0
  4ff488:	e580b004 	str	fp, [r0, #4]
  4ff48c:	e5803008 	str	r3, [r0, #8]
  4ff490:	0280300c 	addeq	r3, r0, #12	; 0xc
  4ff494:	1a0000e0 	bne	4ff81c <_ZN12TrainManager4initEv+0x694>
  4ff498:	e59db098 	ldr	fp, [sp, #152]
  4ff49c:	e24bb00c 	sub	fp, fp, #12	; 0xc
  4ff4a0:	e157000b 	cmp	r7, fp
  4ff4a4:	1a00015a 	bne	4ffa14 <_ZN12TrainManager4initEv+0x88c>
  4ff4a8:	e243100c 	sub	r1, r3, #12	; 0xc
  4ff4ac:	e58d3098 	str	r3, [sp, #152]
  4ff4b0:	e081000a 	add	r0, r1, sl
  4ff4b4:	e3a02000 	mov	r2, #0	; 0x0
  4ff4b8:	e5812008 	str	r2, [r1, #8]
  4ff4bc:	e503a00c 	str	sl, [r3, #-12]
  4ff4c0:	e5c0200c 	strb	r2, [r0, #12]
  4ff4c4:	e59d3098 	ldr	r3, [sp, #152]
  4ff4c8:	e243300c 	sub	r3, r3, #12	; 0xc
  4ff4cc:	e3e02000 	mvn	r2, #0	; 0x0
  4ff4d0:	e5832008 	str	r2, [r3, #8]
  4ff4d4:	e59d1098 	ldr	r1, [sp, #152]
  4ff4d8:	e1a00006 	mov	r0, r6
  4ff4dc:	e59d20a0 	ldr	r2, [sp, #160]
  4ff4e0:	e3a03000 	mov	r3, #0	; 0x0
  4ff4e4:	ebfa3fcd 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  4ff4e8:	e59db098 	ldr	fp, [sp, #152]
  4ff4ec:	e35b0000 	cmp	fp, #0	; 0x0
  4ff4f0:	0a0000c6 	beq	4ff810 <_ZN12TrainManager4initEv+0x688>
  4ff4f4:	e1a0000b 	mov	r0, fp
  4ff4f8:	ebf9c419 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  4ff4fc:	e08b0000 	add	r0, fp, r0
  4ff500:	e15b0000 	cmp	fp, r0
  4ff504:	059d701c 	ldreq	r7, [sp, #28]
  4ff508:	0a000021 	beq	4ff594 <_ZN12TrainManager4initEv+0x40c>
  4ff50c:	e06b6000 	rsb	r6, fp, r0
  4ff510:	e3760113 	cmn	r6, #-1073741820	; 0xc0000004
  4ff514:	8a00014a 	bhi	4ffa44 <_ZN12TrainManager4initEv+0x8bc>
  4ff518:	e286301d 	add	r3, r6, #29	; 0x1d
  4ff51c:	e286000d 	add	r0, r6, #13	; 0xd
  4ff520:	e3560000 	cmp	r6, #0	; 0x0
  4ff524:	13530a01 	cmpne	r3, #4096	; 0x1000
  4ff528:	91a07006 	movls	r7, r6
  4ff52c:	9a000008 	bls	4ff554 <_ZN12TrainManager4initEv+0x3cc>
  4ff530:	e1a03a03 	lsl	r3, r3, #20
  4ff534:	e2867a01 	add	r7, r6, #4096	; 0x1000
  4ff538:	e3e0210f 	mvn	r2, #-1073741821	; 0xc0000003
  4ff53c:	e1a03a23 	lsr	r3, r3, #20
  4ff540:	e0633007 	rsb	r3, r3, r7
  4ff544:	e1530002 	cmp	r3, r2
  4ff548:	31a07003 	movcc	r7, r3
  4ff54c:	21a07002 	movcs	r7, r2
  4ff550:	e287000d 	add	r0, r7, #13	; 0xd
  4ff554:	ebfa3383 	bl	38c368 <_Z11CustomAllocj>
  4ff558:	e3560001 	cmp	r6, #1	; 0x1
  4ff55c:	e3a03000 	mov	r3, #0	; 0x0
  4ff560:	e5807004 	str	r7, [r0, #4]
  4ff564:	e1a0a000 	mov	sl, r0
  4ff568:	e280700c 	add	r7, r0, #12	; 0xc
  4ff56c:	e5803008 	str	r3, [r0, #8]
  4ff570:	0a000057 	beq	4ff6d4 <_ZN12TrainManager4initEv+0x54c>
  4ff574:	e1a0100b 	mov	r1, fp
  4ff578:	e1a00007 	mov	r0, r7
  4ff57c:	e1a02006 	mov	r2, r6
  4ff580:	ebf9c68b 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  4ff584:	e3a03000 	mov	r3, #0	; 0x0
  4ff588:	e58a6000 	str	r6, [sl]
  4ff58c:	e58a3008 	str	r3, [sl, #8]
  4ff590:	e7c73006 	strb	r3, [r7, r6]
  4ff594:	e59d1010 	ldr	r1, [sp, #16]
  4ff598:	e3a02000 	mov	r2, #0	; 0x0
  4ff59c:	e7950001 	ldr	r0, [r5, r1]
  4ff5a0:	e1a01007 	mov	r1, r7
  4ff5a4:	eb03785e 	bl	5dd724 <_ZNK17GameObjectManager19GetGameObjectByNameEPKcb>
  4ff5a8:	e5946004 	ldr	r6, [r4, #4]
  4ff5ac:	e5943008 	ldr	r3, [r4, #8]
  4ff5b0:	e1560003 	cmp	r6, r3
  4ff5b4:	e1a0a000 	mov	sl, r0
  4ff5b8:	0a0000a4 	beq	4ff850 <_ZN12TrainManager4initEv+0x6c8>
  4ff5bc:	e3560000 	cmp	r6, #0	; 0x0
  4ff5c0:	15860000 	strne	r0, [r6]
  4ff5c4:	15946004 	ldrne	r6, [r4, #4]
  4ff5c8:	e2866004 	add	r6, r6, #4	; 0x4
  4ff5cc:	e5846004 	str	r6, [r4, #4]
  4ff5d0:	e59f349c 	ldr	r3, [pc, #1180]	; 4ffa74 <_ZN12TrainManager4initEv+0x8ec>
  4ff5d4:	e7956003 	ldr	r6, [r5, r3]
  4ff5d8:	e596a000 	ldr	sl, [r6]
  4ff5dc:	e35a0000 	cmp	sl, #0	; 0x0
  4ff5e0:	0a00007e 	beq	4ff7e0 <_ZN12TrainManager4initEv+0x658>
  4ff5e4:	e28d6068 	add	r6, sp, #104	; 0x68
  4ff5e8:	e59d2014 	ldr	r2, [sp, #20]
  4ff5ec:	e3a03000 	mov	r3, #0	; 0x0
  4ff5f0:	e1a0100a 	mov	r1, sl
  4ff5f4:	e1a00006 	mov	r0, r6
  4ff5f8:	eb0106eb 	bl	5411ac <_ZN12SoundManager10getEmitterEPKcPKN6glitch4core8vector3dIfEE>
  4ff5fc:	e594301c 	ldr	r3, [r4, #28]
  4ff600:	e5942020 	ldr	r2, [r4, #32]
  4ff604:	e1530002 	cmp	r3, r2
  4ff608:	0a000034 	beq	4ff6e0 <_ZN12TrainManager4initEv+0x558>
  4ff60c:	e3530000 	cmp	r3, #0	; 0x0
  4ff610:	0a000003 	beq	4ff624 <_ZN12TrainManager4initEv+0x49c>
  4ff614:	e1a00003 	mov	r0, r3
  4ff618:	e1a01006 	mov	r1, r6
  4ff61c:	eb1064b4 	bl	9188f4 <_ZN3vox13EmitterHandleC1ERKS0_>
  4ff620:	e594301c 	ldr	r3, [r4, #28]
  4ff624:	e2833028 	add	r3, r3, #40	; 0x28
  4ff628:	e584301c 	str	r3, [r4, #28]
  4ff62c:	e1a00006 	mov	r0, r6
  4ff630:	e247700c 	sub	r7, r7, #12	; 0xc
  4ff634:	eb10646f 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  4ff638:	e59d100c 	ldr	r1, [sp, #12]
  4ff63c:	e7953001 	ldr	r3, [r5, r1]
  4ff640:	e1570003 	cmp	r7, r3
  4ff644:	1a0000e0 	bne	4ff9cc <_ZN12TrainManager4initEv+0x844>
  4ff648:	e59d30ac 	ldr	r3, [sp, #172]
  4ff64c:	e2888001 	add	r8, r8, #1	; 0x1
  4ff650:	e1530008 	cmp	r3, r8
  4ff654:	caffff1b 	bgt	4ff2c8 <_ZN12TrainManager4initEv+0x140>
  4ff658:	e59d202c 	ldr	r2, [sp, #44]
  4ff65c:	e28d10b0 	add	r1, sp, #176	; 0xb0
  4ff660:	e3a06001 	mov	r6, #1	; 0x1
  4ff664:	e7953002 	ldr	r3, [r5, r2]
  4ff668:	e5933000 	ldr	r3, [r3]
  4ff66c:	e1a00003 	mov	r0, r3
  4ff670:	e5933000 	ldr	r3, [r3]
  4ff674:	e1a0e00f 	mov	lr, pc
  4ff678:	e593f014 	ldr	pc, [r3, #20]
  4ff67c:	e1a00004 	mov	r0, r4
  4ff680:	eb000102 	bl	4ffa90 <_ZN12TrainManager15createAllTrainsEv>
  4ff684:	e59d1030 	ldr	r1, [sp, #48]
  4ff688:	e59d0098 	ldr	r0, [sp, #152]
  4ff68c:	e5c46024 	strb	r6, [r4, #36]
  4ff690:	e7953001 	ldr	r3, [r5, r1]
  4ff694:	e240000c 	sub	r0, r0, #12	; 0xc
  4ff698:	e28d10b4 	add	r1, sp, #180	; 0xb4
  4ff69c:	e2833008 	add	r3, r3, #8	; 0x8
  4ff6a0:	e58d3094 	str	r3, [sp, #148]
  4ff6a4:	ebfc166d 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  4ff6a8:	e1a00006 	mov	r0, r6
  4ff6ac:	eafffebd 	b	4ff1a8 <_ZN12TrainManager4initEv+0x20>
  4ff6b0:	2affff4c 	bcs	4ff3e8 <_ZN12TrainManager4initEv+0x260>
  4ff6b4:	e1a0100a 	mov	r1, sl
  4ff6b8:	e3a03000 	mov	r3, #0	; 0x0
  4ff6bc:	e59d0018 	ldr	r0, [sp, #24]
  4ff6c0:	e06a2002 	rsb	r2, sl, r2
  4ff6c4:	ebfd522d 	bl	453f80 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE9_M_mutateEjjj>
  4ff6c8:	e59d1098 	ldr	r1, [sp, #152]
  4ff6cc:	e241300c 	sub	r3, r1, #12	; 0xc
  4ff6d0:	eaffff44 	b	4ff3e8 <_ZN12TrainManager4initEv+0x260>
  4ff6d4:	e5db3000 	ldrb	r3, [fp]
  4ff6d8:	e5c0300c 	strb	r3, [r0, #12]
  4ff6dc:	eaffffa8 	b	4ff584 <_ZN12TrainManager4initEv+0x3fc>
  4ff6e0:	e59d2024 	ldr	r2, [sp, #36]
  4ff6e4:	e3a01001 	mov	r1, #1	; 0x1
  4ff6e8:	e59d0020 	ldr	r0, [sp, #32]
  4ff6ec:	e58d30a8 	str	r3, [sp, #168]
  4ff6f0:	eb006943 	bl	519c04 <_ZNKSt6vectorIN3vox13EmitterHandleE13GameAllocatorIS1_EE12_M_check_lenEjPKc>
  4ff6f4:	e5943018 	ldr	r3, [r4, #24]
  4ff6f8:	e28d10a4 	add	r1, sp, #164	; 0xa4
  4ff6fc:	e58d30a4 	str	r3, [sp, #164]
  4ff700:	e1a0b000 	mov	fp, r0
  4ff704:	e28d00a8 	add	r0, sp, #168	; 0xa8
  4ff708:	eb006958 	bl	519c70 <_ZN9__gnu_cxxmiIPN3vox13EmitterHandleESt6vectorIS2_13GameAllocatorIS2_EEEENS_17__normal_iteratorIT_T0_E15difference_typeERKSB_SE_>
  4ff70c:	e35b0000 	cmp	fp, #0	; 0x0
  4ff710:	01a0200b 	moveq	r2, fp
  4ff714:	058db034 	streq	fp, [sp, #52]
  4ff718:	e1a0a000 	mov	sl, r0
  4ff71c:	1a000098 	bne	4ff984 <_ZN12TrainManager4initEv+0x7fc>
  4ff720:	e08aa10a 	add	sl, sl, sl, lsl #2
  4ff724:	e092018a 	adds	r0, r2, sl, lsl #3
  4ff728:	0a000002 	beq	4ff738 <_ZN12TrainManager4initEv+0x5b0>
  4ff72c:	e1a01006 	mov	r1, r6
  4ff730:	eb10646f 	bl	9188f4 <_ZN3vox13EmitterHandleC1ERKS0_>
  4ff734:	e59d2034 	ldr	r2, [sp, #52]
  4ff738:	e59d10a8 	ldr	r1, [sp, #168]
  4ff73c:	e59d3020 	ldr	r3, [sp, #32]
  4ff740:	e5940018 	ldr	r0, [r4, #24]
  4ff744:	eb006953 	bl	519c98 <_ZSt22__uninitialized_move_aIPN3vox13EmitterHandleES2_13GameAllocatorIS1_EET0_T_S6_S5_RT1_>
  4ff748:	e59d3020 	ldr	r3, [sp, #32]
  4ff74c:	e594101c 	ldr	r1, [r4, #28]
  4ff750:	e2802028 	add	r2, r0, #40	; 0x28
  4ff754:	e59d00a8 	ldr	r0, [sp, #168]
  4ff758:	eb00694e 	bl	519c98 <_ZSt22__uninitialized_move_aIPN3vox13EmitterHandleES2_13GameAllocatorIS1_EET0_T_S6_S5_RT1_>
  4ff75c:	e58d0038 	str	r0, [sp, #56]
  4ff760:	e5940018 	ldr	r0, [r4, #24]
  4ff764:	e594301c 	ldr	r3, [r4, #28]
  4ff768:	e1a0a000 	mov	sl, r0
  4ff76c:	e1500003 	cmp	r0, r3
  4ff770:	0a00000e 	beq	4ff7b0 <_ZN12TrainManager4initEv+0x628>
  4ff774:	e58d603c 	str	r6, [sp, #60]
  4ff778:	e1a06005 	mov	r6, r5
  4ff77c:	e1a05004 	mov	r5, r4
  4ff780:	e1a04003 	mov	r4, r3
  4ff784:	e59a3000 	ldr	r3, [sl]
  4ff788:	e1a0000a 	mov	r0, sl
  4ff78c:	e28aa028 	add	sl, sl, #40	; 0x28
  4ff790:	e1a0e00f 	mov	lr, pc
  4ff794:	e593f000 	ldr	pc, [r3]
  4ff798:	e154000a 	cmp	r4, sl
  4ff79c:	1afffff8 	bne	4ff784 <_ZN12TrainManager4initEv+0x5fc>
  4ff7a0:	e1a04005 	mov	r4, r5
  4ff7a4:	e1a05006 	mov	r5, r6
  4ff7a8:	e59d603c 	ldr	r6, [sp, #60]
  4ff7ac:	e5940018 	ldr	r0, [r4, #24]
  4ff7b0:	e3500000 	cmp	r0, #0	; 0x0
  4ff7b4:	0a000001 	beq	4ff7c0 <_ZN12TrainManager4initEv+0x638>
  4ff7b8:	e3a01000 	mov	r1, #0	; 0x0
  4ff7bc:	ebfa32ef 	bl	38c380 <_Z10CustomFreePvi>
  4ff7c0:	e59d3038 	ldr	r3, [sp, #56]
  4ff7c4:	e08bb10b 	add	fp, fp, fp, lsl #2
  4ff7c8:	e584301c 	str	r3, [r4, #28]
  4ff7cc:	e59d0034 	ldr	r0, [sp, #52]
  4ff7d0:	e080b18b 	add	fp, r0, fp, lsl #3
  4ff7d4:	e584b020 	str	fp, [r4, #32]
  4ff7d8:	e5840018 	str	r0, [r4, #24]
  4ff7dc:	eaffff92 	b	4ff62c <_ZN12TrainManager4initEv+0x4a4>
  4ff7e0:	eb1043bc 	bl	9106d8 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  4ff7e4:	e30021df 	movw	r2, #479	; 0x1df
  4ff7e8:	e3a03001 	mov	r3, #1	; 0x1
  4ff7ec:	e59d1028 	ldr	r1, [sp, #40]
  4ff7f0:	e1a0b000 	mov	fp, r0
  4ff7f4:	e3a00f56 	mov	r0, #344	; 0x158
  4ff7f8:	ebfa32ab 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4ff7fc:	e1a0100b 	mov	r1, fp
  4ff800:	e1a0a000 	mov	sl, r0
  4ff804:	eb010381 	bl	540610 <_ZN12SoundManagerC1ERN3vox9VoxEngineE>
  4ff808:	e586a000 	str	sl, [r6]
  4ff80c:	eaffff74 	b	4ff5e4 <_ZN12TrainManager4initEv+0x45c>
  4ff810:	e59f0260 	ldr	r0, [pc, #608]	; 4ffa78 <_ZN12TrainManager4initEv+0x8f0>
  4ff814:	e08f0000 	add	r0, pc, r0
  4ff818:	eb1ce7dd 	bl	c39794 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x1658>
  4ff81c:	e35a0001 	cmp	sl, #1	; 0x1
  4ff820:	e280300c 	add	r3, r0, #12	; 0xc
  4ff824:	e59d1098 	ldr	r1, [sp, #152]
  4ff828:	0a000005 	beq	4ff844 <_ZN12TrainManager4initEv+0x6bc>
  4ff82c:	e1a00003 	mov	r0, r3
  4ff830:	e1a0200a 	mov	r2, sl
  4ff834:	e58d3008 	str	r3, [sp, #8]
  4ff838:	ebf9c5dd 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  4ff83c:	e59d3008 	ldr	r3, [sp, #8]
  4ff840:	eaffff14 	b	4ff498 <_ZN12TrainManager4initEv+0x310>
  4ff844:	e5d12000 	ldrb	r2, [r1]
  4ff848:	e5c0200c 	strb	r2, [r0, #12]
  4ff84c:	eaffff11 	b	4ff498 <_ZN12TrainManager4initEv+0x310>
  4ff850:	e1a00004 	mov	r0, r4
  4ff854:	eb0055a7 	bl	514ef8 <_ZNKSt6vectorIP4Path13GameAllocatorIS1_EE4sizeEv>
  4ff858:	e3700107 	cmn	r0, #-1073741823	; 0xc0000001
  4ff85c:	0a000063 	beq	4ff9f0 <_ZN12TrainManager4initEv+0x868>
  4ff860:	e1a00004 	mov	r0, r4
  4ff864:	eb0055a3 	bl	514ef8 <_ZNKSt6vectorIP4Path13GameAllocatorIS1_EE4sizeEv>
  4ff868:	e1a0b000 	mov	fp, r0
  4ff86c:	e1a00004 	mov	r0, r4
  4ff870:	eb0055a0 	bl	514ef8 <_ZNKSt6vectorIP4Path13GameAllocatorIS1_EE4sizeEv>
  4ff874:	e3500001 	cmp	r0, #1	; 0x1
  4ff878:	208bb000 	addcs	fp, fp, r0
  4ff87c:	328bb001 	addcc	fp, fp, #1	; 0x1
  4ff880:	e1a00004 	mov	r0, r4
  4ff884:	eb00559b 	bl	514ef8 <_ZNKSt6vectorIP4Path13GameAllocatorIS1_EE4sizeEv>
  4ff888:	e15b0000 	cmp	fp, r0
  4ff88c:	33e0b103 	mvncc	fp, #-1073741824	; 0xc0000000
  4ff890:	2a000037 	bcs	4ff974 <_ZN12TrainManager4initEv+0x7ec>
  4ff894:	e5942000 	ldr	r2, [r4]
  4ff898:	e35b0000 	cmp	fp, #0	; 0x0
  4ff89c:	01a0c00b 	moveq	ip, fp
  4ff8a0:	e0622006 	rsb	r2, r2, r6
  4ff8a4:	e1a02142 	asr	r2, r2, #2
  4ff8a8:	1a00003b 	bne	4ff99c <_ZN12TrainManager4initEv+0x814>
  4ff8ac:	e08b3102 	add	r3, fp, r2, lsl #2
  4ff8b0:	e3530000 	cmp	r3, #0	; 0x0
  4ff8b4:	178ba102 	strne	sl, [fp, r2, lsl #2]
  4ff8b8:	e5941000 	ldr	r1, [r4]
  4ff8bc:	e1560001 	cmp	r6, r1
  4ff8c0:	01a0300b 	moveq	r3, fp
  4ff8c4:	0a00000d 	beq	4ff900 <_ZN12TrainManager4initEv+0x778>
  4ff8c8:	e2810004 	add	r0, r1, #4	; 0x4
  4ff8cc:	e3a03000 	mov	r3, #0	; 0x0
  4ff8d0:	e0600006 	rsb	r0, r0, r6
  4ff8d4:	e3c00003 	bic	r0, r0, #3	; 0x3
  4ff8d8:	e2800004 	add	r0, r0, #4	; 0x4
  4ff8dc:	e08b2003 	add	r2, fp, r3
  4ff8e0:	e3520000 	cmp	r2, #0	; 0x0
  4ff8e4:	17912003 	ldrne	r2, [r1, r3]
  4ff8e8:	178b2003 	strne	r2, [fp, r3]
  4ff8ec:	e2833004 	add	r3, r3, #4	; 0x4
  4ff8f0:	e1530000 	cmp	r3, r0
  4ff8f4:	1afffff8 	bne	4ff8dc <_ZN12TrainManager4initEv+0x754>
  4ff8f8:	e0816003 	add	r6, r1, r3
  4ff8fc:	e08b3003 	add	r3, fp, r3
  4ff900:	e5940004 	ldr	r0, [r4, #4]
  4ff904:	e283a004 	add	sl, r3, #4	; 0x4
  4ff908:	e1500006 	cmp	r0, r6
  4ff90c:	0a00000d 	beq	4ff948 <_ZN12TrainManager4initEv+0x7c0>
  4ff910:	e1a02006 	mov	r2, r6
  4ff914:	e1a0300a 	mov	r3, sl
  4ff918:	e3530000 	cmp	r3, #0	; 0x0
  4ff91c:	15921000 	ldrne	r1, [r2]
  4ff920:	e2822004 	add	r2, r2, #4	; 0x4
  4ff924:	15831000 	strne	r1, [r3]
  4ff928:	e1500002 	cmp	r0, r2
  4ff92c:	e2833004 	add	r3, r3, #4	; 0x4
  4ff930:	1afffff8 	bne	4ff918 <_ZN12TrainManager4initEv+0x790>
  4ff934:	e2866004 	add	r6, r6, #4	; 0x4
  4ff938:	e0663000 	rsb	r3, r6, r0
  4ff93c:	e3c33003 	bic	r3, r3, #3	; 0x3
  4ff940:	e2833004 	add	r3, r3, #4	; 0x4
  4ff944:	e08aa003 	add	sl, sl, r3
  4ff948:	e5940000 	ldr	r0, [r4]
  4ff94c:	e3500000 	cmp	r0, #0	; 0x0
  4ff950:	0a000003 	beq	4ff964 <_ZN12TrainManager4initEv+0x7dc>
  4ff954:	e3a01000 	mov	r1, #0	; 0x0
  4ff958:	e58dc004 	str	ip, [sp, #4]
  4ff95c:	ebfa3287 	bl	38c380 <_Z10CustomFreePvi>
  4ff960:	e59dc004 	ldr	ip, [sp, #4]
  4ff964:	e08bc00c 	add	ip, fp, ip
  4ff968:	e9841400 	stmib	r4, {sl, ip}
  4ff96c:	e584b000 	str	fp, [r4]
  4ff970:	eaffff16 	b	4ff5d0 <_ZN12TrainManager4initEv+0x448>
  4ff974:	e3e03103 	mvn	r3, #-1073741824	; 0xc0000000
  4ff978:	e15b0003 	cmp	fp, r3
  4ff97c:	21a0b003 	movcs	fp, r3
  4ff980:	eaffffc3 	b	4ff894 <_ZN12TrainManager4initEv+0x70c>
  4ff984:	e3a00028 	mov	r0, #40	; 0x28
  4ff988:	e0000b90 	mul	r0, r0, fp
  4ff98c:	ebfa3275 	bl	38c368 <_Z11CustomAllocj>
  4ff990:	e58d0034 	str	r0, [sp, #52]
  4ff994:	e1a02000 	mov	r2, r0
  4ff998:	eaffff60 	b	4ff720 <_ZN12TrainManager4initEv+0x598>
  4ff99c:	e1a0c10b 	lsl	ip, fp, #2
  4ff9a0:	e58d2008 	str	r2, [sp, #8]
  4ff9a4:	e1a0000c 	mov	r0, ip
  4ff9a8:	e58dc004 	str	ip, [sp, #4]
  4ff9ac:	ebfa326d 	bl	38c368 <_Z11CustomAllocj>
  4ff9b0:	e59dc004 	ldr	ip, [sp, #4]
  4ff9b4:	e59d2008 	ldr	r2, [sp, #8]
  4ff9b8:	e1a0b000 	mov	fp, r0
  4ff9bc:	eaffffba 	b	4ff8ac <_ZN12TrainManager4initEv+0x724>
  4ff9c0:	e59f00b4 	ldr	r0, [pc, #180]	; 4ffa7c <_ZN12TrainManager4initEv+0x8f4>
  4ff9c4:	e08f0000 	add	r0, pc, r0
  4ff9c8:	eb1ce6d8 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  4ff9cc:	e2870008 	add	r0, r7, #8	; 0x8
  4ff9d0:	e3e01000 	mvn	r1, #0	; 0x0
  4ff9d4:	eb1e1141 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4ff9d8:	e3500000 	cmp	r0, #0	; 0x0
  4ff9dc:	caffff19 	bgt	4ff648 <_ZN12TrainManager4initEv+0x4c0>
  4ff9e0:	e1a00007 	mov	r0, r7
  4ff9e4:	e3a01000 	mov	r1, #0	; 0x0
  4ff9e8:	ebfa3264 	bl	38c380 <_Z10CustomFreePvi>
  4ff9ec:	eaffff15 	b	4ff648 <_ZN12TrainManager4initEv+0x4c0>
  4ff9f0:	e59f0088 	ldr	r0, [pc, #136]	; 4ffa80 <_ZN12TrainManager4initEv+0x8f8>
  4ff9f4:	e08f0000 	add	r0, pc, r0
  4ff9f8:	eb1ce6cc 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  4ff9fc:	e59f0080 	ldr	r0, [pc, #128]	; 4ffa84 <_ZN12TrainManager4initEv+0x8fc>
  4ffa00:	e08f0000 	add	r0, pc, r0
  4ffa04:	eb1ce6c9 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  4ffa08:	e59f0078 	ldr	r0, [pc, #120]	; 4ffa88 <_ZN12TrainManager4initEv+0x900>
  4ffa0c:	e08f0000 	add	r0, pc, r0
  4ffa10:	eb1ce6c6 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  4ffa14:	e28b0008 	add	r0, fp, #8	; 0x8
  4ffa18:	e3e01000 	mvn	r1, #0	; 0x0
  4ffa1c:	e58d3008 	str	r3, [sp, #8]
  4ffa20:	eb1e112e 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4ffa24:	e59d3008 	ldr	r3, [sp, #8]
  4ffa28:	e3500000 	cmp	r0, #0	; 0x0
  4ffa2c:	cafffe9d 	bgt	4ff4a8 <_ZN12TrainManager4initEv+0x320>
  4ffa30:	e1a0000b 	mov	r0, fp
  4ffa34:	e3a01000 	mov	r1, #0	; 0x0
  4ffa38:	ebfa3250 	bl	38c380 <_Z10CustomFreePvi>
  4ffa3c:	e59d3008 	ldr	r3, [sp, #8]
  4ffa40:	eafffe98 	b	4ff4a8 <_ZN12TrainManager4initEv+0x320>
  4ffa44:	e59f0040 	ldr	r0, [pc, #64]	; 4ffa8c <_ZN12TrainManager4initEv+0x904>
  4ffa48:	e08f0000 	add	r0, pc, r0
  4ffa4c:	eb1ce6b7 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  4ffa50:	00986304 	.word	0x00986304
  4ffa54:	00000dcc 	.word	0x00000dcc
  4ffa58:	00844ccc 	.word	0x00844ccc
  4ffa5c:	000041b8 	.word	0x000041b8
  4ffa60:	00000c50 	.word	0x00000c50
  4ffa64:	0082aca4 	.word	0x0082aca4
  4ffa68:	00003600 	.word	0x00003600
  4ffa6c:	00844bf8 	.word	0x00844bf8
  4ffa70:	0082abe4 	.word	0x0082abe4
  4ffa74:	00001ad4 	.word	0x00001ad4
  4ffa78:	0082eaec 	.word	0x0082eaec
  4ffa7c:	0082ed08 	.word	0x0082ed08
  4ffa80:	0082a4a8 	.word	0x0082a4a8
  4ffa84:	0082d3b0 	.word	0x0082d3b0
  4ffa88:	0082e8d0 	.word	0x0082e8d0
  4ffa8c:	0082e894 	.word	0x0082e894
