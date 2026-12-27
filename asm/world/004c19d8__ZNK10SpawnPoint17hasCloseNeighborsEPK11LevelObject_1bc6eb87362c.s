/* _ZNK10SpawnPoint17hasCloseNeighborsEPK11LevelObject
 * SpawnPoint::hasCloseNeighbors(LevelObject const*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23976
 * Address: 0x004c19d8  Size: 0x12c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnPoint; source candidate from embedded path
 * Source file candidate: SpawnPoint.cpp
 * Section: .text
 * Alias symbol indices: 23976
 * Status: analysis listing
 */

004c19d8 <_ZNK10SpawnPoint17hasCloseNeighborsEPK11LevelObject>:
  4c19d8:	e59f3120 	ldr	r3, [pc, #288]	; 4c1b00 <_ZNK10SpawnPoint17hasCloseNeighborsEPK11LevelObject+0x128>
  4c19dc:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  4c19e0:	ed2d8b02 	vstmdb	sp!, {d8}
  4c19e4:	e1a05001 	mov	r5, r1
  4c19e8:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  4c19ec:	e1a06000 	mov	r6, r0
  4c19f0:	e3a01000 	mov	r1, #0	; 0x0
  4c19f4:	e79f0003 	ldr	r0, [pc, r3]
  4c19f8:	eb0470b8 	bl	5ddce0 <_ZNK17GameObjectManager8GetFirstEi>
  4c19fc:	e3550000 	cmp	r5, #0	; 0x0
  4c1a00:	e1a04000 	mov	r4, r0
  4c1a04:	0a000003 	beq	4c1a18 <_ZNK10SpawnPoint17hasCloseNeighborsEPK11LevelObject+0x40>
  4c1a08:	e595304c 	ldr	r3, [r5, #76]
  4c1a0c:	e5d33020 	ldrb	r3, [r3, #32]
  4c1a10:	e3530000 	cmp	r3, #0	; 0x0
  4c1a14:	1a00002f 	bne	4c1ad8 <_ZNK10SpawnPoint17hasCloseNeighborsEPK11LevelObject+0x100>
  4c1a18:	e3a07000 	mov	r7, #0	; 0x0
  4c1a1c:	e3540000 	cmp	r4, #0	; 0x0
  4c1a20:	0a000028 	beq	4c1ac8 <_ZNK10SpawnPoint17hasCloseNeighborsEPK11LevelObject+0xf0>
  4c1a24:	e28d800c 	add	r8, sp, #12	; 0xc
  4c1a28:	e1a0a00d 	mov	sl, sp
  4c1a2c:	ed9f8a31 	flds	s16, [pc, #196]
  4c1a30:	eddf8a31 	flds	s17, [pc, #196]
  4c1a34:	e594304c 	ldr	r3, [r4, #76]
  4c1a38:	e5933010 	ldr	r3, [r3, #16]
  4c1a3c:	e353000b 	cmp	r3, #11	; 0xb
  4c1a40:	0a00001d 	beq	4c1abc <_ZNK10SpawnPoint17hasCloseNeighborsEPK11LevelObject+0xe4>
  4c1a44:	e5943008 	ldr	r3, [r4, #8]
  4c1a48:	e3130001 	tst	r3, #1	; 0x1
  4c1a4c:	0a00001a 	beq	4c1abc <_ZNK10SpawnPoint17hasCloseNeighborsEPK11LevelObject+0xe4>
  4c1a50:	e1540007 	cmp	r4, r7
  4c1a54:	11540005 	cmpne	r4, r5
  4c1a58:	e1a01004 	mov	r1, r4
  4c1a5c:	e1a00008 	mov	r0, r8
  4c1a60:	0a000015 	beq	4c1abc <_ZNK10SpawnPoint17hasCloseNeighborsEPK11LevelObject+0xe4>
  4c1a64:	e5943000 	ldr	r3, [r4]
  4c1a68:	e1a0e00f 	mov	lr, pc
  4c1a6c:	e593f06c 	ldr	pc, [r3, #108]
  4c1a70:	e5963000 	ldr	r3, [r6]
  4c1a74:	e1a0000d 	mov	r0, sp
  4c1a78:	e1a01006 	mov	r1, r6
  4c1a7c:	e1a0e00f 	mov	lr, pc
  4c1a80:	e593f06c 	ldr	pc, [r3, #108]
  4c1a84:	ed9d7a04 	flds	s14, [sp, #16]
  4c1a88:	eddd7a01 	flds	s15, [sp, #4]
  4c1a8c:	ee777a67 	fsubs	s15, s14, s15
  4c1a90:	eddd6a03 	flds	s13, [sp, #12]
  4c1a94:	ed9d7a00 	flds	s14, [sp]
  4c1a98:	ed8d8a05 	fsts	s16, [sp, #20]
  4c1a9c:	ed8d8a02 	fsts	s16, [sp, #8]
  4c1aa0:	ee677aa7 	fmuls	s15, s15, s15
  4c1aa4:	ee367ac7 	fsubs	s14, s13, s14
  4c1aa8:	ee477a07 	fmacs	s15, s14, s14
  4c1aac:	ee777a88 	fadds	s15, s15, s16
  4c1ab0:	eef47ae8 	fcmpes	s15, s17
  4c1ab4:	eef1fa10 	fmstat
  4c1ab8:	4a00000c 	bmi	4c1af0 <_ZNK10SpawnPoint17hasCloseNeighborsEPK11LevelObject+0x118>
  4c1abc:	e5944014 	ldr	r4, [r4, #20]
  4c1ac0:	e3540000 	cmp	r4, #0	; 0x0
  4c1ac4:	1affffda 	bne	4c1a34 <_ZNK10SpawnPoint17hasCloseNeighborsEPK11LevelObject+0x5c>
  4c1ac8:	e3a00000 	mov	r0, #0	; 0x0
  4c1acc:	e28dd01c 	add	sp, sp, #28	; 0x1c
  4c1ad0:	ecbd8b02 	vldmia	sp!, {d8}
  4c1ad4:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  4c1ad8:	e59537d0 	ldr	r3, [r5, #2000]
  4c1adc:	e3530000 	cmp	r3, #0	; 0x0
  4c1ae0:	daffffcc 	ble	4c1a18 <_ZNK10SpawnPoint17hasCloseNeighborsEPK11LevelObject+0x40>
  4c1ae4:	e59537dc 	ldr	r3, [r5, #2012]
  4c1ae8:	e5937000 	ldr	r7, [r3]
  4c1aec:	eaffffca 	b	4c1a1c <_ZNK10SpawnPoint17hasCloseNeighborsEPK11LevelObject+0x44>
  4c1af0:	e3a00001 	mov	r0, #1	; 0x1
  4c1af4:	eafffff4 	b	4c1acc <_ZNK10SpawnPoint17hasCloseNeighborsEPK11LevelObject+0xf4>
  4c1af8:	00000000 	.word	0x00000000
  4c1afc:	48742400 	.word	0x48742400
  4c1b00:	009c70b0 	.word	0x009c70b0
