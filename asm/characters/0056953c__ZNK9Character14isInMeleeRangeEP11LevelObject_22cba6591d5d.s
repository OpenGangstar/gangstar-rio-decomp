/* _ZNK9Character14isInMeleeRangeEP11LevelObject
 * Character::isInMeleeRange(LevelObject*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14534
 * Address: 0x0056953c  Size: 0x28c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 14534
 * Status: analysis listing
 */

0056953c <_ZNK9Character14isInMeleeRangeEP11LevelObject>:
  56953c:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  569540:	ed2d8b02 	vstmdb	sp!, {d8}
  569544:	e2514000 	subs	r4, r1, #0	; 0x0
  569548:	e24dd034 	sub	sp, sp, #52	; 0x34
  56954c:	e1a05000 	mov	r5, r0
  569550:	0a00006a 	beq	569700 <_ZNK9Character14isInMeleeRangeEP11LevelObject+0x1c4>
  569554:	e594304c 	ldr	r3, [r4, #76]
  569558:	e3a01000 	mov	r1, #0	; 0x0
  56955c:	e3a00002 	mov	r0, #2	; 0x2
  569560:	e1c361d8 	ldrd	r6, [r3, #24]
  569564:	e0062000 	and	r2, r6, r0
  569568:	e0073001 	and	r3, r7, r1
  56956c:	e1921003 	orrs	r1, r2, r3
  569570:	0a00000a 	beq	5695a0 <_ZNK9Character14isInMeleeRangeEP11LevelObject+0x64>
  569574:	e5943884 	ldr	r3, [r4, #2180]
  569578:	e3530000 	cmp	r3, #0	; 0x0
  56957c:	0a000007 	beq	5695a0 <_ZNK9Character14isInMeleeRangeEP11LevelObject+0x64>
  569580:	e30038b8 	movw	r3, #2232	; 0x8b8
  569584:	e3a00c01 	mov	r0, #256	; 0x100
  569588:	e3a01000 	mov	r1, #0	; 0x0
  56958c:	e18460d3 	ldrd	r6, [r4, r3]
  569590:	e0062000 	and	r2, r6, r0
  569594:	e0073001 	and	r3, r7, r1
  569598:	e3520c01 	cmp	r2, #256	; 0x100
  56959c:	0a00004b 	beq	5696d0 <_ZNK9Character14isInMeleeRangeEP11LevelObject+0x194>
  5695a0:	e1a00005 	mov	r0, r5
  5695a4:	eb0005d6 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  5695a8:	e3500000 	cmp	r0, #0	; 0x0
  5695ac:	1a000026 	bne	56964c <_ZNK9Character14isInMeleeRangeEP11LevelObject+0x110>
  5695b0:	e28d000c 	add	r0, sp, #12	; 0xc
  5695b4:	e1a01005 	mov	r1, r5
  5695b8:	e5953000 	ldr	r3, [r5]
  5695bc:	e1a0e00f 	mov	lr, pc
  5695c0:	e593f06c 	ldr	pc, [r3, #108]
  5695c4:	e5943000 	ldr	r3, [r4]
  5695c8:	e1a0000d 	mov	r0, sp
  5695cc:	e1a01004 	mov	r1, r4
  5695d0:	e1a0e00f 	mov	lr, pc
  5695d4:	e593f06c 	ldr	pc, [r3, #108]
  5695d8:	ed9d7a04 	flds	s14, [sp, #16]
  5695dc:	eddd7a01 	flds	s15, [sp, #4]
  5695e0:	ee777a67 	fsubs	s15, s14, s15
  5695e4:	ed9d7a03 	flds	s14, [sp, #12]
  5695e8:	ee278aa7 	fmuls	s16, s15, s15
  5695ec:	eddd7a00 	flds	s15, [sp]
  5695f0:	ee777a67 	fsubs	s15, s14, s15
  5695f4:	ed9d7a05 	flds	s14, [sp, #20]
  5695f8:	ee078aa7 	fmacs	s16, s15, s15
  5695fc:	eddd7a02 	flds	s15, [sp, #8]
  569600:	ee777a67 	fsubs	s15, s14, s15
  569604:	ee078aa7 	fmacs	s16, s15, s15
  569608:	e5953a58 	ldr	r3, [r5, #2648]
  56960c:	e2432001 	sub	r2, r3, #1	; 0x1
  569610:	e3520f4b 	cmp	r2, #300	; 0x12c
  569614:	2a000041 	bcs	569720 <_ZNK9Character14isInMeleeRangeEP11LevelObject+0x1e4>
  569618:	e0030393 	mul	r3, r3, r3
  56961c:	ee083a90 	fmsr	s17, r3
  569620:	eef88ae8 	fsitos	s17, s17
  569624:	e5953960 	ldr	r3, [r5, #2400]
  569628:	e1540003 	cmp	r4, r3
  56962c:	0a00005a 	beq	56979c <_ZNK9Character14isInMeleeRangeEP11LevelObject+0x260>
  569630:	eeb48ae8 	fcmpes	s16, s17
  569634:	eef1fa10 	fmstat
  569638:	83a00000 	movhi	r0, #0	; 0x0
  56963c:	93a00001 	movls	r0, #1	; 0x1
  569640:	e28dd034 	add	sp, sp, #52	; 0x34
  569644:	ecbd8b02 	vldmia	sp!, {d8}
  569648:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  56964c:	e594304c 	ldr	r3, [r4, #76]
  569650:	e5d33020 	ldrb	r3, [r3, #32]
  569654:	e3530000 	cmp	r3, #0	; 0x0
  569658:	0affffd4 	beq	5695b0 <_ZNK9Character14isInMeleeRangeEP11LevelObject+0x74>
  56965c:	e59535ac 	ldr	r3, [r5, #1452]
  569660:	e3530000 	cmp	r3, #0	; 0x0
  569664:	0affffd1 	beq	5695b0 <_ZNK9Character14isInMeleeRangeEP11LevelObject+0x74>
  569668:	e5933020 	ldr	r3, [r3, #32]
  56966c:	e59330a4 	ldr	r3, [r3, #164]
  569670:	e5933000 	ldr	r3, [r3]
  569674:	e1530004 	cmp	r3, r4
  569678:	1affffcc 	bne	5695b0 <_ZNK9Character14isInMeleeRangeEP11LevelObject+0x74>
  56967c:	e28d0024 	add	r0, sp, #36	; 0x24
  569680:	e1a01005 	mov	r1, r5
  569684:	e5953000 	ldr	r3, [r5]
  569688:	e1a0e00f 	mov	lr, pc
  56968c:	e593f06c 	ldr	pc, [r3, #108]
  569690:	e28d0018 	add	r0, sp, #24	; 0x18
  569694:	e1a01005 	mov	r1, r5
  569698:	eb000bcd 	bl	56c5d4 <_ZNK9Character19getCoverDestinationEv>
  56969c:	ed9d7a0a 	flds	s14, [sp, #40]
  5696a0:	eddd7a07 	flds	s15, [sp, #28]
  5696a4:	ee777a67 	fsubs	s15, s14, s15
  5696a8:	ed9d7a09 	flds	s14, [sp, #36]
  5696ac:	ee278aa7 	fmuls	s16, s15, s15
  5696b0:	eddd7a06 	flds	s15, [sp, #24]
  5696b4:	ee777a67 	fsubs	s15, s14, s15
  5696b8:	ed9d7a0b 	flds	s14, [sp, #44]
  5696bc:	ee078aa7 	fmacs	s16, s15, s15
  5696c0:	eddd7a08 	flds	s15, [sp, #32]
  5696c4:	ee777a67 	fsubs	s15, s14, s15
  5696c8:	ee078aa7 	fmacs	s16, s15, s15
  5696cc:	eaffffcd 	b	569608 <_ZNK9Character14isInMeleeRangeEP11LevelObject+0xcc>
  5696d0:	e3530000 	cmp	r3, #0	; 0x0
  5696d4:	1affffb1 	bne	5695a0 <_ZNK9Character14isInMeleeRangeEP11LevelObject+0x64>
  5696d8:	e5943000 	ldr	r3, [r4]
  5696dc:	e1a00004 	mov	r0, r4
  5696e0:	e1a0e00f 	mov	lr, pc
  5696e4:	e593f140 	ldr	pc, [r3, #320]
  5696e8:	e5900050 	ldr	r0, [r0, #80]
  5696ec:	eb01c4c4 	bl	5daa04 <_ZN17GameObjectManager9isJetpackEi>
  5696f0:	e3500000 	cmp	r0, #0	; 0x0
  5696f4:	1affffa9 	bne	5695a0 <_ZNK9Character14isInMeleeRangeEP11LevelObject+0x64>
  5696f8:	e3a00000 	mov	r0, #0	; 0x0
  5696fc:	eaffffcf 	b	569640 <_ZNK9Character14isInMeleeRangeEP11LevelObject+0x104>
  569700:	e5904960 	ldr	r4, [r0, #2400]
  569704:	e3540000 	cmp	r4, #0	; 0x0
  569708:	1affff91 	bne	569554 <_ZNK9Character14isInMeleeRangeEP11LevelObject+0x18>
  56970c:	e5904964 	ldr	r4, [r0, #2404]
  569710:	e3540000 	cmp	r4, #0	; 0x0
  569714:	1affff8e 	bne	569554 <_ZNK9Character14isInMeleeRangeEP11LevelObject+0x18>
  569718:	e3a00000 	mov	r0, #0	; 0x0
  56971c:	eaffffc7 	b	569640 <_ZNK9Character14isInMeleeRangeEP11LevelObject+0x104>
  569720:	e1a00005 	mov	r0, r5
  569724:	eb000576 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  569728:	e3500000 	cmp	r0, #0	; 0x0
  56972c:	0a000018 	beq	569794 <_ZNK9Character14isInMeleeRangeEP11LevelObject+0x258>
  569730:	e594304c 	ldr	r3, [r4, #76]
  569734:	e3a01000 	mov	r1, #0	; 0x0
  569738:	e3a00002 	mov	r0, #2	; 0x2
  56973c:	e1c361d8 	ldrd	r6, [r3, #24]
  569740:	e0062000 	and	r2, r6, r0
  569744:	e0073001 	and	r3, r7, r1
  569748:	e1921003 	orrs	r1, r2, r3
  56974c:	0a000002 	beq	56975c <_ZNK9Character14isInMeleeRangeEP11LevelObject+0x220>
  569750:	e5d4377e 	ldrb	r3, [r4, #1918]
  569754:	e3530000 	cmp	r3, #0	; 0x0
  569758:	1a00000d 	bne	569794 <_ZNK9Character14isInMeleeRangeEP11LevelObject+0x258>
  56975c:	e5953000 	ldr	r3, [r5]
  569760:	e1a00005 	mov	r0, r5
  569764:	e1a0e00f 	mov	lr, pc
  569768:	e593f164 	ldr	pc, [r3, #356]
  56976c:	e5953000 	ldr	r3, [r5]
  569770:	e59060ec 	ldr	r6, [r0, #236]
  569774:	e1a00005 	mov	r0, r5
  569778:	e1a0e00f 	mov	lr, pc
  56977c:	e593f164 	ldr	pc, [r3, #356]
  569780:	e59030ec 	ldr	r3, [r0, #236]
  569784:	e0030693 	mul	r3, r3, r6
  569788:	ee083a90 	fmsr	s17, r3
  56978c:	eef88ae8 	fsitos	s17, s17
  569790:	eaffffa3 	b	569624 <_ZNK9Character14isInMeleeRangeEP11LevelObject+0xe8>
  569794:	eddf8a0a 	flds	s17, [pc, #40]
  569798:	eaffffa1 	b	569624 <_ZNK9Character14isInMeleeRangeEP11LevelObject+0xe8>
  56979c:	e1a00005 	mov	r0, r5
  5697a0:	eb000557 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  5697a4:	e3500000 	cmp	r0, #0	; 0x0
  5697a8:	1ef07a08 	fconstsne	s15, #8
  5697ac:	1e688aa7 	fmulsne	s17, s17, s15
  5697b0:	1affff9e 	bne	569630 <_ZNK9Character14isInMeleeRangeEP11LevelObject+0xf4>
  5697b4:	e5d535ec 	ldrb	r3, [r5, #1516]
  5697b8:	e3530000 	cmp	r3, #0	; 0x0
  5697bc:	1e788aa8 	faddsne	s17, s17, s17
  5697c0:	eaffff9a 	b	569630 <_ZNK9Character14isInMeleeRangeEP11LevelObject+0xf4>
  5697c4:	47afc800 	.word	0x47afc800
