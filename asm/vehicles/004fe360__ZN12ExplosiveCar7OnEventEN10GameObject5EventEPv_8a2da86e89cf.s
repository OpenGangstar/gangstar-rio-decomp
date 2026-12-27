/* _ZN12ExplosiveCar7OnEventEN10GameObject5EventEPv
 * ExplosiveCar::OnEvent(GameObject::Event, void*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1323
 * Address: 0x004fe360  Size: 0x5e0
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:ExplosiveCar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 1323
 * Status: analysis listing
 */

004fe360 <_ZN12ExplosiveCar7OnEventEN10GameObject5EventEPv>:
  4fe360:	e3510004 	cmp	r1, #4	; 0x4
  4fe364:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4fe368:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  4fe36c:	e1a04000 	mov	r4, r0
  4fe370:	e24ddf5b 	sub	sp, sp, #364	; 0x16c
  4fe374:	0a000002 	beq	4fe384 <_ZN12ExplosiveCar7OnEventEN10GameObject5EventEPv+0x24>
  4fe378:	e28ddf5b 	add	sp, sp, #364	; 0x16c
  4fe37c:	ecbd8b04 	vldmia	sp!, {d8-d9}
  4fe380:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4fe384:	e5903100 	ldr	r3, [r0, #256]
  4fe388:	e3530000 	cmp	r3, #0	; 0x0
  4fe38c:	0a00015f 	beq	4fe910 <_ZN12ExplosiveCar7OnEventEN10GameObject5EventEPv+0x5b0>
  4fe390:	e590618c 	ldr	r6, [r0, #396]
  4fe394:	e28d5e15 	add	r5, sp, #336	; 0x150
  4fe398:	e1a00005 	mov	r0, r5
  4fe39c:	e1a01004 	mov	r1, r4
  4fe3a0:	e5943000 	ldr	r3, [r4]
  4fe3a4:	eddf8ae9 	flds	s17, [pc, #932]
  4fe3a8:	e1a0e00f 	mov	lr, pc
  4fe3ac:	e593f06c 	ldr	pc, [r3, #108]
  4fe3b0:	e28d2f51 	add	r2, sp, #324	; 0x144
  4fe3b4:	e1a00006 	mov	r0, r6
  4fe3b8:	e1a01005 	mov	r1, r5
  4fe3bc:	e3a03001 	mov	r3, #1	; 0x1
  4fe3c0:	edcd8a51 	fsts	s17, [sp, #324]
  4fe3c4:	edcd8a52 	fsts	s17, [sp, #328]
  4fe3c8:	edcd8a53 	fsts	s17, [sp, #332]
  4fe3cc:	ebfd12a0 	bl	442e54 <_ZN9Explosion13drawExplosionEiRKN6glitch4core8vector3dIfEES3_b>
  4fe3d0:	e28d0f4e 	add	r0, sp, #312	; 0x138
  4fe3d4:	e1a01004 	mov	r1, r4
  4fe3d8:	e5943000 	ldr	r3, [r4]
  4fe3dc:	e594518c 	ldr	r5, [r4, #396]
  4fe3e0:	e1a0e00f 	mov	lr, pc
  4fe3e4:	e593f06c 	ldr	pc, [r3, #108]
  4fe3e8:	e28d0f4b 	add	r0, sp, #300	; 0x12c
  4fe3ec:	e1a01004 	mov	r1, r4
  4fe3f0:	e5943000 	ldr	r3, [r4]
  4fe3f4:	ed9f8ad6 	flds	s16, [pc, #856]
  4fe3f8:	e1a0e00f 	mov	lr, pc
  4fe3fc:	e593f078 	ldr	pc, [r3, #120]
  4fe400:	ed946a46 	flds	s12, [r4, #280]
  4fe404:	eddd4a4c 	flds	s9, [sp, #304]
  4fe408:	eddd7a4b 	flds	s15, [sp, #300]
  4fe40c:	eddd5a4d 	flds	s11, [sp, #308]
  4fe410:	ee265a27 	fmuls	s10, s12, s15
  4fe414:	eddd6a4e 	flds	s13, [sp, #312]
  4fe418:	ed9d7a4f 	flds	s14, [sp, #316]
  4fe41c:	eddd7a50 	flds	s15, [sp, #320]
  4fe420:	e28d2f45 	add	r2, sp, #276	; 0x114
  4fe424:	e1a00005 	mov	r0, r5
  4fe428:	e3a03001 	mov	r3, #1	; 0x1
  4fe42c:	e28d1e12 	add	r1, sp, #288	; 0x120
  4fe430:	e28dc018 	add	ip, sp, #24	; 0x18
  4fe434:	e1a08003 	mov	r8, r3
  4fe438:	e58dc014 	str	ip, [sp, #20]
  4fe43c:	edcd8a45 	fsts	s17, [sp, #276]
  4fe440:	edcd8a46 	fsts	s17, [sp, #280]
  4fe444:	edcd8a47 	fsts	s17, [sp, #284]
  4fe448:	e59f530c 	ldr	r5, [pc, #780]	; 4fe75c <_ZN12ExplosiveCar7OnEventEN10GameObject5EventEPv+0x3fc>
  4fe44c:	e28da0d8 	add	sl, sp, #216	; 0xd8
  4fe450:	e28d9068 	add	r9, sp, #104	; 0x68
  4fe454:	e08f5005 	add	r5, pc, r5
  4fe458:	e3a06000 	mov	r6, #0	; 0x0
  4fe45c:	ed9f9abd 	flds	s18, [pc, #756]
  4fe460:	e28db040 	add	fp, sp, #64	; 0x40
  4fe464:	ee665a25 	fmuls	s11, s12, s11
  4fe468:	ee266a24 	fmuls	s12, s12, s9
  4fe46c:	ee456a08 	fmacs	s13, s10, s16
  4fe470:	ee067a08 	fmacs	s14, s12, s16
  4fe474:	edcd6a48 	fsts	s13, [sp, #288]
  4fe478:	ee457a88 	fmacs	s15, s11, s16
  4fe47c:	ed8d7a49 	fsts	s14, [sp, #292]
  4fe480:	edcd7a4a 	fsts	s15, [sp, #296]
  4fe484:	ebfd1272 	bl	442e54 <_ZN9Explosion13drawExplosionEiRKN6glitch4core8vector3dIfEES3_b>
  4fe488:	e28d0f42 	add	r0, sp, #264	; 0x108
  4fe48c:	e1a01004 	mov	r1, r4
  4fe490:	e5943000 	ldr	r3, [r4]
  4fe494:	e594718c 	ldr	r7, [r4, #396]
  4fe498:	e1a0e00f 	mov	lr, pc
  4fe49c:	e593f06c 	ldr	pc, [r3, #108]
  4fe4a0:	e28d00fc 	add	r0, sp, #252	; 0xfc
  4fe4a4:	e1a01004 	mov	r1, r4
  4fe4a8:	e5943000 	ldr	r3, [r4]
  4fe4ac:	e1a0e00f 	mov	lr, pc
  4fe4b0:	e593f078 	ldr	pc, [r3, #120]
  4fe4b4:	ed946a46 	flds	s12, [r4, #280]
  4fe4b8:	eddd4a40 	flds	s9, [sp, #256]
  4fe4bc:	eddd7a3f 	flds	s15, [sp, #252]
  4fe4c0:	eddd5a41 	flds	s11, [sp, #260]
  4fe4c4:	ee265a27 	fmuls	s10, s12, s15
  4fe4c8:	eddd6a42 	flds	s13, [sp, #264]
  4fe4cc:	ed9d7a43 	flds	s14, [sp, #268]
  4fe4d0:	eddd7a44 	flds	s15, [sp, #272]
  4fe4d4:	e28d20e4 	add	r2, sp, #228	; 0xe4
  4fe4d8:	e1a00007 	mov	r0, r7
  4fe4dc:	e1a03008 	mov	r3, r8
  4fe4e0:	e28d10f0 	add	r1, sp, #240	; 0xf0
  4fe4e4:	edcd8a3b 	fsts	s17, [sp, #236]
  4fe4e8:	edcd8a39 	fsts	s17, [sp, #228]
  4fe4ec:	edcd8a3a 	fsts	s17, [sp, #232]
  4fe4f0:	ee665a25 	fmuls	s11, s12, s11
  4fe4f4:	ee266a24 	fmuls	s12, s12, s9
  4fe4f8:	ee456a48 	fnmacs	s13, s10, s16
  4fe4fc:	ee067a48 	fnmacs	s14, s12, s16
  4fe500:	edcd6a3c 	fsts	s13, [sp, #240]
  4fe504:	ee457ac8 	fnmacs	s15, s11, s16
  4fe508:	ed8d7a3d 	fsts	s14, [sp, #244]
  4fe50c:	edcd7a3e 	fsts	s15, [sp, #248]
  4fe510:	ebfd124f 	bl	442e54 <_ZN9Explosion13drawExplosionEiRKN6glitch4core8vector3dIfEES3_b>
  4fe514:	ebfa4a05 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  4fe518:	e1a01004 	mov	r1, r4
  4fe51c:	e5943000 	ldr	r3, [r4]
  4fe520:	e1a07000 	mov	r7, r0
  4fe524:	e1a0000a 	mov	r0, sl
  4fe528:	e1a0e00f 	mov	lr, pc
  4fe52c:	e593f06c 	ldr	pc, [r3, #108]
  4fe530:	e1a02005 	mov	r2, r5
  4fe534:	e1a0300a 	mov	r3, sl
  4fe538:	e1a01007 	mov	r1, r7
  4fe53c:	e1a00009 	mov	r0, r9
  4fe540:	e88d0140 	stm	sp, {r6, r8}
  4fe544:	ed8d9a02 	fsts	s18, [sp, #8]
  4fe548:	eb007b46 	bl	51d268 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x23ac>
  4fe54c:	e1a00009 	mov	r0, r9
  4fe550:	eb1068a8 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  4fe554:	e28d00cc 	add	r0, sp, #204	; 0xcc
  4fe558:	e1a01004 	mov	r1, r4
  4fe55c:	e5943000 	ldr	r3, [r4]
  4fe560:	e1a0e00f 	mov	lr, pc
  4fe564:	e593f06c 	ldr	pc, [r3, #108]
  4fe568:	e28d00c0 	add	r0, sp, #192	; 0xc0
  4fe56c:	e1a01004 	mov	r1, r4
  4fe570:	e5943000 	ldr	r3, [r4]
  4fe574:	e1a0e00f 	mov	lr, pc
  4fe578:	e593f078 	ldr	pc, [r3, #120]
  4fe57c:	ed946a46 	flds	s12, [r4, #280]
  4fe580:	eddd4a31 	flds	s9, [sp, #196]
  4fe584:	eddd7a30 	flds	s15, [sp, #192]
  4fe588:	eddd5a32 	flds	s11, [sp, #200]
  4fe58c:	ee265a27 	fmuls	s10, s12, s15
  4fe590:	eddd6a33 	flds	s13, [sp, #204]
  4fe594:	ed9d7a34 	flds	s14, [sp, #208]
  4fe598:	eddd7a35 	flds	s15, [sp, #212]
  4fe59c:	e1a02005 	mov	r2, r5
  4fe5a0:	e28d30b4 	add	r3, sp, #180	; 0xb4
  4fe5a4:	e1a01007 	mov	r1, r7
  4fe5a8:	e1a0000b 	mov	r0, fp
  4fe5ac:	e88d0140 	stm	sp, {r6, r8}
  4fe5b0:	ed8d9a02 	fsts	s18, [sp, #8]
  4fe5b4:	ee665a25 	fmuls	s11, s12, s11
  4fe5b8:	ee266a24 	fmuls	s12, s12, s9
  4fe5bc:	ee456a08 	fmacs	s13, s10, s16
  4fe5c0:	ee067a08 	fmacs	s14, s12, s16
  4fe5c4:	edcd6a2d 	fsts	s13, [sp, #180]
  4fe5c8:	ee457a88 	fmacs	s15, s11, s16
  4fe5cc:	ed8d7a2e 	fsts	s14, [sp, #184]
  4fe5d0:	edcd7a2f 	fsts	s15, [sp, #188]
  4fe5d4:	eb007b23 	bl	51d268 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x23ac>
  4fe5d8:	e1a0000b 	mov	r0, fp
  4fe5dc:	eb106885 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  4fe5e0:	e28d00a8 	add	r0, sp, #168	; 0xa8
  4fe5e4:	e1a01004 	mov	r1, r4
  4fe5e8:	e5943000 	ldr	r3, [r4]
  4fe5ec:	e1a0e00f 	mov	lr, pc
  4fe5f0:	e593f06c 	ldr	pc, [r3, #108]
  4fe5f4:	e28d009c 	add	r0, sp, #156	; 0x9c
  4fe5f8:	e1a01004 	mov	r1, r4
  4fe5fc:	e5943000 	ldr	r3, [r4]
  4fe600:	e1a0e00f 	mov	lr, pc
  4fe604:	e593f078 	ldr	pc, [r3, #120]
  4fe608:	ed946a46 	flds	s12, [r4, #280]
  4fe60c:	eddd4a28 	flds	s9, [sp, #160]
  4fe610:	eddd7a27 	flds	s15, [sp, #156]
  4fe614:	ed9d5a29 	flds	s10, [sp, #164]
  4fe618:	ee665a27 	fmuls	s11, s12, s15
  4fe61c:	ed9d7a2a 	flds	s14, [sp, #168]
  4fe620:	eddd7a2b 	flds	s15, [sp, #172]
  4fe624:	eddd6a2c 	flds	s13, [sp, #176]
  4fe628:	e1a02005 	mov	r2, r5
  4fe62c:	e1a01007 	mov	r1, r7
  4fe630:	e28d3090 	add	r3, sp, #144	; 0x90
  4fe634:	e59d0014 	ldr	r0, [sp, #20]
  4fe638:	ed8d9a02 	fsts	s18, [sp, #8]
  4fe63c:	e88d0140 	stm	sp, {r6, r8}
  4fe640:	ee265a05 	fmuls	s10, s12, s10
  4fe644:	ee266a24 	fmuls	s12, s12, s9
  4fe648:	ee456a48 	fnmacs	s13, s10, s16
  4fe64c:	ee057ac8 	fnmacs	s14, s11, s16
  4fe650:	edcd6a26 	fsts	s13, [sp, #152]
  4fe654:	ee467a48 	fnmacs	s15, s12, s16
  4fe658:	ed8d7a24 	fsts	s14, [sp, #144]
  4fe65c:	edcd7a25 	fsts	s15, [sp, #148]
  4fe660:	eb007b00 	bl	51d268 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x23ac>
  4fe664:	e59d0014 	ldr	r0, [sp, #20]
  4fe668:	eb106862 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  4fe66c:	e5943100 	ldr	r3, [r4, #256]
  4fe670:	e1a01006 	mov	r1, r6
  4fe674:	e1a00003 	mov	r0, r3
  4fe678:	e5933000 	ldr	r3, [r3]
  4fe67c:	e1a0e00f 	mov	lr, pc
  4fe680:	e593f044 	ldr	pc, [r3, #68]
  4fe684:	e5943100 	ldr	r3, [r4, #256]
  4fe688:	e1a00003 	mov	r0, r3
  4fe68c:	e5933000 	ldr	r3, [r3]
  4fe690:	e5901014 	ldr	r1, [r0, #20]
  4fe694:	e1a0e00f 	mov	lr, pc
  4fe698:	e593f010 	ldr	pc, [r3, #16]
  4fe69c:	e59431a8 	ldr	r3, [r4, #424]
  4fe6a0:	e59421ac 	ldr	r2, [r4, #428]
  4fe6a4:	e0632002 	rsb	r2, r3, r2
  4fe6a8:	e1b02122 	lsrs	r2, r2, #2
  4fe6ac:	0a000031 	beq	4fe778 <_ZN12ExplosiveCar7OnEventEN10GameObject5EventEPv+0x418>
  4fe6b0:	e28daf59 	add	sl, sp, #356	; 0x164
  4fe6b4:	e1a07006 	mov	r7, r6
  4fe6b8:	e5942190 	ldr	r2, [r4, #400]
  4fe6bc:	e3a01001 	mov	r1, #1	; 0x1
  4fe6c0:	e7935106 	ldr	r5, [r3, r6, lsl #2]
  4fe6c4:	e0877001 	add	r7, r7, r1
  4fe6c8:	e7923106 	ldr	r3, [r2, r6, lsl #2]
  4fe6cc:	e5952000 	ldr	r2, [r5]
  4fe6d0:	e3530000 	cmp	r3, #0	; 0x0
  4fe6d4:	e5926074 	ldr	r6, [r2, #116]
  4fe6d8:	e58d3164 	str	r3, [sp, #356]
  4fe6dc:	0a000004 	beq	4fe6f4 <_ZN12ExplosiveCar7OnEventEN10GameObject5EventEPv+0x394>
  4fe6e0:	e5932000 	ldr	r2, [r3]
  4fe6e4:	e512000c 	ldr	r0, [r2, #-12]
  4fe6e8:	e2800004 	add	r0, r0, #4	; 0x4
  4fe6ec:	e0830000 	add	r0, r3, r0
  4fe6f0:	ebfa2152 	bl	386c40 <__aeabi_uwrite8+0x610>
  4fe6f4:	e1a00005 	mov	r0, r5
  4fe6f8:	e1a0100a 	mov	r1, sl
  4fe6fc:	e12fff36 	blx	r6
  4fe700:	e59d5164 	ldr	r5, [sp, #356]
  4fe704:	e3a01001 	mov	r1, #1	; 0x1
  4fe708:	e3550000 	cmp	r5, #0	; 0x0
  4fe70c:	0a000013 	beq	4fe760 <_ZN12ExplosiveCar7OnEventEN10GameObject5EventEPv+0x400>
  4fe710:	e5953000 	ldr	r3, [r5]
  4fe714:	e513800c 	ldr	r8, [r3, #-12]
  4fe718:	e0856008 	add	r6, r5, r8
  4fe71c:	e2860004 	add	r0, r6, #4	; 0x4
  4fe720:	ebfa2154 	bl	386c78 <__aeabi_uwrite8+0x648>
  4fe724:	e3500000 	cmp	r0, #0	; 0x0
  4fe728:	1a00000c 	bne	4fe760 <_ZN12ExplosiveCar7OnEventEN10GameObject5EventEPv+0x400>
  4fe72c:	e1a00006 	mov	r0, r6
  4fe730:	e7953008 	ldr	r3, [r5, r8]
  4fe734:	e1a0e00f 	mov	lr, pc
  4fe738:	e593f008 	ldr	pc, [r3, #8]
  4fe73c:	e7953008 	ldr	r3, [r5, r8]
  4fe740:	e1a00006 	mov	r0, r6
  4fe744:	e1a0e00f 	mov	lr, pc
  4fe748:	e593f004 	ldr	pc, [r3, #4]
  4fe74c:	ea000003 	b	4fe760 <_ZN12ExplosiveCar7OnEventEN10GameObject5EventEPv+0x400>
  4fe750:	42480000 	.word	0x42480000
  4fe754:	3e99999a 	.word	0x3e99999a
  4fe758:	00000000 	.word	0x00000000
  4fe75c:	0084582c 	.word	0x0084582c
  4fe760:	e59431a8 	ldr	r3, [r4, #424]
  4fe764:	e1a06007 	mov	r6, r7
  4fe768:	e59421ac 	ldr	r2, [r4, #428]
  4fe76c:	e0632002 	rsb	r2, r3, r2
  4fe770:	e1570142 	cmp	r7, r2, asr #2
  4fe774:	3affffcf 	bcc	4fe6b8 <_ZN12ExplosiveCar7OnEventEN10GameObject5EventEPv+0x358>
  4fe778:	e59431b4 	ldr	r3, [r4, #436]
  4fe77c:	e59471b8 	ldr	r7, [r4, #440]
  4fe780:	e0637007 	rsb	r7, r3, r7
  4fe784:	e1a07147 	asr	r7, r7, #2
  4fe788:	e3570000 	cmp	r7, #0	; 0x0
  4fe78c:	da00002a 	ble	4fe83c <_ZN12ExplosiveCar7OnEventEN10GameObject5EventEPv+0x4dc>
  4fe790:	e3a05000 	mov	r5, #0	; 0x0
  4fe794:	e28d9e16 	add	r9, sp, #352	; 0x160
  4fe798:	ea000000 	b	4fe7a0 <_ZN12ExplosiveCar7OnEventEN10GameObject5EventEPv+0x440>
  4fe79c:	e59431b4 	ldr	r3, [r4, #436]
  4fe7a0:	e5942190 	ldr	r2, [r4, #400]
  4fe7a4:	e3a01001 	mov	r1, #1	; 0x1
  4fe7a8:	e7936105 	ldr	r6, [r3, r5, lsl #2]
  4fe7ac:	e7923105 	ldr	r3, [r2, r5, lsl #2]
  4fe7b0:	e0855001 	add	r5, r5, r1
  4fe7b4:	e5962000 	ldr	r2, [r6]
  4fe7b8:	e3530000 	cmp	r3, #0	; 0x0
  4fe7bc:	e5928070 	ldr	r8, [r2, #112]
  4fe7c0:	e58d3160 	str	r3, [sp, #352]
  4fe7c4:	0a000004 	beq	4fe7dc <_ZN12ExplosiveCar7OnEventEN10GameObject5EventEPv+0x47c>
  4fe7c8:	e5932000 	ldr	r2, [r3]
  4fe7cc:	e512000c 	ldr	r0, [r2, #-12]
  4fe7d0:	e2800004 	add	r0, r0, #4	; 0x4
  4fe7d4:	e0830000 	add	r0, r3, r0
  4fe7d8:	ebfa2118 	bl	386c40 <__aeabi_uwrite8+0x610>
  4fe7dc:	e1a00006 	mov	r0, r6
  4fe7e0:	e1a01009 	mov	r1, r9
  4fe7e4:	e12fff38 	blx	r8
  4fe7e8:	e59d6160 	ldr	r6, [sp, #352]
  4fe7ec:	e3a01001 	mov	r1, #1	; 0x1
  4fe7f0:	e3560000 	cmp	r6, #0	; 0x0
  4fe7f4:	0a00000e 	beq	4fe834 <_ZN12ExplosiveCar7OnEventEN10GameObject5EventEPv+0x4d4>
  4fe7f8:	e5963000 	ldr	r3, [r6]
  4fe7fc:	e513a00c 	ldr	sl, [r3, #-12]
  4fe800:	e086800a 	add	r8, r6, sl
  4fe804:	e2880004 	add	r0, r8, #4	; 0x4
  4fe808:	ebfa211a 	bl	386c78 <__aeabi_uwrite8+0x648>
  4fe80c:	e3500000 	cmp	r0, #0	; 0x0
  4fe810:	1a000007 	bne	4fe834 <_ZN12ExplosiveCar7OnEventEN10GameObject5EventEPv+0x4d4>
  4fe814:	e1a00008 	mov	r0, r8
  4fe818:	e796300a 	ldr	r3, [r6, sl]
  4fe81c:	e1a0e00f 	mov	lr, pc
  4fe820:	e593f008 	ldr	pc, [r3, #8]
  4fe824:	e796300a 	ldr	r3, [r6, sl]
  4fe828:	e1a00008 	mov	r0, r8
  4fe82c:	e1a0e00f 	mov	lr, pc
  4fe830:	e593f004 	ldr	pc, [r3, #4]
  4fe834:	e1550007 	cmp	r5, r7
  4fe838:	1affffd7 	bne	4fe79c <_ZN12ExplosiveCar7OnEventEN10GameObject5EventEPv+0x43c>
  4fe83c:	e59431c0 	ldr	r3, [r4, #448]
  4fe840:	e59421c4 	ldr	r2, [r4, #452]
  4fe844:	e0632002 	rsb	r2, r3, r2
  4fe848:	e1b02122 	lsrs	r2, r2, #2
  4fe84c:	0a00002f 	beq	4fe910 <_ZN12ExplosiveCar7OnEventEN10GameObject5EventEPv+0x5b0>
  4fe850:	e3a02000 	mov	r2, #0	; 0x0
  4fe854:	e1a07107 	lsl	r7, r7, #2
  4fe858:	e1a06002 	mov	r6, r2
  4fe85c:	e28d9f57 	add	r9, sp, #348	; 0x15c
  4fe860:	e5940190 	ldr	r0, [r4, #400]
  4fe864:	e3a01001 	mov	r1, #1	; 0x1
  4fe868:	e7935102 	ldr	r5, [r3, r2, lsl #2]
  4fe86c:	e0866001 	add	r6, r6, r1
  4fe870:	e7903007 	ldr	r3, [r0, r7]
  4fe874:	e2877004 	add	r7, r7, #4	; 0x4
  4fe878:	e5952000 	ldr	r2, [r5]
  4fe87c:	e3530000 	cmp	r3, #0	; 0x0
  4fe880:	e5928070 	ldr	r8, [r2, #112]
  4fe884:	e58d315c 	str	r3, [sp, #348]
  4fe888:	0a000004 	beq	4fe8a0 <_ZN12ExplosiveCar7OnEventEN10GameObject5EventEPv+0x540>
  4fe88c:	e5932000 	ldr	r2, [r3]
  4fe890:	e512000c 	ldr	r0, [r2, #-12]
  4fe894:	e2800004 	add	r0, r0, #4	; 0x4
  4fe898:	e0830000 	add	r0, r3, r0
  4fe89c:	ebfa20e7 	bl	386c40 <__aeabi_uwrite8+0x610>
  4fe8a0:	e1a00005 	mov	r0, r5
  4fe8a4:	e1a01009 	mov	r1, r9
  4fe8a8:	e12fff38 	blx	r8
  4fe8ac:	e59d515c 	ldr	r5, [sp, #348]
  4fe8b0:	e3a01001 	mov	r1, #1	; 0x1
  4fe8b4:	e3550000 	cmp	r5, #0	; 0x0
  4fe8b8:	0a00000e 	beq	4fe8f8 <_ZN12ExplosiveCar7OnEventEN10GameObject5EventEPv+0x598>
  4fe8bc:	e5953000 	ldr	r3, [r5]
  4fe8c0:	e513a00c 	ldr	sl, [r3, #-12]
  4fe8c4:	e085800a 	add	r8, r5, sl
  4fe8c8:	e2880004 	add	r0, r8, #4	; 0x4
  4fe8cc:	ebfa20e9 	bl	386c78 <__aeabi_uwrite8+0x648>
  4fe8d0:	e3500000 	cmp	r0, #0	; 0x0
  4fe8d4:	1a000007 	bne	4fe8f8 <_ZN12ExplosiveCar7OnEventEN10GameObject5EventEPv+0x598>
  4fe8d8:	e1a00008 	mov	r0, r8
  4fe8dc:	e795300a 	ldr	r3, [r5, sl]
  4fe8e0:	e1a0e00f 	mov	lr, pc
  4fe8e4:	e593f008 	ldr	pc, [r3, #8]
  4fe8e8:	e795300a 	ldr	r3, [r5, sl]
  4fe8ec:	e1a00008 	mov	r0, r8
  4fe8f0:	e1a0e00f 	mov	lr, pc
  4fe8f4:	e593f004 	ldr	pc, [r3, #4]
  4fe8f8:	e59431c0 	ldr	r3, [r4, #448]
  4fe8fc:	e1a02006 	mov	r2, r6
  4fe900:	e59411c4 	ldr	r1, [r4, #452]
  4fe904:	e0631001 	rsb	r1, r3, r1
  4fe908:	e1560141 	cmp	r6, r1, asr #2
  4fe90c:	3affffd3 	bcc	4fe860 <_ZN12ExplosiveCar7OnEventEN10GameObject5EventEPv+0x500>
  4fe910:	e59430b4 	ldr	r3, [r4, #180]
  4fe914:	e3130801 	tst	r3, #65536	; 0x10000
  4fe918:	0afffe96 	beq	4fe378 <_ZN12ExplosiveCar7OnEventEN10GameObject5EventEPv+0x18>
  4fe91c:	e3a01000 	mov	r1, #0	; 0x0
  4fe920:	e3a02001 	mov	r2, #1	; 0x1
  4fe924:	e5943000 	ldr	r3, [r4]
  4fe928:	e1a00004 	mov	r0, r4
  4fe92c:	e1a0e00f 	mov	lr, pc
  4fe930:	e593f144 	ldr	pc, [r3, #324]
  4fe934:	ebfa48b9 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  4fe938:	eb0159cb 	bl	55506c <_ZN13ScriptManager12taggedKilledEv>
  4fe93c:	eafffe8d 	b	4fe378 <_ZN12ExplosiveCar7OnEventEN10GameObject5EventEPv+0x18>
