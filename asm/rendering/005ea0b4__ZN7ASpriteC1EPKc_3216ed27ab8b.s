/* _ZN7ASpriteC1EPKc
 * ASprite::ASprite(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35618
 * Address: 0x005ea0b4  Size: 0xc18
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASprite; source candidate from embedded path
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Alias symbol indices: 35618
 * Status: analysis listing
 */

005ea0b4 <_ZN7ASpriteC1EPKc>:
  5ea0b4:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5ea0b8:	ed2d8b06 	vstmdb	sp!, {d8-d10}
  5ea0bc:	e59f776c 	ldr	r7, [pc, #1900]	; 5ea830 <_ZN7ASpriteC1EPKc+0x77c>
  5ea0c0:	e59f976c 	ldr	r9, [pc, #1900]	; 5ea834 <_ZN7ASpriteC1EPKc+0x780>
  5ea0c4:	e1a05000 	mov	r5, r0
  5ea0c8:	e08f7007 	add	r7, pc, r7
  5ea0cc:	e59f3764 	ldr	r3, [pc, #1892]	; 5ea838 <_ZN7ASpriteC1EPKc+0x784>
  5ea0d0:	e1a04001 	mov	r4, r1
  5ea0d4:	e59f1760 	ldr	r1, [pc, #1888]	; 5ea83c <_ZN7ASpriteC1EPKc+0x788>
  5ea0d8:	e797e009 	ldr	lr, [r7, r9]
  5ea0dc:	e24ddf65 	sub	sp, sp, #404	; 0x194
  5ea0e0:	e7973003 	ldr	r3, [r7, r3]
  5ea0e4:	e3a06000 	mov	r6, #0	; 0x0
  5ea0e8:	e3a0c001 	mov	ip, #1	; 0x1
  5ea0ec:	e3e02000 	mvn	r2, #0	; 0x0
  5ea0f0:	e59ee000 	ldr	lr, [lr]
  5ea0f4:	e2833008 	add	r3, r3, #8	; 0x8
  5ea0f8:	e5c5c025 	strb	ip, [r5, #37]
  5ea0fc:	e08f1001 	add	r1, pc, r1
  5ea100:	e5853000 	str	r3, [r5]
  5ea104:	e1a00004 	mov	r0, r4
  5ea108:	e5852034 	str	r2, [r5, #52]
  5ea10c:	e5856004 	str	r6, [r5, #4]
  5ea110:	e5c5c00c 	strb	ip, [r5, #12]
  5ea114:	e5856010 	str	r6, [r5, #16]
  5ea118:	e5c56024 	strb	r6, [r5, #36]
  5ea11c:	e5856028 	str	r6, [r5, #40]
  5ea120:	e585602c 	str	r6, [r5, #44]
  5ea124:	e5852030 	str	r2, [r5, #48]
  5ea128:	e58de18c 	str	lr, [sp, #396]
  5ea12c:	ebf61c72 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  5ea130:	e3500000 	cmp	r0, #0	; 0x0
  5ea134:	0a00000f 	beq	5ea178 <_ZN7ASpriteC1EPKc+0xc4>
  5ea138:	e064a000 	rsb	sl, r4, r0
  5ea13c:	e28d803c 	add	r8, sp, #60	; 0x3c
  5ea140:	e1a0200a 	mov	r2, sl
  5ea144:	e1a01004 	mov	r1, r4
  5ea148:	e1a00008 	mov	r0, r8
  5ea14c:	ebf618f8 	bl	370534 <_ZN3glf11GlobalsBaseD1Ev-0x1014>
  5ea150:	e28d0e19 	add	r0, sp, #400	; 0x190
  5ea154:	e080a00a 	add	sl, r0, sl
  5ea158:	e1a00008 	mov	r0, r8
  5ea15c:	e54a6154 	strb	r6, [sl, #-340]
  5ea160:	ebf618ff 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  5ea164:	e59f16d4 	ldr	r1, [pc, #1748]	; 5ea840 <_ZN7ASpriteC1EPKc+0x78c>
  5ea168:	e3a0200b 	mov	r2, #11	; 0xb
  5ea16c:	e08f1001 	add	r1, pc, r1
  5ea170:	e0880000 	add	r0, r8, r0
  5ea174:	ebf61b8e 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  5ea178:	e59f66c4 	ldr	r6, [pc, #1732]	; 5ea844 <_ZN7ASpriteC1EPKc+0x790>
  5ea17c:	e3073abc 	movw	r3, #31420	; 0x7abc
  5ea180:	e3403001 	movt	r3, #1	; 0x1
  5ea184:	e28d0038 	add	r0, sp, #56	; 0x38
  5ea188:	e1a02004 	mov	r2, r4
  5ea18c:	e7971006 	ldr	r1, [r7, r6]
  5ea190:	e5918000 	ldr	r8, [r1]
  5ea194:	e7983003 	ldr	r3, [r8, r3]
  5ea198:	e593302c 	ldr	r3, [r3, #44]
  5ea19c:	e1a01003 	mov	r1, r3
  5ea1a0:	e5933000 	ldr	r3, [r3]
  5ea1a4:	e1a0e00f 	mov	lr, pc
  5ea1a8:	e593f00c 	ldr	pc, [r3, #12]
  5ea1ac:	e59d3038 	ldr	r3, [sp, #56]
  5ea1b0:	e3530000 	cmp	r3, #0	; 0x0
  5ea1b4:	0a00024a 	beq	5eaae4 <_ZN7ASpriteC1EPKc+0xa30>
  5ea1b8:	e1a00003 	mov	r0, r3
  5ea1bc:	e5933000 	ldr	r3, [r3]
  5ea1c0:	e1a0e00f 	mov	lr, pc
  5ea1c4:	e593f020 	ldr	pc, [r3, #32]
  5ea1c8:	e3500000 	cmp	r0, #0	; 0x0
  5ea1cc:	0a000166 	beq	5ea76c <_ZN7ASpriteC1EPKc+0x6b8>
  5ea1d0:	e59d3038 	ldr	r3, [sp, #56]
  5ea1d4:	e3530000 	cmp	r3, #0	; 0x0
  5ea1d8:	0a0000c8 	beq	5ea500 <_ZN7ASpriteC1EPKc+0x44c>
  5ea1dc:	e1a00003 	mov	r0, r3
  5ea1e0:	e5933000 	ldr	r3, [r3]
  5ea1e4:	e1a0e00f 	mov	lr, pc
  5ea1e8:	e593f020 	ldr	pc, [r3, #32]
  5ea1ec:	e59f1654 	ldr	r1, [pc, #1620]	; 5ea848 <_ZN7ASpriteC1EPKc+0x794>
  5ea1f0:	e3002136 	movw	r2, #310	; 0x136
  5ea1f4:	e3a03002 	mov	r3, #2	; 0x2
  5ea1f8:	e08f1001 	add	r1, pc, r1
  5ea1fc:	ebf6882a 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5ea200:	e59db038 	ldr	fp, [sp, #56]
  5ea204:	e35b0000 	cmp	fp, #0	; 0x0
  5ea208:	e1a06000 	mov	r6, r0
  5ea20c:	0a00022a 	beq	5eaabc <_ZN7ASpriteC1EPKc+0xa08>
  5ea210:	e59b3000 	ldr	r3, [fp]
  5ea214:	e1a0000b 	mov	r0, fp
  5ea218:	e593a00c 	ldr	sl, [r3, #12]
  5ea21c:	e1a0e00f 	mov	lr, pc
  5ea220:	e593f020 	ldr	pc, [r3, #32]
  5ea224:	e1a01006 	mov	r1, r6
  5ea228:	e1a02000 	mov	r2, r0
  5ea22c:	e1a0000b 	mov	r0, fp
  5ea230:	e12fff3a 	blx	sl
  5ea234:	e59da038 	ldr	sl, [sp, #56]
  5ea238:	e3a03000 	mov	r3, #0	; 0x0
  5ea23c:	e58d3038 	str	r3, [sp, #56]
  5ea240:	e15a0003 	cmp	sl, r3
  5ea244:	0a000004 	beq	5ea25c <_ZN7ASpriteC1EPKc+0x1a8>
  5ea248:	e28a0004 	add	r0, sl, #4	; 0x4
  5ea24c:	e3a01001 	mov	r1, #1	; 0x1
  5ea250:	ebf67288 	bl	386c78 <__aeabi_uwrite8+0x648>
  5ea254:	e3500000 	cmp	r0, #0	; 0x0
  5ea258:	0a0001f1 	beq	5eaa24 <_ZN7ASpriteC1EPKc+0x970>
  5ea25c:	e1a01006 	mov	r1, r6
  5ea260:	e1a00005 	mov	r0, r5
  5ea264:	eb0003cd 	bl	5eb1a0 <_ZN7ASprite7_setPtrEPh>
  5ea268:	e5953010 	ldr	r3, [r5, #16]
  5ea26c:	e3530000 	cmp	r3, #0	; 0x0
  5ea270:	0a000014 	beq	5ea2c8 <_ZN7ASpriteC1EPKc+0x214>
  5ea274:	e3073abc 	movw	r3, #31420	; 0x7abc
  5ea278:	e2851010 	add	r1, r5, #16	; 0x10
  5ea27c:	e3403001 	movt	r3, #1	; 0x1
  5ea280:	e7983003 	ldr	r3, [r8, r3]
  5ea284:	e5933008 	ldr	r3, [r3, #8]
  5ea288:	e59300c8 	ldr	r0, [r3, #200]
  5ea28c:	eb05c86d 	bl	75c448 <_ZN6glitch5video15CTextureManager13removeTextureERN5boost13intrusive_ptrINS0_8ITextureEEE>
  5ea290:	e5956010 	ldr	r6, [r5, #16]
  5ea294:	e3a03000 	mov	r3, #0	; 0x0
  5ea298:	e5853010 	str	r3, [r5, #16]
  5ea29c:	e1560003 	cmp	r6, r3
  5ea2a0:	0a000008 	beq	5ea2c8 <_ZN7ASpriteC1EPKc+0x214>
  5ea2a4:	e2860004 	add	r0, r6, #4	; 0x4
  5ea2a8:	e3a01001 	mov	r1, #1	; 0x1
  5ea2ac:	ebf67271 	bl	386c78 <__aeabi_uwrite8+0x648>
  5ea2b0:	e3500000 	cmp	r0, #0	; 0x0
  5ea2b4:	1a0001e9 	bne	5eaa60 <_ZN7ASpriteC1EPKc+0x9ac>
  5ea2b8:	e1a00006 	mov	r0, r6
  5ea2bc:	e5963000 	ldr	r3, [r6]
  5ea2c0:	e1a0e00f 	mov	lr, pc
  5ea2c4:	e593f004 	ldr	pc, [r3, #4]
  5ea2c8:	e59f157c 	ldr	r1, [pc, #1404]	; 5ea84c <_ZN7ASpriteC1EPKc+0x798>
  5ea2cc:	e2840001 	add	r0, r4, #1	; 0x1
  5ea2d0:	e08f1001 	add	r1, pc, r1
  5ea2d4:	ebf61b21 	bl	370f60 <_ZN3glf11GlobalsBaseD1Ev-0x5e8>
  5ea2d8:	e290c001 	adds	ip, r0, #1	; 0x1
  5ea2dc:	428d6f4f 	addmi	r6, sp, #316	; 0x13c
  5ea2e0:	4a000025 	bmi	5ea37c <_ZN7ASpriteC1EPKc+0x2c8>
  5ea2e4:	e28d6f4f 	add	r6, sp, #316	; 0x13c
  5ea2e8:	e3140003 	tst	r4, #3	; 0x3
  5ea2ec:	e2863004 	add	r3, r6, #4	; 0x4
  5ea2f0:	e2841004 	add	r1, r4, #4	; 0x4
  5ea2f4:	13a02000 	movne	r2, #0	; 0x0
  5ea2f8:	03a02001 	moveq	r2, #1	; 0x1
  5ea2fc:	e280a002 	add	sl, r0, #2	; 0x2
  5ea300:	e1540003 	cmp	r4, r3
  5ea304:	91560001 	cmpls	r6, r1
  5ea308:	93a03000 	movls	r3, #0	; 0x0
  5ea30c:	83a03001 	movhi	r3, #1	; 0x1
  5ea310:	e35a0003 	cmp	sl, #3	; 0x3
  5ea314:	93a02000 	movls	r2, #0	; 0x0
  5ea318:	82022001 	andhi	r2, r2, #1	; 0x1
  5ea31c:	e0123003 	ands	r3, r2, r3
  5ea320:	0a0000c0 	beq	5ea628 <_ZN7ASpriteC1EPKc+0x574>
  5ea324:	e1a0e12a 	lsr	lr, sl, #2
  5ea328:	e1b0010e 	lsls	r0, lr, #2
  5ea32c:	0a000009 	beq	5ea358 <_ZN7ASpriteC1EPKc+0x2a4>
  5ea330:	e3a03000 	mov	r3, #0	; 0x0
  5ea334:	e1a02003 	mov	r2, r3
  5ea338:	e7941003 	ldr	r1, [r4, r3]
  5ea33c:	e2822001 	add	r2, r2, #1	; 0x1
  5ea340:	e15e0002 	cmp	lr, r2
  5ea344:	e7861003 	str	r1, [r6, r3]
  5ea348:	e2833004 	add	r3, r3, #4	; 0x4
  5ea34c:	8afffff9 	bhi	5ea338 <_ZN7ASpriteC1EPKc+0x284>
  5ea350:	e15a0000 	cmp	sl, r0
  5ea354:	0a000008 	beq	5ea37c <_ZN7ASpriteC1EPKc+0x2c8>
  5ea358:	e3a03000 	mov	r3, #0	; 0x0
  5ea35c:	e084e000 	add	lr, r4, r0
  5ea360:	e0861000 	add	r1, r6, r0
  5ea364:	e7de2003 	ldrb	r2, [lr, r3]
  5ea368:	e7c12003 	strb	r2, [r1, r3]
  5ea36c:	e2833001 	add	r3, r3, #1	; 0x1
  5ea370:	e0802003 	add	r2, r0, r3
  5ea374:	e15c0002 	cmp	ip, r2
  5ea378:	aafffff9 	bge	5ea364 <_ZN7ASpriteC1EPKc+0x2b0>
  5ea37c:	e28c0001 	add	r0, ip, #1	; 0x1
  5ea380:	e28dee19 	add	lr, sp, #400	; 0x190
  5ea384:	e28c1002 	add	r1, ip, #2	; 0x2
  5ea388:	e08ee000 	add	lr, lr, r0
  5ea38c:	e28d0e19 	add	r0, sp, #400	; 0x190
  5ea390:	e58de010 	str	lr, [sp, #16]
  5ea394:	e28c3004 	add	r3, ip, #4	; 0x4
  5ea398:	e0800001 	add	r0, r0, r1
  5ea39c:	e28dee19 	add	lr, sp, #400	; 0x190
  5ea3a0:	e58d000c 	str	r0, [sp, #12]
  5ea3a4:	e08ee003 	add	lr, lr, r3
  5ea3a8:	e59d0010 	ldr	r0, [sp, #16]
  5ea3ac:	e58de004 	str	lr, [sp, #4]
  5ea3b0:	e28cc003 	add	ip, ip, #3	; 0x3
  5ea3b4:	e59de00c 	ldr	lr, [sp, #12]
  5ea3b8:	e28d1e19 	add	r1, sp, #400	; 0x190
  5ea3bc:	e081100c 	add	r1, r1, ip
  5ea3c0:	e58d1008 	str	r1, [sp, #8]
  5ea3c4:	e3a03062 	mov	r3, #98	; 0x62
  5ea3c8:	e3072abc 	movw	r2, #31420	; 0x7abc
  5ea3cc:	e5403054 	strb	r3, [r0, #-84]
  5ea3d0:	e3a0306d 	mov	r3, #109	; 0x6d
  5ea3d4:	e59d0008 	ldr	r0, [sp, #8]
  5ea3d8:	e3402001 	movt	r2, #1	; 0x1
  5ea3dc:	e54e3054 	strb	r3, [lr, #-84]
  5ea3e0:	e3a01000 	mov	r1, #0	; 0x0
  5ea3e4:	e59de004 	ldr	lr, [sp, #4]
  5ea3e8:	e3a03070 	mov	r3, #112	; 0x70
  5ea3ec:	e5403054 	strb	r3, [r0, #-84]
  5ea3f0:	e1a03001 	mov	r3, r1
  5ea3f4:	e28d0030 	add	r0, sp, #48	; 0x30
  5ea3f8:	e54e1054 	strb	r1, [lr, #-84]
  5ea3fc:	e7981002 	ldr	r1, [r8, r2]
  5ea400:	e1a02006 	mov	r2, r6
  5ea404:	e5911008 	ldr	r1, [r1, #8]
  5ea408:	e59110c8 	ldr	r1, [r1, #200]
  5ea40c:	eb05b7ac 	bl	7582c4 <_ZN6glitch5video15CTextureManager10getTextureEPKcS3_>
  5ea410:	e59db030 	ldr	fp, [sp, #48]
  5ea414:	e35b0000 	cmp	fp, #0	; 0x0
  5ea418:	0a000002 	beq	5ea428 <_ZN7ASpriteC1EPKc+0x374>
  5ea41c:	e28b0004 	add	r0, fp, #4	; 0x4
  5ea420:	e3a01001 	mov	r1, #1	; 0x1
  5ea424:	ebf67205 	bl	386c40 <__aeabi_uwrite8+0x610>
  5ea428:	e595a010 	ldr	sl, [r5, #16]
  5ea42c:	e585b010 	str	fp, [r5, #16]
  5ea430:	e35a0000 	cmp	sl, #0	; 0x0
  5ea434:	0a000008 	beq	5ea45c <_ZN7ASpriteC1EPKc+0x3a8>
  5ea438:	e28a0004 	add	r0, sl, #4	; 0x4
  5ea43c:	e3a01001 	mov	r1, #1	; 0x1
  5ea440:	ebf6720c 	bl	386c78 <__aeabi_uwrite8+0x648>
  5ea444:	e3500000 	cmp	r0, #0	; 0x0
  5ea448:	1a000159 	bne	5ea9b4 <_ZN7ASpriteC1EPKc+0x900>
  5ea44c:	e1a0000a 	mov	r0, sl
  5ea450:	e59a3000 	ldr	r3, [sl]
  5ea454:	e1a0e00f 	mov	lr, pc
  5ea458:	e593f004 	ldr	pc, [r3, #4]
  5ea45c:	e59da030 	ldr	sl, [sp, #48]
  5ea460:	e35a0000 	cmp	sl, #0	; 0x0
  5ea464:	0a000008 	beq	5ea48c <_ZN7ASpriteC1EPKc+0x3d8>
  5ea468:	e28a0004 	add	r0, sl, #4	; 0x4
  5ea46c:	e3a01001 	mov	r1, #1	; 0x1
  5ea470:	ebf67200 	bl	386c78 <__aeabi_uwrite8+0x648>
  5ea474:	e3500000 	cmp	r0, #0	; 0x0
  5ea478:	1a00015b 	bne	5ea9ec <_ZN7ASpriteC1EPKc+0x938>
  5ea47c:	e1a0000a 	mov	r0, sl
  5ea480:	e59a3000 	ldr	r3, [sl]
  5ea484:	e1a0e00f 	mov	lr, pc
  5ea488:	e593f004 	ldr	pc, [r3, #4]
  5ea48c:	e5953010 	ldr	r3, [r5, #16]
  5ea490:	e3530000 	cmp	r3, #0	; 0x0
  5ea494:	0a00019c 	beq	5eab0c <_ZN7ASpriteC1EPKc+0xa58>
  5ea498:	e1a00005 	mov	r0, r5
  5ea49c:	e3a01000 	mov	r1, #0	; 0x0
  5ea4a0:	eb000343 	bl	5eb1b4 <_ZNK7ASprite8GetImageEi>
  5ea4a4:	eeb77a00 	fconsts	s14, #112
  5ea4a8:	e59f33a0 	ldr	r3, [pc, #928]	; 5ea850 <_ZN7ASpriteC1EPKc+0x79c>
  5ea4ac:	e7973003 	ldr	r3, [r7, r3]
  5ea4b0:	e5932000 	ldr	r2, [r3]
  5ea4b4:	edd27a1c 	flds	s15, [r2, #112]
  5ea4b8:	edc57a02 	fsts	s15, [r5, #8]
  5ea4bc:	e5933000 	ldr	r3, [r3]
  5ea4c0:	edd36a1c 	flds	s13, [r3, #112]
  5ea4c4:	eef46a47 	fcmps	s13, s14
  5ea4c8:	eef1fa10 	fmstat
  5ea4cc:	e1a06000 	mov	r6, r0
  5ea4d0:	0a0001e1 	beq	5eac5c <_ZN7ASpriteC1EPKc+0xba8>
  5ea4d4:	e59f3378 	ldr	r3, [pc, #888]	; 5ea854 <_ZN7ASpriteC1EPKc+0x7a0>
  5ea4d8:	e7973003 	ldr	r3, [r7, r3]
  5ea4dc:	e5d33000 	ldrb	r3, [r3]
  5ea4e0:	e3530000 	cmp	r3, #0	; 0x0
  5ea4e4:	159f336c 	ldrne	r3, [pc, #876]	; 5ea858 <_ZN7ASpriteC1EPKc+0x7a4>
  5ea4e8:	17973003 	ldrne	r3, [r7, r3]
  5ea4ec:	1dd37a00 	fldsne	s15, [r3]
  5ea4f0:	1dc57a02 	fstsne	s15, [r5, #8]
  5ea4f4:	ee171a90 	fmrs	r1, s15
  5ea4f8:	e5950004 	ldr	r0, [r5, #4]
  5ea4fc:	ebfcd769 	bl	5202a8 <_ZN11ASpriteData5ScaleEf>
  5ea500:	e28d1020 	add	r1, sp, #32	; 0x20
  5ea504:	e1a00008 	mov	r0, r8
  5ea508:	e28d201c 	add	r2, sp, #28	; 0x1c
  5ea50c:	ebf6ba55 	bl	398e68 <_ZNK11Application19GetScreenDimensionsERiS0_>
  5ea510:	e59d301c 	ldr	r3, [sp, #28]
  5ea514:	e59d2020 	ldr	r2, [sp, #32]
  5ea518:	ed9f7ac2 	flds	s14, [pc, #776]
  5ea51c:	e1a00004 	mov	r0, r4
  5ea520:	e1520003 	cmp	r2, r3
  5ea524:	b58d3020 	strlt	r3, [sp, #32]
  5ea528:	b58d201c 	strlt	r2, [sp, #28]
  5ea52c:	edd57a02 	flds	s15, [r5, #8]
  5ea530:	ee278a87 	fmuls	s16, s15, s14
  5ea534:	ed9f7abc 	flds	s14, [pc, #752]
  5ea538:	a1a01002 	movge	r1, r2
  5ea53c:	a1a02003 	movge	r2, r3
  5ea540:	ee062a10 	fmsr	s12, r2
  5ea544:	ee678a87 	fmuls	s17, s15, s14
  5ea548:	eef89ac6 	fsitos	s19, s12
  5ea54c:	a1a03001 	movge	r3, r1
  5ea550:	e59f1304 	ldr	r1, [pc, #772]	; 5ea85c <_ZN7ASpriteC1EPKc+0x7a8>
  5ea554:	ee073a90 	fmsr	s15, r3
  5ea558:	e08f1001 	add	r1, pc, r1
  5ea55c:	eeb8aae7 	fsitos	s20, s15
  5ea560:	ebf61b65 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  5ea564:	e5953004 	ldr	r3, [r5, #4]
  5ea568:	e5933010 	ldr	r3, [r3, #16]
  5ea56c:	e3530000 	cmp	r3, #0	; 0x0
  5ea570:	ee799ae8 	fsubs	s19, s19, s17
  5ea574:	ee3aaa48 	fsubs	s20, s20, s16
  5ea578:	0a000019 	beq	5ea5e4 <_ZN7ASpriteC1EPKc+0x530>
  5ea57c:	e3500000 	cmp	r0, #0	; 0x0
  5ea580:	13a04000 	movne	r4, #0	; 0x0
  5ea584:	1eb69a00 	fconstsne	s18, #96
  5ea588:	0a0000a3 	beq	5ea81c <_ZN7ASpriteC1EPKc+0x768>
  5ea58c:	e1a01004 	mov	r1, r4
  5ea590:	e1a00005 	mov	r0, r5
  5ea594:	eb00031f 	bl	5eb218 <_ZNK7ASprite10GetFModuleEi>
  5ea598:	e1a01004 	mov	r1, r4
  5ea59c:	e59d2020 	ldr	r2, [sp, #32]
  5ea5a0:	e59d301c 	ldr	r3, [sp, #28]
  5ea5a4:	e1a06000 	mov	r6, r0
  5ea5a8:	e1a00005 	mov	r0, r5
  5ea5ac:	ebfffae1 	bl	5e9138 <_ZN7ASprite13FixSightFrameEiii>
  5ea5b0:	e3500000 	cmp	r0, #0	; 0x0
  5ea5b4:	1a000061 	bne	5ea740 <_ZN7ASpriteC1EPKc+0x68c>
  5ea5b8:	e5953004 	ldr	r3, [r5, #4]
  5ea5bc:	e5d60001 	ldrb	r0, [r6, #1]
  5ea5c0:	e5d61000 	ldrb	r1, [r6]
  5ea5c4:	e5932004 	ldr	r2, [r3, #4]
  5ea5c8:	e1811400 	orr	r1, r1, r0, lsl #8
  5ea5cc:	e1510002 	cmp	r1, r2
  5ea5d0:	ba00001f 	blt	5ea654 <_ZN7ASpriteC1EPKc+0x5a0>
  5ea5d4:	e5933010 	ldr	r3, [r3, #16]
  5ea5d8:	e2844001 	add	r4, r4, #1	; 0x1
  5ea5dc:	e1530004 	cmp	r3, r4
  5ea5e0:	8affffe9 	bhi	5ea58c <_ZN7ASpriteC1EPKc+0x4d8>
  5ea5e4:	e59d4038 	ldr	r4, [sp, #56]
  5ea5e8:	e3540000 	cmp	r4, #0	; 0x0
  5ea5ec:	0a000004 	beq	5ea604 <_ZN7ASpriteC1EPKc+0x550>
  5ea5f0:	e2840004 	add	r0, r4, #4	; 0x4
  5ea5f4:	e3a01001 	mov	r1, #1	; 0x1
  5ea5f8:	ebf6719e 	bl	386c78 <__aeabi_uwrite8+0x648>
  5ea5fc:	e3500000 	cmp	r0, #0	; 0x0
  5ea600:	0a000050 	beq	5ea748 <_ZN7ASpriteC1EPKc+0x694>
  5ea604:	e7973009 	ldr	r3, [r7, r9]
  5ea608:	e1a00005 	mov	r0, r5
  5ea60c:	e59d218c 	ldr	r2, [sp, #396]
  5ea610:	e5933000 	ldr	r3, [r3]
  5ea614:	e1520003 	cmp	r2, r3
  5ea618:	1a0001aa 	bne	5eacc8 <_ZN7ASpriteC1EPKc+0xc14>
  5ea61c:	e28ddf65 	add	sp, sp, #404	; 0x194
  5ea620:	ecbd8b06 	vldmia	sp!, {d8-d10}
  5ea624:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5ea628:	e7d42003 	ldrb	r2, [r4, r3]
  5ea62c:	e7c62003 	strb	r2, [r6, r3]
  5ea630:	e2833001 	add	r3, r3, #1	; 0x1
  5ea634:	e15c0003 	cmp	ip, r3
  5ea638:	baffff4f 	blt	5ea37c <_ZN7ASpriteC1EPKc+0x2c8>
  5ea63c:	e7d42003 	ldrb	r2, [r4, r3]
  5ea640:	e7c62003 	strb	r2, [r6, r3]
  5ea644:	e2833001 	add	r3, r3, #1	; 0x1
  5ea648:	e15c0003 	cmp	ip, r3
  5ea64c:	aafffff5 	bge	5ea628 <_ZN7ASpriteC1EPKc+0x574>
  5ea650:	eaffff49 	b	5ea37c <_ZN7ASpriteC1EPKc+0x2c8>
  5ea654:	e1a00005 	mov	r0, r5
  5ea658:	eb0002f3 	bl	5eb22c <_ZNK7ASprite9GetModuleEi>
  5ea65c:	e5d61003 	ldrb	r1, [r6, #3]
  5ea660:	e5d63002 	ldrb	r3, [r6, #2]
  5ea664:	e1831401 	orr	r1, r3, r1, lsl #8
  5ea668:	e6bf1071 	sxth	r1, r1
  5ea66c:	ee071a90 	fmsr	s15, r1
  5ea670:	eef87ae7 	fsitos	s15, s15
  5ea674:	eeb07a67 	fcpys	s14, s15
  5ea678:	ee187a09 	fmscs	s14, s16, s18
  5ea67c:	e5d02007 	ldrb	r2, [r0, #7]
  5ea680:	e5d03006 	ldrb	r3, [r0, #6]
  5ea684:	e1833402 	orr	r3, r3, r2, lsl #8
  5ea688:	e6bf3073 	sxth	r3, r3
  5ea68c:	ee063a10 	fmsr	s12, r3
  5ea690:	eef86ac6 	fsitos	s13, s12
  5ea694:	e0832fa3 	add	r2, r3, r3, lsr #31
  5ea698:	e1a020c2 	asr	r2, r2, #1
  5ea69c:	e2822001 	add	r2, r2, #1	; 0x1
  5ea6a0:	ee367ac7 	fsubs	s14, s13, s14
  5ea6a4:	eebd7ac7 	ftosizs	s14, s14
  5ea6a8:	ee171a10 	fmrs	r1, s14
  5ea6ac:	e1510002 	cmp	r1, r2
  5ea6b0:	da000006 	ble	5ea6d0 <_ZN7ASpriteC1EPKc+0x61c>
  5ea6b4:	ee7a7a27 	fadds	s15, s20, s15
  5ea6b8:	eefd7ae7 	ftosizs	s15, s15
  5ea6bc:	ee173a90 	fmrs	r3, s15
  5ea6c0:	e6ff3073 	uxth	r3, r3
  5ea6c4:	e5c63002 	strb	r3, [r6, #2]
  5ea6c8:	e1a03423 	lsr	r3, r3, #8
  5ea6cc:	e5c63003 	strb	r3, [r6, #3]
  5ea6d0:	e5d61005 	ldrb	r1, [r6, #5]
  5ea6d4:	e5d63004 	ldrb	r3, [r6, #4]
  5ea6d8:	e5d02009 	ldrb	r2, [r0, #9]
  5ea6dc:	e1831401 	orr	r1, r3, r1, lsl #8
  5ea6e0:	e5d03008 	ldrb	r3, [r0, #8]
  5ea6e4:	e6bf1071 	sxth	r1, r1
  5ea6e8:	ee071a90 	fmsr	s15, r1
  5ea6ec:	eef87ae7 	fsitos	s15, s15
  5ea6f0:	e1833402 	orr	r3, r3, r2, lsl #8
  5ea6f4:	e6bf3073 	sxth	r3, r3
  5ea6f8:	ee063a10 	fmsr	s12, r3
  5ea6fc:	e0832fa3 	add	r2, r3, r3, lsr #31
  5ea700:	e1a020c2 	asr	r2, r2, #1
  5ea704:	eeb07a67 	fcpys	s14, s15
  5ea708:	e2822001 	add	r2, r2, #1	; 0x1
  5ea70c:	ee187a89 	fmscs	s14, s17, s18
  5ea710:	eef86ac6 	fsitos	s13, s12
  5ea714:	ee367ac7 	fsubs	s14, s13, s14
  5ea718:	eebd7ac7 	ftosizs	s14, s14
  5ea71c:	ee170a10 	fmrs	r0, s14
  5ea720:	e1500002 	cmp	r0, r2
  5ea724:	ce797aa7 	faddsgt	s15, s19, s15
  5ea728:	cefd7ae7 	ftosizsgt	s15, s15
  5ea72c:	ce173a90 	fmrsgt	r3, s15
  5ea730:	c6ff3073 	uxthgt	r3, r3
  5ea734:	c5c63004 	strbgt	r3, [r6, #4]
  5ea738:	c1a03423 	lsrgt	r3, r3, #8
  5ea73c:	c5c63005 	strbgt	r3, [r6, #5]
  5ea740:	e5953004 	ldr	r3, [r5, #4]
  5ea744:	eaffffa2 	b	5ea5d4 <_ZN7ASpriteC1EPKc+0x520>
  5ea748:	e1a00004 	mov	r0, r4
  5ea74c:	e5943000 	ldr	r3, [r4]
  5ea750:	e1a0e00f 	mov	lr, pc
  5ea754:	e593f008 	ldr	pc, [r3, #8]
  5ea758:	e1a00004 	mov	r0, r4
  5ea75c:	e5943000 	ldr	r3, [r4]
  5ea760:	e1a0e00f 	mov	lr, pc
  5ea764:	e593f004 	ldr	pc, [r3, #4]
  5ea768:	eaffffa5 	b	5ea604 <_ZN7ASpriteC1EPKc+0x550>
  5ea76c:	e7971006 	ldr	r1, [r7, r6]
  5ea770:	e3073abc 	movw	r3, #31420	; 0x7abc
  5ea774:	e3403001 	movt	r3, #1	; 0x1
  5ea778:	e28d0034 	add	r0, sp, #52	; 0x34
  5ea77c:	e28d203c 	add	r2, sp, #60	; 0x3c
  5ea780:	e5911000 	ldr	r1, [r1]
  5ea784:	e7913003 	ldr	r3, [r1, r3]
  5ea788:	e593302c 	ldr	r3, [r3, #44]
  5ea78c:	e1a01003 	mov	r1, r3
  5ea790:	e5933000 	ldr	r3, [r3]
  5ea794:	e1a0e00f 	mov	lr, pc
  5ea798:	e593f00c 	ldr	pc, [r3, #12]
  5ea79c:	e59d6034 	ldr	r6, [sp, #52]
  5ea7a0:	e3560000 	cmp	r6, #0	; 0x0
  5ea7a4:	0a000002 	beq	5ea7b4 <_ZN7ASpriteC1EPKc+0x700>
  5ea7a8:	e2860004 	add	r0, r6, #4	; 0x4
  5ea7ac:	e3a01001 	mov	r1, #1	; 0x1
  5ea7b0:	ebf67122 	bl	386c40 <__aeabi_uwrite8+0x610>
  5ea7b4:	e59da038 	ldr	sl, [sp, #56]
  5ea7b8:	e58d6038 	str	r6, [sp, #56]
  5ea7bc:	e35a0000 	cmp	sl, #0	; 0x0
  5ea7c0:	0a000004 	beq	5ea7d8 <_ZN7ASpriteC1EPKc+0x724>
  5ea7c4:	e28a0004 	add	r0, sl, #4	; 0x4
  5ea7c8:	e3a01001 	mov	r1, #1	; 0x1
  5ea7cc:	ebf67129 	bl	386c78 <__aeabi_uwrite8+0x648>
  5ea7d0:	e3500000 	cmp	r0, #0	; 0x0
  5ea7d4:	0a0000af 	beq	5eaa98 <_ZN7ASpriteC1EPKc+0x9e4>
  5ea7d8:	e59d6034 	ldr	r6, [sp, #52]
  5ea7dc:	e3560000 	cmp	r6, #0	; 0x0
  5ea7e0:	0afffe7a 	beq	5ea1d0 <_ZN7ASpriteC1EPKc+0x11c>
  5ea7e4:	e2860004 	add	r0, r6, #4	; 0x4
  5ea7e8:	e3a01001 	mov	r1, #1	; 0x1
  5ea7ec:	ebf67121 	bl	386c78 <__aeabi_uwrite8+0x648>
  5ea7f0:	e3500000 	cmp	r0, #0	; 0x0
  5ea7f4:	1afffe75 	bne	5ea1d0 <_ZN7ASpriteC1EPKc+0x11c>
  5ea7f8:	e1a00006 	mov	r0, r6
  5ea7fc:	e5963000 	ldr	r3, [r6]
  5ea800:	e1a0e00f 	mov	lr, pc
  5ea804:	e593f008 	ldr	pc, [r3, #8]
  5ea808:	e1a00006 	mov	r0, r6
  5ea80c:	e5963000 	ldr	r3, [r6]
  5ea810:	e1a0e00f 	mov	lr, pc
  5ea814:	e593f004 	ldr	pc, [r3, #4]
  5ea818:	eafffe6c 	b	5ea1d0 <_ZN7ASpriteC1EPKc+0x11c>
  5ea81c:	eeb69a00 	fconsts	s18, #96
  5ea820:	e1a04000 	mov	r4, r0
  5ea824:	ea00001a 	b	5ea894 <_ZN7ASpriteC1EPKc+0x7e0>
  5ea828:	44700000 	.word	0x44700000
  5ea82c:	44200000 	.word	0x44200000
  5ea830:	0089b3dc 	.word	0x0089b3dc
  5ea834:	00004038 	.word	0x00004038
  5ea838:	00000e44 	.word	0x00000e44
  5ea83c:	00768fd0 	.word	0x00768fd0
  5ea840:	00768f50 	.word	0x00768f50
  5ea844:	000047e0 	.word	0x000047e0
  5ea848:	00768e88 	.word	0x00768e88
  5ea84c:	0077a9f8 	.word	0x0077a9f8
  5ea850:	000019f8 	.word	0x000019f8
  5ea854:	000037e0 	.word	0x000037e0
  5ea858:	000010bc 	.word	0x000010bc
  5ea85c:	00768b70 	.word	0x00768b70
  5ea860:	0073f2c8 	.word	0x0073f2c8
  5ea864:	007686c4 	.word	0x007686c4
  5ea868:	0073f2fc 	.word	0x0073f2fc
  5ea86c:	0073f2a0 	.word	0x0073f2a0
  5ea870:	0076869c 	.word	0x0076869c
  5ea874:	0073f2d4 	.word	0x0073f2d4
  5ea878:	0073f0e4 	.word	0x0073f0e4
  5ea87c:	00768530 	.word	0x00768530
  5ea880:	0073f118 	.word	0x0073f118
  5ea884:	e5933010 	ldr	r3, [r3, #16]
  5ea888:	e2844001 	add	r4, r4, #1	; 0x1
  5ea88c:	e1540003 	cmp	r4, r3
  5ea890:	2affff53 	bcs	5ea5e4 <_ZN7ASpriteC1EPKc+0x530>
  5ea894:	e1a01004 	mov	r1, r4
  5ea898:	e1a00005 	mov	r0, r5
  5ea89c:	eb00025d 	bl	5eb218 <_ZNK7ASprite10GetFModuleEi>
  5ea8a0:	e5953004 	ldr	r3, [r5, #4]
  5ea8a4:	e5932004 	ldr	r2, [r3, #4]
  5ea8a8:	e1a06000 	mov	r6, r0
  5ea8ac:	e5d00001 	ldrb	r0, [r0, #1]
  5ea8b0:	e5d61000 	ldrb	r1, [r6]
  5ea8b4:	e1811400 	orr	r1, r1, r0, lsl #8
  5ea8b8:	e1520001 	cmp	r2, r1
  5ea8bc:	dafffff0 	ble	5ea884 <_ZN7ASpriteC1EPKc+0x7d0>
  5ea8c0:	e1a00005 	mov	r0, r5
  5ea8c4:	eb000258 	bl	5eb22c <_ZNK7ASprite9GetModuleEi>
  5ea8c8:	e5d61003 	ldrb	r1, [r6, #3]
  5ea8cc:	e5d63002 	ldrb	r3, [r6, #2]
  5ea8d0:	e1831401 	orr	r1, r3, r1, lsl #8
  5ea8d4:	e6bf1071 	sxth	r1, r1
  5ea8d8:	ee071a90 	fmsr	s15, r1
  5ea8dc:	eef87ae7 	fsitos	s15, s15
  5ea8e0:	eeb07a67 	fcpys	s14, s15
  5ea8e4:	ee187a09 	fmscs	s14, s16, s18
  5ea8e8:	e5d02007 	ldrb	r2, [r0, #7]
  5ea8ec:	e5d03006 	ldrb	r3, [r0, #6]
  5ea8f0:	e1833402 	orr	r3, r3, r2, lsl #8
  5ea8f4:	e6bf3073 	sxth	r3, r3
  5ea8f8:	ee063a10 	fmsr	s12, r3
  5ea8fc:	eef86ac6 	fsitos	s13, s12
  5ea900:	e0832fa3 	add	r2, r3, r3, lsr #31
  5ea904:	e1a020c2 	asr	r2, r2, #1
  5ea908:	e2822001 	add	r2, r2, #1	; 0x1
  5ea90c:	ee367ac7 	fsubs	s14, s13, s14
  5ea910:	eebd7ac7 	ftosizs	s14, s14
  5ea914:	ee171a10 	fmrs	r1, s14
  5ea918:	e1510002 	cmp	r1, r2
  5ea91c:	da000006 	ble	5ea93c <_ZN7ASpriteC1EPKc+0x888>
  5ea920:	ee7a7a27 	fadds	s15, s20, s15
  5ea924:	eefd7ae7 	ftosizs	s15, s15
  5ea928:	ee173a90 	fmrs	r3, s15
  5ea92c:	e6ff3073 	uxth	r3, r3
  5ea930:	e5c63002 	strb	r3, [r6, #2]
  5ea934:	e1a03423 	lsr	r3, r3, #8
  5ea938:	e5c63003 	strb	r3, [r6, #3]
  5ea93c:	e5d61005 	ldrb	r1, [r6, #5]
  5ea940:	e5d63004 	ldrb	r3, [r6, #4]
  5ea944:	e5d02009 	ldrb	r2, [r0, #9]
  5ea948:	e1831401 	orr	r1, r3, r1, lsl #8
  5ea94c:	e5d03008 	ldrb	r3, [r0, #8]
  5ea950:	e6bf1071 	sxth	r1, r1
  5ea954:	ee071a90 	fmsr	s15, r1
  5ea958:	eef87ae7 	fsitos	s15, s15
  5ea95c:	e1833402 	orr	r3, r3, r2, lsl #8
  5ea960:	e6bf3073 	sxth	r3, r3
  5ea964:	ee063a10 	fmsr	s12, r3
  5ea968:	e0832fa3 	add	r2, r3, r3, lsr #31
  5ea96c:	e1a020c2 	asr	r2, r2, #1
  5ea970:	eeb07a67 	fcpys	s14, s15
  5ea974:	e2822001 	add	r2, r2, #1	; 0x1
  5ea978:	ee187a89 	fmscs	s14, s17, s18
  5ea97c:	eef86ac6 	fsitos	s13, s12
  5ea980:	ee367ac7 	fsubs	s14, s13, s14
  5ea984:	eebd7ac7 	ftosizs	s14, s14
  5ea988:	ee170a10 	fmrs	r0, s14
  5ea98c:	e1500002 	cmp	r0, r2
  5ea990:	ce797aa7 	faddsgt	s15, s19, s15
  5ea994:	cefd7ae7 	ftosizsgt	s15, s15
  5ea998:	ce173a90 	fmrsgt	r3, s15
  5ea99c:	c6ff3073 	uxthgt	r3, r3
  5ea9a0:	c5c63004 	strbgt	r3, [r6, #4]
  5ea9a4:	c1a03423 	lsrgt	r3, r3, #8
  5ea9a8:	c5c63005 	strbgt	r3, [r6, #5]
  5ea9ac:	e5953004 	ldr	r3, [r5, #4]
  5ea9b0:	eaffffb3 	b	5ea884 <_ZN7ASpriteC1EPKc+0x7d0>
  5ea9b4:	e59a1004 	ldr	r1, [sl, #4]
  5ea9b8:	e3510001 	cmp	r1, #1	; 0x1
  5ea9bc:	1afffea6 	bne	5ea45c <_ZN7ASpriteC1EPKc+0x3a8>
  5ea9c0:	e59a0050 	ldr	r0, [sl, #80]
  5ea9c4:	e3500000 	cmp	r0, #0	; 0x0
  5ea9c8:	e58d0018 	str	r0, [sp, #24]
  5ea9cc:	0a000001 	beq	5ea9d8 <_ZN7ASpriteC1EPKc+0x924>
  5ea9d0:	e2800004 	add	r0, r0, #4	; 0x4
  5ea9d4:	ebf67099 	bl	386c40 <__aeabi_uwrite8+0x610>
  5ea9d8:	e1a0000a 	mov	r0, sl
  5ea9dc:	eb05d3d7 	bl	75f940 <_ZNK6glitch5video8ITexture24removeFromTextureManagerEv>
  5ea9e0:	e28d0018 	add	r0, sp, #24	; 0x18
  5ea9e4:	ebf827f0 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  5ea9e8:	eafffe9b 	b	5ea45c <_ZN7ASpriteC1EPKc+0x3a8>
  5ea9ec:	e59a1004 	ldr	r1, [sl, #4]
  5ea9f0:	e3510001 	cmp	r1, #1	; 0x1
  5ea9f4:	1afffea4 	bne	5ea48c <_ZN7ASpriteC1EPKc+0x3d8>
  5ea9f8:	e59a0050 	ldr	r0, [sl, #80]
  5ea9fc:	e3500000 	cmp	r0, #0	; 0x0
  5eaa00:	e58d0018 	str	r0, [sp, #24]
  5eaa04:	0a000001 	beq	5eaa10 <_ZN7ASpriteC1EPKc+0x95c>
  5eaa08:	e2800004 	add	r0, r0, #4	; 0x4
  5eaa0c:	ebf6708b 	bl	386c40 <__aeabi_uwrite8+0x610>
  5eaa10:	e1a0000a 	mov	r0, sl
  5eaa14:	eb05d3c9 	bl	75f940 <_ZNK6glitch5video8ITexture24removeFromTextureManagerEv>
  5eaa18:	e28d0018 	add	r0, sp, #24	; 0x18
  5eaa1c:	ebf827e2 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  5eaa20:	eafffe99 	b	5ea48c <_ZN7ASpriteC1EPKc+0x3d8>
  5eaa24:	e1a0000a 	mov	r0, sl
  5eaa28:	e59a3000 	ldr	r3, [sl]
  5eaa2c:	e1a0e00f 	mov	lr, pc
  5eaa30:	e593f008 	ldr	pc, [r3, #8]
  5eaa34:	e59a3000 	ldr	r3, [sl]
  5eaa38:	e1a0000a 	mov	r0, sl
  5eaa3c:	e1a0e00f 	mov	lr, pc
  5eaa40:	e593f004 	ldr	pc, [r3, #4]
  5eaa44:	e1a01006 	mov	r1, r6
  5eaa48:	e1a00005 	mov	r0, r5
  5eaa4c:	eb0001d3 	bl	5eb1a0 <_ZN7ASprite7_setPtrEPh>
  5eaa50:	e5953010 	ldr	r3, [r5, #16]
  5eaa54:	e3530000 	cmp	r3, #0	; 0x0
  5eaa58:	1afffe05 	bne	5ea274 <_ZN7ASpriteC1EPKc+0x1c0>
  5eaa5c:	eafffe19 	b	5ea2c8 <_ZN7ASpriteC1EPKc+0x214>
  5eaa60:	e5961004 	ldr	r1, [r6, #4]
  5eaa64:	e3510001 	cmp	r1, #1	; 0x1
  5eaa68:	1afffe16 	bne	5ea2c8 <_ZN7ASpriteC1EPKc+0x214>
  5eaa6c:	e5960050 	ldr	r0, [r6, #80]
  5eaa70:	e3500000 	cmp	r0, #0	; 0x0
  5eaa74:	e58d0018 	str	r0, [sp, #24]
  5eaa78:	0a000001 	beq	5eaa84 <_ZN7ASpriteC1EPKc+0x9d0>
  5eaa7c:	e2800004 	add	r0, r0, #4	; 0x4
  5eaa80:	ebf6706e 	bl	386c40 <__aeabi_uwrite8+0x610>
  5eaa84:	e1a00006 	mov	r0, r6
  5eaa88:	eb05d3ac 	bl	75f940 <_ZNK6glitch5video8ITexture24removeFromTextureManagerEv>
  5eaa8c:	e28d0018 	add	r0, sp, #24	; 0x18
  5eaa90:	ebf827c5 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  5eaa94:	eafffe0b 	b	5ea2c8 <_ZN7ASpriteC1EPKc+0x214>
  5eaa98:	e1a0000a 	mov	r0, sl
  5eaa9c:	e59a3000 	ldr	r3, [sl]
  5eaaa0:	e1a0e00f 	mov	lr, pc
  5eaaa4:	e593f008 	ldr	pc, [r3, #8]
  5eaaa8:	e1a0000a 	mov	r0, sl
  5eaaac:	e59a3000 	ldr	r3, [sl]
  5eaab0:	e1a0e00f 	mov	lr, pc
  5eaab4:	e593f004 	ldr	pc, [r3, #4]
  5eaab8:	eaffff46 	b	5ea7d8 <_ZN7ASpriteC1EPKc+0x724>
  5eaabc:	e51f0264 	ldr	r0, [pc, #-612]	; 5ea860 <_ZN7ASpriteC1EPKc+0x7ac>
  5eaac0:	e3a010a6 	mov	r1, #166	; 0xa6
  5eaac4:	e51f2268 	ldr	r2, [pc, #-616]	; 5ea864 <_ZN7ASpriteC1EPKc+0x7b0>
  5eaac8:	e51f3268 	ldr	r3, [pc, #-616]	; 5ea868 <_ZN7ASpriteC1EPKc+0x7b4>
  5eaacc:	e08f0000 	add	r0, pc, r0
  5eaad0:	e08f2002 	add	r2, pc, r2
  5eaad4:	e08f3003 	add	r3, pc, r3
  5eaad8:	ebf61a28 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5eaadc:	e59db038 	ldr	fp, [sp, #56]
  5eaae0:	eafffdca 	b	5ea210 <_ZN7ASpriteC1EPKc+0x15c>
  5eaae4:	e51f0280 	ldr	r0, [pc, #-640]	; 5ea86c <_ZN7ASpriteC1EPKc+0x7b8>
  5eaae8:	e3a010a6 	mov	r1, #166	; 0xa6
  5eaaec:	e51f2284 	ldr	r2, [pc, #-644]	; 5ea870 <_ZN7ASpriteC1EPKc+0x7bc>
  5eaaf0:	e51f3284 	ldr	r3, [pc, #-644]	; 5ea874 <_ZN7ASpriteC1EPKc+0x7c0>
  5eaaf4:	e08f0000 	add	r0, pc, r0
  5eaaf8:	e08f2002 	add	r2, pc, r2
  5eaafc:	e08f3003 	add	r3, pc, r3
  5eab00:	ebf61a1e 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5eab04:	e59d3038 	ldr	r3, [sp, #56]
  5eab08:	eafffdaa 	b	5ea1b8 <_ZN7ASpriteC1EPKc+0x104>
  5eab0c:	e59d1010 	ldr	r1, [sp, #16]
  5eab10:	e3a00070 	mov	r0, #112	; 0x70
  5eab14:	e59de00c 	ldr	lr, [sp, #12]
  5eab18:	e307aabc 	movw	sl, #31420	; 0x7abc
  5eab1c:	e340a001 	movt	sl, #1	; 0x1
  5eab20:	e3a0c067 	mov	ip, #103	; 0x67
  5eab24:	e5410054 	strb	r0, [r1, #-84]
  5eab28:	e3a0206e 	mov	r2, #110	; 0x6e
  5eab2c:	e59d0008 	ldr	r0, [sp, #8]
  5eab30:	e28db02c 	add	fp, sp, #44	; 0x2c
  5eab34:	e59d1004 	ldr	r1, [sp, #4]
  5eab38:	e54e2054 	strb	r2, [lr, #-84]
  5eab3c:	e285e010 	add	lr, r5, #16	; 0x10
  5eab40:	e540c054 	strb	ip, [r0, #-84]
  5eab44:	e1a02006 	mov	r2, r6
  5eab48:	e5413054 	strb	r3, [r1, #-84]
  5eab4c:	e1a0000b 	mov	r0, fp
  5eab50:	e798100a 	ldr	r1, [r8, sl]
  5eab54:	e58de014 	str	lr, [sp, #20]
  5eab58:	e5911008 	ldr	r1, [r1, #8]
  5eab5c:	e59110c8 	ldr	r1, [r1, #200]
  5eab60:	e58dc000 	str	ip, [sp]
  5eab64:	eb05b5d6 	bl	7582c4 <_ZN6glitch5video15CTextureManager10getTextureEPKcS3_>
  5eab68:	e1a0100b 	mov	r1, fp
  5eab6c:	e59d0014 	ldr	r0, [sp, #20]
  5eab70:	ebfa8611 	bl	48c3bc <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEEaSERKS4_>
  5eab74:	e1a0000b 	mov	r0, fp
  5eab78:	ebf8278b 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  5eab7c:	e5953010 	ldr	r3, [r5, #16]
  5eab80:	e59dc000 	ldr	ip, [sp]
  5eab84:	e3530000 	cmp	r3, #0	; 0x0
  5eab88:	1afffe42 	bne	5ea498 <_ZN7ASpriteC1EPKc+0x3e4>
  5eab8c:	e59d0010 	ldr	r0, [sp, #16]
  5eab90:	e3a02074 	mov	r2, #116	; 0x74
  5eab94:	e59de008 	ldr	lr, [sp, #8]
  5eab98:	e28db028 	add	fp, sp, #40	; 0x28
  5eab9c:	e59d100c 	ldr	r1, [sp, #12]
  5eaba0:	e5402054 	strb	r2, [r0, #-84]
  5eaba4:	e3a02061 	mov	r2, #97	; 0x61
  5eaba8:	e59d0004 	ldr	r0, [sp, #4]
  5eabac:	e541c054 	strb	ip, [r1, #-84]
  5eabb0:	e54e2054 	strb	r2, [lr, #-84]
  5eabb4:	e1a02006 	mov	r2, r6
  5eabb8:	e5403054 	strb	r3, [r0, #-84]
  5eabbc:	e1a0000b 	mov	r0, fp
  5eabc0:	e798100a 	ldr	r1, [r8, sl]
  5eabc4:	e5911008 	ldr	r1, [r1, #8]
  5eabc8:	e59110c8 	ldr	r1, [r1, #200]
  5eabcc:	eb05b5bc 	bl	7582c4 <_ZN6glitch5video15CTextureManager10getTextureEPKcS3_>
  5eabd0:	e1a0100b 	mov	r1, fp
  5eabd4:	e59d0014 	ldr	r0, [sp, #20]
  5eabd8:	ebfa85f7 	bl	48c3bc <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEEaSERKS4_>
  5eabdc:	e1a0000b 	mov	r0, fp
  5eabe0:	ebf82771 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  5eabe4:	e5953010 	ldr	r3, [r5, #16]
  5eabe8:	e3530000 	cmp	r3, #0	; 0x0
  5eabec:	1afffe29 	bne	5ea498 <_ZN7ASpriteC1EPKc+0x3e4>
  5eabf0:	e59d2010 	ldr	r2, [sp, #16]
  5eabf4:	e3a01070 	mov	r1, #112	; 0x70
  5eabf8:	e59de00c 	ldr	lr, [sp, #12]
  5eabfc:	e28db024 	add	fp, sp, #36	; 0x24
  5eac00:	e59d0008 	ldr	r0, [sp, #8]
  5eac04:	e5421054 	strb	r1, [r2, #-84]
  5eac08:	e3a02073 	mov	r2, #115	; 0x73
  5eac0c:	e59d1004 	ldr	r1, [sp, #4]
  5eac10:	e54e2054 	strb	r2, [lr, #-84]
  5eac14:	e3a02064 	mov	r2, #100	; 0x64
  5eac18:	e5402054 	strb	r2, [r0, #-84]
  5eac1c:	e1a02006 	mov	r2, r6
  5eac20:	e5413054 	strb	r3, [r1, #-84]
  5eac24:	e1a0000b 	mov	r0, fp
  5eac28:	e798100a 	ldr	r1, [r8, sl]
  5eac2c:	e5911008 	ldr	r1, [r1, #8]
  5eac30:	e59110c8 	ldr	r1, [r1, #200]
  5eac34:	eb05b5a2 	bl	7582c4 <_ZN6glitch5video15CTextureManager10getTextureEPKcS3_>
  5eac38:	e1a0100b 	mov	r1, fp
  5eac3c:	e59d0014 	ldr	r0, [sp, #20]
  5eac40:	ebfa85dd 	bl	48c3bc <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEEaSERKS4_>
  5eac44:	e1a0000b 	mov	r0, fp
  5eac48:	ebf82757 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  5eac4c:	e5953010 	ldr	r3, [r5, #16]
  5eac50:	e3530000 	cmp	r3, #0	; 0x0
  5eac54:	0afffe29 	beq	5ea500 <_ZN7ASpriteC1EPKc+0x44c>
  5eac58:	eafffe0e 	b	5ea498 <_ZN7ASpriteC1EPKc+0x3e4>
  5eac5c:	e5953010 	ldr	r3, [r5, #16]
  5eac60:	e3530000 	cmp	r3, #0	; 0x0
  5eac64:	0a00000d 	beq	5eaca0 <_ZN7ASpriteC1EPKc+0xbec>
  5eac68:	e5d6c001 	ldrb	ip, [r6, #1]
  5eac6c:	ed937a06 	flds	s14, [r3, #24]
  5eac70:	e5d61000 	ldrb	r1, [r6]
  5eac74:	eeb87ac7 	fsitos	s14, s14
  5eac78:	e5d60002 	ldrb	r0, [r6, #2]
  5eac7c:	e5d62003 	ldrb	r2, [r6, #3]
  5eac80:	e181140c 	orr	r1, r1, ip, lsl #8
  5eac84:	e1813800 	orr	r3, r1, r0, lsl #16
  5eac88:	e1832c02 	orr	r2, r3, r2, lsl #24
  5eac8c:	ee072a90 	fmsr	s15, r2
  5eac90:	eef87a67 	fuitos	s15, s15
  5eac94:	eec77a27 	fdivs	s15, s14, s15
  5eac98:	edc57a02 	fsts	s15, [r5, #8]
  5eac9c:	eafffe0c 	b	5ea4d4 <_ZN7ASpriteC1EPKc+0x420>
  5eaca0:	e51f0430 	ldr	r0, [pc, #-1072]	; 5ea878 <_ZN7ASpriteC1EPKc+0x7c4>
  5eaca4:	e3a010a6 	mov	r1, #166	; 0xa6
  5eaca8:	e51f2434 	ldr	r2, [pc, #-1076]	; 5ea87c <_ZN7ASpriteC1EPKc+0x7c8>
  5eacac:	e51f3434 	ldr	r3, [pc, #-1076]	; 5ea880 <_ZN7ASpriteC1EPKc+0x7cc>
  5eacb0:	e08f0000 	add	r0, pc, r0
  5eacb4:	e08f2002 	add	r2, pc, r2
  5eacb8:	e08f3003 	add	r3, pc, r3
  5eacbc:	ebf619af 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5eacc0:	e5953010 	ldr	r3, [r5, #16]
  5eacc4:	eaffffe7 	b	5eac68 <_ZN7ASpriteC1EPKc+0xbb4>
  5eacc8:	ebf61757 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
