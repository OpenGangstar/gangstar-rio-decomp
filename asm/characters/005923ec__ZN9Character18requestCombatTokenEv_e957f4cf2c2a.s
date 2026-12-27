/* _ZN9Character18requestCombatTokenEv
 * Character::requestCombatToken()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28965
 * Address: 0x005923ec  Size: 0x78c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 28965
 * Status: analysis listing
 */

005923ec <_ZN9Character18requestCombatTokenEv>:
  5923ec:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5923f0:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  5923f4:	e5903960 	ldr	r3, [r0, #2400]
  5923f8:	e59f4764 	ldr	r4, [pc, #1892]	; 592b64 <_ZN9Character18requestCombatTokenEv+0x778>
  5923fc:	e24dd054 	sub	sp, sp, #84	; 0x54
  592400:	e3530000 	cmp	r3, #0	; 0x0
  592404:	e1a09000 	mov	r9, r0
  592408:	e08f4004 	add	r4, pc, r4
  59240c:	0a0000f5 	beq	5927e8 <_ZN9Character18requestCombatTokenEv+0x3fc>
  592410:	e593304c 	ldr	r3, [r3, #76]
  592414:	e3a06002 	mov	r6, #2	; 0x2
  592418:	e3a07000 	mov	r7, #0	; 0x0
  59241c:	e1c3a1d8 	ldrd	sl, [r3, #24]
  592420:	e00a2006 	and	r2, sl, r6
  592424:	e00b3007 	and	r3, fp, r7
  592428:	e1921003 	orrs	r1, r2, r3
  59242c:	0a0000ed 	beq	5927e8 <_ZN9Character18requestCombatTokenEv+0x3fc>
  592430:	e5903670 	ldr	r3, [r0, #1648]
  592434:	e3130040 	tst	r3, #64	; 0x40
  592438:	1a0000ed 	bne	5927f4 <_ZN9Character18requestCombatTokenEv+0x408>
  59243c:	e5d936de 	ldrb	r3, [r9, #1758]
  592440:	e3530000 	cmp	r3, #0	; 0x0
  592444:	0a0000e7 	beq	5927e8 <_ZN9Character18requestCombatTokenEv+0x3fc>
  592448:	e59f2718 	ldr	r2, [pc, #1816]	; 592b68 <_ZN9Character18requestCombatTokenEv+0x77c>
  59244c:	e3073abc 	movw	r3, #31420	; 0x7abc
  592450:	e3403001 	movt	r3, #1	; 0x1
  592454:	e5995960 	ldr	r5, [r9, #2400]
  592458:	e7942002 	ldr	r2, [r4, r2]
  59245c:	e5922000 	ldr	r2, [r2]
  592460:	e7923003 	ldr	r3, [r2, r3]
  592464:	e593301c 	ldr	r3, [r3, #28]
  592468:	e1a00003 	mov	r0, r3
  59246c:	e5933000 	ldr	r3, [r3]
  592470:	e1a0e00f 	mov	lr, pc
  592474:	e593f010 	ldr	pc, [r3, #16]
  592478:	e58d0008 	str	r0, [sp, #8]
  59247c:	e5957abc 	ldr	r7, [r5, #2748]
  592480:	e3570000 	cmp	r7, #0	; 0x0
  592484:	01a06007 	moveq	r6, r7
  592488:	01a0c007 	moveq	ip, r7
  59248c:	0a000042 	beq	59259c <_ZN9Character18requestCombatTokenEv+0x1b0>
  592490:	e1a00007 	mov	r0, r7
  592494:	e5973000 	ldr	r3, [r7]
  592498:	e1a0e00f 	mov	lr, pc
  59249c:	e593f098 	ldr	pc, [r3, #152]
  5924a0:	e3500000 	cmp	r0, #0	; 0x0
  5924a4:	1a0000d8 	bne	59280c <_ZN9Character18requestCombatTokenEv+0x420>
  5924a8:	e5957abc 	ldr	r7, [r5, #2748]
  5924ac:	e5d738df 	ldrb	r3, [r7, #2271]
  5924b0:	e3530000 	cmp	r3, #0	; 0x0
  5924b4:	1a0000f3 	bne	592888 <_ZN9Character18requestCombatTokenEv+0x49c>
  5924b8:	e5d7377c 	ldrb	r3, [r7, #1916]
  5924bc:	e3530000 	cmp	r3, #0	; 0x0
  5924c0:	1a0000f0 	bne	592888 <_ZN9Character18requestCombatTokenEv+0x49c>
  5924c4:	e5d7377d 	ldrb	r3, [r7, #1917]
  5924c8:	e3530000 	cmp	r3, #0	; 0x0
  5924cc:	1a0000ed 	bne	592888 <_ZN9Character18requestCombatTokenEv+0x49c>
  5924d0:	e5d7377e 	ldrb	r3, [r7, #1918]
  5924d4:	e3530000 	cmp	r3, #0	; 0x0
  5924d8:	1a0000ea 	bne	592888 <_ZN9Character18requestCombatTokenEv+0x49c>
  5924dc:	e5d7c6de 	ldrb	ip, [r7, #1758]
  5924e0:	e35c0000 	cmp	ip, #0	; 0x0
  5924e4:	03a06001 	moveq	r6, #1	; 0x1
  5924e8:	0a00002b 	beq	59259c <_ZN9Character18requestCombatTokenEv+0x1b0>
  5924ec:	e5d73554 	ldrb	r3, [r7, #1364]
  5924f0:	e3530000 	cmp	r3, #0	; 0x0
  5924f4:	1a00011e 	bne	592974 <_ZN9Character18requestCombatTokenEv+0x588>
  5924f8:	e28d8034 	add	r8, sp, #52	; 0x34
  5924fc:	e1a01007 	mov	r1, r7
  592500:	e1a00008 	mov	r0, r8
  592504:	e28d6028 	add	r6, sp, #40	; 0x28
  592508:	e5973000 	ldr	r3, [r7]
  59250c:	e1a0e00f 	mov	lr, pc
  592510:	e593f06c 	ldr	pc, [r3, #108]
  592514:	e5953000 	ldr	r3, [r5]
  592518:	e1a00006 	mov	r0, r6
  59251c:	e1a01005 	mov	r1, r5
  592520:	e1a0e00f 	mov	lr, pc
  592524:	e593f06c 	ldr	pc, [r3, #108]
  592528:	e1a01006 	mov	r1, r6
  59252c:	e1a00008 	mov	r0, r8
  592530:	ebf98a26 	bl	3f4dd0 <_ZNK6glitch4core8vector3dIfE17getDistanceFromSQERKS2_>
  592534:	e1a01005 	mov	r1, r5
  592538:	ee080a90 	fmsr	s17, r0
  59253c:	e5950abc 	ldr	r0, [r5, #2748]
  592540:	ebffb6bf 	bl	580044 <_ZNK9Character26getMaxSweetSpotWeaponRangeEP11LevelObject>
  592544:	e1a01005 	mov	r1, r5
  592548:	ee080a10 	fmsr	s16, r0
  59254c:	e5950abc 	ldr	r0, [r5, #2748]
  592550:	ebffb6bb 	bl	580044 <_ZNK9Character26getMaxSweetSpotWeaponRangeEP11LevelObject>
  592554:	ee060a90 	fmsr	s13, r0
  592558:	ee288a26 	fmuls	s16, s16, s13
  59255c:	eeb58ac0 	fcmpezs	s16
  592560:	eef1fa10 	fmstat
  592564:	da000002 	ble	592574 <_ZN9Character18requestCombatTokenEv+0x188>
  592568:	eef48ac8 	fcmpes	s17, s16
  59256c:	eef1fa10 	fmstat
  592570:	ca0000c7 	bgt	592894 <_ZN9Character18requestCombatTokenEv+0x4a8>
  592574:	e5957abc 	ldr	r7, [r5, #2748]
  592578:	e1590007 	cmp	r9, r7
  59257c:	0a00015c 	beq	592af4 <_ZN9Character18requestCombatTokenEv+0x708>
  592580:	e5953ac0 	ldr	r3, [r5, #2752]
  592584:	e59d1008 	ldr	r1, [sp, #8]
  592588:	e1530001 	cmp	r3, r1
  59258c:	9a0000b0 	bls	592854 <_ZN9Character18requestCombatTokenEv+0x468>
  592590:	e5957abc 	ldr	r7, [r5, #2748]
  592594:	e3a06000 	mov	r6, #0	; 0x0
  592598:	e1a0c006 	mov	ip, r6
  59259c:	e1590007 	cmp	r9, r7
  5925a0:	0a000097 	beq	592804 <_ZN9Character18requestCombatTokenEv+0x418>
  5925a4:	e5951ac4 	ldr	r1, [r5, #2756]
  5925a8:	e5950ac8 	ldr	r0, [r5, #2760]
  5925ac:	e0610000 	rsb	r0, r1, r0
  5925b0:	e1b00140 	asrs	r0, r0, #2
  5925b4:	0a00000a 	beq	5925e4 <_ZN9Character18requestCombatTokenEv+0x1f8>
  5925b8:	e5913000 	ldr	r3, [r1]
  5925bc:	e1590003 	cmp	r9, r3
  5925c0:	13a03000 	movne	r3, #0	; 0x0
  5925c4:	1a000003 	bne	5925d8 <_ZN9Character18requestCombatTokenEv+0x1ec>
  5925c8:	ea00008d 	b	592804 <_ZN9Character18requestCombatTokenEv+0x418>
  5925cc:	e7912103 	ldr	r2, [r1, r3, lsl #2]
  5925d0:	e1590002 	cmp	r9, r2
  5925d4:	0a00008a 	beq	592804 <_ZN9Character18requestCombatTokenEv+0x418>
  5925d8:	e2833001 	add	r3, r3, #1	; 0x1
  5925dc:	e1530000 	cmp	r3, r0
  5925e0:	1afffff9 	bne	5925cc <_ZN9Character18requestCombatTokenEv+0x1e0>
  5925e4:	e3a0a001 	mov	sl, #1	; 0x1
  5925e8:	e3560000 	cmp	r6, #0	; 0x0
  5925ec:	0a000018 	beq	592654 <_ZN9Character18requestCombatTokenEv+0x268>
  5925f0:	e5950ac8 	ldr	r0, [r5, #2760]
  5925f4:	e5952ac4 	ldr	r2, [r5, #2756]
  5925f8:	e0623000 	rsb	r3, r2, r0
  5925fc:	e1b03123 	lsrs	r3, r3, #2
  592600:	0a000013 	beq	592654 <_ZN9Character18requestCombatTokenEv+0x268>
  592604:	e3a08000 	mov	r8, #0	; 0x0
  592608:	e1a01007 	mov	r1, r7
  59260c:	e1a06008 	mov	r6, r8
  592610:	e1a07004 	mov	r7, r4
  592614:	e1a0400c 	mov	r4, ip
  592618:	e2853d2b 	add	r3, r5, #2752	; 0xac0
  59261c:	e2833004 	add	r3, r3, #4	; 0x4
  592620:	e58d300c 	str	r3, [sp, #12]
  592624:	e7923108 	ldr	r3, [r2, r8, lsl #2]
  592628:	e1a0b108 	lsl	fp, r8, #2
  59262c:	e1530001 	cmp	r3, r1
  592630:	0a0000b7 	beq	592914 <_ZN9Character18requestCombatTokenEv+0x528>
  592634:	e0623000 	rsb	r3, r2, r0
  592638:	e2866001 	add	r6, r6, #1	; 0x1
  59263c:	e1a08006 	mov	r8, r6
  592640:	e1560143 	cmp	r6, r3, asr #2
  592644:	3afffff6 	bcc	592624 <_ZN9Character18requestCombatTokenEv+0x238>
  592648:	e1a0c004 	mov	ip, r4
  59264c:	e1a04007 	mov	r4, r7
  592650:	e1a07001 	mov	r7, r1
  592654:	e3570000 	cmp	r7, #0	; 0x0
  592658:	13a06000 	movne	r6, #0	; 0x0
  59265c:	11a07006 	movne	r7, r6
  592660:	0a0000be 	beq	592960 <_ZN9Character18requestCombatTokenEv+0x574>
  592664:	e59f8500 	ldr	r8, [pc, #1280]	; 592b6c <_ZN9Character18requestCombatTokenEv+0x780>
  592668:	e7943008 	ldr	r3, [r4, r8]
  59266c:	e5d33000 	ldrb	r3, [r3]
  592670:	e3530000 	cmp	r3, #0	; 0x0
  592674:	0a000012 	beq	5926c4 <_ZN9Character18requestCombatTokenEv+0x2d8>
  592678:	e3570000 	cmp	r7, #0	; 0x0
  59267c:	1a000001 	bne	592688 <_ZN9Character18requestCombatTokenEv+0x29c>
  592680:	e35a0000 	cmp	sl, #0	; 0x0
  592684:	0a00006f 	beq	592848 <_ZN9Character18requestCombatTokenEv+0x45c>
  592688:	e28d304c 	add	r3, sp, #76	; 0x4c
  59268c:	e1a01005 	mov	r1, r5
  592690:	e1a00003 	mov	r0, r3
  592694:	e28db048 	add	fp, sp, #72	; 0x48
  592698:	e88d1008 	stm	sp, {r3, ip}
  59269c:	ebf8ed5f 	bl	3cdc20 <_ZNK11LevelObject11getIdStringEv>
  5926a0:	e1a01009 	mov	r1, r9
  5926a4:	e1a0000b 	mov	r0, fp
  5926a8:	ebf8ed5c 	bl	3cdc20 <_ZNK11LevelObject11getIdStringEv>
  5926ac:	e1a0000b 	mov	r0, fp
  5926b0:	ebfb0035 	bl	45278c <_ZNSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS1_6memory13E_MEMORY_HINTE0EEEED1Ev>
  5926b4:	e59d3000 	ldr	r3, [sp]
  5926b8:	e1a00003 	mov	r0, r3
  5926bc:	ebfb0032 	bl	45278c <_ZNSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS1_6memory13E_MEMORY_HINTE0EEEED1Ev>
  5926c0:	e59dc004 	ldr	ip, [sp, #4]
  5926c4:	e3570000 	cmp	r7, #0	; 0x0
  5926c8:	159d0008 	ldrne	r0, [sp, #8]
  5926cc:	15850ac0 	strne	r0, [r5, #2752]
  5926d0:	e35c0000 	cmp	ip, #0	; 0x0
  5926d4:	159d1008 	ldrne	r1, [sp, #8]
  5926d8:	12813ebb 	addne	r3, r1, #2992	; 0xbb0
  5926dc:	12833008 	addne	r3, r3, #8	; 0x8
  5926e0:	15853ac0 	strne	r3, [r5, #2752]
  5926e4:	e35a0000 	cmp	sl, #0	; 0x0
  5926e8:	0a000008 	beq	592710 <_ZN9Character18requestCombatTokenEv+0x324>
  5926ec:	e5953ac8 	ldr	r3, [r5, #2760]
  5926f0:	e5952acc 	ldr	r2, [r5, #2764]
  5926f4:	e1530002 	cmp	r3, r2
  5926f8:	0a0000a1 	beq	592984 <_ZN9Character18requestCombatTokenEv+0x598>
  5926fc:	e3530000 	cmp	r3, #0	; 0x0
  592700:	15839000 	strne	r9, [r3]
  592704:	15953ac8 	ldrne	r3, [r5, #2760]
  592708:	e2833004 	add	r3, r3, #4	; 0x4
  59270c:	e5853ac8 	str	r3, [r5, #2760]
  592710:	e3560000 	cmp	r6, #0	; 0x0
  592714:	0a000013 	beq	592768 <_ZN9Character18requestCombatTokenEv+0x37c>
  592718:	e5952ac4 	ldr	r2, [r5, #2756]
  59271c:	e5953ac8 	ldr	r3, [r5, #2760]
  592720:	e1520003 	cmp	r2, r3
  592724:	03a06000 	moveq	r6, #0	; 0x0
  592728:	0a00000e 	beq	592768 <_ZN9Character18requestCombatTokenEv+0x37c>
  59272c:	ebf77b6d 	bl	3714e8 <_ZN3glf11GlobalsBaseD1Ev-0x60>
  592730:	e1a09000 	mov	r9, r0
  592734:	e2850d2b 	add	r0, r5, #2752	; 0xac0
  592738:	e2800004 	add	r0, r0, #4	; 0x4
  59273c:	ebfe065d 	bl	5140b8 <_ZNKSt6vectorIP9Character13GameAllocatorIS1_EE4sizeEv>
  592740:	e1a01000 	mov	r1, r0
  592744:	e1a00009 	mov	r0, r9
  592748:	ebf7bb72 	bl	381518 <__aeabi_uidivmod>
  59274c:	e59d0008 	ldr	r0, [sp, #8]
  592750:	e5953ac4 	ldr	r3, [r5, #2756]
  592754:	e2802ebb 	add	r2, r0, #2992	; 0xbb0
  592758:	e1a00005 	mov	r0, r5
  59275c:	e2822008 	add	r2, r2, #8	; 0x8
  592760:	e7931101 	ldr	r1, [r3, r1, lsl #2]
  592764:	ebffff12 	bl	5923b4 <_ZN9Character14setCombatTokenEPS_j>
  592768:	e7943008 	ldr	r3, [r4, r8]
  59276c:	e5d33000 	ldrb	r3, [r3]
  592770:	e3530000 	cmp	r3, #0	; 0x0
  592774:	0a00001b 	beq	5927e8 <_ZN9Character18requestCombatTokenEv+0x3fc>
  592778:	e3570000 	cmp	r7, #0	; 0x0
  59277c:	0a000026 	beq	59281c <_ZN9Character18requestCombatTokenEv+0x430>
  592780:	e3560000 	cmp	r6, #0	; 0x0
  592784:	1a000028 	bne	59282c <_ZN9Character18requestCombatTokenEv+0x440>
  592788:	e5953ac4 	ldr	r3, [r5, #2756]
  59278c:	e5952ac8 	ldr	r2, [r5, #2760]
  592790:	e0632002 	rsb	r2, r3, r2
  592794:	e1b02122 	lsrs	r2, r2, #2
  592798:	0a000012 	beq	5927e8 <_ZN9Character18requestCombatTokenEv+0x3fc>
  59279c:	e59f13cc 	ldr	r1, [pc, #972]	; 592b70 <_ZN9Character18requestCombatTokenEv+0x784>
  5927a0:	e3a02000 	mov	r2, #0	; 0x0
  5927a4:	e1a06002 	mov	r6, r2
  5927a8:	e28d8040 	add	r8, sp, #64	; 0x40
  5927ac:	e7947001 	ldr	r7, [r4, r1]
  5927b0:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  5927b4:	e1a00008 	mov	r0, r8
  5927b8:	ebf8ed18 	bl	3cdc20 <_ZNK11LevelObject11getIdStringEv>
  5927bc:	e59d4040 	ldr	r4, [sp, #64]
  5927c0:	e244400c 	sub	r4, r4, #12	; 0xc
  5927c4:	e1540007 	cmp	r4, r7
  5927c8:	1a0000cf 	bne	592b0c <_ZN9Character18requestCombatTokenEv+0x720>
  5927cc:	e5953ac4 	ldr	r3, [r5, #2756]
  5927d0:	e2866001 	add	r6, r6, #1	; 0x1
  5927d4:	e5951ac8 	ldr	r1, [r5, #2760]
  5927d8:	e1a02006 	mov	r2, r6
  5927dc:	e0631001 	rsb	r1, r3, r1
  5927e0:	e1560141 	cmp	r6, r1, asr #2
  5927e4:	3afffff1 	bcc	5927b0 <_ZN9Character18requestCombatTokenEv+0x3c4>
  5927e8:	e28dd054 	add	sp, sp, #84	; 0x54
  5927ec:	ecbd8b04 	vldmia	sp!, {d8-d9}
  5927f0:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5927f4:	ebffaf9b 	bl	57e668 <_ZNK9Character9isStoppedEv>
  5927f8:	e3500000 	cmp	r0, #0	; 0x0
  5927fc:	0afffff9 	beq	5927e8 <_ZN9Character18requestCombatTokenEv+0x3fc>
  592800:	eaffff0d 	b	59243c <_ZN9Character18requestCombatTokenEv+0x50>
  592804:	e3a0a000 	mov	sl, #0	; 0x0
  592808:	eaffff76 	b	5925e8 <_ZN9Character18requestCombatTokenEv+0x1fc>
  59280c:	e5957abc 	ldr	r7, [r5, #2748]
  592810:	e3a06001 	mov	r6, #1	; 0x1
  592814:	e3a0c000 	mov	ip, #0	; 0x0
  592818:	eaffff5f 	b	59259c <_ZN9Character18requestCombatTokenEv+0x1b0>
  59281c:	e35a0000 	cmp	sl, #0	; 0x0
  592820:	1affffd6 	bne	592780 <_ZN9Character18requestCombatTokenEv+0x394>
  592824:	e3560000 	cmp	r6, #0	; 0x0
  592828:	0affffee 	beq	5927e8 <_ZN9Character18requestCombatTokenEv+0x3fc>
  59282c:	e28d6044 	add	r6, sp, #68	; 0x44
  592830:	e5951abc 	ldr	r1, [r5, #2748]
  592834:	e1a00006 	mov	r0, r6
  592838:	ebf8ecf8 	bl	3cdc20 <_ZNK11LevelObject11getIdStringEv>
  59283c:	e1a00006 	mov	r0, r6
  592840:	ebfaffd1 	bl	45278c <_ZNSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS1_6memory13E_MEMORY_HINTE0EEEED1Ev>
  592844:	eaffffcf 	b	592788 <_ZN9Character18requestCombatTokenEv+0x39c>
  592848:	e3560000 	cmp	r6, #0	; 0x0
  59284c:	0affff9f 	beq	5926d0 <_ZN9Character18requestCombatTokenEv+0x2e4>
  592850:	eaffff8c 	b	592688 <_ZN9Character18requestCombatTokenEv+0x29c>
  592854:	e2850d2b 	add	r0, r5, #2752	; 0xac0
  592858:	e2800004 	add	r0, r0, #4	; 0x4
  59285c:	ebfe0615 	bl	5140b8 <_ZNKSt6vectorIP9Character13GameAllocatorIS1_EE4sizeEv>
  592860:	e3500001 	cmp	r0, #1	; 0x1
  592864:	8affffe8 	bhi	59280c <_ZN9Character18requestCombatTokenEv+0x420>
  592868:	e5953ac4 	ldr	r3, [r5, #2756]
  59286c:	e5952ac8 	ldr	r2, [r5, #2760]
  592870:	e1530002 	cmp	r3, r2
  592874:	0affff45 	beq	592590 <_ZN9Character18requestCombatTokenEv+0x1a4>
  592878:	e5933000 	ldr	r3, [r3]
  59287c:	e5957abc 	ldr	r7, [r5, #2748]
  592880:	e1530007 	cmp	r3, r7
  592884:	0affff42 	beq	592594 <_ZN9Character18requestCombatTokenEv+0x1a8>
  592888:	e3a06001 	mov	r6, #1	; 0x1
  59288c:	e3a0c000 	mov	ip, #0	; 0x0
  592890:	eaffff41 	b	59259c <_ZN9Character18requestCombatTokenEv+0x1b0>
  592894:	e28d701c 	add	r7, sp, #28	; 0x1c
  592898:	e1a01009 	mov	r1, r9
  59289c:	e1a00007 	mov	r0, r7
  5928a0:	e28d6010 	add	r6, sp, #16	; 0x10
  5928a4:	e5993000 	ldr	r3, [r9]
  5928a8:	e1a0e00f 	mov	lr, pc
  5928ac:	e593f06c 	ldr	pc, [r3, #108]
  5928b0:	e5953000 	ldr	r3, [r5]
  5928b4:	e1a00006 	mov	r0, r6
  5928b8:	e1a01005 	mov	r1, r5
  5928bc:	e1a0e00f 	mov	lr, pc
  5928c0:	e593f06c 	ldr	pc, [r3, #108]
  5928c4:	e1a00007 	mov	r0, r7
  5928c8:	e1a01006 	mov	r1, r6
  5928cc:	ebf9893f 	bl	3f4dd0 <_ZNK6glitch4core8vector3dIfE17getDistanceFromSQERKS2_>
  5928d0:	e1a01005 	mov	r1, r5
  5928d4:	ee090a90 	fmsr	s19, r0
  5928d8:	e1a00009 	mov	r0, r9
  5928dc:	ebffb5d8 	bl	580044 <_ZNK9Character26getMaxSweetSpotWeaponRangeEP11LevelObject>
  5928e0:	e1a01005 	mov	r1, r5
  5928e4:	ee090a10 	fmsr	s18, r0
  5928e8:	e1a00009 	mov	r0, r9
  5928ec:	ebffb5d4 	bl	580044 <_ZNK9Character26getMaxSweetSpotWeaponRangeEP11LevelObject>
  5928f0:	ee887a88 	fdivs	s14, s17, s16
  5928f4:	e5957abc 	ldr	r7, [r5, #2748]
  5928f8:	ee060a90 	fmsr	s13, r0
  5928fc:	ee697a26 	fmuls	s15, s18, s13
  592900:	eec97aa7 	fdivs	s15, s19, s15
  592904:	eeb47ae7 	fcmpes	s14, s15
  592908:	eef1fa10 	fmstat
  59290c:	daffff19 	ble	592578 <_ZN9Character18requestCombatTokenEv+0x18c>
  592910:	eaffffdc 	b	592888 <_ZN9Character18requestCombatTokenEv+0x49c>
  592914:	e59d000c 	ldr	r0, [sp, #12]
  592918:	ebfe05e6 	bl	5140b8 <_ZNKSt6vectorIP9Character13GameAllocatorIS1_EE4sizeEv>
  59291c:	e2400001 	sub	r0, r0, #1	; 0x1
  592920:	e1580000 	cmp	r8, r0
  592924:	0a000006 	beq	592944 <_ZN9Character18requestCombatTokenEv+0x558>
  592928:	e59d000c 	ldr	r0, [sp, #12]
  59292c:	e5958ac4 	ldr	r8, [r5, #2756]
  592930:	ebfe05e0 	bl	5140b8 <_ZNKSt6vectorIP9Character13GameAllocatorIS1_EE4sizeEv>
  592934:	e5953ac4 	ldr	r3, [r5, #2756]
  592938:	e2400001 	sub	r0, r0, #1	; 0x1
  59293c:	e7933100 	ldr	r3, [r3, r0, lsl #2]
  592940:	e788300b 	str	r3, [r8, fp]
  592944:	e5950ac8 	ldr	r0, [r5, #2760]
  592948:	e3a01000 	mov	r1, #0	; 0x0
  59294c:	e5952ac4 	ldr	r2, [r5, #2756]
  592950:	e2400004 	sub	r0, r0, #4	; 0x4
  592954:	e5851abc 	str	r1, [r5, #2748]
  592958:	e5850ac8 	str	r0, [r5, #2760]
  59295c:	eaffff34 	b	592634 <_ZN9Character18requestCombatTokenEv+0x248>
  592960:	e5953ac0 	ldr	r3, [r5, #2752]
  592964:	e3a06001 	mov	r6, #1	; 0x1
  592968:	e3530000 	cmp	r3, #0	; 0x0
  59296c:	01a07006 	moveq	r7, r6
  592970:	eaffff3b 	b	592664 <_ZN9Character18requestCombatTokenEv+0x278>
  592974:	e5973670 	ldr	r3, [r7, #1648]
  592978:	e3130040 	tst	r3, #64	; 0x40
  59297c:	0afffefd 	beq	592578 <_ZN9Character18requestCombatTokenEv+0x18c>
  592980:	eafffedc 	b	5924f8 <_ZN9Character18requestCombatTokenEv+0x10c>
  592984:	e2852d2b 	add	r2, r5, #2752	; 0xac0
  592988:	e58d3000 	str	r3, [sp]
  59298c:	e2822004 	add	r2, r2, #4	; 0x4
  592990:	e58d200c 	str	r2, [sp, #12]
  592994:	e1a00002 	mov	r0, r2
  592998:	ebfe05c6 	bl	5140b8 <_ZNKSt6vectorIP9Character13GameAllocatorIS1_EE4sizeEv>
  59299c:	e59d3000 	ldr	r3, [sp]
  5929a0:	e3700107 	cmn	r0, #-1073741823	; 0xc0000001
  5929a4:	0a00006b 	beq	592b58 <_ZN9Character18requestCombatTokenEv+0x76c>
  5929a8:	e59d000c 	ldr	r0, [sp, #12]
  5929ac:	e58d3000 	str	r3, [sp]
  5929b0:	ebfe05c0 	bl	5140b8 <_ZNKSt6vectorIP9Character13GameAllocatorIS1_EE4sizeEv>
  5929b4:	e1a0b000 	mov	fp, r0
  5929b8:	e59d000c 	ldr	r0, [sp, #12]
  5929bc:	ebfe05bd 	bl	5140b8 <_ZNKSt6vectorIP9Character13GameAllocatorIS1_EE4sizeEv>
  5929c0:	e3500001 	cmp	r0, #1	; 0x1
  5929c4:	208bb000 	addcs	fp, fp, r0
  5929c8:	328bb001 	addcc	fp, fp, #1	; 0x1
  5929cc:	e59d000c 	ldr	r0, [sp, #12]
  5929d0:	ebfe05b8 	bl	5140b8 <_ZNKSt6vectorIP9Character13GameAllocatorIS1_EE4sizeEv>
  5929d4:	e59d3000 	ldr	r3, [sp]
  5929d8:	e15b0000 	cmp	fp, r0
  5929dc:	33e0b103 	mvncc	fp, #-1073741824	; 0xc0000000
  5929e0:	3a000002 	bcc	5929f0 <_ZN9Character18requestCombatTokenEv+0x604>
  5929e4:	e3e02103 	mvn	r2, #-1073741824	; 0xc0000000
  5929e8:	e15b0002 	cmp	fp, r2
  5929ec:	21a0b002 	movcs	fp, r2
  5929f0:	e5952ac4 	ldr	r2, [r5, #2756]
  5929f4:	e35b0000 	cmp	fp, #0	; 0x0
  5929f8:	058db00c 	streq	fp, [sp, #12]
  5929fc:	e0622003 	rsb	r2, r2, r3
  592a00:	e1a02142 	asr	r2, r2, #2
  592a04:	0a000008 	beq	592a2c <_ZN9Character18requestCombatTokenEv+0x640>
  592a08:	e1a0b10b 	lsl	fp, fp, #2
  592a0c:	e58d2004 	str	r2, [sp, #4]
  592a10:	e1a0000b 	mov	r0, fp
  592a14:	e58db00c 	str	fp, [sp, #12]
  592a18:	e58d3000 	str	r3, [sp]
  592a1c:	ebf7e651 	bl	38c368 <_Z11CustomAllocj>
  592a20:	e59d3000 	ldr	r3, [sp]
  592a24:	e59d2004 	ldr	r2, [sp, #4]
  592a28:	e1a0b000 	mov	fp, r0
  592a2c:	e08b1102 	add	r1, fp, r2, lsl #2
  592a30:	e3510000 	cmp	r1, #0	; 0x0
  592a34:	178b9102 	strne	r9, [fp, r2, lsl #2]
  592a38:	e5951ac4 	ldr	r1, [r5, #2756]
  592a3c:	e1530001 	cmp	r3, r1
  592a40:	01a0200b 	moveq	r2, fp
  592a44:	0a00000d 	beq	592a80 <_ZN9Character18requestCombatTokenEv+0x694>
  592a48:	e2810004 	add	r0, r1, #4	; 0x4
  592a4c:	e3a02000 	mov	r2, #0	; 0x0
  592a50:	e0600003 	rsb	r0, r0, r3
  592a54:	e3c00003 	bic	r0, r0, #3	; 0x3
  592a58:	e2800004 	add	r0, r0, #4	; 0x4
  592a5c:	e08b3002 	add	r3, fp, r2
  592a60:	e3530000 	cmp	r3, #0	; 0x0
  592a64:	17913002 	ldrne	r3, [r1, r2]
  592a68:	178b3002 	strne	r3, [fp, r2]
  592a6c:	e2822004 	add	r2, r2, #4	; 0x4
  592a70:	e1520000 	cmp	r2, r0
  592a74:	1afffff8 	bne	592a5c <_ZN9Character18requestCombatTokenEv+0x670>
  592a78:	e0813002 	add	r3, r1, r2
  592a7c:	e08b2002 	add	r2, fp, r2
  592a80:	e5950ac8 	ldr	r0, [r5, #2760]
  592a84:	e2829004 	add	r9, r2, #4	; 0x4
  592a88:	e1530000 	cmp	r3, r0
  592a8c:	0a00000d 	beq	592ac8 <_ZN9Character18requestCombatTokenEv+0x6dc>
  592a90:	e1a01003 	mov	r1, r3
  592a94:	e1a02009 	mov	r2, r9
  592a98:	e3520000 	cmp	r2, #0	; 0x0
  592a9c:	1591c000 	ldrne	ip, [r1]
  592aa0:	e2811004 	add	r1, r1, #4	; 0x4
  592aa4:	1582c000 	strne	ip, [r2]
  592aa8:	e1500001 	cmp	r0, r1
  592aac:	e2822004 	add	r2, r2, #4	; 0x4
  592ab0:	1afffff8 	bne	592a98 <_ZN9Character18requestCombatTokenEv+0x6ac>
  592ab4:	e2833004 	add	r3, r3, #4	; 0x4
  592ab8:	e0633000 	rsb	r3, r3, r0
  592abc:	e3c33003 	bic	r3, r3, #3	; 0x3
  592ac0:	e2833004 	add	r3, r3, #4	; 0x4
  592ac4:	e0899003 	add	r9, r9, r3
  592ac8:	e5950ac4 	ldr	r0, [r5, #2756]
  592acc:	e3500000 	cmp	r0, #0	; 0x0
  592ad0:	0a000001 	beq	592adc <_ZN9Character18requestCombatTokenEv+0x6f0>
  592ad4:	e3a01000 	mov	r1, #0	; 0x0
  592ad8:	ebf7e628 	bl	38c380 <_Z10CustomFreePvi>
  592adc:	e59d200c 	ldr	r2, [sp, #12]
  592ae0:	e5859ac8 	str	r9, [r5, #2760]
  592ae4:	e08b3002 	add	r3, fp, r2
  592ae8:	e585bac4 	str	fp, [r5, #2756]
  592aec:	e5853acc 	str	r3, [r5, #2764]
  592af0:	eaffff06 	b	592710 <_ZN9Character18requestCombatTokenEv+0x324>
  592af4:	e5d935ec 	ldrb	r3, [r9, #1516]
  592af8:	e3530000 	cmp	r3, #0	; 0x0
  592afc:	0a00000a 	beq	592b2c <_ZN9Character18requestCombatTokenEv+0x740>
  592b00:	e3a06000 	mov	r6, #0	; 0x0
  592b04:	e3a0c001 	mov	ip, #1	; 0x1
  592b08:	eafffea3 	b	59259c <_ZN9Character18requestCombatTokenEv+0x1b0>
  592b0c:	e2840008 	add	r0, r4, #8	; 0x8
  592b10:	e3e01000 	mvn	r1, #0	; 0x0
  592b14:	eb1bc4f1 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  592b18:	e3500000 	cmp	r0, #0	; 0x0
  592b1c:	caffff2a 	bgt	5927cc <_ZN9Character18requestCombatTokenEv+0x3e0>
  592b20:	e1a00004 	mov	r0, r4
  592b24:	ebf7e674 	bl	38c4fc <_Z10GlitchFreePv>
  592b28:	eaffff27 	b	5927cc <_ZN9Character18requestCombatTokenEv+0x3e0>
  592b2c:	e5d93554 	ldrb	r3, [r9, #1364]
  592b30:	e3530000 	cmp	r3, #0	; 0x0
  592b34:	0afffe91 	beq	592580 <_ZN9Character18requestCombatTokenEv+0x194>
  592b38:	e5993000 	ldr	r3, [r9]
  592b3c:	e1a00009 	mov	r0, r9
  592b40:	e1a0e00f 	mov	lr, pc
  592b44:	e593f144 	ldr	pc, [r3, #324]
  592b48:	e3500000 	cmp	r0, #0	; 0x0
  592b4c:	1afffe8b 	bne	592580 <_ZN9Character18requestCombatTokenEv+0x194>
  592b50:	e5957abc 	ldr	r7, [r5, #2748]
  592b54:	eaffffe9 	b	592b00 <_ZN9Character18requestCombatTokenEv+0x714>
  592b58:	e59f0014 	ldr	r0, [pc, #20]	; 592b74 <_ZN9Character18requestCombatTokenEv+0x788>
  592b5c:	e08f0000 	add	r0, pc, r0
  592b60:	eb1a9a72 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  592b64:	008f309c 	.word	0x008f309c
  592b68:	000047e0 	.word	0x000047e0
  592b6c:	000006bc 	.word	0x000006bc
  592b70:	00002a74 	.word	0x00002a74
  592b74:	00797340 	.word	0x00797340
