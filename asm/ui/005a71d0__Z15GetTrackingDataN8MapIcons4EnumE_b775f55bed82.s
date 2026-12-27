/* _Z15GetTrackingDataN8MapIcons4EnumE
 * GetTrackingData(MapIcons::Enum)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23277
 * Address: 0x005a71d0  Size: 0xab4
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GetTrackingData
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23277
 * Status: analysis listing
 */

005a71d0 <_Z15GetTrackingDataN8MapIcons4EnumE>:
  5a71d0:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5a71d4:	e24dd0e4 	sub	sp, sp, #228	; 0xe4
  5a71d8:	e28d10b4 	add	r1, sp, #180	; 0xb4
  5a71dc:	e59f7a6c 	ldr	r7, [pc, #2668]	; 5a7c50 <_Z15GetTrackingDataN8MapIcons4EnumE+0xa80>
  5a71e0:	e58d0010 	str	r0, [sp, #16]
  5a71e4:	e58d1014 	str	r1, [sp, #20]
  5a71e8:	e08f7007 	add	r7, pc, r7
  5a71ec:	e58d10b4 	str	r1, [sp, #180]
  5a71f0:	e58d10b8 	str	r1, [sp, #184]
  5a71f4:	ebf7a604 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5a71f8:	e59d6010 	ldr	r6, [sp, #16]
  5a71fc:	e59d8014 	ldr	r8, [sp, #20]
  5a7200:	e1a05000 	mov	r5, r0
  5a7204:	e5b540fc 	ldr	r4, [r5, #252]!
  5a7208:	e1540005 	cmp	r4, r5
  5a720c:	0a000005 	beq	5a7228 <_Z15GetTrackingDataN8MapIcons4EnumE+0x58>
  5a7210:	e594300c 	ldr	r3, [r4, #12]
  5a7214:	e1560003 	cmp	r6, r3
  5a7218:	0a0000a2 	beq	5a74a8 <_Z15GetTrackingDataN8MapIcons4EnumE+0x2d8>
  5a721c:	e5944000 	ldr	r4, [r4]
  5a7220:	e1540005 	cmp	r4, r5
  5a7224:	1afffff9 	bne	5a7210 <_Z15GetTrackingDataN8MapIcons4EnumE+0x40>
  5a7228:	e3a01000 	mov	r1, #0	; 0x0
  5a722c:	e3a00060 	mov	r0, #96	; 0x60
  5a7230:	e59d60b4 	ldr	r6, [sp, #180]
  5a7234:	eb0f7e89 	bl	986c60 <_ZnwjN7gameswf7MemHintE>
  5a7238:	e3a01000 	mov	r1, #0	; 0x0
  5a723c:	e58d0030 	str	r0, [sp, #48]
  5a7240:	eb0f5e0e 	bl	97ea80 <_ZN7gameswf7ASArrayC1EPNS_6PlayerE>
  5a7244:	ebf7a675 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  5a7248:	e59d30b4 	ldr	r3, [sp, #180]
  5a724c:	e59d1014 	ldr	r1, [sp, #20]
  5a7250:	e3a02000 	mov	r2, #0	; 0x0
  5a7254:	e58d208c 	str	r2, [sp, #140]
  5a7258:	e1530001 	cmp	r3, r1
  5a725c:	e58d2090 	str	r2, [sp, #144]
  5a7260:	e58d2094 	str	r2, [sp, #148]
  5a7264:	e58d2080 	str	r2, [sp, #128]
  5a7268:	e58d2084 	str	r2, [sp, #132]
  5a726c:	e58d2088 	str	r2, [sp, #136]
  5a7270:	0a000001 	beq	5a727c <_Z15GetTrackingDataN8MapIcons4EnumE+0xac>
  5a7274:	e28d108c 	add	r1, sp, #140	; 0x8c
  5a7278:	ebfec182 	bl	557888 <_ZNK13ScriptManager36getAvailableRepeatableMissionScriptsERSt6vectorIP6Script13GameAllocatorIS2_EEb>
  5a727c:	e59f39d0 	ldr	r3, [pc, #2512]	; 5a7c54 <_Z15GetTrackingDataN8MapIcons4EnumE+0xa84>
  5a7280:	e59f29d0 	ldr	r2, [pc, #2512]	; 5a7c58 <_Z15GetTrackingDataN8MapIcons4EnumE+0xa88>
  5a7284:	e08f3003 	add	r3, pc, r3
  5a7288:	e2833001 	add	r3, r3, #1	; 0x1
  5a728c:	e58d3024 	str	r3, [sp, #36]
  5a7290:	e59f39c4 	ldr	r3, [pc, #2500]	; 5a7c5c <_Z15GetTrackingDataN8MapIcons4EnumE+0xa8c>
  5a7294:	e58d2034 	str	r2, [sp, #52]
  5a7298:	e08f3003 	add	r3, pc, r3
  5a729c:	e58d303c 	str	r3, [sp, #60]
  5a72a0:	e59f39b8 	ldr	r3, [pc, #2488]	; 5a7c60 <_Z15GetTrackingDataN8MapIcons4EnumE+0xa90>
  5a72a4:	e08f3003 	add	r3, pc, r3
  5a72a8:	e58d3018 	str	r3, [sp, #24]
  5a72ac:	e59d3014 	ldr	r3, [sp, #20]
  5a72b0:	e1560003 	cmp	r6, r3
  5a72b4:	0a000062 	beq	5a7444 <_Z15GetTrackingDataN8MapIcons4EnumE+0x274>
  5a72b8:	e5962008 	ldr	r2, [r6, #8]
  5a72bc:	e5924000 	ldr	r4, [r2]
  5a72c0:	e5943008 	ldr	r3, [r4, #8]
  5a72c4:	e3130020 	tst	r3, #32	; 0x20
  5a72c8:	1a000011 	bne	5a7314 <_Z15GetTrackingDataN8MapIcons4EnumE+0x144>
  5a72cc:	e5922004 	ldr	r2, [r2, #4]
  5a72d0:	e3520025 	cmp	r2, #37	; 0x25
  5a72d4:	0a00000e 	beq	5a7314 <_Z15GetTrackingDataN8MapIcons4EnumE+0x144>
  5a72d8:	e352002c 	cmp	r2, #44	; 0x2c
  5a72dc:	0a00000c 	beq	5a7314 <_Z15GetTrackingDataN8MapIcons4EnumE+0x144>
  5a72e0:	e352001f 	cmp	r2, #31	; 0x1f
  5a72e4:	0a00000a 	beq	5a7314 <_Z15GetTrackingDataN8MapIcons4EnumE+0x144>
  5a72e8:	e352002b 	cmp	r2, #43	; 0x2b
  5a72ec:	0a000008 	beq	5a7314 <_Z15GetTrackingDataN8MapIcons4EnumE+0x144>
  5a72f0:	e3520028 	cmp	r2, #40	; 0x28
  5a72f4:	0a000006 	beq	5a7314 <_Z15GetTrackingDataN8MapIcons4EnumE+0x144>
  5a72f8:	e352001e 	cmp	r2, #30	; 0x1e
  5a72fc:	0a000004 	beq	5a7314 <_Z15GetTrackingDataN8MapIcons4EnumE+0x144>
  5a7300:	e352003b 	cmp	r2, #59	; 0x3b
  5a7304:	0a000002 	beq	5a7314 <_Z15GetTrackingDataN8MapIcons4EnumE+0x144>
  5a7308:	e5942024 	ldr	r2, [r4, #36]
  5a730c:	e3520000 	cmp	r2, #0	; 0x0
  5a7310:	0a000047 	beq	5a7434 <_Z15GetTrackingDataN8MapIcons4EnumE+0x264>
  5a7314:	e59d2010 	ldr	r2, [sp, #16]
  5a7318:	e352001e 	cmp	r2, #30	; 0x1e
  5a731c:	0a0000d0 	beq	5a7664 <_Z15GetTrackingDataN8MapIcons4EnumE+0x494>
  5a7320:	e352003b 	cmp	r2, #59	; 0x3b
  5a7324:	0a0000de 	beq	5a76a4 <_Z15GetTrackingDataN8MapIcons4EnumE+0x4d4>
  5a7328:	e3130701 	tst	r3, #262144	; 0x40000
  5a732c:	0a000071 	beq	5a74f8 <_Z15GetTrackingDataN8MapIcons4EnumE+0x328>
  5a7330:	e594a030 	ldr	sl, [r4, #48]
  5a7334:	e35a0000 	cmp	sl, #0	; 0x0
  5a7338:	0a000215 	beq	5a7b94 <_Z15GetTrackingDataN8MapIcons4EnumE+0x9c4>
  5a733c:	e1a0000a 	mov	r0, sl
  5a7340:	ebf72487 	bl	370564 <strlen@plt>
  5a7344:	e08a0000 	add	r0, sl, r0
  5a7348:	e15a0000 	cmp	sl, r0
  5a734c:	0a000203 	beq	5a7b60 <_Z15GetTrackingDataN8MapIcons4EnumE+0x990>
  5a7350:	e06a4000 	rsb	r4, sl, r0
  5a7354:	e3740113 	cmn	r4, #-1073741820	; 0xc0000004
  5a7358:	8a000230 	bhi	5a7c20 <_Z15GetTrackingDataN8MapIcons4EnumE+0xa50>
  5a735c:	e284301d 	add	r3, r4, #29	; 0x1d
  5a7360:	e284000d 	add	r0, r4, #13	; 0xd
  5a7364:	e3540000 	cmp	r4, #0	; 0x0
  5a7368:	13530a01 	cmpne	r3, #4096	; 0x1000
  5a736c:	91a05004 	movls	r5, r4
  5a7370:	9a000008 	bls	5a7398 <_Z15GetTrackingDataN8MapIcons4EnumE+0x1c8>
  5a7374:	e1a03a03 	lsl	r3, r3, #20
  5a7378:	e2842a01 	add	r2, r4, #4096	; 0x1000
  5a737c:	e1a03a23 	lsr	r3, r3, #20
  5a7380:	e0633002 	rsb	r3, r3, r2
  5a7384:	e3e0210f 	mvn	r2, #-1073741821	; 0xc0000003
  5a7388:	e1530002 	cmp	r3, r2
  5a738c:	31a05003 	movcc	r5, r3
  5a7390:	21a05002 	movcs	r5, r2
  5a7394:	e285000d 	add	r0, r5, #13	; 0xd
  5a7398:	ebf793f2 	bl	38c368 <_Z11CustomAllocj>
  5a739c:	e3540001 	cmp	r4, #1	; 0x1
  5a73a0:	e3a03000 	mov	r3, #0	; 0x0
  5a73a4:	e5805004 	str	r5, [r0, #4]
  5a73a8:	e1a08000 	mov	r8, r0
  5a73ac:	e280500c 	add	r5, r0, #12	; 0xc
  5a73b0:	e5803008 	str	r3, [r0, #8]
  5a73b4:	0a0001e2 	beq	5a7b44 <_Z15GetTrackingDataN8MapIcons4EnumE+0x974>
  5a73b8:	e1a0100a 	mov	r1, sl
  5a73bc:	e1a00005 	mov	r0, r5
  5a73c0:	e1a02004 	mov	r2, r4
  5a73c4:	ebf726fa 	bl	370fb4 <memcpy@plt>
  5a73c8:	e59f9894 	ldr	r9, [pc, #2196]	; 5a7c64 <_Z15GetTrackingDataN8MapIcons4EnumE+0xa94>
  5a73cc:	e3a03000 	mov	r3, #0	; 0x0
  5a73d0:	e5884000 	str	r4, [r8]
  5a73d4:	e5883008 	str	r3, [r8, #8]
  5a73d8:	e7c53004 	strb	r3, [r5, r4]
  5a73dc:	e515800c 	ldr	r8, [r5, #-12]
  5a73e0:	e245a00c 	sub	sl, r5, #12	; 0xc
  5a73e4:	e3580003 	cmp	r8, #3	; 0x3
  5a73e8:	9a000037 	bls	5a74cc <_Z15GetTrackingDataN8MapIcons4EnumE+0x2fc>
  5a73ec:	e2488004 	sub	r8, r8, #4	; 0x4
  5a73f0:	e3a04000 	mov	r4, #0	; 0x0
  5a73f4:	ea000001 	b	5a7400 <_Z15GetTrackingDataN8MapIcons4EnumE+0x230>
  5a73f8:	e1540008 	cmp	r4, r8
  5a73fc:	8a000032 	bhi	5a74cc <_Z15GetTrackingDataN8MapIcons4EnumE+0x2fc>
  5a7400:	e0d530d1 	ldrsb	r3, [r5], #1
  5a7404:	e2844001 	add	r4, r4, #1	; 0x1
  5a7408:	e3530045 	cmp	r3, #69	; 0x45
  5a740c:	1afffff9 	bne	5a73f8 <_Z15GetTrackingDataN8MapIcons4EnumE+0x228>
  5a7410:	e1a00005 	mov	r0, r5
  5a7414:	e59d1024 	ldr	r1, [sp, #36]
  5a7418:	e3a02003 	mov	r2, #3	; 0x3
  5a741c:	ebf7263c 	bl	370d14 <memcmp@plt>
  5a7420:	e250b000 	subs	fp, r0, #0	; 0x0
  5a7424:	1afffff3 	bne	5a73f8 <_Z15GetTrackingDataN8MapIcons4EnumE+0x228>
  5a7428:	e7973009 	ldr	r3, [r7, r9]
  5a742c:	e15a0003 	cmp	sl, r3
  5a7430:	1a0001f0 	bne	5a7bf8 <_Z15GetTrackingDataN8MapIcons4EnumE+0xa28>
  5a7434:	e5966000 	ldr	r6, [r6]
  5a7438:	e59d3014 	ldr	r3, [sp, #20]
  5a743c:	e1560003 	cmp	r6, r3
  5a7440:	1affff9c 	bne	5a72b8 <_Z15GetTrackingDataN8MapIcons4EnumE+0xe8>
  5a7444:	e59d0080 	ldr	r0, [sp, #128]
  5a7448:	e3500000 	cmp	r0, #0	; 0x0
  5a744c:	0a000001 	beq	5a7458 <_Z15GetTrackingDataN8MapIcons4EnumE+0x288>
  5a7450:	e3a01000 	mov	r1, #0	; 0x0
  5a7454:	ebf793c9 	bl	38c380 <_Z10CustomFreePvi>
  5a7458:	e59d008c 	ldr	r0, [sp, #140]
  5a745c:	e3500000 	cmp	r0, #0	; 0x0
  5a7460:	0a000001 	beq	5a746c <_Z15GetTrackingDataN8MapIcons4EnumE+0x29c>
  5a7464:	e3a01000 	mov	r1, #0	; 0x0
  5a7468:	ebf793c4 	bl	38c380 <_Z10CustomFreePvi>
  5a746c:	e59d00b4 	ldr	r0, [sp, #180]
  5a7470:	e59d1014 	ldr	r1, [sp, #20]
  5a7474:	e1500001 	cmp	r0, r1
  5a7478:	0a000007 	beq	5a749c <_Z15GetTrackingDataN8MapIcons4EnumE+0x2cc>
  5a747c:	e1a05001 	mov	r5, r1
  5a7480:	ea000000 	b	5a7488 <_Z15GetTrackingDataN8MapIcons4EnumE+0x2b8>
  5a7484:	e1a00004 	mov	r0, r4
  5a7488:	e5904000 	ldr	r4, [r0]
  5a748c:	e3a01000 	mov	r1, #0	; 0x0
  5a7490:	ebf793ba 	bl	38c380 <_Z10CustomFreePvi>
  5a7494:	e1540005 	cmp	r4, r5
  5a7498:	1afffff9 	bne	5a7484 <_Z15GetTrackingDataN8MapIcons4EnumE+0x2b4>
  5a749c:	e59d0030 	ldr	r0, [sp, #48]
  5a74a0:	e28dd0e4 	add	sp, sp, #228	; 0xe4
  5a74a4:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5a74a8:	e3a0000c 	mov	r0, #12	; 0xc
  5a74ac:	ebf793ad 	bl	38c368 <_Z11CustomAllocj>
  5a74b0:	e1a01008 	mov	r1, r8
  5a74b4:	e3700008 	cmn	r0, #8	; 0x8
  5a74b8:	12843008 	addne	r3, r4, #8	; 0x8
  5a74bc:	15803008 	strne	r3, [r0, #8]
  5a74c0:	eb1a4fd6 	bl	c3b420 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32e4>
  5a74c4:	e5944000 	ldr	r4, [r4]
  5a74c8:	eaffff54 	b	5a7220 <_Z15GetTrackingDataN8MapIcons4EnumE+0x50>
  5a74cc:	e7973009 	ldr	r3, [r7, r9]
  5a74d0:	e15a0003 	cmp	sl, r3
  5a74d4:	0a000007 	beq	5a74f8 <_Z15GetTrackingDataN8MapIcons4EnumE+0x328>
  5a74d8:	e28a0008 	add	r0, sl, #8	; 0x8
  5a74dc:	e3e01000 	mvn	r1, #0	; 0x0
  5a74e0:	eb1b727e 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5a74e4:	e3500000 	cmp	r0, #0	; 0x0
  5a74e8:	ca000002 	bgt	5a74f8 <_Z15GetTrackingDataN8MapIcons4EnumE+0x328>
  5a74ec:	e1a0000a 	mov	r0, sl
  5a74f0:	e3a01000 	mov	r1, #0	; 0x0
  5a74f4:	ebf793a1 	bl	38c380 <_Z10CustomFreePvi>
  5a74f8:	e3a01000 	mov	r1, #0	; 0x0
  5a74fc:	e3a00060 	mov	r0, #96	; 0x60
  5a7500:	eb0f7dd6 	bl	986c60 <_ZnwjN7gameswf7MemHintE>
  5a7504:	e3a01000 	mov	r1, #0	; 0x0
  5a7508:	e28db098 	add	fp, sp, #152	; 0x98
  5a750c:	e3a05000 	mov	r5, #0	; 0x0
  5a7510:	e28da068 	add	sl, sp, #104	; 0x68
  5a7514:	e3a09002 	mov	r9, #2	; 0x2
  5a7518:	e28d805c 	add	r8, sp, #92	; 0x5c
  5a751c:	e1a04000 	mov	r4, r0
  5a7520:	eb0f5d56 	bl	97ea80 <_ZN7gameswf7ASArrayC1EPNS_6PlayerE>
  5a7524:	e5963008 	ldr	r3, [r6, #8]
  5a7528:	e28dc050 	add	ip, sp, #80	; 0x50
  5a752c:	e28d0074 	add	r0, sp, #116	; 0x74
  5a7530:	e5933000 	ldr	r3, [r3]
  5a7534:	e1a01003 	mov	r1, r3
  5a7538:	e5933000 	ldr	r3, [r3]
  5a753c:	e58dc00c 	str	ip, [sp, #12]
  5a7540:	e1a0e00f 	mov	lr, pc
  5a7544:	e593f06c 	ldr	pc, [r3, #108]
  5a7548:	e59d1034 	ldr	r1, [sp, #52]
  5a754c:	ed9d7a1e 	flds	s14, [sp, #120]
  5a7550:	eddd7a1d 	flds	s15, [sp, #116]
  5a7554:	eebd7ac7 	ftosizs	s14, s14
  5a7558:	e28d20ac 	add	r2, sp, #172	; 0xac
  5a755c:	e7973001 	ldr	r3, [r7, r1]
  5a7560:	e28d00a4 	add	r0, sp, #164	; 0xa4
  5a7564:	e5931000 	ldr	r1, [r3]
  5a7568:	eefd7ae7 	ftosizs	s15, s15
  5a756c:	ed8d7a2c 	fsts	s14, [sp, #176]
  5a7570:	edcd7a2b 	fsts	s15, [sp, #172]
  5a7574:	ebfa3203 	bl	433d88 <_ZN3Map24getWorldPointInMapCoordsERKN6glitch4core8vector2dIiEE>
  5a7578:	ed9d7a29 	flds	s14, [sp, #164]
  5a757c:	eeb87bc7 	fsitod	d7, s14
  5a7580:	e5cd9068 	strb	r9, [sp, #104]
  5a7584:	e28a3004 	add	r3, sl, #4	; 0x4
  5a7588:	e5cd5069 	strb	r5, [sp, #105]
  5a758c:	ed8d7b26 	vstr	d7, [sp, #152]
  5a7590:	e89b0003 	ldm	fp, {r0, r1}
  5a7594:	e8830003 	stm	r3, {r0, r1}
  5a7598:	e1a0100a 	mov	r1, sl
  5a759c:	e1a00004 	mov	r0, r4
  5a75a0:	eb0f5ef2 	bl	97f170 <_ZN7gameswf7ASArray4pushERKNS_7ASValueE>
  5a75a4:	e1a0000a 	mov	r0, sl
  5a75a8:	eb11c4c6 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a75ac:	ed9d7a2a 	flds	s14, [sp, #168]
  5a75b0:	eeb87bc7 	fsitod	d7, s14
  5a75b4:	e5cd905c 	strb	r9, [sp, #92]
  5a75b8:	e5cd505d 	strb	r5, [sp, #93]
  5a75bc:	e2883004 	add	r3, r8, #4	; 0x4
  5a75c0:	ed8d7b26 	vstr	d7, [sp, #152]
  5a75c4:	e89b0003 	ldm	fp, {r0, r1}
  5a75c8:	e8830003 	stm	r3, {r0, r1}
  5a75cc:	e1a01008 	mov	r1, r8
  5a75d0:	e1a00004 	mov	r0, r4
  5a75d4:	eb0f5ee5 	bl	97f170 <_ZN7gameswf7ASArray4pushERKNS_7ASValueE>
  5a75d8:	e1a00008 	mov	r0, r8
  5a75dc:	eb11c4b9 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a75e0:	e5962008 	ldr	r2, [r6, #8]
  5a75e4:	ed927a02 	flds	s14, [r2, #8]
  5a75e8:	eeb87bc7 	fsitod	d7, s14
  5a75ec:	e59dc00c 	ldr	ip, [sp, #12]
  5a75f0:	e5cd9050 	strb	r9, [sp, #80]
  5a75f4:	e5cd5051 	strb	r5, [sp, #81]
  5a75f8:	e28c3004 	add	r3, ip, #4	; 0x4
  5a75fc:	ed8d7b26 	vstr	d7, [sp, #152]
  5a7600:	e89b0003 	ldm	fp, {r0, r1}
  5a7604:	e8830003 	stm	r3, {r0, r1}
  5a7608:	e1a0100c 	mov	r1, ip
  5a760c:	e1a00004 	mov	r0, r4
  5a7610:	e58dc00c 	str	ip, [sp, #12]
  5a7614:	eb0f5ed5 	bl	97f170 <_ZN7gameswf7ASArray4pushERKNS_7ASValueE>
  5a7618:	e59dc00c 	ldr	ip, [sp, #12]
  5a761c:	e1a0000c 	mov	r0, ip
  5a7620:	eb11c4a8 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a7624:	e1540005 	cmp	r4, r5
  5a7628:	e3a03005 	mov	r3, #5	; 0x5
  5a762c:	e5cd5045 	strb	r5, [sp, #69]
  5a7630:	e5cd3044 	strb	r3, [sp, #68]
  5a7634:	e58d4048 	str	r4, [sp, #72]
  5a7638:	0a000001 	beq	5a7644 <_Z15GetTrackingDataN8MapIcons4EnumE+0x474>
  5a763c:	e1a00004 	mov	r0, r4
  5a7640:	eb0f8994 	bl	989c98 <_ZNK7gameswf10RefCounted6addRefEv>
  5a7644:	e28d4044 	add	r4, sp, #68	; 0x44
  5a7648:	e59d0030 	ldr	r0, [sp, #48]
  5a764c:	e1a01004 	mov	r1, r4
  5a7650:	eb0f5ec6 	bl	97f170 <_ZN7gameswf7ASArray4pushERKNS_7ASValueE>
  5a7654:	e1a00004 	mov	r0, r4
  5a7658:	eb11c49a 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a765c:	e5966000 	ldr	r6, [r6]
  5a7660:	eaffff74 	b	5a7438 <_Z15GetTrackingDataN8MapIcons4EnumE+0x268>
  5a7664:	e59f35fc 	ldr	r3, [pc, #1532]	; 5a7c68 <_Z15GetTrackingDataN8MapIcons4EnumE+0xa98>
  5a7668:	e7975003 	ldr	r5, [r7, r3]
  5a766c:	e5958000 	ldr	r8, [r5]
  5a7670:	e3580000 	cmp	r8, #0	; 0x0
  5a7674:	0a000149 	beq	5a7ba0 <_Z15GetTrackingDataN8MapIcons4EnumE+0x9d0>
  5a7678:	e5983004 	ldr	r3, [r8, #4]
  5a767c:	e3530000 	cmp	r3, #0	; 0x0
  5a7680:	daffff6b 	ble	5a7434 <_Z15GetTrackingDataN8MapIcons4EnumE+0x264>
  5a7684:	e1a00004 	mov	r0, r4
  5a7688:	ebfb9046 	bl	48b7a8 <_ZNK4Item8unlockedEv>
  5a768c:	e3500000 	cmp	r0, #0	; 0x0
  5a7690:	0affff67 	beq	5a7434 <_Z15GetTrackingDataN8MapIcons4EnumE+0x264>
  5a7694:	e5963008 	ldr	r3, [r6, #8]
  5a7698:	e5934000 	ldr	r4, [r3]
  5a769c:	e5943008 	ldr	r3, [r4, #8]
  5a76a0:	eaffff20 	b	5a7328 <_Z15GetTrackingDataN8MapIcons4EnumE+0x158>
  5a76a4:	e59d8090 	ldr	r8, [sp, #144]
  5a76a8:	e3a02000 	mov	r2, #0	; 0x0
  5a76ac:	e59d508c 	ldr	r5, [sp, #140]
  5a76b0:	e1a09007 	mov	r9, r7
  5a76b4:	e59f35b0 	ldr	r3, [pc, #1456]	; 5a7c6c <_Z15GetTrackingDataN8MapIcons4EnumE+0xa9c>
  5a76b8:	e59f15a4 	ldr	r1, [pc, #1444]	; 5a7c64 <_Z15GetTrackingDataN8MapIcons4EnumE+0xa94>
  5a76bc:	e1550008 	cmp	r5, r8
  5a76c0:	e58d2028 	str	r2, [sp, #40]
  5a76c4:	e58d301c 	str	r3, [sp, #28]
  5a76c8:	e58d1020 	str	r1, [sp, #32]
  5a76cc:	0a000035 	beq	5a77a8 <_Z15GetTrackingDataN8MapIcons4EnumE+0x5d8>
  5a76d0:	e59d1080 	ldr	r1, [sp, #128]
  5a76d4:	e59d0084 	ldr	r0, [sp, #132]
  5a76d8:	e0613000 	rsb	r3, r1, r0
  5a76dc:	e1a02243 	asr	r2, r3, #4
  5a76e0:	e1a03143 	asr	r3, r3, #2
  5a76e4:	e3520000 	cmp	r2, #0	; 0x0
  5a76e8:	da000022 	ble	5a7778 <_Z15GetTrackingDataN8MapIcons4EnumE+0x5a8>
  5a76ec:	e5953000 	ldr	r3, [r5]
  5a76f0:	e591c000 	ldr	ip, [r1]
  5a76f4:	e15c0003 	cmp	ip, r3
  5a76f8:	0a000025 	beq	5a7794 <_Z15GetTrackingDataN8MapIcons4EnumE+0x5c4>
  5a76fc:	e5914004 	ldr	r4, [r1, #4]
  5a7700:	e281c004 	add	ip, r1, #4	; 0x4
  5a7704:	e1530004 	cmp	r3, r4
  5a7708:	0a00005a 	beq	5a7878 <_Z15GetTrackingDataN8MapIcons4EnumE+0x6a8>
  5a770c:	e59c4004 	ldr	r4, [ip, #4]
  5a7710:	e28cc004 	add	ip, ip, #4	; 0x4
  5a7714:	e1530004 	cmp	r3, r4
  5a7718:	0a000056 	beq	5a7878 <_Z15GetTrackingDataN8MapIcons4EnumE+0x6a8>
  5a771c:	e59c4004 	ldr	r4, [ip, #4]
  5a7720:	e28cc004 	add	ip, ip, #4	; 0x4
  5a7724:	e1530004 	cmp	r3, r4
  5a7728:	1a00000d 	bne	5a7764 <_Z15GetTrackingDataN8MapIcons4EnumE+0x594>
  5a772c:	ea000051 	b	5a7878 <_Z15GetTrackingDataN8MapIcons4EnumE+0x6a8>
  5a7730:	e591c010 	ldr	ip, [r1, #16]
  5a7734:	e15c0003 	cmp	ip, r3
  5a7738:	0a0000b7 	beq	5a7a1c <_Z15GetTrackingDataN8MapIcons4EnumE+0x84c>
  5a773c:	e591c014 	ldr	ip, [r1, #20]
  5a7740:	e15c0003 	cmp	ip, r3
  5a7744:	0a0000b6 	beq	5a7a24 <_Z15GetTrackingDataN8MapIcons4EnumE+0x854>
  5a7748:	e591c018 	ldr	ip, [r1, #24]
  5a774c:	e15c0003 	cmp	ip, r3
  5a7750:	0a0000b6 	beq	5a7a30 <_Z15GetTrackingDataN8MapIcons4EnumE+0x860>
  5a7754:	e2811010 	add	r1, r1, #16	; 0x10
  5a7758:	e591c00c 	ldr	ip, [r1, #12]
  5a775c:	e15c0003 	cmp	ip, r3
  5a7760:	0a000043 	beq	5a7874 <_Z15GetTrackingDataN8MapIcons4EnumE+0x6a4>
  5a7764:	e2522001 	subs	r2, r2, #1	; 0x1
  5a7768:	1afffff0 	bne	5a7730 <_Z15GetTrackingDataN8MapIcons4EnumE+0x560>
  5a776c:	e2811010 	add	r1, r1, #16	; 0x10
  5a7770:	e0613000 	rsb	r3, r1, r0
  5a7774:	e1a03143 	asr	r3, r3, #2
  5a7778:	e3530002 	cmp	r3, #2	; 0x2
  5a777c:	0a0000ee 	beq	5a7b3c <_Z15GetTrackingDataN8MapIcons4EnumE+0x96c>
  5a7780:	e3530003 	cmp	r3, #3	; 0x3
  5a7784:	0a0000e2 	beq	5a7b14 <_Z15GetTrackingDataN8MapIcons4EnumE+0x944>
  5a7788:	e3530001 	cmp	r3, #1	; 0x1
  5a778c:	0a000033 	beq	5a7860 <_Z15GetTrackingDataN8MapIcons4EnumE+0x690>
  5a7790:	e1a01000 	mov	r1, r0
  5a7794:	e1500001 	cmp	r0, r1
  5a7798:	0a000008 	beq	5a77c0 <_Z15GetTrackingDataN8MapIcons4EnumE+0x5f0>
  5a779c:	e2855004 	add	r5, r5, #4	; 0x4
  5a77a0:	e1550008 	cmp	r5, r8
  5a77a4:	1affffc9 	bne	5a76d0 <_Z15GetTrackingDataN8MapIcons4EnumE+0x500>
  5a77a8:	e59d2028 	ldr	r2, [sp, #40]
  5a77ac:	e1a07009 	mov	r7, r9
  5a77b0:	e3520000 	cmp	r2, #0	; 0x0
  5a77b4:	1affffb6 	bne	5a7694 <_Z15GetTrackingDataN8MapIcons4EnumE+0x4c4>
  5a77b8:	e5966000 	ldr	r6, [r6]
  5a77bc:	eaffff1d 	b	5a7438 <_Z15GetTrackingDataN8MapIcons4EnumE+0x268>
  5a77c0:	e3a07000 	mov	r7, #0	; 0x0
  5a77c4:	e28db0bc 	add	fp, sp, #188	; 0xbc
  5a77c8:	e1a0a007 	mov	sl, r7
  5a77cc:	e28d20d4 	add	r2, sp, #212	; 0xd4
  5a77d0:	e28d30c8 	add	r3, sp, #200	; 0xc8
  5a77d4:	e58d202c 	str	r2, [sp, #44]
  5a77d8:	e58d3038 	str	r3, [sp, #56]
  5a77dc:	e1a0100a 	mov	r1, sl
  5a77e0:	e5950000 	ldr	r0, [r5]
  5a77e4:	ebfb6f7c 	bl	4835dc <_ZNK6Script11peekCommandEi>
  5a77e8:	e28aa001 	add	sl, sl, #1	; 0x1
  5a77ec:	e5903000 	ldr	r3, [r0]
  5a77f0:	e1a04000 	mov	r4, r0
  5a77f4:	e1a0e00f 	mov	lr, pc
  5a77f8:	e593f020 	ldr	pc, [r3, #32]
  5a77fc:	e35000cf 	cmp	r0, #207	; 0xcf
  5a7800:	0a00001e 	beq	5a7880 <_Z15GetTrackingDataN8MapIcons4EnumE+0x6b0>
  5a7804:	e5943000 	ldr	r3, [r4]
  5a7808:	e1a00004 	mov	r0, r4
  5a780c:	e1a0e00f 	mov	lr, pc
  5a7810:	e593f020 	ldr	pc, [r3, #32]
  5a7814:	e3003105 	movw	r3, #261	; 0x105
  5a7818:	e1500003 	cmp	r0, r3
  5a781c:	0a000086 	beq	5a7a3c <_Z15GetTrackingDataN8MapIcons4EnumE+0x86c>
  5a7820:	e5943000 	ldr	r3, [r4]
  5a7824:	e1a00004 	mov	r0, r4
  5a7828:	e1a0e00f 	mov	lr, pc
  5a782c:	e593f020 	ldr	pc, [r3, #32]
  5a7830:	e35000cf 	cmp	r0, #207	; 0xcf
  5a7834:	0affffe8 	beq	5a77dc <_Z15GetTrackingDataN8MapIcons4EnumE+0x60c>
  5a7838:	e5943000 	ldr	r3, [r4]
  5a783c:	e1a00004 	mov	r0, r4
  5a7840:	e1a0e00f 	mov	lr, pc
  5a7844:	e593f020 	ldr	pc, [r3, #32]
  5a7848:	e3003105 	movw	r3, #261	; 0x105
  5a784c:	e1500003 	cmp	r0, r3
  5a7850:	0affffe1 	beq	5a77dc <_Z15GetTrackingDataN8MapIcons4EnumE+0x60c>
  5a7854:	e59d8090 	ldr	r8, [sp, #144]
  5a7858:	e2855004 	add	r5, r5, #4	; 0x4
  5a785c:	eaffffcf 	b	5a77a0 <_Z15GetTrackingDataN8MapIcons4EnumE+0x5d0>
  5a7860:	e5953000 	ldr	r3, [r5]
  5a7864:	e5912000 	ldr	r2, [r1]
  5a7868:	e1520003 	cmp	r2, r3
  5a786c:	1affffc7 	bne	5a7790 <_Z15GetTrackingDataN8MapIcons4EnumE+0x5c0>
  5a7870:	eaffffc7 	b	5a7794 <_Z15GetTrackingDataN8MapIcons4EnumE+0x5c4>
  5a7874:	e281c00c 	add	ip, r1, #12	; 0xc
  5a7878:	e1a0100c 	mov	r1, ip
  5a787c:	eaffffc4 	b	5a7794 <_Z15GetTrackingDataN8MapIcons4EnumE+0x5c4>
  5a7880:	e1a00004 	mov	r0, r4
  5a7884:	eb01a382 	bl	610694 <_ZNK14ScriptCommands19StoryWaitCheckpoint17getCheckpointNameEv>
  5a7888:	e2501000 	subs	r1, r0, #0	; 0x0
  5a788c:	0a0000bd 	beq	5a7b88 <_Z15GetTrackingDataN8MapIcons4EnumE+0x9b8>
  5a7890:	e58d1008 	str	r1, [sp, #8]
  5a7894:	ebf72332 	bl	370564 <strlen@plt>
  5a7898:	e59d1008 	ldr	r1, [sp, #8]
  5a789c:	e0810000 	add	r0, r1, r0
  5a78a0:	e1510000 	cmp	r1, r0
  5a78a4:	0a0000a9 	beq	5a7b50 <_Z15GetTrackingDataN8MapIcons4EnumE+0x980>
  5a78a8:	e0617000 	rsb	r7, r1, r0
  5a78ac:	e3770113 	cmn	r7, #-1073741820	; 0xc0000004
  5a78b0:	8a0000cd 	bhi	5a7bec <_Z15GetTrackingDataN8MapIcons4EnumE+0xa1c>
  5a78b4:	e287301d 	add	r3, r7, #29	; 0x1d
  5a78b8:	e287000d 	add	r0, r7, #13	; 0xd
  5a78bc:	e3570000 	cmp	r7, #0	; 0x0
  5a78c0:	13530a01 	cmpne	r3, #4096	; 0x1000
  5a78c4:	91a03007 	movls	r3, r7
  5a78c8:	9a000007 	bls	5a78ec <_Z15GetTrackingDataN8MapIcons4EnumE+0x71c>
  5a78cc:	e1a03a03 	lsl	r3, r3, #20
  5a78d0:	e2872a01 	add	r2, r7, #4096	; 0x1000
  5a78d4:	e1a03a23 	lsr	r3, r3, #20
  5a78d8:	e0633002 	rsb	r3, r3, r2
  5a78dc:	e3e0210f 	mvn	r2, #-1073741821	; 0xc0000003
  5a78e0:	e1530002 	cmp	r3, r2
  5a78e4:	21a03002 	movcs	r3, r2
  5a78e8:	e283000d 	add	r0, r3, #13	; 0xd
  5a78ec:	e58d1008 	str	r1, [sp, #8]
  5a78f0:	e58d300c 	str	r3, [sp, #12]
  5a78f4:	ebf7929b 	bl	38c368 <_Z11CustomAllocj>
  5a78f8:	e59d300c 	ldr	r3, [sp, #12]
  5a78fc:	e3570001 	cmp	r7, #1	; 0x1
  5a7900:	e3a02000 	mov	r2, #0	; 0x0
  5a7904:	e5803004 	str	r3, [r0, #4]
  5a7908:	e1a08000 	mov	r8, r0
  5a790c:	e5802008 	str	r2, [r0, #8]
  5a7910:	e280300c 	add	r3, r0, #12	; 0xc
  5a7914:	e59d1008 	ldr	r1, [sp, #8]
  5a7918:	0a00007a 	beq	5a7b08 <_Z15GetTrackingDataN8MapIcons4EnumE+0x938>
  5a791c:	e1a00003 	mov	r0, r3
  5a7920:	e1a02007 	mov	r2, r7
  5a7924:	e58d300c 	str	r3, [sp, #12]
  5a7928:	ebf725a1 	bl	370fb4 <memcpy@plt>
  5a792c:	e59d300c 	ldr	r3, [sp, #12]
  5a7930:	e3a02000 	mov	r2, #0	; 0x0
  5a7934:	e5887000 	str	r7, [r8]
  5a7938:	e5882008 	str	r2, [r8, #8]
  5a793c:	e7c32007 	strb	r2, [r3, r7]
  5a7940:	e28d00e0 	add	r0, sp, #224	; 0xe0
  5a7944:	e520301c 	str	r3, [r0, #-28]!
  5a7948:	ebfebb20 	bl	5565d0 <_ZN13ScriptManager10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5a794c:	e59d2020 	ldr	r2, [sp, #32]
  5a7950:	e59d70c4 	ldr	r7, [sp, #196]
  5a7954:	e7993002 	ldr	r3, [r9, r2]
  5a7958:	e247700c 	sub	r7, r7, #12	; 0xc
  5a795c:	e1570003 	cmp	r7, r3
  5a7960:	e1a08000 	mov	r8, r0
  5a7964:	1a000097 	bne	5a7bc8 <_Z15GetTrackingDataN8MapIcons4EnumE+0x9f8>
  5a7968:	e5963008 	ldr	r3, [r6, #8]
  5a796c:	e28d70c0 	add	r7, sp, #192	; 0xc0
  5a7970:	e28d20dc 	add	r2, sp, #220	; 0xdc
  5a7974:	e1a00007 	mov	r0, r7
  5a7978:	e5933000 	ldr	r3, [r3]
  5a797c:	e5931030 	ldr	r1, [r3, #48]
  5a7980:	eb1b1be5 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  5a7984:	e5981030 	ldr	r1, [r8, #48]
  5a7988:	e28d20d8 	add	r2, sp, #216	; 0xd8
  5a798c:	e1a0000b 	mov	r0, fp
  5a7990:	eb1b1be1 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  5a7994:	e59d1018 	ldr	r1, [sp, #24]
  5a7998:	e3a02000 	mov	r2, #0	; 0x0
  5a799c:	e3a03004 	mov	r3, #4	; 0x4
  5a79a0:	e1a00007 	mov	r0, r7
  5a79a4:	eb1b1ac9 	bl	c6e4d0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x36394>
  5a79a8:	e59d1018 	ldr	r1, [sp, #24]
  5a79ac:	e3a02000 	mov	r2, #0	; 0x0
  5a79b0:	e3a03004 	mov	r3, #4	; 0x4
  5a79b4:	e1a08000 	mov	r8, r0
  5a79b8:	e1a0000b 	mov	r0, fp
  5a79bc:	eb1b1ac3 	bl	c6e4d0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x36394>
  5a79c0:	e3780001 	cmn	r8, #1	; 0x1
  5a79c4:	13700001 	cmnne	r0, #1	; 0x1
  5a79c8:	e1a0c000 	mov	ip, r0
  5a79cc:	1a00003e 	bne	5a7acc <_Z15GetTrackingDataN8MapIcons4EnumE+0x8fc>
  5a79d0:	e59d101c 	ldr	r1, [sp, #28]
  5a79d4:	e59d80bc 	ldr	r8, [sp, #188]
  5a79d8:	e7997001 	ldr	r7, [r9, r1]
  5a79dc:	e248800c 	sub	r8, r8, #12	; 0xc
  5a79e0:	e1580007 	cmp	r8, r7
  5a79e4:	1a000090 	bne	5a7c2c <_Z15GetTrackingDataN8MapIcons4EnumE+0xa5c>
  5a79e8:	e59d80c0 	ldr	r8, [sp, #192]
  5a79ec:	e248800c 	sub	r8, r8, #12	; 0xc
  5a79f0:	e1570008 	cmp	r7, r8
  5a79f4:	0affff89 	beq	5a7820 <_Z15GetTrackingDataN8MapIcons4EnumE+0x650>
  5a79f8:	e2880008 	add	r0, r8, #8	; 0x8
  5a79fc:	e3e01000 	mvn	r1, #0	; 0x0
  5a7a00:	eb1b7136 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5a7a04:	e3500000 	cmp	r0, #0	; 0x0
  5a7a08:	caffff84 	bgt	5a7820 <_Z15GetTrackingDataN8MapIcons4EnumE+0x650>
  5a7a0c:	e1a00008 	mov	r0, r8
  5a7a10:	e28d10cc 	add	r1, sp, #204	; 0xcc
  5a7a14:	eb1b1956 	bl	c6df74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e38>
  5a7a18:	eaffff80 	b	5a7820 <_Z15GetTrackingDataN8MapIcons4EnumE+0x650>
  5a7a1c:	e2811010 	add	r1, r1, #16	; 0x10
  5a7a20:	eaffff5b 	b	5a7794 <_Z15GetTrackingDataN8MapIcons4EnumE+0x5c4>
  5a7a24:	e281c014 	add	ip, r1, #20	; 0x14
  5a7a28:	e1a0100c 	mov	r1, ip
  5a7a2c:	eaffff58 	b	5a7794 <_Z15GetTrackingDataN8MapIcons4EnumE+0x5c4>
  5a7a30:	e281c018 	add	ip, r1, #24	; 0x18
  5a7a34:	e1a0100c 	mov	r1, ip
  5a7a38:	eaffff55 	b	5a7794 <_Z15GetTrackingDataN8MapIcons4EnumE+0x5c4>
  5a7a3c:	e1a00004 	mov	r0, r4
  5a7a40:	eb01b8f8 	bl	615e28 <_ZNK14ScriptCommands7VarWait13getVariableIdEv>
  5a7a44:	e5963008 	ldr	r3, [r6, #8]
  5a7a48:	e59d202c 	ldr	r2, [sp, #44]
  5a7a4c:	e5933000 	ldr	r3, [r3]
  5a7a50:	e5931030 	ldr	r1, [r3, #48]
  5a7a54:	e1a07000 	mov	r7, r0
  5a7a58:	e1a0000b 	mov	r0, fp
  5a7a5c:	eb1b1bae 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  5a7a60:	e3a02000 	mov	r2, #0	; 0x0
  5a7a64:	e1a0000b 	mov	r0, fp
  5a7a68:	e59d103c 	ldr	r1, [sp, #60]
  5a7a6c:	e3a03006 	mov	r3, #6	; 0x6
  5a7a70:	eb1b1a96 	bl	c6e4d0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x36394>
  5a7a74:	e3570003 	cmp	r7, #3	; 0x3
  5a7a78:	13a02000 	movne	r2, #0	; 0x0
  5a7a7c:	03a02001 	moveq	r2, #1	; 0x1
  5a7a80:	e3700001 	cmn	r0, #1	; 0x1
  5a7a84:	03a02000 	moveq	r2, #0	; 0x0
  5a7a88:	e3520000 	cmp	r2, #0	; 0x0
  5a7a8c:	1a000037 	bne	5a7b70 <_Z15GetTrackingDataN8MapIcons4EnumE+0x9a0>
  5a7a90:	e59d101c 	ldr	r1, [sp, #28]
  5a7a94:	e59d70bc 	ldr	r7, [sp, #188]
  5a7a98:	e7993001 	ldr	r3, [r9, r1]
  5a7a9c:	e247700c 	sub	r7, r7, #12	; 0xc
  5a7aa0:	e1570003 	cmp	r7, r3
  5a7aa4:	0affff5d 	beq	5a7820 <_Z15GetTrackingDataN8MapIcons4EnumE+0x650>
  5a7aa8:	e2870008 	add	r0, r7, #8	; 0x8
  5a7aac:	e3e01000 	mvn	r1, #0	; 0x0
  5a7ab0:	eb1b710a 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5a7ab4:	e3500000 	cmp	r0, #0	; 0x0
  5a7ab8:	caffff58 	bgt	5a7820 <_Z15GetTrackingDataN8MapIcons4EnumE+0x650>
  5a7abc:	e1a00007 	mov	r0, r7
  5a7ac0:	e59d1038 	ldr	r1, [sp, #56]
  5a7ac4:	eb1b192a 	bl	c6df74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e38>
  5a7ac8:	eaffff54 	b	5a7820 <_Z15GetTrackingDataN8MapIcons4EnumE+0x650>
  5a7acc:	e3a0e006 	mov	lr, #6	; 0x6
  5a7ad0:	e1a00007 	mov	r0, r7
  5a7ad4:	e1a01008 	mov	r1, r8
  5a7ad8:	e1a0200e 	mov	r2, lr
  5a7adc:	e1a0300b 	mov	r3, fp
  5a7ae0:	e88d5000 	stm	sp, {ip, lr}
  5a7ae4:	eb1b19ee 	bl	c6e2a4 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x36168>
  5a7ae8:	e3500000 	cmp	r0, #0	; 0x0
  5a7aec:	1affffb7 	bne	5a79d0 <_Z15GetTrackingDataN8MapIcons4EnumE+0x800>
  5a7af0:	e28d0080 	add	r0, sp, #128	; 0x80
  5a7af4:	e1a01005 	mov	r1, r5
  5a7af8:	ebfece21 	bl	55b384 <_ZNSt6vectorIP6Script13GameAllocatorIS1_EE9push_backERKS1_>
  5a7afc:	e3a03001 	mov	r3, #1	; 0x1
  5a7b00:	e58d3028 	str	r3, [sp, #40]
  5a7b04:	eaffffb1 	b	5a79d0 <_Z15GetTrackingDataN8MapIcons4EnumE+0x800>
  5a7b08:	e5d12000 	ldrb	r2, [r1]
  5a7b0c:	e5c0200c 	strb	r2, [r0, #12]
  5a7b10:	eaffff86 	b	5a7930 <_Z15GetTrackingDataN8MapIcons4EnumE+0x760>
  5a7b14:	e5953000 	ldr	r3, [r5]
  5a7b18:	e5912000 	ldr	r2, [r1]
  5a7b1c:	e1520003 	cmp	r2, r3
  5a7b20:	0affff1b 	beq	5a7794 <_Z15GetTrackingDataN8MapIcons4EnumE+0x5c4>
  5a7b24:	e2811004 	add	r1, r1, #4	; 0x4
  5a7b28:	e5912000 	ldr	r2, [r1]
  5a7b2c:	e1520003 	cmp	r2, r3
  5a7b30:	0affff17 	beq	5a7794 <_Z15GetTrackingDataN8MapIcons4EnumE+0x5c4>
  5a7b34:	e2811004 	add	r1, r1, #4	; 0x4
  5a7b38:	eaffff49 	b	5a7864 <_Z15GetTrackingDataN8MapIcons4EnumE+0x694>
  5a7b3c:	e5953000 	ldr	r3, [r5]
  5a7b40:	eafffff8 	b	5a7b28 <_Z15GetTrackingDataN8MapIcons4EnumE+0x958>
  5a7b44:	e5da3000 	ldrb	r3, [sl]
  5a7b48:	e5c0300c 	strb	r3, [r0, #12]
  5a7b4c:	eafffe1d 	b	5a73c8 <_Z15GetTrackingDataN8MapIcons4EnumE+0x1f8>
  5a7b50:	e59d1020 	ldr	r1, [sp, #32]
  5a7b54:	e7993001 	ldr	r3, [r9, r1]
  5a7b58:	e283300c 	add	r3, r3, #12	; 0xc
  5a7b5c:	eaffff77 	b	5a7940 <_Z15GetTrackingDataN8MapIcons4EnumE+0x770>
  5a7b60:	e59f90fc 	ldr	r9, [pc, #252]	; 5a7c64 <_Z15GetTrackingDataN8MapIcons4EnumE+0xa94>
  5a7b64:	e7975009 	ldr	r5, [r7, r9]
  5a7b68:	e285500c 	add	r5, r5, #12	; 0xc
  5a7b6c:	eafffe1a 	b	5a73dc <_Z15GetTrackingDataN8MapIcons4EnumE+0x20c>
  5a7b70:	e28d0080 	add	r0, sp, #128	; 0x80
  5a7b74:	e1a01005 	mov	r1, r5
  5a7b78:	ebfece01 	bl	55b384 <_ZNSt6vectorIP6Script13GameAllocatorIS1_EE9push_backERKS1_>
  5a7b7c:	e3a03001 	mov	r3, #1	; 0x1
  5a7b80:	e58d3028 	str	r3, [sp, #40]
  5a7b84:	eaffffc1 	b	5a7a90 <_Z15GetTrackingDataN8MapIcons4EnumE+0x8c0>
  5a7b88:	e59f00e0 	ldr	r0, [pc, #224]	; 5a7c70 <_Z15GetTrackingDataN8MapIcons4EnumE+0xaa0>
  5a7b8c:	e08f0000 	add	r0, pc, r0
  5a7b90:	eb1a46ff 	bl	c39794 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x1658>
  5a7b94:	e59f00d8 	ldr	r0, [pc, #216]	; 5a7c74 <_Z15GetTrackingDataN8MapIcons4EnumE+0xaa4>
  5a7b98:	e08f0000 	add	r0, pc, r0
  5a7b9c:	eb1a46fc 	bl	c39794 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x1658>
  5a7ba0:	e59f10d0 	ldr	r1, [pc, #208]	; 5a7c78 <_Z15GetTrackingDataN8MapIcons4EnumE+0xaa8>
  5a7ba4:	e2822067 	add	r2, r2, #103	; 0x67
  5a7ba8:	e3a03001 	mov	r3, #1	; 0x1
  5a7bac:	e3a00080 	mov	r0, #128	; 0x80
  5a7bb0:	e08f1001 	add	r1, pc, r1
  5a7bb4:	ebf791bc 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5a7bb8:	e1a08000 	mov	r8, r0
  5a7bbc:	ebfaa4b3 	bl	450e90 <_ZN18WantedLevelManagerC1Ev>
  5a7bc0:	e5858000 	str	r8, [r5]
  5a7bc4:	eafffeab 	b	5a7678 <_Z15GetTrackingDataN8MapIcons4EnumE+0x4a8>
  5a7bc8:	e2870008 	add	r0, r7, #8	; 0x8
  5a7bcc:	e3e01000 	mvn	r1, #0	; 0x0
  5a7bd0:	eb1b70c2 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5a7bd4:	e3500000 	cmp	r0, #0	; 0x0
  5a7bd8:	caffff62 	bgt	5a7968 <_Z15GetTrackingDataN8MapIcons4EnumE+0x798>
  5a7bdc:	e1a00007 	mov	r0, r7
  5a7be0:	e3a01000 	mov	r1, #0	; 0x0
  5a7be4:	ebf791e5 	bl	38c380 <_Z10CustomFreePvi>
  5a7be8:	eaffff5e 	b	5a7968 <_Z15GetTrackingDataN8MapIcons4EnumE+0x798>
  5a7bec:	e59f0088 	ldr	r0, [pc, #136]	; 5a7c7c <_Z15GetTrackingDataN8MapIcons4EnumE+0xaac>
  5a7bf0:	e08f0000 	add	r0, pc, r0
  5a7bf4:	eb1a464d 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  5a7bf8:	e28a0008 	add	r0, sl, #8	; 0x8
  5a7bfc:	e3e01000 	mvn	r1, #0	; 0x0
  5a7c00:	eb1b70b6 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5a7c04:	e3500000 	cmp	r0, #0	; 0x0
  5a7c08:	cafffe09 	bgt	5a7434 <_Z15GetTrackingDataN8MapIcons4EnumE+0x264>
  5a7c0c:	e1a0000a 	mov	r0, sl
  5a7c10:	e1a0100b 	mov	r1, fp
  5a7c14:	ebf791d9 	bl	38c380 <_Z10CustomFreePvi>
  5a7c18:	e5966000 	ldr	r6, [r6]
  5a7c1c:	eafffe05 	b	5a7438 <_Z15GetTrackingDataN8MapIcons4EnumE+0x268>
  5a7c20:	e59f0058 	ldr	r0, [pc, #88]	; 5a7c80 <_Z15GetTrackingDataN8MapIcons4EnumE+0xab0>
  5a7c24:	e08f0000 	add	r0, pc, r0
  5a7c28:	eb1a4640 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  5a7c2c:	e2880008 	add	r0, r8, #8	; 0x8
  5a7c30:	e3e01000 	mvn	r1, #0	; 0x0
  5a7c34:	eb1b70a9 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5a7c38:	e3500000 	cmp	r0, #0	; 0x0
  5a7c3c:	caffff69 	bgt	5a79e8 <_Z15GetTrackingDataN8MapIcons4EnumE+0x818>
  5a7c40:	e1a00008 	mov	r0, r8
  5a7c44:	e28d10d0 	add	r1, sp, #208	; 0xd0
  5a7c48:	eb1b18c9 	bl	c6df74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e38>
  5a7c4c:	eaffff65 	b	5a79e8 <_Z15GetTrackingDataN8MapIcons4EnumE+0x818>
  5a7c50:	008de2bc 	.word	0x008de2bc
  5a7c54:	00793fe8 	.word	0x00793fe8
  5a7c58:	00003544 	.word	0x00003544
  5a7c5c:	007a8c38 	.word	0x007a8c38
  5a7c60:	007a8c24 	.word	0x007a8c24
  5a7c64:	000041b8 	.word	0x000041b8
  5a7c68:	00002c54 	.word	0x00002c54
  5a7c6c:	00004b4c 	.word	0x00004b4c
  5a7c70:	00786774 	.word	0x00786774
  5a7c74:	00786768 	.word	0x00786768
  5a7c78:	007823b4 	.word	0x007823b4
  5a7c7c:	007866ec 	.word	0x007866ec
  5a7c80:	007866b8 	.word	0x007866b8
