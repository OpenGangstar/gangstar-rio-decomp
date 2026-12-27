/* _ZN9GS3DStuff17getClosestVehicleEP11LevelObjectRf
 * GS3DStuff::getClosestVehicle(LevelObject*, float&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32966
 * Address: 0x003b163c  Size: 0x10c
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff; source candidate from embedded path
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Alias symbol indices: 32966
 * Status: analysis listing
 */

003b163c <_ZN9GS3DStuff17getClosestVehicleEP11LevelObjectRf>:
  3b163c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3b1640:	e59f60f8 	ldr	r6, [pc, #248]	; 3b1740 <_ZN9GS3DStuff17getClosestVehicleEP11LevelObjectRf+0x104>
  3b1644:	e59f70f8 	ldr	r7, [pc, #248]	; 3b1744 <_ZN9GS3DStuff17getClosestVehicleEP11LevelObjectRf+0x108>
  3b1648:	e24dd024 	sub	sp, sp, #36	; 0x24
  3b164c:	e08f6006 	add	r6, pc, r6
  3b1650:	e1a08000 	mov	r8, r0
  3b1654:	e1a09001 	mov	r9, r1
  3b1658:	e7963007 	ldr	r3, [r6, r7]
  3b165c:	e8930404 	ldm	r3, {r2, sl}
  3b1660:	e062a00a 	rsb	sl, r2, sl
  3b1664:	e1b0a14a 	asrs	sl, sl, #2
  3b1668:	0a000031 	beq	3b1734 <_ZN9GS3DStuff17getClosestVehicleEP11LevelObjectRf+0xf8>
  3b166c:	e3a05000 	mov	r5, #0	; 0x0
  3b1670:	e28d3014 	add	r3, sp, #20	; 0x14
  3b1674:	e1a04005 	mov	r4, r5
  3b1678:	e1a0a005 	mov	sl, r5
  3b167c:	e58d3004 	str	r3, [sp, #4]
  3b1680:	e28d3008 	add	r3, sp, #8	; 0x8
  3b1684:	e58d3000 	str	r3, [sp]
  3b1688:	e59d0004 	ldr	r0, [sp, #4]
  3b168c:	e1a01008 	mov	r1, r8
  3b1690:	e5983000 	ldr	r3, [r8]
  3b1694:	e2844001 	add	r4, r4, #1	; 0x1
  3b1698:	e1a0e00f 	mov	lr, pc
  3b169c:	e593f06c 	ldr	pc, [r3, #108]
  3b16a0:	e7963007 	ldr	r3, [r6, r7]
  3b16a4:	e59d0000 	ldr	r0, [sp]
  3b16a8:	e1a0b105 	lsl	fp, r5, #2
  3b16ac:	e5933000 	ldr	r3, [r3]
  3b16b0:	e7933105 	ldr	r3, [r3, r5, lsl #2]
  3b16b4:	e1a05004 	mov	r5, r4
  3b16b8:	e1a01003 	mov	r1, r3
  3b16bc:	e5933000 	ldr	r3, [r3]
  3b16c0:	e1a0e00f 	mov	lr, pc
  3b16c4:	e593f06c 	ldr	pc, [r3, #108]
  3b16c8:	ed9d7a06 	flds	s14, [sp, #24]
  3b16cc:	eddd7a03 	flds	s15, [sp, #12]
  3b16d0:	ee777a67 	fsubs	s15, s14, s15
  3b16d4:	eddd6a05 	flds	s13, [sp, #20]
  3b16d8:	ed9d7a02 	flds	s14, [sp, #8]
  3b16dc:	e35a0000 	cmp	sl, #0	; 0x0
  3b16e0:	ee677aa7 	fmuls	s15, s15, s15
  3b16e4:	ee367ac7 	fsubs	s14, s13, s14
  3b16e8:	eddd6a07 	flds	s13, [sp, #28]
  3b16ec:	ee477a07 	fmacs	s15, s14, s14
  3b16f0:	ed9d7a04 	flds	s14, [sp, #16]
  3b16f4:	ee367ac7 	fsubs	s14, s13, s14
  3b16f8:	ee477a07 	fmacs	s15, s14, s14
  3b16fc:	0a000003 	beq	3b1710 <_ZN9GS3DStuff17getClosestVehicleEP11LevelObjectRf+0xd4>
  3b1700:	ed997a00 	flds	s14, [r9]
  3b1704:	eeb47ae7 	fcmpes	s14, s15
  3b1708:	eef1fa10 	fmstat
  3b170c:	da000003 	ble	3b1720 <_ZN9GS3DStuff17getClosestVehicleEP11LevelObjectRf+0xe4>
  3b1710:	e7963007 	ldr	r3, [r6, r7]
  3b1714:	e5933000 	ldr	r3, [r3]
  3b1718:	e793a00b 	ldr	sl, [r3, fp]
  3b171c:	edc97a00 	fsts	s15, [r9]
  3b1720:	e7963007 	ldr	r3, [r6, r7]
  3b1724:	e893000c 	ldm	r3, {r2, r3}
  3b1728:	e0623003 	rsb	r3, r2, r3
  3b172c:	e1540143 	cmp	r4, r3, asr #2
  3b1730:	3affffd4 	bcc	3b1688 <_ZN9GS3DStuff17getClosestVehicleEP11LevelObjectRf+0x4c>
  3b1734:	e1a0000a 	mov	r0, sl
  3b1738:	e28dd024 	add	sp, sp, #36	; 0x24
  3b173c:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3b1740:	00ad3e58 	.word	0x00ad3e58
  3b1744:	00003348 	.word	0x00003348
