/* _Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE
 * NativeGetWeaponEquipInfo(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3213
 * Address: 0x005ab310  Size: 0xdcc
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 3213
 * Status: analysis listing
 */

005ab310 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE>:
  5ab310:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5ab314:	ed2d8b02 	vstmdb	sp!, {d8}
  5ab318:	e59f6ba8 	ldr	r6, [pc, #2984]	; 5abec8 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0xbb8>
  5ab31c:	e1a04000 	mov	r4, r0
  5ab320:	e59f0ba4 	ldr	r0, [pc, #2980]	; 5abecc <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0xbbc>
  5ab324:	e08f6006 	add	r6, pc, r6
  5ab328:	e24ddf55 	sub	sp, sp, #340	; 0x154
  5ab32c:	e7963000 	ldr	r3, [r6, r0]
  5ab330:	e58d0028 	str	r0, [sp, #40]
  5ab334:	e5933000 	ldr	r3, [r3]
  5ab338:	e58d314c 	str	r3, [sp, #332]
  5ab33c:	ebf796e6 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  5ab340:	eb001e7e 	bl	5b2d40 <_ZN12StateMachine9getStateTI16GSWeaponShopMenuEEPT_v>
  5ab344:	e5d0300c 	ldrb	r3, [r0, #12]
  5ab348:	e1a05000 	mov	r5, r0
  5ab34c:	e3530000 	cmp	r3, #0	; 0x0
  5ab350:	1a000345 	bne	5ac06c <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0xd5c>
  5ab354:	ebf795ac 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5ab358:	e59f1b70 	ldr	r1, [pc, #2928]	; 5abed0 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0xbc0>
  5ab35c:	e7963001 	ldr	r3, [r6, r1]
  5ab360:	e58d100c 	str	r1, [sp, #12]
  5ab364:	e5932000 	ldr	r2, [r3]
  5ab368:	e5923000 	ldr	r3, [r2]
  5ab36c:	e590101c 	ldr	r1, [r0, #28]
  5ab370:	e1a00002 	mov	r0, r2
  5ab374:	e591500c 	ldr	r5, [r1, #12]
  5ab378:	e1a0e00f 	mov	lr, pc
  5ab37c:	e593f164 	ldr	pc, [r3, #356]
  5ab380:	e3500000 	cmp	r0, #0	; 0x0
  5ab384:	13550000 	cmpne	r5, #0	; 0x0
  5ab388:	1a00032f 	bne	5ac04c <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0xd3c>
  5ab38c:	e59f2b40 	ldr	r2, [pc, #2880]	; 5abed4 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0xbc4>
  5ab390:	e7965002 	ldr	r5, [r6, r2]
  5ab394:	e58d2014 	str	r2, [sp, #20]
  5ab398:	e5953000 	ldr	r3, [r5]
  5ab39c:	e3130001 	tst	r3, #1	; 0x1
  5ab3a0:	0a000322 	beq	5ac030 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0xd20>
  5ab3a4:	e59f3b6c 	ldr	r3, [pc, #2924]	; 5abf18 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0xc08>
  5ab3a8:	e58d3004 	str	r3, [sp, #4]
  5ab3ac:	e59d000c 	ldr	r0, [sp, #12]
  5ab3b0:	e5943014 	ldr	r3, [r4, #20]
  5ab3b4:	e594200c 	ldr	r2, [r4, #12]
  5ab3b8:	e3a04000 	mov	r4, #0	; 0x0
  5ab3bc:	e7961000 	ldr	r1, [r6, r0]
  5ab3c0:	e0833083 	add	r3, r3, r3, lsl #1
  5ab3c4:	e5922000 	ldr	r2, [r2]
  5ab3c8:	e1a03103 	lsl	r3, r3, #2
  5ab3cc:	e5911000 	ldr	r1, [r1]
  5ab3d0:	e0820003 	add	r0, r2, r3
  5ab3d4:	e19230d3 	ldrsb	r3, [r2, r3]
  5ab3d8:	e5911700 	ldr	r1, [r1, #1792]
  5ab3dc:	e3530005 	cmp	r3, #5	; 0x5
  5ab3e0:	e59f3af0 	ldr	r3, [pc, #2800]	; 5abed8 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0xbc8>
  5ab3e4:	e59f2af0 	ldr	r2, [pc, #2800]	; 5abedc <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0xbcc>
  5ab3e8:	e58d1010 	str	r1, [sp, #16]
  5ab3ec:	e08f3003 	add	r3, pc, r3
  5ab3f0:	05900004 	ldreq	r0, [r0, #4]
  5ab3f4:	13a01000 	movne	r1, #0	; 0x0
  5ab3f8:	e58d302c 	str	r3, [sp, #44]
  5ab3fc:	e59f3adc 	ldr	r3, [pc, #2780]	; 5abee0 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0xbd0>
  5ab400:	158d1024 	strne	r1, [sp, #36]
  5ab404:	e08f3003 	add	r3, pc, r3
  5ab408:	e58d3018 	str	r3, [sp, #24]
  5ab40c:	e59f3ad0 	ldr	r3, [pc, #2768]	; 5abee4 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0xbd4>
  5ab410:	058d0024 	streq	r0, [sp, #36]
  5ab414:	e08f3003 	add	r3, pc, r3
  5ab418:	e58d301c 	str	r3, [sp, #28]
  5ab41c:	e59f3ac4 	ldr	r3, [pc, #2756]	; 5abee8 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0xbd8>
  5ab420:	e58d2008 	str	r2, [sp, #8]
  5ab424:	e08f3003 	add	r3, pc, r3
  5ab428:	e58d3020 	str	r3, [sp, #32]
  5ab42c:	e59d3004 	ldr	r3, [sp, #4]
  5ab430:	e1a01004 	mov	r1, r4
  5ab434:	e59d2010 	ldr	r2, [sp, #16]
  5ab438:	e7960003 	ldr	r0, [r6, r3]
  5ab43c:	ebfa8309 	bl	44c068 <_ZN13WeaponManager15getWeaponInListEiR11WeaponInfos>
  5ab440:	e2507000 	subs	r7, r0, #0	; 0x0
  5ab444:	0a00010a 	beq	5ab874 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0x564>
  5ab448:	e3a01000 	mov	r1, #0	; 0x0
  5ab44c:	e3a0003c 	mov	r0, #60	; 0x3c
  5ab450:	eb0f6e02 	bl	986c60 <_ZnwjN7gameswf7MemHintE>
  5ab454:	e3a01000 	mov	r1, #0	; 0x0
  5ab458:	e1a05000 	mov	r5, r0
  5ab45c:	eb107d91 	bl	9caaa8 <_ZN7gameswf8ASObjectC1EPNS_6PlayerE>
  5ab460:	e59d0008 	ldr	r0, [sp, #8]
  5ab464:	e7963000 	ldr	r3, [r6, r0]
  5ab468:	e1a00007 	mov	r0, r7
  5ab46c:	e283300c 	add	r3, r3, #12	; 0xc
  5ab470:	e58d30a8 	str	r3, [sp, #168]
  5ab474:	ebfa7a4f 	bl	449db8 <_ZNK6Weapon8isLockedEv>
  5ab478:	e3500000 	cmp	r0, #0	; 0x0
  5ab47c:	0a000122 	beq	5ab90c <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0x5fc>
  5ab480:	e59f1a64 	ldr	r1, [pc, #2660]	; 5abeec <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0xbdc>
  5ab484:	e59d00a8 	ldr	r0, [sp, #168]
  5ab488:	e08f1001 	add	r1, pc, r1
  5ab48c:	e1500001 	cmp	r0, r1
  5ab490:	e240300c 	sub	r3, r0, #12	; 0xc
  5ab494:	e510200c 	ldr	r2, [r0, #-12]
  5ab498:	8a000005 	bhi	5ab4b4 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0x1a4>
  5ab49c:	e080c002 	add	ip, r0, r2
  5ab4a0:	e15c0001 	cmp	ip, r1
  5ab4a4:	3a000002 	bcc	5ab4b4 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0x1a4>
  5ab4a8:	e593c008 	ldr	ip, [r3, #8]
  5ab4ac:	e35c0000 	cmp	ip, #0	; 0x0
  5ab4b0:	da00029b 	ble	5abf24 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0xc14>
  5ab4b4:	e28d00a8 	add	r0, sp, #168	; 0xa8
  5ab4b8:	e3a01000 	mov	r1, #0	; 0x0
  5ab4bc:	e3a0300b 	mov	r3, #11	; 0xb
  5ab4c0:	ebfaa2ae 	bl	453f80 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE9_M_mutateEjjj>
  5ab4c4:	e59f1a24 	ldr	r1, [pc, #2596]	; 5abef0 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0xbe0>
  5ab4c8:	e59d00a8 	ldr	r0, [sp, #168]
  5ab4cc:	e3a0200b 	mov	r2, #11	; 0xb
  5ab4d0:	e08f1001 	add	r1, pc, r1
  5ab4d4:	ebf716b6 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  5ab4d8:	e1a00007 	mov	r0, r7
  5ab4dc:	ebfa7a8d 	bl	449f18 <_ZNK6Weapon9isGrenadeEv>
  5ab4e0:	e3500000 	cmp	r0, #0	; 0x0
  5ab4e4:	1a000122 	bne	5ab974 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0x664>
  5ab4e8:	e59d100c 	ldr	r1, [sp, #12]
  5ab4ec:	e7963001 	ldr	r3, [r6, r1]
  5ab4f0:	e1a01004 	mov	r1, r4
  5ab4f4:	e5938000 	ldr	r8, [r3]
  5ab4f8:	e1a00008 	mov	r0, r8
  5ab4fc:	ebfc2380 	bl	4b4304 <_ZN6Player17getNextWeaponTypeEi>
  5ab500:	e1a01000 	mov	r1, r0
  5ab504:	e1a00008 	mov	r0, r8
  5ab508:	ebfc2389 	bl	4b4334 <_ZN6Player17getPrevWeaponTypeEi>
  5ab50c:	e1540000 	cmp	r4, r0
  5ab510:	0a000257 	beq	5abe74 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0xb64>
  5ab514:	e5953000 	ldr	r3, [r5]
  5ab518:	e28daf4e 	add	sl, sp, #312	; 0x138
  5ab51c:	e1a0000a 	mov	r0, sl
  5ab520:	e3a01007 	mov	r1, #7	; 0x7
  5ab524:	e28d8094 	add	r8, sp, #148	; 0x94
  5ab528:	e593901c 	ldr	r9, [r3, #28]
  5ab52c:	e3a03001 	mov	r3, #1	; 0x1
  5ab530:	e5cd3138 	strb	r3, [sp, #312]
  5ab534:	e3a03000 	mov	r3, #0	; 0x0
  5ab538:	e5cd3139 	strb	r3, [sp, #313]
  5ab53c:	eb0f6e39 	bl	986e28 <_ZN7gameswf6String6resizeEi>
  5ab540:	e5dd2138 	ldrb	r2, [sp, #312]
  5ab544:	e3a01008 	mov	r1, #8	; 0x8
  5ab548:	e6af3072 	sxtb	r3, r2
  5ab54c:	e59d2018 	ldr	r2, [sp, #24]
  5ab550:	e3730001 	cmn	r3, #1	; 0x1
  5ab554:	128a0001 	addne	r0, sl, #1	; 0x1
  5ab558:	059d0144 	ldreq	r0, [sp, #324]
  5ab55c:	eb0f7b93 	bl	98a3b0 <_ZN7gameswf8Strcpy_sEPcjPKc>
  5ab560:	e59d2148 	ldr	r2, [sp, #328]
  5ab564:	e3e03000 	mvn	r3, #0	; 0x0
  5ab568:	e1a00008 	mov	r0, r8
  5ab56c:	e7d72013 	bfi	r2, r3, #0, #24
  5ab570:	e59d10a8 	ldr	r1, [sp, #168]
  5ab574:	e58d2148 	str	r2, [sp, #328]
  5ab578:	e3a03000 	mov	r3, #0	; 0x0
  5ab57c:	e1a02c22 	lsr	r2, r2, #24
  5ab580:	e5cd3095 	strb	r3, [sp, #149]
  5ab584:	e5cd3094 	strb	r3, [sp, #148]
  5ab588:	e7c0201f 	bfc	r2, #0, #1
  5ab58c:	e5cd214b 	strb	r2, [sp, #331]
  5ab590:	eb11b745 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5ab594:	e1a0100a 	mov	r1, sl
  5ab598:	e1a02008 	mov	r2, r8
  5ab59c:	e1a00005 	mov	r0, r5
  5ab5a0:	e12fff39 	blx	r9
  5ab5a4:	e1a00008 	mov	r0, r8
  5ab5a8:	eb11b4c6 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5ab5ac:	e5dd0138 	ldrb	r0, [sp, #312]
  5ab5b0:	e6af3070 	sxtb	r3, r0
  5ab5b4:	e3730001 	cmn	r3, #1	; 0x1
  5ab5b8:	0a0001a7 	beq	5abc5c <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0x94c>
  5ab5bc:	e5953000 	ldr	r3, [r5]
  5ab5c0:	e28daf49 	add	sl, sp, #292	; 0x124
  5ab5c4:	e1a0000a 	mov	r0, sl
  5ab5c8:	e3a01006 	mov	r1, #6	; 0x6
  5ab5cc:	e28d90a0 	add	r9, sp, #160	; 0xa0
  5ab5d0:	e28d8088 	add	r8, sp, #136	; 0x88
  5ab5d4:	e593b01c 	ldr	fp, [r3, #28]
  5ab5d8:	e3a03001 	mov	r3, #1	; 0x1
  5ab5dc:	e5cd3124 	strb	r3, [sp, #292]
  5ab5e0:	e3a03000 	mov	r3, #0	; 0x0
  5ab5e4:	e5cd3125 	strb	r3, [sp, #293]
  5ab5e8:	eb0f6e0e 	bl	986e28 <_ZN7gameswf6String6resizeEi>
  5ab5ec:	e5dd1124 	ldrb	r1, [sp, #292]
  5ab5f0:	e59d201c 	ldr	r2, [sp, #28]
  5ab5f4:	e6af3071 	sxtb	r3, r1
  5ab5f8:	e3a01007 	mov	r1, #7	; 0x7
  5ab5fc:	e3730001 	cmn	r3, #1	; 0x1
  5ab600:	128a0001 	addne	r0, sl, #1	; 0x1
  5ab604:	059d0130 	ldreq	r0, [sp, #304]
  5ab608:	eb0f7b68 	bl	98a3b0 <_ZN7gameswf8Strcpy_sEPcjPKc>
  5ab60c:	ee064a90 	fmsr	s13, r4
  5ab610:	eeb87be6 	fsitod	d7, s13
  5ab614:	e59d3134 	ldr	r3, [sp, #308]
  5ab618:	e3e02000 	mvn	r2, #0	; 0x0
  5ab61c:	e288c004 	add	ip, r8, #4	; 0x4
  5ab620:	e7d73012 	bfi	r3, r2, #0, #24
  5ab624:	e3a02002 	mov	r2, #2	; 0x2
  5ab628:	e58d3134 	str	r3, [sp, #308]
  5ab62c:	e1a01c23 	lsr	r1, r3, #24
  5ab630:	e5cd2088 	strb	r2, [sp, #136]
  5ab634:	e7c0101f 	bfc	r1, #0, #1
  5ab638:	e5cd1137 	strb	r1, [sp, #311]
  5ab63c:	e3a03000 	mov	r3, #0	; 0x0
  5ab640:	e1a02008 	mov	r2, r8
  5ab644:	ed8d7b28 	vstr	d7, [sp, #160]
  5ab648:	e8990003 	ldm	r9, {r0, r1}
  5ab64c:	e5cd3089 	strb	r3, [sp, #137]
  5ab650:	e88c0003 	stm	ip, {r0, r1}
  5ab654:	e1a0100a 	mov	r1, sl
  5ab658:	e1a00005 	mov	r0, r5
  5ab65c:	e12fff3b 	blx	fp
  5ab660:	e1a00008 	mov	r0, r8
  5ab664:	eb11b497 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5ab668:	e5dd0124 	ldrb	r0, [sp, #292]
  5ab66c:	e6af3070 	sxtb	r3, r0
  5ab670:	e3730001 	cmn	r3, #1	; 0x1
  5ab674:	0a000141 	beq	5abb80 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0x870>
  5ab678:	e5973050 	ldr	r3, [r7, #80]
  5ab67c:	e35300f8 	cmp	r3, #248	; 0xf8
  5ab680:	0a000144 	beq	5abb98 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0x888>
  5ab684:	ca0000df 	bgt	5aba08 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0x6f8>
  5ab688:	e35300b1 	cmp	r3, #177	; 0xb1
  5ab68c:	ca000176 	bgt	5abc6c <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0x95c>
  5ab690:	e35300b0 	cmp	r3, #176	; 0xb0
  5ab694:	aa00017d 	bge	5abc90 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0x980>
  5ab698:	e353000f 	cmp	r3, #15	; 0xf
  5ab69c:	0a0001b2 	beq	5abd6c <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0xa5c>
  5ab6a0:	ca00024b 	bgt	5abfd4 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0xcc4>
  5ab6a4:	e3530001 	cmp	r3, #1	; 0x1
  5ab6a8:	ba0000e7 	blt	5aba4c <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0x73c>
  5ab6ac:	e3530002 	cmp	r3, #2	; 0x2
  5ab6b0:	ca00025a 	bgt	5ac020 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0xd10>
  5ab6b4:	e5953000 	ldr	r3, [r5]
  5ab6b8:	e28da0e8 	add	sl, sp, #232	; 0xe8
  5ab6bc:	e1a0000a 	mov	r0, sl
  5ab6c0:	e3a01008 	mov	r1, #8	; 0x8
  5ab6c4:	e28d8064 	add	r8, sp, #100	; 0x64
  5ab6c8:	e593b01c 	ldr	fp, [r3, #28]
  5ab6cc:	e3a03001 	mov	r3, #1	; 0x1
  5ab6d0:	e5cd30e8 	strb	r3, [sp, #232]
  5ab6d4:	e3a03000 	mov	r3, #0	; 0x0
  5ab6d8:	e5cd30e9 	strb	r3, [sp, #233]
  5ab6dc:	eb0f6dd1 	bl	986e28 <_ZN7gameswf6String6resizeEi>
  5ab6e0:	e1dd3ed8 	ldrsb	r3, [sp, #232]
  5ab6e4:	e3a01009 	mov	r1, #9	; 0x9
  5ab6e8:	e59f2804 	ldr	r2, [pc, #2052]	; 5abef4 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0xbe4>
  5ab6ec:	e3730001 	cmn	r3, #1	; 0x1
  5ab6f0:	128a0001 	addne	r0, sl, #1	; 0x1
  5ab6f4:	e08f2002 	add	r2, pc, r2
  5ab6f8:	059d00f4 	ldreq	r0, [sp, #244]
  5ab6fc:	eb0f7b2b 	bl	98a3b0 <_ZN7gameswf8Strcpy_sEPcjPKc>
  5ab700:	eeb07b00 	fconstd	d7, #0
  5ab704:	e59d30f8 	ldr	r3, [sp, #248]
  5ab708:	e3e01000 	mvn	r1, #0	; 0x0
  5ab70c:	e288c004 	add	ip, r8, #4	; 0x4
  5ab710:	e1a02008 	mov	r2, r8
  5ab714:	e7d73011 	bfi	r3, r1, #0, #24
  5ab718:	e58d30f8 	str	r3, [sp, #248]
  5ab71c:	e3a01002 	mov	r1, #2	; 0x2
  5ab720:	e5cd1064 	strb	r1, [sp, #100]
  5ab724:	e1a03c23 	lsr	r3, r3, #24
  5ab728:	e3a01000 	mov	r1, #0	; 0x0
  5ab72c:	e7c0301f 	bfc	r3, #0, #1
  5ab730:	e5cd1065 	strb	r1, [sp, #101]
  5ab734:	e5cd30fb 	strb	r3, [sp, #251]
  5ab738:	ed8d7b28 	vstr	d7, [sp, #160]
  5ab73c:	e8990003 	ldm	r9, {r0, r1}
  5ab740:	e88c0003 	stm	ip, {r0, r1}
  5ab744:	e1a0100a 	mov	r1, sl
  5ab748:	e1a00005 	mov	r0, r5
  5ab74c:	e12fff3b 	blx	fp
  5ab750:	e1a00008 	mov	r0, r8
  5ab754:	eb11b45b 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5ab758:	e1dd3ed8 	ldrsb	r3, [sp, #232]
  5ab75c:	e3730001 	cmn	r3, #1	; 0x1
  5ab760:	0a00004f 	beq	5ab8a4 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0x594>
  5ab764:	e3a08001 	mov	r8, #1	; 0x1
  5ab768:	e59d2014 	ldr	r2, [sp, #20]
  5ab76c:	e796a002 	ldr	sl, [r6, r2]
  5ab770:	e59a3000 	ldr	r3, [sl]
  5ab774:	e3130001 	tst	r3, #1	; 0x1
  5ab778:	0a000052 	beq	5ab8c8 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0x5b8>
  5ab77c:	e1a00007 	mov	r0, r7
  5ab780:	e28da0ac 	add	sl, sp, #172	; 0xac
  5ab784:	ebfa7968 	bl	449d2c <_ZNK6Weapon11getAmmoTypeEv>
  5ab788:	e59d2004 	ldr	r2, [sp, #4]
  5ab78c:	e28d7040 	add	r7, sp, #64	; 0x40
  5ab790:	e1a01000 	mov	r1, r0
  5ab794:	e59d000c 	ldr	r0, [sp, #12]
  5ab798:	e7963000 	ldr	r3, [r6, r0]
  5ab79c:	e7960002 	ldr	r0, [r6, r2]
  5ab7a0:	e5933000 	ldr	r3, [r3]
  5ab7a4:	e5932700 	ldr	r2, [r3, #1792]
  5ab7a8:	ebfa806e 	bl	44b968 <_ZN13WeaponManager7getAmmoEiR11WeaponInfos>
  5ab7ac:	e5953000 	ldr	r3, [r5]
  5ab7b0:	e3a01004 	mov	r1, #4	; 0x4
  5ab7b4:	e593b01c 	ldr	fp, [r3, #28]
  5ab7b8:	e3a03001 	mov	r3, #1	; 0x1
  5ab7bc:	e5cd30ac 	strb	r3, [sp, #172]
  5ab7c0:	e3a03000 	mov	r3, #0	; 0x0
  5ab7c4:	e5cd30ad 	strb	r3, [sp, #173]
  5ab7c8:	ee080a10 	fmsr	s16, r0
  5ab7cc:	e1a0000a 	mov	r0, sl
  5ab7d0:	eb0f6d94 	bl	986e28 <_ZN7gameswf6String6resizeEi>
  5ab7d4:	eeb88bc8 	fsitod	d8, s16
  5ab7d8:	e1dd3adc 	ldrsb	r3, [sp, #172]
  5ab7dc:	e3a01005 	mov	r1, #5	; 0x5
  5ab7e0:	e59d2020 	ldr	r2, [sp, #32]
  5ab7e4:	e3730001 	cmn	r3, #1	; 0x1
  5ab7e8:	128a0001 	addne	r0, sl, #1	; 0x1
  5ab7ec:	059d00b8 	ldreq	r0, [sp, #184]
  5ab7f0:	eb0f7aee 	bl	98a3b0 <_ZN7gameswf8Strcpy_sEPcjPKc>
  5ab7f4:	e59d30bc 	ldr	r3, [sp, #188]
  5ab7f8:	e3e01000 	mvn	r1, #0	; 0x0
  5ab7fc:	ed8d8b28 	vstr	d8, [sp, #160]
  5ab800:	e7d73011 	bfi	r3, r1, #0, #24
  5ab804:	e3a01002 	mov	r1, #2	; 0x2
  5ab808:	e58d30bc 	str	r3, [sp, #188]
  5ab80c:	e287c004 	add	ip, r7, #4	; 0x4
  5ab810:	e5cd1040 	strb	r1, [sp, #64]
  5ab814:	e3a01000 	mov	r1, #0	; 0x0
  5ab818:	e5cd1041 	strb	r1, [sp, #65]
  5ab81c:	e1a03c23 	lsr	r3, r3, #24
  5ab820:	e8990003 	ldm	r9, {r0, r1}
  5ab824:	e7c0301f 	bfc	r3, #0, #1
  5ab828:	e1a02007 	mov	r2, r7
  5ab82c:	e5cd30bf 	strb	r3, [sp, #191]
  5ab830:	e88c0003 	stm	ip, {r0, r1}
  5ab834:	e1a0100a 	mov	r1, sl
  5ab838:	e1a00005 	mov	r0, r5
  5ab83c:	e12fff3b 	blx	fp
  5ab840:	e1a00007 	mov	r0, r7
  5ab844:	eb11b41f 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5ab848:	e1dd3adc 	ldrsb	r3, [sp, #172]
  5ab84c:	e3730001 	cmn	r3, #1	; 0x1
  5ab850:	0a0001db 	beq	5abfc4 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0xcb4>
  5ab854:	e3580000 	cmp	r8, #0	; 0x0
  5ab858:	1a0000ba 	bne	5abb48 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0x838>
  5ab85c:	e59d0008 	ldr	r0, [sp, #8]
  5ab860:	e59d50a8 	ldr	r5, [sp, #168]
  5ab864:	e7963000 	ldr	r3, [r6, r0]
  5ab868:	e245500c 	sub	r5, r5, #12	; 0xc
  5ab86c:	e1550003 	cmp	r5, r3
  5ab870:	1a00020f 	bne	5ac0b4 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0xda4>
  5ab874:	e2844001 	add	r4, r4, #1	; 0x1
  5ab878:	e354002c 	cmp	r4, #44	; 0x2c
  5ab87c:	1afffeea 	bne	5ab42c <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0x11c>
  5ab880:	e59d0028 	ldr	r0, [sp, #40]
  5ab884:	e59d214c 	ldr	r2, [sp, #332]
  5ab888:	e7963000 	ldr	r3, [r6, r0]
  5ab88c:	e5933000 	ldr	r3, [r3]
  5ab890:	e1520003 	cmp	r2, r3
  5ab894:	1a00020f 	bne	5ac0d8 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0xdc8>
  5ab898:	e28ddf55 	add	sp, sp, #340	; 0x154
  5ab89c:	ecbd8b02 	vldmia	sp!, {d8}
  5ab8a0:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5ab8a4:	e59d00f4 	ldr	r0, [sp, #244]
  5ab8a8:	e3a08001 	mov	r8, #1	; 0x1
  5ab8ac:	e59d10f0 	ldr	r1, [sp, #240]
  5ab8b0:	eb0f6cc3 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5ab8b4:	e59d2014 	ldr	r2, [sp, #20]
  5ab8b8:	e796a002 	ldr	sl, [r6, r2]
  5ab8bc:	e59a3000 	ldr	r3, [sl]
  5ab8c0:	e3130001 	tst	r3, #1	; 0x1
  5ab8c4:	1affffac 	bne	5ab77c <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0x46c>
  5ab8c8:	e1a0000a 	mov	r0, sl
  5ab8cc:	ebf71579 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  5ab8d0:	e3500000 	cmp	r0, #0	; 0x0
  5ab8d4:	0affffa8 	beq	5ab77c <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0x46c>
  5ab8d8:	e59d3004 	ldr	r3, [sp, #4]
  5ab8dc:	e796b003 	ldr	fp, [r6, r3]
  5ab8e0:	e1a0000b 	mov	r0, fp
  5ab8e4:	ebfa7dc6 	bl	44b004 <_ZN13WeaponManagerC1Ev>
  5ab8e8:	e1a0000a 	mov	r0, sl
  5ab8ec:	ebf7161f 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  5ab8f0:	e59f3624 	ldr	r3, [pc, #1572]	; 5abf1c <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0xc0c>
  5ab8f4:	e1a0000b 	mov	r0, fp
  5ab8f8:	e7961003 	ldr	r1, [r6, r3]
  5ab8fc:	e59f361c 	ldr	r3, [pc, #1564]	; 5abf20 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0xc10>
  5ab900:	e7962003 	ldr	r2, [r6, r3]
  5ab904:	ebf71445 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  5ab908:	eaffff9b 	b	5ab77c <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0x46c>
  5ab90c:	e59f15e4 	ldr	r1, [pc, #1508]	; 5abef8 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0xbe8>
  5ab910:	e59d00a8 	ldr	r0, [sp, #168]
  5ab914:	e08f1001 	add	r1, pc, r1
  5ab918:	e1500001 	cmp	r0, r1
  5ab91c:	e240300c 	sub	r3, r0, #12	; 0xc
  5ab920:	e510200c 	ldr	r2, [r0, #-12]
  5ab924:	8a000005 	bhi	5ab940 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0x630>
  5ab928:	e080c002 	add	ip, r0, r2
  5ab92c:	e15c0001 	cmp	ip, r1
  5ab930:	3a000002 	bcc	5ab940 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0x630>
  5ab934:	e593c008 	ldr	ip, [r3, #8]
  5ab938:	e35c0000 	cmp	ip, #0	; 0x0
  5ab93c:	da000187 	ble	5abf60 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0xc50>
  5ab940:	e3a03009 	mov	r3, #9	; 0x9
  5ab944:	e28d00a8 	add	r0, sp, #168	; 0xa8
  5ab948:	e3a01000 	mov	r1, #0	; 0x0
  5ab94c:	ebfaa18b 	bl	453f80 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE9_M_mutateEjjj>
  5ab950:	e59f15a4 	ldr	r1, [pc, #1444]	; 5abefc <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0xbec>
  5ab954:	e3a02009 	mov	r2, #9	; 0x9
  5ab958:	e59d00a8 	ldr	r0, [sp, #168]
  5ab95c:	e08f1001 	add	r1, pc, r1
  5ab960:	ebf71593 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  5ab964:	e1a00007 	mov	r0, r7
  5ab968:	ebfa796a 	bl	449f18 <_ZNK6Weapon9isGrenadeEv>
  5ab96c:	e3500000 	cmp	r0, #0	; 0x0
  5ab970:	0afffedc 	beq	5ab4e8 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0x1d8>
  5ab974:	e59d1014 	ldr	r1, [sp, #20]
  5ab978:	e7968001 	ldr	r8, [r6, r1]
  5ab97c:	e5983000 	ldr	r3, [r8]
  5ab980:	e3130001 	tst	r3, #1	; 0x1
  5ab984:	0a000129 	beq	5abe30 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0xb20>
  5ab988:	e59d000c 	ldr	r0, [sp, #12]
  5ab98c:	e3a02004 	mov	r2, #4	; 0x4
  5ab990:	e59d1004 	ldr	r1, [sp, #4]
  5ab994:	e7963000 	ldr	r3, [r6, r0]
  5ab998:	e7960001 	ldr	r0, [r6, r1]
  5ab99c:	e5931000 	ldr	r1, [r3]
  5ab9a0:	ebfa875b 	bl	44d714 <_ZNK13WeaponManager16getWeaponOfClassEP9Characteri>
  5ab9a4:	e1570000 	cmp	r7, r0
  5ab9a8:	1afffece 	bne	5ab4e8 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0x1d8>
  5ab9ac:	e59f154c 	ldr	r1, [pc, #1356]	; 5abf00 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0xbf0>
  5ab9b0:	e59d00a8 	ldr	r0, [sp, #168]
  5ab9b4:	e08f1001 	add	r1, pc, r1
  5ab9b8:	e1500001 	cmp	r0, r1
  5ab9bc:	e240c00c 	sub	ip, r0, #12	; 0xc
  5ab9c0:	e510200c 	ldr	r2, [r0, #-12]
  5ab9c4:	8a000005 	bhi	5ab9e0 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0x6d0>
  5ab9c8:	e0803002 	add	r3, r0, r2
  5ab9cc:	e1530001 	cmp	r3, r1
  5ab9d0:	3a000002 	bcc	5ab9e0 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0x6d0>
  5ab9d4:	e59c3008 	ldr	r3, [ip, #8]
  5ab9d8:	e3530000 	cmp	r3, #0	; 0x0
  5ab9dc:	da000128 	ble	5abe84 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0xb74>
  5ab9e0:	e28d00a8 	add	r0, sp, #168	; 0xa8
  5ab9e4:	e3a01000 	mov	r1, #0	; 0x0
  5ab9e8:	e3a03008 	mov	r3, #8	; 0x8
  5ab9ec:	ebfaa163 	bl	453f80 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE9_M_mutateEjjj>
  5ab9f0:	e59f150c 	ldr	r1, [pc, #1292]	; 5abf04 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0xbf4>
  5ab9f4:	e59d00a8 	ldr	r0, [sp, #168]
  5ab9f8:	e3a02008 	mov	r2, #8	; 0x8
  5ab9fc:	e08f1001 	add	r1, pc, r1
  5aba00:	ebf7156b 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  5aba04:	eafffec2 	b	5ab514 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0x204>
  5aba08:	e3530f5f 	cmp	r3, #380	; 0x17c
  5aba0c:	ca000010 	bgt	5aba54 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0x744>
  5aba10:	e300217b 	movw	r2, #379	; 0x17b
  5aba14:	e1530002 	cmp	r3, r2
  5aba18:	aa0000d3 	bge	5abd6c <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0xa5c>
  5aba1c:	e3002135 	movw	r2, #309	; 0x135
  5aba20:	e1530002 	cmp	r3, r2
  5aba24:	0a000016 	beq	5aba84 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0x774>
  5aba28:	ca000171 	bgt	5abff4 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0xce4>
  5aba2c:	e3002126 	movw	r2, #294	; 0x126
  5aba30:	e1530002 	cmp	r3, r2
  5aba34:	0affff1e 	beq	5ab6b4 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0x3a4>
  5aba38:	e300212d 	movw	r2, #301	; 0x12d
  5aba3c:	e1530002 	cmp	r3, r2
  5aba40:	0affff1b 	beq	5ab6b4 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0x3a4>
  5aba44:	e3530f43 	cmp	r3, #268	; 0x10c
  5aba48:	0a000052 	beq	5abb98 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0x888>
  5aba4c:	e3a08000 	mov	r8, #0	; 0x0
  5aba50:	eaffff44 	b	5ab768 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0x458>
  5aba54:	e3530e1a 	cmp	r3, #416	; 0x1a0
  5aba58:	0affff15 	beq	5ab6b4 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0x3a4>
  5aba5c:	ca00014e 	bgt	5abf9c <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0xc8c>
  5aba60:	e3002191 	movw	r2, #401	; 0x191
  5aba64:	e1530002 	cmp	r3, r2
  5aba68:	0affff11 	beq	5ab6b4 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0x3a4>
  5aba6c:	e300219a 	movw	r2, #410	; 0x19a
  5aba70:	e1530002 	cmp	r3, r2
  5aba74:	0affff0e 	beq	5ab6b4 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0x3a4>
  5aba78:	e300218e 	movw	r2, #398	; 0x18e
  5aba7c:	e1530002 	cmp	r3, r2
  5aba80:	1afffff1 	bne	5aba4c <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0x73c>
  5aba84:	e5953000 	ldr	r3, [r5]
  5aba88:	e28d8e11 	add	r8, sp, #272	; 0x110
  5aba8c:	e1a00008 	mov	r0, r8
  5aba90:	e3a01008 	mov	r1, #8	; 0x8
  5aba94:	e28d707c 	add	r7, sp, #124	; 0x7c
  5aba98:	e593a01c 	ldr	sl, [r3, #28]
  5aba9c:	e3a03001 	mov	r3, #1	; 0x1
  5abaa0:	e5cd3110 	strb	r3, [sp, #272]
  5abaa4:	e3a03000 	mov	r3, #0	; 0x0
  5abaa8:	e5cd3111 	strb	r3, [sp, #273]
  5abaac:	eb0f6cdd 	bl	986e28 <_ZN7gameswf6String6resizeEi>
  5abab0:	e5dd1110 	ldrb	r1, [sp, #272]
  5abab4:	e59f244c 	ldr	r2, [pc, #1100]	; 5abf08 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0xbf8>
  5abab8:	e6af3071 	sxtb	r3, r1
  5ababc:	e08f2002 	add	r2, pc, r2
  5abac0:	e3730001 	cmn	r3, #1	; 0x1
  5abac4:	e3a01009 	mov	r1, #9	; 0x9
  5abac8:	12880001 	addne	r0, r8, #1	; 0x1
  5abacc:	059d011c 	ldreq	r0, [sp, #284]
  5abad0:	eb0f7a36 	bl	98a3b0 <_ZN7gameswf8Strcpy_sEPcjPKc>
  5abad4:	ed9f7bf9 	vldr	d7, [pc, #996]	; 5abec0 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0xbb0>
  5abad8:	e59d3120 	ldr	r3, [sp, #288]
  5abadc:	e3e02000 	mvn	r2, #0	; 0x0
  5abae0:	e287c004 	add	ip, r7, #4	; 0x4
  5abae4:	ed8d7b28 	vstr	d7, [sp, #160]
  5abae8:	e7d73012 	bfi	r3, r2, #0, #24
  5abaec:	e8990003 	ldm	r9, {r0, r1}
  5abaf0:	e1a02c23 	lsr	r2, r3, #24
  5abaf4:	e58d3120 	str	r3, [sp, #288]
  5abaf8:	e7c0201f 	bfc	r2, #0, #1
  5abafc:	e3a03002 	mov	r3, #2	; 0x2
  5abb00:	e5cd2123 	strb	r2, [sp, #291]
  5abb04:	e1a02007 	mov	r2, r7
  5abb08:	e88c0003 	stm	ip, {r0, r1}
  5abb0c:	e1a01008 	mov	r1, r8
  5abb10:	e5cd307c 	strb	r3, [sp, #124]
  5abb14:	e1a00005 	mov	r0, r5
  5abb18:	e3a03000 	mov	r3, #0	; 0x0
  5abb1c:	e5cd307d 	strb	r3, [sp, #125]
  5abb20:	e12fff3a 	blx	sl
  5abb24:	e1a00007 	mov	r0, r7
  5abb28:	eb11b366 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5abb2c:	e5dd2110 	ldrb	r2, [sp, #272]
  5abb30:	e6af3072 	sxtb	r3, r2
  5abb34:	e3730001 	cmn	r3, #1	; 0x1
  5abb38:	1a000002 	bne	5abb48 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0x838>
  5abb3c:	e59d011c 	ldr	r0, [sp, #284]
  5abb40:	e59d1118 	ldr	r1, [sp, #280]
  5abb44:	eb0f6c1e 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5abb48:	e1a00005 	mov	r0, r5
  5abb4c:	e28d7034 	add	r7, sp, #52	; 0x34
  5abb50:	e58d5038 	str	r5, [sp, #56]
  5abb54:	e3a03005 	mov	r3, #5	; 0x5
  5abb58:	e5cd3034 	strb	r3, [sp, #52]
  5abb5c:	e3a03000 	mov	r3, #0	; 0x0
  5abb60:	e5cd3035 	strb	r3, [sp, #53]
  5abb64:	eb0f784b 	bl	989c98 <_ZNK7gameswf10RefCounted6addRefEv>
  5abb68:	e59d0024 	ldr	r0, [sp, #36]
  5abb6c:	e1a01007 	mov	r1, r7
  5abb70:	eb0f4d7e 	bl	97f170 <_ZN7gameswf7ASArray4pushERKNS_7ASValueE>
  5abb74:	e1a00007 	mov	r0, r7
  5abb78:	eb11b352 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5abb7c:	eaffff36 	b	5ab85c <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0x54c>
  5abb80:	e59d0130 	ldr	r0, [sp, #304]
  5abb84:	e59d112c 	ldr	r1, [sp, #300]
  5abb88:	eb0f6c0d 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5abb8c:	e5973050 	ldr	r3, [r7, #80]
  5abb90:	e35300f8 	cmp	r3, #248	; 0xf8
  5abb94:	1afffeba 	bne	5ab684 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0x374>
  5abb98:	e5953000 	ldr	r3, [r5]
  5abb9c:	e28da0d4 	add	sl, sp, #212	; 0xd4
  5abba0:	e1a0000a 	mov	r0, sl
  5abba4:	e3a01008 	mov	r1, #8	; 0x8
  5abba8:	e28d8058 	add	r8, sp, #88	; 0x58
  5abbac:	e593b01c 	ldr	fp, [r3, #28]
  5abbb0:	e3a03001 	mov	r3, #1	; 0x1
  5abbb4:	e5cd30d4 	strb	r3, [sp, #212]
  5abbb8:	e3a03000 	mov	r3, #0	; 0x0
  5abbbc:	e5cd30d5 	strb	r3, [sp, #213]
  5abbc0:	eb0f6c98 	bl	986e28 <_ZN7gameswf6String6resizeEi>
  5abbc4:	e1dd3dd4 	ldrsb	r3, [sp, #212]
  5abbc8:	e3a01009 	mov	r1, #9	; 0x9
  5abbcc:	e59f2338 	ldr	r2, [pc, #824]	; 5abf0c <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0xbfc>
  5abbd0:	e3730001 	cmn	r3, #1	; 0x1
  5abbd4:	128a0001 	addne	r0, sl, #1	; 0x1
  5abbd8:	e08f2002 	add	r2, pc, r2
  5abbdc:	059d00e0 	ldreq	r0, [sp, #224]
  5abbe0:	eb0f79f2 	bl	98a3b0 <_ZN7gameswf8Strcpy_sEPcjPKc>
  5abbe4:	eeb07b08 	fconstd	d7, #8
  5abbe8:	e59d30e4 	ldr	r3, [sp, #228]
  5abbec:	e3e01000 	mvn	r1, #0	; 0x0
  5abbf0:	e288c004 	add	ip, r8, #4	; 0x4
  5abbf4:	e1a02008 	mov	r2, r8
  5abbf8:	e7d73011 	bfi	r3, r1, #0, #24
  5abbfc:	e58d30e4 	str	r3, [sp, #228]
  5abc00:	e3a01002 	mov	r1, #2	; 0x2
  5abc04:	e5cd1058 	strb	r1, [sp, #88]
  5abc08:	e1a03c23 	lsr	r3, r3, #24
  5abc0c:	e3a01000 	mov	r1, #0	; 0x0
  5abc10:	e7c0301f 	bfc	r3, #0, #1
  5abc14:	e5cd1059 	strb	r1, [sp, #89]
  5abc18:	e5cd30e7 	strb	r3, [sp, #231]
  5abc1c:	ed8d7b28 	vstr	d7, [sp, #160]
  5abc20:	e8990003 	ldm	r9, {r0, r1}
  5abc24:	e88c0003 	stm	ip, {r0, r1}
  5abc28:	e1a0100a 	mov	r1, sl
  5abc2c:	e1a00005 	mov	r0, r5
  5abc30:	e12fff3b 	blx	fp
  5abc34:	e1a00008 	mov	r0, r8
  5abc38:	eb11b322 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5abc3c:	e1dd3dd4 	ldrsb	r3, [sp, #212]
  5abc40:	e3730001 	cmn	r3, #1	; 0x1
  5abc44:	1afffec6 	bne	5ab764 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0x454>
  5abc48:	e59d00e0 	ldr	r0, [sp, #224]
  5abc4c:	e3a08001 	mov	r8, #1	; 0x1
  5abc50:	e59d10dc 	ldr	r1, [sp, #220]
  5abc54:	eb0f6bda 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5abc58:	eafffec2 	b	5ab768 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0x458>
  5abc5c:	e59d0144 	ldr	r0, [sp, #324]
  5abc60:	e59d1140 	ldr	r1, [sp, #320]
  5abc64:	eb0f6bd6 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5abc68:	eafffe53 	b	5ab5bc <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0x2ac>
  5abc6c:	e35300c8 	cmp	r3, #200	; 0xc8
  5abc70:	0afffe8f 	beq	5ab6b4 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0x3a4>
  5abc74:	ca000036 	bgt	5abd54 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0xa44>
  5abc78:	e35300c2 	cmp	r3, #194	; 0xc2
  5abc7c:	0a000003 	beq	5abc90 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0x980>
  5abc80:	baffff71 	blt	5aba4c <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0x73c>
  5abc84:	e24330c4 	sub	r3, r3, #196	; 0xc4
  5abc88:	e3530001 	cmp	r3, #1	; 0x1
  5abc8c:	8affff6e 	bhi	5aba4c <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0x73c>
  5abc90:	e5953000 	ldr	r3, [r5]
  5abc94:	e28da0fc 	add	sl, sp, #252	; 0xfc
  5abc98:	e1a0000a 	mov	r0, sl
  5abc9c:	e3a01008 	mov	r1, #8	; 0x8
  5abca0:	e28d8070 	add	r8, sp, #112	; 0x70
  5abca4:	e593b01c 	ldr	fp, [r3, #28]
  5abca8:	e3a03001 	mov	r3, #1	; 0x1
  5abcac:	e5cd30fc 	strb	r3, [sp, #252]
  5abcb0:	e3a03000 	mov	r3, #0	; 0x0
  5abcb4:	e5cd30fd 	strb	r3, [sp, #253]
  5abcb8:	eb0f6c5a 	bl	986e28 <_ZN7gameswf6String6resizeEi>
  5abcbc:	e1dd3fdc 	ldrsb	r3, [sp, #252]
  5abcc0:	e3a01009 	mov	r1, #9	; 0x9
  5abcc4:	e59f2244 	ldr	r2, [pc, #580]	; 5abf10 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0xc00>
  5abcc8:	e3730001 	cmn	r3, #1	; 0x1
  5abccc:	128a0001 	addne	r0, sl, #1	; 0x1
  5abcd0:	e08f2002 	add	r2, pc, r2
  5abcd4:	059d0108 	ldreq	r0, [sp, #264]
  5abcd8:	eb0f79b4 	bl	98a3b0 <_ZN7gameswf8Strcpy_sEPcjPKc>
  5abcdc:	eeb77b00 	fconstd	d7, #112
  5abce0:	e59d310c 	ldr	r3, [sp, #268]
  5abce4:	e3e01000 	mvn	r1, #0	; 0x0
  5abce8:	e288c004 	add	ip, r8, #4	; 0x4
  5abcec:	e1a02008 	mov	r2, r8
  5abcf0:	e7d73011 	bfi	r3, r1, #0, #24
  5abcf4:	e58d310c 	str	r3, [sp, #268]
  5abcf8:	e3a01002 	mov	r1, #2	; 0x2
  5abcfc:	e5cd1070 	strb	r1, [sp, #112]
  5abd00:	e1a03c23 	lsr	r3, r3, #24
  5abd04:	e3a01000 	mov	r1, #0	; 0x0
  5abd08:	e7c0301f 	bfc	r3, #0, #1
  5abd0c:	e5cd1071 	strb	r1, [sp, #113]
  5abd10:	e5cd310f 	strb	r3, [sp, #271]
  5abd14:	ed8d7b28 	vstr	d7, [sp, #160]
  5abd18:	e8990003 	ldm	r9, {r0, r1}
  5abd1c:	e88c0003 	stm	ip, {r0, r1}
  5abd20:	e1a0100a 	mov	r1, sl
  5abd24:	e1a00005 	mov	r0, r5
  5abd28:	e12fff3b 	blx	fp
  5abd2c:	e1a00008 	mov	r0, r8
  5abd30:	eb11b2e4 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5abd34:	e1dd3fdc 	ldrsb	r3, [sp, #252]
  5abd38:	e3730001 	cmn	r3, #1	; 0x1
  5abd3c:	1afffe88 	bne	5ab764 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0x454>
  5abd40:	e59d0108 	ldr	r0, [sp, #264]
  5abd44:	e3a08001 	mov	r8, #1	; 0x1
  5abd48:	e59d1104 	ldr	r1, [sp, #260]
  5abd4c:	eb0f6b9c 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5abd50:	eafffe84 	b	5ab768 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0x458>
  5abd54:	e35300ca 	cmp	r3, #202	; 0xca
  5abd58:	baffff3b 	blt	5aba4c <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0x73c>
  5abd5c:	e35300cb 	cmp	r3, #203	; 0xcb
  5abd60:	daffffca 	ble	5abc90 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0x980>
  5abd64:	e35300f5 	cmp	r3, #245	; 0xf5
  5abd68:	1affff37 	bne	5aba4c <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0x73c>
  5abd6c:	e5953000 	ldr	r3, [r5]
  5abd70:	e28da0c0 	add	sl, sp, #192	; 0xc0
  5abd74:	e1a0000a 	mov	r0, sl
  5abd78:	e3a01008 	mov	r1, #8	; 0x8
  5abd7c:	e28d804c 	add	r8, sp, #76	; 0x4c
  5abd80:	e593b01c 	ldr	fp, [r3, #28]
  5abd84:	e3a03001 	mov	r3, #1	; 0x1
  5abd88:	e5cd30c0 	strb	r3, [sp, #192]
  5abd8c:	e3a03000 	mov	r3, #0	; 0x0
  5abd90:	e5cd30c1 	strb	r3, [sp, #193]
  5abd94:	eb0f6c23 	bl	986e28 <_ZN7gameswf6String6resizeEi>
  5abd98:	e1dd3cd0 	ldrsb	r3, [sp, #192]
  5abd9c:	e3a01009 	mov	r1, #9	; 0x9
  5abda0:	e59f216c 	ldr	r2, [pc, #364]	; 5abf14 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0xc04>
  5abda4:	e3730001 	cmn	r3, #1	; 0x1
  5abda8:	128a0001 	addne	r0, sl, #1	; 0x1
  5abdac:	e08f2002 	add	r2, pc, r2
  5abdb0:	059d00cc 	ldreq	r0, [sp, #204]
  5abdb4:	eb0f797d 	bl	98a3b0 <_ZN7gameswf8Strcpy_sEPcjPKc>
  5abdb8:	eeb17b00 	fconstd	d7, #16
  5abdbc:	e59d30d0 	ldr	r3, [sp, #208]
  5abdc0:	e3e01000 	mvn	r1, #0	; 0x0
  5abdc4:	e288c004 	add	ip, r8, #4	; 0x4
  5abdc8:	e1a02008 	mov	r2, r8
  5abdcc:	e7d73011 	bfi	r3, r1, #0, #24
  5abdd0:	e58d30d0 	str	r3, [sp, #208]
  5abdd4:	e3a01002 	mov	r1, #2	; 0x2
  5abdd8:	e5cd104c 	strb	r1, [sp, #76]
  5abddc:	e1a03c23 	lsr	r3, r3, #24
  5abde0:	e3a01000 	mov	r1, #0	; 0x0
  5abde4:	e7c0301f 	bfc	r3, #0, #1
  5abde8:	e5cd104d 	strb	r1, [sp, #77]
  5abdec:	e5cd30d3 	strb	r3, [sp, #211]
  5abdf0:	ed8d7b28 	vstr	d7, [sp, #160]
  5abdf4:	e8990003 	ldm	r9, {r0, r1}
  5abdf8:	e88c0003 	stm	ip, {r0, r1}
  5abdfc:	e1a0100a 	mov	r1, sl
  5abe00:	e1a00005 	mov	r0, r5
  5abe04:	e12fff3b 	blx	fp
  5abe08:	e1a00008 	mov	r0, r8
  5abe0c:	eb11b2ad 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5abe10:	e1dd3cd0 	ldrsb	r3, [sp, #192]
  5abe14:	e3730001 	cmn	r3, #1	; 0x1
  5abe18:	1afffe51 	bne	5ab764 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0x454>
  5abe1c:	e59d00cc 	ldr	r0, [sp, #204]
  5abe20:	e3a08001 	mov	r8, #1	; 0x1
  5abe24:	e59d10c8 	ldr	r1, [sp, #200]
  5abe28:	eb0f6b65 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5abe2c:	eafffe4d 	b	5ab768 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0x458>
  5abe30:	e1a00008 	mov	r0, r8
  5abe34:	ebf7141f 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  5abe38:	e3500000 	cmp	r0, #0	; 0x0
  5abe3c:	0afffed1 	beq	5ab988 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0x678>
  5abe40:	e59d2004 	ldr	r2, [sp, #4]
  5abe44:	e796a002 	ldr	sl, [r6, r2]
  5abe48:	e1a0000a 	mov	r0, sl
  5abe4c:	ebfa7c6c 	bl	44b004 <_ZN13WeaponManagerC1Ev>
  5abe50:	e1a00008 	mov	r0, r8
  5abe54:	ebf714c5 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  5abe58:	e59f30bc 	ldr	r3, [pc, #188]	; 5abf1c <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0xc0c>
  5abe5c:	e1a0000a 	mov	r0, sl
  5abe60:	e7961003 	ldr	r1, [r6, r3]
  5abe64:	e59f30b4 	ldr	r3, [pc, #180]	; 5abf20 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0xc10>
  5abe68:	e7962003 	ldr	r2, [r6, r3]
  5abe6c:	ebf712eb 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  5abe70:	eafffec4 	b	5ab988 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0x678>
  5abe74:	e28d00a8 	add	r0, sp, #168	; 0xa8
  5abe78:	e59d102c 	ldr	r1, [sp, #44]
  5abe7c:	ebf9287d 	bl	3f6078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEaSEPKc>
  5abe80:	eafffda3 	b	5ab514 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0x204>
  5abe84:	e0603001 	rsb	r3, r0, r1
  5abe88:	e3530007 	cmp	r3, #7	; 0x7
  5abe8c:	8a000001 	bhi	5abe98 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0xb88>
  5abe90:	e3530000 	cmp	r3, #0	; 0x0
  5abe94:	0a000003 	beq	5abea8 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0xb98>
  5abe98:	e3a02008 	mov	r2, #8	; 0x8
  5abe9c:	ebf71444 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  5abea0:	e59dc0a8 	ldr	ip, [sp, #168]
  5abea4:	e24cc00c 	sub	ip, ip, #12	; 0xc
  5abea8:	e3a03000 	mov	r3, #0	; 0x0
  5abeac:	e5cc3014 	strb	r3, [ip, #20]
  5abeb0:	e58c3008 	str	r3, [ip, #8]
  5abeb4:	e3a03008 	mov	r3, #8	; 0x8
  5abeb8:	e58c3000 	str	r3, [ip]
  5abebc:	eafffd94 	b	5ab514 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0x204>
  5abec0:	00000000 	.word	0x00000000
  5abec4:	00000000 	.word	0x00000000
  5abec8:	008da180 	.word	0x008da180
  5abecc:	00004038 	.word	0x00004038
  5abed0:	00003748 	.word	0x00003748
  5abed4:	000021d8 	.word	0x000021d8
  5abed8:	007a4cd4 	.word	0x007a4cd4
  5abedc:	000041b8 	.word	0x000041b8
  5abee0:	007a4cc8 	.word	0x007a4cc8
  5abee4:	00802d58 	.word	0x00802d58
  5abee8:	007a3ae0 	.word	0x007a3ae0
  5abeec:	007a4c2c 	.word	0x007a4c2c
  5abef0:	007a4be4 	.word	0x007a4be4
  5abef4:	00805590 	.word	0x00805590
  5abef8:	007f4ac8 	.word	0x007f4ac8
  5abefc:	007f4a80 	.word	0x007f4a80
  5abf00:	007a470c 	.word	0x007a470c
  5abf04:	007a46c4 	.word	0x007a46c4
  5abf08:	008051c8 	.word	0x008051c8
  5abf0c:	008050ac 	.word	0x008050ac
  5abf10:	00804fb4 	.word	0x00804fb4
  5abf14:	00804ed8 	.word	0x00804ed8
  5abf18:	000020f0 	.word	0x000020f0
  5abf1c:	00001e00 	.word	0x00001e00
  5abf20:	00001838 	.word	0x00001838
  5abf24:	e0602001 	rsb	r2, r0, r1
  5abf28:	e352000a 	cmp	r2, #10	; 0xa
  5abf2c:	8a000001 	bhi	5abf38 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0xc28>
  5abf30:	e3520000 	cmp	r2, #0	; 0x0
  5abf34:	0a000003 	beq	5abf48 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0xc38>
  5abf38:	e3a0200b 	mov	r2, #11	; 0xb
  5abf3c:	ebf7141c 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  5abf40:	e59d30a8 	ldr	r3, [sp, #168]
  5abf44:	e243300c 	sub	r3, r3, #12	; 0xc
  5abf48:	e3a02000 	mov	r2, #0	; 0x0
  5abf4c:	e5c32017 	strb	r2, [r3, #23]
  5abf50:	e5832008 	str	r2, [r3, #8]
  5abf54:	e3a0200b 	mov	r2, #11	; 0xb
  5abf58:	e5832000 	str	r2, [r3]
  5abf5c:	eafffd5d 	b	5ab4d8 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0x1c8>
  5abf60:	e0602001 	rsb	r2, r0, r1
  5abf64:	e3520008 	cmp	r2, #8	; 0x8
  5abf68:	8a000001 	bhi	5abf74 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0xc64>
  5abf6c:	e3520000 	cmp	r2, #0	; 0x0
  5abf70:	0a000003 	beq	5abf84 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0xc74>
  5abf74:	e3a02009 	mov	r2, #9	; 0x9
  5abf78:	ebf7140d 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  5abf7c:	e59d30a8 	ldr	r3, [sp, #168]
  5abf80:	e243300c 	sub	r3, r3, #12	; 0xc
  5abf84:	e3a02000 	mov	r2, #0	; 0x0
  5abf88:	e5c32015 	strb	r2, [r3, #21]
  5abf8c:	e5832008 	str	r2, [r3, #8]
  5abf90:	e3a02009 	mov	r2, #9	; 0x9
  5abf94:	e5832000 	str	r2, [r3]
  5abf98:	eafffd4e 	b	5ab4d8 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0x1c8>
  5abf9c:	e30021fa 	movw	r2, #506	; 0x1fa
  5abfa0:	e1530002 	cmp	r3, r2
  5abfa4:	bafffea8 	blt	5aba4c <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0x73c>
  5abfa8:	e3530f7f 	cmp	r3, #508	; 0x1fc
  5abfac:	baffff37 	blt	5abc90 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0x980>
  5abfb0:	e3002207 	movw	r2, #519	; 0x207
  5abfb4:	e1530002 	cmp	r3, r2
  5abfb8:	0affff34 	beq	5abc90 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0x980>
  5abfbc:	e3a08000 	mov	r8, #0	; 0x0
  5abfc0:	eafffde8 	b	5ab768 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0x458>
  5abfc4:	e59d00b8 	ldr	r0, [sp, #184]
  5abfc8:	e59d10b4 	ldr	r1, [sp, #180]
  5abfcc:	eb0f6afc 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5abfd0:	eafffe1f 	b	5ab854 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0x544>
  5abfd4:	e3530050 	cmp	r3, #80	; 0x50
  5abfd8:	0afffea9 	beq	5aba84 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0x774>
  5abfdc:	e35300ae 	cmp	r3, #174	; 0xae
  5abfe0:	0afffdb3 	beq	5ab6b4 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0x3a4>
  5abfe4:	e3530033 	cmp	r3, #51	; 0x33
  5abfe8:	0affff28 	beq	5abc90 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0x980>
  5abfec:	e3a08000 	mov	r8, #0	; 0x0
  5abff0:	eafffddc 	b	5ab768 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0x458>
  5abff4:	e3002146 	movw	r2, #326	; 0x146
  5abff8:	e1530002 	cmp	r3, r2
  5abffc:	0afffee5 	beq	5abb98 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0x888>
  5ac000:	e300214d 	movw	r2, #333	; 0x14d
  5ac004:	e1530002 	cmp	r3, r2
  5ac008:	0afffe9d 	beq	5aba84 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0x774>
  5ac00c:	e3002141 	movw	r2, #321	; 0x141
  5ac010:	e1530002 	cmp	r3, r2
  5ac014:	0affff54 	beq	5abd6c <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0xa5c>
  5ac018:	e3a08000 	mov	r8, #0	; 0x0
  5ac01c:	eafffdd1 	b	5ab768 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0x458>
  5ac020:	e3530008 	cmp	r3, #8	; 0x8
  5ac024:	0afffe96 	beq	5aba84 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0x774>
  5ac028:	e3a08000 	mov	r8, #0	; 0x0
  5ac02c:	eafffdcd 	b	5ab768 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0x458>
  5ac030:	e1a00005 	mov	r0, r5
  5ac034:	ebf7139f 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  5ac038:	e3500000 	cmp	r0, #0	; 0x0
  5ac03c:	1a00000e 	bne	5ac07c <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0xd6c>
  5ac040:	e51f0130 	ldr	r0, [pc, #-304]	; 5abf18 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0xc08>
  5ac044:	e58d0004 	str	r0, [sp, #4]
  5ac048:	eafffcd7 	b	5ab3ac <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0x9c>
  5ac04c:	ebfa7732 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  5ac050:	e3700001 	cmn	r0, #1	; 0x1
  5ac054:	e1a01000 	mov	r1, r0
  5ac058:	0afffccb 	beq	5ab38c <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0x7c>
  5ac05c:	e1a00005 	mov	r0, r5
  5ac060:	e3a02001 	mov	r2, #1	; 0x1
  5ac064:	ebfc20d5 	bl	4b43c0 <_ZN6Player9addWeaponEib>
  5ac068:	eafffcc7 	b	5ab38c <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0x7c>
  5ac06c:	ebf8738a 	bl	3c8e9c <_ZN16GSWeaponShopMenu8exitShopEv>
  5ac070:	e1a00005 	mov	r0, r5
  5ac074:	ebf8735f 	bl	3c8df8 <_ZN16GSWeaponShopMenu17clearSelectedItemEv>
  5ac078:	eafffcb5 	b	5ab354 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0x44>
  5ac07c:	e51f116c 	ldr	r1, [pc, #-364]	; 5abf18 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0xc08>
  5ac080:	e7967001 	ldr	r7, [r6, r1]
  5ac084:	e58d1004 	str	r1, [sp, #4]
  5ac088:	e1a00007 	mov	r0, r7
  5ac08c:	ebfa7bdc 	bl	44b004 <_ZN13WeaponManagerC1Ev>
  5ac090:	e1a00005 	mov	r0, r5
  5ac094:	ebf71435 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  5ac098:	e51f3184 	ldr	r3, [pc, #-388]	; 5abf1c <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0xc0c>
  5ac09c:	e1a00007 	mov	r0, r7
  5ac0a0:	e7961003 	ldr	r1, [r6, r3]
  5ac0a4:	e51f318c 	ldr	r3, [pc, #-396]	; 5abf20 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0xc10>
  5ac0a8:	e7962003 	ldr	r2, [r6, r3]
  5ac0ac:	ebf7125b 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  5ac0b0:	eafffcbd 	b	5ab3ac <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0x9c>
  5ac0b4:	e2850008 	add	r0, r5, #8	; 0x8
  5ac0b8:	e3e01000 	mvn	r1, #0	; 0x0
  5ac0bc:	eb1b5f87 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5ac0c0:	e3500000 	cmp	r0, #0	; 0x0
  5ac0c4:	cafffdea 	bgt	5ab874 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0x564>
  5ac0c8:	e1a00005 	mov	r0, r5
  5ac0cc:	e3a01000 	mov	r1, #0	; 0x0
  5ac0d0:	ebf780aa 	bl	38c380 <_Z10CustomFreePvi>
  5ac0d4:	eafffde6 	b	5ab874 <_Z24NativeGetWeaponEquipInfoRKN7gameswf12FunctionCallE+0x564>
  5ac0d8:	ebf71253 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
