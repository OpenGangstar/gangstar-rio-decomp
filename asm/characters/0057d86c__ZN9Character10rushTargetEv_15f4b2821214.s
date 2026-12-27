/* _ZN9Character10rushTargetEv
 * Character::rushTarget()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2987
 * Address: 0x0057d86c  Size: 0x310
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 2987
 * Status: analysis listing
 */

0057d86c <_ZN9Character10rushTargetEv>:
  57d86c:	e92d43f0 	push	{r4, r5, r6, r7, r8, r9, lr}
  57d870:	ed2d8b02 	vstmdb	sp!, {d8}
  57d874:	e1a04000 	mov	r4, r0
  57d878:	e24dd0ec 	sub	sp, sp, #236	; 0xec
  57d87c:	e5943960 	ldr	r3, [r4, #2400]
  57d880:	e28d50d8 	add	r5, sp, #216	; 0xd8
  57d884:	e1a00005 	mov	r0, r5
  57d888:	e1a01003 	mov	r1, r3
  57d88c:	e5933000 	ldr	r3, [r3]
  57d890:	e1a0e00f 	mov	lr, pc
  57d894:	e593f06c 	ldr	pc, [r3, #108]
  57d898:	e1a00004 	mov	r0, r4
  57d89c:	e1a01005 	mov	r1, r5
  57d8a0:	ebffcbb7 	bl	570784 <_ZN9Character18setTurnTowardPointERKN6glitch4core8vector3dIfEE>
  57d8a4:	e28d00cc 	add	r0, sp, #204	; 0xcc
  57d8a8:	e1a01004 	mov	r1, r4
  57d8ac:	e5943000 	ldr	r3, [r4]
  57d8b0:	e1a0e00f 	mov	lr, pc
  57d8b4:	e593f06c 	ldr	pc, [r3, #108]
  57d8b8:	e5943960 	ldr	r3, [r4, #2400]
  57d8bc:	e28d00c0 	add	r0, sp, #192	; 0xc0
  57d8c0:	e1a01003 	mov	r1, r3
  57d8c4:	e5933000 	ldr	r3, [r3]
  57d8c8:	e1a0e00f 	mov	lr, pc
  57d8cc:	e593f06c 	ldr	pc, [r3, #108]
  57d8d0:	ed9d7a34 	flds	s14, [sp, #208]
  57d8d4:	eddd7a31 	flds	s15, [sp, #196]
  57d8d8:	ee777a67 	fsubs	s15, s14, s15
  57d8dc:	ed9d7a33 	flds	s14, [sp, #204]
  57d8e0:	e1a00004 	mov	r0, r4
  57d8e4:	e5943000 	ldr	r3, [r4]
  57d8e8:	ee678aa7 	fmuls	s17, s15, s15
  57d8ec:	eddd7a30 	flds	s15, [sp, #192]
  57d8f0:	ee777a67 	fsubs	s15, s14, s15
  57d8f4:	ed9d7a35 	flds	s14, [sp, #212]
  57d8f8:	ee478aa7 	fmacs	s17, s15, s15
  57d8fc:	eddd7a32 	flds	s15, [sp, #200]
  57d900:	ee777a67 	fsubs	s15, s14, s15
  57d904:	ee478aa7 	fmacs	s17, s15, s15
  57d908:	e1a0e00f 	mov	lr, pc
  57d90c:	e593f164 	ldr	pc, [r3, #356]
  57d910:	eef18ae8 	fsqrts	s17, s17
  57d914:	e3500000 	cmp	r0, #0	; 0x0
  57d918:	0a00001d 	beq	57d994 <_ZN9Character10rushTargetEv+0x128>
  57d91c:	e5943000 	ldr	r3, [r4]
  57d920:	e1a00004 	mov	r0, r4
  57d924:	e1a0e00f 	mov	lr, pc
  57d928:	e593f164 	ldr	pc, [r3, #356]
  57d92c:	ebfb316e 	bl	449eec <_ZNK6Weapon20getMeleeSnapDistanceEv>
  57d930:	ee070a90 	fmsr	s15, r0
  57d934:	eeb88ae7 	fsitos	s16, s15
  57d938:	eeb48a68 	fcmps	s16, s17
  57d93c:	eef1fa10 	fmstat
  57d940:	4a000018 	bmi	57d9a8 <_ZN9Character10rushTargetEv+0x13c>
  57d944:	ca000017 	bgt	57d9a8 <_ZN9Character10rushTargetEv+0x13c>
  57d948:	e5941960 	ldr	r1, [r4, #2400]
  57d94c:	e3a06002 	mov	r6, #2	; 0x2
  57d950:	e3a07000 	mov	r7, #0	; 0x0
  57d954:	e591304c 	ldr	r3, [r1, #76]
  57d958:	e1c381d8 	ldrd	r8, [r3, #24]
  57d95c:	e0082006 	and	r2, r8, r6
  57d960:	e0093007 	and	r3, r9, r7
  57d964:	e1920003 	orrs	r0, r2, r3
  57d968:	0a000006 	beq	57d988 <_ZN9Character10rushTargetEv+0x11c>
  57d96c:	e5d13625 	ldrb	r3, [r1, #1573]
  57d970:	e3530000 	cmp	r3, #0	; 0x0
  57d974:	0a000003 	beq	57d988 <_ZN9Character10rushTargetEv+0x11c>
  57d978:	e3a03000 	mov	r3, #0	; 0x0
  57d97c:	e5c13625 	strb	r3, [r1, #1573]
  57d980:	e5940960 	ldr	r0, [r4, #2400]
  57d984:	ebffc511 	bl	56edd0 <_ZN9Character9resetMassEv>
  57d988:	e28dd0ec 	add	sp, sp, #236	; 0xec
  57d98c:	ecbd8b02 	vldmia	sp!, {d8}
  57d990:	e8bd83f0 	pop	{r4, r5, r6, r7, r8, r9, pc}
  57d994:	ed9f8a75 	flds	s16, [pc, #468]
  57d998:	eeb48a68 	fcmps	s16, s17
  57d99c:	eef1fa10 	fmstat
  57d9a0:	6affffe8 	bvs	57d948 <_ZN9Character10rushTargetEv+0xdc>
  57d9a4:	0affffe7 	beq	57d948 <_ZN9Character10rushTargetEv+0xdc>
  57d9a8:	e28d00a8 	add	r0, sp, #168	; 0xa8
  57d9ac:	e1a01004 	mov	r1, r4
  57d9b0:	e5943000 	ldr	r3, [r4]
  57d9b4:	e3a05000 	mov	r5, #0	; 0x0
  57d9b8:	e1a0e00f 	mov	lr, pc
  57d9bc:	e593f06c 	ldr	pc, [r3, #108]
  57d9c0:	e5943960 	ldr	r3, [r4, #2400]
  57d9c4:	e28d009c 	add	r0, sp, #156	; 0x9c
  57d9c8:	e1a01003 	mov	r1, r3
  57d9cc:	e5933000 	ldr	r3, [r3]
  57d9d0:	e1a0e00f 	mov	lr, pc
  57d9d4:	e593f06c 	ldr	pc, [r3, #108]
  57d9d8:	ed9d7a2a 	flds	s14, [sp, #168]
  57d9dc:	eddd7a27 	flds	s15, [sp, #156]
  57d9e0:	ee777a67 	fsubs	s15, s14, s15
  57d9e4:	eddd6a2b 	flds	s13, [sp, #172]
  57d9e8:	ed9d7a28 	flds	s14, [sp, #160]
  57d9ec:	e28d0090 	add	r0, sp, #144	; 0x90
  57d9f0:	ee367ac7 	fsubs	s14, s13, s14
  57d9f4:	edcd7a24 	fsts	s15, [sp, #144]
  57d9f8:	eddd6a2c 	flds	s13, [sp, #176]
  57d9fc:	eddd7a29 	flds	s15, [sp, #164]
  57da00:	ee767ae7 	fsubs	s15, s13, s15
  57da04:	ed8d7a25 	fsts	s14, [sp, #148]
  57da08:	edcd7a26 	fsts	s15, [sp, #152]
  57da0c:	ebf9db71 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  57da10:	e5943960 	ldr	r3, [r4, #2400]
  57da14:	e1a01003 	mov	r1, r3
  57da18:	edd07a00 	flds	s15, [r0]
  57da1c:	edcd7a2d 	fsts	s15, [sp, #180]
  57da20:	edd07a01 	flds	s15, [r0, #4]
  57da24:	edcd7a2e 	fsts	s15, [sp, #184]
  57da28:	edd07a02 	flds	s15, [r0, #8]
  57da2c:	e28d0084 	add	r0, sp, #132	; 0x84
  57da30:	edcd7a2f 	fsts	s15, [sp, #188]
  57da34:	e58d50e4 	str	r5, [sp, #228]
  57da38:	e5933000 	ldr	r3, [r3]
  57da3c:	e1a0e00f 	mov	lr, pc
  57da40:	e593f06c 	ldr	pc, [r3, #108]
  57da44:	ed9d7a2d 	flds	s14, [sp, #180]
  57da48:	ee287a07 	fmuls	s14, s16, s14
  57da4c:	eddd6a2e 	flds	s13, [sp, #184]
  57da50:	eddf7a47 	flds	s15, [pc, #284]
  57da54:	ed9d6a23 	flds	s12, [sp, #140]
  57da58:	e1a03005 	mov	r3, r5
  57da5c:	e1a00004 	mov	r0, r4
  57da60:	e28d1078 	add	r1, sp, #120	; 0x78
  57da64:	e28d206c 	add	r2, sp, #108	; 0x6c
  57da68:	e3a0c001 	mov	ip, #1	; 0x1
  57da6c:	e28de0e4 	add	lr, sp, #228	; 0xe4
  57da70:	e58d5000 	str	r5, [sp]
  57da74:	e58dc008 	str	ip, [sp, #8]
  57da78:	e58de014 	str	lr, [sp, #20]
  57da7c:	e58dc004 	str	ip, [sp, #4]
  57da80:	e58d500c 	str	r5, [sp, #12]
  57da84:	e58d5010 	str	r5, [sp, #16]
  57da88:	e58d5018 	str	r5, [sp, #24]
  57da8c:	ee686a26 	fmuls	s13, s16, s13
  57da90:	ed8d7a1b 	fsts	s14, [sp, #108]
  57da94:	ed9d7a2f 	flds	s14, [sp, #188]
  57da98:	ee287a07 	fmuls	s14, s16, s14
  57da9c:	edcd6a1c 	fsts	s13, [sp, #112]
  57daa0:	eddd6a22 	flds	s13, [sp, #136]
  57daa4:	ee766aa7 	fadds	s13, s13, s15
  57daa8:	ed8d7a1d 	fsts	s14, [sp, #116]
  57daac:	ed9f7a31 	flds	s14, [pc, #196]
  57dab0:	edcd6a1f 	fsts	s13, [sp, #124]
  57dab4:	ee367a07 	fadds	s14, s12, s14
  57dab8:	eddd6a21 	flds	s13, [sp, #132]
  57dabc:	ee767aa7 	fadds	s15, s13, s15
  57dac0:	ed8d7a20 	fsts	s14, [sp, #128]
  57dac4:	edcd7a1e 	fsts	s15, [sp, #120]
  57dac8:	ebf93bc1 	bl	3cc9d4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi>
  57dacc:	e1500005 	cmp	r0, r5
  57dad0:	1a00001d 	bne	57db4c <_ZN9Character10rushTargetEv+0x2e0>
  57dad4:	e59d30e4 	ldr	r3, [sp, #228]
  57dad8:	e3530000 	cmp	r3, #0	; 0x0
  57dadc:	0a000003 	beq	57daf0 <_ZN9Character10rushTargetEv+0x284>
  57dae0:	e5933020 	ldr	r3, [r3, #32]
  57dae4:	e5933000 	ldr	r3, [r3]
  57dae8:	e3530000 	cmp	r3, #0	; 0x0
  57daec:	0affff95 	beq	57d948 <_ZN9Character10rushTargetEv+0xdc>
  57daf0:	e5943960 	ldr	r3, [r4, #2400]
  57daf4:	e28d703c 	add	r7, sp, #60	; 0x3c
  57daf8:	e5942000 	ldr	r2, [r4]
  57dafc:	e1a00007 	mov	r0, r7
  57db00:	e1a01003 	mov	r1, r3
  57db04:	e28d6030 	add	r6, sp, #48	; 0x30
  57db08:	e5933000 	ldr	r3, [r3]
  57db0c:	e28d5024 	add	r5, sp, #36	; 0x24
  57db10:	e592807c 	ldr	r8, [r2, #124]
  57db14:	e1a0e00f 	mov	lr, pc
  57db18:	e593f06c 	ldr	pc, [r3, #108]
  57db1c:	ee182a10 	fmrs	r2, s16
  57db20:	e1a00006 	mov	r0, r6
  57db24:	e28d10b4 	add	r1, sp, #180	; 0xb4
  57db28:	ebf9db43 	bl	3f483c <_ZNK6glitch4core8vector3dIfEmlEf>
  57db2c:	e1a01007 	mov	r1, r7
  57db30:	e1a00005 	mov	r0, r5
  57db34:	e1a02006 	mov	r2, r6
  57db38:	ebf9db16 	bl	3f4798 <_ZNK6glitch4core8vector3dIfEplERKS2_>
  57db3c:	e1a00004 	mov	r0, r4
  57db40:	e1a01005 	mov	r1, r5
  57db44:	e12fff38 	blx	r8
  57db48:	eaffff7e 	b	57d948 <_ZN9Character10rushTargetEv+0xdc>
  57db4c:	e5943960 	ldr	r3, [r4, #2400]
  57db50:	e28d7060 	add	r7, sp, #96	; 0x60
  57db54:	e5942000 	ldr	r2, [r4]
  57db58:	e1a00007 	mov	r0, r7
  57db5c:	e1a01003 	mov	r1, r3
  57db60:	e28d6054 	add	r6, sp, #84	; 0x54
  57db64:	e5933000 	ldr	r3, [r3]
  57db68:	e28d5048 	add	r5, sp, #72	; 0x48
  57db6c:	eaffffe7 	b	57db10 <_ZN9Character10rushTargetEv+0x2a4>
  57db70:	42fa0000 	.word	0x42fa0000
  57db74:	00000000 	.word	0x00000000
  57db78:	42480000 	.word	0x42480000
