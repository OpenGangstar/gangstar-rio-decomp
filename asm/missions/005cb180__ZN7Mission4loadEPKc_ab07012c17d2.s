/* _ZN7Mission4loadEPKc
 * Mission::load(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20382
 * Address: 0x005cb180  Size: 0x308
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:Mission; source candidate from embedded path
 * Source file candidate: Mission.cpp
 * Section: .text
 * Alias symbol indices: 20382
 * Status: analysis listing
 */

005cb180 <_ZN7Mission4loadEPKc>:
  5cb180:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5cb184:	e59f22e8 	ldr	r2, [pc, #744]	; 5cb474 <_ZN7Mission4loadEPKc+0x2f4>
  5cb188:	e24ddd11 	sub	sp, sp, #1088	; 0x440
  5cb18c:	e59f92e4 	ldr	r9, [pc, #740]	; 5cb478 <_ZN7Mission4loadEPKc+0x2f8>
  5cb190:	e24dd004 	sub	sp, sp, #4	; 0x4
  5cb194:	e1a06000 	mov	r6, r0
  5cb198:	e08f9009 	add	r9, pc, r9
  5cb19c:	e28d3020 	add	r3, sp, #32	; 0x20
  5cb1a0:	e58d2004 	str	r2, [sp, #4]
  5cb1a4:	e2433004 	sub	r3, r3, #4	; 0x4
  5cb1a8:	e59dc004 	ldr	ip, [sp, #4]
  5cb1ac:	e1a00003 	mov	r0, r3
  5cb1b0:	e58d3000 	str	r3, [sp]
  5cb1b4:	e28d4010 	add	r4, sp, #16	; 0x10
  5cb1b8:	e3a02001 	mov	r2, #1	; 0x1
  5cb1bc:	e2444004 	sub	r4, r4, #4	; 0x4
  5cb1c0:	e799300c 	ldr	r3, [r9, ip]
  5cb1c4:	e5933000 	ldr	r3, [r3]
  5cb1c8:	e58d343c 	str	r3, [sp, #1084]
  5cb1cc:	ebfdac19 	bl	536238 <_ZN9ResStreamC1EPKci>
  5cb1d0:	e59d1000 	ldr	r1, [sp]
  5cb1d4:	e3a02000 	mov	r2, #0	; 0x0
  5cb1d8:	e1a00004 	mov	r0, r4
  5cb1dc:	ebfda822 	bl	53526c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  5cb1e0:	e1a00004 	mov	r0, r4
  5cb1e4:	ebfda87f 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5cb1e8:	e3500000 	cmp	r0, #0	; 0x0
  5cb1ec:	e5860078 	str	r0, [r6, #120]
  5cb1f0:	da00008f 	ble	5cb434 <_ZN7Mission4loadEPKc+0x2b4>
  5cb1f4:	e59fa280 	ldr	sl, [pc, #640]	; 5cb47c <_ZN7Mission4loadEPKc+0x2fc>
  5cb1f8:	e3a03002 	mov	r3, #2	; 0x2
  5cb1fc:	e3a02097 	mov	r2, #151	; 0x97
  5cb200:	e1a00100 	lsl	r0, r0, #2
  5cb204:	e08fa00a 	add	sl, pc, sl
  5cb208:	e1a0100a 	mov	r1, sl
  5cb20c:	ebf70426 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5cb210:	e5962078 	ldr	r2, [r6, #120]
  5cb214:	e3a01000 	mov	r1, #0	; 0x0
  5cb218:	e1a02102 	lsl	r2, r2, #2
  5cb21c:	e5860070 	str	r0, [r6, #112]
  5cb220:	ebf69652 	bl	370b70 <_ZN3glf11GlobalsBaseD1Ev-0x9d8>
  5cb224:	e5963078 	ldr	r3, [r6, #120]
  5cb228:	e3530000 	cmp	r3, #0	; 0x0
  5cb22c:	da000080 	ble	5cb434 <_ZN7Mission4loadEPKc+0x2b4>
  5cb230:	e59f3248 	ldr	r3, [pc, #584]	; 5cb480 <_ZN7Mission4loadEPKc+0x300>
  5cb234:	e3a07000 	mov	r7, #0	; 0x0
  5cb238:	e1a05007 	mov	r5, r7
  5cb23c:	e7998003 	ldr	r8, [r9, r3]
  5cb240:	e288800c 	add	r8, r8, #12	; 0xc
  5cb244:	ea000007 	b	5cb268 <_ZN7Mission4loadEPKc+0xe8>
  5cb248:	e3530002 	cmp	r3, #2	; 0x2
  5cb24c:	0a000062 	beq	5cb3dc <_ZN7Mission4loadEPKc+0x25c>
  5cb250:	e3530004 	cmp	r3, #4	; 0x4
  5cb254:	0a00006d 	beq	5cb410 <_ZN7Mission4loadEPKc+0x290>
  5cb258:	e5963078 	ldr	r3, [r6, #120]
  5cb25c:	e2877001 	add	r7, r7, #1	; 0x1
  5cb260:	e1530007 	cmp	r3, r7
  5cb264:	da000072 	ble	5cb434 <_ZN7Mission4loadEPKc+0x2b4>
  5cb268:	e3a03001 	mov	r3, #1	; 0x1
  5cb26c:	e3a0209b 	mov	r2, #155	; 0x9b
  5cb270:	e1a0100a 	mov	r1, sl
  5cb274:	e3a0003c 	mov	r0, #60	; 0x3c
  5cb278:	ebf7040b 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5cb27c:	e1a0b000 	mov	fp, r0
  5cb280:	e1a00004 	mov	r0, r4
  5cb284:	e58b5000 	str	r5, [fp]
  5cb288:	e58b5004 	str	r5, [fp, #4]
  5cb28c:	e58b5008 	str	r5, [fp, #8]
  5cb290:	e58b5010 	str	r5, [fp, #16]
  5cb294:	e58b5014 	str	r5, [fp, #20]
  5cb298:	e58b5018 	str	r5, [fp, #24]
  5cb29c:	e58b501c 	str	r5, [fp, #28]
  5cb2a0:	e58b5024 	str	r5, [fp, #36]
  5cb2a4:	e58b5028 	str	r5, [fp, #40]
  5cb2a8:	e58b502c 	str	r5, [fp, #44]
  5cb2ac:	e58b5030 	str	r5, [fp, #48]
  5cb2b0:	e58b5034 	str	r5, [fp, #52]
  5cb2b4:	e58b5038 	str	r5, [fp, #56]
  5cb2b8:	e58b800c 	str	r8, [fp, #12]
  5cb2bc:	e58b8020 	str	r8, [fp, #32]
  5cb2c0:	ebfda848 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5cb2c4:	e58b0000 	str	r0, [fp]
  5cb2c8:	e1a00004 	mov	r0, r4
  5cb2cc:	ebfda845 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5cb2d0:	e58b0004 	str	r0, [fp, #4]
  5cb2d4:	e1a00004 	mov	r0, r4
  5cb2d8:	ebfda842 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5cb2dc:	e28b100c 	add	r1, fp, #12	; 0xc
  5cb2e0:	e58b0008 	str	r0, [fp, #8]
  5cb2e4:	e1a00004 	mov	r0, r4
  5cb2e8:	ebfda8d9 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5cb2ec:	e1a00004 	mov	r0, r4
  5cb2f0:	ebfda83c 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5cb2f4:	e58b0010 	str	r0, [fp, #16]
  5cb2f8:	e1a00004 	mov	r0, r4
  5cb2fc:	ebfda839 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5cb300:	e58b0014 	str	r0, [fp, #20]
  5cb304:	e1a00004 	mov	r0, r4
  5cb308:	ebfda836 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5cb30c:	e58b0018 	str	r0, [fp, #24]
  5cb310:	e1a00004 	mov	r0, r4
  5cb314:	ebfda833 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5cb318:	e28b1020 	add	r1, fp, #32	; 0x20
  5cb31c:	e58b001c 	str	r0, [fp, #28]
  5cb320:	e1a00004 	mov	r0, r4
  5cb324:	ebfda8ca 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5cb328:	e1a00004 	mov	r0, r4
  5cb32c:	ebfda82d 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5cb330:	e58b0024 	str	r0, [fp, #36]
  5cb334:	e1a00004 	mov	r0, r4
  5cb338:	ebfda82a 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5cb33c:	e58b0028 	str	r0, [fp, #40]
  5cb340:	e1a00004 	mov	r0, r4
  5cb344:	ebfda827 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5cb348:	e58b002c 	str	r0, [fp, #44]
  5cb34c:	e1a00004 	mov	r0, r4
  5cb350:	ebfda824 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5cb354:	e58b0030 	str	r0, [fp, #48]
  5cb358:	e1a00004 	mov	r0, r4
  5cb35c:	ebfda821 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5cb360:	e58b0034 	str	r0, [fp, #52]
  5cb364:	e1a00004 	mov	r0, r4
  5cb368:	ebfda81e 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5cb36c:	e58b0038 	str	r0, [fp, #56]
  5cb370:	e5963070 	ldr	r3, [r6, #112]
  5cb374:	e783b107 	str	fp, [r3, r7, lsl #2]
  5cb378:	e59b301c 	ldr	r3, [fp, #28]
  5cb37c:	e3530000 	cmp	r3, #0	; 0x0
  5cb380:	1a000008 	bne	5cb3a8 <_ZN7Mission4loadEPKc+0x228>
  5cb384:	e596207c 	ldr	r2, [r6, #124]
  5cb388:	e5963074 	ldr	r3, [r6, #116]
  5cb38c:	e2822001 	add	r2, r2, #1	; 0x1
  5cb390:	e586207c 	str	r2, [r6, #124]
  5cb394:	e59b2004 	ldr	r2, [fp, #4]
  5cb398:	e1520003 	cmp	r2, r3
  5cb39c:	c2833001 	addgt	r3, r3, #1	; 0x1
  5cb3a0:	c5863074 	strgt	r3, [r6, #116]
  5cb3a4:	e59b301c 	ldr	r3, [fp, #28]
  5cb3a8:	e3530001 	cmp	r3, #1	; 0x1
  5cb3ac:	1affffa5 	bne	5cb248 <_ZN7Mission4loadEPKc+0xc8>
  5cb3b0:	e5962080 	ldr	r2, [r6, #128]
  5cb3b4:	e5963074 	ldr	r3, [r6, #116]
  5cb3b8:	e2822001 	add	r2, r2, #1	; 0x1
  5cb3bc:	e5862080 	str	r2, [r6, #128]
  5cb3c0:	e59b2004 	ldr	r2, [fp, #4]
  5cb3c4:	e1520003 	cmp	r2, r3
  5cb3c8:	c2833001 	addgt	r3, r3, #1	; 0x1
  5cb3cc:	c5863074 	strgt	r3, [r6, #116]
  5cb3d0:	e59b301c 	ldr	r3, [fp, #28]
  5cb3d4:	e3530002 	cmp	r3, #2	; 0x2
  5cb3d8:	1affff9c 	bne	5cb250 <_ZN7Mission4loadEPKc+0xd0>
  5cb3dc:	ebfa56ae 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  5cb3e0:	e5903008 	ldr	r3, [r0, #8]
  5cb3e4:	e5932024 	ldr	r2, [r3, #36]
  5cb3e8:	e2822001 	add	r2, r2, #1	; 0x1
  5cb3ec:	e5832024 	str	r2, [r3, #36]
  5cb3f0:	e59b2004 	ldr	r2, [fp, #4]
  5cb3f4:	e5963074 	ldr	r3, [r6, #116]
  5cb3f8:	e1520003 	cmp	r2, r3
  5cb3fc:	c2833001 	addgt	r3, r3, #1	; 0x1
  5cb400:	c5863074 	strgt	r3, [r6, #116]
  5cb404:	e59b301c 	ldr	r3, [fp, #28]
  5cb408:	e3530004 	cmp	r3, #4	; 0x4
  5cb40c:	1affff91 	bne	5cb258 <_ZN7Mission4loadEPKc+0xd8>
  5cb410:	e5963074 	ldr	r3, [r6, #116]
  5cb414:	e2877001 	add	r7, r7, #1	; 0x1
  5cb418:	e59b2004 	ldr	r2, [fp, #4]
  5cb41c:	e1520003 	cmp	r2, r3
  5cb420:	c2833001 	addgt	r3, r3, #1	; 0x1
  5cb424:	c5863074 	strgt	r3, [r6, #116]
  5cb428:	e5963078 	ldr	r3, [r6, #120]
  5cb42c:	e1530007 	cmp	r3, r7
  5cb430:	caffff8c 	bgt	5cb268 <_ZN7Mission4loadEPKc+0xe8>
  5cb434:	e59f3048 	ldr	r3, [pc, #72]	; 5cb484 <_ZN7Mission4loadEPKc+0x304>
  5cb438:	e59d0000 	ldr	r0, [sp]
  5cb43c:	e7993003 	ldr	r3, [r9, r3]
  5cb440:	e2833008 	add	r3, r3, #8	; 0x8
  5cb444:	e58d300c 	str	r3, [sp, #12]
  5cb448:	ebfdabad 	bl	536304 <_ZN9ResStreamD1Ev>
  5cb44c:	e59d2004 	ldr	r2, [sp, #4]
  5cb450:	e7993002 	ldr	r3, [r9, r2]
  5cb454:	e59d243c 	ldr	r2, [sp, #1084]
  5cb458:	e5933000 	ldr	r3, [r3]
  5cb45c:	e1520003 	cmp	r2, r3
  5cb460:	1a000002 	bne	5cb470 <_ZN7Mission4loadEPKc+0x2f0>
  5cb464:	e28dd044 	add	sp, sp, #68	; 0x44
  5cb468:	e28ddb01 	add	sp, sp, #1024	; 0x400
  5cb46c:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5cb470:	ebf6956d 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  5cb474:	00004038 	.word	0x00004038
  5cb478:	008ba30c 	.word	0x008ba30c
  5cb47c:	00786f84 	.word	0x00786f84
  5cb480:	000041b8 	.word	0x000041b8
  5cb484:	00003058 	.word	0x00003058
