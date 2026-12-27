/* _ZNK10SpawnPoint17hasCloseNeighborsERKN6glitch4core8vector3dIfEEN9SpawnType4EnumEPK11LevelObject
 * SpawnPoint::hasCloseNeighbors(glitch::core::vector3d<float> const&, SpawnType::Enum, LevelObject const*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29746
 * Address: 0x004c1678  Size: 0x1b4
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnPoint; source candidate from embedded path
 * Source file candidate: SpawnPoint.cpp
 * Section: .text
 * Alias symbol indices: 29746
 * Status: analysis listing
 */

004c1678 <_ZNK10SpawnPoint17hasCloseNeighborsERKN6glitch4core8vector3dIfEEN9SpawnType4EnumEPK11LevelObject>:
  4c1678:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  4c167c:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  4c1680:	e24dd02c 	sub	sp, sp, #44	; 0x2c
  4c1684:	eddf7a61 	flds	s15, [pc, #388]
  4c1688:	e2534000 	subs	r4, r3, #0	; 0x0
  4c168c:	e28d300c 	add	r3, sp, #12	; 0xc
  4c1690:	e28d0028 	add	r0, sp, #40	; 0x28
  4c1694:	e3a08000 	mov	r8, #0	; 0x0
  4c1698:	e0802102 	add	r2, r0, r2, lsl #2
  4c169c:	e4838004 	str	r8, [r3], #4
  4c16a0:	ed9f7a5b 	flds	s14, [pc, #364]
  4c16a4:	e4838004 	str	r8, [r3], #4
  4c16a8:	ed8d7a01 	fsts	s14, [sp, #4]
  4c16ac:	e4838004 	str	r8, [r3], #4
  4c16b0:	edcd7a02 	fsts	s15, [sp, #8]
  4c16b4:	e5838000 	str	r8, [r3]
  4c16b8:	edcd7a05 	fsts	s15, [sp, #20]
  4c16bc:	edcd7a03 	fsts	s15, [sp, #12]
  4c16c0:	edcd7a04 	fsts	s15, [sp, #16]
  4c16c4:	e1a05001 	mov	r5, r1
  4c16c8:	ed528a09 	flds	s17, [r2, #-36]
  4c16cc:	0a000003 	beq	4c16e0 <_ZNK10SpawnPoint17hasCloseNeighborsERKN6glitch4core8vector3dIfEEN9SpawnType4EnumEPK11LevelObject+0x68>
  4c16d0:	e594304c 	ldr	r3, [r4, #76]
  4c16d4:	e5d33020 	ldrb	r3, [r3, #32]
  4c16d8:	e1530008 	cmp	r3, r8
  4c16dc:	1a000044 	bne	4c17f4 <_ZNK10SpawnPoint17hasCloseNeighborsERKN6glitch4core8vector3dIfEEN9SpawnType4EnumEPK11LevelObject+0x17c>
  4c16e0:	e3a08000 	mov	r8, #0	; 0x0
  4c16e4:	e59f3138 	ldr	r3, [pc, #312]	; 4c1824 <_ZNK10SpawnPoint17hasCloseNeighborsERKN6glitch4core8vector3dIfEEN9SpawnType4EnumEPK11LevelObject+0x1ac>
  4c16e8:	e79f3003 	ldr	r3, [pc, r3]
  4c16ec:	e5933000 	ldr	r3, [r3]
  4c16f0:	e1a00003 	mov	r0, r3
  4c16f4:	e5933000 	ldr	r3, [r3]
  4c16f8:	e1a0e00f 	mov	lr, pc
  4c16fc:	e593f140 	ldr	pc, [r3, #320]
  4c1700:	e2503000 	subs	r3, r0, #0	; 0x0
  4c1704:	0a000008 	beq	4c172c <_ZNK10SpawnPoint17hasCloseNeighborsERKN6glitch4core8vector3dIfEEN9SpawnType4EnumEPK11LevelObject+0xb4>
  4c1708:	e5933000 	ldr	r3, [r3]
  4c170c:	e1a0e00f 	mov	lr, pc
  4c1710:	e593f0a0 	ldr	pc, [r3, #160]
  4c1714:	eddf7a3f 	flds	s15, [pc, #252]
  4c1718:	ee070a10 	fmsr	s14, r0
  4c171c:	eeb47a67 	fcmps	s14, s15
  4c1720:	eddf7a3d 	flds	s15, [pc, #244]
  4c1724:	eef1fa10 	fmstat
  4c1728:	aef08a67 	fcpysge	s17, s15
  4c172c:	e59f30f4 	ldr	r3, [pc, #244]	; 4c1828 <_ZNK10SpawnPoint17hasCloseNeighborsERKN6glitch4core8vector3dIfEEN9SpawnType4EnumEPK11LevelObject+0x1b0>
  4c1730:	e3a01000 	mov	r1, #0	; 0x0
  4c1734:	edd59a01 	flds	s19, [r5, #4]
  4c1738:	ed959a00 	flds	s18, [r5]
  4c173c:	e79f0003 	ldr	r0, [pc, r3]
  4c1740:	eb047166 	bl	5ddce0 <_ZNK17GameObjectManager8GetFirstEi>
  4c1744:	e2505000 	subs	r5, r0, #0	; 0x0
  4c1748:	0a000025 	beq	4c17e4 <_ZNK10SpawnPoint17hasCloseNeighborsERKN6glitch4core8vector3dIfEEN9SpawnType4EnumEPK11LevelObject+0x16c>
  4c174c:	e3a06002 	mov	r6, #2	; 0x2
  4c1750:	e3a07000 	mov	r7, #0	; 0x0
  4c1754:	e28da01c 	add	sl, sp, #28	; 0x1c
  4c1758:	ed9f8a30 	flds	s16, [pc, #192]
  4c175c:	e595304c 	ldr	r3, [r5, #76]
  4c1760:	e5d32020 	ldrb	r2, [r3, #32]
  4c1764:	e3520000 	cmp	r2, #0	; 0x0
  4c1768:	1a000004 	bne	4c1780 <_ZNK10SpawnPoint17hasCloseNeighborsERKN6glitch4core8vector3dIfEEN9SpawnType4EnumEPK11LevelObject+0x108>
  4c176c:	e1c301d8 	ldrd	r0, [r3, #24]
  4c1770:	e0002006 	and	r2, r0, r6
  4c1774:	e0013007 	and	r3, r1, r7
  4c1778:	e1920003 	orrs	r0, r2, r3
  4c177c:	0a000015 	beq	4c17d8 <_ZNK10SpawnPoint17hasCloseNeighborsERKN6glitch4core8vector3dIfEEN9SpawnType4EnumEPK11LevelObject+0x160>
  4c1780:	e5953008 	ldr	r3, [r5, #8]
  4c1784:	e3130001 	tst	r3, #1	; 0x1
  4c1788:	0a000012 	beq	4c17d8 <_ZNK10SpawnPoint17hasCloseNeighborsERKN6glitch4core8vector3dIfEEN9SpawnType4EnumEPK11LevelObject+0x160>
  4c178c:	e1550008 	cmp	r5, r8
  4c1790:	11550004 	cmpne	r5, r4
  4c1794:	e1a01005 	mov	r1, r5
  4c1798:	e1a0000a 	mov	r0, sl
  4c179c:	0a00000d 	beq	4c17d8 <_ZNK10SpawnPoint17hasCloseNeighborsERKN6glitch4core8vector3dIfEEN9SpawnType4EnumEPK11LevelObject+0x160>
  4c17a0:	e5953000 	ldr	r3, [r5]
  4c17a4:	e1a0e00f 	mov	lr, pc
  4c17a8:	e593f06c 	ldr	pc, [r3, #108]
  4c17ac:	eddd7a08 	flds	s15, [sp, #32]
  4c17b0:	ee777ae9 	fsubs	s15, s15, s19
  4c17b4:	ed9d7a07 	flds	s14, [sp, #28]
  4c17b8:	ed8d8a09 	fsts	s16, [sp, #36]
  4c17bc:	ee677aa7 	fmuls	s15, s15, s15
  4c17c0:	ee377a49 	fsubs	s14, s14, s18
  4c17c4:	ee477a07 	fmacs	s15, s14, s14
  4c17c8:	ee777a88 	fadds	s15, s15, s16
  4c17cc:	eef48ae7 	fcmpes	s17, s15
  4c17d0:	eef1fa10 	fmstat
  4c17d4:	ca00000b 	bgt	4c1808 <_ZNK10SpawnPoint17hasCloseNeighborsERKN6glitch4core8vector3dIfEEN9SpawnType4EnumEPK11LevelObject+0x190>
  4c17d8:	e5955014 	ldr	r5, [r5, #20]
  4c17dc:	e3550000 	cmp	r5, #0	; 0x0
  4c17e0:	1affffdd 	bne	4c175c <_ZNK10SpawnPoint17hasCloseNeighborsERKN6glitch4core8vector3dIfEEN9SpawnType4EnumEPK11LevelObject+0xe4>
  4c17e4:	e3a00000 	mov	r0, #0	; 0x0
  4c17e8:	e28dd02c 	add	sp, sp, #44	; 0x2c
  4c17ec:	ecbd8b04 	vldmia	sp!, {d8-d9}
  4c17f0:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  4c17f4:	e59437d0 	ldr	r3, [r4, #2000]
  4c17f8:	e1530008 	cmp	r3, r8
  4c17fc:	c59437dc 	ldrgt	r3, [r4, #2012]
  4c1800:	c5938000 	ldrgt	r8, [r3]
  4c1804:	eaffffb6 	b	4c16e4 <_ZNK10SpawnPoint17hasCloseNeighborsERKN6glitch4core8vector3dIfEEN9SpawnType4EnumEPK11LevelObject+0x6c>
  4c1808:	e3a00001 	mov	r0, #1	; 0x1
  4c180c:	eafffff5 	b	4c17e8 <_ZNK10SpawnPoint17hasCloseNeighborsERKN6glitch4core8vector3dIfEEN9SpawnType4EnumEPK11LevelObject+0x170>
  4c1810:	48742400 	.word	0x48742400
  4c1814:	481c4000 	.word	0x481c4000
  4c1818:	42960000 	.word	0x42960000
  4c181c:	49742400 	.word	0x49742400
  4c1820:	00000000 	.word	0x00000000
  4c1824:	009c7504 	.word	0x009c7504
  4c1828:	009c7368 	.word	0x009c7368
