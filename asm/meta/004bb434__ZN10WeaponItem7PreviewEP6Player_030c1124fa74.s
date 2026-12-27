/* _ZN10WeaponItem7PreviewEP6Player
 * WeaponItem::Preview(Player*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17121
 * Address: 0x004bb434  Size: 0x510
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponItem
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 17121
 * Status: analysis listing
 */

004bb434 <_ZN10WeaponItem7PreviewEP6Player>:
  4bb434:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4bb438:	ed2d8b02 	vstmdb	sp!, {d8}
  4bb43c:	e5903038 	ldr	r3, [r0, #56]
  4bb440:	e59f54e8 	ldr	r5, [pc, #1256]	; 4bb930 <_ZN10WeaponItem7PreviewEP6Player+0x4fc>
  4bb444:	e1a04000 	mov	r4, r0
  4bb448:	e3730001 	cmn	r3, #1	; 0x1
  4bb44c:	e24dd030 	sub	sp, sp, #48	; 0x30
  4bb450:	e08f5005 	add	r5, pc, r5
  4bb454:	e5900048 	ldr	r0, [r0, #72]
  4bb458:	0a000002 	beq	4bb468 <_ZN10WeaponItem7PreviewEP6Player+0x34>
  4bb45c:	ebfb5670 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  4bb460:	e5941038 	ldr	r1, [r4, #56]
  4bb464:	ebfe489c 	bl	44d6dc <_ZN13WeaponManager23getMetatypeFromAmmoTypeEi>
  4bb468:	e35000f5 	cmp	r0, #245	; 0xf5
  4bb46c:	0a0000ee 	beq	4bb82c <_ZN10WeaponItem7PreviewEP6Player+0x3f8>
  4bb470:	da000011 	ble	4bb4bc <_ZN10WeaponItem7PreviewEP6Player+0x88>
  4bb474:	e3500e15 	cmp	r0, #336	; 0x150
  4bb478:	0a00003a 	beq	4bb568 <_ZN10WeaponItem7PreviewEP6Player+0x134>
  4bb47c:	da00001d 	ble	4bb4f8 <_ZN10WeaponItem7PreviewEP6Player+0xc4>
  4bb480:	e300319a 	movw	r3, #410	; 0x19a
  4bb484:	e1500003 	cmp	r0, r3
  4bb488:	0a0000cd 	beq	4bb7c4 <_ZN10WeaponItem7PreviewEP6Player+0x390>
  4bb48c:	da0000bb 	ble	4bb780 <_ZN10WeaponItem7PreviewEP6Player+0x34c>
  4bb490:	e30031fb 	movw	r3, #507	; 0x1fb
  4bb494:	e1500003 	cmp	r0, r3
  4bb498:	0a0000d1 	beq	4bb7e4 <_ZN10WeaponItem7PreviewEP6Player+0x3b0>
  4bb49c:	ca000110 	bgt	4bb8e4 <_ZN10WeaponItem7PreviewEP6Player+0x4b0>
  4bb4a0:	e3500e1a 	cmp	r0, #416	; 0x1a0
  4bb4a4:	0a0000cc 	beq	4bb7dc <_ZN10WeaponItem7PreviewEP6Player+0x3a8>
  4bb4a8:	e30031fa 	movw	r3, #506	; 0x1fa
  4bb4ac:	e1500003 	cmp	r0, r3
  4bb4b0:	1a0000a7 	bne	4bb754 <_ZN10WeaponItem7PreviewEP6Player+0x320>
  4bb4b4:	e30071fd 	movw	r7, #509	; 0x1fd
  4bb4b8:	ea00002b 	b	4bb56c <_ZN10WeaponItem7PreviewEP6Player+0x138>
  4bb4bc:	e3500050 	cmp	r0, #80	; 0x50
  4bb4c0:	0a0000db 	beq	4bb834 <_ZN10WeaponItem7PreviewEP6Player+0x400>
  4bb4c4:	da00001a 	ble	4bb534 <_ZN10WeaponItem7PreviewEP6Player+0x100>
  4bb4c8:	e35000c2 	cmp	r0, #194	; 0xc2
  4bb4cc:	0a0000c6 	beq	4bb7ec <_ZN10WeaponItem7PreviewEP6Player+0x3b8>
  4bb4d0:	da00009a 	ble	4bb740 <_ZN10WeaponItem7PreviewEP6Player+0x30c>
  4bb4d4:	e35000c8 	cmp	r0, #200	; 0xc8
  4bb4d8:	0a0000cf 	beq	4bb81c <_ZN10WeaponItem7PreviewEP6Player+0x3e8>
  4bb4dc:	ca0000f0 	bgt	4bb8a4 <_ZN10WeaponItem7PreviewEP6Player+0x470>
  4bb4e0:	e35000c4 	cmp	r0, #196	; 0xc4
  4bb4e4:	0a0000b4 	beq	4bb7bc <_ZN10WeaponItem7PreviewEP6Player+0x388>
  4bb4e8:	e35000c5 	cmp	r0, #197	; 0xc5
  4bb4ec:	1a000098 	bne	4bb754 <_ZN10WeaponItem7PreviewEP6Player+0x320>
  4bb4f0:	e3a070c6 	mov	r7, #198	; 0xc6
  4bb4f4:	ea00001c 	b	4bb56c <_ZN10WeaponItem7PreviewEP6Player+0x138>
  4bb4f8:	e300312d 	movw	r3, #301	; 0x12d
  4bb4fc:	e1500003 	cmp	r0, r3
  4bb500:	0a0000b3 	beq	4bb7d4 <_ZN10WeaponItem7PreviewEP6Player+0x3a0>
  4bb504:	da0000a5 	ble	4bb7a0 <_ZN10WeaponItem7PreviewEP6Player+0x36c>
  4bb508:	e3500f51 	cmp	r0, #324	; 0x144
  4bb50c:	0a000015 	beq	4bb568 <_ZN10WeaponItem7PreviewEP6Player+0x134>
  4bb510:	ca0000d9 	bgt	4bb87c <_ZN10WeaponItem7PreviewEP6Player+0x448>
  4bb514:	e3003135 	movw	r3, #309	; 0x135
  4bb518:	e1500003 	cmp	r0, r3
  4bb51c:	0a0000c8 	beq	4bb844 <_ZN10WeaponItem7PreviewEP6Player+0x410>
  4bb520:	e3003141 	movw	r3, #321	; 0x141
  4bb524:	e1500003 	cmp	r0, r3
  4bb528:	1a000089 	bne	4bb754 <_ZN10WeaponItem7PreviewEP6Player+0x320>
  4bb52c:	e3007142 	movw	r7, #322	; 0x142
  4bb530:	ea00000d 	b	4bb56c <_ZN10WeaponItem7PreviewEP6Player+0x138>
  4bb534:	e3500011 	cmp	r0, #17	; 0x11
  4bb538:	0a00000a 	beq	4bb568 <_ZN10WeaponItem7PreviewEP6Player+0x134>
  4bb53c:	da000088 	ble	4bb764 <_ZN10WeaponItem7PreviewEP6Player+0x330>
  4bb540:	e3500013 	cmp	r0, #19	; 0x13
  4bb544:	0a000007 	beq	4bb568 <_ZN10WeaponItem7PreviewEP6Player+0x134>
  4bb548:	b3a07012 	movlt	r7, #18	; 0x12
  4bb54c:	ba000006 	blt	4bb56c <_ZN10WeaponItem7PreviewEP6Player+0x138>
  4bb550:	e3500033 	cmp	r0, #51	; 0x33
  4bb554:	0a00009c 	beq	4bb7cc <_ZN10WeaponItem7PreviewEP6Player+0x398>
  4bb558:	e3500035 	cmp	r0, #53	; 0x35
  4bb55c:	1a00007c 	bne	4bb754 <_ZN10WeaponItem7PreviewEP6Player+0x320>
  4bb560:	e3a07035 	mov	r7, #53	; 0x35
  4bb564:	ea000000 	b	4bb56c <_ZN10WeaponItem7PreviewEP6Player+0x138>
  4bb568:	e1a07000 	mov	r7, r0
  4bb56c:	ebfb565a 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  4bb570:	e5902010 	ldr	r2, [r0, #16]
  4bb574:	e5903014 	ldr	r3, [r0, #20]
  4bb578:	e0622003 	rsb	r2, r2, r3
  4bb57c:	e1b02122 	lsrs	r2, r2, #2
  4bb580:	0a000013 	beq	4bb5d4 <_ZN10WeaponItem7PreviewEP6Player+0x1a0>
  4bb584:	e5136004 	ldr	r6, [r3, #-4]
  4bb588:	e3560000 	cmp	r6, #0	; 0x0
  4bb58c:	0a000010 	beq	4bb5d4 <_ZN10WeaponItem7PreviewEP6Player+0x1a0>
  4bb590:	e5963000 	ldr	r3, [r6]
  4bb594:	e1a00006 	mov	r0, r6
  4bb598:	e1a0e00f 	mov	lr, pc
  4bb59c:	e593f008 	ldr	pc, [r3, #8]
  4bb5a0:	e3500000 	cmp	r0, #0	; 0x0
  4bb5a4:	0a00000a 	beq	4bb5d4 <_ZN10WeaponItem7PreviewEP6Player+0x1a0>
  4bb5a8:	e59f2384 	ldr	r2, [pc, #900]	; 4bb934 <_ZN10WeaponItem7PreviewEP6Player+0x500>
  4bb5ac:	e7953002 	ldr	r3, [r5, r2]
  4bb5b0:	e1500003 	cmp	r0, r3
  4bb5b4:	1a000003 	bne	4bb5c8 <_ZN10WeaponItem7PreviewEP6Player+0x194>
  4bb5b8:	ea000006 	b	4bb5d8 <_ZN10WeaponItem7PreviewEP6Player+0x1a4>
  4bb5bc:	e7953002 	ldr	r3, [r5, r2]
  4bb5c0:	e1500003 	cmp	r0, r3
  4bb5c4:	0a000003 	beq	4bb5d8 <_ZN10WeaponItem7PreviewEP6Player+0x1a4>
  4bb5c8:	e5900004 	ldr	r0, [r0, #4]
  4bb5cc:	e3500000 	cmp	r0, #0	; 0x0
  4bb5d0:	1afffff9 	bne	4bb5bc <_ZN10WeaponItem7PreviewEP6Player+0x188>
  4bb5d4:	e3a06000 	mov	r6, #0	; 0x0
  4bb5d8:	e5963004 	ldr	r3, [r6, #4]
  4bb5dc:	e3530000 	cmp	r3, #0	; 0x0
  4bb5e0:	0a000002 	beq	4bb5f0 <_ZN10WeaponItem7PreviewEP6Player+0x1bc>
  4bb5e4:	e5933050 	ldr	r3, [r3, #80]
  4bb5e8:	e1530007 	cmp	r3, r7
  4bb5ec:	0a00004e 	beq	4bb72c <_ZN10WeaponItem7PreviewEP6Player+0x2f8>
  4bb5f0:	e5d43028 	ldrb	r3, [r4, #40]
  4bb5f4:	e3530000 	cmp	r3, #0	; 0x0
  4bb5f8:	0a00004e 	beq	4bb738 <_ZN10WeaponItem7PreviewEP6Player+0x304>
  4bb5fc:	e5d43011 	ldrb	r3, [r4, #17]
  4bb600:	e3530000 	cmp	r3, #0	; 0x0
  4bb604:	0a00004b 	beq	4bb738 <_ZN10WeaponItem7PreviewEP6Player+0x304>
  4bb608:	e594802c 	ldr	r8, [r4, #44]
  4bb60c:	e3780001 	cmn	r8, #1	; 0x1
  4bb610:	0a000048 	beq	4bb738 <_ZN10WeaponItem7PreviewEP6Player+0x304>
  4bb614:	e59f331c 	ldr	r3, [pc, #796]	; 4bb938 <_ZN10WeaponItem7PreviewEP6Player+0x504>
  4bb618:	e1a01008 	mov	r1, r8
  4bb61c:	ed9f8ac2 	flds	s16, [pc, #776]
  4bb620:	e7957003 	ldr	r7, [r5, r3]
  4bb624:	e1a00007 	mov	r0, r7
  4bb628:	eb0487a3 	bl	5dd4bc <_ZN17GameObjectManager28CreateGameObjectFromMetatypeEi>
  4bb62c:	e3a02001 	mov	r2, #1	; 0x1
  4bb630:	e1a05000 	mov	r5, r0
  4bb634:	e1a01000 	mov	r1, r0
  4bb638:	e1a00007 	mov	r0, r7
  4bb63c:	e5953008 	ldr	r3, [r5, #8]
  4bb640:	e3c33089 	bic	r3, r3, #137	; 0x89
  4bb644:	e3833080 	orr	r3, r3, #128	; 0x80
  4bb648:	e5853008 	str	r3, [r5, #8]
  4bb64c:	eb048981 	bl	5ddc58 <_ZN17GameObjectManager3AddEP11LevelObjecti>
  4bb650:	e59f12e4 	ldr	r1, [pc, #740]	; 4bb93c <_ZN10WeaponItem7PreviewEP6Player+0x508>
  4bb654:	e3a02000 	mov	r2, #0	; 0x0
  4bb658:	e1a00007 	mov	r0, r7
  4bb65c:	e08f1001 	add	r1, pc, r1
  4bb660:	eb04882f 	bl	5dd724 <_ZNK17GameObjectManager19GetGameObjectByNameEPKcb>
  4bb664:	e1a03000 	mov	r3, r0
  4bb668:	e1a01000 	mov	r1, r0
  4bb66c:	e28d0018 	add	r0, sp, #24	; 0x18
  4bb670:	e5933000 	ldr	r3, [r3]
  4bb674:	e1a0e00f 	mov	lr, pc
  4bb678:	e593f06c 	ldr	pc, [r3, #108]
  4bb67c:	e1a01008 	mov	r1, r8
  4bb680:	e28d000c 	add	r0, sp, #12	; 0xc
  4bb684:	eb0000d5 	bl	4bb9e0 <_Z28getShopModelOffsetForUpdate3i>
  4bb688:	ed9d7a08 	flds	s14, [sp, #32]
  4bb68c:	eddd7a05 	flds	s15, [sp, #20]
  4bb690:	ee777a27 	fadds	s15, s14, s15
  4bb694:	ed9d6a07 	flds	s12, [sp, #28]
  4bb698:	ed9d7a03 	flds	s14, [sp, #12]
  4bb69c:	eddd6a06 	flds	s13, [sp, #24]
  4bb6a0:	e28d1024 	add	r1, sp, #36	; 0x24
  4bb6a4:	e1a00005 	mov	r0, r5
  4bb6a8:	ee766a87 	fadds	s13, s13, s14
  4bb6ac:	ed9d7a04 	flds	s14, [sp, #16]
  4bb6b0:	ee777a88 	fadds	s15, s15, s16
  4bb6b4:	edcd6a09 	fsts	s13, [sp, #36]
  4bb6b8:	ee367a07 	fadds	s14, s12, s14
  4bb6bc:	edcd7a0b 	fsts	s15, [sp, #44]
  4bb6c0:	ed8d7a0a 	fsts	s14, [sp, #40]
  4bb6c4:	e5953000 	ldr	r3, [r5]
  4bb6c8:	e1a0e00f 	mov	lr, pc
  4bb6cc:	e593f07c 	ldr	pc, [r3, #124]
  4bb6d0:	e1a00005 	mov	r0, r5
  4bb6d4:	ebff3efb 	bl	48b2c8 <_ZN4Item4showEv>
  4bb6d8:	e1a00005 	mov	r0, r5
  4bb6dc:	ebff42b9 	bl	48c1c8 <_ZN4Item10removeGlowEv>
  4bb6e0:	e5953024 	ldr	r3, [r5, #36]
  4bb6e4:	e3530000 	cmp	r3, #0	; 0x0
  4bb6e8:	0a00000a 	beq	4bb718 <_ZN10WeaponItem7PreviewEP6Player+0x2e4>
  4bb6ec:	edd47a09 	flds	s15, [r4, #36]
  4bb6f0:	eef87ae7 	fsitos	s15, s15
  4bb6f4:	e1a00003 	mov	r0, r3
  4bb6f8:	e5933000 	ldr	r3, [r3]
  4bb6fc:	e1a0100d 	mov	r1, sp
  4bb700:	e5933098 	ldr	r3, [r3, #152]
  4bb704:	eec77a88 	fdivs	s15, s15, s16
  4bb708:	edcd7a02 	fsts	s15, [sp, #8]
  4bb70c:	edcd7a00 	fsts	s15, [sp]
  4bb710:	edcd7a01 	fsts	s15, [sp, #4]
  4bb714:	e12fff33 	blx	r3
  4bb718:	e1a00006 	mov	r0, r6
  4bb71c:	ebfc35b5 	bl	3c8df8 <_ZN16GSWeaponShopMenu17clearSelectedItemEv>
  4bb720:	e1a00006 	mov	r0, r6
  4bb724:	e1a01005 	mov	r1, r5
  4bb728:	ebfc357e 	bl	3c8d28 <_ZN16GSWeaponShopMenu15setSelectedItemEP4Item>
  4bb72c:	e28dd030 	add	sp, sp, #48	; 0x30
  4bb730:	ecbd8b02 	vldmia	sp!, {d8}
  4bb734:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4bb738:	e1a08007 	mov	r8, r7
  4bb73c:	eaffffb4 	b	4bb614 <_ZN10WeaponItem7PreviewEP6Player+0x1e0>
  4bb740:	e35000b0 	cmp	r0, #176	; 0xb0
  4bb744:	0a00002c 	beq	4bb7fc <_ZN10WeaponItem7PreviewEP6Player+0x3c8>
  4bb748:	ca00006f 	bgt	4bb90c <_ZN10WeaponItem7PreviewEP6Player+0x4d8>
  4bb74c:	e35000ae 	cmp	r0, #174	; 0xae
  4bb750:	0a000027 	beq	4bb7f4 <_ZN10WeaponItem7PreviewEP6Player+0x3c0>
  4bb754:	e59f01e4 	ldr	r0, [pc, #484]	; 4bb940 <_ZN10WeaponItem7PreviewEP6Player+0x50c>
  4bb758:	e08f0000 	add	r0, pc, r0
  4bb75c:	eb1125e9 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  4bb760:	eafffff1 	b	4bb72c <_ZN10WeaponItem7PreviewEP6Player+0x2f8>
  4bb764:	e3500002 	cmp	r0, #2	; 0x2
  4bb768:	0a00002d 	beq	4bb824 <_ZN10WeaponItem7PreviewEP6Player+0x3f0>
  4bb76c:	ca000054 	bgt	4bb8c4 <_ZN10WeaponItem7PreviewEP6Player+0x490>
  4bb770:	e3500001 	cmp	r0, #1	; 0x1
  4bb774:	1afffff6 	bne	4bb754 <_ZN10WeaponItem7PreviewEP6Player+0x320>
  4bb778:	e3a07004 	mov	r7, #4	; 0x4
  4bb77c:	eaffff7a 	b	4bb56c <_ZN10WeaponItem7PreviewEP6Player+0x138>
  4bb780:	e3500f5f 	cmp	r0, #380	; 0x17c
  4bb784:	0a00002c 	beq	4bb83c <_ZN10WeaponItem7PreviewEP6Player+0x408>
  4bb788:	ca00001d 	bgt	4bb804 <_ZN10WeaponItem7PreviewEP6Player+0x3d0>
  4bb78c:	e300317b 	movw	r3, #379	; 0x17b
  4bb790:	e1500003 	cmp	r0, r3
  4bb794:	1affffee 	bne	4bb754 <_ZN10WeaponItem7PreviewEP6Player+0x320>
  4bb798:	e300717e 	movw	r7, #382	; 0x17e
  4bb79c:	eaffff72 	b	4bb56c <_ZN10WeaponItem7PreviewEP6Player+0x138>
  4bb7a0:	e3500f43 	cmp	r0, #268	; 0x10c
  4bb7a4:	0a000028 	beq	4bb84c <_ZN10WeaponItem7PreviewEP6Player+0x418>
  4bb7a8:	ca000029 	bgt	4bb854 <_ZN10WeaponItem7PreviewEP6Player+0x420>
  4bb7ac:	e35000f8 	cmp	r0, #248	; 0xf8
  4bb7b0:	1affffe7 	bne	4bb754 <_ZN10WeaponItem7PreviewEP6Player+0x320>
  4bb7b4:	e3a070f9 	mov	r7, #249	; 0xf9
  4bb7b8:	eaffff6b 	b	4bb56c <_ZN10WeaponItem7PreviewEP6Player+0x138>
  4bb7bc:	e3a070c7 	mov	r7, #199	; 0xc7
  4bb7c0:	eaffff69 	b	4bb56c <_ZN10WeaponItem7PreviewEP6Player+0x138>
  4bb7c4:	e300719b 	movw	r7, #411	; 0x19b
  4bb7c8:	eaffff67 	b	4bb56c <_ZN10WeaponItem7PreviewEP6Player+0x138>
  4bb7cc:	e3a07034 	mov	r7, #52	; 0x34
  4bb7d0:	eaffff65 	b	4bb56c <_ZN10WeaponItem7PreviewEP6Player+0x138>
  4bb7d4:	e300712e 	movw	r7, #302	; 0x12e
  4bb7d8:	eaffff63 	b	4bb56c <_ZN10WeaponItem7PreviewEP6Player+0x138>
  4bb7dc:	e30071a2 	movw	r7, #418	; 0x1a2
  4bb7e0:	eaffff61 	b	4bb56c <_ZN10WeaponItem7PreviewEP6Player+0x138>
  4bb7e4:	e3a07f7f 	mov	r7, #508	; 0x1fc
  4bb7e8:	eaffff5f 	b	4bb56c <_ZN10WeaponItem7PreviewEP6Player+0x138>
  4bb7ec:	e3a070c3 	mov	r7, #195	; 0xc3
  4bb7f0:	eaffff5d 	b	4bb56c <_ZN10WeaponItem7PreviewEP6Player+0x138>
  4bb7f4:	e3a070af 	mov	r7, #175	; 0xaf
  4bb7f8:	eaffff5b 	b	4bb56c <_ZN10WeaponItem7PreviewEP6Player+0x138>
  4bb7fc:	e3a070b3 	mov	r7, #179	; 0xb3
  4bb800:	eaffff59 	b	4bb56c <_ZN10WeaponItem7PreviewEP6Player+0x138>
  4bb804:	e300318e 	movw	r3, #398	; 0x18e
  4bb808:	e1500003 	cmp	r0, r3
  4bb80c:	0a000018 	beq	4bb874 <_ZN10WeaponItem7PreviewEP6Player+0x440>
  4bb810:	e3003191 	movw	r3, #401	; 0x191
  4bb814:	e1500003 	cmp	r0, r3
  4bb818:	1affffcd 	bne	4bb754 <_ZN10WeaponItem7PreviewEP6Player+0x320>
  4bb81c:	e3a070c9 	mov	r7, #201	; 0xc9
  4bb820:	eaffff51 	b	4bb56c <_ZN10WeaponItem7PreviewEP6Player+0x138>
  4bb824:	e3a07003 	mov	r7, #3	; 0x3
  4bb828:	eaffff4f 	b	4bb56c <_ZN10WeaponItem7PreviewEP6Player+0x138>
  4bb82c:	e3a070f6 	mov	r7, #246	; 0xf6
  4bb830:	eaffff4d 	b	4bb56c <_ZN10WeaponItem7PreviewEP6Player+0x138>
  4bb834:	e3a07051 	mov	r7, #81	; 0x51
  4bb838:	eaffff4b 	b	4bb56c <_ZN10WeaponItem7PreviewEP6Player+0x138>
  4bb83c:	e300717d 	movw	r7, #381	; 0x17d
  4bb840:	eaffff49 	b	4bb56c <_ZN10WeaponItem7PreviewEP6Player+0x138>
  4bb844:	e3007136 	movw	r7, #310	; 0x136
  4bb848:	eaffff47 	b	4bb56c <_ZN10WeaponItem7PreviewEP6Player+0x138>
  4bb84c:	e300710d 	movw	r7, #269	; 0x10d
  4bb850:	eaffff45 	b	4bb56c <_ZN10WeaponItem7PreviewEP6Player+0x138>
  4bb854:	e3003111 	movw	r3, #273	; 0x111
  4bb858:	e1500003 	cmp	r0, r3
  4bb85c:	0affff41 	beq	4bb568 <_ZN10WeaponItem7PreviewEP6Player+0x134>
  4bb860:	e3003126 	movw	r3, #294	; 0x126
  4bb864:	e1500003 	cmp	r0, r3
  4bb868:	1affffb9 	bne	4bb754 <_ZN10WeaponItem7PreviewEP6Player+0x320>
  4bb86c:	e3007127 	movw	r7, #295	; 0x127
  4bb870:	eaffff3d 	b	4bb56c <_ZN10WeaponItem7PreviewEP6Player+0x138>
  4bb874:	e300718f 	movw	r7, #399	; 0x18f
  4bb878:	eaffff3b 	b	4bb56c <_ZN10WeaponItem7PreviewEP6Player+0x138>
  4bb87c:	e3003146 	movw	r3, #326	; 0x146
  4bb880:	e1500003 	cmp	r0, r3
  4bb884:	0a000004 	beq	4bb89c <_ZN10WeaponItem7PreviewEP6Player+0x468>
  4bb888:	e300314d 	movw	r3, #333	; 0x14d
  4bb88c:	e1500003 	cmp	r0, r3
  4bb890:	1affffaf 	bne	4bb754 <_ZN10WeaponItem7PreviewEP6Player+0x320>
  4bb894:	e300714e 	movw	r7, #334	; 0x14e
  4bb898:	eaffff33 	b	4bb56c <_ZN10WeaponItem7PreviewEP6Player+0x138>
  4bb89c:	e3007147 	movw	r7, #327	; 0x147
  4bb8a0:	eaffff31 	b	4bb56c <_ZN10WeaponItem7PreviewEP6Player+0x138>
  4bb8a4:	e35000ca 	cmp	r0, #202	; 0xca
  4bb8a8:	0a000003 	beq	4bb8bc <_ZN10WeaponItem7PreviewEP6Player+0x488>
  4bb8ac:	e35000cb 	cmp	r0, #203	; 0xcb
  4bb8b0:	1affffa7 	bne	4bb754 <_ZN10WeaponItem7PreviewEP6Player+0x320>
  4bb8b4:	e3a070cc 	mov	r7, #204	; 0xcc
  4bb8b8:	eaffff2b 	b	4bb56c <_ZN10WeaponItem7PreviewEP6Player+0x138>
  4bb8bc:	e3a070cd 	mov	r7, #205	; 0xcd
  4bb8c0:	eaffff29 	b	4bb56c <_ZN10WeaponItem7PreviewEP6Player+0x138>
  4bb8c4:	e3500008 	cmp	r0, #8	; 0x8
  4bb8c8:	0a000003 	beq	4bb8dc <_ZN10WeaponItem7PreviewEP6Player+0x4a8>
  4bb8cc:	e350000f 	cmp	r0, #15	; 0xf
  4bb8d0:	1affff9f 	bne	4bb754 <_ZN10WeaponItem7PreviewEP6Player+0x320>
  4bb8d4:	e3a07010 	mov	r7, #16	; 0x10
  4bb8d8:	eaffff23 	b	4bb56c <_ZN10WeaponItem7PreviewEP6Player+0x138>
  4bb8dc:	e3a07009 	mov	r7, #9	; 0x9
  4bb8e0:	eaffff21 	b	4bb56c <_ZN10WeaponItem7PreviewEP6Player+0x138>
  4bb8e4:	e3003207 	movw	r3, #519	; 0x207
  4bb8e8:	e1500003 	cmp	r0, r3
  4bb8ec:	0a000004 	beq	4bb904 <_ZN10WeaponItem7PreviewEP6Player+0x4d0>
  4bb8f0:	e300320a 	movw	r3, #522	; 0x20a
  4bb8f4:	e1500003 	cmp	r0, r3
  4bb8f8:	1affff95 	bne	4bb754 <_ZN10WeaponItem7PreviewEP6Player+0x320>
  4bb8fc:	e300720a 	movw	r7, #522	; 0x20a
  4bb900:	eaffff19 	b	4bb56c <_ZN10WeaponItem7PreviewEP6Player+0x138>
  4bb904:	e3a07f82 	mov	r7, #520	; 0x208
  4bb908:	eaffff17 	b	4bb56c <_ZN10WeaponItem7PreviewEP6Player+0x138>
  4bb90c:	e35000b1 	cmp	r0, #177	; 0xb1
  4bb910:	0a000003 	beq	4bb924 <_ZN10WeaponItem7PreviewEP6Player+0x4f0>
  4bb914:	e35000b5 	cmp	r0, #181	; 0xb5
  4bb918:	1affff8d 	bne	4bb754 <_ZN10WeaponItem7PreviewEP6Player+0x320>
  4bb91c:	e3a070b5 	mov	r7, #181	; 0xb5
  4bb920:	eaffff11 	b	4bb56c <_ZN10WeaponItem7PreviewEP6Player+0x138>
  4bb924:	e3a070b2 	mov	r7, #178	; 0xb2
  4bb928:	eaffff0f 	b	4bb56c <_ZN10WeaponItem7PreviewEP6Player+0x138>
  4bb92c:	42c80000 	.word	0x42c80000
  4bb930:	009ca054 	.word	0x009ca054
  4bb934:	00000d04 	.word	0x00000d04
  4bb938:	00003600 	.word	0x00003600
  4bb93c:	0087fac8 	.word	0x0087fac8
  4bb940:	0087f994 	.word	0x0087f994
