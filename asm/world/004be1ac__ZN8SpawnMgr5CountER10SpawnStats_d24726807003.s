/* _ZN8SpawnMgr5CountER10SpawnStats
 * SpawnMgr::Count(SpawnStats&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21198
 * Address: 0x004be1ac  Size: 0x5b8
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnMgr
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 21198
 * Status: analysis listing
 */

004be1ac <_ZN8SpawnMgr5CountER10SpawnStats>:
  4be1ac:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4be1b0:	e59f4590 	ldr	r4, [pc, #1424]	; 4be748 <_ZN8SpawnMgr5CountER10SpawnStats+0x59c>
  4be1b4:	e59fa590 	ldr	sl, [pc, #1424]	; 4be74c <_ZN8SpawnMgr5CountER10SpawnStats+0x5a0>
  4be1b8:	e24dd034 	sub	sp, sp, #52	; 0x34
  4be1bc:	e08f4004 	add	r4, pc, r4
  4be1c0:	e1a0b000 	mov	fp, r0
  4be1c4:	e1a05001 	mov	r5, r1
  4be1c8:	e3a01000 	mov	r1, #0	; 0x0
  4be1cc:	e794000a 	ldr	r0, [r4, sl]
  4be1d0:	eb047ec2 	bl	5ddce0 <_ZNK17GameObjectManager8GetFirstEi>
  4be1d4:	e2506000 	subs	r6, r0, #0	; 0x0
  4be1d8:	0a00005f 	beq	4be35c <_ZN8SpawnMgr5CountER10SpawnStats+0x1b0>
  4be1dc:	e59f056c 	ldr	r0, [pc, #1388]	; 4be750 <_ZN8SpawnMgr5CountER10SpawnStats+0x5a4>
  4be1e0:	e28d1024 	add	r1, sp, #36	; 0x24
  4be1e4:	e28d2018 	add	r2, sp, #24	; 0x18
  4be1e8:	e58d1008 	str	r1, [sp, #8]
  4be1ec:	e59f8560 	ldr	r8, [pc, #1376]	; 4be754 <_ZN8SpawnMgr5CountER10SpawnStats+0x5a8>
  4be1f0:	e58d000c 	str	r0, [sp, #12]
  4be1f4:	e58d2010 	str	r2, [sp, #16]
  4be1f8:	e59f7558 	ldr	r7, [pc, #1368]	; 4be758 <_ZN8SpawnMgr5CountER10SpawnStats+0x5ac>
  4be1fc:	ea000005 	b	4be218 <_ZN8SpawnMgr5CountER10SpawnStats+0x6c>
  4be200:	e5953014 	ldr	r3, [r5, #20]
  4be204:	e2833001 	add	r3, r3, #1	; 0x1
  4be208:	e5853014 	str	r3, [r5, #20]
  4be20c:	e5966014 	ldr	r6, [r6, #20]
  4be210:	e3560000 	cmp	r6, #0	; 0x0
  4be214:	0a000050 	beq	4be35c <_ZN8SpawnMgr5CountER10SpawnStats+0x1b0>
  4be218:	e5969008 	ldr	r9, [r6, #8]
  4be21c:	e2199601 	ands	r9, r9, #1048576	; 0x100000
  4be220:	1afffff6 	bne	4be200 <_ZN8SpawnMgr5CountER10SpawnStats+0x54>
  4be224:	e5962050 	ldr	r2, [r6, #80]
  4be228:	e794300a 	ldr	r3, [r4, sl]
  4be22c:	e1a01302 	lsl	r1, r2, #6
  4be230:	e5933010 	ldr	r3, [r3, #16]
  4be234:	e0412182 	sub	r2, r1, r2, lsl #3
  4be238:	e0833002 	add	r3, r3, r2
  4be23c:	e5932028 	ldr	r2, [r3, #40]
  4be240:	e5933024 	ldr	r3, [r3, #36]
  4be244:	e1530002 	cmp	r3, r2
  4be248:	0a000002 	beq	4be258 <_ZN8SpawnMgr5CountER10SpawnStats+0xac>
  4be24c:	e5939000 	ldr	r9, [r3]
  4be250:	e1e09009 	mvn	r9, r9
  4be254:	e1a09fa9 	lsr	r9, r9, #31
  4be258:	e59d0008 	ldr	r0, [sp, #8]
  4be25c:	e1a01006 	mov	r1, r6
  4be260:	e5963000 	ldr	r3, [r6]
  4be264:	e1a0e00f 	mov	lr, pc
  4be268:	e593f06c 	ldr	pc, [r3, #108]
  4be26c:	e59dc00c 	ldr	ip, [sp, #12]
  4be270:	e59d0010 	ldr	r0, [sp, #16]
  4be274:	e794300c 	ldr	r3, [r4, ip]
  4be278:	e5933000 	ldr	r3, [r3]
  4be27c:	e1a01003 	mov	r1, r3
  4be280:	e5933000 	ldr	r3, [r3]
  4be284:	e1a0e00f 	mov	lr, pc
  4be288:	e593f06c 	ldr	pc, [r3, #108]
  4be28c:	e5963000 	ldr	r3, [r6]
  4be290:	e1a00006 	mov	r0, r6
  4be294:	e1a0e00f 	mov	lr, pc
  4be298:	e593f000 	ldr	pc, [r3]
  4be29c:	e3500000 	cmp	r0, #0	; 0x0
  4be2a0:	1a000003 	bne	4be2b4 <_ZN8SpawnMgr5CountER10SpawnStats+0x108>
  4be2a4:	ea0000f7 	b	4be688 <_ZN8SpawnMgr5CountER10SpawnStats+0x4dc>
  4be2a8:	e5900004 	ldr	r0, [r0, #4]
  4be2ac:	e3500000 	cmp	r0, #0	; 0x0
  4be2b0:	0a0000f4 	beq	4be688 <_ZN8SpawnMgr5CountER10SpawnStats+0x4dc>
  4be2b4:	e7943007 	ldr	r3, [r4, r7]
  4be2b8:	e1500003 	cmp	r0, r3
  4be2bc:	1afffff9 	bne	4be2a8 <_ZN8SpawnMgr5CountER10SpawnStats+0xfc>
  4be2c0:	e5963000 	ldr	r3, [r6]
  4be2c4:	e1a00006 	mov	r0, r6
  4be2c8:	e1a0e00f 	mov	lr, pc
  4be2cc:	e593f000 	ldr	pc, [r3]
  4be2d0:	e1a03006 	mov	r3, r6
  4be2d4:	e3500000 	cmp	r0, #0	; 0x0
  4be2d8:	1a000003 	bne	4be2ec <_ZN8SpawnMgr5CountER10SpawnStats+0x140>
  4be2dc:	ea00001c 	b	4be354 <_ZN8SpawnMgr5CountER10SpawnStats+0x1a8>
  4be2e0:	e5900004 	ldr	r0, [r0, #4]
  4be2e4:	e3500000 	cmp	r0, #0	; 0x0
  4be2e8:	0a000019 	beq	4be354 <_ZN8SpawnMgr5CountER10SpawnStats+0x1a8>
  4be2ec:	e7942007 	ldr	r2, [r4, r7]
  4be2f0:	e1500002 	cmp	r0, r2
  4be2f4:	1afffff9 	bne	4be2e0 <_ZN8SpawnMgr5CountER10SpawnStats+0x134>
  4be2f8:	e5932000 	ldr	r2, [r3]
  4be2fc:	e1a00003 	mov	r0, r3
  4be300:	e58d3004 	str	r3, [sp, #4]
  4be304:	e1a0e00f 	mov	lr, pc
  4be308:	e592f140 	ldr	pc, [r2, #320]
  4be30c:	e59d3004 	ldr	r3, [sp, #4]
  4be310:	e3500000 	cmp	r0, #0	; 0x0
  4be314:	0a000004 	beq	4be32c <_ZN8SpawnMgr5CountER10SpawnStats+0x180>
  4be318:	e5933024 	ldr	r3, [r3, #36]
  4be31c:	e59330f8 	ldr	r3, [r3, #248]
  4be320:	e2033018 	and	r3, r3, #24	; 0x18
  4be324:	e3530018 	cmp	r3, #24	; 0x18
  4be328:	0affffb7 	beq	4be20c <_ZN8SpawnMgr5CountER10SpawnStats+0x60>
  4be32c:	e5953008 	ldr	r3, [r5, #8]
  4be330:	e3590000 	cmp	r9, #0	; 0x0
  4be334:	e2833001 	add	r3, r3, #1	; 0x1
  4be338:	e5853008 	str	r3, [r5, #8]
  4be33c:	0affffb2 	beq	4be20c <_ZN8SpawnMgr5CountER10SpawnStats+0x60>
  4be340:	e3500000 	cmp	r0, #0	; 0x0
  4be344:	05953000 	ldreq	r3, [r5]
  4be348:	02833001 	addeq	r3, r3, #1	; 0x1
  4be34c:	05853000 	streq	r3, [r5]
  4be350:	eaffffad 	b	4be20c <_ZN8SpawnMgr5CountER10SpawnStats+0x60>
  4be354:	e3a03000 	mov	r3, #0	; 0x0
  4be358:	eaffffe6 	b	4be2f8 <_ZN8SpawnMgr5CountER10SpawnStats+0x14c>
  4be35c:	e30e3110 	movw	r3, #57616	; 0xe110
  4be360:	e59f03f4 	ldr	r0, [pc, #1012]	; 4be75c <_ZN8SpawnMgr5CountER10SpawnStats+0x5b0>
  4be364:	e5952008 	ldr	r2, [r5, #8]
  4be368:	e79b3003 	ldr	r3, [fp, r3]
  4be36c:	e595100c 	ldr	r1, [r5, #12]
  4be370:	e0823003 	add	r3, r2, r3
  4be374:	e58d0014 	str	r0, [sp, #20]
  4be378:	e5853008 	str	r3, [r5, #8]
  4be37c:	e30e3114 	movw	r3, #57620	; 0xe114
  4be380:	e5952010 	ldr	r2, [r5, #16]
  4be384:	e79b3003 	ldr	r3, [fp, r3]
  4be388:	e0813003 	add	r3, r1, r3
  4be38c:	e585300c 	str	r3, [r5, #12]
  4be390:	e30e3118 	movw	r3, #57624	; 0xe118
  4be394:	e59d1014 	ldr	r1, [sp, #20]
  4be398:	e79b3003 	ldr	r3, [fp, r3]
  4be39c:	e7940001 	ldr	r0, [r4, r1]
  4be3a0:	e0823003 	add	r3, r2, r3
  4be3a4:	e5853010 	str	r3, [r5, #16]
  4be3a8:	eb10f3a5 	bl	8fb244 <_ZN3glf5Mutex4LockEv>
  4be3ac:	e59f23ac 	ldr	r2, [pc, #940]	; 4be760 <_ZN8SpawnMgr5CountER10SpawnStats+0x5b4>
  4be3b0:	e58d2008 	str	r2, [sp, #8]
  4be3b4:	e3a0202a 	mov	r2, #42	; 0x2a
  4be3b8:	e59d3008 	ldr	r3, [sp, #8]
  4be3bc:	e794b003 	ldr	fp, [r4, r3]
  4be3c0:	e59b301c 	ldr	r3, [fp, #28]
  4be3c4:	e59ba018 	ldr	sl, [fp, #24]
  4be3c8:	e59b8010 	ldr	r8, [fp, #16]
  4be3cc:	e59b0008 	ldr	r0, [fp, #8]
  4be3d0:	e063a00a 	rsb	sl, r3, sl
  4be3d4:	e59b7024 	ldr	r7, [fp, #36]
  4be3d8:	e0603008 	rsb	r3, r0, r8
  4be3dc:	e1a0114a 	asr	r1, sl, #2
  4be3e0:	e59b6014 	ldr	r6, [fp, #20]
  4be3e4:	e1a03143 	asr	r3, r3, #2
  4be3e8:	e081c101 	add	ip, r1, r1, lsl #2
  4be3ec:	e0669007 	rsb	r9, r6, r7
  4be3f0:	e083e103 	add	lr, r3, r3, lsl #2
  4be3f4:	e08cc20c 	add	ip, ip, ip, lsl #4
  4be3f8:	e1a09149 	asr	r9, r9, #2
  4be3fc:	e08ee20e 	add	lr, lr, lr, lsl #4
  4be400:	e08cc40c 	add	ip, ip, ip, lsl #8
  4be404:	e2499001 	sub	r9, r9, #1	; 0x1
  4be408:	e08ee40e 	add	lr, lr, lr, lsl #8
  4be40c:	e08cc80c 	add	ip, ip, ip, lsl #16
  4be410:	e08ee80e 	add	lr, lr, lr, lsl #16
  4be414:	e081c08c 	add	ip, r1, ip, lsl #1
  4be418:	e083e08e 	add	lr, r3, lr, lsl #1
  4be41c:	e08ec00c 	add	ip, lr, ip
  4be420:	e029c992 	mla	r9, r2, r9, ip
  4be424:	e3590000 	cmp	r9, #0	; 0x0
  4be428:	0a00006d 	beq	4be5e4 <_ZN8SpawnMgr5CountER10SpawnStats+0x438>
  4be42c:	e3a09000 	mov	r9, #0	; 0x0
  4be430:	e300cc31 	movw	ip, #3121	; 0xc31
  4be434:	e343c0c3 	movt	ip, #12483	; 0x30c3
  4be438:	e1a03009 	mov	r3, r9
  4be43c:	e58dc010 	str	ip, [sp, #16]
  4be440:	e58d400c 	str	r4, [sp, #12]
  4be444:	ea000039 	b	4be530 <_ZN8SpawnMgr5CountER10SpawnStats+0x384>
  4be448:	e1e01002 	mvn	r1, r2
  4be44c:	e59dc010 	ldr	ip, [sp, #16]
  4be450:	e1a010a1 	lsr	r1, r1, #1
  4be454:	e081c19c 	umull	ip, r1, ip, r1
  4be458:	e1e01121 	mvn	r1, r1, lsr #2
  4be45c:	e3a0c02a 	mov	ip, #42	; 0x2a
  4be460:	e062219c 	mls	r2, ip, r1, r2
  4be464:	e7961101 	ldr	r1, [r6, r1, lsl #2]
  4be468:	e0822082 	add	r2, r2, r2, lsl #1
  4be46c:	e0819102 	add	r9, r1, r2, lsl #2
  4be470:	e5991000 	ldr	r1, [r9]
  4be474:	e3510000 	cmp	r1, #0	; 0x0
  4be478:	0a000015 	beq	4be4d4 <_ZN8SpawnMgr5CountER10SpawnStats+0x328>
  4be47c:	e5912088 	ldr	r2, [r1, #136]
  4be480:	e3520000 	cmp	r2, #0	; 0x0
  4be484:	1a00003e 	bne	4be584 <_ZN8SpawnMgr5CountER10SpawnStats+0x3d8>
  4be488:	e5952008 	ldr	r2, [r5, #8]
  4be48c:	e2822001 	add	r2, r2, #1	; 0x1
  4be490:	e5852008 	str	r2, [r5, #8]
  4be494:	e5d92008 	ldrb	r2, [r9, #8]
  4be498:	e3520000 	cmp	r2, #0	; 0x0
  4be49c:	0a00003e 	beq	4be59c <_ZN8SpawnMgr5CountER10SpawnStats+0x3f0>
  4be4a0:	e59d000c 	ldr	r0, [sp, #12]
  4be4a4:	e59dc008 	ldr	ip, [sp, #8]
  4be4a8:	e5952000 	ldr	r2, [r5]
  4be4ac:	e790100c 	ldr	r1, [r0, ip]
  4be4b0:	e2822001 	add	r2, r2, #1	; 0x1
  4be4b4:	e5852000 	str	r2, [r5]
  4be4b8:	e591a018 	ldr	sl, [r1, #24]
  4be4bc:	e591201c 	ldr	r2, [r1, #28]
  4be4c0:	e5910008 	ldr	r0, [r1, #8]
  4be4c4:	e5917024 	ldr	r7, [r1, #36]
  4be4c8:	e062a00a 	rsb	sl, r2, sl
  4be4cc:	e5916014 	ldr	r6, [r1, #20]
  4be4d0:	e5918010 	ldr	r8, [r1, #16]
  4be4d4:	e0602008 	rsb	r2, r0, r8
  4be4d8:	e1a0114a 	asr	r1, sl, #2
  4be4dc:	e0664007 	rsb	r4, r6, r7
  4be4e0:	e2833001 	add	r3, r3, #1	; 0x1
  4be4e4:	e1a02142 	asr	r2, r2, #2
  4be4e8:	e081e101 	add	lr, r1, r1, lsl #2
  4be4ec:	e1a04144 	asr	r4, r4, #2
  4be4f0:	e1a09003 	mov	r9, r3
  4be4f4:	e082c102 	add	ip, r2, r2, lsl #2
  4be4f8:	e08ee20e 	add	lr, lr, lr, lsl #4
  4be4fc:	e2444001 	sub	r4, r4, #1	; 0x1
  4be500:	e08cc20c 	add	ip, ip, ip, lsl #4
  4be504:	e08ee40e 	add	lr, lr, lr, lsl #8
  4be508:	e08cc40c 	add	ip, ip, ip, lsl #8
  4be50c:	e08ee80e 	add	lr, lr, lr, lsl #16
  4be510:	e08cc80c 	add	ip, ip, ip, lsl #16
  4be514:	e081e08e 	add	lr, r1, lr, lsl #1
  4be518:	e3a0102a 	mov	r1, #42	; 0x2a
  4be51c:	e082c08c 	add	ip, r2, ip, lsl #1
  4be520:	e08ce00e 	add	lr, ip, lr
  4be524:	e02ee491 	mla	lr, r1, r4, lr
  4be528:	e15e0003 	cmp	lr, r3
  4be52c:	9a00002b 	bls	4be5e0 <_ZN8SpawnMgr5CountER10SpawnStats+0x434>
  4be530:	e59b200c 	ldr	r2, [fp, #12]
  4be534:	e0622000 	rsb	r2, r2, r0
  4be538:	e1a02142 	asr	r2, r2, #2
  4be53c:	e0821102 	add	r1, r2, r2, lsl #2
  4be540:	e0811201 	add	r1, r1, r1, lsl #4
  4be544:	e0811401 	add	r1, r1, r1, lsl #8
  4be548:	e0811801 	add	r1, r1, r1, lsl #16
  4be54c:	e0822081 	add	r2, r2, r1, lsl #1
  4be550:	e0922003 	adds	r2, r2, r3
  4be554:	4affffbb 	bmi	4be448 <_ZN8SpawnMgr5CountER10SpawnStats+0x29c>
  4be558:	e3520029 	cmp	r2, #41	; 0x29
  4be55c:	d0899089 	addle	r9, r9, r9, lsl #1
  4be560:	d0809109 	addle	r9, r0, r9, lsl #2
  4be564:	daffffc1 	ble	4be470 <_ZN8SpawnMgr5CountER10SpawnStats+0x2c4>
  4be568:	e3520000 	cmp	r2, #0	; 0x0
  4be56c:	daffffb5 	ble	4be448 <_ZN8SpawnMgr5CountER10SpawnStats+0x29c>
  4be570:	e59d1010 	ldr	r1, [sp, #16]
  4be574:	e0cc1291 	smull	r1, ip, r1, r2
  4be578:	e1a01fc2 	asr	r1, r2, #31
  4be57c:	e06111cc 	rsb	r1, r1, ip, asr #3
  4be580:	eaffffb5 	b	4be45c <_ZN8SpawnMgr5CountER10SpawnStats+0x2b0>
  4be584:	e3520001 	cmp	r2, #1	; 0x1
  4be588:	0a000007 	beq	4be5ac <_ZN8SpawnMgr5CountER10SpawnStats+0x400>
  4be58c:	e3520005 	cmp	r2, #5	; 0x5
  4be590:	0a000018 	beq	4be5f8 <_ZN8SpawnMgr5CountER10SpawnStats+0x44c>
  4be594:	e3520002 	cmp	r2, #2	; 0x2
  4be598:	0a000025 	beq	4be634 <_ZN8SpawnMgr5CountER10SpawnStats+0x488>
  4be59c:	e59d200c 	ldr	r2, [sp, #12]
  4be5a0:	e59d0008 	ldr	r0, [sp, #8]
  4be5a4:	e7921000 	ldr	r1, [r2, r0]
  4be5a8:	eaffffc2 	b	4be4b8 <_ZN8SpawnMgr5CountER10SpawnStats+0x30c>
  4be5ac:	e595100c 	ldr	r1, [r5, #12]
  4be5b0:	e5952008 	ldr	r2, [r5, #8]
  4be5b4:	e2811001 	add	r1, r1, #1	; 0x1
  4be5b8:	e585100c 	str	r1, [r5, #12]
  4be5bc:	e2822001 	add	r2, r2, #1	; 0x1
  4be5c0:	e5852008 	str	r2, [r5, #8]
  4be5c4:	e5d92008 	ldrb	r2, [r9, #8]
  4be5c8:	e3520000 	cmp	r2, #0	; 0x0
  4be5cc:	1a000026 	bne	4be66c <_ZN8SpawnMgr5CountER10SpawnStats+0x4c0>
  4be5d0:	e59dc00c 	ldr	ip, [sp, #12]
  4be5d4:	e59d2008 	ldr	r2, [sp, #8]
  4be5d8:	e79c1002 	ldr	r1, [ip, r2]
  4be5dc:	eaffffb5 	b	4be4b8 <_ZN8SpawnMgr5CountER10SpawnStats+0x30c>
  4be5e0:	e59d400c 	ldr	r4, [sp, #12]
  4be5e4:	e59d2014 	ldr	r2, [sp, #20]
  4be5e8:	e7940002 	ldr	r0, [r4, r2]
  4be5ec:	eb10f31c 	bl	8fb264 <_ZN3glf5Mutex6UnlockEv>
  4be5f0:	e28dd034 	add	sp, sp, #52	; 0x34
  4be5f4:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4be5f8:	e5952008 	ldr	r2, [r5, #8]
  4be5fc:	e2822001 	add	r2, r2, #1	; 0x1
  4be600:	e5852008 	str	r2, [r5, #8]
  4be604:	e5d92008 	ldrb	r2, [r9, #8]
  4be608:	e3520000 	cmp	r2, #0	; 0x0
  4be60c:	159d2008 	ldrne	r2, [sp, #8]
  4be610:	159dc00c 	ldrne	ip, [sp, #12]
  4be614:	059d000c 	ldreq	r0, [sp, #12]
  4be618:	059dc008 	ldreq	ip, [sp, #8]
  4be61c:	179c1002 	ldrne	r1, [ip, r2]
  4be620:	15952000 	ldrne	r2, [r5]
  4be624:	0790100c 	ldreq	r1, [r0, ip]
  4be628:	12822001 	addne	r2, r2, #1	; 0x1
  4be62c:	15852000 	strne	r2, [r5]
  4be630:	eaffffa0 	b	4be4b8 <_ZN8SpawnMgr5CountER10SpawnStats+0x30c>
  4be634:	e59d000c 	ldr	r0, [sp, #12]
  4be638:	e59dc008 	ldr	ip, [sp, #8]
  4be63c:	e5952010 	ldr	r2, [r5, #16]
  4be640:	e790100c 	ldr	r1, [r0, ip]
  4be644:	e2822001 	add	r2, r2, #1	; 0x1
  4be648:	e5852010 	str	r2, [r5, #16]
  4be64c:	e591a018 	ldr	sl, [r1, #24]
  4be650:	e591201c 	ldr	r2, [r1, #28]
  4be654:	e5910008 	ldr	r0, [r1, #8]
  4be658:	e5917024 	ldr	r7, [r1, #36]
  4be65c:	e062a00a 	rsb	sl, r2, sl
  4be660:	e5916014 	ldr	r6, [r1, #20]
  4be664:	e5918010 	ldr	r8, [r1, #16]
  4be668:	eaffff99 	b	4be4d4 <_ZN8SpawnMgr5CountER10SpawnStats+0x328>
  4be66c:	e59d200c 	ldr	r2, [sp, #12]
  4be670:	e59d0008 	ldr	r0, [sp, #8]
  4be674:	e7921000 	ldr	r1, [r2, r0]
  4be678:	e5952004 	ldr	r2, [r5, #4]
  4be67c:	e2822001 	add	r2, r2, #1	; 0x1
  4be680:	e5852004 	str	r2, [r5, #4]
  4be684:	eaffff8b 	b	4be4b8 <_ZN8SpawnMgr5CountER10SpawnStats+0x30c>
  4be688:	e5963000 	ldr	r3, [r6]
  4be68c:	e1a00006 	mov	r0, r6
  4be690:	e1a0e00f 	mov	lr, pc
  4be694:	e593f000 	ldr	pc, [r3]
  4be698:	e3500000 	cmp	r0, #0	; 0x0
  4be69c:	1a000003 	bne	4be6b0 <_ZN8SpawnMgr5CountER10SpawnStats+0x504>
  4be6a0:	eafffed9 	b	4be20c <_ZN8SpawnMgr5CountER10SpawnStats+0x60>
  4be6a4:	e5900004 	ldr	r0, [r0, #4]
  4be6a8:	e3500000 	cmp	r0, #0	; 0x0
  4be6ac:	0afffed6 	beq	4be20c <_ZN8SpawnMgr5CountER10SpawnStats+0x60>
  4be6b0:	e7943008 	ldr	r3, [r4, r8]
  4be6b4:	e1500003 	cmp	r0, r3
  4be6b8:	1afffff9 	bne	4be6a4 <_ZN8SpawnMgr5CountER10SpawnStats+0x4f8>
  4be6bc:	e5963000 	ldr	r3, [r6]
  4be6c0:	e1a00006 	mov	r0, r6
  4be6c4:	e1a0e00f 	mov	lr, pc
  4be6c8:	e593f000 	ldr	pc, [r3]
  4be6cc:	e1a03006 	mov	r3, r6
  4be6d0:	e3500000 	cmp	r0, #0	; 0x0
  4be6d4:	1a000003 	bne	4be6e8 <_ZN8SpawnMgr5CountER10SpawnStats+0x53c>
  4be6d8:	ea000014 	b	4be730 <_ZN8SpawnMgr5CountER10SpawnStats+0x584>
  4be6dc:	e5900004 	ldr	r0, [r0, #4]
  4be6e0:	e3500000 	cmp	r0, #0	; 0x0
  4be6e4:	0a000011 	beq	4be730 <_ZN8SpawnMgr5CountER10SpawnStats+0x584>
  4be6e8:	e7942008 	ldr	r2, [r4, r8]
  4be6ec:	e1500002 	cmp	r0, r2
  4be6f0:	1afffff9 	bne	4be6dc <_ZN8SpawnMgr5CountER10SpawnStats+0x530>
  4be6f4:	e59327d0 	ldr	r2, [r3, #2000]
  4be6f8:	e3520000 	cmp	r2, #0	; 0x0
  4be6fc:	da00000d 	ble	4be738 <_ZN8SpawnMgr5CountER10SpawnStats+0x58c>
  4be700:	e59337dc 	ldr	r3, [r3, #2012]
  4be704:	e5933000 	ldr	r3, [r3]
  4be708:	e3530000 	cmp	r3, #0	; 0x0
  4be70c:	0a000009 	beq	4be738 <_ZN8SpawnMgr5CountER10SpawnStats+0x58c>
  4be710:	e595300c 	ldr	r3, [r5, #12]
  4be714:	e3590000 	cmp	r9, #0	; 0x0
  4be718:	e2833001 	add	r3, r3, #1	; 0x1
  4be71c:	e585300c 	str	r3, [r5, #12]
  4be720:	15953004 	ldrne	r3, [r5, #4]
  4be724:	12833001 	addne	r3, r3, #1	; 0x1
  4be728:	15853004 	strne	r3, [r5, #4]
  4be72c:	eafffeb6 	b	4be20c <_ZN8SpawnMgr5CountER10SpawnStats+0x60>
  4be730:	e3a03000 	mov	r3, #0	; 0x0
  4be734:	eaffffee 	b	4be6f4 <_ZN8SpawnMgr5CountER10SpawnStats+0x548>
  4be738:	e5953010 	ldr	r3, [r5, #16]
  4be73c:	e2833001 	add	r3, r3, #1	; 0x1
  4be740:	e5853010 	str	r3, [r5, #16]
  4be744:	eafffeb0 	b	4be20c <_ZN8SpawnMgr5CountER10SpawnStats+0x60>
  4be748:	009c72e8 	.word	0x009c72e8
  4be74c:	00003600 	.word	0x00003600
  4be750:	00003748 	.word	0x00003748
  4be754:	000020dc 	.word	0x000020dc
  4be758:	0000123c 	.word	0x0000123c
  4be75c:	000045a0 	.word	0x000045a0
  4be760:	0000480c 	.word	0x0000480c
