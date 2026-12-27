/* _ZN9Character17startEjectVehicleEP7Vehicle
 * Character::startEjectVehicle(Vehicle*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27128
 * Address: 0x0058253c  Size: 0x4c4
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 27128
 * Status: analysis listing
 */

0058253c <_ZN9Character17startEjectVehicleEP7Vehicle>:
  58253c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  582540:	ed2d8b02 	vstmdb	sp!, {d8}
  582544:	e1a04000 	mov	r4, r0
  582548:	e5903000 	ldr	r3, [r0]
  58254c:	e24dd094 	sub	sp, sp, #148	; 0x94
  582550:	e1a05001 	mov	r5, r1
  582554:	e1a0e00f 	mov	lr, pc
  582558:	e593f13c 	ldr	pc, [r3, #316]
  58255c:	e59438a8 	ldr	r3, [r4, #2216]
  582560:	e59f6410 	ldr	r6, [pc, #1040]	; 582978 <_ZN9Character17startEjectVehicleEP7Vehicle+0x43c>
  582564:	e3530000 	cmp	r3, #0	; 0x0
  582568:	e08f6006 	add	r6, pc, r6
  58256c:	da000022 	ble	5825fc <_ZN9Character17startEjectVehicleEP7Vehicle+0xc0>
  582570:	e59f7404 	ldr	r7, [pc, #1028]	; 58297c <_ZN9Character17startEjectVehicleEP7Vehicle+0x440>
  582574:	e5950050 	ldr	r0, [r5, #80]
  582578:	e7962007 	ldr	r2, [r6, r7]
  58257c:	e1a03300 	lsl	r3, r0, #6
  582580:	e5922010 	ldr	r2, [r2, #16]
  582584:	e0433180 	sub	r3, r3, r0, lsl #3
  582588:	e0823003 	add	r3, r2, r3
  58258c:	e5933010 	ldr	r3, [r3, #16]
  582590:	e3530005 	cmp	r3, #5	; 0x5
  582594:	0a000004 	beq	5825ac <_ZN9Character17startEjectVehicleEP7Vehicle+0x70>
  582598:	e3500005 	cmp	r0, #5	; 0x5
  58259c:	0a000002 	beq	5825ac <_ZN9Character17startEjectVehicleEP7Vehicle+0x70>
  5825a0:	eb016117 	bl	5daa04 <_ZN17GameObjectManager9isJetpackEi>
  5825a4:	e3500000 	cmp	r0, #0	; 0x0
  5825a8:	0a0000e1 	beq	582934 <_ZN9Character17startEjectVehicleEP7Vehicle+0x3f8>
  5825ac:	e5943814 	ldr	r3, [r4, #2068]
  5825b0:	ed9f8aed 	flds	s16, [pc, #948]
  5825b4:	e28d1084 	add	r1, sp, #132	; 0x84
  5825b8:	e1a00003 	mov	r0, r3
  5825bc:	e5933000 	ldr	r3, [r3]
  5825c0:	e59330a8 	ldr	r3, [r3, #168]
  5825c4:	ed8d8a21 	fsts	s16, [sp, #132]
  5825c8:	ed8d8a22 	fsts	s16, [sp, #136]
  5825cc:	ed8d8a23 	fsts	s16, [sp, #140]
  5825d0:	e12fff33 	blx	r3
  5825d4:	e5943824 	ldr	r3, [r4, #2084]
  5825d8:	e28d1078 	add	r1, sp, #120	; 0x78
  5825dc:	e1a00003 	mov	r0, r3
  5825e0:	e5933000 	ldr	r3, [r3]
  5825e4:	e59330a8 	ldr	r3, [r3, #168]
  5825e8:	ed8d8a20 	fsts	s16, [sp, #128]
  5825ec:	ed8d8a1e 	fsts	s16, [sp, #120]
  5825f0:	ed8d8a1f 	fsts	s16, [sp, #124]
  5825f4:	e12fff33 	blx	r3
  5825f8:	ea000000 	b	582600 <_ZN9Character17startEjectVehicleEP7Vehicle+0xc4>
  5825fc:	e59f7378 	ldr	r7, [pc, #888]	; 58297c <_ZN9Character17startEjectVehicleEP7Vehicle+0x440>
  582600:	e5948708 	ldr	r8, [r4, #1800]
  582604:	e3580000 	cmp	r8, #0	; 0x0
  582608:	ba000002 	blt	582618 <_ZN9Character17startEjectVehicleEP7Vehicle+0xdc>
  58260c:	e59537d0 	ldr	r3, [r5, #2000]
  582610:	e1580003 	cmp	r8, r3
  582614:	ba0000a7 	blt	5828b8 <_ZN9Character17startEjectVehicleEP7Vehicle+0x37c>
  582618:	e1a01005 	mov	r1, r5
  58261c:	e1a00004 	mov	r0, r4
  582620:	eb0043d7 	bl	593584 <_ZNK9Character22hasAssignedVehicleDoorEP7Vehicle>
  582624:	e3500000 	cmp	r0, #0	; 0x0
  582628:	15941704 	ldrne	r1, [r4, #1796]
  58262c:	0a0000c4 	beq	582944 <_ZN9Character17startEjectVehicleEP7Vehicle+0x408>
  582630:	e1a00004 	mov	r0, r4
  582634:	e1a02005 	mov	r2, r5
  582638:	eb0043c2 	bl	593548 <_ZN9Character22setAssignedVehicleDoorEiP7Vehicle>
  58263c:	e5948704 	ldr	r8, [r4, #1796]
  582640:	e1a01008 	mov	r1, r8
  582644:	e58d800c 	str	r8, [sp, #12]
  582648:	e30038b8 	movw	r3, #2232	; 0x8b8
  58264c:	e3a08000 	mov	r8, #0	; 0x0
  582650:	e3a09002 	mov	r9, #2	; 0x2
  582654:	e1a00005 	mov	r0, r5
  582658:	e184a0d3 	ldrd	sl, [r4, r3]
  58265c:	e18aa008 	orr	sl, sl, r8
  582660:	e18bb009 	orr	fp, fp, r9
  582664:	e3e08000 	mvn	r8, #0	; 0x0
  582668:	e3e09005 	mvn	r9, #5	; 0x5
  58266c:	e1cda1f0 	strd	sl, [sp, #16]
  582670:	e00aa008 	and	sl, sl, r8
  582674:	e00bb009 	and	fp, fp, r9
  582678:	e184a0f3 	strd	sl, [r4, r3]
  58267c:	eb02a1a3 	bl	62ad10 <_ZNK7Vehicle12getDoorDummyEi>
  582680:	e2501000 	subs	r1, r0, #0	; 0x0
  582684:	0a000001 	beq	582690 <_ZN9Character17startEjectVehicleEP7Vehicle+0x154>
  582688:	e1a00004 	mov	r0, r4
  58268c:	ebffc436 	bl	57376c <_ZN9Character33reparentNodeAndInheritOrientationEPN6glitch5scene10ISceneNodeE>
  582690:	e1a00004 	mov	r0, r4
  582694:	e3a01001 	mov	r1, #1	; 0x1
  582698:	ebffc464 	bl	573830 <_ZN9Character15reparentToWorldEb>
  58269c:	e5952050 	ldr	r2, [r5, #80]
  5826a0:	e300311e 	movw	r3, #286	; 0x11e
  5826a4:	e1520003 	cmp	r2, r3
  5826a8:	0a000001 	beq	5826b4 <_ZN9Character17startEjectVehicleEP7Vehicle+0x178>
  5826ac:	e1a00004 	mov	r0, r4
  5826b0:	ebffb517 	bl	56fb14 <_ZN9Character15resetCollisionsEv>
  5826b4:	e5943024 	ldr	r3, [r4, #36]
  5826b8:	e3530000 	cmp	r3, #0	; 0x0
  5826bc:	0a0000c3 	beq	5829d0 <_ZN9Character17startEjectVehicleEP7Vehicle+0x494>
  5826c0:	e1a00003 	mov	r0, r3
  5826c4:	e5933000 	ldr	r3, [r3]
  5826c8:	e1a0e00f 	mov	lr, pc
  5826cc:	e593f050 	ldr	pc, [r3, #80]
  5826d0:	e28da01c 	add	sl, sp, #28	; 0x1c
  5826d4:	e3a09000 	mov	r9, #0	; 0x0
  5826d8:	e1a01000 	mov	r1, r0
  5826dc:	e1a0000a 	mov	r0, sl
  5826e0:	eb005a20 	bl	598f68 <_ZSt22__uninitialized_move_aIPN12CharacterTab10ModuleInfoES2_13GameAllocatorIS1_EET0_T_S6_S5_RT1_+0xcf4>
  5826e4:	e5cd905c 	strb	r9, [sp, #92]
  5826e8:	e28d006c 	add	r0, sp, #108	; 0x6c
  5826ec:	e5953000 	ldr	r3, [r5]
  5826f0:	e1a01005 	mov	r1, r5
  5826f4:	e1a0e00f 	mov	lr, pc
  5826f8:	e593f06c 	ldr	pc, [r3, #108]
  5826fc:	e5953050 	ldr	r3, [r5, #80]
  582700:	e7962007 	ldr	r2, [r6, r7]
  582704:	eddd7a1d 	flds	s15, [sp, #116]
  582708:	edcd7a15 	fsts	s15, [sp, #84]
  58270c:	e1a01303 	lsl	r1, r3, #6
  582710:	e5922010 	ldr	r2, [r2, #16]
  582714:	e0413183 	sub	r3, r1, r3, lsl #3
  582718:	e0823003 	add	r3, r2, r3
  58271c:	e5933010 	ldr	r3, [r3, #16]
  582720:	e3530006 	cmp	r3, #6	; 0x6
  582724:	0d9f7a91 	fldseq	s14, [pc, #580]
  582728:	05cd905c 	strbeq	r9, [sp, #92]
  58272c:	0e777a87 	faddseq	s15, s15, s14
  582730:	0dcd7a15 	fstseq	s15, [sp, #84]
  582734:	e5940024 	ldr	r0, [r4, #36]
  582738:	e3500000 	cmp	r0, #0	; 0x0
  58273c:	0a000099 	beq	5829a8 <_ZN9Character17startEjectVehicleEP7Vehicle+0x46c>
  582740:	e1a0100a 	mov	r1, sl
  582744:	eb0454ce 	bl	697a84 <_ZN6glitch5scene10ISceneNode25setAbsoluteTransformationERKNS_4core8CMatrix4IfEE>
  582748:	e3a02000 	mov	r2, #0	; 0x0
  58274c:	e1a03002 	mov	r3, r2
  582750:	e594002c 	ldr	r0, [r4, #44]
  582754:	e595102c 	ldr	r1, [r5, #44]
  582758:	ebf97a11 	bl	3e0fa4 <_ZN16PhysicAttributes13SetPhysicInfoERKS_ii>
  58275c:	e59d100c 	ldr	r1, [sp, #12]
  582760:	e1a00005 	mov	r0, r5
  582764:	eb029a39 	bl	629050 <_ZNK7Vehicle17getEjectAnimationEi>
  582768:	e1a0a000 	mov	sl, r0
  58276c:	e1a00004 	mov	r0, r4
  582770:	e1a0100a 	mov	r1, sl
  582774:	ebffd26c 	bl	57712c <_ZNK9Character16isAnimationValidEi>
  582778:	e3500000 	cmp	r0, #0	; 0x0
  58277c:	1a000057 	bne	5828e0 <_ZN9Character17startEjectVehicleEP7Vehicle+0x3a4>
  582780:	e5943000 	ldr	r3, [r4]
  582784:	e28d5060 	add	r5, sp, #96	; 0x60
  582788:	e59d200c 	ldr	r2, [sp, #12]
  58278c:	e1a00005 	mov	r0, r5
  582790:	e5941884 	ldr	r1, [r4, #2180]
  582794:	e593807c 	ldr	r8, [r3, #124]
  582798:	eb02a114 	bl	62abf0 <_ZNK7Vehicle15getDoorPositionEi>
  58279c:	e1a00004 	mov	r0, r4
  5827a0:	e1a01005 	mov	r1, r5
  5827a4:	e12fff38 	blx	r8
  5827a8:	e1a00004 	mov	r0, r4
  5827ac:	ebff8fc8 	bl	5666d4 <_ZN9Character23resetAnimationToMonitorEv>
  5827b0:	e5942708 	ldr	r2, [r4, #1800]
  5827b4:	e5943884 	ldr	r3, [r4, #2180]
  5827b8:	e3520000 	cmp	r2, #0	; 0x0
  5827bc:	ba000006 	blt	5827dc <_ZN9Character17startEjectVehicleEP7Vehicle+0x2a0>
  5827c0:	e59317d0 	ldr	r1, [r3, #2000]
  5827c4:	e1520001 	cmp	r2, r1
  5827c8:	b0822102 	addlt	r2, r2, r2, lsl #2
  5827cc:	b3a01000 	movlt	r1, #0	; 0x0
  5827d0:	b59337dc 	ldrlt	r3, [r3, #2012]
  5827d4:	b7831102 	strlt	r1, [r3, r2, lsl #2]
  5827d8:	b5943884 	ldrlt	r3, [r4, #2180]
  5827dc:	e3a02000 	mov	r2, #0	; 0x0
  5827e0:	e5c4261f 	strb	r2, [r4, #1567]
  5827e4:	e3e02000 	mvn	r2, #0	; 0x0
  5827e8:	e5842704 	str	r2, [r4, #1796]
  5827ec:	e5932050 	ldr	r2, [r3, #80]
  5827f0:	e1a00003 	mov	r0, r3
  5827f4:	e796c007 	ldr	ip, [r6, r7]
  5827f8:	e1a01302 	lsl	r1, r2, #6
  5827fc:	e59cc010 	ldr	ip, [ip, #16]
  582800:	e0411182 	sub	r1, r1, r2, lsl #3
  582804:	e08c1001 	add	r1, ip, r1
  582808:	e5911010 	ldr	r1, [r1, #16]
  58280c:	e3510005 	cmp	r1, #5	; 0x5
  582810:	0a000060 	beq	582998 <_ZN9Character17startEjectVehicleEP7Vehicle+0x45c>
  582814:	e3520005 	cmp	r2, #5	; 0x5
  582818:	0a00005e 	beq	582998 <_ZN9Character17startEjectVehicleEP7Vehicle+0x45c>
  58281c:	e1a00002 	mov	r0, r2
  582820:	eb01606b 	bl	5da9d4 <_ZN17GameObjectManager10isAirplaneEi>
  582824:	e3500000 	cmp	r0, #0	; 0x0
  582828:	15940884 	ldrne	r0, [r4, #2180]
  58282c:	1a00003b 	bne	582920 <_ZN9Character17startEjectVehicleEP7Vehicle+0x3e4>
  582830:	e5940884 	ldr	r0, [r4, #2180]
  582834:	e7962007 	ldr	r2, [r6, r7]
  582838:	e5903050 	ldr	r3, [r0, #80]
  58283c:	e5922010 	ldr	r2, [r2, #16]
  582840:	e1a01303 	lsl	r1, r3, #6
  582844:	e0413183 	sub	r3, r1, r3, lsl #3
  582848:	e0823003 	add	r3, r2, r3
  58284c:	e5933010 	ldr	r3, [r3, #16]
  582850:	e3530007 	cmp	r3, #7	; 0x7
  582854:	0a000031 	beq	582920 <_ZN9Character17startEjectVehicleEP7Vehicle+0x3e4>
  582858:	e5903050 	ldr	r3, [r0, #80]
  58285c:	e3530024 	cmp	r3, #36	; 0x24
  582860:	0a000002 	beq	582870 <_ZN9Character17startEjectVehicleEP7Vehicle+0x334>
  582864:	e1a00004 	mov	r0, r4
  582868:	ebffeb7a 	bl	57d658 <_ZN9Character8fallDownEv>
  58286c:	e5940884 	ldr	r0, [r4, #2180]
  582870:	e5943028 	ldr	r3, [r4, #40]
  582874:	e3530000 	cmp	r3, #0	; 0x0
  582878:	0a000005 	beq	582894 <_ZN9Character17startEjectVehicleEP7Vehicle+0x358>
  58287c:	e3e01000 	mvn	r1, #0	; 0x0
  582880:	ebf9235e 	bl	3cb600 <_ZN11LevelObject13showHighlightEi>
  582884:	e1a00004 	mov	r0, r4
  582888:	e3a01001 	mov	r1, #1	; 0x1
  58288c:	ebf92425 	bl	3cb928 <_ZN11LevelObject19setHighlightVisibleEb>
  582890:	e5940884 	ldr	r0, [r4, #2180]
  582894:	e3a01000 	mov	r1, #0	; 0x0
  582898:	e5c01350 	strb	r1, [r0, #848]
  58289c:	e1a00004 	mov	r0, r4
  5828a0:	e5943000 	ldr	r3, [r4]
  5828a4:	e1a0e00f 	mov	lr, pc
  5828a8:	e593f13c 	ldr	pc, [r3, #316]
  5828ac:	e28dd094 	add	sp, sp, #148	; 0x94
  5828b0:	ecbd8b02 	vldmia	sp!, {d8}
  5828b4:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5828b8:	e59537dc 	ldr	r3, [r5, #2012]
  5828bc:	e0882108 	add	r2, r8, r8, lsl #2
  5828c0:	e0833102 	add	r3, r3, r2, lsl #2
  5828c4:	e5d33010 	ldrb	r3, [r3, #16]
  5828c8:	e3530000 	cmp	r3, #0	; 0x0
  5828cc:	13a03001 	movne	r3, #1	; 0x1
  5828d0:	158d300c 	strne	r3, [sp, #12]
  5828d4:	11a01003 	movne	r1, r3
  5828d8:	1affff5a 	bne	582648 <_ZN9Character17startEjectVehicleEP7Vehicle+0x10c>
  5828dc:	eaffff4d 	b	582618 <_ZN9Character17startEjectVehicleEP7Vehicle+0xdc>
  5828e0:	e1a00005 	mov	r0, r5
  5828e4:	eb029a78 	bl	6292cc <_ZNK7Vehicle9isOnWaterEv>
  5828e8:	e2505000 	subs	r5, r0, #0	; 0x0
  5828ec:	1affffa3 	bne	582780 <_ZN9Character17startEjectVehicleEP7Vehicle+0x244>
  5828f0:	e1a0200a 	mov	r2, sl
  5828f4:	e1a00004 	mov	r0, r4
  5828f8:	e3a010b5 	mov	r1, #181	; 0xb5
  5828fc:	e3a035fe 	mov	r3, #1065353216	; 0x3f800000
  582900:	eddf7a1b 	flds	s15, [pc, #108]
  582904:	edcd7a00 	fsts	s15, [sp]
  582908:	ebffd247 	bl	57722c <_ZN9Character15setAnimationSetEiiff>
  58290c:	e1a00004 	mov	r0, r4
  582910:	e1a02005 	mov	r2, r5
  582914:	e3a010b5 	mov	r1, #181	; 0xb5
  582918:	ebff8f68 	bl	5666c0 <_ZN9Character21setAnimationToMonitorEib>
  58291c:	eaffffa3 	b	5827b0 <_ZN9Character17startEjectVehicleEP7Vehicle+0x274>
  582920:	eb029a12 	bl	629170 <_ZNK7Vehicle10isAirborneEv>
  582924:	e3500000 	cmp	r0, #0	; 0x0
  582928:	05940884 	ldreq	r0, [r4, #2180]
  58292c:	0affffc9 	beq	582858 <_ZN9Character17startEjectVehicleEP7Vehicle+0x31c>
  582930:	eaffffcd 	b	58286c <_ZN9Character17startEjectVehicleEP7Vehicle+0x330>
  582934:	e5953050 	ldr	r3, [r5, #80]
  582938:	e3530f66 	cmp	r3, #408	; 0x198
  58293c:	1affff2f 	bne	582600 <_ZN9Character17startEjectVehicleEP7Vehicle+0xc4>
  582940:	eaffff19 	b	5825ac <_ZN9Character17startEjectVehicleEP7Vehicle+0x70>
  582944:	e3580000 	cmp	r8, #0	; 0x0
  582948:	ba00002a 	blt	5829f8 <_ZN9Character17startEjectVehicleEP7Vehicle+0x4bc>
  58294c:	e59537d0 	ldr	r3, [r5, #2000]
  582950:	e1580003 	cmp	r8, r3
  582954:	aa000027 	bge	5829f8 <_ZN9Character17startEjectVehicleEP7Vehicle+0x4bc>
  582958:	e0888108 	add	r8, r8, r8, lsl #2
  58295c:	e59537dc 	ldr	r3, [r5, #2012]
  582960:	e0838108 	add	r8, r3, r8, lsl #2
  582964:	e5981008 	ldr	r1, [r8, #8]
  582968:	eaffff30 	b	582630 <_ZN9Character17startEjectVehicleEP7Vehicle+0xf4>
  58296c:	00000000 	.word	0x00000000
  582970:	42480000 	.word	0x42480000
  582974:	42fa0000 	.word	0x42fa0000
  582978:	00902f3c 	.word	0x00902f3c
  58297c:	00003600 	.word	0x00003600
  582980:	007a73dc 	.word	0x007a73dc
  582984:	007ccfc4 	.word	0x007ccfc4
  582988:	007a7410 	.word	0x007a7410
  58298c:	007a73b4 	.word	0x007a73b4
  582990:	007ccf9c 	.word	0x007ccf9c
  582994:	007a73e8 	.word	0x007a73e8
  582998:	e5933050 	ldr	r3, [r3, #80]
  58299c:	e3530005 	cmp	r3, #5	; 0x5
  5829a0:	1affffb2 	bne	582870 <_ZN9Character17startEjectVehicleEP7Vehicle+0x334>
  5829a4:	eaffff9c 	b	58281c <_ZN9Character17startEjectVehicleEP7Vehicle+0x2e0>
  5829a8:	e51f0030 	ldr	r0, [pc, #-48]	; 582980 <_ZN9Character17startEjectVehicleEP7Vehicle+0x444>
  5829ac:	e3a010a6 	mov	r1, #166	; 0xa6
  5829b0:	e51f2034 	ldr	r2, [pc, #-52]	; 582984 <_ZN9Character17startEjectVehicleEP7Vehicle+0x448>
  5829b4:	e51f3034 	ldr	r3, [pc, #-52]	; 582988 <_ZN9Character17startEjectVehicleEP7Vehicle+0x44c>
  5829b8:	e08f0000 	add	r0, pc, r0
  5829bc:	e08f2002 	add	r2, pc, r2
  5829c0:	e08f3003 	add	r3, pc, r3
  5829c4:	ebf7ba6d 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5829c8:	e5940024 	ldr	r0, [r4, #36]
  5829cc:	eaffff5b 	b	582740 <_ZN9Character17startEjectVehicleEP7Vehicle+0x204>
  5829d0:	e51f004c 	ldr	r0, [pc, #-76]	; 58298c <_ZN9Character17startEjectVehicleEP7Vehicle+0x450>
  5829d4:	e3a010a6 	mov	r1, #166	; 0xa6
  5829d8:	e51f2050 	ldr	r2, [pc, #-80]	; 582990 <_ZN9Character17startEjectVehicleEP7Vehicle+0x454>
  5829dc:	e51f3050 	ldr	r3, [pc, #-80]	; 582994 <_ZN9Character17startEjectVehicleEP7Vehicle+0x458>
  5829e0:	e08f0000 	add	r0, pc, r0
  5829e4:	e08f2002 	add	r2, pc, r2
  5829e8:	e08f3003 	add	r3, pc, r3
  5829ec:	ebf7ba63 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5829f0:	e5943024 	ldr	r3, [r4, #36]
  5829f4:	eaffff31 	b	5826c0 <_ZN9Character17startEjectVehicleEP7Vehicle+0x184>
  5829f8:	e3e01000 	mvn	r1, #0	; 0x0
  5829fc:	eaffff0b 	b	582630 <_ZN9Character17startEjectVehicleEP7Vehicle+0xf4>
