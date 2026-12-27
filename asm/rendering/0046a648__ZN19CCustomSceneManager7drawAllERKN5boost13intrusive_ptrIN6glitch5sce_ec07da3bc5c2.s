/* _ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb
 * CCustomSceneManager::drawAll(boost::intrusive_ptr<glitch::scene::ISceneNode> const&, bool, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5906
 * Address: 0x0046a648  Size: 0x1834
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CCustomSceneManager; source candidate from embedded path
 * Source file candidate: CCustomSceneManager.cpp
 * Section: .text
 * Alias symbol indices: 5906
 * Status: analysis listing
 */

0046a648 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb>:
  46a648:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  46a64c:	ed2d8b06 	vstmdb	sp!, {d8-d10}
  46a650:	e59fb3c0 	ldr	fp, [pc, #960]	; 46aa18 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x3d0>
  46a654:	e59f23c0 	ldr	r2, [pc, #960]	; 46aa1c <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x3d4>
  46a658:	e1a04000 	mov	r4, r0
  46a65c:	e24dd08c 	sub	sp, sp, #140	; 0x8c
  46a660:	e08fb00b 	add	fp, pc, fp
  46a664:	e3a03000 	mov	r3, #0	; 0x0
  46a668:	e5803128 	str	r3, [r0, #296]
  46a66c:	e5803138 	str	r3, [r0, #312]
  46a670:	e58d1010 	str	r1, [sp, #16]
  46a674:	e79b0002 	ldr	r0, [fp, r2]
  46a678:	e5843134 	str	r3, [r4, #308]
  46a67c:	e5843130 	str	r3, [r4, #304]
  46a680:	e584312c 	str	r3, [r4, #300]
  46a684:	ebfe14d8 	bl	3ef9ec <_ZN5World16UpdateBillboardsEv>
  46a688:	ebfcf4f3 	bl	3a7a5c <_Z22UpdateFarPlaneDistancev>
  46a68c:	e5945010 	ldr	r5, [r4, #16]
  46a690:	e3550000 	cmp	r5, #0	; 0x0
  46a694:	0a000287 	beq	46b0b8 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0xa70>
  46a698:	e59410d8 	ldr	r1, [r4, #216]
  46a69c:	e3510000 	cmp	r1, #0	; 0x0
  46a6a0:	0a00037f 	beq	46b4a4 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0xe5c>
  46a6a4:	e28d0054 	add	r0, sp, #84	; 0x54
  46a6a8:	eb08b88c 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  46a6ac:	e594e03c 	ldr	lr, [r4, #60]
  46a6b0:	e594c048 	ldr	ip, [r4, #72]
  46a6b4:	e5941084 	ldr	r1, [r4, #132]
  46a6b8:	e5942060 	ldr	r2, [r4, #96]
  46a6bc:	e5940078 	ldr	r0, [r4, #120]
  46a6c0:	e584e040 	str	lr, [r4, #64]
  46a6c4:	e584c04c 	str	ip, [r4, #76]
  46a6c8:	e5841088 	str	r1, [r4, #136]
  46a6cc:	e5842064 	str	r2, [r4, #100]
  46a6d0:	e3a02000 	mov	r2, #0	; 0x0
  46a6d4:	e584007c 	str	r0, [r4, #124]
  46a6d8:	e5943028 	ldr	r3, [r4, #40]
  46a6dc:	eddd7a15 	flds	s15, [sp, #84]
  46a6e0:	edc47a56 	fsts	s15, [r4, #344]
  46a6e4:	eddd7a16 	flds	s15, [sp, #88]
  46a6e8:	edc47a57 	fsts	s15, [r4, #348]
  46a6ec:	eddd7a17 	flds	s15, [sp, #92]
  46a6f0:	edc47a58 	fsts	s15, [r4, #352]
  46a6f4:	e5c32028 	strb	r2, [r3, #40]
  46a6f8:	eb025ba9 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  46a6fc:	eb02662d 	bl	503fb8 <_ZNK13CameraManager9getCameraEv>
  46a700:	e5903000 	ldr	r3, [r0]
  46a704:	e1a0e00f 	mov	lr, pc
  46a708:	e593f114 	ldr	pc, [r3, #276]
  46a70c:	ee080a10 	fmsr	s16, r0
  46a710:	ebfcf55d 	bl	3a7c8c <_Z24GetHiResFarPlaneDistancev>
  46a714:	ee080a90 	fmsr	s17, r0
  46a718:	ebfffbfc 	bl	469710 <_Z17GetLowResFarPlanev>
  46a71c:	ee090a10 	fmsr	s18, r0
  46a720:	ebfcf563 	bl	3a7cb4 <_Z22GetZBufferOffsetFactorv>
  46a724:	e59f32f4 	ldr	r3, [pc, #756]	; 46aa20 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x3d8>
  46a728:	eddf7ab8 	flds	s15, [pc, #736]
  46a72c:	e79b2003 	ldr	r2, [fp, r3]
  46a730:	e59f32ec 	ldr	r3, [pc, #748]	; 46aa24 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x3dc>
  46a734:	e5d22000 	ldrb	r2, [r2]
  46a738:	e79b3003 	ldr	r3, [fp, r3]
  46a73c:	edc37a00 	fsts	s15, [r3]
  46a740:	eef77a00 	fconsts	s15, #112
  46a744:	e59f32dc 	ldr	r3, [pc, #732]	; 46aa28 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x3e0>
  46a748:	e3520000 	cmp	r2, #0	; 0x0
  46a74c:	e79b3003 	ldr	r3, [fp, r3]
  46a750:	edc37a00 	fsts	s15, [r3]
  46a754:	e58d002c 	str	r0, [sp, #44]
  46a758:	1a000259 	bne	46b0c4 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0xa7c>
  46a75c:	e59f02c8 	ldr	r0, [pc, #712]	; 46aa2c <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x3e4>
  46a760:	e1a02000 	mov	r2, r0
  46a764:	e58d000c 	str	r0, [sp, #12]
  46a768:	ee387ac8 	fsubs	s14, s17, s16
  46a76c:	e79b6002 	ldr	r6, [fp, r2]
  46a770:	ee797a48 	fsubs	s15, s18, s16
  46a774:	eec77a27 	fdivs	s15, s14, s15
  46a778:	edc67a00 	fsts	s15, [r6]
  46a77c:	eb025b88 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  46a780:	e3a01006 	mov	r1, #6	; 0x6
  46a784:	eb025e89 	bl	5021b0 <_ZNK13CameraManager14isActiveCameraEi>
  46a788:	e3500000 	cmp	r0, #0	; 0x0
  46a78c:	1a000004 	bne	46a7a4 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x15c>
  46a790:	ed967a00 	flds	s14, [r6]
  46a794:	eddf7a9e 	flds	s15, [pc, #632]
  46a798:	eeb47ae7 	fcmpes	s14, s15
  46a79c:	eef1fa10 	fmstat
  46a7a0:	4a00024c 	bmi	46b0d8 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0xa90>
  46a7a4:	e59480d8 	ldr	r8, [r4, #216]
  46a7a8:	e3580000 	cmp	r8, #0	; 0x0
  46a7ac:	0a000350 	beq	46b4f4 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0xeac>
  46a7b0:	e5983000 	ldr	r3, [r8]
  46a7b4:	e3a06000 	mov	r6, #0	; 0x0
  46a7b8:	e593712c 	ldr	r7, [r3, #300]
  46a7bc:	ebfcf532 	bl	3a7c8c <_Z24GetHiResFarPlaneDistancev>
  46a7c0:	e1a01000 	mov	r1, r0
  46a7c4:	e1a00008 	mov	r0, r8
  46a7c8:	e12fff37 	blx	r7
  46a7cc:	e59d300c 	ldr	r3, [sp, #12]
  46a7d0:	e1a00005 	mov	r0, r5
  46a7d4:	e1a01006 	mov	r1, r6
  46a7d8:	e79b2003 	ldr	r2, [fp, r3]
  46a7dc:	e5953000 	ldr	r3, [r5]
  46a7e0:	e5922000 	ldr	r2, [r2]
  46a7e4:	e1a0e00f 	mov	lr, pc
  46a7e8:	e593f100 	ldr	pc, [r3, #256]
  46a7ec:	e59430d8 	ldr	r3, [r4, #216]
  46a7f0:	e58460e4 	str	r6, [r4, #228]
  46a7f4:	e58460dc 	str	r6, [r4, #220]
  46a7f8:	e3530000 	cmp	r3, #0	; 0x0
  46a7fc:	e58460e0 	str	r6, [r4, #224]
  46a800:	e59580d0 	ldr	r8, [r5, #208]
  46a804:	e58d8028 	str	r8, [sp, #40]
  46a808:	0a000039 	beq	46a8f4 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x2ac>
  46a80c:	e1a00003 	mov	r0, r3
  46a810:	e3a01000 	mov	r1, #0	; 0x0
  46a814:	e5933000 	ldr	r3, [r3]
  46a818:	e1a0e00f 	mov	lr, pc
  46a81c:	e593f010 	ldr	pc, [r3, #16]
  46a820:	e59410d8 	ldr	r1, [r4, #216]
  46a824:	e3510000 	cmp	r1, #0	; 0x0
  46a828:	0a000416 	beq	46b888 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x1240>
  46a82c:	e3a07f59 	mov	r7, #356	; 0x164
  46a830:	e28d0048 	add	r0, sp, #72	; 0x48
  46a834:	eb08b829 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  46a838:	e30f8fff 	movw	r8, #65535	; 0xffff
  46a83c:	e19460b7 	ldrh	r6, [r4, r7]
  46a840:	eddd7a12 	flds	s15, [sp, #72]
  46a844:	edc47a37 	fsts	s15, [r4, #220]
  46a848:	e1560008 	cmp	r6, r8
  46a84c:	eddd7a13 	flds	s15, [sp, #76]
  46a850:	edc47a38 	fsts	s15, [r4, #224]
  46a854:	eddd7a14 	flds	s15, [sp, #80]
  46a858:	edc47a39 	fsts	s15, [r4, #228]
  46a85c:	0a000337 	beq	46b540 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0xef8>
  46a860:	e59f31c8 	ldr	r3, [pc, #456]	; 46aa30 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x3e8>
  46a864:	e28d8070 	add	r8, sp, #112	; 0x70
  46a868:	e3a07000 	mov	r7, #0	; 0x0
  46a86c:	e1a00008 	mov	r0, r8
  46a870:	e28410d8 	add	r1, r4, #216	; 0xd8
  46a874:	e79b3003 	ldr	r3, [fp, r3]
  46a878:	e5932000 	ldr	r2, [r3]
  46a87c:	e5923104 	ldr	r3, [r2, #260]
  46a880:	e5922100 	ldr	r2, [r2, #256]
  46a884:	e58d7000 	str	r7, [sp]
  46a888:	ebfffbd6 	bl	4697e8 <_Z21ComputeFadeParametersRKN5boost13intrusive_ptrIN6glitch5scene16ICameraSceneNodeEEEffb>
  46a88c:	e59d0028 	ldr	r0, [sp, #40]
  46a890:	e1a01006 	mov	r1, r6
  46a894:	e1a02007 	mov	r2, r7
  46a898:	e1a03008 	mov	r3, r8
  46a89c:	eb0743c8 	bl	63b7c4 <_ZN6glitch5video6detail19IMaterialParametersINS0_31CGlobalMaterialParameterManagerENS1_30globalmaterialparametermanager10SEmptyBaseEE12setParameterINS_4core8vector2dIfEEEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSE_>
  46a8a0:	e3007166 	movw	r7, #358	; 0x166
  46a8a4:	e30f8fff 	movw	r8, #65535	; 0xffff
  46a8a8:	e19460b7 	ldrh	r6, [r4, r7]
  46a8ac:	e1560008 	cmp	r6, r8
  46a8b0:	0a000319 	beq	46b51c <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0xed4>
  46a8b4:	e59f3174 	ldr	r3, [pc, #372]	; 46aa30 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x3e8>
  46a8b8:	e28d8068 	add	r8, sp, #104	; 0x68
  46a8bc:	e3a07000 	mov	r7, #0	; 0x0
  46a8c0:	e1a00008 	mov	r0, r8
  46a8c4:	e28410d8 	add	r1, r4, #216	; 0xd8
  46a8c8:	e79b3003 	ldr	r3, [fp, r3]
  46a8cc:	e5932000 	ldr	r2, [r3]
  46a8d0:	e5923120 	ldr	r3, [r2, #288]
  46a8d4:	e592211c 	ldr	r2, [r2, #284]
  46a8d8:	e58d7000 	str	r7, [sp]
  46a8dc:	ebfffbc1 	bl	4697e8 <_Z21ComputeFadeParametersRKN5boost13intrusive_ptrIN6glitch5scene16ICameraSceneNodeEEEffb>
  46a8e0:	e59d0028 	ldr	r0, [sp, #40]
  46a8e4:	e1a01006 	mov	r1, r6
  46a8e8:	e1a02007 	mov	r2, r7
  46a8ec:	e1a03008 	mov	r3, r8
  46a8f0:	eb0743b3 	bl	63b7c4 <_ZN6glitch5video6detail19IMaterialParametersINS0_31CGlobalMaterialParameterManagerENS1_30globalmaterialparametermanager10SEmptyBaseEE12setParameterINS_4core8vector2dIfEEEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSE_>
  46a8f4:	e59f9138 	ldr	r9, [pc, #312]	; 46aa34 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x3ec>
  46a8f8:	e79b6009 	ldr	r6, [fp, r9]
  46a8fc:	e58d9020 	str	r9, [sp, #32]
  46a900:	e5963000 	ldr	r3, [r6]
  46a904:	e3530000 	cmp	r3, #0	; 0x0
  46a908:	0a0002ef 	beq	46b4cc <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0xe84>
  46a90c:	e59fe124 	ldr	lr, [pc, #292]	; 46aa38 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x3f0>
  46a910:	e1a00003 	mov	r0, r3
  46a914:	e3a01000 	mov	r1, #0	; 0x0
  46a918:	e58de018 	str	lr, [sp, #24]
  46a91c:	e5933000 	ldr	r3, [r3]
  46a920:	e1a0e00f 	mov	lr, pc
  46a924:	e593f054 	ldr	pc, [r3, #84]
  46a928:	e5943000 	ldr	r3, [r4]
  46a92c:	e1a00004 	mov	r0, r4
  46a930:	e59d1010 	ldr	r1, [sp, #16]
  46a934:	e1a0e00f 	mov	lr, pc
  46a938:	e593f02c 	ldr	pc, [r3, #44]
  46a93c:	e59d0018 	ldr	r0, [sp, #24]
  46a940:	e79b3000 	ldr	r3, [fp, r0]
  46a944:	e5d33000 	ldrb	r3, [r3]
  46a948:	e3530000 	cmp	r3, #0	; 0x0
  46a94c:	1a000004 	bne	46a964 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x31c>
  46a950:	e59f30e4 	ldr	r3, [pc, #228]	; 46aa3c <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x3f4>
  46a954:	e79b3003 	ldr	r3, [fp, r3]
  46a958:	e5d33000 	ldrb	r3, [r3]
  46a95c:	e3530000 	cmp	r3, #0	; 0x0
  46a960:	0a0002c4 	beq	46b478 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0xe30>
  46a964:	ebfc98ad 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  46a968:	eb03c0da 	bl	55acd8 <_ZN13ScriptManager22delayedUpdateCinematicEv>
  46a96c:	e59d1010 	ldr	r1, [sp, #16]
  46a970:	e5913000 	ldr	r3, [r1]
  46a974:	e3530000 	cmp	r3, #0	; 0x0
  46a978:	12842f51 	addne	r2, r4, #324	; 0x144
  46a97c:	158d2024 	strne	r2, [sp, #36]
  46a980:	0a0002f7 	beq	46b564 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0xf1c>
  46a984:	e5943040 	ldr	r3, [r4, #64]
  46a988:	e3a02000 	mov	r2, #0	; 0x0
  46a98c:	e594103c 	ldr	r1, [r4, #60]
  46a990:	e5946044 	ldr	r6, [r4, #68]
  46a994:	e0617003 	rsb	r7, r1, r3
  46a998:	e584210c 	str	r2, [r4, #268]
  46a99c:	e1560003 	cmp	r6, r3
  46a9a0:	e1a071c7 	asr	r7, r7, #3
  46a9a4:	0a000275 	beq	46b380 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0xd38>
  46a9a8:	e1530002 	cmp	r3, r2
  46a9ac:	15832000 	strne	r2, [r3]
  46a9b0:	15832004 	strne	r2, [r3, #4]
  46a9b4:	1594103c 	ldrne	r1, [r4, #60]
  46a9b8:	15943040 	ldrne	r3, [r4, #64]
  46a9bc:	e2833008 	add	r3, r3, #8	; 0x8
  46a9c0:	e5843040 	str	r3, [r4, #64]
  46a9c4:	e5912000 	ldr	r2, [r1]
  46a9c8:	e3570000 	cmp	r7, #0	; 0x0
  46a9cc:	e591c004 	ldr	ip, [r1, #4]
  46a9d0:	e3a06000 	mov	r6, #0	; 0x0
  46a9d4:	e59430b8 	ldr	r3, [r4, #184]
  46a9d8:	e594e0b4 	ldr	lr, [r4, #180]
  46a9dc:	e59400bc 	ldr	r0, [r4, #188]
  46a9e0:	e58430ac 	str	r3, [r4, #172]
  46a9e4:	e1a0300c 	mov	r3, ip
  46a9e8:	e584e0a8 	str	lr, [r4, #168]
  46a9ec:	01a0e002 	moveq	lr, r2
  46a9f0:	e58400b0 	str	r0, [r4, #176]
  46a9f4:	e58420b4 	str	r2, [r4, #180]
  46a9f8:	e584c0b8 	str	ip, [r4, #184]
  46a9fc:	e58460bc 	str	r6, [r4, #188]
  46aa00:	0a000028 	beq	46aaa8 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x460>
  46aa04:	e1a08006 	mov	r8, r6
  46aa08:	e1a09005 	mov	r9, r5
  46aa0c:	ea00000d 	b	46aa48 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x400>
  46aa10:	00000000 	.word	0x00000000
  46aa14:	3f4ccccd 	.word	0x3f4ccccd
  46aa18:	00a1ae44 	.word	0x00a1ae44
  46aa1c:	000025b4 	.word	0x000025b4
  46aa20:	000028c8 	.word	0x000028c8
  46aa24:	00002310 	.word	0x00002310
  46aa28:	00001f84 	.word	0x00001f84
  46aa2c:	0000350c 	.word	0x0000350c
  46aa30:	000019f8 	.word	0x000019f8
  46aa34:	0000479c 	.word	0x0000479c
  46aa38:	00003e4c 	.word	0x00003e4c
  46aa3c:	00003ec8 	.word	0x00003ec8
  46aa40:	e59420b4 	ldr	r2, [r4, #180]
  46aa44:	e594103c 	ldr	r1, [r4, #60]
  46aa48:	e2866001 	add	r6, r6, #1	; 0x1
  46aa4c:	e59450bc 	ldr	r5, [r4, #188]
  46aa50:	e1a0c003 	mov	ip, r3
  46aa54:	e3520000 	cmp	r2, #0	; 0x0
  46aa58:	e081a186 	add	sl, r1, r6, lsl #3
  46aa5c:	e791e186 	ldr	lr, [r1, r6, lsl #3]
  46aa60:	e1a01003 	mov	r1, r3
  46aa64:	e1a00002 	mov	r0, r2
  46aa68:	e59a3004 	ldr	r3, [sl, #4]
  46aa6c:	e58450b0 	str	r5, [r4, #176]
  46aa70:	e58420a8 	str	r2, [r4, #168]
  46aa74:	e584c0ac 	str	ip, [r4, #172]
  46aa78:	e58430b8 	str	r3, [r4, #184]
  46aa7c:	e584e0b4 	str	lr, [r4, #180]
  46aa80:	e58480bc 	str	r8, [r4, #188]
  46aa84:	0a000004 	beq	46aa9c <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x454>
  46aa88:	e5923000 	ldr	r3, [r2]
  46aa8c:	e1a0e00f 	mov	lr, pc
  46aa90:	e593f028 	ldr	pc, [r3, #40]
  46aa94:	e594e0b4 	ldr	lr, [r4, #180]
  46aa98:	e59430b8 	ldr	r3, [r4, #184]
  46aa9c:	e1560007 	cmp	r6, r7
  46aaa0:	1affffe6 	bne	46aa40 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x3f8>
  46aaa4:	e1a05009 	mov	r5, r9
  46aaa8:	e5941040 	ldr	r1, [r4, #64]
  46aaac:	e3a06000 	mov	r6, #0	; 0x0
  46aab0:	e594c0bc 	ldr	ip, [r4, #188]
  46aab4:	e1a00005 	mov	r0, r5
  46aab8:	e2412008 	sub	r2, r1, #8	; 0x8
  46aabc:	ed9fabed 	vldr	d10, [pc, #948]	; 46ae78 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x830>
  46aac0:	e5111008 	ldr	r1, [r1, #-8]
  46aac4:	ec598b1a 	vmov	r8, r9, d10
  46aac8:	e5927004 	ldr	r7, [r2, #4]
  46aacc:	e284a048 	add	sl, r4, #72	; 0x48
  46aad0:	e584e0a8 	str	lr, [r4, #168]
  46aad4:	e584c0b0 	str	ip, [r4, #176]
  46aad8:	e58430ac 	str	r3, [r4, #172]
  46aadc:	e58410b4 	str	r1, [r4, #180]
  46aae0:	e58470b8 	str	r7, [r4, #184]
  46aae4:	e5842040 	str	r2, [r4, #64]
  46aae8:	e58460bc 	str	r6, [r4, #188]
  46aaec:	eb0c3d0c 	bl	779f24 <_ZN6glitch5video12IVideoDriver22deleteAllDynamicLightsEv>
  46aaf0:	e3001122 	movw	r1, #290	; 0x122
  46aaf4:	e1a02006 	mov	r2, r6
  46aaf8:	e28430f8 	add	r3, r4, #248	; 0xf8
  46aafc:	e19510b1 	ldrh	r1, [r5, r1]
  46ab00:	e59500d0 	ldr	r0, [r5, #208]
  46ab04:	eb0743be 	bl	63ba04 <_ZN6glitch5video6detail19IMaterialParametersINS0_31CGlobalMaterialParameterManagerENS1_30globalmaterialparametermanager10SEmptyBaseEE12setParameterINS0_7SColorfEEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSC_>
  46ab08:	e5943048 	ldr	r3, [r4, #72]
  46ab0c:	e584304c 	str	r3, [r4, #76]
  46ab10:	ebfcef15 	bl	3a676c <_ZN7DayTime3GetEv>
  46ab14:	e1a01004 	mov	r1, r4
  46ab18:	eb05b0fc 	bl	5d6f10 <_ZN7DayTime14RegisterLightsEPN6glitch5scene13CSceneManagerE>
  46ab1c:	e5941048 	ldr	r1, [r4, #72]
  46ab20:	e594c04c 	ldr	ip, [r4, #76]
  46ab24:	e28d3088 	add	r3, sp, #136	; 0x88
  46ab28:	e1d522b4 	ldrh	r2, [r5, #36]
  46ab2c:	e16384f8 	strd	r8, [r3, #-72]!
  46ab30:	e061c00c 	rsb	ip, r1, ip
  46ab34:	e8930003 	ldm	r3, {r0, r1}
  46ab38:	e1a0900d 	mov	r9, sp
  46ab3c:	e28d3038 	add	r3, sp, #56	; 0x38
  46ab40:	e1a0c24c 	asr	ip, ip, #4
  46ab44:	e58d6038 	str	r6, [sp, #56]
  46ab48:	e58d603c 	str	r6, [sp, #60]
  46ab4c:	e8890003 	stm	r9, {r0, r1}
  46ab50:	e15c0002 	cmp	ip, r2
  46ab54:	31a0100c 	movcc	r1, ip
  46ab58:	21a01002 	movcs	r1, r2
  46ab5c:	e1a0000a 	mov	r0, sl
  46ab60:	e893000c 	ldm	r3, {r2, r3}
  46ab64:	eb00951a 	bl	48ffd4 <_ZNSt6vectorIN6glitch5scene13CSceneManager27SDrawLayerDistanceNodeEntryENS0_4core10SAllocatorIS3_LNS0_6memory13E_MEMORY_HINTE0EEEE6resizeEjS3_>
  46ab68:	e594204c 	ldr	r2, [r4, #76]
  46ab6c:	e5943048 	ldr	r3, [r4, #72]
  46ab70:	e3a01001 	mov	r1, #1	; 0x1
  46ab74:	e5948050 	ldr	r8, [r4, #80]
  46ab78:	e0637002 	rsb	r7, r3, r2
  46ab7c:	e584110c 	str	r1, [r4, #268]
  46ab80:	e1580002 	cmp	r8, r2
  46ab84:	e1a07247 	asr	r7, r7, #4
  46ab88:	0a0001bb 	beq	46b27c <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0xc34>
  46ab8c:	e1520006 	cmp	r2, r6
  46ab90:	0a000004 	beq	46aba8 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x560>
  46ab94:	e5826000 	str	r6, [r2]
  46ab98:	ed82ab02 	vstr	d10, [r2, #8]
  46ab9c:	e5826004 	str	r6, [r2, #4]
  46aba0:	e594204c 	ldr	r2, [r4, #76]
  46aba4:	e5943048 	ldr	r3, [r4, #72]
  46aba8:	e2822010 	add	r2, r2, #16	; 0x10
  46abac:	e584204c 	str	r2, [r4, #76]
  46abb0:	e8930140 	ldm	r3, {r6, r8}
  46abb4:	e3560000 	cmp	r6, #0	; 0x0
  46abb8:	01a00006 	moveq	r0, r6
  46abbc:	0a000003 	beq	46abd0 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x588>
  46abc0:	e5963000 	ldr	r3, [r6]
  46abc4:	e1a00006 	mov	r0, r6
  46abc8:	e1a0e00f 	mov	lr, pc
  46abcc:	e593f0d8 	ldr	pc, [r3, #216]
  46abd0:	e59410b4 	ldr	r1, [r4, #180]
  46abd4:	e3570000 	cmp	r7, #0	; 0x0
  46abd8:	e59420b8 	ldr	r2, [r4, #184]
  46abdc:	e59430bc 	ldr	r3, [r4, #188]
  46abe0:	e58410a8 	str	r1, [r4, #168]
  46abe4:	e58420ac 	str	r2, [r4, #172]
  46abe8:	e58430b0 	str	r3, [r4, #176]
  46abec:	e58460b4 	str	r6, [r4, #180]
  46abf0:	e58480b8 	str	r8, [r4, #184]
  46abf4:	e58400bc 	str	r0, [r4, #188]
  46abf8:	0a000020 	beq	46ac80 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x638>
  46abfc:	e3a06000 	mov	r6, #0	; 0x0
  46ac00:	e1a0a005 	mov	sl, r5
  46ac04:	e5942048 	ldr	r2, [r4, #72]
  46ac08:	e2866001 	add	r6, r6, #1	; 0x1
  46ac0c:	e0823206 	add	r3, r2, r6, lsl #4
  46ac10:	e7925206 	ldr	r5, [r2, r6, lsl #4]
  46ac14:	e5938004 	ldr	r8, [r3, #4]
  46ac18:	e2550000 	subs	r0, r5, #0	; 0x0
  46ac1c:	01a0c005 	moveq	ip, r5
  46ac20:	0a000003 	beq	46ac34 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x5ec>
  46ac24:	e5953000 	ldr	r3, [r5]
  46ac28:	e1a0e00f 	mov	lr, pc
  46ac2c:	e593f0d8 	ldr	pc, [r3, #216]
  46ac30:	e1a0c000 	mov	ip, r0
  46ac34:	e59430b4 	ldr	r3, [r4, #180]
  46ac38:	e59420b8 	ldr	r2, [r4, #184]
  46ac3c:	e594e0bc 	ldr	lr, [r4, #188]
  46ac40:	e3530000 	cmp	r3, #0	; 0x0
  46ac44:	e1a00003 	mov	r0, r3
  46ac48:	e1a01002 	mov	r1, r2
  46ac4c:	e58450b4 	str	r5, [r4, #180]
  46ac50:	e584e0b0 	str	lr, [r4, #176]
  46ac54:	e58480b8 	str	r8, [r4, #184]
  46ac58:	e584c0bc 	str	ip, [r4, #188]
  46ac5c:	e58430a8 	str	r3, [r4, #168]
  46ac60:	e58420ac 	str	r2, [r4, #172]
  46ac64:	0a000002 	beq	46ac74 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x62c>
  46ac68:	e5933000 	ldr	r3, [r3]
  46ac6c:	e1a0e00f 	mov	lr, pc
  46ac70:	e593f02c 	ldr	pc, [r3, #44]
  46ac74:	e1560007 	cmp	r6, r7
  46ac78:	1affffe1 	bne	46ac04 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x5bc>
  46ac7c:	e1a0500a 	mov	r5, sl
  46ac80:	e594304c 	ldr	r3, [r4, #76]
  46ac84:	e5136010 	ldr	r6, [r3, #-16]
  46ac88:	e513700c 	ldr	r7, [r3, #-12]
  46ac8c:	e3560000 	cmp	r6, #0	; 0x0
  46ac90:	01a00006 	moveq	r0, r6
  46ac94:	0a000004 	beq	46acac <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x664>
  46ac98:	e5963000 	ldr	r3, [r6]
  46ac9c:	e1a00006 	mov	r0, r6
  46aca0:	e1a0e00f 	mov	lr, pc
  46aca4:	e593f0d8 	ldr	pc, [r3, #216]
  46aca8:	e594304c 	ldr	r3, [r4, #76]
  46acac:	e594c0b4 	ldr	ip, [r4, #180]
  46acb0:	e2433010 	sub	r3, r3, #16	; 0x10
  46acb4:	e59410b8 	ldr	r1, [r4, #184]
  46acb8:	e59420bc 	ldr	r2, [r4, #188]
  46acbc:	e584c0a8 	str	ip, [r4, #168]
  46acc0:	e58410ac 	str	r1, [r4, #172]
  46acc4:	e58420b0 	str	r2, [r4, #176]
  46acc8:	e58460b4 	str	r6, [r4, #180]
  46accc:	e584304c 	str	r3, [r4, #76]
  46acd0:	e58470b8 	str	r7, [r4, #184]
  46acd4:	e58400bc 	str	r0, [r4, #188]
  46acd8:	ebfceea3 	bl	3a676c <_ZN7DayTime3GetEv>
  46acdc:	e59d100c 	ldr	r1, [sp, #12]
  46ace0:	e5953000 	ldr	r3, [r5]
  46ace4:	e79b2001 	ldr	r2, [fp, r1]
  46ace8:	e3a01000 	mov	r1, #0	; 0x0
  46acec:	e5922000 	ldr	r2, [r2]
  46acf0:	e5900180 	ldr	r0, [r0, #384]
  46acf4:	e58d001c 	str	r0, [sp, #28]
  46acf8:	e1a00005 	mov	r0, r5
  46acfc:	e1a0e00f 	mov	lr, pc
  46ad00:	e593f100 	ldr	pc, [r3, #256]
  46ad04:	e5946078 	ldr	r6, [r4, #120]
  46ad08:	e594307c 	ldr	r3, [r4, #124]
  46ad0c:	e0663003 	rsb	r3, r6, r3
  46ad10:	e1a03243 	asr	r3, r3, #4
  46ad14:	e3530001 	cmp	r3, #1	; 0x1
  46ad18:	92842078 	addls	r2, r4, #120	; 0x78
  46ad1c:	91a01002 	movls	r1, r2
  46ad20:	958d2014 	strls	r2, [sp, #20]
  46ad24:	9a000007 	bls	46ad48 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x700>
  46ad28:	e2843078 	add	r3, r4, #120	; 0x78
  46ad2c:	e58d3014 	str	r3, [sp, #20]
  46ad30:	e1a00003 	mov	r0, r3
  46ad34:	eb0088e3 	bl	48d0c8 <_ZNKSt6vectorIN6glitch5scene13CSceneManager17SDefaultNodeEntryENS0_4core10SAllocatorIS3_LNS0_6memory13E_MEMORY_HINTE0EEEE4sizeEv>
  46ad38:	e1a01000 	mov	r1, r0
  46ad3c:	e1a00006 	mov	r0, r6
  46ad40:	eb0088e5 	bl	48d0dc <_ZN6glitch4core8heapsortINS_5scene13CSceneManager17SDefaultNodeEntryEEEvPT_i>
  46ad44:	e59d1014 	ldr	r1, [sp, #20]
  46ad48:	e1a00004 	mov	r0, r4
  46ad4c:	e3a02000 	mov	r2, #0	; 0x0
  46ad50:	eb00d45f 	bl	49fed4 <_ZN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyE6SBatchaSERKS5_+0x2434>
  46ad54:	e5943140 	ldr	r3, [r4, #320]
  46ad58:	e3530000 	cmp	r3, #0	; 0x0
  46ad5c:	0a000018 	beq	46adc4 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x77c>
  46ad60:	e59d800c 	ldr	r8, [sp, #12]
  46ad64:	e1a00005 	mov	r0, r5
  46ad68:	e5943028 	ldr	r3, [r4, #40]
  46ad6c:	e595c000 	ldr	ip, [r5]
  46ad70:	e79b2008 	ldr	r2, [fp, r8]
  46ad74:	e5d36028 	ldrb	r6, [r3, #40]
  46ad78:	e5921000 	ldr	r1, [r2]
  46ad7c:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  46ad80:	e1a0e00f 	mov	lr, pc
  46ad84:	e59cf100 	ldr	pc, [ip, #256]
  46ad88:	e5940140 	ldr	r0, [r4, #320]
  46ad8c:	e3500000 	cmp	r0, #0	; 0x0
  46ad90:	0a0002a8 	beq	46b838 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x11f0>
  46ad94:	e1a01004 	mov	r1, r4
  46ad98:	ebfffb65 	bl	469b34 <_ZN23CLowResCitySceneManager13drawAllLowResEPN6glitch5scene13CSceneManagerE>
  46ad9c:	e5943028 	ldr	r3, [r4, #40]
  46ada0:	e5c36028 	strb	r6, [r3, #40]
  46ada4:	e59430d8 	ldr	r3, [r4, #216]
  46ada8:	e3530000 	cmp	r3, #0	; 0x0
  46adac:	0a0002ab 	beq	46b860 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x1218>
  46adb0:	e1a00003 	mov	r0, r3
  46adb4:	e3a01000 	mov	r1, #0	; 0x0
  46adb8:	e5933000 	ldr	r3, [r3]
  46adbc:	e1a0e00f 	mov	lr, pc
  46adc0:	e593f010 	ldr	pc, [r3, #16]
  46adc4:	e59d900c 	ldr	r9, [sp, #12]
  46adc8:	e3a01000 	mov	r1, #0	; 0x0
  46adcc:	e5953000 	ldr	r3, [r5]
  46add0:	e1a00005 	mov	r0, r5
  46add4:	e79b2009 	ldr	r2, [fp, r9]
  46add8:	e5922000 	ldr	r2, [r2]
  46addc:	e1a0e00f 	mov	lr, pc
  46ade0:	e593f100 	ldr	pc, [r3, #256]
  46ade4:	e5943064 	ldr	r3, [r4, #100]
  46ade8:	e5941060 	ldr	r1, [r4, #96]
  46adec:	e3a02006 	mov	r2, #6	; 0x6
  46adf0:	e5946068 	ldr	r6, [r4, #104]
  46adf4:	e0617003 	rsb	r7, r1, r3
  46adf8:	e584210c 	str	r2, [r4, #268]
  46adfc:	e1560003 	cmp	r6, r3
  46ae00:	e1a071c7 	asr	r7, r7, #3
  46ae04:	0a0000de 	beq	46b184 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0xb3c>
  46ae08:	e3530000 	cmp	r3, #0	; 0x0
  46ae0c:	13a02000 	movne	r2, #0	; 0x0
  46ae10:	15832000 	strne	r2, [r3]
  46ae14:	15832004 	strne	r2, [r3, #4]
  46ae18:	15941060 	ldrne	r1, [r4, #96]
  46ae1c:	15943064 	ldrne	r3, [r4, #100]
  46ae20:	e2833008 	add	r3, r3, #8	; 0x8
  46ae24:	e5843064 	str	r3, [r4, #100]
  46ae28:	e5912000 	ldr	r2, [r1]
  46ae2c:	e3570000 	cmp	r7, #0	; 0x0
  46ae30:	e591c004 	ldr	ip, [r1, #4]
  46ae34:	e3a06000 	mov	r6, #0	; 0x0
  46ae38:	e59430b8 	ldr	r3, [r4, #184]
  46ae3c:	e594e0b4 	ldr	lr, [r4, #180]
  46ae40:	e59400bc 	ldr	r0, [r4, #188]
  46ae44:	e58430ac 	str	r3, [r4, #172]
  46ae48:	e1a0300c 	mov	r3, ip
  46ae4c:	e584e0a8 	str	lr, [r4, #168]
  46ae50:	01a0e002 	moveq	lr, r2
  46ae54:	e58400b0 	str	r0, [r4, #176]
  46ae58:	e58420b4 	str	r2, [r4, #180]
  46ae5c:	e584c0b8 	str	ip, [r4, #184]
  46ae60:	e58460bc 	str	r6, [r4, #188]
  46ae64:	0a000025 	beq	46af00 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x8b8>
  46ae68:	e1a08006 	mov	r8, r6
  46ae6c:	e1a09005 	mov	r9, r5
  46ae70:	ea00000a 	b	46aea0 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x858>
  46ae74:	e320f000 	nop	{0}
  46ae78:	00000000 	.word	0x00000000
  46ae7c:	00000000 	.word	0x00000000
  46ae80:	00003ec8 	.word	0x00003ec8
  46ae84:	0000350c 	.word	0x0000350c
  46ae88:	0000164c 	.word	0x0000164c
  46ae8c:	008bec18 	.word	0x008bec18
  46ae90:	42200000 	.word	0x42200000
  46ae94:	3e99999a 	.word	0x3e99999a
  46ae98:	e59420b4 	ldr	r2, [r4, #180]
  46ae9c:	e5941060 	ldr	r1, [r4, #96]
  46aea0:	e2866001 	add	r6, r6, #1	; 0x1
  46aea4:	e59450bc 	ldr	r5, [r4, #188]
  46aea8:	e1a0c003 	mov	ip, r3
  46aeac:	e3520000 	cmp	r2, #0	; 0x0
  46aeb0:	e081a186 	add	sl, r1, r6, lsl #3
  46aeb4:	e791e186 	ldr	lr, [r1, r6, lsl #3]
  46aeb8:	e1a01003 	mov	r1, r3
  46aebc:	e1a00002 	mov	r0, r2
  46aec0:	e59a3004 	ldr	r3, [sl, #4]
  46aec4:	e58450b0 	str	r5, [r4, #176]
  46aec8:	e58420a8 	str	r2, [r4, #168]
  46aecc:	e584c0ac 	str	ip, [r4, #172]
  46aed0:	e58430b8 	str	r3, [r4, #184]
  46aed4:	e584e0b4 	str	lr, [r4, #180]
  46aed8:	e58480bc 	str	r8, [r4, #188]
  46aedc:	0a000004 	beq	46aef4 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x8ac>
  46aee0:	e5923000 	ldr	r3, [r2]
  46aee4:	e1a0e00f 	mov	lr, pc
  46aee8:	e593f028 	ldr	pc, [r3, #40]
  46aeec:	e594e0b4 	ldr	lr, [r4, #180]
  46aef0:	e59430b8 	ldr	r3, [r4, #184]
  46aef4:	e1560007 	cmp	r6, r7
  46aef8:	1affffe6 	bne	46ae98 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x850>
  46aefc:	e1a05009 	mov	r5, r9
  46af00:	e5941064 	ldr	r1, [r4, #100]
  46af04:	e59d001c 	ldr	r0, [sp, #28]
  46af08:	e2412008 	sub	r2, r1, #8	; 0x8
  46af0c:	e594c0bc 	ldr	ip, [r4, #188]
  46af10:	e3500000 	cmp	r0, #0	; 0x0
  46af14:	e5110008 	ldr	r0, [r1, #-8]
  46af18:	e5921004 	ldr	r1, [r2, #4]
  46af1c:	e58430ac 	str	r3, [r4, #172]
  46af20:	e3a03000 	mov	r3, #0	; 0x0
  46af24:	e584e0a8 	str	lr, [r4, #168]
  46af28:	e584c0b0 	str	ip, [r4, #176]
  46af2c:	e58400b4 	str	r0, [r4, #180]
  46af30:	e58410b8 	str	r1, [r4, #184]
  46af34:	e58430bc 	str	r3, [r4, #188]
  46af38:	e5842064 	str	r2, [r4, #100]
  46af3c:	0a000009 	beq	46af68 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x920>
  46af40:	e59d1018 	ldr	r1, [sp, #24]
  46af44:	e79b3001 	ldr	r3, [fp, r1]
  46af48:	e5d33000 	ldrb	r3, [r3]
  46af4c:	e3530000 	cmp	r3, #0	; 0x0
  46af50:	1a000004 	bne	46af68 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x920>
  46af54:	e51f30dc 	ldr	r3, [pc, #-220]	; 46ae80 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x838>
  46af58:	e79b3003 	ldr	r3, [fp, r3]
  46af5c:	e5d31000 	ldrb	r1, [r3]
  46af60:	e3510000 	cmp	r1, #0	; 0x0
  46af64:	0a000149 	beq	46b490 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0xe48>
  46af68:	e59d1024 	ldr	r1, [sp, #36]
  46af6c:	e1a00004 	mov	r0, r4
  46af70:	eb00d58e 	bl	4a05b0 <_ZN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyE6SBatchaSERKS5_+0x2b10>
  46af74:	e59d2010 	ldr	r2, [sp, #16]
  46af78:	e5923000 	ldr	r3, [r2]
  46af7c:	e3530000 	cmp	r3, #0	; 0x0
  46af80:	0a00005b 	beq	46b0f4 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0xaac>
  46af84:	ebfe0c07 	bl	3edfa8 <_Z27getCurrentStreamedBatchMeshv>
  46af88:	e2806f83 	add	r6, r0, #524	; 0x20c
  46af8c:	e1a00006 	mov	r0, r6
  46af90:	eb1240ab 	bl	8fb244 <_ZN3glf5Mutex4LockEv>
  46af94:	e59d1010 	ldr	r1, [sp, #16]
  46af98:	e5913000 	ldr	r3, [r1]
  46af9c:	e3530000 	cmp	r3, #0	; 0x0
  46afa0:	0a00000b 	beq	46afd4 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x98c>
  46afa4:	e5940084 	ldr	r0, [r4, #132]
  46afa8:	e5943088 	ldr	r3, [r4, #136]
  46afac:	e0603003 	rsb	r3, r0, r3
  46afb0:	e1a03143 	asr	r3, r3, #2
  46afb4:	e0831083 	add	r1, r3, r3, lsl #1
  46afb8:	e0811201 	add	r1, r1, r1, lsl #4
  46afbc:	e0811401 	add	r1, r1, r1, lsl #8
  46afc0:	e0811801 	add	r1, r1, r1, lsl #16
  46afc4:	e0831101 	add	r1, r3, r1, lsl #2
  46afc8:	e3510001 	cmp	r1, #1	; 0x1
  46afcc:	9a000000 	bls	46afd4 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x98c>
  46afd0:	eb008f54 	bl	48ed28 <_ZN6glitch4core8heapsortINS_5scene13CSceneManager21STransparentNodeEntryEEEvPT_i>
  46afd4:	e2841084 	add	r1, r4, #132	; 0x84
  46afd8:	e1a00004 	mov	r0, r4
  46afdc:	eb00d573 	bl	4a05b0 <_ZN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyE6SBatchaSERKS5_+0x2b10>
  46afe0:	e1a00006 	mov	r0, r6
  46afe4:	eb12409e 	bl	8fb264 <_ZN3glf5Mutex6UnlockEv>
  46afe8:	ebfcf39f 	bl	3a7e6c <_ZN9GS3DStuff16GetBulletManagerEv>
  46afec:	e2506000 	subs	r6, r0, #0	; 0x0
  46aff0:	0a000008 	beq	46b018 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x9d0>
  46aff4:	e3a01000 	mov	r1, #0	; 0x0
  46aff8:	e5963000 	ldr	r3, [r6]
  46affc:	e1a0e00f 	mov	lr, pc
  46b000:	e593f010 	ldr	pc, [r3, #16]
  46b004:	e1a00006 	mov	r0, r6
  46b008:	e5963000 	ldr	r3, [r6]
  46b00c:	e3a01000 	mov	r1, #0	; 0x0
  46b010:	e1a0e00f 	mov	lr, pc
  46b014:	e593f028 	ldr	pc, [r3, #40]
  46b018:	eb025961 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  46b01c:	eb0263e5 	bl	503fb8 <_ZNK13CameraManager9getCameraEv>
  46b020:	ee181a10 	fmrs	r1, s16
  46b024:	e1a06000 	mov	r6, r0
  46b028:	e5903000 	ldr	r3, [r0]
  46b02c:	e1a0e00f 	mov	lr, pc
  46b030:	e593f128 	ldr	pc, [r3, #296]
  46b034:	ee181a90 	fmrs	r1, s17
  46b038:	e1a00006 	mov	r0, r6
  46b03c:	e5963000 	ldr	r3, [r6]
  46b040:	e1a0e00f 	mov	lr, pc
  46b044:	e593f12c 	ldr	pc, [r3, #300]
  46b048:	e59d200c 	ldr	r2, [sp, #12]
  46b04c:	e1a00005 	mov	r0, r5
  46b050:	e5953000 	ldr	r3, [r5]
  46b054:	e3a01000 	mov	r1, #0	; 0x0
  46b058:	e79b7002 	ldr	r7, [fp, r2]
  46b05c:	e5972000 	ldr	r2, [r7]
  46b060:	e1a0e00f 	mov	lr, pc
  46b064:	e593f100 	ldr	pc, [r3, #256]
  46b068:	e5963000 	ldr	r3, [r6]
  46b06c:	e3a01000 	mov	r1, #0	; 0x0
  46b070:	e1a00006 	mov	r0, r6
  46b074:	e1a0e00f 	mov	lr, pc
  46b078:	e593f010 	ldr	pc, [r3, #16]
  46b07c:	e3a01000 	mov	r1, #0	; 0x0
  46b080:	e5963000 	ldr	r3, [r6]
  46b084:	e1a00006 	mov	r0, r6
  46b088:	e1a0e00f 	mov	lr, pc
  46b08c:	e593f028 	ldr	pc, [r3, #40]
  46b090:	e1a00004 	mov	r0, r4
  46b094:	eb080ff4 	bl	66f06c <_ZN6glitch5scene13CSceneManager17clearDeletionListEv>
  46b098:	e3a03009 	mov	r3, #9	; 0x9
  46b09c:	e1a00005 	mov	r0, r5
  46b0a0:	e584310c 	str	r3, [r4, #268]
  46b0a4:	e3a01000 	mov	r1, #0	; 0x0
  46b0a8:	e5972000 	ldr	r2, [r7]
  46b0ac:	e5953000 	ldr	r3, [r5]
  46b0b0:	e1a0e00f 	mov	lr, pc
  46b0b4:	e593f100 	ldr	pc, [r3, #256]
  46b0b8:	e28dd08c 	add	sp, sp, #140	; 0x8c
  46b0bc:	ecbd8b06 	vldmia	sp!, {d8-d10}
  46b0c0:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  46b0c4:	e51f1248 	ldr	r1, [pc, #-584]	; 46ae84 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x83c>
  46b0c8:	ed1f8a90 	flds	s16, [pc, #-576]
  46b0cc:	e1a02001 	mov	r2, r1
  46b0d0:	e58d100c 	str	r1, [sp, #12]
  46b0d4:	eafffda3 	b	46a768 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x120>
  46b0d8:	ed5f6a93 	flds	s13, [pc, #-588]
  46b0dc:	ee377a26 	fadds	s14, s14, s13
  46b0e0:	eeb47a67 	fcmps	s14, s15
  46b0e4:	eef1fa10 	fmstat
  46b0e8:	ceb07a67 	fcpysgt	s14, s15
  46b0ec:	ed867a00 	fsts	s14, [r6]
  46b0f0:	eafffdab 	b	46a7a4 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x15c>
  46b0f4:	e51f7274 	ldr	r7, [pc, #-628]	; 46ae88 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x840>
  46b0f8:	e3a03001 	mov	r3, #1	; 0x1
  46b0fc:	e5c4313c 	strb	r3, [r4, #316]
  46b100:	e79b3007 	ldr	r3, [fp, r7]
  46b104:	e5d33000 	ldrb	r3, [r3]
  46b108:	e3530000 	cmp	r3, #0	; 0x0
  46b10c:	1a0001e7 	bne	46b8b0 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x1268>
  46b110:	e59d3020 	ldr	r3, [sp, #32]
  46b114:	e79b6003 	ldr	r6, [fp, r3]
  46b118:	e5963000 	ldr	r3, [r6]
  46b11c:	e3530000 	cmp	r3, #0	; 0x0
  46b120:	0a00021e 	beq	46b9a0 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x1358>
  46b124:	e1a00003 	mov	r0, r3
  46b128:	e3a01001 	mov	r1, #1	; 0x1
  46b12c:	e5933000 	ldr	r3, [r3]
  46b130:	e1a0e00f 	mov	lr, pc
  46b134:	e593f054 	ldr	pc, [r3, #84]
  46b138:	e5942078 	ldr	r2, [r4, #120]
  46b13c:	e59d8020 	ldr	r8, [sp, #32]
  46b140:	e1a00004 	mov	r0, r4
  46b144:	e5943000 	ldr	r3, [r4]
  46b148:	e584207c 	str	r2, [r4, #124]
  46b14c:	e79b1008 	ldr	r1, [fp, r8]
  46b150:	e1a0e00f 	mov	lr, pc
  46b154:	e593f02c 	ldr	pc, [r3, #44]
  46b158:	e59d0014 	ldr	r0, [sp, #20]
  46b15c:	eb0087d9 	bl	48d0c8 <_ZNKSt6vectorIN6glitch5scene13CSceneManager17SDefaultNodeEntryENS0_4core10SAllocatorIS3_LNS0_6memory13E_MEMORY_HINTE0EEEE4sizeEv>
  46b160:	e3500000 	cmp	r0, #0	; 0x0
  46b164:	1a0001dd 	bne	46b8e0 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x1298>
  46b168:	e79b3007 	ldr	r3, [fp, r7]
  46b16c:	e5d33000 	ldrb	r3, [r3]
  46b170:	e3530000 	cmp	r3, #0	; 0x0
  46b174:	1a0001d6 	bne	46b8d4 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x128c>
  46b178:	e3a03000 	mov	r3, #0	; 0x0
  46b17c:	e5c4313c 	strb	r3, [r4, #316]
  46b180:	eaffff7f 	b	46af84 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x93c>
  46b184:	e3570000 	cmp	r7, #0	; 0x0
  46b188:	03a02001 	moveq	r2, #1	; 0x1
  46b18c:	0a000199 	beq	46b7f8 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x11b0>
  46b190:	e1a02087 	lsl	r2, r7, #1
  46b194:	e1570002 	cmp	r7, r2
  46b198:	83e0320e 	mvnhi	r3, #-536870912	; 0xe0000000
  46b19c:	9a000195 	bls	46b7f8 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x11b0>
  46b1a0:	e1a09183 	lsl	r9, r3, #3
  46b1a4:	e3a01000 	mov	r1, #0	; 0x0
  46b1a8:	e1a00009 	mov	r0, r9
  46b1ac:	ebfc84bf 	bl	38c4b0 <_Z11GlitchAllocjN6glitch6memory13E_MEMORY_HINTE>
  46b1b0:	e1a08000 	mov	r8, r0
  46b1b4:	e0982187 	adds	r2, r8, r7, lsl #3
  46b1b8:	13a03000 	movne	r3, #0	; 0x0
  46b1bc:	15823004 	strne	r3, [r2, #4]
  46b1c0:	17883187 	strne	r3, [r8, r7, lsl #3]
  46b1c4:	e594c060 	ldr	ip, [r4, #96]
  46b1c8:	e156000c 	cmp	r6, ip
  46b1cc:	01a03008 	moveq	r3, r8
  46b1d0:	0a00000d 	beq	46b20c <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0xbc4>
  46b1d4:	e28c2008 	add	r2, ip, #8	; 0x8
  46b1d8:	e3a03000 	mov	r3, #0	; 0x0
  46b1dc:	e0622006 	rsb	r2, r2, r6
  46b1e0:	e3c22007 	bic	r2, r2, #7	; 0x7
  46b1e4:	e282e008 	add	lr, r2, #8	; 0x8
  46b1e8:	e0982003 	adds	r2, r8, r3
  46b1ec:	e08c1003 	add	r1, ip, r3
  46b1f0:	e2833008 	add	r3, r3, #8	; 0x8
  46b1f4:	18910003 	ldmne	r1, {r0, r1}
  46b1f8:	18820003 	stmne	r2, {r0, r1}
  46b1fc:	e153000e 	cmp	r3, lr
  46b200:	1afffff8 	bne	46b1e8 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0xba0>
  46b204:	e08c6003 	add	r6, ip, r3
  46b208:	e0883003 	add	r3, r8, r3
  46b20c:	e594c064 	ldr	ip, [r4, #100]
  46b210:	e283a008 	add	sl, r3, #8	; 0x8
  46b214:	e15c0006 	cmp	ip, r6
  46b218:	0a00000d 	beq	46b254 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0xc0c>
  46b21c:	e1a03006 	mov	r3, r6
  46b220:	e1a0200a 	mov	r2, sl
  46b224:	e3520000 	cmp	r2, #0	; 0x0
  46b228:	18930003 	ldmne	r3, {r0, r1}
  46b22c:	e2833008 	add	r3, r3, #8	; 0x8
  46b230:	18820003 	stmne	r2, {r0, r1}
  46b234:	e15c0003 	cmp	ip, r3
  46b238:	e2822008 	add	r2, r2, #8	; 0x8
  46b23c:	1afffff8 	bne	46b224 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0xbdc>
  46b240:	e2866008 	add	r6, r6, #8	; 0x8
  46b244:	e066300c 	rsb	r3, r6, ip
  46b248:	e3c33007 	bic	r3, r3, #7	; 0x7
  46b24c:	e2833008 	add	r3, r3, #8	; 0x8
  46b250:	e08aa003 	add	sl, sl, r3
  46b254:	e5940060 	ldr	r0, [r4, #96]
  46b258:	e3500000 	cmp	r0, #0	; 0x0
  46b25c:	0a000000 	beq	46b264 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0xc1c>
  46b260:	ebfc84a5 	bl	38c4fc <_Z10GlitchFreePv>
  46b264:	e0883009 	add	r3, r8, r9
  46b268:	e1a01008 	mov	r1, r8
  46b26c:	e584a064 	str	sl, [r4, #100]
  46b270:	e5843068 	str	r3, [r4, #104]
  46b274:	e5848060 	str	r8, [r4, #96]
  46b278:	eafffeea 	b	46ae28 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x7e0>
  46b27c:	e51f23f8 	ldr	r2, [pc, #-1016]	; 46ae8c <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x844>
  46b280:	e1a0000a 	mov	r0, sl
  46b284:	e08f2002 	add	r2, pc, r2
  46b288:	eb00a689 	bl	494cb4 <_ZNKSt6vectorIN6glitch5scene13CSceneManager27SDrawLayerDistanceNodeEntryENS0_4core10SAllocatorIS3_LNS0_6memory13E_MEMORY_HINTE0EEEE12_M_check_lenEjPKc>
  46b28c:	e594a048 	ldr	sl, [r4, #72]
  46b290:	e06aa008 	rsb	sl, sl, r8
  46b294:	e1a0a24a 	asr	sl, sl, #4
  46b298:	e3500000 	cmp	r0, #0	; 0x0
  46b29c:	01a06000 	moveq	r6, r0
  46b2a0:	058d6014 	streq	r6, [sp, #20]
  46b2a4:	1a0002df 	bne	46be28 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x17e0>
  46b2a8:	e096320a 	adds	r3, r6, sl, lsl #4
  46b2ac:	0a000004 	beq	46b2c4 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0xc7c>
  46b2b0:	ed9f7bbe 	vldr	d7, [pc, #760]	; 46b5b0 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0xf68>
  46b2b4:	e3a02000 	mov	r2, #0	; 0x0
  46b2b8:	e5832004 	str	r2, [r3, #4]
  46b2bc:	ed837b02 	vstr	d7, [r3, #8]
  46b2c0:	e786220a 	str	r2, [r6, sl, lsl #4]
  46b2c4:	e594a048 	ldr	sl, [r4, #72]
  46b2c8:	e158000a 	cmp	r8, sl
  46b2cc:	01a0e006 	moveq	lr, r6
  46b2d0:	0a00000d 	beq	46b30c <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0xcc4>
  46b2d4:	e28a3010 	add	r3, sl, #16	; 0x10
  46b2d8:	e3a0e000 	mov	lr, #0	; 0x0
  46b2dc:	e0638008 	rsb	r8, r3, r8
  46b2e0:	e3c8800f 	bic	r8, r8, #15	; 0xf
  46b2e4:	e2888010 	add	r8, r8, #16	; 0x10
  46b2e8:	e096c00e 	adds	ip, r6, lr
  46b2ec:	e08a300e 	add	r3, sl, lr
  46b2f0:	e28ee010 	add	lr, lr, #16	; 0x10
  46b2f4:	1893000f 	ldmne	r3, {r0, r1, r2, r3}
  46b2f8:	188c000f 	stmne	ip, {r0, r1, r2, r3}
  46b2fc:	e15e0008 	cmp	lr, r8
  46b300:	1afffff8 	bne	46b2e8 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0xca0>
  46b304:	e08a800e 	add	r8, sl, lr
  46b308:	e086e00e 	add	lr, r6, lr
  46b30c:	e594a04c 	ldr	sl, [r4, #76]
  46b310:	e28e9010 	add	r9, lr, #16	; 0x10
  46b314:	e158000a 	cmp	r8, sl
  46b318:	0a00000d 	beq	46b354 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0xd0c>
  46b31c:	e1a0c008 	mov	ip, r8
  46b320:	e1a0e009 	mov	lr, r9
  46b324:	e35e0000 	cmp	lr, #0	; 0x0
  46b328:	189c000f 	ldmne	ip, {r0, r1, r2, r3}
  46b32c:	e28cc010 	add	ip, ip, #16	; 0x10
  46b330:	188e000f 	stmne	lr, {r0, r1, r2, r3}
  46b334:	e15a000c 	cmp	sl, ip
  46b338:	e28ee010 	add	lr, lr, #16	; 0x10
  46b33c:	1afffff8 	bne	46b324 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0xcdc>
  46b340:	e2888010 	add	r8, r8, #16	; 0x10
  46b344:	e068300a 	rsb	r3, r8, sl
  46b348:	e3c3300f 	bic	r3, r3, #15	; 0xf
  46b34c:	e2833010 	add	r3, r3, #16	; 0x10
  46b350:	e0899003 	add	r9, r9, r3
  46b354:	e5940048 	ldr	r0, [r4, #72]
  46b358:	e3500000 	cmp	r0, #0	; 0x0
  46b35c:	0a000000 	beq	46b364 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0xd1c>
  46b360:	ebfc8465 	bl	38c4fc <_Z10GlitchFreePv>
  46b364:	e584904c 	str	r9, [r4, #76]
  46b368:	e1a03006 	mov	r3, r6
  46b36c:	e59de014 	ldr	lr, [sp, #20]
  46b370:	e5846048 	str	r6, [r4, #72]
  46b374:	e086200e 	add	r2, r6, lr
  46b378:	e5842050 	str	r2, [r4, #80]
  46b37c:	eafffe0b 	b	46abb0 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x568>
  46b380:	e3570000 	cmp	r7, #0	; 0x0
  46b384:	03a03001 	moveq	r3, #1	; 0x1
  46b388:	0a000122 	beq	46b818 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x11d0>
  46b38c:	e1a03087 	lsl	r3, r7, #1
  46b390:	e1570003 	cmp	r7, r3
  46b394:	83e0320e 	mvnhi	r3, #-536870912	; 0xe0000000
  46b398:	9a00011e 	bls	46b818 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x11d0>
  46b39c:	e1a09183 	lsl	r9, r3, #3
  46b3a0:	e3a01000 	mov	r1, #0	; 0x0
  46b3a4:	e1a00009 	mov	r0, r9
  46b3a8:	ebfc8440 	bl	38c4b0 <_Z11GlitchAllocjN6glitch6memory13E_MEMORY_HINTE>
  46b3ac:	e1a08000 	mov	r8, r0
  46b3b0:	e0982187 	adds	r2, r8, r7, lsl #3
  46b3b4:	13a03000 	movne	r3, #0	; 0x0
  46b3b8:	15823004 	strne	r3, [r2, #4]
  46b3bc:	17883187 	strne	r3, [r8, r7, lsl #3]
  46b3c0:	e594c03c 	ldr	ip, [r4, #60]
  46b3c4:	e156000c 	cmp	r6, ip
  46b3c8:	01a03008 	moveq	r3, r8
  46b3cc:	0a00000d 	beq	46b408 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0xdc0>
  46b3d0:	e28ce008 	add	lr, ip, #8	; 0x8
  46b3d4:	e3a03000 	mov	r3, #0	; 0x0
  46b3d8:	e06ee006 	rsb	lr, lr, r6
  46b3dc:	e3cee007 	bic	lr, lr, #7	; 0x7
  46b3e0:	e28ee008 	add	lr, lr, #8	; 0x8
  46b3e4:	e0982003 	adds	r2, r8, r3
  46b3e8:	e08c1003 	add	r1, ip, r3
  46b3ec:	e2833008 	add	r3, r3, #8	; 0x8
  46b3f0:	18910003 	ldmne	r1, {r0, r1}
  46b3f4:	18820003 	stmne	r2, {r0, r1}
  46b3f8:	e153000e 	cmp	r3, lr
  46b3fc:	1afffff8 	bne	46b3e4 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0xd9c>
  46b400:	e08c6003 	add	r6, ip, r3
  46b404:	e0883003 	add	r3, r8, r3
  46b408:	e594c040 	ldr	ip, [r4, #64]
  46b40c:	e283a008 	add	sl, r3, #8	; 0x8
  46b410:	e156000c 	cmp	r6, ip
  46b414:	0a00000d 	beq	46b450 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0xe08>
  46b418:	e1a02006 	mov	r2, r6
  46b41c:	e1a0300a 	mov	r3, sl
  46b420:	e3530000 	cmp	r3, #0	; 0x0
  46b424:	18920003 	ldmne	r2, {r0, r1}
  46b428:	e2822008 	add	r2, r2, #8	; 0x8
  46b42c:	18830003 	stmne	r3, {r0, r1}
  46b430:	e15c0002 	cmp	ip, r2
  46b434:	e2833008 	add	r3, r3, #8	; 0x8
  46b438:	1afffff8 	bne	46b420 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0xdd8>
  46b43c:	e2866008 	add	r6, r6, #8	; 0x8
  46b440:	e066300c 	rsb	r3, r6, ip
  46b444:	e3c33007 	bic	r3, r3, #7	; 0x7
  46b448:	e2833008 	add	r3, r3, #8	; 0x8
  46b44c:	e08aa003 	add	sl, sl, r3
  46b450:	e594003c 	ldr	r0, [r4, #60]
  46b454:	e3500000 	cmp	r0, #0	; 0x0
  46b458:	0a000000 	beq	46b460 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0xe18>
  46b45c:	ebfc8426 	bl	38c4fc <_Z10GlitchFreePv>
  46b460:	e0889009 	add	r9, r8, r9
  46b464:	e1a01008 	mov	r1, r8
  46b468:	e584a040 	str	sl, [r4, #64]
  46b46c:	e5849044 	str	r9, [r4, #68]
  46b470:	e584803c 	str	r8, [r4, #60]
  46b474:	eafffd52 	b	46a9c4 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x37c>
  46b478:	e5953000 	ldr	r3, [r5]
  46b47c:	e1a00005 	mov	r0, r5
  46b480:	e3a01003 	mov	r1, #3	; 0x3
  46b484:	e1a0e00f 	mov	lr, pc
  46b488:	e593f08c 	ldr	pc, [r3, #140]
  46b48c:	eafffd34 	b	46a964 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x31c>
  46b490:	e59d001c 	ldr	r0, [sp, #28]
  46b494:	e5903000 	ldr	r3, [r0]
  46b498:	e1a0e00f 	mov	lr, pc
  46b49c:	e593f028 	ldr	pc, [r3, #40]
  46b4a0:	eafffeb0 	b	46af68 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x920>
  46b4a4:	e59f010c 	ldr	r0, [pc, #268]	; 46b5b8 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0xf70>
  46b4a8:	e3a010a6 	mov	r1, #166	; 0xa6
  46b4ac:	e59f2108 	ldr	r2, [pc, #264]	; 46b5bc <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0xf74>
  46b4b0:	e59f3108 	ldr	r3, [pc, #264]	; 46b5c0 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0xf78>
  46b4b4:	e08f0000 	add	r0, pc, r0
  46b4b8:	e08f2002 	add	r2, pc, r2
  46b4bc:	e08f3003 	add	r3, pc, r3
  46b4c0:	ebfc17ae 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  46b4c4:	e59410d8 	ldr	r1, [r4, #216]
  46b4c8:	eafffc75 	b	46a6a4 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x5c>
  46b4cc:	e59f00f0 	ldr	r0, [pc, #240]	; 46b5c4 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0xf7c>
  46b4d0:	e3a010a6 	mov	r1, #166	; 0xa6
  46b4d4:	e59f20ec 	ldr	r2, [pc, #236]	; 46b5c8 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0xf80>
  46b4d8:	e59f30ec 	ldr	r3, [pc, #236]	; 46b5cc <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0xf84>
  46b4dc:	e08f0000 	add	r0, pc, r0
  46b4e0:	e08f2002 	add	r2, pc, r2
  46b4e4:	e08f3003 	add	r3, pc, r3
  46b4e8:	ebfc17a4 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  46b4ec:	e5963000 	ldr	r3, [r6]
  46b4f0:	eafffd05 	b	46a90c <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x2c4>
  46b4f4:	e59f00d4 	ldr	r0, [pc, #212]	; 46b5d0 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0xf88>
  46b4f8:	e3a010a6 	mov	r1, #166	; 0xa6
  46b4fc:	e59f20d0 	ldr	r2, [pc, #208]	; 46b5d4 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0xf8c>
  46b500:	e59f30d0 	ldr	r3, [pc, #208]	; 46b5d8 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0xf90>
  46b504:	e08f0000 	add	r0, pc, r0
  46b508:	e08f2002 	add	r2, pc, r2
  46b50c:	e08f3003 	add	r3, pc, r3
  46b510:	ebfc179a 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  46b514:	e59480d8 	ldr	r8, [r4, #216]
  46b518:	eafffca4 	b	46a7b0 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x168>
  46b51c:	e59f10b8 	ldr	r1, [pc, #184]	; 46b5dc <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0xf94>
  46b520:	e59d0028 	ldr	r0, [sp, #40]
  46b524:	e08f1001 	add	r1, pc, r1
  46b528:	eb072f19 	bl	637194 <_ZNK6glitch4core6detail15SIDedCollectionINS_5video19SShaderParameterDefEtLb0ENS3_6detail30globalmaterialparametermanager10SPropetiesENS6_12SValueTraitsEE5getIdEPKc>
  46b52c:	e1500008 	cmp	r0, r8
  46b530:	e1a06000 	mov	r6, r0
  46b534:	e18400b7 	strh	r0, [r4, r7]
  46b538:	0afffced 	beq	46a8f4 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x2ac>
  46b53c:	eafffcdc 	b	46a8b4 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x26c>
  46b540:	e59f1098 	ldr	r1, [pc, #152]	; 46b5e0 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0xf98>
  46b544:	e59d0028 	ldr	r0, [sp, #40]
  46b548:	e08f1001 	add	r1, pc, r1
  46b54c:	eb072f10 	bl	637194 <_ZNK6glitch4core6detail15SIDedCollectionINS_5video19SShaderParameterDefEtLb0ENS3_6detail30globalmaterialparametermanager10SPropetiesENS6_12SValueTraitsEE5getIdEPKc>
  46b550:	e1500008 	cmp	r0, r8
  46b554:	e1a06000 	mov	r6, r0
  46b558:	e18400b7 	strh	r0, [r4, r7]
  46b55c:	0afffccf 	beq	46a8a0 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x258>
  46b560:	eafffcbe 	b	46a860 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x218>
  46b564:	e5942084 	ldr	r2, [r4, #132]
  46b568:	e5946088 	ldr	r6, [r4, #136]
  46b56c:	e0623006 	rsb	r3, r2, r6
  46b570:	e1a03143 	asr	r3, r3, #2
  46b574:	e0831083 	add	r1, r3, r3, lsl #1
  46b578:	e0811201 	add	r1, r1, r1, lsl #4
  46b57c:	e0811401 	add	r1, r1, r1, lsl #8
  46b580:	e0811801 	add	r1, r1, r1, lsl #16
  46b584:	e0831101 	add	r1, r3, r1, lsl #2
  46b588:	e3510001 	cmp	r1, #1	; 0x1
  46b58c:	9a000003 	bls	46b5a0 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0xf58>
  46b590:	e1a00002 	mov	r0, r2
  46b594:	eb008de3 	bl	48ed28 <_ZN6glitch4core8heapsortINS_5scene13CSceneManager21STransparentNodeEntryEEEvPT_i>
  46b598:	e5942084 	ldr	r2, [r4, #132]
  46b59c:	e5946088 	ldr	r6, [r4, #136]
  46b5a0:	e5943144 	ldr	r3, [r4, #324]
  46b5a4:	e5843148 	str	r3, [r4, #328]
  46b5a8:	ea00001e 	b	46b628 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0xfe0>
  46b5ac:	e320f000 	nop	{0}
  46b5b0:	00000000 	.word	0x00000000
  46b5b4:	00000000 	.word	0x00000000
  46b5b8:	008be8e0 	.word	0x008be8e0
  46b5bc:	008ce220 	.word	0x008ce220
  46b5c0:	008be914 	.word	0x008be914
  46b5c4:	008be8b8 	.word	0x008be8b8
  46b5c8:	008ce020 	.word	0x008ce020
  46b5cc:	008be8ec 	.word	0x008be8ec
  46b5d0:	008be890 	.word	0x008be890
  46b5d4:	008ce1d0 	.word	0x008ce1d0
  46b5d8:	008be8c4 	.word	0x008be8c4
  46b5dc:	008cc8bc 	.word	0x008cc8bc
  46b5e0:	008cc89c 	.word	0x008cc89c
  46b5e4:	008be54c 	.word	0x008be54c
  46b5e8:	008ce2b8 	.word	0x008ce2b8
  46b5ec:	008be580 	.word	0x008be580
  46b5f0:	008be524 	.word	0x008be524
  46b5f4:	008cde64 	.word	0x008cde64
  46b5f8:	008be558 	.word	0x008be558
  46b5fc:	008be4fc 	.word	0x008be4fc
  46b600:	008cde3c 	.word	0x008cde3c
  46b604:	008be530 	.word	0x008be530
  46b608:	000019f8 	.word	0x000019f8
  46b60c:	000047e0 	.word	0x000047e0
  46b610:	008be3e4 	.word	0x008be3e4
  46b614:	008cdb4c 	.word	0x008cdb4c
  46b618:	008be418 	.word	0x008be418
  46b61c:	e5121008 	ldr	r1, [r2, #-8]
  46b620:	e3710096 	cmn	r1, #150	; 0x96
  46b624:	0a000003 	beq	46b638 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0xff0>
  46b628:	e1520006 	cmp	r2, r6
  46b62c:	e1a07002 	mov	r7, r2
  46b630:	e2822014 	add	r2, r2, #20	; 0x14
  46b634:	1afffff8 	bne	46b61c <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0xfd4>
  46b638:	e1560007 	cmp	r6, r7
  46b63c:	02843f51 	addeq	r3, r4, #324	; 0x144
  46b640:	058d3024 	streq	r3, [sp, #36]
  46b644:	0afffcce 	beq	46a984 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x33c>
  46b648:	e28d0088 	add	r0, sp, #136	; 0x88
  46b64c:	e28d107c 	add	r1, sp, #124	; 0x7c
  46b650:	e58d3084 	str	r3, [sp, #132]
  46b654:	e5206008 	str	r6, [r0, #-8]!
  46b658:	e58d707c 	str	r7, [sp, #124]
  46b65c:	eb00a501 	bl	494a68 <_ZN9__gnu_cxxmiIPN6glitch5scene13CSceneManager21STransparentNodeEntryESt6vectorIS4_NS1_4core10SAllocatorIS4_LNS1_6memory13E_MEMORY_HINTE0EEEEEENS_17__normal_iteratorIT_T0_E15difference_typeERKSG_SJ_>
  46b660:	e58d0014 	str	r0, [sp, #20]
  46b664:	e5943148 	ldr	r3, [r4, #328]
  46b668:	e594214c 	ldr	r2, [r4, #332]
  46b66c:	e0632002 	rsb	r2, r3, r2
  46b670:	e1a02142 	asr	r2, r2, #2
  46b674:	e0821082 	add	r1, r2, r2, lsl #1
  46b678:	e0811201 	add	r1, r1, r1, lsl #4
  46b67c:	e0811401 	add	r1, r1, r1, lsl #8
  46b680:	e0811801 	add	r1, r1, r1, lsl #16
  46b684:	e0822101 	add	r2, r2, r1, lsl #2
  46b688:	e1500002 	cmp	r0, r2
  46b68c:	8a00013d 	bhi	46bb88 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x1540>
  46b690:	e28d0088 	add	r0, sp, #136	; 0x88
  46b694:	e28d1084 	add	r1, sp, #132	; 0x84
  46b698:	e5203010 	str	r3, [r0, #-16]!
  46b69c:	eb00a4f1 	bl	494a68 <_ZN9__gnu_cxxmiIPN6glitch5scene13CSceneManager21STransparentNodeEntryESt6vectorIS4_NS1_4core10SAllocatorIS4_LNS1_6memory13E_MEMORY_HINTE0EEEEEENS_17__normal_iteratorIT_T0_E15difference_typeERKSG_SJ_>
  46b6a0:	e59d8014 	ldr	r8, [sp, #20]
  46b6a4:	e58d001c 	str	r0, [sp, #28]
  46b6a8:	e1580000 	cmp	r8, r0
  46b6ac:	e5948148 	ldr	r8, [r4, #328]
  46b6b0:	e58d8034 	str	r8, [sp, #52]
  46b6b4:	3a00016e 	bcc	46bc74 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x162c>
  46b6b8:	e0803100 	add	r3, r0, r0, lsl #2
  46b6bc:	e1a03103 	lsl	r3, r3, #2
  46b6c0:	e58d3030 	str	r3, [sp, #48]
  46b6c4:	e0879003 	add	r9, r7, r3
  46b6c8:	e1590006 	cmp	r9, r6
  46b6cc:	0a000019 	beq	46b738 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x10f0>
  46b6d0:	e2892014 	add	r2, r9, #20	; 0x14
  46b6d4:	e30c3ccd 	movw	r3, #52429	; 0xcccd
  46b6d8:	e0622006 	rsb	r2, r2, r6
  46b6dc:	e3403ccc 	movt	r3, #3276	; 0xccc
  46b6e0:	e1a06005 	mov	r6, r5
  46b6e4:	e3a0e000 	mov	lr, #0	; 0x0
  46b6e8:	e1a0a122 	lsr	sl, r2, #2
  46b6ec:	e1a05004 	mov	r5, r4
  46b6f0:	e00a0a93 	mul	sl, r3, sl
  46b6f4:	e3caa103 	bic	sl, sl, #-1073741824	; 0xc0000000
  46b6f8:	e28aa001 	add	sl, sl, #1	; 0x1
  46b6fc:	e08aa10a 	add	sl, sl, sl, lsl #2
  46b700:	e1a0a10a 	lsl	sl, sl, #2
  46b704:	e098400e 	adds	r4, r8, lr
  46b708:	e089c00e 	add	ip, r9, lr
  46b70c:	e28ee014 	add	lr, lr, #20	; 0x14
  46b710:	18bc000f 	ldmne	ip!, {r0, r1, r2, r3}
  46b714:	18a4000f 	stmiane	r4!, {r0, r1, r2, r3}
  46b718:	159c2000 	ldrne	r2, [ip]
  46b71c:	11a03004 	movne	r3, r4
  46b720:	15832000 	strne	r2, [r3]
  46b724:	e15e000a 	cmp	lr, sl
  46b728:	1afffff5 	bne	46b704 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x10bc>
  46b72c:	e1a04005 	mov	r4, r5
  46b730:	e1a05006 	mov	r5, r6
  46b734:	e5948148 	ldr	r8, [r4, #328]
  46b738:	e59d1014 	ldr	r1, [sp, #20]
  46b73c:	e284ef51 	add	lr, r4, #324	; 0x144
  46b740:	e59d301c 	ldr	r3, [sp, #28]
  46b744:	e58de024 	str	lr, [sp, #36]
  46b748:	e0632001 	rsb	r2, r3, r1
  46b74c:	e59d0084 	ldr	r0, [sp, #132]
  46b750:	e59d1034 	ldr	r1, [sp, #52]
  46b754:	e1a0300e 	mov	r3, lr
  46b758:	e0822102 	add	r2, r2, r2, lsl #2
  46b75c:	e0882102 	add	r2, r8, r2, lsl #2
  46b760:	e5842148 	str	r2, [r4, #328]
  46b764:	eb00a4c9 	bl	494a90 <_ZSt22__uninitialized_move_aIPN6glitch5scene13CSceneManager21STransparentNodeEntryES4_NS0_4core10SAllocatorIS3_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SB_SA_RT1_>
  46b768:	e59d2030 	ldr	r2, [sp, #48]
  46b76c:	e5943148 	ldr	r3, [r4, #328]
  46b770:	e1a01009 	mov	r1, r9
  46b774:	e1a00007 	mov	r0, r7
  46b778:	e0833002 	add	r3, r3, r2
  46b77c:	e5843148 	str	r3, [r4, #328]
  46b780:	e59d2084 	ldr	r2, [sp, #132]
  46b784:	eb00a4ff 	bl	494b88 <_ZSt4copyIN9__gnu_cxx17__normal_iteratorIPN6glitch5scene13CSceneManager21STransparentNodeEntryESt6vectorIS5_NS2_4core10SAllocatorIS5_LNS2_6memory13E_MEMORY_HINTE0EEEEEESE_ET0_T_SG_SF_>
  46b788:	e5949144 	ldr	r9, [r4, #324]
  46b78c:	e5946148 	ldr	r6, [r4, #328]
  46b790:	e0693006 	rsb	r3, r9, r6
  46b794:	e1a03143 	asr	r3, r3, #2
  46b798:	e0832083 	add	r2, r3, r3, lsl #1
  46b79c:	e0822202 	add	r2, r2, r2, lsl #4
  46b7a0:	e0822402 	add	r2, r2, r2, lsl #8
  46b7a4:	e0822802 	add	r2, r2, r2, lsl #16
  46b7a8:	e0833102 	add	r3, r3, r2, lsl #2
  46b7ac:	e3530000 	cmp	r3, #0	; 0x0
  46b7b0:	0afffc73 	beq	46a984 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x33c>
  46b7b4:	e5941144 	ldr	r1, [r4, #324]
  46b7b8:	e3a03000 	mov	r3, #0	; 0x0
  46b7bc:	e5940148 	ldr	r0, [r4, #328]
  46b7c0:	e5942088 	ldr	r2, [r4, #136]
  46b7c4:	e0610000 	rsb	r0, r1, r0
  46b7c8:	e1a00140 	asr	r0, r0, #2
  46b7cc:	e0801080 	add	r1, r0, r0, lsl #1
  46b7d0:	e0811201 	add	r1, r1, r1, lsl #4
  46b7d4:	e0811401 	add	r1, r1, r1, lsl #8
  46b7d8:	e0811801 	add	r1, r1, r1, lsl #16
  46b7dc:	e0801101 	add	r1, r0, r1, lsl #2
  46b7e0:	e2833001 	add	r3, r3, #1	; 0x1
  46b7e4:	e2422014 	sub	r2, r2, #20	; 0x14
  46b7e8:	e1530001 	cmp	r3, r1
  46b7ec:	3afffffb 	bcc	46b7e0 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x1198>
  46b7f0:	e5842088 	str	r2, [r4, #136]
  46b7f4:	eafffc62 	b	46a984 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x33c>
  46b7f8:	e3e0320e 	mvn	r3, #-536870912	; 0xe0000000
  46b7fc:	e1520003 	cmp	r2, r3
  46b800:	31a03002 	movcc	r3, r2
  46b804:	e3530000 	cmp	r3, #0	; 0x0
  46b808:	01a08003 	moveq	r8, r3
  46b80c:	01a09008 	moveq	r9, r8
  46b810:	0afffe67 	beq	46b1b4 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0xb6c>
  46b814:	eafffe61 	b	46b1a0 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0xb58>
  46b818:	e3e0220e 	mvn	r2, #-536870912	; 0xe0000000
  46b81c:	e1530002 	cmp	r3, r2
  46b820:	21a03002 	movcs	r3, r2
  46b824:	e3530000 	cmp	r3, #0	; 0x0
  46b828:	01a08003 	moveq	r8, r3
  46b82c:	01a09008 	moveq	r9, r8
  46b830:	0afffede 	beq	46b3b0 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0xd68>
  46b834:	eafffed8 	b	46b39c <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0xd54>
  46b838:	e51f025c 	ldr	r0, [pc, #-604]	; 46b5e4 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0xf9c>
  46b83c:	e3a010a6 	mov	r1, #166	; 0xa6
  46b840:	e51f2260 	ldr	r2, [pc, #-608]	; 46b5e8 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0xfa0>
  46b844:	e51f3260 	ldr	r3, [pc, #-608]	; 46b5ec <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0xfa4>
  46b848:	e08f0000 	add	r0, pc, r0
  46b84c:	e08f2002 	add	r2, pc, r2
  46b850:	e08f3003 	add	r3, pc, r3
  46b854:	ebfc16c9 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  46b858:	e5940140 	ldr	r0, [r4, #320]
  46b85c:	eafffd4c 	b	46ad94 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x74c>
  46b860:	e51f0278 	ldr	r0, [pc, #-632]	; 46b5f0 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0xfa8>
  46b864:	e3a010a6 	mov	r1, #166	; 0xa6
  46b868:	e51f227c 	ldr	r2, [pc, #-636]	; 46b5f4 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0xfac>
  46b86c:	e51f327c 	ldr	r3, [pc, #-636]	; 46b5f8 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0xfb0>
  46b870:	e08f0000 	add	r0, pc, r0
  46b874:	e08f2002 	add	r2, pc, r2
  46b878:	e08f3003 	add	r3, pc, r3
  46b87c:	ebfc16bf 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  46b880:	e59430d8 	ldr	r3, [r4, #216]
  46b884:	eafffd49 	b	46adb0 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x768>
  46b888:	e51f0294 	ldr	r0, [pc, #-660]	; 46b5fc <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0xfb4>
  46b88c:	e3a010a6 	mov	r1, #166	; 0xa6
  46b890:	e51f2298 	ldr	r2, [pc, #-664]	; 46b600 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0xfb8>
  46b894:	e51f3298 	ldr	r3, [pc, #-664]	; 46b604 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0xfbc>
  46b898:	e08f0000 	add	r0, pc, r0
  46b89c:	e08f2002 	add	r2, pc, r2
  46b8a0:	e08f3003 	add	r3, pc, r3
  46b8a4:	ebfc16b5 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  46b8a8:	e59410d8 	ldr	r1, [r4, #216]
  46b8ac:	eafffbde 	b	46a82c <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x1e4>
  46b8b0:	e28400d8 	add	r0, r4, #216	; 0xd8
  46b8b4:	eb0083bf 	bl	48c7b8 <_ZNK5boost13intrusive_ptrIN6glitch5scene16ICameraSceneNodeEEptEv>
  46b8b8:	ee191a10 	fmrs	r1, s18
  46b8bc:	e5903000 	ldr	r3, [r0]
  46b8c0:	e1a0e00f 	mov	lr, pc
  46b8c4:	e593f12c 	ldr	pc, [r3, #300]
  46b8c8:	e59400d8 	ldr	r0, [r4, #216]
  46b8cc:	eb08571f 	bl	681550 <_ZN6glitch5scene16CCameraSceneNode19recalculateMatricesEv>
  46b8d0:	eafffe0e 	b	46b110 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0xac8>
  46b8d4:	e59400d8 	ldr	r0, [r4, #216]
  46b8d8:	eb08571c 	bl	681550 <_ZN6glitch5scene16CCameraSceneNode19recalculateMatricesEv>
  46b8dc:	eafffe25 	b	46b178 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0xb30>
  46b8e0:	e59d0014 	ldr	r0, [sp, #20]
  46b8e4:	eb0085f7 	bl	48d0c8 <_ZNKSt6vectorIN6glitch5scene13CSceneManager17SDefaultNodeEntryENS0_4core10SAllocatorIS3_LNS0_6memory13E_MEMORY_HINTE0EEEE4sizeEv>
  46b8e8:	e3500001 	cmp	r0, #1	; 0x1
  46b8ec:	9a000005 	bls	46b908 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x12c0>
  46b8f0:	e59d0014 	ldr	r0, [sp, #20]
  46b8f4:	e5946078 	ldr	r6, [r4, #120]
  46b8f8:	eb0085f2 	bl	48d0c8 <_ZNKSt6vectorIN6glitch5scene13CSceneManager17SDefaultNodeEntryENS0_4core10SAllocatorIS3_LNS0_6memory13E_MEMORY_HINTE0EEEE4sizeEv>
  46b8fc:	e1a01000 	mov	r1, r0
  46b900:	e1a00006 	mov	r0, r6
  46b904:	eb0085f4 	bl	48d0dc <_ZN6glitch4core8heapsortINS_5scene13CSceneManager17SDefaultNodeEntryEEEvPT_i>
  46b908:	e51f8308 	ldr	r8, [pc, #-776]	; 46b608 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0xfc0>
  46b90c:	e79b3008 	ldr	r3, [fp, r8]
  46b910:	e5933000 	ldr	r3, [r3]
  46b914:	e5d3310a 	ldrb	r3, [r3, #266]
  46b918:	e3530000 	cmp	r3, #0	; 0x0
  46b91c:	0a00000e 	beq	46b95c <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x1314>
  46b920:	e79b3007 	ldr	r3, [fp, r7]
  46b924:	e5d33000 	ldrb	r3, [r3]
  46b928:	e3530000 	cmp	r3, #0	; 0x0
  46b92c:	1a0000e9 	bne	46bcd8 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x1690>
  46b930:	e1a00004 	mov	r0, r4
  46b934:	e3a02000 	mov	r2, #0	; 0x0
  46b938:	e59d1014 	ldr	r1, [sp, #20]
  46b93c:	eb00d164 	bl	49fed4 <_ZN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyE6SBatchaSERKS5_+0x2434>
  46b940:	e51f233c 	ldr	r2, [pc, #-828]	; 46b60c <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0xfc4>
  46b944:	e3073b18 	movw	r3, #31512	; 0x7b18
  46b948:	e3403001 	movt	r3, #1	; 0x1
  46b94c:	e79b2002 	ldr	r2, [fp, r2]
  46b950:	e5922000 	ldr	r2, [r2]
  46b954:	e7920003 	ldr	r0, [r2, r3]
  46b958:	eb02839b 	bl	50c7cc <_ZN11PostEffects24UpdateHDWaterFrameBufferEv>
  46b95c:	e79b3007 	ldr	r3, [fp, r7]
  46b960:	e5d33000 	ldrb	r3, [r3]
  46b964:	e3530000 	cmp	r3, #0	; 0x0
  46b968:	1a000016 	bne	46b9c8 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x1380>
  46b96c:	e1a00004 	mov	r0, r4
  46b970:	e59d1014 	ldr	r1, [sp, #20]
  46b974:	e3a02000 	mov	r2, #0	; 0x0
  46b978:	eb00d155 	bl	49fed4 <_ZN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyE6SBatchaSERKS5_+0x2434>
  46b97c:	e79b3008 	ldr	r3, [fp, r8]
  46b980:	e5933000 	ldr	r3, [r3]
  46b984:	e5d3310a 	ldrb	r3, [r3, #266]
  46b988:	e3530000 	cmp	r3, #0	; 0x0
  46b98c:	0afffdf5 	beq	46b168 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0xb20>
  46b990:	e59d0014 	ldr	r0, [sp, #20]
  46b994:	e3a01001 	mov	r1, #1	; 0x1
  46b998:	eb0091f5 	bl	490174 <_Z12setTechniqueISt6vectorIN6glitch5scene13CSceneManager17SDefaultNodeEntryENS1_4core10SAllocatorIS4_LNS1_6memory13E_MEMORY_HINTE0EEEEEvRT_h>
  46b99c:	eafffdf1 	b	46b168 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0xb20>
  46b9a0:	e51f0398 	ldr	r0, [pc, #-920]	; 46b610 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0xfc8>
  46b9a4:	e3a010a6 	mov	r1, #166	; 0xa6
  46b9a8:	e51f239c 	ldr	r2, [pc, #-924]	; 46b614 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0xfcc>
  46b9ac:	e51f339c 	ldr	r3, [pc, #-924]	; 46b618 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0xfd0>
  46b9b0:	e08f0000 	add	r0, pc, r0
  46b9b4:	e08f2002 	add	r2, pc, r2
  46b9b8:	e08f3003 	add	r3, pc, r3
  46b9bc:	ebfc166f 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  46b9c0:	e5963000 	ldr	r3, [r6]
  46b9c4:	eafffdd6 	b	46b124 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0xadc>
  46b9c8:	e284a0d8 	add	sl, r4, #216	; 0xd8
  46b9cc:	e1a0000a 	mov	r0, sl
  46b9d0:	eb008378 	bl	48c7b8 <_ZNK5boost13intrusive_ptrIN6glitch5scene16ICameraSceneNodeEEptEv>
  46b9d4:	ee181a90 	fmrs	r1, s17
  46b9d8:	e5903000 	ldr	r3, [r0]
  46b9dc:	e1a0e00f 	mov	lr, pc
  46b9e0:	e593f128 	ldr	pc, [r3, #296]
  46b9e4:	e1a0000a 	mov	r0, sl
  46b9e8:	eb008372 	bl	48c7b8 <_ZNK5boost13intrusive_ptrIN6glitch5scene16ICameraSceneNodeEEptEv>
  46b9ec:	ee191a10 	fmrs	r1, s18
  46b9f0:	e5903000 	ldr	r3, [r0]
  46b9f4:	e1a0e00f 	mov	lr, pc
  46b9f8:	e593f12c 	ldr	pc, [r3, #300]
  46b9fc:	e59d000c 	ldr	r0, [sp, #12]
  46ba00:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  46ba04:	e5953000 	ldr	r3, [r5]
  46ba08:	e79b6000 	ldr	r6, [fp, r0]
  46ba0c:	e1a00005 	mov	r0, r5
  46ba10:	e5961000 	ldr	r1, [r6]
  46ba14:	e1a0e00f 	mov	lr, pc
  46ba18:	e593f100 	ldr	pc, [r3, #256]
  46ba1c:	ed9f7aed 	flds	s14, [pc, #948]
  46ba20:	ee387ac7 	fsubs	s14, s17, s14
  46ba24:	edd67a00 	flds	s15, [r6]
  46ba28:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  46ba2c:	e5953000 	ldr	r3, [r5]
  46ba30:	e1a00005 	mov	r0, r5
  46ba34:	eec86a89 	fdivs	s13, s17, s18
  46ba38:	ee877a09 	fdivs	s14, s14, s18
  46ba3c:	ee367ac7 	fsubs	s14, s13, s14
  46ba40:	eddd6a0b 	flds	s13, [sp, #44]
  46ba44:	ee467a87 	fmacs	s15, s13, s14
  46ba48:	ee171a90 	fmrs	r1, s15
  46ba4c:	e1a0e00f 	mov	lr, pc
  46ba50:	e593f100 	ldr	pc, [r3, #256]
  46ba54:	e1a0000a 	mov	r0, sl
  46ba58:	eb008356 	bl	48c7b8 <_ZNK5boost13intrusive_ptrIN6glitch5scene16ICameraSceneNodeEEptEv>
  46ba5c:	e3a01000 	mov	r1, #0	; 0x0
  46ba60:	e5903000 	ldr	r3, [r0]
  46ba64:	e1a0e00f 	mov	lr, pc
  46ba68:	e593f028 	ldr	pc, [r3, #40]
  46ba6c:	e79b3008 	ldr	r3, [fp, r8]
  46ba70:	e5933000 	ldr	r3, [r3]
  46ba74:	e5d3610f 	ldrb	r6, [r3, #271]
  46ba78:	e3560000 	cmp	r6, #0	; 0x0
  46ba7c:	0a0000d8 	beq	46bde4 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x179c>
  46ba80:	e3a03f5a 	mov	r3, #360	; 0x168
  46ba84:	e30f9fff 	movw	r9, #65535	; 0xffff
  46ba88:	e19460b3 	ldrh	r6, [r4, r3]
  46ba8c:	e1560009 	cmp	r6, r9
  46ba90:	0a0000ee 	beq	46be50 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x1808>
  46ba94:	eef77a00 	fconsts	s15, #112
  46ba98:	e79b3008 	ldr	r3, [fp, r8]
  46ba9c:	e28d9060 	add	r9, sp, #96	; 0x60
  46baa0:	e1a0100a 	mov	r1, sl
  46baa4:	e1a00009 	mov	r0, r9
  46baa8:	e5933000 	ldr	r3, [r3]
  46baac:	ed937a46 	flds	s14, [r3, #280]
  46bab0:	e3a03001 	mov	r3, #1	; 0x1
  46bab4:	e58d3000 	str	r3, [sp]
  46bab8:	ee377ac7 	fsubs	s14, s15, s14
  46babc:	ee173a90 	fmrs	r3, s15
  46bac0:	ee172a10 	fmrs	r2, s14
  46bac4:	ebfff747 	bl	4697e8 <_Z21ComputeFadeParametersRKN5boost13intrusive_ptrIN6glitch5scene16ICameraSceneNodeEEEffb>
  46bac8:	e59d0028 	ldr	r0, [sp, #40]
  46bacc:	e1a01006 	mov	r1, r6
  46bad0:	e1a03009 	mov	r3, r9
  46bad4:	e3a02000 	mov	r2, #0	; 0x0
  46bad8:	eb073f39 	bl	63b7c4 <_ZN6glitch5video6detail19IMaterialParametersINS0_31CGlobalMaterialParameterManagerENS1_30globalmaterialparametermanager10SEmptyBaseEE12setParameterINS_4core8vector2dIfEEEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSE_>
  46badc:	e79b3008 	ldr	r3, [fp, r8]
  46bae0:	e59d0014 	ldr	r0, [sp, #20]
  46bae4:	e5933000 	ldr	r3, [r3]
  46bae8:	e5d3610a 	ldrb	r6, [r3, #266]
  46baec:	e3560000 	cmp	r6, #0	; 0x0
  46baf0:	03a01003 	moveq	r1, #3	; 0x3
  46baf4:	13a01004 	movne	r1, #4	; 0x4
  46baf8:	13a06002 	movne	r6, #2	; 0x2
  46bafc:	eb00919c 	bl	490174 <_Z12setTechniqueISt6vectorIN6glitch5scene13CSceneManager17SDefaultNodeEntryENS1_4core10SAllocatorIS4_LNS1_6memory13E_MEMORY_HINTE0EEEEEvRT_h>
  46bb00:	e1a00004 	mov	r0, r4
  46bb04:	e59d1014 	ldr	r1, [sp, #20]
  46bb08:	e3a02000 	mov	r2, #0	; 0x0
  46bb0c:	eb00d0f0 	bl	49fed4 <_ZN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyE6SBatchaSERKS5_+0x2434>
  46bb10:	e59d0014 	ldr	r0, [sp, #20]
  46bb14:	e1a01006 	mov	r1, r6
  46bb18:	eb009195 	bl	490174 <_Z12setTechniqueISt6vectorIN6glitch5scene13CSceneManager17SDefaultNodeEntryENS1_4core10SAllocatorIS4_LNS1_6memory13E_MEMORY_HINTE0EEEEEvRT_h>
  46bb1c:	e1a0000a 	mov	r0, sl
  46bb20:	eb008324 	bl	48c7b8 <_ZNK5boost13intrusive_ptrIN6glitch5scene16ICameraSceneNodeEEptEv>
  46bb24:	ee181a10 	fmrs	r1, s16
  46bb28:	e5903000 	ldr	r3, [r0]
  46bb2c:	e1a0e00f 	mov	lr, pc
  46bb30:	e593f128 	ldr	pc, [r3, #296]
  46bb34:	e1a0000a 	mov	r0, sl
  46bb38:	eb00831e 	bl	48c7b8 <_ZNK5boost13intrusive_ptrIN6glitch5scene16ICameraSceneNodeEEptEv>
  46bb3c:	ee181a90 	fmrs	r1, s17
  46bb40:	e5903000 	ldr	r3, [r0]
  46bb44:	e1a0e00f 	mov	lr, pc
  46bb48:	e593f12c 	ldr	pc, [r3, #300]
  46bb4c:	e59d000c 	ldr	r0, [sp, #12]
  46bb50:	e5953000 	ldr	r3, [r5]
  46bb54:	e3a01000 	mov	r1, #0	; 0x0
  46bb58:	e79b2000 	ldr	r2, [fp, r0]
  46bb5c:	e1a00005 	mov	r0, r5
  46bb60:	e5922000 	ldr	r2, [r2]
  46bb64:	e1a0e00f 	mov	lr, pc
  46bb68:	e593f100 	ldr	pc, [r3, #256]
  46bb6c:	e1a0000a 	mov	r0, sl
  46bb70:	eb008310 	bl	48c7b8 <_ZNK5boost13intrusive_ptrIN6glitch5scene16ICameraSceneNodeEEptEv>
  46bb74:	e3a01000 	mov	r1, #0	; 0x0
  46bb78:	e5903000 	ldr	r3, [r0]
  46bb7c:	e1a0e00f 	mov	lr, pc
  46bb80:	e593f028 	ldr	pc, [r3, #40]
  46bb84:	eaffff78 	b	46b96c <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x1324>
  46bb88:	e59f224c 	ldr	r2, [pc, #588]	; 46bddc <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x1794>
  46bb8c:	e2843f51 	add	r3, r4, #324	; 0x144
  46bb90:	e1a01000 	mov	r1, r0
  46bb94:	e1a00003 	mov	r0, r3
  46bb98:	e08f2002 	add	r2, pc, r2
  46bb9c:	e58d3024 	str	r3, [sp, #36]
  46bba0:	eb00a414 	bl	494bf8 <_ZNKSt6vectorIN6glitch5scene13CSceneManager21STransparentNodeEntryENS0_4core10SAllocatorIS3_LNS0_6memory13E_MEMORY_HINTE0EEEE12_M_check_lenEjPKc>
  46bba4:	e3500000 	cmp	r0, #0	; 0x0
  46bba8:	e58d0014 	str	r0, [sp, #20]
  46bbac:	1a000097 	bne	46be10 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x17c8>
  46bbb0:	e1a09000 	mov	r9, r0
  46bbb4:	e59d3024 	ldr	r3, [sp, #36]
  46bbb8:	e1a02009 	mov	r2, r9
  46bbbc:	e5940144 	ldr	r0, [r4, #324]
  46bbc0:	e59d1084 	ldr	r1, [sp, #132]
  46bbc4:	e3a0a014 	mov	sl, #20	; 0x14
  46bbc8:	eb00a3b0 	bl	494a90 <_ZSt22__uninitialized_move_aIPN6glitch5scene13CSceneManager21STransparentNodeEntryES4_NS0_4core10SAllocatorIS3_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SB_SA_RT1_>
  46bbcc:	e2873014 	add	r3, r7, #20	; 0x14
  46bbd0:	e0633006 	rsb	r3, r3, r6
  46bbd4:	e30c2ccd 	movw	r2, #52429	; 0xcccd
  46bbd8:	e3402ccc 	movt	r2, #3276	; 0xccc
  46bbdc:	e1a06005 	mov	r6, r5
  46bbe0:	e1a03123 	lsr	r3, r3, #2
  46bbe4:	e3a0e000 	mov	lr, #0	; 0x0
  46bbe8:	e1a05004 	mov	r5, r4
  46bbec:	e0030392 	mul	r3, r2, r3
  46bbf0:	e3c33103 	bic	r3, r3, #-1073741824	; 0xc0000000
  46bbf4:	e2833001 	add	r3, r3, #1	; 0x1
  46bbf8:	e00a039a 	mul	sl, sl, r3
  46bbfc:	e1a08000 	mov	r8, r0
  46bc00:	e098400e 	adds	r4, r8, lr
  46bc04:	e087c00e 	add	ip, r7, lr
  46bc08:	e28ee014 	add	lr, lr, #20	; 0x14
  46bc0c:	18bc000f 	ldmne	ip!, {r0, r1, r2, r3}
  46bc10:	18a4000f 	stmiane	r4!, {r0, r1, r2, r3}
  46bc14:	159c2000 	ldrne	r2, [ip]
  46bc18:	11a03004 	movne	r3, r4
  46bc1c:	15832000 	strne	r2, [r3]
  46bc20:	e15e000a 	cmp	lr, sl
  46bc24:	1afffff5 	bne	46bc00 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x15b8>
  46bc28:	e1a04005 	mov	r4, r5
  46bc2c:	e088200e 	add	r2, r8, lr
  46bc30:	e59d0084 	ldr	r0, [sp, #132]
  46bc34:	e1a05006 	mov	r5, r6
  46bc38:	e5941148 	ldr	r1, [r4, #328]
  46bc3c:	e59d3024 	ldr	r3, [sp, #36]
  46bc40:	eb00a392 	bl	494a90 <_ZSt22__uninitialized_move_aIPN6glitch5scene13CSceneManager21STransparentNodeEntryES4_NS0_4core10SAllocatorIS3_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SB_SA_RT1_>
  46bc44:	e1a06000 	mov	r6, r0
  46bc48:	e5940144 	ldr	r0, [r4, #324]
  46bc4c:	e3500000 	cmp	r0, #0	; 0x0
  46bc50:	0a000000 	beq	46bc58 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x1610>
  46bc54:	ebfc8228 	bl	38c4fc <_Z10GlitchFreePv>
  46bc58:	e59de014 	ldr	lr, [sp, #20]
  46bc5c:	e5849144 	str	r9, [r4, #324]
  46bc60:	e5846148 	str	r6, [r4, #328]
  46bc64:	e08e310e 	add	r3, lr, lr, lsl #2
  46bc68:	e0893103 	add	r3, r9, r3, lsl #2
  46bc6c:	e584314c 	str	r3, [r4, #332]
  46bc70:	eafffec6 	b	46b790 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x1148>
  46bc74:	e59de014 	ldr	lr, [sp, #20]
  46bc78:	e3a02014 	mov	r2, #20	; 0x14
  46bc7c:	e2849f51 	add	r9, r4, #324	; 0x144
  46bc80:	e58d9024 	str	r9, [sp, #36]
  46bc84:	e1a03009 	mov	r3, r9
  46bc88:	e1a01008 	mov	r1, r8
  46bc8c:	e0090e92 	mul	r9, r2, lr
  46bc90:	e1a02008 	mov	r2, r8
  46bc94:	e069a008 	rsb	sl, r9, r8
  46bc98:	e1a0000a 	mov	r0, sl
  46bc9c:	eb00a37b 	bl	494a90 <_ZSt22__uninitialized_move_aIPN6glitch5scene13CSceneManager21STransparentNodeEntryES4_NS0_4core10SAllocatorIS3_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SB_SA_RT1_>
  46bca0:	e5943148 	ldr	r3, [r4, #328]
  46bca4:	e1a02008 	mov	r2, r8
  46bca8:	e1a0100a 	mov	r1, sl
  46bcac:	e0833009 	add	r3, r3, r9
  46bcb0:	e5843148 	str	r3, [r4, #328]
  46bcb4:	e59d0084 	ldr	r0, [sp, #132]
  46bcb8:	eb00a392 	bl	494b08 <_ZSt13copy_backwardIPN6glitch5scene13CSceneManager21STransparentNodeEntryES4_ET0_T_S6_S5_>
  46bcbc:	e1a01006 	mov	r1, r6
  46bcc0:	e1a00007 	mov	r0, r7
  46bcc4:	e59d2084 	ldr	r2, [sp, #132]
  46bcc8:	eb00a3ae 	bl	494b88 <_ZSt4copyIN9__gnu_cxx17__normal_iteratorIPN6glitch5scene13CSceneManager21STransparentNodeEntryESt6vectorIS5_NS2_4core10SAllocatorIS5_LNS2_6memory13E_MEMORY_HINTE0EEEEEESE_ET0_T_SG_SF_>
  46bccc:	e5949144 	ldr	r9, [r4, #324]
  46bcd0:	e5946148 	ldr	r6, [r4, #328]
  46bcd4:	eafffead 	b	46b790 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x1148>
  46bcd8:	e28460d8 	add	r6, r4, #216	; 0xd8
  46bcdc:	e1a00006 	mov	r0, r6
  46bce0:	eb0082b4 	bl	48c7b8 <_ZNK5boost13intrusive_ptrIN6glitch5scene16ICameraSceneNodeEEptEv>
  46bce4:	ee181a90 	fmrs	r1, s17
  46bce8:	e5903000 	ldr	r3, [r0]
  46bcec:	e1a0e00f 	mov	lr, pc
  46bcf0:	e593f128 	ldr	pc, [r3, #296]
  46bcf4:	e1a00006 	mov	r0, r6
  46bcf8:	eb0082ae 	bl	48c7b8 <_ZNK5boost13intrusive_ptrIN6glitch5scene16ICameraSceneNodeEEptEv>
  46bcfc:	ee191a10 	fmrs	r1, s18
  46bd00:	e5903000 	ldr	r3, [r0]
  46bd04:	e1a0e00f 	mov	lr, pc
  46bd08:	e593f12c 	ldr	pc, [r3, #300]
  46bd0c:	eddf7a31 	flds	s15, [pc, #196]
  46bd10:	ee787ae7 	fsubs	s15, s17, s15
  46bd14:	e59d900c 	ldr	r9, [sp, #12]
  46bd18:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  46bd1c:	e5953000 	ldr	r3, [r5]
  46bd20:	e1a00005 	mov	r0, r5
  46bd24:	e79ba009 	ldr	sl, [fp, r9]
  46bd28:	ed9a7a00 	flds	s14, [sl]
  46bd2c:	eec86a89 	fdivs	s13, s17, s18
  46bd30:	eec77a89 	fdivs	s15, s15, s18
  46bd34:	ee767ae7 	fsubs	s15, s13, s15
  46bd38:	eddd6a0b 	flds	s13, [sp, #44]
  46bd3c:	ee067ae7 	fnmacs	s14, s13, s15
  46bd40:	ee171a10 	fmrs	r1, s14
  46bd44:	e1a0e00f 	mov	lr, pc
  46bd48:	e593f100 	ldr	pc, [r3, #256]
  46bd4c:	e1a00006 	mov	r0, r6
  46bd50:	eb008298 	bl	48c7b8 <_ZNK5boost13intrusive_ptrIN6glitch5scene16ICameraSceneNodeEEptEv>
  46bd54:	e3a01000 	mov	r1, #0	; 0x0
  46bd58:	e5903000 	ldr	r3, [r0]
  46bd5c:	e1a0e00f 	mov	lr, pc
  46bd60:	e593f028 	ldr	pc, [r3, #40]
  46bd64:	e3a02000 	mov	r2, #0	; 0x0
  46bd68:	e59d1014 	ldr	r1, [sp, #20]
  46bd6c:	e1a00004 	mov	r0, r4
  46bd70:	eb00d057 	bl	49fed4 <_ZN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyE6SBatchaSERKS5_+0x2434>
  46bd74:	e1a00006 	mov	r0, r6
  46bd78:	eb00828e 	bl	48c7b8 <_ZNK5boost13intrusive_ptrIN6glitch5scene16ICameraSceneNodeEEptEv>
  46bd7c:	ee181a10 	fmrs	r1, s16
  46bd80:	e5903000 	ldr	r3, [r0]
  46bd84:	e1a0e00f 	mov	lr, pc
  46bd88:	e593f128 	ldr	pc, [r3, #296]
  46bd8c:	e1a00006 	mov	r0, r6
  46bd90:	eb008288 	bl	48c7b8 <_ZNK5boost13intrusive_ptrIN6glitch5scene16ICameraSceneNodeEEptEv>
  46bd94:	ee181a90 	fmrs	r1, s17
  46bd98:	e5903000 	ldr	r3, [r0]
  46bd9c:	e1a0e00f 	mov	lr, pc
  46bda0:	e593f12c 	ldr	pc, [r3, #300]
  46bda4:	e5953000 	ldr	r3, [r5]
  46bda8:	e59a2000 	ldr	r2, [sl]
  46bdac:	e3a01000 	mov	r1, #0	; 0x0
  46bdb0:	e1a00005 	mov	r0, r5
  46bdb4:	e1a0e00f 	mov	lr, pc
  46bdb8:	e593f100 	ldr	pc, [r3, #256]
  46bdbc:	e1a00006 	mov	r0, r6
  46bdc0:	eb00827c 	bl	48c7b8 <_ZNK5boost13intrusive_ptrIN6glitch5scene16ICameraSceneNodeEEptEv>
  46bdc4:	e3a01000 	mov	r1, #0	; 0x0
  46bdc8:	e5903000 	ldr	r3, [r0]
  46bdcc:	e1a0e00f 	mov	lr, pc
  46bdd0:	e593f028 	ldr	pc, [r3, #40]
  46bdd4:	eafffed5 	b	46b930 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x12e8>
  46bdd8:	44fa0000 	.word	0x44fa0000
  46bddc:	008caa60 	.word	0x008caa60
  46bde0:	008cbfa4 	.word	0x008cbfa4
  46bde4:	e5d3210a 	ldrb	r2, [r3, #266]
  46bde8:	e3520000 	cmp	r2, #0	; 0x0
  46bdec:	0a000013 	beq	46be40 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x17f8>
  46bdf0:	e59d0014 	ldr	r0, [sp, #20]
  46bdf4:	e3a01002 	mov	r1, #2	; 0x2
  46bdf8:	eb0090dd 	bl	490174 <_Z12setTechniqueISt6vectorIN6glitch5scene13CSceneManager17SDefaultNodeEntryENS1_4core10SAllocatorIS4_LNS1_6memory13E_MEMORY_HINTE0EEEEEvRT_h>
  46bdfc:	e1a00004 	mov	r0, r4
  46be00:	e59d1014 	ldr	r1, [sp, #20]
  46be04:	e1a02006 	mov	r2, r6
  46be08:	eb00d031 	bl	49fed4 <_ZN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyE6SBatchaSERKS5_+0x2434>
  46be0c:	eaffff42 	b	46bb1c <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x14d4>
  46be10:	e59d8014 	ldr	r8, [sp, #20]
  46be14:	e3a00014 	mov	r0, #20	; 0x14
  46be18:	e3a01000 	mov	r1, #0	; 0x0
  46be1c:	e0000890 	mul	r0, r0, r8
  46be20:	ebfc81a2 	bl	38c4b0 <_Z11GlitchAllocjN6glitch6memory13E_MEMORY_HINTE>
  46be24:	eaffff61 	b	46bbb0 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x1568>
  46be28:	e1a00200 	lsl	r0, r0, #4
  46be2c:	e1a01006 	mov	r1, r6
  46be30:	e58d0014 	str	r0, [sp, #20]
  46be34:	ebfc819d 	bl	38c4b0 <_Z11GlitchAllocjN6glitch6memory13E_MEMORY_HINTE>
  46be38:	e1a06000 	mov	r6, r0
  46be3c:	eafffd19 	b	46b2a8 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0xc60>
  46be40:	e1a00004 	mov	r0, r4
  46be44:	e59d1014 	ldr	r1, [sp, #20]
  46be48:	eb00d021 	bl	49fed4 <_ZN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyE6SBatchaSERKS5_+0x2434>
  46be4c:	eaffff32 	b	46bb1c <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x14d4>
  46be50:	e51f1078 	ldr	r1, [pc, #-120]	; 46bde0 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x1798>
  46be54:	e59d0028 	ldr	r0, [sp, #40]
  46be58:	e08f1001 	add	r1, pc, r1
  46be5c:	e58d3008 	str	r3, [sp, #8]
  46be60:	eb072ccb 	bl	637194 <_ZNK6glitch4core6detail15SIDedCollectionINS_5video19SShaderParameterDefEtLb0ENS3_6detail30globalmaterialparametermanager10SPropetiesENS6_12SValueTraitsEE5getIdEPKc>
  46be64:	e59d3008 	ldr	r3, [sp, #8]
  46be68:	e1500009 	cmp	r0, r9
  46be6c:	e1a06000 	mov	r6, r0
  46be70:	e18400b3 	strh	r0, [r4, r3]
  46be74:	0affff18 	beq	46badc <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x1494>
  46be78:	eaffff05 	b	46ba94 <_ZN19CCustomSceneManager7drawAllERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEbb+0x144c>
