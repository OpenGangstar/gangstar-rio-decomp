/* _ZN9Character11parkVehicleERKN6glitch4core8vector3dIfEEb
 * Character::parkVehicle(glitch::core::vector3d<float> const&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16712
 * Address: 0x00573444  Size: 0x1d4
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 16712
 * Status: analysis listing
 */

00573444 <_ZN9Character11parkVehicleERKN6glitch4core8vector3dIfEEb>:
  573444:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  573448:	ed2d8b02 	vstmdb	sp!, {d8}
  57344c:	e59f41b4 	ldr	r4, [pc, #436]	; 573608 <_ZN9Character11parkVehicleERKN6glitch4core8vector3dIfEEb+0x1c4>
  573450:	e59f61b4 	ldr	r6, [pc, #436]	; 57360c <_ZN9Character11parkVehicleERKN6glitch4core8vector3dIfEEb+0x1c8>
  573454:	e24dd034 	sub	sp, sp, #52	; 0x34
  573458:	e08f4004 	add	r4, pc, r4
  57345c:	e1a07000 	mov	r7, r0
  573460:	e1a0a001 	mov	sl, r1
  573464:	e7943006 	ldr	r3, [r4, r6]
  573468:	e5933000 	ldr	r3, [r3]
  57346c:	e5935b8c 	ldr	r5, [r3, #2956]
  573470:	e5953518 	ldr	r3, [r5, #1304]
  573474:	e3130801 	tst	r3, #65536	; 0x10000
  573478:	1a000005 	bne	573494 <_ZN9Character11parkVehicleERKN6glitch4core8vector3dIfEEb+0x50>
  57347c:	e5953000 	ldr	r3, [r5]
  573480:	e1a00005 	mov	r0, r5
  573484:	e1a0e00f 	mov	lr, pc
  573488:	e593f068 	ldr	pc, [r3, #104]
  57348c:	e3500000 	cmp	r0, #0	; 0x0
  573490:	1a000002 	bne	5734a0 <_ZN9Character11parkVehicleERKN6glitch4core8vector3dIfEEb+0x5c>
  573494:	e28dd034 	add	sp, sp, #52	; 0x34
  573498:	ecbd8b02 	vldmia	sp!, {d8}
  57349c:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5734a0:	e1a00005 	mov	r0, r5
  5734a4:	ebf9615c 	bl	3cba1c <_ZNK11LevelObject7isActorEv>
  5734a8:	e3500000 	cmp	r0, #0	; 0x0
  5734ac:	1a000050 	bne	5735f4 <_ZN9Character11parkVehicleERKN6glitch4core8vector3dIfEEb+0x1b0>
  5734b0:	eef77a00 	fconsts	s15, #112
  5734b4:	ed9f8a52 	flds	s16, [pc, #328]
  5734b8:	ed8d8a09 	fsts	s16, [sp, #36]
  5734bc:	ed8d8a0a 	fsts	s16, [sp, #40]
  5734c0:	ed8d8a0b 	fsts	s16, [sp, #44]
  5734c4:	ed8d8a05 	fsts	s16, [sp, #20]
  5734c8:	ed8d8a06 	fsts	s16, [sp, #24]
  5734cc:	ed8d8a07 	fsts	s16, [sp, #28]
  5734d0:	e28d8024 	add	r8, sp, #36	; 0x24
  5734d4:	e28d9014 	add	r9, sp, #20	; 0x14
  5734d8:	edcd7a08 	fsts	s15, [sp, #32]
  5734dc:	ebfd34f5 	bl	4c08b8 <_ZN8SpawnMgr3GetEv>
  5734e0:	e3a01001 	mov	r1, #1	; 0x1
  5734e4:	ebfd2f1f 	bl	4bf168 <_ZN8SpawnMgr6UpdateEi>
  5734e8:	e58d5004 	str	r5, [sp, #4]
  5734ec:	e3a03002 	mov	r3, #2	; 0x2
  5734f0:	e58d3000 	str	r3, [sp]
  5734f4:	e5950518 	ldr	r0, [r5, #1304]
  5734f8:	e1a0300a 	mov	r3, sl
  5734fc:	e1a01008 	mov	r1, r8
  573500:	e1a02009 	mov	r2, r9
  573504:	e7e00850 	ubfx	r0, r0, #16, #1
  573508:	e58d0008 	str	r0, [sp, #8]
  57350c:	e59f00fc 	ldr	r0, [pc, #252]	; 573610 <_ZN9Character11parkVehicleERKN6glitch4core8vector3dIfEEb+0x1cc>
  573510:	e595e050 	ldr	lr, [r5, #80]
  573514:	e794a000 	ldr	sl, [r4, r0]
  573518:	e1a0c30e 	lsl	ip, lr, #6
  57351c:	e59f00f0 	ldr	r0, [pc, #240]	; 573614 <_ZN9Character11parkVehicleERKN6glitch4core8vector3dIfEEb+0x1d0>
  573520:	e59ab010 	ldr	fp, [sl, #16]
  573524:	e04cc18e 	sub	ip, ip, lr, lsl #3
  573528:	e7940000 	ldr	r0, [r4, r0]
  57352c:	e08bc00c 	add	ip, fp, ip
  573530:	e59cc010 	ldr	ip, [ip, #16]
  573534:	e35c0004 	cmp	ip, #4	; 0x4
  573538:	13a0c000 	movne	ip, #0	; 0x0
  57353c:	03a0c001 	moveq	ip, #1	; 0x1
  573540:	e58dc00c 	str	ip, [sp, #12]
  573544:	ebfd4500 	bl	4c494c <_ZN8SpawnMgr16GetValidPositionERN6glitch4core8vector3dIfEERNS1_10quaternionERKS3_N9SpawnType4EnumEPK11LevelObjectbb>
  573548:	e250b000 	subs	fp, r0, #0	; 0x0
  57354c:	1a000008 	bne	573574 <_ZN9Character11parkVehicleERKN6glitch4core8vector3dIfEEb+0x130>
  573550:	e7943006 	ldr	r3, [r4, r6]
  573554:	e1a0100b 	mov	r1, fp
  573558:	e5930000 	ldr	r0, [r3]
  57355c:	ebfcf9d5 	bl	4b1cb8 <_ZN6Player18setLastUsedVehicleEP7Vehicle>
  573560:	e1a0000a 	mov	r0, sl
  573564:	e1a01005 	mov	r1, r5
  573568:	e1a0200b 	mov	r2, fp
  57356c:	eb01aeb0 	bl	5df034 <_ZN17GameObjectManager7disableEP11LevelObjectb>
  573570:	eaffffc7 	b	573494 <_ZN9Character11parkVehicleERKN6glitch4core8vector3dIfEEb+0x50>
  573574:	e5973000 	ldr	r3, [r7]
  573578:	e1a00007 	mov	r0, r7
  57357c:	e595402c 	ldr	r4, [r5, #44]
  573580:	e1a0e00f 	mov	lr, pc
  573584:	e593f0bc 	ldr	pc, [r3, #188]
  573588:	e1a01008 	mov	r1, r8
  57358c:	e1a03000 	mov	r3, r0
  573590:	ed937a05 	flds	s14, [r3, #20]
  573594:	edd37a02 	flds	s15, [r3, #8]
  573598:	ee777a67 	fsubs	s15, s14, s15
  57359c:	e1a00004 	mov	r0, r4
  5735a0:	e3a03000 	mov	r3, #0	; 0x0
  5735a4:	ed8d8a00 	fsts	s16, [sp]
  5735a8:	ee172a90 	fmrs	r2, s15
  5735ac:	ebf98e9b 	bl	3d7020 <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfif>
  5735b0:	e1a01009 	mov	r1, r9
  5735b4:	e58d002c 	str	r0, [sp, #44]
  5735b8:	e1a00005 	mov	r0, r5
  5735bc:	e5953000 	ldr	r3, [r5]
  5735c0:	e1a0e00f 	mov	lr, pc
  5735c4:	e593f084 	ldr	pc, [r3, #132]
  5735c8:	e1a00005 	mov	r0, r5
  5735cc:	e5953000 	ldr	r3, [r5]
  5735d0:	e1a01008 	mov	r1, r8
  5735d4:	e1a0e00f 	mov	lr, pc
  5735d8:	e593f07c 	ldr	pc, [r3, #124]
  5735dc:	e5953008 	ldr	r3, [r5, #8]
  5735e0:	e1a00005 	mov	r0, r5
  5735e4:	e3c33802 	bic	r3, r3, #131072	; 0x20000
  5735e8:	e5853008 	str	r3, [r5, #8]
  5735ec:	eb02c38c 	bl	624424 <_ZN7Vehicle15resetCollisionsEv>
  5735f0:	eaffffa7 	b	573494 <_ZN9Character11parkVehicleERKN6glitch4core8vector3dIfEEb+0x50>
  5735f4:	e5953008 	ldr	r3, [r5, #8]
  5735f8:	e3130b02 	tst	r3, #2048	; 0x800
  5735fc:	0affffa4 	beq	573494 <_ZN9Character11parkVehicleERKN6glitch4core8vector3dIfEEb+0x50>
  573600:	eaffffaa 	b	5734b0 <_ZN9Character11parkVehicleERKN6glitch4core8vector3dIfEEb+0x6c>
  573604:	00000000 	.word	0x00000000
  573608:	0091204c 	.word	0x0091204c
  57360c:	00003748 	.word	0x00003748
  573610:	00003600 	.word	0x00003600
  573614:	000029f4 	.word	0x000029f4
