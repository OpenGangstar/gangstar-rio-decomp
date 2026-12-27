/* _ZNK10SpawnPoint17getCloseNeighborsERKN6glitch4core8vector3dIfEEN9SpawnType4EnumEPK11LevelObject
 * SpawnPoint::getCloseNeighbors(glitch::core::vector3d<float> const&, SpawnType::Enum, LevelObject const*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 36345
 * Address: 0x004c182c  Size: 0x1ac
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnPoint; source candidate from embedded path
 * Source file candidate: SpawnPoint.cpp
 * Section: .text
 * Alias symbol indices: 36345
 * Status: analysis listing
 */

004c182c <_ZNK10SpawnPoint17getCloseNeighborsERKN6glitch4core8vector3dIfEEN9SpawnType4EnumEPK11LevelObject>:
  4c182c:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  4c1830:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  4c1834:	e24dd02c 	sub	sp, sp, #44	; 0x2c
  4c1838:	eddf7a5f 	flds	s15, [pc, #380]
  4c183c:	e2534000 	subs	r4, r3, #0	; 0x0
  4c1840:	e28d300c 	add	r3, sp, #12	; 0xc
  4c1844:	e28d0028 	add	r0, sp, #40	; 0x28
  4c1848:	e3a08000 	mov	r8, #0	; 0x0
  4c184c:	e0802102 	add	r2, r0, r2, lsl #2
  4c1850:	e4838004 	str	r8, [r3], #4
  4c1854:	ed9f7a59 	flds	s14, [pc, #356]
  4c1858:	e4838004 	str	r8, [r3], #4
  4c185c:	ed8d7a01 	fsts	s14, [sp, #4]
  4c1860:	e4838004 	str	r8, [r3], #4
  4c1864:	edcd7a02 	fsts	s15, [sp, #8]
  4c1868:	e5838000 	str	r8, [r3]
  4c186c:	edcd7a05 	fsts	s15, [sp, #20]
  4c1870:	edcd7a03 	fsts	s15, [sp, #12]
  4c1874:	edcd7a04 	fsts	s15, [sp, #16]
  4c1878:	e1a05001 	mov	r5, r1
  4c187c:	ed528a09 	flds	s17, [r2, #-36]
  4c1880:	0a000003 	beq	4c1894 <_ZNK10SpawnPoint17getCloseNeighborsERKN6glitch4core8vector3dIfEEN9SpawnType4EnumEPK11LevelObject+0x68>
  4c1884:	e594304c 	ldr	r3, [r4, #76]
  4c1888:	e5d33020 	ldrb	r3, [r3, #32]
  4c188c:	e1530008 	cmp	r3, r8
  4c1890:	1a000044 	bne	4c19a8 <_ZNK10SpawnPoint17getCloseNeighborsERKN6glitch4core8vector3dIfEEN9SpawnType4EnumEPK11LevelObject+0x17c>
  4c1894:	e3a08000 	mov	r8, #0	; 0x0
  4c1898:	e59f3130 	ldr	r3, [pc, #304]	; 4c19d0 <_ZNK10SpawnPoint17getCloseNeighborsERKN6glitch4core8vector3dIfEEN9SpawnType4EnumEPK11LevelObject+0x1a4>
  4c189c:	e79f3003 	ldr	r3, [pc, r3]
  4c18a0:	e5933000 	ldr	r3, [r3]
  4c18a4:	e1a00003 	mov	r0, r3
  4c18a8:	e5933000 	ldr	r3, [r3]
  4c18ac:	e1a0e00f 	mov	lr, pc
  4c18b0:	e593f140 	ldr	pc, [r3, #320]
  4c18b4:	e2503000 	subs	r3, r0, #0	; 0x0
  4c18b8:	0a000008 	beq	4c18e0 <_ZNK10SpawnPoint17getCloseNeighborsERKN6glitch4core8vector3dIfEEN9SpawnType4EnumEPK11LevelObject+0xb4>
  4c18bc:	e5933000 	ldr	r3, [r3]
  4c18c0:	e1a0e00f 	mov	lr, pc
  4c18c4:	e593f0a0 	ldr	pc, [r3, #160]
  4c18c8:	eddf7a3d 	flds	s15, [pc, #244]
  4c18cc:	ee070a10 	fmsr	s14, r0
  4c18d0:	eeb47a67 	fcmps	s14, s15
  4c18d4:	eddf7a3b 	flds	s15, [pc, #236]
  4c18d8:	eef1fa10 	fmstat
  4c18dc:	aef08a67 	fcpysge	s17, s15
  4c18e0:	e59f30ec 	ldr	r3, [pc, #236]	; 4c19d4 <_ZNK10SpawnPoint17getCloseNeighborsERKN6glitch4core8vector3dIfEEN9SpawnType4EnumEPK11LevelObject+0x1a8>
  4c18e4:	e3a01000 	mov	r1, #0	; 0x0
  4c18e8:	edd59a01 	flds	s19, [r5, #4]
  4c18ec:	ed959a00 	flds	s18, [r5]
  4c18f0:	e79f0003 	ldr	r0, [pc, r3]
  4c18f4:	eb0470f9 	bl	5ddce0 <_ZNK17GameObjectManager8GetFirstEi>
  4c18f8:	e2505000 	subs	r5, r0, #0	; 0x0
  4c18fc:	0a000025 	beq	4c1998 <_ZNK10SpawnPoint17getCloseNeighborsERKN6glitch4core8vector3dIfEEN9SpawnType4EnumEPK11LevelObject+0x16c>
  4c1900:	e3a06002 	mov	r6, #2	; 0x2
  4c1904:	e3a07000 	mov	r7, #0	; 0x0
  4c1908:	e28da01c 	add	sl, sp, #28	; 0x1c
  4c190c:	ed9f8a2e 	flds	s16, [pc, #184]
  4c1910:	e595304c 	ldr	r3, [r5, #76]
  4c1914:	e5d32020 	ldrb	r2, [r3, #32]
  4c1918:	e3520000 	cmp	r2, #0	; 0x0
  4c191c:	1a000004 	bne	4c1934 <_ZNK10SpawnPoint17getCloseNeighborsERKN6glitch4core8vector3dIfEEN9SpawnType4EnumEPK11LevelObject+0x108>
  4c1920:	e1c301d8 	ldrd	r0, [r3, #24]
  4c1924:	e0002006 	and	r2, r0, r6
  4c1928:	e0013007 	and	r3, r1, r7
  4c192c:	e1920003 	orrs	r0, r2, r3
  4c1930:	0a000015 	beq	4c198c <_ZNK10SpawnPoint17getCloseNeighborsERKN6glitch4core8vector3dIfEEN9SpawnType4EnumEPK11LevelObject+0x160>
  4c1934:	e5953008 	ldr	r3, [r5, #8]
  4c1938:	e3130001 	tst	r3, #1	; 0x1
  4c193c:	0a000012 	beq	4c198c <_ZNK10SpawnPoint17getCloseNeighborsERKN6glitch4core8vector3dIfEEN9SpawnType4EnumEPK11LevelObject+0x160>
  4c1940:	e1550008 	cmp	r5, r8
  4c1944:	11550004 	cmpne	r5, r4
  4c1948:	e1a01005 	mov	r1, r5
  4c194c:	e1a0000a 	mov	r0, sl
  4c1950:	0a00000d 	beq	4c198c <_ZNK10SpawnPoint17getCloseNeighborsERKN6glitch4core8vector3dIfEEN9SpawnType4EnumEPK11LevelObject+0x160>
  4c1954:	e5953000 	ldr	r3, [r5]
  4c1958:	e1a0e00f 	mov	lr, pc
  4c195c:	e593f06c 	ldr	pc, [r3, #108]
  4c1960:	eddd7a08 	flds	s15, [sp, #32]
  4c1964:	ee777ae9 	fsubs	s15, s15, s19
  4c1968:	ed9d7a07 	flds	s14, [sp, #28]
  4c196c:	ed8d8a09 	fsts	s16, [sp, #36]
  4c1970:	ee677aa7 	fmuls	s15, s15, s15
  4c1974:	ee377a49 	fsubs	s14, s14, s18
  4c1978:	ee477a07 	fmacs	s15, s14, s14
  4c197c:	ee777a88 	fadds	s15, s15, s16
  4c1980:	eef48ae7 	fcmpes	s17, s15
  4c1984:	eef1fa10 	fmstat
  4c1988:	ca000002 	bgt	4c1998 <_ZNK10SpawnPoint17getCloseNeighborsERKN6glitch4core8vector3dIfEEN9SpawnType4EnumEPK11LevelObject+0x16c>
  4c198c:	e5955014 	ldr	r5, [r5, #20]
  4c1990:	e3550000 	cmp	r5, #0	; 0x0
  4c1994:	1affffdd 	bne	4c1910 <_ZNK10SpawnPoint17getCloseNeighborsERKN6glitch4core8vector3dIfEEN9SpawnType4EnumEPK11LevelObject+0xe4>
  4c1998:	e1a00005 	mov	r0, r5
  4c199c:	e28dd02c 	add	sp, sp, #44	; 0x2c
  4c19a0:	ecbd8b04 	vldmia	sp!, {d8-d9}
  4c19a4:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  4c19a8:	e59437d0 	ldr	r3, [r4, #2000]
  4c19ac:	e1530008 	cmp	r3, r8
  4c19b0:	c59437dc 	ldrgt	r3, [r4, #2012]
  4c19b4:	c5938000 	ldrgt	r8, [r3]
  4c19b8:	eaffffb6 	b	4c1898 <_ZNK10SpawnPoint17getCloseNeighborsERKN6glitch4core8vector3dIfEEN9SpawnType4EnumEPK11LevelObject+0x6c>
  4c19bc:	48742400 	.word	0x48742400
  4c19c0:	481c4000 	.word	0x481c4000
  4c19c4:	42960000 	.word	0x42960000
  4c19c8:	49742400 	.word	0x49742400
  4c19cc:	00000000 	.word	0x00000000
  4c19d0:	009c7350 	.word	0x009c7350
  4c19d4:	009c71b4 	.word	0x009c71b4
