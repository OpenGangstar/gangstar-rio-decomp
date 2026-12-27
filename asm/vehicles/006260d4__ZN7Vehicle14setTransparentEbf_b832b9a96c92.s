/* _ZN7Vehicle14setTransparentEbf
 * Vehicle::setTransparent(bool, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6642
 * Address: 0x006260d4  Size: 0xb04
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 6642
 * Status: analysis listing
 */

006260d4 <_ZN7Vehicle14setTransparentEbf>:
  6260d4:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  6260d8:	e3510000 	cmp	r1, #0	; 0x0
  6260dc:	e24dd02c 	sub	sp, sp, #44	; 0x2c
  6260e0:	e1a08000 	mov	r8, r0
  6260e4:	e58d1000 	str	r1, [sp]
  6260e8:	0a0001a2 	beq	626778 <_ZN7Vehicle14setTransparentEbf+0x6a4>
  6260ec:	eeb77a00 	fconsts	s14, #112
  6260f0:	ee072a90 	fmsr	s15, r2
  6260f4:	eef47ac7 	fcmpes	s15, s14
  6260f8:	eef1fa10 	fmstat
  6260fc:	cef07a47 	fcpysgt	s15, s14
  626100:	da0001a7 	ble	6267a4 <_ZN7Vehicle14setTransparentEbf+0x6d0>
  626104:	e59f39bc 	ldr	r3, [pc, #2492]	; 626ac8 <_ZN7Vehicle14setTransparentEbf+0x9f4>
  626108:	edcd7a07 	fsts	s15, [sp, #28]
  62610c:	e59f99b8 	ldr	r9, [pc, #2488]	; 626acc <_ZN7Vehicle14setTransparentEbf+0x9f8>
  626110:	e08f3003 	add	r3, pc, r3
  626114:	e58d3018 	str	r3, [sp, #24]
  626118:	e08f9009 	add	r9, pc, r9
  62611c:	e59f39ac 	ldr	r3, [pc, #2476]	; 626ad0 <_ZN7Vehicle14setTransparentEbf+0x9fc>
  626120:	e08f3003 	add	r3, pc, r3
  626124:	e58d3014 	str	r3, [sp, #20]
  626128:	e5985364 	ldr	r5, [r8, #868]
  62612c:	e5d836c2 	ldrb	r3, [r8, #1730]
  626130:	e3550000 	cmp	r5, #0	; 0x0
  626134:	e59d2000 	ldr	r2, [sp]
  626138:	e5984024 	ldr	r4, [r8, #36]
  62613c:	15955024 	ldrne	r5, [r5, #36]
  626140:	e1530002 	cmp	r3, r2
  626144:	0a0000c5 	beq	626460 <_ZN7Vehicle14setTransparentEbf+0x38c>
  626148:	e59f3984 	ldr	r3, [pc, #2436]	; 626ad4 <_ZN7Vehicle14setTransparentEbf+0xa00>
  62614c:	e3a06000 	mov	r6, #0	; 0x0
  626150:	e59fa980 	ldr	sl, [pc, #2432]	; 626ad8 <_ZN7Vehicle14setTransparentEbf+0xa04>
  626154:	e1a07005 	mov	r7, r5
  626158:	e08f3003 	add	r3, pc, r3
  62615c:	e58d3008 	str	r3, [sp, #8]
  626160:	e59f3974 	ldr	r3, [pc, #2420]	; 626adc <_ZN7Vehicle14setTransparentEbf+0xa08>
  626164:	e08fa00a 	add	sl, pc, sl
  626168:	e08f3003 	add	r3, pc, r3
  62616c:	e58d300c 	str	r3, [sp, #12]
  626170:	e59f3968 	ldr	r3, [pc, #2408]	; 626ae0 <_ZN7Vehicle14setTransparentEbf+0xa0c>
  626174:	e08f3003 	add	r3, pc, r3
  626178:	e58d3010 	str	r3, [sp, #16]
  62617c:	e59f3960 	ldr	r3, [pc, #2400]	; 626ae4 <_ZN7Vehicle14setTransparentEbf+0xa10>
  626180:	e58d3004 	str	r3, [sp, #4]
  626184:	e5943124 	ldr	r3, [r4, #292]
  626188:	e3530000 	cmp	r3, #0	; 0x0
  62618c:	0a000023 	beq	626220 <_ZN7Vehicle14setTransparentEbf+0x14c>
  626190:	e5933010 	ldr	r3, [r3, #16]
  626194:	e5933020 	ldr	r3, [r3, #32]
  626198:	e5933064 	ldr	r3, [r3, #100]
  62619c:	e1560003 	cmp	r6, r3
  6261a0:	aa000029 	bge	62624c <_ZN7Vehicle14setTransparentEbf+0x178>
  6261a4:	e5943000 	ldr	r3, [r4]
  6261a8:	e28d0020 	add	r0, sp, #32	; 0x20
  6261ac:	e1a01004 	mov	r1, r4
  6261b0:	e1a02006 	mov	r2, r6
  6261b4:	e1a0e00f 	mov	lr, pc
  6261b8:	e593f08c 	ldr	pc, [r3, #140]
  6261bc:	e59d5020 	ldr	r5, [sp, #32]
  6261c0:	e3550000 	cmp	r5, #0	; 0x0
  6261c4:	0a000011 	beq	626210 <_ZN7Vehicle14setTransparentEbf+0x13c>
  6261c8:	e595b01c 	ldr	fp, [r5, #28]
  6261cc:	e1a0100a 	mov	r1, sl
  6261d0:	e35b0000 	cmp	fp, #0	; 0x0
  6261d4:	01a0000b 	moveq	r0, fp
  6261d8:	128b0004 	addne	r0, fp, #4	; 0x4
  6261dc:	ebf52a15 	bl	370a38 <_ZN3glf11GlobalsBaseD1Ev-0xb10>
  6261e0:	e3500000 	cmp	r0, #0	; 0x0
  6261e4:	1a000138 	bne	6266cc <_ZN7Vehicle14setTransparentEbf+0x5f8>
  6261e8:	e3550000 	cmp	r5, #0	; 0x0
  6261ec:	0a000007 	beq	626210 <_ZN7Vehicle14setTransparentEbf+0x13c>
  6261f0:	e5953000 	ldr	r3, [r5]
  6261f4:	e3530002 	cmp	r3, #2	; 0x2
  6261f8:	0a00015b 	beq	62676c <_ZN7Vehicle14setTransparentEbf+0x698>
  6261fc:	e1a00005 	mov	r0, r5
  626200:	e3a01001 	mov	r1, #1	; 0x1
  626204:	ebf5829b 	bl	386c78 <__aeabi_uwrite8+0x648>
  626208:	e3500000 	cmp	r0, #0	; 0x0
  62620c:	0a000128 	beq	6266b4 <_ZN7Vehicle14setTransparentEbf+0x5e0>
  626210:	e2866001 	add	r6, r6, #1	; 0x1
  626214:	e5943124 	ldr	r3, [r4, #292]
  626218:	e3530000 	cmp	r3, #0	; 0x0
  62621c:	1affffdb 	bne	626190 <_ZN7Vehicle14setTransparentEbf+0xbc>
  626220:	e59d3010 	ldr	r3, [sp, #16]
  626224:	e3a010a6 	mov	r1, #166	; 0xa6
  626228:	e59d0008 	ldr	r0, [sp, #8]
  62622c:	e59d200c 	ldr	r2, [sp, #12]
  626230:	ebf52c52 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  626234:	e5943124 	ldr	r3, [r4, #292]
  626238:	e5933010 	ldr	r3, [r3, #16]
  62623c:	e5933020 	ldr	r3, [r3, #32]
  626240:	e5933064 	ldr	r3, [r3, #100]
  626244:	e1560003 	cmp	r6, r3
  626248:	baffffd5 	blt	6261a4 <_ZN7Vehicle14setTransparentEbf+0xd0>
  62624c:	e5983568 	ldr	r3, [r8, #1384]
  626250:	e1a05007 	mov	r5, r7
  626254:	e3530000 	cmp	r3, #0	; 0x0
  626258:	0a000026 	beq	6262f8 <_ZN7Vehicle14setTransparentEbf+0x224>
  62625c:	e1a01003 	mov	r1, r3
  626260:	e28d0020 	add	r0, sp, #32	; 0x20
  626264:	e5933000 	ldr	r3, [r3]
  626268:	e3a02000 	mov	r2, #0	; 0x0
  62626c:	e1a0e00f 	mov	lr, pc
  626270:	e593f08c 	ldr	pc, [r3, #140]
  626274:	e59d6020 	ldr	r6, [sp, #32]
  626278:	e3560000 	cmp	r6, #0	; 0x0
  62627c:	0a00001d 	beq	6262f8 <_ZN7Vehicle14setTransparentEbf+0x224>
  626280:	e5960004 	ldr	r0, [r6, #4]
  626284:	e3500000 	cmp	r0, #0	; 0x0
  626288:	0a0001ef 	beq	626a4c <_ZN7Vehicle14setTransparentEbf+0x978>
  62628c:	e59d1014 	ldr	r1, [sp, #20]
  626290:	eb049f8d 	bl	74e0cc <_ZNK6glitch5video17CMaterialRenderer14getTechniqueIDEPKc>
  626294:	e35000ff 	cmp	r0, #255	; 0xff
  626298:	e1a06000 	mov	r6, r0
  62629c:	0a00000a 	beq	6262cc <_ZN7Vehicle14setTransparentEbf+0x1f8>
  6262a0:	e59f3840 	ldr	r3, [pc, #2112]	; 626ae8 <_ZN7Vehicle14setTransparentEbf+0xa14>
  6262a4:	e79f3003 	ldr	r3, [pc, r3]
  6262a8:	e5933000 	ldr	r3, [r3]
  6262ac:	e5d33109 	ldrb	r3, [r3, #265]
  6262b0:	e3530000 	cmp	r3, #0	; 0x0
  6262b4:	e59d3020 	ldr	r3, [sp, #32]
  6262b8:	02806006 	addeq	r6, r0, #6	; 0x6
  6262bc:	06ef6076 	uxtbeq	r6, r6
  6262c0:	e3530000 	cmp	r3, #0	; 0x0
  6262c4:	0a0001cb 	beq	6269f8 <_ZN7Vehicle14setTransparentEbf+0x924>
  6262c8:	e5c36008 	strb	r6, [r3, #8]
  6262cc:	e59d6020 	ldr	r6, [sp, #32]
  6262d0:	e3560000 	cmp	r6, #0	; 0x0
  6262d4:	0a000007 	beq	6262f8 <_ZN7Vehicle14setTransparentEbf+0x224>
  6262d8:	e5963000 	ldr	r3, [r6]
  6262dc:	e3530002 	cmp	r3, #2	; 0x2
  6262e0:	0a000190 	beq	626928 <_ZN7Vehicle14setTransparentEbf+0x854>
  6262e4:	e1a00006 	mov	r0, r6
  6262e8:	e3a01001 	mov	r1, #1	; 0x1
  6262ec:	ebf58261 	bl	386c78 <__aeabi_uwrite8+0x648>
  6262f0:	e3500000 	cmp	r0, #0	; 0x0
  6262f4:	0a000160 	beq	62687c <_ZN7Vehicle14setTransparentEbf+0x7a8>
  6262f8:	e5983154 	ldr	r3, [r8, #340]
  6262fc:	e3530000 	cmp	r3, #0	; 0x0
  626300:	0a00002d 	beq	6263bc <_ZN7Vehicle14setTransparentEbf+0x2e8>
  626304:	e59330dc 	ldr	r3, [r3, #220]
  626308:	e28d0020 	add	r0, sp, #32	; 0x20
  62630c:	e3a02000 	mov	r2, #0	; 0x0
  626310:	e3530000 	cmp	r3, #0	; 0x0
  626314:	12433004 	subne	r3, r3, #4	; 0x4
  626318:	e1a01003 	mov	r1, r3
  62631c:	e5933000 	ldr	r3, [r3]
  626320:	e1a0e00f 	mov	lr, pc
  626324:	e593f08c 	ldr	pc, [r3, #140]
  626328:	e59d6020 	ldr	r6, [sp, #32]
  62632c:	e3560000 	cmp	r6, #0	; 0x0
  626330:	0a000021 	beq	6263bc <_ZN7Vehicle14setTransparentEbf+0x2e8>
  626334:	e5960004 	ldr	r0, [r6, #4]
  626338:	e3500000 	cmp	r0, #0	; 0x0
  62633c:	0a00018f 	beq	626980 <_ZN7Vehicle14setTransparentEbf+0x8ac>
  626340:	e59d1018 	ldr	r1, [sp, #24]
  626344:	eb049f60 	bl	74e0cc <_ZNK6glitch5video17CMaterialRenderer14getTechniqueIDEPKc>
  626348:	e35000ff 	cmp	r0, #255	; 0xff
  62634c:	e1a06000 	mov	r6, r0
  626350:	0a00000a 	beq	626380 <_ZN7Vehicle14setTransparentEbf+0x2ac>
  626354:	e59f3790 	ldr	r3, [pc, #1936]	; 626aec <_ZN7Vehicle14setTransparentEbf+0xa18>
  626358:	e79f3003 	ldr	r3, [pc, r3]
  62635c:	e5933000 	ldr	r3, [r3]
  626360:	e5d33109 	ldrb	r3, [r3, #265]
  626364:	e3530000 	cmp	r3, #0	; 0x0
  626368:	e59d3020 	ldr	r3, [sp, #32]
  62636c:	02806006 	addeq	r6, r0, #6	; 0x6
  626370:	06ef6076 	uxtbeq	r6, r6
  626374:	e3530000 	cmp	r3, #0	; 0x0
  626378:	0a00018a 	beq	6269a8 <_ZN7Vehicle14setTransparentEbf+0x8d4>
  62637c:	e5c36008 	strb	r6, [r3, #8]
  626380:	e59d6020 	ldr	r6, [sp, #32]
  626384:	e3560000 	cmp	r6, #0	; 0x0
  626388:	0a00000b 	beq	6263bc <_ZN7Vehicle14setTransparentEbf+0x2e8>
  62638c:	e5963000 	ldr	r3, [r6]
  626390:	e3530002 	cmp	r3, #2	; 0x2
  626394:	0a000160 	beq	62691c <_ZN7Vehicle14setTransparentEbf+0x848>
  626398:	e1a00006 	mov	r0, r6
  62639c:	e3a01001 	mov	r1, #1	; 0x1
  6263a0:	ebf58234 	bl	386c78 <__aeabi_uwrite8+0x648>
  6263a4:	e3500000 	cmp	r0, #0	; 0x0
  6263a8:	1a000003 	bne	6263bc <_ZN7Vehicle14setTransparentEbf+0x2e8>
  6263ac:	e1a00006 	mov	r0, r6
  6263b0:	eb049403 	bl	74b3c4 <_ZN6glitch5video9CMaterialD1Ev>
  6263b4:	e1a00006 	mov	r0, r6
  6263b8:	ebf598a9 	bl	38c664 <_ZdlPv>
  6263bc:	e3550000 	cmp	r5, #0	; 0x0
  6263c0:	0a000024 	beq	626458 <_ZN7Vehicle14setTransparentEbf+0x384>
  6263c4:	e59f2724 	ldr	r2, [pc, #1828]	; 626af0 <_ZN7Vehicle14setTransparentEbf+0xa1c>
  6263c8:	e28d7020 	add	r7, sp, #32	; 0x20
  6263cc:	e1a00007 	mov	r0, r7
  6263d0:	e1a01005 	mov	r1, r5
  6263d4:	e08f2002 	add	r2, pc, r2
  6263d8:	e3a03000 	mov	r3, #0	; 0x0
  6263dc:	eb069f5a 	bl	7ce14c <_ZN6glitch7collada14CRootSceneNode11getMaterialEPKcPNS_5video12IVideoDriverE>
  6263e0:	e59d6020 	ldr	r6, [sp, #32]
  6263e4:	e3560000 	cmp	r6, #0	; 0x0
  6263e8:	0a000154 	beq	626940 <_ZN7Vehicle14setTransparentEbf+0x86c>
  6263ec:	e5960004 	ldr	r0, [r6, #4]
  6263f0:	e3500000 	cmp	r0, #0	; 0x0
  6263f4:	0a00018a 	beq	626a24 <_ZN7Vehicle14setTransparentEbf+0x950>
  6263f8:	e59d1014 	ldr	r1, [sp, #20]
  6263fc:	eb049f32 	bl	74e0cc <_ZNK6glitch5video17CMaterialRenderer14getTechniqueIDEPKc>
  626400:	e35000ff 	cmp	r0, #255	; 0xff
  626404:	e1a06000 	mov	r6, r0
  626408:	0a00012b 	beq	6268bc <_ZN7Vehicle14setTransparentEbf+0x7e8>
  62640c:	e59d3020 	ldr	r3, [sp, #32]
  626410:	e3530000 	cmp	r3, #0	; 0x0
  626414:	0a00016d 	beq	6269d0 <_ZN7Vehicle14setTransparentEbf+0x8fc>
  626418:	e5c36008 	strb	r6, [r3, #8]
  62641c:	e59d6020 	ldr	r6, [sp, #32]
  626420:	e3560000 	cmp	r6, #0	; 0x0
  626424:	0a00000b 	beq	626458 <_ZN7Vehicle14setTransparentEbf+0x384>
  626428:	e5963000 	ldr	r3, [r6]
  62642c:	e3530002 	cmp	r3, #2	; 0x2
  626430:	0a00013f 	beq	626934 <_ZN7Vehicle14setTransparentEbf+0x860>
  626434:	e1a00006 	mov	r0, r6
  626438:	e3a01001 	mov	r1, #1	; 0x1
  62643c:	ebf5820d 	bl	386c78 <__aeabi_uwrite8+0x648>
  626440:	e3500000 	cmp	r0, #0	; 0x0
  626444:	1a000003 	bne	626458 <_ZN7Vehicle14setTransparentEbf+0x384>
  626448:	e1a00006 	mov	r0, r6
  62644c:	eb0493dc 	bl	74b3c4 <_ZN6glitch5video9CMaterialD1Ev>
  626450:	e1a00006 	mov	r0, r6
  626454:	ebf59882 	bl	38c664 <_ZdlPv>
  626458:	e59d3000 	ldr	r3, [sp]
  62645c:	e5c836c2 	strb	r3, [r8, #1730]
  626460:	e3540000 	cmp	r4, #0	; 0x0
  626464:	0a000048 	beq	62658c <_ZN7Vehicle14setTransparentEbf+0x4b8>
  626468:	e59f2684 	ldr	r2, [pc, #1668]	; 626af4 <_ZN7Vehicle14setTransparentEbf+0xa20>
  62646c:	e3a06000 	mov	r6, #0	; 0x0
  626470:	e59fa680 	ldr	sl, [pc, #1664]	; 626af8 <_ZN7Vehicle14setTransparentEbf+0xa24>
  626474:	e1a07005 	mov	r7, r5
  626478:	e59f967c 	ldr	r9, [pc, #1660]	; 626afc <_ZN7Vehicle14setTransparentEbf+0xa28>
  62647c:	e58d2000 	str	r2, [sp]
  626480:	e08fa00a 	add	sl, pc, sl
  626484:	e5943124 	ldr	r3, [r4, #292]
  626488:	e08f9009 	add	r9, pc, r9
  62648c:	e59fb66c 	ldr	fp, [pc, #1644]	; 626b00 <_ZN7Vehicle14setTransparentEbf+0xa2c>
  626490:	e59f866c 	ldr	r8, [pc, #1644]	; 626b04 <_ZN7Vehicle14setTransparentEbf+0xa30>
  626494:	e3530000 	cmp	r3, #0	; 0x0
  626498:	e08fb00b 	add	fp, pc, fp
  62649c:	e08f8008 	add	r8, pc, r8
  6264a0:	0a00002d 	beq	62655c <_ZN7Vehicle14setTransparentEbf+0x488>
  6264a4:	e5933010 	ldr	r3, [r3, #16]
  6264a8:	e5933020 	ldr	r3, [r3, #32]
  6264ac:	e5933064 	ldr	r3, [r3, #100]
  6264b0:	e1560003 	cmp	r6, r3
  6264b4:	aa000033 	bge	626588 <_ZN7Vehicle14setTransparentEbf+0x4b4>
  6264b8:	e5943000 	ldr	r3, [r4]
  6264bc:	e28d0020 	add	r0, sp, #32	; 0x20
  6264c0:	e1a01004 	mov	r1, r4
  6264c4:	e1a02006 	mov	r2, r6
  6264c8:	e1a0e00f 	mov	lr, pc
  6264cc:	e593f08c 	ldr	pc, [r3, #140]
  6264d0:	e59d5020 	ldr	r5, [sp, #32]
  6264d4:	e3550000 	cmp	r5, #0	; 0x0
  6264d8:	0a00001b 	beq	62654c <_ZN7Vehicle14setTransparentEbf+0x478>
  6264dc:	e5950004 	ldr	r0, [r5, #4]
  6264e0:	e3500000 	cmp	r0, #0	; 0x0
  6264e4:	0a0000bd 	beq	6267e0 <_ZN7Vehicle14setTransparentEbf+0x70c>
  6264e8:	e1a01008 	mov	r1, r8
  6264ec:	e3a02000 	mov	r2, #0	; 0x0
  6264f0:	eb04a057 	bl	74e654 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDEPKct>
  6264f4:	e30f3fff 	movw	r3, #65535	; 0xffff
  6264f8:	e1500003 	cmp	r0, r3
  6264fc:	e1a05000 	mov	r5, r0
  626500:	0a000006 	beq	626520 <_ZN7Vehicle14setTransparentEbf+0x44c>
  626504:	e59d0020 	ldr	r0, [sp, #32]
  626508:	e3500000 	cmp	r0, #0	; 0x0
  62650c:	0a0000d0 	beq	626854 <_ZN7Vehicle14setTransparentEbf+0x780>
  626510:	e1a01005 	mov	r1, r5
  626514:	e3a02000 	mov	r2, #0	; 0x0
  626518:	e28d301c 	add	r3, sp, #28	; 0x1c
  62651c:	eb0570eb 	bl	7828d0 <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterIfEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSB_>
  626520:	e59d5020 	ldr	r5, [sp, #32]
  626524:	e3550000 	cmp	r5, #0	; 0x0
  626528:	0a000007 	beq	62654c <_ZN7Vehicle14setTransparentEbf+0x478>
  62652c:	e5953000 	ldr	r3, [r5]
  626530:	e3530002 	cmp	r3, #2	; 0x2
  626534:	0a000080 	beq	62673c <_ZN7Vehicle14setTransparentEbf+0x668>
  626538:	e1a00005 	mov	r0, r5
  62653c:	e3a01001 	mov	r1, #1	; 0x1
  626540:	ebf581cc 	bl	386c78 <__aeabi_uwrite8+0x648>
  626544:	e3500000 	cmp	r0, #0	; 0x0
  626548:	0a000075 	beq	626724 <_ZN7Vehicle14setTransparentEbf+0x650>
  62654c:	e2866001 	add	r6, r6, #1	; 0x1
  626550:	e5943124 	ldr	r3, [r4, #292]
  626554:	e3530000 	cmp	r3, #0	; 0x0
  626558:	1affffd1 	bne	6264a4 <_ZN7Vehicle14setTransparentEbf+0x3d0>
  62655c:	e1a0300b 	mov	r3, fp
  626560:	e1a0000a 	mov	r0, sl
  626564:	e3a010a6 	mov	r1, #166	; 0xa6
  626568:	e1a02009 	mov	r2, r9
  62656c:	ebf52b83 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  626570:	e5943124 	ldr	r3, [r4, #292]
  626574:	e5933010 	ldr	r3, [r3, #16]
  626578:	e5933020 	ldr	r3, [r3, #32]
  62657c:	e5933064 	ldr	r3, [r3, #100]
  626580:	e1560003 	cmp	r6, r3
  626584:	baffffcb 	blt	6264b8 <_ZN7Vehicle14setTransparentEbf+0x3e4>
  626588:	e1a05007 	mov	r5, r7
  62658c:	e3550000 	cmp	r5, #0	; 0x0
  626590:	0a000045 	beq	6266ac <_ZN7Vehicle14setTransparentEbf+0x5d8>
  626594:	e5953124 	ldr	r3, [r5, #292]
  626598:	e3a04000 	mov	r4, #0	; 0x0
  62659c:	e59f8564 	ldr	r8, [pc, #1380]	; 626b08 <_ZN7Vehicle14setTransparentEbf+0xa34>
  6265a0:	e59fa564 	ldr	sl, [pc, #1380]	; 626b0c <_ZN7Vehicle14setTransparentEbf+0xa38>
  6265a4:	e3530000 	cmp	r3, #0	; 0x0
  6265a8:	e59f9560 	ldr	r9, [pc, #1376]	; 626b10 <_ZN7Vehicle14setTransparentEbf+0xa3c>
  6265ac:	e08f8008 	add	r8, pc, r8
  6265b0:	e59f755c 	ldr	r7, [pc, #1372]	; 626b14 <_ZN7Vehicle14setTransparentEbf+0xa40>
  6265b4:	e08fa00a 	add	sl, pc, sl
  6265b8:	e08f9009 	add	r9, pc, r9
  6265bc:	e59fb554 	ldr	fp, [pc, #1364]	; 626b18 <_ZN7Vehicle14setTransparentEbf+0xa44>
  6265c0:	e08f7007 	add	r7, pc, r7
  6265c4:	0a00002d 	beq	626680 <_ZN7Vehicle14setTransparentEbf+0x5ac>
  6265c8:	e5933010 	ldr	r3, [r3, #16]
  6265cc:	e5933020 	ldr	r3, [r3, #32]
  6265d0:	e5933064 	ldr	r3, [r3, #100]
  6265d4:	e1540003 	cmp	r4, r3
  6265d8:	aa000033 	bge	6266ac <_ZN7Vehicle14setTransparentEbf+0x5d8>
  6265dc:	e5953000 	ldr	r3, [r5]
  6265e0:	e28d0020 	add	r0, sp, #32	; 0x20
  6265e4:	e1a01005 	mov	r1, r5
  6265e8:	e1a02004 	mov	r2, r4
  6265ec:	e1a0e00f 	mov	lr, pc
  6265f0:	e593f08c 	ldr	pc, [r3, #140]
  6265f4:	e59d6020 	ldr	r6, [sp, #32]
  6265f8:	e3560000 	cmp	r6, #0	; 0x0
  6265fc:	0a00001b 	beq	626670 <_ZN7Vehicle14setTransparentEbf+0x59c>
  626600:	e5960004 	ldr	r0, [r6, #4]
  626604:	e3500000 	cmp	r0, #0	; 0x0
  626608:	0a00006a 	beq	6267b8 <_ZN7Vehicle14setTransparentEbf+0x6e4>
  62660c:	e1a01007 	mov	r1, r7
  626610:	e3a02000 	mov	r2, #0	; 0x0
  626614:	eb04a00e 	bl	74e654 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDEPKct>
  626618:	e30f3fff 	movw	r3, #65535	; 0xffff
  62661c:	e1500003 	cmp	r0, r3
  626620:	e1a06000 	mov	r6, r0
  626624:	0a000006 	beq	626644 <_ZN7Vehicle14setTransparentEbf+0x570>
  626628:	e59d0020 	ldr	r0, [sp, #32]
  62662c:	e3500000 	cmp	r0, #0	; 0x0
  626630:	0a00007e 	beq	626830 <_ZN7Vehicle14setTransparentEbf+0x75c>
  626634:	e1a01006 	mov	r1, r6
  626638:	e3a02000 	mov	r2, #0	; 0x0
  62663c:	e28d301c 	add	r3, sp, #28	; 0x1c
  626640:	eb0570a2 	bl	7828d0 <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterIfEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSB_>
  626644:	e59d6020 	ldr	r6, [sp, #32]
  626648:	e3560000 	cmp	r6, #0	; 0x0
  62664c:	0a000007 	beq	626670 <_ZN7Vehicle14setTransparentEbf+0x59c>
  626650:	e5963000 	ldr	r3, [r6]
  626654:	e3530002 	cmp	r3, #2	; 0x2
  626658:	0a000040 	beq	626760 <_ZN7Vehicle14setTransparentEbf+0x68c>
  62665c:	e1a00006 	mov	r0, r6
  626660:	e3a01001 	mov	r1, #1	; 0x1
  626664:	ebf58183 	bl	386c78 <__aeabi_uwrite8+0x648>
  626668:	e3500000 	cmp	r0, #0	; 0x0
  62666c:	0a000035 	beq	626748 <_ZN7Vehicle14setTransparentEbf+0x674>
  626670:	e2844001 	add	r4, r4, #1	; 0x1
  626674:	e5953124 	ldr	r3, [r5, #292]
  626678:	e3530000 	cmp	r3, #0	; 0x0
  62667c:	1affffd1 	bne	6265c8 <_ZN7Vehicle14setTransparentEbf+0x4f4>
  626680:	e1a03009 	mov	r3, r9
  626684:	e1a00008 	mov	r0, r8
  626688:	e3a010a6 	mov	r1, #166	; 0xa6
  62668c:	e1a0200a 	mov	r2, sl
  626690:	ebf52b3a 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  626694:	e5953124 	ldr	r3, [r5, #292]
  626698:	e5933010 	ldr	r3, [r3, #16]
  62669c:	e5933020 	ldr	r3, [r3, #32]
  6266a0:	e5933064 	ldr	r3, [r3, #100]
  6266a4:	e1540003 	cmp	r4, r3
  6266a8:	baffffcb 	blt	6265dc <_ZN7Vehicle14setTransparentEbf+0x508>
  6266ac:	e28dd02c 	add	sp, sp, #44	; 0x2c
  6266b0:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  6266b4:	e1a00005 	mov	r0, r5
  6266b8:	e2866001 	add	r6, r6, #1	; 0x1
  6266bc:	eb049340 	bl	74b3c4 <_ZN6glitch5video9CMaterialD1Ev>
  6266c0:	e1a00005 	mov	r0, r5
  6266c4:	ebf597e6 	bl	38c664 <_ZdlPv>
  6266c8:	eafffed1 	b	626214 <_ZN7Vehicle14setTransparentEbf+0x140>
  6266cc:	e59d2004 	ldr	r2, [sp, #4]
  6266d0:	e35b0000 	cmp	fp, #0	; 0x0
  6266d4:	01a0000b 	moveq	r0, fp
  6266d8:	128b0004 	addne	r0, fp, #4	; 0x4
  6266dc:	e08f1002 	add	r1, pc, r2
  6266e0:	ebf528d4 	bl	370a38 <_ZN3glf11GlobalsBaseD1Ev-0xb10>
  6266e4:	e3500000 	cmp	r0, #0	; 0x0
  6266e8:	0afffebe 	beq	6261e8 <_ZN7Vehicle14setTransparentEbf+0x114>
  6266ec:	e5950004 	ldr	r0, [r5, #4]
  6266f0:	e3500000 	cmp	r0, #0	; 0x0
  6266f4:	0a000043 	beq	626808 <_ZN7Vehicle14setTransparentEbf+0x734>
  6266f8:	e1a01009 	mov	r1, r9
  6266fc:	eb049e72 	bl	74e0cc <_ZNK6glitch5video17CMaterialRenderer14getTechniqueIDEPKc>
  626700:	e35000ff 	cmp	r0, #255	; 0xff
  626704:	e1a05000 	mov	r5, r0
  626708:	0a000003 	beq	62671c <_ZN7Vehicle14setTransparentEbf+0x648>
  62670c:	e59d3020 	ldr	r3, [sp, #32]
  626710:	e3530000 	cmp	r3, #0	; 0x0
  626714:	0a00005d 	beq	626890 <_ZN7Vehicle14setTransparentEbf+0x7bc>
  626718:	e5c35008 	strb	r5, [r3, #8]
  62671c:	e59d5020 	ldr	r5, [sp, #32]
  626720:	eafffeb0 	b	6261e8 <_ZN7Vehicle14setTransparentEbf+0x114>
  626724:	e1a00005 	mov	r0, r5
  626728:	e2866001 	add	r6, r6, #1	; 0x1
  62672c:	eb049324 	bl	74b3c4 <_ZN6glitch5video9CMaterialD1Ev>
  626730:	e1a00005 	mov	r0, r5
  626734:	ebf597ca 	bl	38c664 <_ZdlPv>
  626738:	eaffff84 	b	626550 <_ZN7Vehicle14setTransparentEbf+0x47c>
  62673c:	e1a00005 	mov	r0, r5
  626740:	eb0499aa 	bl	74cdf0 <_ZNK6glitch5video9CMaterial23removeFromRootSceneNodeEv>
  626744:	eaffff7b 	b	626538 <_ZN7Vehicle14setTransparentEbf+0x464>
  626748:	e1a00006 	mov	r0, r6
  62674c:	e2844001 	add	r4, r4, #1	; 0x1
  626750:	eb04931b 	bl	74b3c4 <_ZN6glitch5video9CMaterialD1Ev>
  626754:	e1a00006 	mov	r0, r6
  626758:	ebf597c1 	bl	38c664 <_ZdlPv>
  62675c:	eaffffc4 	b	626674 <_ZN7Vehicle14setTransparentEbf+0x5a0>
  626760:	e1a00006 	mov	r0, r6
  626764:	eb0499a1 	bl	74cdf0 <_ZNK6glitch5video9CMaterial23removeFromRootSceneNodeEv>
  626768:	eaffffbb 	b	62665c <_ZN7Vehicle14setTransparentEbf+0x588>
  62676c:	e1a00005 	mov	r0, r5
  626770:	eb04999e 	bl	74cdf0 <_ZNK6glitch5video9CMaterial23removeFromRootSceneNodeEv>
  626774:	eafffea0 	b	6261fc <_ZN7Vehicle14setTransparentEbf+0x128>
  626778:	eef77a00 	fconsts	s15, #112
  62677c:	e59f3398 	ldr	r3, [pc, #920]	; 626b1c <_ZN7Vehicle14setTransparentEbf+0xa48>
  626780:	e59f9398 	ldr	r9, [pc, #920]	; 626b20 <_ZN7Vehicle14setTransparentEbf+0xa4c>
  626784:	e08f3003 	add	r3, pc, r3
  626788:	e58d3018 	str	r3, [sp, #24]
  62678c:	e59f3390 	ldr	r3, [pc, #912]	; 626b24 <_ZN7Vehicle14setTransparentEbf+0xa50>
  626790:	e08f9009 	add	r9, pc, r9
  626794:	e08f3003 	add	r3, pc, r3
  626798:	e58d3014 	str	r3, [sp, #20]
  62679c:	edcd7a07 	fsts	s15, [sp, #28]
  6267a0:	eafffe60 	b	626128 <_ZN7Vehicle14setTransparentEbf+0x54>
  6267a4:	eef57a40 	fcmpzs	s15
  6267a8:	ed9f7ac5 	flds	s14, [pc, #788]
  6267ac:	eef1fa10 	fmstat
  6267b0:	4ef07a47 	fcpysmi	s15, s14
  6267b4:	eafffe52 	b	626104 <_ZN7Vehicle14setTransparentEbf+0x30>
  6267b8:	e59f0368 	ldr	r0, [pc, #872]	; 626b28 <_ZN7Vehicle14setTransparentEbf+0xa54>
  6267bc:	e3a010a6 	mov	r1, #166	; 0xa6
  6267c0:	e59f2364 	ldr	r2, [pc, #868]	; 626b2c <_ZN7Vehicle14setTransparentEbf+0xa58>
  6267c4:	e59f3364 	ldr	r3, [pc, #868]	; 626b30 <_ZN7Vehicle14setTransparentEbf+0xa5c>
  6267c8:	e08f0000 	add	r0, pc, r0
  6267cc:	e08f2002 	add	r2, pc, r2
  6267d0:	e08f3003 	add	r3, pc, r3
  6267d4:	ebf52ae9 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  6267d8:	e5960004 	ldr	r0, [r6, #4]
  6267dc:	eaffff8a 	b	62660c <_ZN7Vehicle14setTransparentEbf+0x538>
  6267e0:	e59f034c 	ldr	r0, [pc, #844]	; 626b34 <_ZN7Vehicle14setTransparentEbf+0xa60>
  6267e4:	e3a010a6 	mov	r1, #166	; 0xa6
  6267e8:	e59f2348 	ldr	r2, [pc, #840]	; 626b38 <_ZN7Vehicle14setTransparentEbf+0xa64>
  6267ec:	e59f3348 	ldr	r3, [pc, #840]	; 626b3c <_ZN7Vehicle14setTransparentEbf+0xa68>
  6267f0:	e08f0000 	add	r0, pc, r0
  6267f4:	e08f2002 	add	r2, pc, r2
  6267f8:	e08f3003 	add	r3, pc, r3
  6267fc:	ebf52adf 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  626800:	e5950004 	ldr	r0, [r5, #4]
  626804:	eaffff37 	b	6264e8 <_ZN7Vehicle14setTransparentEbf+0x414>
  626808:	e59f0330 	ldr	r0, [pc, #816]	; 626b40 <_ZN7Vehicle14setTransparentEbf+0xa6c>
  62680c:	e3a010a6 	mov	r1, #166	; 0xa6
  626810:	e59f232c 	ldr	r2, [pc, #812]	; 626b44 <_ZN7Vehicle14setTransparentEbf+0xa70>
  626814:	e59f332c 	ldr	r3, [pc, #812]	; 626b48 <_ZN7Vehicle14setTransparentEbf+0xa74>
  626818:	e08f0000 	add	r0, pc, r0
  62681c:	e08f2002 	add	r2, pc, r2
  626820:	e08f3003 	add	r3, pc, r3
  626824:	ebf52ad5 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  626828:	e5950004 	ldr	r0, [r5, #4]
  62682c:	eaffffb1 	b	6266f8 <_ZN7Vehicle14setTransparentEbf+0x624>
  626830:	e59f2314 	ldr	r2, [pc, #788]	; 626b4c <_ZN7Vehicle14setTransparentEbf+0xa78>
  626834:	e08f000b 	add	r0, pc, fp
  626838:	e59f3310 	ldr	r3, [pc, #784]	; 626b50 <_ZN7Vehicle14setTransparentEbf+0xa7c>
  62683c:	e3a010a6 	mov	r1, #166	; 0xa6
  626840:	e08f2002 	add	r2, pc, r2
  626844:	e08f3003 	add	r3, pc, r3
  626848:	ebf52acc 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  62684c:	e59d0020 	ldr	r0, [sp, #32]
  626850:	eaffff77 	b	626634 <_ZN7Vehicle14setTransparentEbf+0x560>
  626854:	e59d3000 	ldr	r3, [sp]
  626858:	e3a010a6 	mov	r1, #166	; 0xa6
  62685c:	e59f22f0 	ldr	r2, [pc, #752]	; 626b54 <_ZN7Vehicle14setTransparentEbf+0xa80>
  626860:	e08f0003 	add	r0, pc, r3
  626864:	e59f32ec 	ldr	r3, [pc, #748]	; 626b58 <_ZN7Vehicle14setTransparentEbf+0xa84>
  626868:	e08f2002 	add	r2, pc, r2
  62686c:	e08f3003 	add	r3, pc, r3
  626870:	ebf52ac2 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  626874:	e59d0020 	ldr	r0, [sp, #32]
  626878:	eaffff24 	b	626510 <_ZN7Vehicle14setTransparentEbf+0x43c>
  62687c:	e1a00006 	mov	r0, r6
  626880:	eb0492cf 	bl	74b3c4 <_ZN6glitch5video9CMaterialD1Ev>
  626884:	e1a00006 	mov	r0, r6
  626888:	ebf59775 	bl	38c664 <_ZdlPv>
  62688c:	eafffe99 	b	6262f8 <_ZN7Vehicle14setTransparentEbf+0x224>
  626890:	e59f02c4 	ldr	r0, [pc, #708]	; 626b5c <_ZN7Vehicle14setTransparentEbf+0xa88>
  626894:	e3a010a6 	mov	r1, #166	; 0xa6
  626898:	e59f22c0 	ldr	r2, [pc, #704]	; 626b60 <_ZN7Vehicle14setTransparentEbf+0xa8c>
  62689c:	e59f32c0 	ldr	r3, [pc, #704]	; 626b64 <_ZN7Vehicle14setTransparentEbf+0xa90>
  6268a0:	e08f0000 	add	r0, pc, r0
  6268a4:	e08f2002 	add	r2, pc, r2
  6268a8:	e08f3003 	add	r3, pc, r3
  6268ac:	ebf52ab3 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  6268b0:	e59d3020 	ldr	r3, [sp, #32]
  6268b4:	e5c35008 	strb	r5, [r3, #8]
  6268b8:	eaffff97 	b	62671c <_ZN7Vehicle14setTransparentEbf+0x648>
  6268bc:	e59d6020 	ldr	r6, [sp, #32]
  6268c0:	e3560000 	cmp	r6, #0	; 0x0
  6268c4:	0a00006a 	beq	626a74 <_ZN7Vehicle14setTransparentEbf+0x9a0>
  6268c8:	e5960004 	ldr	r0, [r6, #4]
  6268cc:	e3500000 	cmp	r0, #0	; 0x0
  6268d0:	0a000071 	beq	626a9c <_ZN7Vehicle14setTransparentEbf+0x9c8>
  6268d4:	e1a01009 	mov	r1, r9
  6268d8:	eb049dfb 	bl	74e0cc <_ZNK6glitch5video17CMaterialRenderer14getTechniqueIDEPKc>
  6268dc:	e35000ff 	cmp	r0, #255	; 0xff
  6268e0:	e1a06000 	mov	r6, r0
  6268e4:	0afffecc 	beq	62641c <_ZN7Vehicle14setTransparentEbf+0x348>
  6268e8:	e59d3020 	ldr	r3, [sp, #32]
  6268ec:	e3530000 	cmp	r3, #0	; 0x0
  6268f0:	1afffec8 	bne	626418 <_ZN7Vehicle14setTransparentEbf+0x344>
  6268f4:	e59f026c 	ldr	r0, [pc, #620]	; 626b68 <_ZN7Vehicle14setTransparentEbf+0xa94>
  6268f8:	e3a010a6 	mov	r1, #166	; 0xa6
  6268fc:	e59f2268 	ldr	r2, [pc, #616]	; 626b6c <_ZN7Vehicle14setTransparentEbf+0xa98>
  626900:	e59f3268 	ldr	r3, [pc, #616]	; 626b70 <_ZN7Vehicle14setTransparentEbf+0xa9c>
  626904:	e08f0000 	add	r0, pc, r0
  626908:	e08f2002 	add	r2, pc, r2
  62690c:	e08f3003 	add	r3, pc, r3
  626910:	ebf52a9a 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  626914:	e59d3020 	ldr	r3, [sp, #32]
  626918:	eafffebe 	b	626418 <_ZN7Vehicle14setTransparentEbf+0x344>
  62691c:	e1a00006 	mov	r0, r6
  626920:	eb049932 	bl	74cdf0 <_ZNK6glitch5video9CMaterial23removeFromRootSceneNodeEv>
  626924:	eafffe9b 	b	626398 <_ZN7Vehicle14setTransparentEbf+0x2c4>
  626928:	e1a00006 	mov	r0, r6
  62692c:	eb04992f 	bl	74cdf0 <_ZNK6glitch5video9CMaterial23removeFromRootSceneNodeEv>
  626930:	eafffe6b 	b	6262e4 <_ZN7Vehicle14setTransparentEbf+0x210>
  626934:	e1a00006 	mov	r0, r6
  626938:	eb04992c 	bl	74cdf0 <_ZNK6glitch5video9CMaterial23removeFromRootSceneNodeEv>
  62693c:	eafffebc 	b	626434 <_ZN7Vehicle14setTransparentEbf+0x360>
  626940:	e59f222c 	ldr	r2, [pc, #556]	; 626b74 <_ZN7Vehicle14setTransparentEbf+0xaa0>
  626944:	e28da024 	add	sl, sp, #36	; 0x24
  626948:	e1a03006 	mov	r3, r6
  62694c:	e1a0000a 	mov	r0, sl
  626950:	e08f2002 	add	r2, pc, r2
  626954:	e1a01005 	mov	r1, r5
  626958:	eb069dfb 	bl	7ce14c <_ZN6glitch7collada14CRootSceneNode11getMaterialEPKcPNS_5video12IVideoDriverE>
  62695c:	e1a0100a 	mov	r1, sl
  626960:	e1a00007 	mov	r0, r7
  626964:	ebf7388c 	bl	3f4b9c <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEEaSERKS4_>
  626968:	e1a0000a 	mov	r0, sl
  62696c:	ebf7382c 	bl	3f4a24 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  626970:	e59d6020 	ldr	r6, [sp, #32]
  626974:	e3560000 	cmp	r6, #0	; 0x0
  626978:	0afffeb6 	beq	626458 <_ZN7Vehicle14setTransparentEbf+0x384>
  62697c:	eafffe9a 	b	6263ec <_ZN7Vehicle14setTransparentEbf+0x318>
  626980:	e59f01f0 	ldr	r0, [pc, #496]	; 626b78 <_ZN7Vehicle14setTransparentEbf+0xaa4>
  626984:	e3a010a6 	mov	r1, #166	; 0xa6
  626988:	e59f21ec 	ldr	r2, [pc, #492]	; 626b7c <_ZN7Vehicle14setTransparentEbf+0xaa8>
  62698c:	e59f31ec 	ldr	r3, [pc, #492]	; 626b80 <_ZN7Vehicle14setTransparentEbf+0xaac>
  626990:	e08f0000 	add	r0, pc, r0
  626994:	e08f2002 	add	r2, pc, r2
  626998:	e08f3003 	add	r3, pc, r3
  62699c:	ebf52a77 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  6269a0:	e5960004 	ldr	r0, [r6, #4]
  6269a4:	eafffe65 	b	626340 <_ZN7Vehicle14setTransparentEbf+0x26c>
  6269a8:	e59f01d4 	ldr	r0, [pc, #468]	; 626b84 <_ZN7Vehicle14setTransparentEbf+0xab0>
  6269ac:	e3a010a6 	mov	r1, #166	; 0xa6
  6269b0:	e59f21d0 	ldr	r2, [pc, #464]	; 626b88 <_ZN7Vehicle14setTransparentEbf+0xab4>
  6269b4:	e59f31d0 	ldr	r3, [pc, #464]	; 626b8c <_ZN7Vehicle14setTransparentEbf+0xab8>
  6269b8:	e08f0000 	add	r0, pc, r0
  6269bc:	e08f2002 	add	r2, pc, r2
  6269c0:	e08f3003 	add	r3, pc, r3
  6269c4:	ebf52a6d 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  6269c8:	e59d3020 	ldr	r3, [sp, #32]
  6269cc:	eafffe6a 	b	62637c <_ZN7Vehicle14setTransparentEbf+0x2a8>
  6269d0:	e59f01b8 	ldr	r0, [pc, #440]	; 626b90 <_ZN7Vehicle14setTransparentEbf+0xabc>
  6269d4:	e3a010a6 	mov	r1, #166	; 0xa6
  6269d8:	e59f21b4 	ldr	r2, [pc, #436]	; 626b94 <_ZN7Vehicle14setTransparentEbf+0xac0>
  6269dc:	e59f31b4 	ldr	r3, [pc, #436]	; 626b98 <_ZN7Vehicle14setTransparentEbf+0xac4>
  6269e0:	e08f0000 	add	r0, pc, r0
  6269e4:	e08f2002 	add	r2, pc, r2
  6269e8:	e08f3003 	add	r3, pc, r3
  6269ec:	ebf52a63 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  6269f0:	e59d3020 	ldr	r3, [sp, #32]
  6269f4:	eafffe87 	b	626418 <_ZN7Vehicle14setTransparentEbf+0x344>
  6269f8:	e59f019c 	ldr	r0, [pc, #412]	; 626b9c <_ZN7Vehicle14setTransparentEbf+0xac8>
  6269fc:	e3a010a6 	mov	r1, #166	; 0xa6
  626a00:	e59f2198 	ldr	r2, [pc, #408]	; 626ba0 <_ZN7Vehicle14setTransparentEbf+0xacc>
  626a04:	e59f3198 	ldr	r3, [pc, #408]	; 626ba4 <_ZN7Vehicle14setTransparentEbf+0xad0>
  626a08:	e08f0000 	add	r0, pc, r0
  626a0c:	e08f2002 	add	r2, pc, r2
  626a10:	e08f3003 	add	r3, pc, r3
  626a14:	ebf52a59 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  626a18:	e59d3020 	ldr	r3, [sp, #32]
  626a1c:	e5c36008 	strb	r6, [r3, #8]
  626a20:	eafffe29 	b	6262cc <_ZN7Vehicle14setTransparentEbf+0x1f8>
  626a24:	e59f017c 	ldr	r0, [pc, #380]	; 626ba8 <_ZN7Vehicle14setTransparentEbf+0xad4>
  626a28:	e3a010a6 	mov	r1, #166	; 0xa6
  626a2c:	e59f2178 	ldr	r2, [pc, #376]	; 626bac <_ZN7Vehicle14setTransparentEbf+0xad8>
  626a30:	e59f3178 	ldr	r3, [pc, #376]	; 626bb0 <_ZN7Vehicle14setTransparentEbf+0xadc>
  626a34:	e08f0000 	add	r0, pc, r0
  626a38:	e08f2002 	add	r2, pc, r2
  626a3c:	e08f3003 	add	r3, pc, r3
  626a40:	ebf52a4e 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  626a44:	e5960004 	ldr	r0, [r6, #4]
  626a48:	eafffe6a 	b	6263f8 <_ZN7Vehicle14setTransparentEbf+0x324>
  626a4c:	e59f0160 	ldr	r0, [pc, #352]	; 626bb4 <_ZN7Vehicle14setTransparentEbf+0xae0>
  626a50:	e3a010a6 	mov	r1, #166	; 0xa6
  626a54:	e59f215c 	ldr	r2, [pc, #348]	; 626bb8 <_ZN7Vehicle14setTransparentEbf+0xae4>
  626a58:	e59f315c 	ldr	r3, [pc, #348]	; 626bbc <_ZN7Vehicle14setTransparentEbf+0xae8>
  626a5c:	e08f0000 	add	r0, pc, r0
  626a60:	e08f2002 	add	r2, pc, r2
  626a64:	e08f3003 	add	r3, pc, r3
  626a68:	ebf52a44 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  626a6c:	e5960004 	ldr	r0, [r6, #4]
  626a70:	eafffe05 	b	62628c <_ZN7Vehicle14setTransparentEbf+0x1b8>
  626a74:	e59f0144 	ldr	r0, [pc, #324]	; 626bc0 <_ZN7Vehicle14setTransparentEbf+0xaec>
  626a78:	e3a010a6 	mov	r1, #166	; 0xa6
  626a7c:	e59f2140 	ldr	r2, [pc, #320]	; 626bc4 <_ZN7Vehicle14setTransparentEbf+0xaf0>
  626a80:	e59f3140 	ldr	r3, [pc, #320]	; 626bc8 <_ZN7Vehicle14setTransparentEbf+0xaf4>
  626a84:	e08f0000 	add	r0, pc, r0
  626a88:	e08f2002 	add	r2, pc, r2
  626a8c:	e08f3003 	add	r3, pc, r3
  626a90:	ebf52a3a 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  626a94:	e59d6020 	ldr	r6, [sp, #32]
  626a98:	eaffff8a 	b	6268c8 <_ZN7Vehicle14setTransparentEbf+0x7f4>
  626a9c:	e59f0128 	ldr	r0, [pc, #296]	; 626bcc <_ZN7Vehicle14setTransparentEbf+0xaf8>
  626aa0:	e3a010a6 	mov	r1, #166	; 0xa6
  626aa4:	e59f2124 	ldr	r2, [pc, #292]	; 626bd0 <_ZN7Vehicle14setTransparentEbf+0xafc>
  626aa8:	e59f3124 	ldr	r3, [pc, #292]	; 626bd4 <_ZN7Vehicle14setTransparentEbf+0xb00>
  626aac:	e08f0000 	add	r0, pc, r0
  626ab0:	e08f2002 	add	r2, pc, r2
  626ab4:	e08f3003 	add	r3, pc, r3
  626ab8:	ebf52a30 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  626abc:	e5960004 	ldr	r0, [r6, #4]
  626ac0:	eaffff83 	b	6268d4 <_ZN7Vehicle14setTransparentEbf+0x800>
  626ac4:	00000000 	.word	0x00000000
  626ac8:	0072f268 	.word	0x0072f268
  626acc:	00714ba0 	.word	0x00714ba0
  626ad0:	0071d434 	.word	0x0071d434
  626ad4:	00703c3c 	.word	0x00703c3c
  626ad8:	0072f230 	.word	0x0072f230
  626adc:	0072fc6c 	.word	0x0072fc6c
  626ae0:	00703c5c 	.word	0x00703c5c
  626ae4:	0071cd40 	.word	0x0071cd40
  626ae8:	00860bf8 	.word	0x00860bf8
  626aec:	00860b44 	.word	0x00860b44
  626af0:	0072ef1c 	.word	0x0072ef1c
  626af4:	00703534 	.word	0x00703534
  626af8:	00703914 	.word	0x00703914
  626afc:	0072f94c 	.word	0x0072f94c
  626b00:	00703938 	.word	0x00703938
  626b04:	00706570 	.word	0x00706570
  626b08:	007037e8 	.word	0x007037e8
  626b0c:	0072f820 	.word	0x0072f820
  626b10:	00703818 	.word	0x00703818
  626b14:	0070644c 	.word	0x0070644c
  626b18:	00703560 	.word	0x00703560
  626b1c:	0072ec04 	.word	0x0072ec04
  626b20:	00707234 	.word	0x00707234
  626b24:	0071cdcc 	.word	0x0071cdcc
  626b28:	007035cc 	.word	0x007035cc
  626b2c:	0072f558 	.word	0x0072f558
  626b30:	00703600 	.word	0x00703600
  626b34:	007035a4 	.word	0x007035a4
  626b38:	0072f530 	.word	0x0072f530
  626b3c:	007035d8 	.word	0x007035d8
  626b40:	0070357c 	.word	0x0070357c
  626b44:	0072f508 	.word	0x0072f508
  626b48:	007035b0 	.word	0x007035b0
  626b4c:	0072f540 	.word	0x0072f540
  626b50:	0070358c 	.word	0x0070358c
  626b54:	0072f518 	.word	0x0072f518
  626b58:	00703564 	.word	0x00703564
  626b5c:	007034f4 	.word	0x007034f4
  626b60:	0072f4dc 	.word	0x0072f4dc
  626b64:	00703528 	.word	0x00703528
  626b68:	00703490 	.word	0x00703490
  626b6c:	0072f478 	.word	0x0072f478
  626b70:	007034c4 	.word	0x007034c4
  626b74:	0072ea4c 	.word	0x0072ea4c
  626b78:	00703404 	.word	0x00703404
  626b7c:	0072f390 	.word	0x0072f390
  626b80:	00703438 	.word	0x00703438
  626b84:	007033dc 	.word	0x007033dc
  626b88:	0072f3c4 	.word	0x0072f3c4
  626b8c:	00703410 	.word	0x00703410
  626b90:	007033b4 	.word	0x007033b4
  626b94:	0072f39c 	.word	0x0072f39c
  626b98:	007033e8 	.word	0x007033e8
  626b9c:	0070338c 	.word	0x0070338c
  626ba0:	0072f374 	.word	0x0072f374
  626ba4:	007033c0 	.word	0x007033c0
  626ba8:	00703360 	.word	0x00703360
  626bac:	0072f2ec 	.word	0x0072f2ec
  626bb0:	00703394 	.word	0x00703394
  626bb4:	00703338 	.word	0x00703338
  626bb8:	0072f2c4 	.word	0x0072f2c4
  626bbc:	0070336c 	.word	0x0070336c
  626bc0:	00703310 	.word	0x00703310
  626bc4:	0072f2f8 	.word	0x0072f2f8
  626bc8:	00703344 	.word	0x00703344
  626bcc:	007032e8 	.word	0x007032e8
  626bd0:	0072f274 	.word	0x0072f274
  626bd4:	0070331c 	.word	0x0070331c
