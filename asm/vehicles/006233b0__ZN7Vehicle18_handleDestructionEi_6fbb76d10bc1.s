/* _ZN7Vehicle18_handleDestructionEi
 * Vehicle::_handleDestruction(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20481
 * Address: 0x006233b0  Size: 0x630
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 20481
 * Status: analysis listing
 */

006233b0 <_ZN7Vehicle18_handleDestructionEi>:
  6233b0:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  6233b4:	ed2d8b02 	vstmdb	sp!, {d8}
  6233b8:	e59022dc 	ldr	r2, [r0, #732]
  6233bc:	e24dd078 	sub	sp, sp, #120	; 0x78
  6233c0:	e1a04000 	mov	r4, r0
  6233c4:	e3520000 	cmp	r2, #0	; 0x0
  6233c8:	e1a05001 	mov	r5, r1
  6233cc:	ba000090 	blt	623614 <_ZN7Vehicle18_handleDestructionEi+0x264>
  6233d0:	e3a07000 	mov	r7, #0	; 0x0
  6233d4:	e28d9060 	add	r9, sp, #96	; 0x60
  6233d8:	e1a06007 	mov	r6, r7
  6233dc:	e28d8054 	add	r8, sp, #84	; 0x54
  6233e0:	e594302c 	ldr	r3, [r4, #44]
  6233e4:	e3a01006 	mov	r1, #6	; 0x6
  6233e8:	e3530000 	cmp	r3, #0	; 0x0
  6233ec:	0a000005 	beq	623408 <_ZN7Vehicle18_handleDestructionEi+0x58>
  6233f0:	e5930094 	ldr	r0, [r3, #148]
  6233f4:	e0800007 	add	r0, r0, r7
  6233f8:	ebf6b226 	bl	3cfc98 <_ZN10PhysicInfo19IsCurrentMaterialIDEi>
  6233fc:	e3500000 	cmp	r0, #0	; 0x0
  623400:	1a00006c 	bne	6235b8 <_ZN7Vehicle18_handleDestructionEi+0x208>
  623404:	e59422dc 	ldr	r2, [r4, #732]
  623408:	e2866001 	add	r6, r6, #1	; 0x1
  62340c:	e2877f9a 	add	r7, r7, #616	; 0x268
  623410:	e1560002 	cmp	r6, r2
  623414:	dafffff1 	ble	6233e0 <_ZN7Vehicle18_handleDestructionEi+0x30>
  623418:	e59431ec 	ldr	r3, [r4, #492]
  62341c:	e3530000 	cmp	r3, #0	; 0x0
  623420:	0a00007e 	beq	623620 <_ZN7Vehicle18_handleDestructionEi+0x270>
  623424:	e5943000 	ldr	r3, [r4]
  623428:	e1a00004 	mov	r0, r4
  62342c:	e1a0e00f 	mov	lr, pc
  623430:	e593f098 	ldr	pc, [r3, #152]
  623434:	e3500000 	cmp	r0, #0	; 0x0
  623438:	0a000078 	beq	623620 <_ZN7Vehicle18_handleDestructionEi+0x270>
  62343c:	e5d431e8 	ldrb	r3, [r4, #488]
  623440:	e3530000 	cmp	r3, #0	; 0x0
  623444:	1a0000d9 	bne	6237b0 <_ZN7Vehicle18_handleDestructionEi+0x400>
  623448:	e5d4356d 	ldrb	r3, [r4, #1389]
  62344c:	e3530000 	cmp	r3, #0	; 0x0
  623450:	1a000002 	bne	623460 <_ZN7Vehicle18_handleDestructionEi+0xb0>
  623454:	e5d43790 	ldrb	r3, [r4, #1936]
  623458:	e3530000 	cmp	r3, #0	; 0x0
  62345c:	0a00012b 	beq	623910 <_ZN7Vehicle18_handleDestructionEi+0x560>
  623460:	e59435ec 	ldr	r3, [r4, #1516]
  623464:	e0835005 	add	r5, r3, r5
  623468:	e301376f 	movw	r3, #5999	; 0x176f
  62346c:	e1550003 	cmp	r5, r3
  623470:	e58455ec 	str	r5, [r4, #1516]
  623474:	ca000118 	bgt	6238dc <_ZN7Vehicle18_handleDestructionEi+0x52c>
  623478:	e3a01001 	mov	r1, #1	; 0x1
  62347c:	e1a00004 	mov	r0, r4
  623480:	ebffe5b2 	bl	61cb50 <_ZN7Vehicle11getFireNodeEb>
  623484:	e3a01001 	mov	r1, #1	; 0x1
  623488:	e5840128 	str	r0, [r4, #296]
  62348c:	e5903000 	ldr	r3, [r0]
  623490:	e1a0e00f 	mov	lr, pc
  623494:	e593f054 	ldr	pc, [r3, #84]
  623498:	e594312c 	ldr	r3, [r4, #300]
  62349c:	e3530000 	cmp	r3, #0	; 0x0
  6234a0:	0a00000f 	beq	6234e4 <_ZN7Vehicle18_handleDestructionEi+0x134>
  6234a4:	edd37a05 	flds	s15, [r3, #20]
  6234a8:	ed937a04 	flds	s14, [r3, #16]
  6234ac:	ee377a27 	fadds	s14, s14, s15
  6234b0:	e1a00003 	mov	r0, r3
  6234b4:	e5933000 	ldr	r3, [r3]
  6234b8:	eef67a00 	fconsts	s15, #96
  6234bc:	ee676a27 	fmuls	s13, s14, s15
  6234c0:	ee161a90 	fmrs	r1, s13
  6234c4:	e1a0e00f 	mov	lr, pc
  6234c8:	e593f010 	ldr	pc, [r3, #16]
  6234cc:	e594312c 	ldr	r3, [r4, #300]
  6234d0:	e3a015fe 	mov	r1, #1065353216	; 0x3f800000
  6234d4:	e1a00003 	mov	r0, r3
  6234d8:	e5933000 	ldr	r3, [r3]
  6234dc:	e1a0e00f 	mov	lr, pc
  6234e0:	e593f04c 	ldr	pc, [r3, #76]
  6234e4:	e3a01001 	mov	r1, #1	; 0x1
  6234e8:	e1a00004 	mov	r0, r4
  6234ec:	ebffe547 	bl	61ca10 <_ZN7Vehicle12getSmokeNodeEb>
  6234f0:	e3a01001 	mov	r1, #1	; 0x1
  6234f4:	e1a03000 	mov	r3, r0
  6234f8:	e5840120 	str	r0, [r4, #288]
  6234fc:	e5933000 	ldr	r3, [r3]
  623500:	e1a0e00f 	mov	lr, pc
  623504:	e593f054 	ldr	pc, [r3, #84]
  623508:	e5943124 	ldr	r3, [r4, #292]
  62350c:	e3530000 	cmp	r3, #0	; 0x0
  623510:	1a000061 	bne	62369c <_ZN7Vehicle18_handleDestructionEi+0x2ec>
  623514:	e5d4256c 	ldrb	r2, [r4, #1388]
  623518:	e3520000 	cmp	r2, #0	; 0x0
  62351c:	1a000022 	bne	6235ac <_ZN7Vehicle18_handleDestructionEi+0x1fc>
  623520:	e59435dc 	ldr	r3, [r4, #1500]
  623524:	ee073a10 	fmsr	s14, r3
  623528:	e59435d8 	ldr	r3, [r4, #1496]
  62352c:	eeb87ac7 	fsitos	s14, s14
  623530:	ee073a90 	fmsr	s15, r3
  623534:	eef87ae7 	fsitos	s15, s15
  623538:	ee876a27 	fdivs	s12, s14, s15
  62353c:	ed9f7be1 	vldr	d7, [pc, #900]	; 6238c8 <_ZN7Vehicle18_handleDestructionEi+0x518>
  623540:	eeb76ac6 	fcvtds	d6, s12
  623544:	eeb46bc7 	fcmped	d6, d7
  623548:	eef1fa10 	fmstat
  62354c:	5a000016 	bpl	6235ac <_ZN7Vehicle18_handleDestructionEi+0x1fc>
  623550:	e5943568 	ldr	r3, [r4, #1384]
  623554:	e58d2074 	str	r2, [sp, #116]
  623558:	e3530000 	cmp	r3, #0	; 0x0
  62355c:	0a00010f 	beq	6239a0 <_ZN7Vehicle18_handleDestructionEi+0x5f0>
  623560:	e28d6070 	add	r6, sp, #112	; 0x70
  623564:	e1a01003 	mov	r1, r3
  623568:	e5933000 	ldr	r3, [r3]
  62356c:	e1a00006 	mov	r0, r6
  623570:	e28d5074 	add	r5, sp, #116	; 0x74
  623574:	e1a0e00f 	mov	lr, pc
  623578:	e593f08c 	ldr	pc, [r3, #140]
  62357c:	e1a01006 	mov	r1, r6
  623580:	e1a00005 	mov	r0, r5
  623584:	ebf74584 	bl	3f4b9c <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEEaSERKS4_>
  623588:	e1a00006 	mov	r0, r6
  62358c:	ebf74524 	bl	3f4a24 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  623590:	e1a00005 	mov	r0, r5
  623594:	e5941564 	ldr	r1, [r4, #1380]
  623598:	ebf61692 	bl	3a8fe8 <_ZN9GS3DStuff21ChangeMaterialTextureERN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEPNS3_8ITextureE>
  62359c:	e3a03001 	mov	r3, #1	; 0x1
  6235a0:	e1a00005 	mov	r0, r5
  6235a4:	e5c4356c 	strb	r3, [r4, #1388]
  6235a8:	ebf7451d 	bl	3f4a24 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  6235ac:	e28dd078 	add	sp, sp, #120	; 0x78
  6235b0:	ecbd8b02 	vldmia	sp!, {d8}
  6235b4:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  6235b8:	e1a00009 	mov	r0, r9
  6235bc:	e1a01004 	mov	r1, r4
  6235c0:	e5943000 	ldr	r3, [r4]
  6235c4:	e1a0e00f 	mov	lr, pc
  6235c8:	e593f06c 	ldr	pc, [r3, #108]
  6235cc:	e594a02c 	ldr	sl, [r4, #44]
  6235d0:	e5943000 	ldr	r3, [r4]
  6235d4:	e1a00008 	mov	r0, r8
  6235d8:	e1a01004 	mov	r1, r4
  6235dc:	ed9d8a1a 	flds	s16, [sp, #104]
  6235e0:	e1a0e00f 	mov	lr, pc
  6235e4:	e593f06c 	ldr	pc, [r3, #108]
  6235e8:	e1a0000a 	mov	r0, sl
  6235ec:	e1a01008 	mov	r1, r8
  6235f0:	ebf6cfb7 	bl	3d74d4 <_ZN16PhysicAttributes14GetWaterHeightERKN6glitch4core8vector3dIfEE>
  6235f4:	ee060a90 	fmsr	s13, r0
  6235f8:	eeb48a66 	fcmps	s16, s13
  6235fc:	eef1fa10 	fmstat
  623600:	5affff7f 	bpl	623404 <_ZN7Vehicle18_handleDestructionEi+0x54>
  623604:	e5940050 	ldr	r0, [r4, #80]
  623608:	ebfedcf1 	bl	5da9d4 <_ZN17GameObjectManager10isAirplaneEi>
  62360c:	e3500000 	cmp	r0, #0	; 0x0
  623610:	0a000073 	beq	6237e4 <_ZN7Vehicle18_handleDestructionEi+0x434>
  623614:	e59431ec 	ldr	r3, [r4, #492]
  623618:	e3530000 	cmp	r3, #0	; 0x0
  62361c:	1affff80 	bne	623424 <_ZN7Vehicle18_handleDestructionEi+0x74>
  623620:	e5943120 	ldr	r3, [r4, #288]
  623624:	e3530000 	cmp	r3, #0	; 0x0
  623628:	0a00002c 	beq	6236e0 <_ZN7Vehicle18_handleDestructionEi+0x330>
  62362c:	e59425dc 	ldr	r2, [r4, #1500]
  623630:	ee072a10 	fmsr	s14, r2
  623634:	e59425d8 	ldr	r2, [r4, #1496]
  623638:	eeb87ac7 	fsitos	s14, s14
  62363c:	ee072a90 	fmsr	s15, r2
  623640:	ed9f6ba0 	vldr	d6, [pc, #640]	; 6238c8 <_ZN7Vehicle18_handleDestructionEi+0x518>
  623644:	eef87ae7 	fsitos	s15, s15
  623648:	eec77a27 	fdivs	s15, s14, s15
  62364c:	eeb75ae7 	fcvtds	d5, s15
  623650:	eeb45bc6 	fcmped	d5, d6
  623654:	eef1fa10 	fmstat
  623658:	5a000020 	bpl	6236e0 <_ZN7Vehicle18_handleDestructionEi+0x330>
  62365c:	eef57ac0 	fcmpezs	s15
  623660:	eef1fa10 	fmstat
  623664:	da00001d 	ble	6236e0 <_ZN7Vehicle18_handleDestructionEi+0x330>
  623668:	e5d42793 	ldrb	r2, [r4, #1939]
  62366c:	e3a01001 	mov	r1, #1	; 0x1
  623670:	e1a00003 	mov	r0, r3
  623674:	e5c41793 	strb	r1, [r4, #1939]
  623678:	e3520000 	cmp	r2, #0	; 0x0
  62367c:	03a02001 	moveq	r2, #1	; 0x1
  623680:	05c42794 	strbeq	r2, [r4, #1940]
  623684:	e5933000 	ldr	r3, [r3]
  623688:	e1a0e00f 	mov	lr, pc
  62368c:	e593f054 	ldr	pc, [r3, #84]
  623690:	e5943124 	ldr	r3, [r4, #292]
  623694:	e3530000 	cmp	r3, #0	; 0x0
  623698:	0affff9d 	beq	623514 <_ZN7Vehicle18_handleDestructionEi+0x164>
  62369c:	edd37a05 	flds	s15, [r3, #20]
  6236a0:	ed937a04 	flds	s14, [r3, #16]
  6236a4:	ee377a27 	fadds	s14, s14, s15
  6236a8:	e1a00003 	mov	r0, r3
  6236ac:	e5933000 	ldr	r3, [r3]
  6236b0:	eef67a00 	fconsts	s15, #96
  6236b4:	ee676a27 	fmuls	s13, s14, s15
  6236b8:	ee161a90 	fmrs	r1, s13
  6236bc:	e1a0e00f 	mov	lr, pc
  6236c0:	e593f010 	ldr	pc, [r3, #16]
  6236c4:	e5943124 	ldr	r3, [r4, #292]
  6236c8:	e3a015fe 	mov	r1, #1065353216	; 0x3f800000
  6236cc:	e1a00003 	mov	r0, r3
  6236d0:	e5933000 	ldr	r3, [r3]
  6236d4:	e1a0e00f 	mov	lr, pc
  6236d8:	e593f04c 	ldr	pc, [r3, #76]
  6236dc:	eaffff8c 	b	623514 <_ZN7Vehicle18_handleDestructionEi+0x164>
  6236e0:	e5d43793 	ldrb	r3, [r4, #1939]
  6236e4:	e1a00004 	mov	r0, r4
  6236e8:	e3a01001 	mov	r1, #1	; 0x1
  6236ec:	e3530000 	cmp	r3, #0	; 0x0
  6236f0:	13a03001 	movne	r3, #1	; 0x1
  6236f4:	15c43794 	strbne	r3, [r4, #1940]
  6236f8:	e3a03000 	mov	r3, #0	; 0x0
  6236fc:	e5c43793 	strb	r3, [r4, #1939]
  623700:	ebffe4c2 	bl	61ca10 <_ZN7Vehicle12getSmokeNodeEb>
  623704:	e5943124 	ldr	r3, [r4, #292]
  623708:	e3530000 	cmp	r3, #0	; 0x0
  62370c:	e5840120 	str	r0, [r4, #288]
  623710:	0a00000a 	beq	623740 <_ZN7Vehicle18_handleDestructionEi+0x390>
  623714:	e1a00003 	mov	r0, r3
  623718:	e5933000 	ldr	r3, [r3]
  62371c:	e5901010 	ldr	r1, [r0, #16]
  623720:	e1a0e00f 	mov	lr, pc
  623724:	e593f010 	ldr	pc, [r3, #16]
  623728:	e5943124 	ldr	r3, [r4, #292]
  62372c:	e3a01000 	mov	r1, #0	; 0x0
  623730:	e1a00003 	mov	r0, r3
  623734:	e5933000 	ldr	r3, [r3]
  623738:	e1a0e00f 	mov	lr, pc
  62373c:	e593f04c 	ldr	pc, [r3, #76]
  623740:	e1a00004 	mov	r0, r4
  623744:	e3a01001 	mov	r1, #1	; 0x1
  623748:	ebffe500 	bl	61cb50 <_ZN7Vehicle11getFireNodeEb>
  62374c:	e594312c 	ldr	r3, [r4, #300]
  623750:	e3530000 	cmp	r3, #0	; 0x0
  623754:	e5840128 	str	r0, [r4, #296]
  623758:	0a00000a 	beq	623788 <_ZN7Vehicle18_handleDestructionEi+0x3d8>
  62375c:	e1a00003 	mov	r0, r3
  623760:	e5933000 	ldr	r3, [r3]
  623764:	e5901010 	ldr	r1, [r0, #16]
  623768:	e1a0e00f 	mov	lr, pc
  62376c:	e593f010 	ldr	pc, [r3, #16]
  623770:	e594312c 	ldr	r3, [r4, #300]
  623774:	e3a01000 	mov	r1, #0	; 0x0
  623778:	e1a00003 	mov	r0, r3
  62377c:	e5933000 	ldr	r3, [r3]
  623780:	e1a0e00f 	mov	lr, pc
  623784:	e593f04c 	ldr	pc, [r3, #76]
  623788:	e5d431e8 	ldrb	r3, [r4, #488]
  62378c:	e3530000 	cmp	r3, #0	; 0x0
  623790:	0affff5f 	beq	623514 <_ZN7Vehicle18_handleDestructionEi+0x164>
  623794:	ebf5b565 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  623798:	e2841d07 	add	r1, r4, #448	; 0x1c0
  62379c:	e3a02000 	mov	r2, #0	; 0x0
  6237a0:	ebfc7747 	bl	5414c4 <_ZN12SoundManager4stopERN3vox13EmitterHandleEf>
  6237a4:	e3a03000 	mov	r3, #0	; 0x0
  6237a8:	e5c431e8 	strb	r3, [r4, #488]
  6237ac:	eaffff58 	b	623514 <_ZN7Vehicle18_handleDestructionEi+0x164>
  6237b0:	ebf5b55e 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  6237b4:	e28d603c 	add	r6, sp, #60	; 0x3c
  6237b8:	e1a01004 	mov	r1, r4
  6237bc:	e5943000 	ldr	r3, [r4]
  6237c0:	e1a07000 	mov	r7, r0
  6237c4:	e1a00006 	mov	r0, r6
  6237c8:	e1a0e00f 	mov	lr, pc
  6237cc:	e593f06c 	ldr	pc, [r3, #108]
  6237d0:	e1a00007 	mov	r0, r7
  6237d4:	e1a02006 	mov	r2, r6
  6237d8:	e2841d07 	add	r1, r4, #448	; 0x1c0
  6237dc:	ebfc7c07 	bl	542800 <_ZN12SoundManager12setSourcePosERN3vox13EmitterHandleERKN6glitch4core8vector3dIfEE>
  6237e0:	eaffff1e 	b	623460 <_ZN7Vehicle18_handleDestructionEi+0xb0>
  6237e4:	e59f30e4 	ldr	r3, [pc, #228]	; 6238d0 <_ZN7Vehicle18_handleDestructionEi+0x520>
  6237e8:	e79f5003 	ldr	r5, [pc, r3]
  6237ec:	e5953000 	ldr	r3, [r5]
  6237f0:	e1a00003 	mov	r0, r3
  6237f4:	e5933000 	ldr	r3, [r3]
  6237f8:	e1a0e00f 	mov	lr, pc
  6237fc:	e593f140 	ldr	pc, [r3, #320]
  623800:	e1540000 	cmp	r4, r0
  623804:	0affff68 	beq	6235ac <_ZN7Vehicle18_handleDestructionEi+0x1fc>
  623808:	e59430dc 	ldr	r3, [r4, #220]
  62380c:	e1a00003 	mov	r0, r3
  623810:	e5933000 	ldr	r3, [r3]
  623814:	e1a0e00f 	mov	lr, pc
  623818:	e593f044 	ldr	pc, [r3, #68]
  62381c:	e5943000 	ldr	r3, [r4]
  623820:	e1a01004 	mov	r1, r4
  623824:	ed908a05 	flds	s16, [r0, #20]
  623828:	e28d0030 	add	r0, sp, #48	; 0x30
  62382c:	e1a0e00f 	mov	lr, pc
  623830:	e593f06c 	ldr	pc, [r3, #108]
  623834:	edd47a51 	flds	s15, [r4, #324]
  623838:	eef57a40 	fcmpzs	s15
  62383c:	eddd7a0e 	flds	s15, [sp, #56]
  623840:	eef1fa10 	fmstat
  623844:	1affff58 	bne	6235ac <_ZN7Vehicle18_handleDestructionEi+0x1fc>
  623848:	ed947a52 	flds	s14, [r4, #328]
  62384c:	eeb57a40 	fcmpzs	s14
  623850:	eef1fa10 	fmstat
  623854:	1affff54 	bne	6235ac <_ZN7Vehicle18_handleDestructionEi+0x1fc>
  623858:	ed947a53 	flds	s14, [r4, #332]
  62385c:	eeb57a40 	fcmpzs	s14
  623860:	eef1fa10 	fmstat
  623864:	1affff50 	bne	6235ac <_ZN7Vehicle18_handleDestructionEi+0x1fc>
  623868:	ee777a88 	fadds	s15, s15, s16
  62386c:	eef57ac0 	fcmpezs	s15
  623870:	eef1fa10 	fmstat
  623874:	5affff4c 	bpl	6235ac <_ZN7Vehicle18_handleDestructionEi+0x1fc>
  623878:	e5950000 	ldr	r0, [r5]
  62387c:	e5903b8c 	ldr	r3, [r0, #2956]
  623880:	e1540003 	cmp	r4, r3
  623884:	0a00004d 	beq	6239c0 <_ZN7Vehicle18_handleDestructionEi+0x610>
  623888:	e3a05001 	mov	r5, #1	; 0x1
  62388c:	e1a00004 	mov	r0, r4
  623890:	e3a03000 	mov	r3, #0	; 0x0
  623894:	e5c45791 	strb	r5, [r4, #1937]
  623898:	e58435dc 	str	r3, [r4, #1500]
  62389c:	e5943000 	ldr	r3, [r4]
  6238a0:	e1a0e00f 	mov	lr, pc
  6238a4:	e593f11c 	ldr	pc, [r3, #284]
  6238a8:	e5943000 	ldr	r3, [r4]
  6238ac:	e1a00004 	mov	r0, r4
  6238b0:	e1a0e00f 	mov	lr, pc
  6238b4:	e593f0c4 	ldr	pc, [r3, #196]
  6238b8:	e1a00004 	mov	r0, r4
  6238bc:	eb000d22 	bl	626d4c <_ZN7Vehicle9stopSirenEv>
  6238c0:	e5c4556d 	strb	r5, [r4, #1389]
  6238c4:	eaffff38 	b	6235ac <_ZN7Vehicle18_handleDestructionEi+0x1fc>
  6238c8:	33333333 	.word	0x33333333
  6238cc:	3fd33333 	.word	0x3fd33333
  6238d0:	00865404 	.word	0x00865404
  6238d4:	0071fe8c 	.word	0x0071fe8c
  6238d8:	00000000 	.word	0x00000000
  6238dc:	e3a05000 	mov	r5, #0	; 0x0
  6238e0:	e58455ec 	str	r5, [r4, #1516]
  6238e4:	ebfa057d 	bl	4a4ee0 <_ZN4Lock11getInstanceEv>
  6238e8:	e5903004 	ldr	r3, [r0, #4]
  6238ec:	e1540003 	cmp	r4, r3
  6238f0:	0a000035 	beq	6239cc <_ZN7Vehicle18_handleDestructionEi+0x61c>
  6238f4:	e3a01001 	mov	r1, #1	; 0x1
  6238f8:	e5943000 	ldr	r3, [r4]
  6238fc:	e1a00004 	mov	r0, r4
  623900:	e1a02001 	mov	r2, r1
  623904:	e1a0e00f 	mov	lr, pc
  623908:	e593f190 	ldr	pc, [r3, #400]
  62390c:	eafffed9 	b	623478 <_ZN7Vehicle18_handleDestructionEi+0xc8>
  623910:	e59435ec 	ldr	r3, [r4, #1516]
  623914:	e3530000 	cmp	r3, #0	; 0x0
  623918:	1afffed1 	bne	623464 <_ZN7Vehicle18_handleDestructionEi+0xb4>
  62391c:	ebf5b503 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  623920:	e28d8048 	add	r8, sp, #72	; 0x48
  623924:	e1a01004 	mov	r1, r4
  623928:	e5943000 	ldr	r3, [r4]
  62392c:	e28d6008 	add	r6, sp, #8	; 0x8
  623930:	e1a07000 	mov	r7, r0
  623934:	e1a00008 	mov	r0, r8
  623938:	e1a0e00f 	mov	lr, pc
  62393c:	e593f06c 	ldr	pc, [r3, #108]
  623940:	e51f2074 	ldr	r2, [pc, #-116]	; 6238d4 <_ZN7Vehicle18_handleDestructionEi+0x524>
  623944:	e1a03008 	mov	r3, r8
  623948:	e1a01007 	mov	r1, r7
  62394c:	e08f2002 	add	r2, pc, r2
  623950:	e2847d07 	add	r7, r4, #448	; 0x1c0
  623954:	e1a00006 	mov	r0, r6
  623958:	ed5f7a22 	flds	s15, [pc, #-136]
  62395c:	e3a08001 	mov	r8, #1	; 0x1
  623960:	edcd7a01 	fsts	s15, [sp, #4]
  623964:	e58d8000 	str	r8, [sp]
  623968:	eb002e3b 	bl	62f25c <_ZN10VehicleTabD0Ev+0xe8c>
  62396c:	e1a01006 	mov	r1, r6
  623970:	e1a00007 	mov	r0, r7
  623974:	eb0bd402 	bl	918984 <_ZN3vox13EmitterHandleaSERKS0_>
  623978:	e1a00006 	mov	r0, r6
  62397c:	eb0bd39d 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  623980:	ebf5b4ea 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  623984:	e1a01007 	mov	r1, r7
  623988:	ebfc7a94 	bl	5423e0 <_ZN12SoundManager14isSoundPlayingERN3vox13EmitterHandleE>
  62398c:	e3500000 	cmp	r0, #0	; 0x0
  623990:	15c481e8 	strbne	r8, [r4, #488]
  623994:	159435ec 	ldrne	r3, [r4, #1516]
  623998:	1afffeb1 	bne	623464 <_ZN7Vehicle18_handleDestructionEi+0xb4>
  62399c:	eafffeaf 	b	623460 <_ZN7Vehicle18_handleDestructionEi+0xb0>
  6239a0:	e594c0dc 	ldr	ip, [r4, #220]
  6239a4:	e28d606c 	add	r6, sp, #108	; 0x6c
  6239a8:	e1a02003 	mov	r2, r3
  6239ac:	e1a00006 	mov	r0, r6
  6239b0:	e1a0100c 	mov	r1, ip
  6239b4:	e28d5074 	add	r5, sp, #116	; 0x74
  6239b8:	e59c3000 	ldr	r3, [ip]
  6239bc:	eafffeec 	b	623574 <_ZN7Vehicle18_handleDestructionEi+0x1c4>
  6239c0:	e3a01000 	mov	r1, #0	; 0x0
  6239c4:	ebfa38bb 	bl	4b1cb8 <_ZN6Player18setLastUsedVehicleEP7Vehicle>
  6239c8:	eaffffae 	b	623888 <_ZN7Vehicle18_handleDestructionEi+0x4d8>
  6239cc:	ebfa0543 	bl	4a4ee0 <_ZN4Lock11getInstanceEv>
  6239d0:	e1a01005 	mov	r1, r5
  6239d4:	e3a02001 	mov	r2, #1	; 0x1
  6239d8:	ebfa0932 	bl	4a5ea8 <_ZN4Lock9setTargetEP11LevelObjectb>
  6239dc:	eaffffc4 	b	6238f4 <_ZN7Vehicle18_handleDestructionEi+0x544>
