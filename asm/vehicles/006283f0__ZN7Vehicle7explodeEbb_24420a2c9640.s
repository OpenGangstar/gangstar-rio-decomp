/* _ZN7Vehicle7explodeEbb
 * Vehicle::explode(bool, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8949
 * Address: 0x006283f0  Size: 0x3f4
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 8949
 * Status: analysis listing
 */

006283f0 <_ZN7Vehicle7explodeEbb>:
  6283f0:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  6283f4:	e1a07001 	mov	r7, r1
  6283f8:	e5d01790 	ldrb	r1, [r0, #1936]
  6283fc:	e24dd09c 	sub	sp, sp, #156	; 0x9c
  628400:	e59f53b8 	ldr	r5, [pc, #952]	; 6287c0 <_ZN7Vehicle7explodeEbb+0x3d0>
  628404:	e1a04000 	mov	r4, r0
  628408:	e3510000 	cmp	r1, #0	; 0x0
  62840c:	e1a06002 	mov	r6, r2
  628410:	e08f5005 	add	r5, pc, r5
  628414:	1a00008b 	bne	628648 <_ZN7Vehicle7explodeEbb+0x258>
  628418:	e59f83a4 	ldr	r8, [pc, #932]	; 6287c4 <_ZN7Vehicle7explodeEbb+0x3d4>
  62841c:	e7953008 	ldr	r3, [r5, r8]
  628420:	e5930000 	ldr	r0, [r3]
  628424:	e5903b8c 	ldr	r3, [r0, #2956]
  628428:	e1540003 	cmp	r4, r3
  62842c:	0a0000d2 	beq	62877c <_ZN7Vehicle7explodeEbb+0x38c>
  628430:	e59437d0 	ldr	r3, [r4, #2000]
  628434:	e3530000 	cmp	r3, #0	; 0x0
  628438:	da000007 	ble	62845c <_ZN7Vehicle7explodeEbb+0x6c>
  62843c:	e59437dc 	ldr	r3, [r4, #2012]
  628440:	e5930000 	ldr	r0, [r3]
  628444:	e3500000 	cmp	r0, #0	; 0x0
  628448:	0a000003 	beq	62845c <_ZN7Vehicle7explodeEbb+0x6c>
  62844c:	e7953008 	ldr	r3, [r5, r8]
  628450:	e5933000 	ldr	r3, [r3]
  628454:	e1500003 	cmp	r0, r3
  628458:	0a00007c 	beq	628650 <_ZN7Vehicle7explodeEbb+0x260>
  62845c:	e1a00004 	mov	r0, r4
  628460:	ebffdde2 	bl	61fbf0 <_ZNK7Vehicle13isPlayerInCarEv>
  628464:	e3500000 	cmp	r0, #0	; 0x0
  628468:	1a000090 	bne	6286b0 <_ZN7Vehicle7explodeEbb+0x2c0>
  62846c:	e59436b4 	ldr	r3, [r4, #1716]
  628470:	e3a08001 	mov	r8, #1	; 0x1
  628474:	e5c48790 	strb	r8, [r4, #1936]
  628478:	e3530000 	cmp	r3, #0	; 0x0
  62847c:	0a0000c0 	beq	628784 <_ZN7Vehicle7explodeEbb+0x394>
  628480:	e5943154 	ldr	r3, [r4, #340]
  628484:	e3530000 	cmp	r3, #0	; 0x0
  628488:	0a000005 	beq	6284a4 <_ZN7Vehicle7explodeEbb+0xb4>
  62848c:	e1a00004 	mov	r0, r4
  628490:	e1a01008 	mov	r1, r8
  628494:	ebfff34b 	bl	6251c8 <_ZN7Vehicle14enableSkinningEb>
  628498:	e1a00004 	mov	r0, r4
  62849c:	e1a01008 	mov	r1, r8
  6284a0:	ebffefd8 	bl	624408 <_ZN7Vehicle14toggleInteriorEb>
  6284a4:	e1a00004 	mov	r0, r4
  6284a8:	e3a01000 	mov	r1, #0	; 0x0
  6284ac:	ebf689f1 	bl	3cac78 <_ZN11LevelObject6setLodEh>
  6284b0:	e5943024 	ldr	r3, [r4, #36]
  6284b4:	e3530000 	cmp	r3, #0	; 0x0
  6284b8:	0a0000a5 	beq	628754 <_ZN7Vehicle7explodeEbb+0x364>
  6284bc:	e1a00003 	mov	r0, r3
  6284c0:	e2841e6b 	add	r1, r4, #1712	; 0x6b0
  6284c4:	e5933000 	ldr	r3, [r3]
  6284c8:	e1a0e00f 	mov	lr, pc
  6284cc:	e593f080 	ldr	pc, [r3, #128]
  6284d0:	e59436b4 	ldr	r3, [r4, #1716]
  6284d4:	e3a01000 	mov	r1, #0	; 0x0
  6284d8:	e1a00003 	mov	r0, r3
  6284dc:	e5933000 	ldr	r3, [r3]
  6284e0:	e1a0e00f 	mov	lr, pc
  6284e4:	e593f014 	ldr	pc, [r3, #20]
  6284e8:	e59436b4 	ldr	r3, [r4, #1716]
  6284ec:	e3a01000 	mov	r1, #0	; 0x0
  6284f0:	e1a00003 	mov	r0, r3
  6284f4:	e5933000 	ldr	r3, [r3]
  6284f8:	e1a0e00f 	mov	lr, pc
  6284fc:	e593f044 	ldr	pc, [r3, #68]
  628500:	e59436b4 	ldr	r3, [r4, #1716]
  628504:	e3560000 	cmp	r6, #0	; 0x0
  628508:	e1a00003 	mov	r0, r3
  62850c:	e5933000 	ldr	r3, [r3]
  628510:	15901010 	ldrne	r1, [r0, #16]
  628514:	05901014 	ldreq	r1, [r0, #20]
  628518:	e1a0e00f 	mov	lr, pc
  62851c:	e593f010 	ldr	pc, [r3, #16]
  628520:	e59f22a0 	ldr	r2, [pc, #672]	; 6287c8 <_ZN7Vehicle7explodeEbb+0x3d8>
  628524:	e59436b4 	ldr	r3, [r4, #1716]
  628528:	e7952002 	ldr	r2, [r5, r2]
  62852c:	e583400c 	str	r4, [r3, #12]
  628530:	e5832008 	str	r2, [r3, #8]
  628534:	e59405cc 	ldr	r0, [r4, #1484]
  628538:	e3500000 	cmp	r0, #0	; 0x0
  62853c:	0a000004 	beq	628554 <_ZN7Vehicle7explodeEbb+0x164>
  628540:	e3a015fe 	mov	r1, #1065353216	; 0x3f800000
  628544:	ebf9136c 	bl	46d2fc <_ZN16CCarMorphingMesh14addFrontWeightEf>
  628548:	e59405cc 	ldr	r0, [r4, #1484]
  62854c:	e3a015fe 	mov	r1, #1065353216	; 0x3f800000
  628550:	ebf91375 	bl	46d32c <_ZN16CCarMorphingMesh13addBackWeightEf>
  628554:	e5d4256c 	ldrb	r2, [r4, #1388]
  628558:	e3520000 	cmp	r2, #0	; 0x0
  62855c:	1a000021 	bne	6285e8 <_ZN7Vehicle7explodeEbb+0x1f8>
  628560:	e59435dc 	ldr	r3, [r4, #1500]
  628564:	ee073a10 	fmsr	s14, r3
  628568:	e59435d8 	ldr	r3, [r4, #1496]
  62856c:	eeb87ac7 	fsitos	s14, s14
  628570:	ee073a90 	fmsr	s15, r3
  628574:	eef87ae7 	fsitos	s15, s15
  628578:	ee877a27 	fdivs	s14, s14, s15
  62857c:	eef67a00 	fconsts	s15, #96
  628580:	eeb47ae7 	fcmpes	s14, s15
  628584:	eef1fa10 	fmstat
  628588:	5a000016 	bpl	6285e8 <_ZN7Vehicle7explodeEbb+0x1f8>
  62858c:	e5943568 	ldr	r3, [r4, #1384]
  628590:	e58d2094 	str	r2, [sp, #148]
  628594:	e3530000 	cmp	r3, #0	; 0x0
  628598:	0a00007e 	beq	628798 <_ZN7Vehicle7explodeEbb+0x3a8>
  62859c:	e28d8090 	add	r8, sp, #144	; 0x90
  6285a0:	e1a01003 	mov	r1, r3
  6285a4:	e5933000 	ldr	r3, [r3]
  6285a8:	e1a00008 	mov	r0, r8
  6285ac:	e28d5094 	add	r5, sp, #148	; 0x94
  6285b0:	e1a0e00f 	mov	lr, pc
  6285b4:	e593f08c 	ldr	pc, [r3, #140]
  6285b8:	e1a01008 	mov	r1, r8
  6285bc:	e1a00005 	mov	r0, r5
  6285c0:	ebf73175 	bl	3f4b9c <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEEaSERKS4_>
  6285c4:	e1a00008 	mov	r0, r8
  6285c8:	ebf73115 	bl	3f4a24 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  6285cc:	e1a00005 	mov	r0, r5
  6285d0:	e5941564 	ldr	r1, [r4, #1380]
  6285d4:	ebf60283 	bl	3a8fe8 <_ZN9GS3DStuff21ChangeMaterialTextureERN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEPNS3_8ITextureE>
  6285d8:	e3a03001 	mov	r3, #1	; 0x1
  6285dc:	e1a00005 	mov	r0, r5
  6285e0:	e5c4356c 	strb	r3, [r4, #1388]
  6285e4:	ebf7310e 	bl	3f4a24 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  6285e8:	e3570000 	cmp	r7, #0	; 0x0
  6285ec:	e3a03000 	mov	r3, #0	; 0x0
  6285f0:	e58435dc 	str	r3, [r4, #1500]
  6285f4:	1a000033 	bne	6286c8 <_ZN7Vehicle7explodeEbb+0x2d8>
  6285f8:	e3560000 	cmp	r6, #0	; 0x0
  6285fc:	1a00001a 	bne	62866c <_ZN7Vehicle7explodeEbb+0x27c>
  628600:	e28d505c 	add	r5, sp, #92	; 0x5c
  628604:	e1a01004 	mov	r1, r4
  628608:	e1a00005 	mov	r0, r5
  62860c:	e5943000 	ldr	r3, [r4]
  628610:	e1a0e00f 	mov	lr, pc
  628614:	e593f06c 	ldr	pc, [r3, #108]
  628618:	e3003000 	movw	r3, #0	; 0x0
  62861c:	e1a00004 	mov	r0, r4
  628620:	e1a02005 	mov	r2, r5
  628624:	e1a01004 	mov	r1, r4
  628628:	e344342f 	movt	r3, #17455	; 0x442f
  62862c:	e3a0ce32 	mov	ip, #800	; 0x320
  628630:	e58dc000 	str	ip, [sp]
  628634:	e3e0c000 	mvn	ip, #0	; 0x0
  628638:	e58dc004 	str	ip, [sp, #4]
  62863c:	ebf869d2 	bl	442d8c <_ZN9Explosion20applyExplosionDamageEP11LevelObjectS1_N6glitch4core8vector3dIfEEfii>
  628640:	e1a00004 	mov	r0, r4
  628644:	eb000066 	bl	6287e4 <_ZN7Vehicle7destroyEv>
  628648:	e28dd09c 	add	sp, sp, #156	; 0x9c
  62864c:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  628650:	e3a01001 	mov	r1, #1	; 0x1
  628654:	ebfd2c75 	bl	573830 <_ZN9Character15reparentToWorldEb>
  628658:	e1a00004 	mov	r0, r4
  62865c:	ebffdd63 	bl	61fbf0 <_ZNK7Vehicle13isPlayerInCarEv>
  628660:	e3500000 	cmp	r0, #0	; 0x0
  628664:	0affff80 	beq	62846c <_ZN7Vehicle7explodeEbb+0x7c>
  628668:	ea000010 	b	6286b0 <_ZN7Vehicle7explodeEbb+0x2c0>
  62866c:	e5946574 	ldr	r6, [r4, #1396]
  628670:	e28d5074 	add	r5, sp, #116	; 0x74
  628674:	e1a00005 	mov	r0, r5
  628678:	e1a01004 	mov	r1, r4
  62867c:	e5943000 	ldr	r3, [r4]
  628680:	e1a0e00f 	mov	lr, pc
  628684:	e593f06c 	ldr	pc, [r3, #108]
  628688:	e1a00006 	mov	r0, r6
  62868c:	e1a01005 	mov	r1, r5
  628690:	e28d2068 	add	r2, sp, #104	; 0x68
  628694:	e3a03001 	mov	r3, #1	; 0x1
  628698:	eddf7a46 	flds	s15, [pc, #280]
  62869c:	edcd7a1c 	fsts	s15, [sp, #112]
  6286a0:	edcd7a1a 	fsts	s15, [sp, #104]
  6286a4:	edcd7a1b 	fsts	s15, [sp, #108]
  6286a8:	ebf869e9 	bl	442e54 <_ZN9Explosion13drawExplosionEiRKN6glitch4core8vector3dIfEES3_b>
  6286ac:	eaffffd3 	b	628600 <_ZN7Vehicle7explodeEbb+0x210>
  6286b0:	e7953008 	ldr	r3, [r5, r8]
  6286b4:	e5931000 	ldr	r1, [r3]
  6286b8:	e59f310c 	ldr	r3, [pc, #268]	; 6287cc <_ZN7Vehicle7explodeEbb+0x3dc>
  6286bc:	e7950003 	ldr	r0, [r5, r3]
  6286c0:	ebf8d87d 	bl	45e8bc <_ZN18AchievementManager11recordDeathER9Character>
  6286c4:	eaffff68 	b	62846c <_ZN7Vehicle7explodeEbb+0x7c>
  6286c8:	ebf5a154 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  6286cc:	ebfcb88e 	bl	55690c <_ZNK13ScriptManager13isInCinematicEv>
  6286d0:	e2507000 	subs	r7, r0, #0	; 0x0
  6286d4:	0a000009 	beq	628700 <_ZN7Vehicle7explodeEbb+0x310>
  6286d8:	ebf5a194 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  6286dc:	e59f20ec 	ldr	r2, [pc, #236]	; 6287d0 <_ZN7Vehicle7explodeEbb+0x3e0>
  6286e0:	e28d5030 	add	r5, sp, #48	; 0x30
  6286e4:	e08f2002 	add	r2, pc, r2
  6286e8:	e1a01000 	mov	r1, r0
  6286ec:	e1a00005 	mov	r0, r5
  6286f0:	eb001aab 	bl	62f1a4 <_ZN10VehicleTabD0Ev+0xdd4>
  6286f4:	e1a00005 	mov	r0, r5
  6286f8:	eb0bc03e 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  6286fc:	eaffffbd 	b	6285f8 <_ZN7Vehicle7explodeEbb+0x208>
  628700:	ebf5a18a 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  628704:	e28d8080 	add	r8, sp, #128	; 0x80
  628708:	e1a01004 	mov	r1, r4
  62870c:	e5943000 	ldr	r3, [r4]
  628710:	e28d5008 	add	r5, sp, #8	; 0x8
  628714:	e1a0a000 	mov	sl, r0
  628718:	e1a00008 	mov	r0, r8
  62871c:	e1a0e00f 	mov	lr, pc
  628720:	e593f06c 	ldr	pc, [r3, #108]
  628724:	e59f20a8 	ldr	r2, [pc, #168]	; 6287d4 <_ZN7Vehicle7explodeEbb+0x3e4>
  628728:	e1a00005 	mov	r0, r5
  62872c:	e1a0100a 	mov	r1, sl
  628730:	e08f2002 	add	r2, pc, r2
  628734:	e1a03008 	mov	r3, r8
  628738:	eddf7a1f 	flds	s15, [pc, #124]
  62873c:	e58d7000 	str	r7, [sp]
  628740:	edcd7a01 	fsts	s15, [sp, #4]
  628744:	eb001ac4 	bl	62f25c <_ZN10VehicleTabD0Ev+0xe8c>
  628748:	e1a00005 	mov	r0, r5
  62874c:	eb0bc029 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  628750:	eaffffa8 	b	6285f8 <_ZN7Vehicle7explodeEbb+0x208>
  628754:	e59f007c 	ldr	r0, [pc, #124]	; 6287d8 <_ZN7Vehicle7explodeEbb+0x3e8>
  628758:	e3a010a6 	mov	r1, #166	; 0xa6
  62875c:	e59f2078 	ldr	r2, [pc, #120]	; 6287dc <_ZN7Vehicle7explodeEbb+0x3ec>
  628760:	e59f3078 	ldr	r3, [pc, #120]	; 6287e0 <_ZN7Vehicle7explodeEbb+0x3f0>
  628764:	e08f0000 	add	r0, pc, r0
  628768:	e08f2002 	add	r2, pc, r2
  62876c:	e08f3003 	add	r3, pc, r3
  628770:	ebf52302 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  628774:	e5943024 	ldr	r3, [r4, #36]
  628778:	eaffff4f 	b	6284bc <_ZN7Vehicle7explodeEbb+0xcc>
  62877c:	ebfa254d 	bl	4b1cb8 <_ZN6Player18setLastUsedVehicleEP7Vehicle>
  628780:	eaffff2a 	b	628430 <_ZN7Vehicle7explodeEbb+0x40>
  628784:	e5943000 	ldr	r3, [r4]
  628788:	e1a00004 	mov	r0, r4
  62878c:	e1a0e00f 	mov	lr, pc
  628790:	e593f194 	ldr	pc, [r3, #404]
  628794:	eaffff66 	b	628534 <_ZN7Vehicle7explodeEbb+0x144>
  628798:	e594c0dc 	ldr	ip, [r4, #220]
  62879c:	e28d808c 	add	r8, sp, #140	; 0x8c
  6287a0:	e1a02003 	mov	r2, r3
  6287a4:	e1a00008 	mov	r0, r8
  6287a8:	e1a0100c 	mov	r1, ip
  6287ac:	e28d5094 	add	r5, sp, #148	; 0x94
  6287b0:	e59c3000 	ldr	r3, [ip]
  6287b4:	eaffff7d 	b	6285b0 <_ZN7Vehicle7explodeEbb+0x1c0>
  6287b8:	42480000 	.word	0x42480000
  6287bc:	00000000 	.word	0x00000000
  6287c0:	0085d094 	.word	0x0085d094
  6287c4:	00003748 	.word	0x00003748
  6287c8:	0000236c 	.word	0x0000236c
  6287cc:	00001670 	.word	0x00001670
  6287d0:	0072ba20 	.word	0x0072ba20
  6287d4:	0072b9d4 	.word	0x0072b9d4
  6287d8:	00701630 	.word	0x00701630
  6287dc:	0072d568 	.word	0x0072d568
  6287e0:	00701664 	.word	0x00701664
