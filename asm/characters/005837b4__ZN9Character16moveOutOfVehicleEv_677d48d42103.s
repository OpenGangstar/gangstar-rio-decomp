/* _ZN9Character16moveOutOfVehicleEv
 * Character::moveOutOfVehicle()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25828
 * Address: 0x005837b4  Size: 0x248
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 25828
 * Status: analysis listing
 */

005837b4 <_ZN9Character16moveOutOfVehicleEv>:
  5837b4:	e92d43f0 	push	{r4, r5, r6, r7, r8, r9, lr}
  5837b8:	e1a04000 	mov	r4, r0
  5837bc:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5837c0:	e3a01001 	mov	r1, #1	; 0x1
  5837c4:	e5903000 	ldr	r3, [r0]
  5837c8:	e1a0e00f 	mov	lr, pc
  5837cc:	e593f1f4 	ldr	pc, [r3, #500]
  5837d0:	e5942884 	ldr	r2, [r4, #2180]
  5837d4:	e3520000 	cmp	r2, #0	; 0x0
  5837d8:	0a000005 	beq	5837f4 <_ZN9Character16moveOutOfVehicleEv+0x40>
  5837dc:	e5943708 	ldr	r3, [r4, #1800]
  5837e0:	e3530000 	cmp	r3, #0	; 0x0
  5837e4:	ba000002 	blt	5837f4 <_ZN9Character16moveOutOfVehicleEv+0x40>
  5837e8:	e59217d0 	ldr	r1, [r2, #2000]
  5837ec:	e1530001 	cmp	r3, r1
  5837f0:	ba000066 	blt	583990 <_ZN9Character16moveOutOfVehicleEv+0x1dc>
  5837f4:	e3a05000 	mov	r5, #0	; 0x0
  5837f8:	e1a00004 	mov	r0, r4
  5837fc:	e3a01001 	mov	r1, #1	; 0x1
  583800:	e5c4561f 	strb	r5, [r4, #1567]
  583804:	ebffc009 	bl	573830 <_ZN9Character15reparentToWorldEb>
  583808:	e1a01005 	mov	r1, r5
  58380c:	e5943000 	ldr	r3, [r4]
  583810:	e1a00004 	mov	r0, r4
  583814:	e1a0e00f 	mov	lr, pc
  583818:	e593f0e0 	ldr	pc, [r3, #224]
  58381c:	e1a00004 	mov	r0, r4
  583820:	ebffb0bb 	bl	56fb14 <_ZN9Character15resetCollisionsEv>
  583824:	e5943884 	ldr	r3, [r4, #2180]
  583828:	e3530000 	cmp	r3, #0	; 0x0
  58382c:	0a00000b 	beq	583860 <_ZN9Character16moveOutOfVehicleEv+0xac>
  583830:	e5942708 	ldr	r2, [r4, #1800]
  583834:	e3720001 	cmn	r2, #1	; 0x1
  583838:	0a000008 	beq	583860 <_ZN9Character16moveOutOfVehicleEv+0xac>
  58383c:	e3520000 	cmp	r2, #0	; 0x0
  583840:	ba000006 	blt	583860 <_ZN9Character16moveOutOfVehicleEv+0xac>
  583844:	e59317d0 	ldr	r1, [r3, #2000]
  583848:	e1520001 	cmp	r2, r1
  58384c:	b0822102 	addlt	r2, r2, r2, lsl #2
  583850:	b3a01000 	movlt	r1, #0	; 0x0
  583854:	b59337dc 	ldrlt	r3, [r3, #2012]
  583858:	b7831102 	strlt	r1, [r3, r2, lsl #2]
  58385c:	b5943884 	ldrlt	r3, [r4, #2180]
  583860:	e30028b8 	movw	r2, #2232	; 0x8b8
  583864:	e3e06c01 	mvn	r6, #256	; 0x100
  583868:	e3e07000 	mvn	r7, #0	; 0x0
  58386c:	e18480d2 	ldrd	r8, [r4, r2]
  583870:	e0080006 	and	r0, r8, r6
  583874:	e3a08502 	mov	r8, #8388608	; 0x800000
  583878:	e0006008 	and	r6, r0, r8
  58387c:	e0091007 	and	r1, r9, r7
  583880:	e3560502 	cmp	r6, #8388608	; 0x800000
  583884:	e3a09000 	mov	r9, #0	; 0x0
  583888:	e18400f2 	strd	r0, [r4, r2]
  58388c:	e0017009 	and	r7, r1, r9
  583890:	0a00002f 	beq	583954 <_ZN9Character16moveOutOfVehicleEv+0x1a0>
  583894:	e3530000 	cmp	r3, #0	; 0x0
  583898:	e3e02000 	mvn	r2, #0	; 0x0
  58389c:	e5842704 	str	r2, [r4, #1796]
  5838a0:	0a000001 	beq	5838ac <_ZN9Character16moveOutOfVehicleEv+0xf8>
  5838a4:	e1a00003 	mov	r0, r3
  5838a8:	eb028436 	bl	624988 <_ZN7Vehicle13closeAllDoorsEv>
  5838ac:	e1a00004 	mov	r0, r4
  5838b0:	e3a05000 	mov	r5, #0	; 0x0
  5838b4:	ebff8b86 	bl	5666d4 <_ZN9Character23resetAnimationToMonitorEv>
  5838b8:	e59fc138 	ldr	ip, [pc, #312]	; 5839f8 <_ZN9Character16moveOutOfVehicleEv+0x244>
  5838bc:	e3a0104f 	mov	r1, #79	; 0x4f
  5838c0:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  5838c4:	e3a0307d 	mov	r3, #125	; 0x7d
  5838c8:	e1a00004 	mov	r0, r4
  5838cc:	e79f600c 	ldr	r6, [pc, ip]
  5838d0:	e58d5004 	str	r5, [sp, #4]
  5838d4:	e58d6000 	str	r6, [sp]
  5838d8:	ebffce68 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  5838dc:	e1a00004 	mov	r0, r4
  5838e0:	e3a01059 	mov	r1, #89	; 0x59
  5838e4:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  5838e8:	e3a0307d 	mov	r3, #125	; 0x7d
  5838ec:	e58d6000 	str	r6, [sp]
  5838f0:	e58d5004 	str	r5, [sp, #4]
  5838f4:	ebffce61 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  5838f8:	e5940884 	ldr	r0, [r4, #2180]
  5838fc:	e1500005 	cmp	r0, r5
  583900:	0a000000 	beq	583908 <_ZN9Character16moveOutOfVehicleEv+0x154>
  583904:	eb029285 	bl	628320 <_ZN7Vehicle8mobilizeEv>
  583908:	e5943000 	ldr	r3, [r4]
  58390c:	e1a00004 	mov	r0, r4
  583910:	e3a01000 	mov	r1, #0	; 0x0
  583914:	e1a0e00f 	mov	lr, pc
  583918:	e593f13c 	ldr	pc, [r3, #316]
  58391c:	e1a00004 	mov	r0, r4
  583920:	e3a01000 	mov	r1, #0	; 0x0
  583924:	ebffea12 	bl	57e174 <_ZN9Character12aiSetVehicleEP11LevelObject>
  583928:	e1a00004 	mov	r0, r4
  58392c:	e5943000 	ldr	r3, [r4]
  583930:	e1a0e00f 	mov	lr, pc
  583934:	e593f1fc 	ldr	pc, [r3, #508]
  583938:	e1a00004 	mov	r0, r4
  58393c:	e5943000 	ldr	r3, [r4]
  583940:	e3a01001 	mov	r1, #1	; 0x1
  583944:	e1a0e00f 	mov	lr, pc
  583948:	e593f1f8 	ldr	pc, [r3, #504]
  58394c:	e28dd00c 	add	sp, sp, #12	; 0xc
  583950:	e8bd83f0 	pop	{r4, r5, r6, r7, r8, r9, pc}
  583954:	e3570000 	cmp	r7, #0	; 0x0
  583958:	1affffcd 	bne	583894 <_ZN9Character16moveOutOfVehicleEv+0xe0>
  58395c:	e3530000 	cmp	r3, #0	; 0x0
  583960:	e3e08502 	mvn	r8, #8388608	; 0x800000
  583964:	e3e09000 	mvn	r9, #0	; 0x0
  583968:	e0006008 	and	r6, r0, r8
  58396c:	e0017009 	and	r7, r1, r9
  583970:	e18460f2 	strd	r6, [r4, r2]
  583974:	0affffc6 	beq	583894 <_ZN9Character16moveOutOfVehicleEv+0xe0>
  583978:	e1a00003 	mov	r0, r3
  58397c:	e5933000 	ldr	r3, [r3]
  583980:	e1a0e00f 	mov	lr, pc
  583984:	e593f11c 	ldr	pc, [r3, #284]
  583988:	e5943884 	ldr	r3, [r4, #2180]
  58398c:	eaffffc0 	b	583894 <_ZN9Character16moveOutOfVehicleEv+0xe0>
  583990:	e59227dc 	ldr	r2, [r2, #2012]
  583994:	e0833103 	add	r3, r3, r3, lsl #2
  583998:	e3a06000 	mov	r6, #0	; 0x0
  58399c:	e1a00004 	mov	r0, r4
  5839a0:	e0823103 	add	r3, r2, r3, lsl #2
  5839a4:	e3a01001 	mov	r1, #1	; 0x1
  5839a8:	e5935008 	ldr	r5, [r3, #8]
  5839ac:	e5c4661f 	strb	r6, [r4, #1567]
  5839b0:	ebffbf9e 	bl	573830 <_ZN9Character15reparentToWorldEb>
  5839b4:	e1a00004 	mov	r0, r4
  5839b8:	e1a01006 	mov	r1, r6
  5839bc:	e5943000 	ldr	r3, [r4]
  5839c0:	e1a0e00f 	mov	lr, pc
  5839c4:	e593f0e0 	ldr	pc, [r3, #224]
  5839c8:	e5940884 	ldr	r0, [r4, #2180]
  5839cc:	e1500006 	cmp	r0, r6
  5839d0:	13750001 	cmnne	r5, #1	; 0x1
  5839d4:	0affff90 	beq	58381c <_ZN9Character16moveOutOfVehicleEv+0x68>
  5839d8:	e1a01005 	mov	r1, r5
  5839dc:	eb029ccb 	bl	62ad10 <_ZNK7Vehicle12getDoorDummyEi>
  5839e0:	e2501000 	subs	r1, r0, #0	; 0x0
  5839e4:	0affff8c 	beq	58381c <_ZN9Character16moveOutOfVehicleEv+0x68>
  5839e8:	e1a00004 	mov	r0, r4
  5839ec:	e3a02001 	mov	r2, #1	; 0x1
  5839f0:	ebffbf08 	bl	573618 <_ZN9Character8teleportEPN6glitch5scene10ISceneNodeEb>
  5839f4:	eaffff88 	b	58381c <_ZN9Character16moveOutOfVehicleEv+0x68>
  5839f8:	00903f18 	.word	0x00903f18
