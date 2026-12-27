/* _ZN9Character17calculateRotationEff
 * Character::calculateRotation(float, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6453
 * Address: 0x0057a6e0  Size: 0x470
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 6453
 * Status: analysis listing
 */

0057a6e0 <_ZN9Character17calculateRotationEff>:
  57a6e0:	e59f33e4 	ldr	r3, [pc, #996]	; 57aacc <_ZN9Character17calculateRotationEff+0x3ec>
  57a6e4:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  57a6e8:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  57a6ec:	e79f3003 	ldr	r3, [pc, r3]
  57a6f0:	ee092a90 	fmsr	s19, r2
  57a6f4:	e24dd084 	sub	sp, sp, #132	; 0x84
  57a6f8:	e1a04000 	mov	r4, r0
  57a6fc:	e5d33000 	ldrb	r3, [r3]
  57a700:	e1a05001 	mov	r5, r1
  57a704:	e3530000 	cmp	r3, #0	; 0x0
  57a708:	1a000070 	bne	57a8d0 <_ZN9Character17calculateRotationEff+0x1f0>
  57a70c:	eeff7a00 	fconsts	s15, #240
  57a710:	ed9f9af1 	flds	s18, [pc, #964]
  57a714:	e28d0050 	add	r0, sp, #80	; 0x50
  57a718:	ed8d9a17 	fsts	s18, [sp, #92]
  57a71c:	ed8d9a19 	fsts	s18, [sp, #100]
  57a720:	e5913000 	ldr	r3, [r1]
  57a724:	edcd7a18 	fsts	s15, [sp, #96]
  57a728:	e1a0e00f 	mov	lr, pc
  57a72c:	e593f06c 	ldr	pc, [r3, #108]
  57a730:	ebfe1b9b 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  57a734:	ebfe1e67 	bl	5020d8 <_ZNK13CameraManager11getPositionEv>
  57a738:	eddd8a15 	flds	s17, [sp, #84]
  57a73c:	ed9d8a14 	flds	s16, [sp, #80]
  57a740:	edd07a01 	flds	s15, [r0, #4]
  57a744:	ee788ae7 	fsubs	s17, s17, s15
  57a748:	ed907a00 	flds	s14, [r0]
  57a74c:	ee687aa8 	fmuls	s15, s17, s17
  57a750:	ee388a47 	fsubs	s16, s16, s14
  57a754:	ee487a08 	fmacs	s15, s16, s16
  57a758:	ee777a89 	fadds	s15, s15, s18
  57a75c:	eef47a49 	fcmps	s15, s18
  57a760:	eef1fa10 	fmstat
  57a764:	1a00004e 	bne	57a8a4 <_ZN9Character17calculateRotationEff+0x1c4>
  57a768:	e5d539b2 	ldrb	r3, [r5, #2482]
  57a76c:	e28d0014 	add	r0, sp, #20	; 0x14
  57a770:	e28d5004 	add	r5, sp, #4	; 0x4
  57a774:	e3530000 	cmp	r3, #0	; 0x0
  57a778:	0ddf7ad0 	fldseq	s15, [pc, #832]
  57a77c:	0e799aa7 	faddseq	s19, s19, s15
  57a780:	ee191a90 	fmrs	r1, s19
  57a784:	eb0079b9 	bl	598e70 <_ZSt22__uninitialized_move_aIPN12CharacterTab10ModuleInfoES2_13GameAllocatorIS1_EET0_T_S6_S5_RT1_+0xbfc>
  57a788:	eef77a00 	fconsts	s15, #112
  57a78c:	ed9d4a07 	flds	s8, [sp, #28]
  57a790:	eddd3a05 	flds	s7, [sp, #20]
  57a794:	eddd4a06 	flds	s9, [sp, #24]
  57a798:	ed9f7acf 	flds	s14, [pc, #828]
  57a79c:	ed8d7a03 	fsts	s14, [sp, #12]
  57a7a0:	ed8d7a01 	fsts	s14, [sp, #4]
  57a7a4:	ed8d7a02 	fsts	s14, [sp, #8]
  57a7a8:	ed9d3a08 	flds	s6, [sp, #32]
  57a7ac:	e1a00005 	mov	r0, r5
  57a7b0:	e28d105c 	add	r1, sp, #92	; 0x5c
  57a7b4:	e28d2044 	add	r2, sp, #68	; 0x44
  57a7b8:	ee247a28 	fmuls	s14, s8, s17
  57a7bc:	edcd7a04 	fsts	s15, [sp, #16]
  57a7c0:	ee646a88 	fmuls	s13, s9, s16
  57a7c4:	ee637a89 	fmuls	s15, s7, s18
  57a7c8:	ee147a89 	fmscs	s14, s9, s18
  57a7cc:	ee547a08 	fmscs	s15, s8, s16
  57a7d0:	ee536aa8 	fmscs	s13, s7, s17
  57a7d4:	ee245a27 	fmuls	s10, s8, s15
  57a7d8:	ee246a87 	fmuls	s12, s9, s14
  57a7dc:	ee635aa6 	fmuls	s11, s7, s13
  57a7e0:	ee136aa7 	fmscs	s12, s7, s15
  57a7e4:	ee545a07 	fmscs	s11, s8, s14
  57a7e8:	ee145aa6 	fmscs	s10, s9, s13
  57a7ec:	ee334a03 	fadds	s8, s6, s6
  57a7f0:	ee049a26 	fmacs	s18, s8, s13
  57a7f4:	ee048a07 	fmacs	s16, s8, s14
  57a7f8:	ee448a27 	fmacs	s17, s8, s15
  57a7fc:	ee755aa5 	fadds	s11, s11, s11
  57a800:	ee366a06 	fadds	s12, s12, s12
  57a804:	ee355a05 	fadds	s10, s10, s10
  57a808:	ee758aa8 	fadds	s17, s11, s17
  57a80c:	ee369a09 	fadds	s18, s12, s18
  57a810:	edcd8a12 	fsts	s17, [sp, #72]
  57a814:	ee358a08 	fadds	s16, s10, s16
  57a818:	ed8d9a13 	fsts	s18, [sp, #76]
  57a81c:	ed8d8a11 	fsts	s16, [sp, #68]
  57a820:	ebf83ac9 	bl	38934c <_ZN6glitch4core10quaternion14rotationFromToERKNS0_8vector3dIfEES5_>
  57a824:	eddd6a02 	flds	s13, [sp, #8]
  57a828:	ee667aa6 	fmuls	s15, s13, s13
  57a82c:	ed9d6a01 	flds	s12, [sp, #4]
  57a830:	ed9d7a03 	flds	s14, [sp, #12]
  57a834:	eddd5a04 	flds	s11, [sp, #16]
  57a838:	ee467a06 	fmacs	s15, s12, s12
  57a83c:	ee477a07 	fmacs	s15, s14, s14
  57a840:	ee457aa5 	fmacs	s15, s11, s11
  57a844:	eef57a40 	fcmpzs	s15
  57a848:	eef1fa10 	fmstat
  57a84c:	1a000005 	bne	57a868 <_ZN9Character17calculateRotationEff+0x188>
  57a850:	e895000f 	ldm	r5, {r0, r1, r2, r3}
  57a854:	e884000f 	stm	r4, {r0, r1, r2, r3}
  57a858:	e1a00004 	mov	r0, r4
  57a85c:	e28dd084 	add	sp, sp, #132	; 0x84
  57a860:	ecbd8b04 	vldmia	sp!, {d8-d9}
  57a864:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  57a868:	eeb15ae7 	fsqrts	s10, s15
  57a86c:	eeb45a45 	fcmps	s10, s10
  57a870:	eef1fa10 	fmstat
  57a874:	1a0000a3 	bne	57ab08 <_ZN9Character17calculateRotationEff+0x428>
  57a878:	eef77a00 	fconsts	s15, #112
  57a87c:	eec77a85 	fdivs	s15, s15, s10
  57a880:	ee655aa7 	fmuls	s11, s11, s15
  57a884:	ee266a27 	fmuls	s12, s12, s15
  57a888:	edcd5a04 	fsts	s11, [sp, #16]
  57a88c:	ee666aa7 	fmuls	s13, s13, s15
  57a890:	ed8d6a01 	fsts	s12, [sp, #4]
  57a894:	ee677a27 	fmuls	s15, s14, s15
  57a898:	edcd6a02 	fsts	s13, [sp, #8]
  57a89c:	edcd7a03 	fsts	s15, [sp, #12]
  57a8a0:	eaffffea 	b	57a850 <_ZN9Character17calculateRotationEff+0x170>
  57a8a4:	eeb17ae7 	fsqrts	s14, s15
  57a8a8:	eeb47a47 	fcmps	s14, s14
  57a8ac:	eef1fa10 	fmstat
  57a8b0:	1a00008a 	bne	57aae0 <_ZN9Character17calculateRotationEff+0x400>
  57a8b4:	eef77a00 	fconsts	s15, #112
  57a8b8:	eec77a87 	fdivs	s15, s15, s14
  57a8bc:	ed9f7a86 	flds	s14, [pc, #536]
  57a8c0:	ee288a27 	fmuls	s16, s16, s15
  57a8c4:	ee279a87 	fmuls	s18, s15, s14
  57a8c8:	ee688aa7 	fmuls	s17, s17, s15
  57a8cc:	eaffffa5 	b	57a768 <_ZN9Character17calculateRotationEff+0x88>
  57a8d0:	e5913000 	ldr	r3, [r1]
  57a8d4:	e28d0074 	add	r0, sp, #116	; 0x74
  57a8d8:	e1a0e00f 	mov	lr, pc
  57a8dc:	e593f06c 	ldr	pc, [r3, #108]
  57a8e0:	eef19a69 	fnegs	s19, s19
  57a8e4:	ebfe1b2e 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  57a8e8:	e28d7034 	add	r7, sp, #52	; 0x34
  57a8ec:	ebfe1df9 	bl	5020d8 <_ZNK13CameraManager11getPositionEv>
  57a8f0:	eddd6a1d 	flds	s13, [sp, #116]
  57a8f4:	ed9d7a1e 	flds	s14, [sp, #120]
  57a8f8:	edcd6a05 	fsts	s13, [sp, #20]
  57a8fc:	ed8d7a06 	fsts	s14, [sp, #24]
  57a900:	eddd7a1f 	flds	s15, [sp, #124]
  57a904:	edcd7a07 	fsts	s15, [sp, #28]
  57a908:	e28d6068 	add	r6, sp, #104	; 0x68
  57a90c:	e1a03000 	mov	r3, r0
  57a910:	ed936a00 	flds	s12, [r3]
  57a914:	ee766ac6 	fsubs	s13, s13, s12
  57a918:	e28d0014 	add	r0, sp, #20	; 0x14
  57a91c:	edcd6a05 	fsts	s13, [sp, #20]
  57a920:	edd36a01 	flds	s13, [r3, #4]
  57a924:	ee377a66 	fsubs	s14, s14, s13
  57a928:	ed8d7a06 	fsts	s14, [sp, #24]
  57a92c:	ed937a02 	flds	s14, [r3, #8]
  57a930:	ee777ac7 	fsubs	s15, s15, s14
  57a934:	edcd7a07 	fsts	s15, [sp, #28]
  57a938:	ebf9e7a6 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  57a93c:	ed9f6a66 	flds	s12, [pc, #408]
  57a940:	edd06a00 	flds	s13, [r0]
  57a944:	ee267a86 	fmuls	s14, s13, s12
  57a948:	edcd6a05 	fsts	s13, [sp, #20]
  57a94c:	edd07a01 	flds	s15, [r0, #4]
  57a950:	edcd7a06 	fsts	s15, [sp, #24]
  57a954:	edd05a02 	flds	s11, [r0, #8]
  57a958:	edcd5a07 	fsts	s11, [sp, #28]
  57a95c:	e28d0044 	add	r0, sp, #68	; 0x44
  57a960:	ee655a86 	fmuls	s11, s11, s12
  57a964:	ee177a86 	fmscs	s14, s15, s12
  57a968:	ee766ae5 	fsubs	s13, s13, s11
  57a96c:	ed8d7a13 	fsts	s14, [sp, #76]
  57a970:	ee757ae7 	fsubs	s15, s11, s15
  57a974:	edcd6a12 	fsts	s13, [sp, #72]
  57a978:	edcd7a11 	fsts	s15, [sp, #68]
  57a97c:	ebf9e795 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  57a980:	ee191a90 	fmrs	r1, s19
  57a984:	e1a00007 	mov	r0, r7
  57a988:	eb007938 	bl	598e70 <_ZSt22__uninitialized_move_aIPN12CharacterTab10ModuleInfoES2_13GameAllocatorIS1_EET0_T_S6_S5_RT1_+0xbfc>
  57a98c:	e5953000 	ldr	r3, [r5]
  57a990:	e1a00006 	mov	r0, r6
  57a994:	e1a01005 	mov	r1, r5
  57a998:	e1a0e00f 	mov	lr, pc
  57a99c:	e593f078 	ldr	pc, [r3, #120]
  57a9a0:	e1a01007 	mov	r1, r7
  57a9a4:	e1a02006 	mov	r2, r6
  57a9a8:	e28d005c 	add	r0, sp, #92	; 0x5c
  57a9ac:	ebf83a45 	bl	3892c8 <_ZNK6glitch4core10quaternionmlERKNS0_8vector3dIfEE>
  57a9b0:	ed9d7a12 	flds	s14, [sp, #72]
  57a9b4:	eddd7a18 	flds	s15, [sp, #96]
  57a9b8:	ee677a27 	fmuls	s15, s14, s15
  57a9bc:	eddd6a11 	flds	s13, [sp, #68]
  57a9c0:	ed9d7a17 	flds	s14, [sp, #92]
  57a9c4:	e5d539b2 	ldrb	r3, [r5, #2482]
  57a9c8:	e1a00005 	mov	r0, r5
  57a9cc:	e3530000 	cmp	r3, #0	; 0x0
  57a9d0:	ee467a87 	fmacs	s15, s13, s14
  57a9d4:	ed9d7a19 	flds	s14, [sp, #100]
  57a9d8:	eddd6a13 	flds	s13, [sp, #76]
  57a9dc:	ee467a87 	fmacs	s15, s13, s14
  57a9e0:	eeff6a00 	fconsts	s13, #240
  57a9e4:	eeb77a00 	fconsts	s14, #112
  57a9e8:	1eb07a66 	fcpysne	s14, s13
  57a9ec:	ee278a27 	fmuls	s16, s14, s15
  57a9f0:	eb000231 	bl	57b2bc <_ZNK9Character16isLockedToTargetEv>
  57a9f4:	e3500000 	cmp	r0, #0	; 0x0
  57a9f8:	0a000008 	beq	57aa20 <_ZN9Character17calculateRotationEff+0x340>
  57a9fc:	eddf7a30 	flds	s15, [pc, #192]
  57aa00:	eeb48ae7 	fcmpes	s16, s15
  57aa04:	eef1fa10 	fmstat
  57aa08:	ceb08a67 	fcpysgt	s16, s15
  57aa0c:	ca000003 	bgt	57aa20 <_ZN9Character17calculateRotationEff+0x340>
  57aa10:	eddf7a2c 	flds	s15, [pc, #176]
  57aa14:	eeb48a67 	fcmps	s16, s15
  57aa18:	eef1fa10 	fmstat
  57aa1c:	4eb08a67 	fcpysmi	s16, s15
  57aa20:	e5953024 	ldr	r3, [r5, #36]
  57aa24:	e3530000 	cmp	r3, #0	; 0x0
  57aa28:	0a00003e 	beq	57ab28 <_ZN9Character17calculateRotationEff+0x448>
  57aa2c:	e1a00003 	mov	r0, r3
  57aa30:	e5933000 	ldr	r3, [r3]
  57aa34:	e1a0e00f 	mov	lr, pc
  57aa38:	e593f09c 	ldr	pc, [r3, #156]
  57aa3c:	ee181a10 	fmrs	r1, s16
  57aa40:	e1a05000 	mov	r5, r0
  57aa44:	e28d0024 	add	r0, sp, #36	; 0x24
  57aa48:	eb007908 	bl	598e70 <_ZSt22__uninitialized_move_aIPN12CharacterTab10ModuleInfoES2_13GameAllocatorIS1_EET0_T_S6_S5_RT1_+0xbfc>
  57aa4c:	ed9d5a09 	flds	s10, [sp, #36]
  57aa50:	ed9d2a0c 	flds	s4, [sp, #48]
  57aa54:	ed953a02 	flds	s6, [r5, #8]
  57aa58:	ed954a00 	flds	s8, [r5]
  57aa5c:	edd55a01 	flds	s11, [r5, #4]
  57aa60:	ee256a04 	fmuls	s12, s10, s8
  57aa64:	eddd4a0b 	flds	s9, [sp, #44]
  57aa68:	eddd3a0a 	flds	s7, [sp, #40]
  57aa6c:	edd52a03 	flds	s5, [r5, #12]
  57aa70:	ee646a02 	fmuls	s13, s8, s4
  57aa74:	ee227a25 	fmuls	s14, s4, s11
  57aa78:	ee627a03 	fmuls	s15, s4, s6
  57aa7c:	ee126a82 	fmscs	s12, s5, s4
  57aa80:	ee426a85 	fmacs	s13, s5, s10
  57aa84:	ee027aa3 	fmacs	s14, s5, s7
  57aa88:	ee427aa4 	fmacs	s15, s5, s9
  57aa8c:	ee056ae3 	fnmacs	s12, s11, s7
  57aa90:	ee456aa4 	fmacs	s13, s11, s9
  57aa94:	ee057a03 	fmacs	s14, s10, s6
  57aa98:	ee447a23 	fmacs	s15, s8, s7
  57aa9c:	ee046ac3 	fnmacs	s12, s9, s6
  57aaa0:	ee436a63 	fnmacs	s13, s6, s7
  57aaa4:	ed846a03 	fsts	s12, [r4, #12]
  57aaa8:	ee047a64 	fnmacs	s14, s8, s9
  57aaac:	edc46a00 	fsts	s13, [r4]
  57aab0:	ee457a65 	fnmacs	s15, s10, s11
  57aab4:	ed847a01 	fsts	s14, [r4, #4]
  57aab8:	edc47a02 	fsts	s15, [r4, #8]
  57aabc:	eaffff65 	b	57a858 <_ZN9Character17calculateRotationEff+0x178>
  57aac0:	40490fdb 	.word	0x40490fdb
  57aac4:	3dcccccd 	.word	0x3dcccccd
  57aac8:	bdcccccd 	.word	0xbdcccccd
  57aacc:	0090b8e0 	.word	0x0090b8e0
  57aad0:	007af25c 	.word	0x007af25c
  57aad4:	007d4e44 	.word	0x007d4e44
  57aad8:	007af290 	.word	0x007af290
  57aadc:	00000000 	.word	0x00000000
  57aae0:	ee170a90 	fmrs	r0, s15
  57aae4:	ebf7d74f 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  57aae8:	eef77a00 	fconsts	s15, #112
  57aaec:	ee070a10 	fmsr	s14, r0
  57aaf0:	eec77a87 	fdivs	s15, s15, s14
  57aaf4:	ed1f7a08 	flds	s14, [pc, #-32]
  57aaf8:	ee288a27 	fmuls	s16, s16, s15
  57aafc:	ee279a87 	fmuls	s18, s15, s14
  57ab00:	ee688aa7 	fmuls	s17, s17, s15
  57ab04:	eaffff17 	b	57a768 <_ZN9Character17calculateRotationEff+0x88>
  57ab08:	ee170a90 	fmrs	r0, s15
  57ab0c:	ebf7d745 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  57ab10:	ed9d6a01 	flds	s12, [sp, #4]
  57ab14:	eddd6a02 	flds	s13, [sp, #8]
  57ab18:	ed9d7a03 	flds	s14, [sp, #12]
  57ab1c:	eddd5a04 	flds	s11, [sp, #16]
  57ab20:	ee050a10 	fmsr	s10, r0
  57ab24:	eaffff53 	b	57a878 <_ZN9Character17calculateRotationEff+0x198>
  57ab28:	e51f0060 	ldr	r0, [pc, #-96]	; 57aad0 <_ZN9Character17calculateRotationEff+0x3f0>
  57ab2c:	e3a010a6 	mov	r1, #166	; 0xa6
  57ab30:	e51f2064 	ldr	r2, [pc, #-100]	; 57aad4 <_ZN9Character17calculateRotationEff+0x3f4>
  57ab34:	e51f3064 	ldr	r3, [pc, #-100]	; 57aad8 <_ZN9Character17calculateRotationEff+0x3f8>
  57ab38:	e08f0000 	add	r0, pc, r0
  57ab3c:	e08f2002 	add	r2, pc, r2
  57ab40:	e08f3003 	add	r3, pc, r3
  57ab44:	ebf7da0d 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  57ab48:	e5953024 	ldr	r3, [r5, #36]
  57ab4c:	eaffffb6 	b	57aa2c <_ZN9Character17calculateRotationEff+0x34c>
