/* _ZN12CharacterTab10onSetValueERKSs
 * CharacterTab::onSetValue(std::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19507
 * Address: 0x0058d690  Size: 0x2944
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:CharacterTab
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19507
 * Status: analysis listing
 */

0058d690 <_ZN12CharacterTab10onSetValueERKSs>:
  58d690:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  58d694:	ed2d8b02 	vstmdb	sp!, {d8}
  58d698:	e59f5a9c 	ldr	r5, [pc, #2716]	; 58e13c <_ZN12CharacterTab10onSetValueERKSs+0xaac>
  58d69c:	e59f6a9c 	ldr	r6, [pc, #2716]	; 58e140 <_ZN12CharacterTab10onSetValueERKSs+0xab0>
  58d6a0:	e24ddf67 	sub	sp, sp, #412	; 0x19c
  58d6a4:	e08f5005 	add	r5, pc, r5
  58d6a8:	e1a04000 	mov	r4, r0
  58d6ac:	e5900064 	ldr	r0, [r0, #100]
  58d6b0:	e1a08001 	mov	r8, r1
  58d6b4:	e7953006 	ldr	r3, [r5, r6]
  58d6b8:	e5933000 	ldr	r3, [r3]
  58d6bc:	e58d3194 	str	r3, [sp, #404]
  58d6c0:	ebff758f 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  58d6c4:	e3500000 	cmp	r0, #0	; 0x0
  58d6c8:	1a000044 	bne	58d7e0 <_ZN12CharacterTab10onSetValueERKSs+0x150>
  58d6cc:	e59f1a70 	ldr	r1, [pc, #2672]	; 58e144 <_ZN12CharacterTab10onSetValueERKSs+0xab4>
  58d6d0:	e1a00008 	mov	r0, r8
  58d6d4:	e08f1001 	add	r1, pc, r1
  58d6d8:	eb1b83ea 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58d6dc:	e3500000 	cmp	r0, #0	; 0x0
  58d6e0:	1a000025 	bne	58d77c <_ZN12CharacterTab10onSetValueERKSs+0xec>
  58d6e4:	e59f7a5c 	ldr	r7, [pc, #2652]	; 58e148 <_ZN12CharacterTab10onSetValueERKSs+0xab8>
  58d6e8:	e7958007 	ldr	r8, [r5, r7]
  58d6ec:	e5980000 	ldr	r0, [r8]
  58d6f0:	e3500000 	cmp	r0, #0	; 0x0
  58d6f4:	0a00008b 	beq	58d928 <_ZN12CharacterTab10onSetValueERKSs+0x298>
  58d6f8:	e5941064 	ldr	r1, [r4, #100]
  58d6fc:	e5942178 	ldr	r2, [r4, #376]
  58d700:	e2811070 	add	r1, r1, #112	; 0x70
  58d704:	eb0165dc 	bl	5e6e7c <_ZNK16AnimationManager14getAnimationIDERKN4Data12AnimationSetEi>
  58d708:	e594217c 	ldr	r2, [r4, #380]
  58d70c:	e3720001 	cmn	r2, #1	; 0x1
  58d710:	e1a08000 	mov	r8, r0
  58d714:	0a000007 	beq	58d738 <_ZN12CharacterTab10onSetValueERKSs+0xa8>
  58d718:	e7957007 	ldr	r7, [r5, r7]
  58d71c:	e5970000 	ldr	r0, [r7]
  58d720:	e3500000 	cmp	r0, #0	; 0x0
  58d724:	0a0000c2 	beq	58da34 <_ZN12CharacterTab10onSetValueERKSs+0x3a4>
  58d728:	e5941064 	ldr	r1, [r4, #100]
  58d72c:	e2811070 	add	r1, r1, #112	; 0x70
  58d730:	eb0165d1 	bl	5e6e7c <_ZNK16AnimationManager14getAnimationIDERKN4Data12AnimationSetEi>
  58d734:	e1a02000 	mov	r2, r0
  58d738:	e5943064 	ldr	r3, [r4, #100]
  58d73c:	e1a01008 	mov	r1, r8
  58d740:	e283006c 	add	r0, r3, #108	; 0x6c
  58d744:	ebfd0583 	bl	4ced58 <_ZN17CharacterAnimator21setMainAnimationClipsEii>
  58d748:	e5940064 	ldr	r0, [r4, #100]
  58d74c:	e3a01000 	mov	r1, #0	; 0x0
  58d750:	e280006c 	add	r0, r0, #108	; 0x6c
  58d754:	e1a02001 	mov	r2, r1
  58d758:	ebfd0558 	bl	4cecc0 <_ZN17CharacterAnimator21setMainAnimationScaleEff>
  58d75c:	e7953006 	ldr	r3, [r5, r6]
  58d760:	e59d2194 	ldr	r2, [sp, #404]
  58d764:	e5933000 	ldr	r3, [r3]
  58d768:	e1520003 	cmp	r2, r3
  58d76c:	1a000132 	bne	58dc3c <_ZN12CharacterTab10onSetValueERKSs+0x5ac>
  58d770:	e28ddf67 	add	sp, sp, #412	; 0x19c
  58d774:	ecbd8b02 	vldmia	sp!, {d8}
  58d778:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  58d77c:	e59f19c8 	ldr	r1, [pc, #2504]	; 58e14c <_ZN12CharacterTab10onSetValueERKSs+0xabc>
  58d780:	e1a00008 	mov	r0, r8
  58d784:	e08f1001 	add	r1, pc, r1
  58d788:	eb1b83be 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58d78c:	e3500000 	cmp	r0, #0	; 0x0
  58d790:	1a00004d 	bne	58d8cc <_ZN12CharacterTab10onSetValueERKSs+0x23c>
  58d794:	eef77a00 	fconsts	s15, #112
  58d798:	edd46a56 	flds	s13, [r4, #344]
  58d79c:	ed948a55 	flds	s16, [r4, #340]
  58d7a0:	e5940064 	ldr	r0, [r4, #100]
  58d7a4:	e3a01000 	mov	r1, #0	; 0x0
  58d7a8:	e1a02001 	mov	r2, r1
  58d7ac:	e280006c 	add	r0, r0, #108	; 0x6c
  58d7b0:	ee776ae6 	fsubs	s13, s15, s13
  58d7b4:	eeb67a00 	fconsts	s14, #96
  58d7b8:	ee378ac8 	fsubs	s16, s15, s16
  58d7bc:	ee668a87 	fmuls	s17, s13, s14
  58d7c0:	ee378ac8 	fsubs	s16, s15, s16
  58d7c4:	ebfd053d 	bl	4cecc0 <_ZN17CharacterAnimator21setMainAnimationScaleEff>
  58d7c8:	e5940064 	ldr	r0, [r4, #100]
  58d7cc:	ee182a90 	fmrs	r2, s17
  58d7d0:	e280006c 	add	r0, r0, #108	; 0x6c
  58d7d4:	ee181a10 	fmrs	r1, s16
  58d7d8:	ebfd0552 	bl	4ced28 <_ZN17CharacterAnimator21setMainAnimationFrameEff>
  58d7dc:	eaffffde 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58d7e0:	e5940064 	ldr	r0, [r4, #100]
  58d7e4:	ebff57e6 	bl	563784 <_ZN9Character18GetModularSkinMeshEv>
  58d7e8:	e250a000 	subs	sl, r0, #0	; 0x0
  58d7ec:	0a000025 	beq	58d888 <_ZN12CharacterTab10onSetValueERKSs+0x1f8>
  58d7f0:	e5949058 	ldr	r9, [r4, #88]
  58d7f4:	e594305c 	ldr	r3, [r4, #92]
  58d7f8:	e0693003 	rsb	r3, r9, r3
  58d7fc:	e1b031a3 	lsrs	r3, r3, #3
  58d800:	0a000020 	beq	58d888 <_ZN12CharacterTab10onSetValueERKSs+0x1f8>
  58d804:	e3a07000 	mov	r7, #0	; 0x0
  58d808:	ea000005 	b	58d824 <_ZN12CharacterTab10onSetValueERKSs+0x194>
  58d80c:	e5949058 	ldr	r9, [r4, #88]
  58d810:	e2877001 	add	r7, r7, #1	; 0x1
  58d814:	e594305c 	ldr	r3, [r4, #92]
  58d818:	e0693003 	rsb	r3, r9, r3
  58d81c:	e15701c3 	cmp	r7, r3, asr #3
  58d820:	2a000018 	bcs	58d888 <_ZN12CharacterTab10onSetValueERKSs+0x1f8>
  58d824:	e7991187 	ldr	r1, [r9, r7, lsl #3]
  58d828:	e1a00008 	mov	r0, r8
  58d82c:	eb1b8395 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58d830:	e0899187 	add	r9, r9, r7, lsl #3
  58d834:	e3500000 	cmp	r0, #0	; 0x0
  58d838:	1afffff3 	bne	58d80c <_ZN12CharacterTab10onSetValueERKSs+0x17c>
  58d83c:	e5981000 	ldr	r1, [r8]
  58d840:	e1a0000a 	mov	r0, sl
  58d844:	eb08fca7 	bl	7ccae8 <_ZNK6glitch7collada28CModularSkinnedMeshSceneNode13getCategoryIdEPKc>
  58d848:	e5992004 	ldr	r2, [r9, #4]
  58d84c:	e598b000 	ldr	fp, [r8]
  58d850:	e2877001 	add	r7, r7, #1	; 0x1
  58d854:	e5949064 	ldr	r9, [r4, #100]
  58d858:	e1a01000 	mov	r1, r0
  58d85c:	e1a0000a 	mov	r0, sl
  58d860:	eb08fcaa 	bl	7ccb10 <_ZNK6glitch7collada28CModularSkinnedMeshSceneNode13getModuleNameEii>
  58d864:	e1a0100b 	mov	r1, fp
  58d868:	e1a02000 	mov	r2, r0
  58d86c:	e1a00009 	mov	r0, r9
  58d870:	ebff57fa 	bl	563860 <_ZN9Character13setSkinModuleEPKcS1_>
  58d874:	e5949058 	ldr	r9, [r4, #88]
  58d878:	e594305c 	ldr	r3, [r4, #92]
  58d87c:	e0693003 	rsb	r3, r9, r3
  58d880:	e15701c3 	cmp	r7, r3, asr #3
  58d884:	3affffe6 	bcc	58d824 <_ZN12CharacterTab10onSetValueERKSs+0x194>
  58d888:	ebfbee26 	bl	489128 <_ZN10EnvZoneMgr3GetEv>
  58d88c:	e5903004 	ldr	r3, [r0, #4]
  58d890:	e3530000 	cmp	r3, #0	; 0x0
  58d894:	0affff8c 	beq	58d6cc <_ZN12CharacterTab10onSetValueERKSs+0x3c>
  58d898:	ebfbee22 	bl	489128 <_ZN10EnvZoneMgr3GetEv>
  58d89c:	e5903004 	ldr	r3, [r0, #4]
  58d8a0:	e59330e4 	ldr	r3, [r3, #228]
  58d8a4:	e3530000 	cmp	r3, #0	; 0x0
  58d8a8:	0affff87 	beq	58d6cc <_ZN12CharacterTab10onSetValueERKSs+0x3c>
  58d8ac:	e5947064 	ldr	r7, [r4, #100]
  58d8b0:	ebfbee1c 	bl	489128 <_ZN10EnvZoneMgr3GetEv>
  58d8b4:	e5903004 	ldr	r3, [r0, #4]
  58d8b8:	e1a00007 	mov	r0, r7
  58d8bc:	e59330e4 	ldr	r3, [r3, #228]
  58d8c0:	e5d31008 	ldrb	r1, [r3, #8]
  58d8c4:	ebf90173 	bl	3cde98 <_ZN11LevelObject21updateShaderTechniqueEb>
  58d8c8:	eaffff7f 	b	58d6cc <_ZN12CharacterTab10onSetValueERKSs+0x3c>
  58d8cc:	e59f187c 	ldr	r1, [pc, #2172]	; 58e150 <_ZN12CharacterTab10onSetValueERKSs+0xac0>
  58d8d0:	e1a00008 	mov	r0, r8
  58d8d4:	e08f1001 	add	r1, pc, r1
  58d8d8:	eb1b836a 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58d8dc:	e3500000 	cmp	r0, #0	; 0x0
  58d8e0:	0affffab 	beq	58d794 <_ZN12CharacterTab10onSetValueERKSs+0x104>
  58d8e4:	e59f1868 	ldr	r1, [pc, #2152]	; 58e154 <_ZN12CharacterTab10onSetValueERKSs+0xac4>
  58d8e8:	e1a00008 	mov	r0, r8
  58d8ec:	e08f1001 	add	r1, pc, r1
  58d8f0:	eb1b8364 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58d8f4:	e3500000 	cmp	r0, #0	; 0x0
  58d8f8:	1a000017 	bne	58d95c <_ZN12CharacterTab10onSetValueERKSs+0x2cc>
  58d8fc:	e5940064 	ldr	r0, [r4, #100]
  58d900:	e3a01000 	mov	r1, #0	; 0x0
  58d904:	e1a02001 	mov	r2, r1
  58d908:	e280006c 	add	r0, r0, #108	; 0x6c
  58d90c:	ebfd04eb 	bl	4cecc0 <_ZN17CharacterAnimator21setMainAnimationScaleEff>
  58d910:	e5940064 	ldr	r0, [r4, #100]
  58d914:	e5942160 	ldr	r2, [r4, #352]
  58d918:	e280006c 	add	r0, r0, #108	; 0x6c
  58d91c:	e594115c 	ldr	r1, [r4, #348]
  58d920:	ebfd0500 	bl	4ced28 <_ZN17CharacterAnimator21setMainAnimationFrameEff>
  58d924:	eaffff8c 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58d928:	e59f1828 	ldr	r1, [pc, #2088]	; 58e158 <_ZN12CharacterTab10onSetValueERKSs+0xac8>
  58d92c:	e3a020c0 	mov	r2, #192	; 0xc0
  58d930:	e3a03001 	mov	r3, #1	; 0x1
  58d934:	e3a0004c 	mov	r0, #76	; 0x4c
  58d938:	e08f1001 	add	r1, pc, r1
  58d93c:	ebf7fa5a 	bl	38c2ac <_Z11CustomAllocjPKcii>
  58d940:	e1a0a000 	mov	sl, r0
  58d944:	eb015fdb 	bl	5e58b8 <_ZN16AnimationManagerC1Ev>
  58d948:	e1a0000a 	mov	r0, sl
  58d94c:	e588a000 	str	sl, [r8]
  58d950:	eb016029 	bl	5e59fc <_ZN16AnimationManager4initEv>
  58d954:	e5980000 	ldr	r0, [r8]
  58d958:	eaffff66 	b	58d6f8 <_ZN12CharacterTab10onSetValueERKSs+0x68>
  58d95c:	e59f17f8 	ldr	r1, [pc, #2040]	; 58e15c <_ZN12CharacterTab10onSetValueERKSs+0xacc>
  58d960:	e1a00008 	mov	r0, r8
  58d964:	e08f1001 	add	r1, pc, r1
  58d968:	eb1b8346 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58d96c:	e3500000 	cmp	r0, #0	; 0x0
  58d970:	0affffe1 	beq	58d8fc <_ZN12CharacterTab10onSetValueERKSs+0x26c>
  58d974:	e59f17e4 	ldr	r1, [pc, #2020]	; 58e160 <_ZN12CharacterTab10onSetValueERKSs+0xad0>
  58d978:	e1a00008 	mov	r0, r8
  58d97c:	e08f1001 	add	r1, pc, r1
  58d980:	eb1b8340 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58d984:	e3500000 	cmp	r0, #0	; 0x0
  58d988:	0a000012 	beq	58d9d8 <_ZN12CharacterTab10onSetValueERKSs+0x348>
  58d98c:	e59f17d0 	ldr	r1, [pc, #2000]	; 58e164 <_ZN12CharacterTab10onSetValueERKSs+0xad4>
  58d990:	e1a00008 	mov	r0, r8
  58d994:	e08f1001 	add	r1, pc, r1
  58d998:	eb1b833a 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58d99c:	e3500000 	cmp	r0, #0	; 0x0
  58d9a0:	1a000015 	bne	58d9fc <_ZN12CharacterTab10onSetValueERKSs+0x36c>
  58d9a4:	e5940064 	ldr	r0, [r4, #100]
  58d9a8:	ebff74d5 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  58d9ac:	e3500000 	cmp	r0, #0	; 0x0
  58d9b0:	0affff69 	beq	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58d9b4:	e5943064 	ldr	r3, [r4, #100]
  58d9b8:	e5d329b1 	ldrb	r2, [r3, #2481]
  58d9bc:	e2222001 	eor	r2, r2, #1	; 0x1
  58d9c0:	e5c32775 	strb	r2, [r3, #1909]
  58d9c4:	e5943064 	ldr	r3, [r4, #100]
  58d9c8:	e5d329b1 	ldrb	r2, [r3, #2481]
  58d9cc:	e2222001 	eor	r2, r2, #1	; 0x1
  58d9d0:	e5c328e0 	strb	r2, [r3, #2272]
  58d9d4:	eaffff60 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58d9d8:	eeb77a00 	fconsts	s14, #112
  58d9dc:	edd47a59 	flds	s15, [r4, #356]
  58d9e0:	e5940064 	ldr	r0, [r4, #100]
  58d9e4:	ee172a90 	fmrs	r2, s15
  58d9e8:	e280006c 	add	r0, r0, #108	; 0x6c
  58d9ec:	ee377a67 	fsubs	s14, s14, s15
  58d9f0:	ee171a10 	fmrs	r1, s14
  58d9f4:	ebfd04bd 	bl	4cecf0 <_ZN17CharacterAnimator23setMainAnimationWeightsEff>
  58d9f8:	eaffff57 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58d9fc:	e59f1764 	ldr	r1, [pc, #1892]	; 58e168 <_ZN12CharacterTab10onSetValueERKSs+0xad8>
  58da00:	e1a00008 	mov	r0, r8
  58da04:	e08f1001 	add	r1, pc, r1
  58da08:	eb1b831e 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58da0c:	e3500000 	cmp	r0, #0	; 0x0
  58da10:	1a000015 	bne	58da6c <_ZN12CharacterTab10onSetValueERKSs+0x3dc>
  58da14:	e5943064 	ldr	r3, [r4, #100]
  58da18:	e5d42118 	ldrb	r2, [r4, #280]
  58da1c:	e3520000 	cmp	r2, #0	; 0x0
  58da20:	e5932008 	ldr	r2, [r3, #8]
  58da24:	13822080 	orrne	r2, r2, #128	; 0x80
  58da28:	03c22080 	biceq	r2, r2, #128	; 0x80
  58da2c:	e5832008 	str	r2, [r3, #8]
  58da30:	eaffff49 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58da34:	e59f1730 	ldr	r1, [pc, #1840]	; 58e16c <_ZN12CharacterTab10onSetValueERKSs+0xadc>
  58da38:	e3a020c0 	mov	r2, #192	; 0xc0
  58da3c:	e3a03001 	mov	r3, #1	; 0x1
  58da40:	e3a0004c 	mov	r0, #76	; 0x4c
  58da44:	e08f1001 	add	r1, pc, r1
  58da48:	ebf7fa17 	bl	38c2ac <_Z11CustomAllocjPKcii>
  58da4c:	e1a0a000 	mov	sl, r0
  58da50:	eb015f98 	bl	5e58b8 <_ZN16AnimationManagerC1Ev>
  58da54:	e1a0000a 	mov	r0, sl
  58da58:	e587a000 	str	sl, [r7]
  58da5c:	eb015fe6 	bl	5e59fc <_ZN16AnimationManager4initEv>
  58da60:	e5970000 	ldr	r0, [r7]
  58da64:	e594217c 	ldr	r2, [r4, #380]
  58da68:	eaffff2e 	b	58d728 <_ZN12CharacterTab10onSetValueERKSs+0x98>
  58da6c:	e59f16fc 	ldr	r1, [pc, #1788]	; 58e170 <_ZN12CharacterTab10onSetValueERKSs+0xae0>
  58da70:	e1a00008 	mov	r0, r8
  58da74:	e08f1001 	add	r1, pc, r1
  58da78:	eb1b8302 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58da7c:	e3500000 	cmp	r0, #0	; 0x0
  58da80:	0a00004e 	beq	58dbc0 <_ZN12CharacterTab10onSetValueERKSs+0x530>
  58da84:	e59f16e8 	ldr	r1, [pc, #1768]	; 58e174 <_ZN12CharacterTab10onSetValueERKSs+0xae4>
  58da88:	e1a00008 	mov	r0, r8
  58da8c:	e08f1001 	add	r1, pc, r1
  58da90:	eb1b82fc 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58da94:	e3500000 	cmp	r0, #0	; 0x0
  58da98:	0a00004a 	beq	58dbc8 <_ZN12CharacterTab10onSetValueERKSs+0x538>
  58da9c:	e59f16d4 	ldr	r1, [pc, #1748]	; 58e178 <_ZN12CharacterTab10onSetValueERKSs+0xae8>
  58daa0:	e1a00008 	mov	r0, r8
  58daa4:	e08f1001 	add	r1, pc, r1
  58daa8:	eb1b82f6 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58daac:	e2502000 	subs	r2, r0, #0	; 0x0
  58dab0:	0a000053 	beq	58dc04 <_ZN12CharacterTab10onSetValueERKSs+0x574>
  58dab4:	e59f16c0 	ldr	r1, [pc, #1728]	; 58e17c <_ZN12CharacterTab10onSetValueERKSs+0xaec>
  58dab8:	e1a00008 	mov	r0, r8
  58dabc:	e08f1001 	add	r1, pc, r1
  58dac0:	eb1b82f0 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58dac4:	e3500000 	cmp	r0, #0	; 0x0
  58dac8:	0a000051 	beq	58dc14 <_ZN12CharacterTab10onSetValueERKSs+0x584>
  58dacc:	e59f16ac 	ldr	r1, [pc, #1708]	; 58e180 <_ZN12CharacterTab10onSetValueERKSs+0xaf0>
  58dad0:	e1a00008 	mov	r0, r8
  58dad4:	e08f1001 	add	r1, pc, r1
  58dad8:	eb1b82ea 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58dadc:	e3500000 	cmp	r0, #0	; 0x0
  58dae0:	0a000050 	beq	58dc28 <_ZN12CharacterTab10onSetValueERKSs+0x598>
  58dae4:	e59f1698 	ldr	r1, [pc, #1688]	; 58e184 <_ZN12CharacterTab10onSetValueERKSs+0xaf4>
  58dae8:	e1a00008 	mov	r0, r8
  58daec:	e08f1001 	add	r1, pc, r1
  58daf0:	eb1b82e4 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58daf4:	e3500000 	cmp	r0, #0	; 0x0
  58daf8:	0a000050 	beq	58dc40 <_ZN12CharacterTab10onSetValueERKSs+0x5b0>
  58dafc:	e59f1684 	ldr	r1, [pc, #1668]	; 58e188 <_ZN12CharacterTab10onSetValueERKSs+0xaf8>
  58db00:	e1a00008 	mov	r0, r8
  58db04:	e08f1001 	add	r1, pc, r1
  58db08:	eb1b82de 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58db0c:	e3500000 	cmp	r0, #0	; 0x0
  58db10:	0a00004f 	beq	58dc54 <_ZN12CharacterTab10onSetValueERKSs+0x5c4>
  58db14:	e59f1670 	ldr	r1, [pc, #1648]	; 58e18c <_ZN12CharacterTab10onSetValueERKSs+0xafc>
  58db18:	e1a00008 	mov	r0, r8
  58db1c:	e08f1001 	add	r1, pc, r1
  58db20:	eb1b82d8 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58db24:	e3500000 	cmp	r0, #0	; 0x0
  58db28:	0a00004e 	beq	58dc68 <_ZN12CharacterTab10onSetValueERKSs+0x5d8>
  58db2c:	e59f165c 	ldr	r1, [pc, #1628]	; 58e190 <_ZN12CharacterTab10onSetValueERKSs+0xb00>
  58db30:	e1a00008 	mov	r0, r8
  58db34:	e08f1001 	add	r1, pc, r1
  58db38:	eb1b82d2 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58db3c:	e3500000 	cmp	r0, #0	; 0x0
  58db40:	0a000075 	beq	58dd1c <_ZN12CharacterTab10onSetValueERKSs+0x68c>
  58db44:	e59f1648 	ldr	r1, [pc, #1608]	; 58e194 <_ZN12CharacterTab10onSetValueERKSs+0xb04>
  58db48:	e1a00008 	mov	r0, r8
  58db4c:	e08f1001 	add	r1, pc, r1
  58db50:	eb1b82cc 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58db54:	e3500000 	cmp	r0, #0	; 0x0
  58db58:	0a0000fd 	beq	58df54 <_ZN12CharacterTab10onSetValueERKSs+0x8c4>
  58db5c:	e59f1634 	ldr	r1, [pc, #1588]	; 58e198 <_ZN12CharacterTab10onSetValueERKSs+0xb08>
  58db60:	e1a00008 	mov	r0, r8
  58db64:	e08f1001 	add	r1, pc, r1
  58db68:	eb1b82c6 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58db6c:	e3500000 	cmp	r0, #0	; 0x0
  58db70:	0a0000e5 	beq	58df0c <_ZN12CharacterTab10onSetValueERKSs+0x87c>
  58db74:	e59f1620 	ldr	r1, [pc, #1568]	; 58e19c <_ZN12CharacterTab10onSetValueERKSs+0xb0c>
  58db78:	e1a00008 	mov	r0, r8
  58db7c:	e08f1001 	add	r1, pc, r1
  58db80:	eb1b82c0 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58db84:	e3500000 	cmp	r0, #0	; 0x0
  58db88:	1a00003b 	bne	58dc7c <_ZN12CharacterTab10onSetValueERKSs+0x5ec>
  58db8c:	e5943064 	ldr	r3, [r4, #100]
  58db90:	edd46a48 	flds	s13, [r4, #288]
  58db94:	ed947a49 	flds	s14, [r4, #292]
  58db98:	edd47a4a 	flds	s15, [r4, #296]
  58db9c:	e1a00003 	mov	r0, r3
  58dba0:	e28d1088 	add	r1, sp, #136	; 0x88
  58dba4:	e5933000 	ldr	r3, [r3]
  58dba8:	e593307c 	ldr	r3, [r3, #124]
  58dbac:	edcd6a22 	fsts	s13, [sp, #136]
  58dbb0:	ed8d7a23 	fsts	s14, [sp, #140]
  58dbb4:	edcd7a24 	fsts	s15, [sp, #144]
  58dbb8:	e12fff33 	blx	r3
  58dbbc:	eafffee6 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58dbc0:	ebffd9bf 	bl	5842c4 <_ZN9Character12updateShaderEv>
  58dbc4:	eafffee4 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58dbc8:	e5943064 	ldr	r3, [r4, #100]
  58dbcc:	e3a07001 	mov	r7, #1	; 0x1
  58dbd0:	e5c37737 	strb	r7, [r3, #1847]
  58dbd4:	e5943064 	ldr	r3, [r4, #100]
  58dbd8:	e5c37754 	strb	r7, [r3, #1876]
  58dbdc:	e5940064 	ldr	r0, [r4, #100]
  58dbe0:	eb000e6b 	bl	591594 <_ZN9Character10debugStateEv>
  58dbe4:	e5942064 	ldr	r2, [r4, #100]
  58dbe8:	e3a03000 	mov	r3, #0	; 0x0
  58dbec:	e5c23754 	strb	r3, [r2, #1876]
  58dbf0:	e5942064 	ldr	r2, [r4, #100]
  58dbf4:	e5c23737 	strb	r3, [r2, #1847]
  58dbf8:	e5943064 	ldr	r3, [r4, #100]
  58dbfc:	e5c37755 	strb	r7, [r3, #1877]
  58dc00:	eafffed5 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58dc04:	e5941064 	ldr	r1, [r4, #100]
  58dc08:	e28d0018 	add	r0, sp, #24	; 0x18
  58dc0c:	ebffcd16 	bl	58106c <_ZN9Character25teleportToNearestTriangleEt>
  58dc10:	eafffed1 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58dc14:	e5941064 	ldr	r1, [r4, #100]
  58dc18:	e28d0018 	add	r0, sp, #24	; 0x18
  58dc1c:	e3a02001 	mov	r2, #1	; 0x1
  58dc20:	ebffcd11 	bl	58106c <_ZN9Character25teleportToNearestTriangleEt>
  58dc24:	eafffecc 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58dc28:	e5941064 	ldr	r1, [r4, #100]
  58dc2c:	e28d0018 	add	r0, sp, #24	; 0x18
  58dc30:	e3a02002 	mov	r2, #2	; 0x2
  58dc34:	ebffcd0c 	bl	58106c <_ZN9Character25teleportToNearestTriangleEt>
  58dc38:	eafffec7 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58dc3c:	ebf78b7a 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  58dc40:	e5941064 	ldr	r1, [r4, #100]
  58dc44:	e28d0018 	add	r0, sp, #24	; 0x18
  58dc48:	e3a02003 	mov	r2, #3	; 0x3
  58dc4c:	ebffcd06 	bl	58106c <_ZN9Character25teleportToNearestTriangleEt>
  58dc50:	eafffec1 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58dc54:	e5941064 	ldr	r1, [r4, #100]
  58dc58:	e28d0018 	add	r0, sp, #24	; 0x18
  58dc5c:	e3a02004 	mov	r2, #4	; 0x4
  58dc60:	ebffcd01 	bl	58106c <_ZN9Character25teleportToNearestTriangleEt>
  58dc64:	eafffebc 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58dc68:	e5941064 	ldr	r1, [r4, #100]
  58dc6c:	e28d0018 	add	r0, sp, #24	; 0x18
  58dc70:	e3a02005 	mov	r2, #5	; 0x5
  58dc74:	ebffccfc 	bl	58106c <_ZN9Character25teleportToNearestTriangleEt>
  58dc78:	eafffeb7 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58dc7c:	e59f151c 	ldr	r1, [pc, #1308]	; 58e1a0 <_ZN12CharacterTab10onSetValueERKSs+0xb10>
  58dc80:	e1a00008 	mov	r0, r8
  58dc84:	e08f1001 	add	r1, pc, r1
  58dc88:	eb1b827e 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58dc8c:	e3500000 	cmp	r0, #0	; 0x0
  58dc90:	0a000045 	beq	58ddac <_ZN12CharacterTab10onSetValueERKSs+0x71c>
  58dc94:	e59f1508 	ldr	r1, [pc, #1288]	; 58e1a4 <_ZN12CharacterTab10onSetValueERKSs+0xb14>
  58dc98:	e1a00008 	mov	r0, r8
  58dc9c:	e08f1001 	add	r1, pc, r1
  58dca0:	eb1b8278 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58dca4:	e3500000 	cmp	r0, #0	; 0x0
  58dca8:	1a000020 	bne	58dd30 <_ZN12CharacterTab10onSetValueERKSs+0x6a0>
  58dcac:	e28d70e8 	add	r7, sp, #232	; 0xe8
  58dcb0:	ebf80bda 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  58dcb4:	e59411dc 	ldr	r1, [r4, #476]
  58dcb8:	e28d2d06 	add	r2, sp, #384	; 0x180
  58dcbc:	e1a00007 	mov	r0, r7
  58dcc0:	ebf99ce0 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  58dcc4:	e1a00007 	mov	r0, r7
  58dcc8:	ebff2240 	bl	5565d0 <_ZN13ScriptManager10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  58dccc:	e28d1f4d 	add	r1, sp, #308	; 0x134
  58dcd0:	e1a07000 	mov	r7, r0
  58dcd4:	e59d00e8 	ldr	r0, [sp, #232]
  58dcd8:	e240000c 	sub	r0, r0, #12	; 0xc
  58dcdc:	ebf9dcdf 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  58dce0:	e3570000 	cmp	r7, #0	; 0x0
  58dce4:	0afffe9c 	beq	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58dce8:	e5948064 	ldr	r8, [r4, #100]
  58dcec:	e28d407c 	add	r4, sp, #124	; 0x7c
  58dcf0:	e1a01007 	mov	r1, r7
  58dcf4:	e5973000 	ldr	r3, [r7]
  58dcf8:	e1a00004 	mov	r0, r4
  58dcfc:	e5982000 	ldr	r2, [r8]
  58dd00:	e592707c 	ldr	r7, [r2, #124]
  58dd04:	e1a0e00f 	mov	lr, pc
  58dd08:	e593f06c 	ldr	pc, [r3, #108]
  58dd0c:	e1a00008 	mov	r0, r8
  58dd10:	e1a01004 	mov	r1, r4
  58dd14:	e12fff37 	blx	r7
  58dd18:	eafffe8f 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58dd1c:	e5941064 	ldr	r1, [r4, #100]
  58dd20:	e28d0018 	add	r0, sp, #24	; 0x18
  58dd24:	e3a02006 	mov	r2, #6	; 0x6
  58dd28:	ebffcccf 	bl	58106c <_ZN9Character25teleportToNearestTriangleEt>
  58dd2c:	eafffe8a 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58dd30:	e59f1470 	ldr	r1, [pc, #1136]	; 58e1a8 <_ZN12CharacterTab10onSetValueERKSs+0xb18>
  58dd34:	e1a00008 	mov	r0, r8
  58dd38:	e08f1001 	add	r1, pc, r1
  58dd3c:	eb1b8251 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58dd40:	e3500000 	cmp	r0, #0	; 0x0
  58dd44:	0a000087 	beq	58df68 <_ZN12CharacterTab10onSetValueERKSs+0x8d8>
  58dd48:	e59f145c 	ldr	r1, [pc, #1116]	; 58e1ac <_ZN12CharacterTab10onSetValueERKSs+0xb1c>
  58dd4c:	e1a00008 	mov	r0, r8
  58dd50:	e08f1001 	add	r1, pc, r1
  58dd54:	eb1b824b 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58dd58:	e3500000 	cmp	r0, #0	; 0x0
  58dd5c:	0a000046 	beq	58de7c <_ZN12CharacterTab10onSetValueERKSs+0x7ec>
  58dd60:	e59f1448 	ldr	r1, [pc, #1096]	; 58e1b0 <_ZN12CharacterTab10onSetValueERKSs+0xb20>
  58dd64:	e1a00008 	mov	r0, r8
  58dd68:	e08f1001 	add	r1, pc, r1
  58dd6c:	eb1b8245 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58dd70:	e3500000 	cmp	r0, #0	; 0x0
  58dd74:	1a000019 	bne	58dde0 <_ZN12CharacterTab10onSetValueERKSs+0x750>
  58dd78:	e5943064 	ldr	r3, [r4, #100]
  58dd7c:	eddf7aeb 	flds	s15, [pc, #940]
  58dd80:	e28d1058 	add	r1, sp, #88	; 0x58
  58dd84:	e1a00003 	mov	r0, r3
  58dd88:	e5933000 	ldr	r3, [r3]
  58dd8c:	e593307c 	ldr	r3, [r3, #124]
  58dd90:	edcd7a16 	fsts	s15, [sp, #88]
  58dd94:	eddf7ae6 	flds	s15, [pc, #920]
  58dd98:	edcd7a17 	fsts	s15, [sp, #92]
  58dd9c:	eddf7ae5 	flds	s15, [pc, #916]
  58dda0:	edcd7a18 	fsts	s15, [sp, #96]
  58dda4:	e12fff33 	blx	r3
  58dda8:	eafffe6b 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58ddac:	e5943064 	ldr	r3, [r4, #100]
  58ddb0:	e28d0030 	add	r0, sp, #48	; 0x30
  58ddb4:	e1a01003 	mov	r1, r3
  58ddb8:	e5933000 	ldr	r3, [r3]
  58ddbc:	e1a0e00f 	mov	lr, pc
  58ddc0:	e593f06c 	ldr	pc, [r3, #108]
  58ddc4:	eddd7a0c 	flds	s15, [sp, #48]
  58ddc8:	edc47a48 	fsts	s15, [r4, #288]
  58ddcc:	eddd7a0d 	flds	s15, [sp, #52]
  58ddd0:	edc47a49 	fsts	s15, [r4, #292]
  58ddd4:	eddd7a0e 	flds	s15, [sp, #56]
  58ddd8:	edc47a4a 	fsts	s15, [r4, #296]
  58dddc:	eafffe5e 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58dde0:	e59f13cc 	ldr	r1, [pc, #972]	; 58e1b4 <_ZN12CharacterTab10onSetValueERKSs+0xb24>
  58dde4:	e1a00008 	mov	r0, r8
  58dde8:	e08f1001 	add	r1, pc, r1
  58ddec:	eb1b8225 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58ddf0:	e3500000 	cmp	r0, #0	; 0x0
  58ddf4:	1a00007f 	bne	58dff8 <_ZN12CharacterTab10onSetValueERKSs+0x968>
  58ddf8:	e5943064 	ldr	r3, [r4, #100]
  58ddfc:	e5932884 	ldr	r2, [r3, #2180]
  58de00:	e3520000 	cmp	r2, #0	; 0x0
  58de04:	0afffe54 	beq	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58de08:	e30028b8 	movw	r2, #2232	; 0x8b8
  58de0c:	e3a00c01 	mov	r0, #256	; 0x100
  58de10:	e3a01000 	mov	r1, #0	; 0x0
  58de14:	e183a0d2 	ldrd	sl, [r3, r2]
  58de18:	e00a8000 	and	r8, sl, r0
  58de1c:	e00b9001 	and	r9, fp, r1
  58de20:	e3580c01 	cmp	r8, #256	; 0x100
  58de24:	1afffe4c 	bne	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58de28:	e3590000 	cmp	r9, #0	; 0x0
  58de2c:	1afffe4a 	bne	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58de30:	e5932000 	ldr	r2, [r3]
  58de34:	e1a00003 	mov	r0, r3
  58de38:	e5937708 	ldr	r7, [r3, #1800]
  58de3c:	e1a0e00f 	mov	lr, pc
  58de40:	e592f140 	ldr	pc, [r2, #320]
  58de44:	e5942064 	ldr	r2, [r4, #100]
  58de48:	e2874001 	add	r4, r7, #1	; 0x1
  58de4c:	e5923000 	ldr	r3, [r2]
  58de50:	e59017d0 	ldr	r1, [r0, #2000]
  58de54:	e1a00002 	mov	r0, r2
  58de58:	e1540001 	cmp	r4, r1
  58de5c:	a3a04000 	movge	r4, #0	; 0x0
  58de60:	e1a0e00f 	mov	lr, pc
  58de64:	e593f140 	ldr	pc, [r3, #320]
  58de68:	e1a01007 	mov	r1, r7
  58de6c:	e1a02004 	mov	r2, r4
  58de70:	e1a03009 	mov	r3, r9
  58de74:	eb025a53 	bl	6247c8 <_ZN7Vehicle9swapSeatsEiib>
  58de78:	eafffe37 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58de7c:	e59f1334 	ldr	r1, [pc, #820]	; 58e1b8 <_ZN12CharacterTab10onSetValueERKSs+0xb28>
  58de80:	e3a03001 	mov	r3, #1	; 0x1
  58de84:	e3032485 	movw	r2, #13445	; 0x3485
  58de88:	e2800088 	add	r0, r0, #136	; 0x88
  58de8c:	e08f1001 	add	r1, pc, r1
  58de90:	e28d7064 	add	r7, sp, #100	; 0x64
  58de94:	ebf7f904 	bl	38c2ac <_Z11CustomAllocjPKcii>
  58de98:	e3a01001 	mov	r1, #1	; 0x1
  58de9c:	e1a08000 	mov	r8, r0
  58dea0:	ebfcea52 	bl	4c87f0 <_ZN14TransformationC1Eb>
  58dea4:	e1a00008 	mov	r0, r8
  58dea8:	e3a01f4f 	mov	r1, #316	; 0x13c
  58deac:	ebf8f6b8 	bl	3cb994 <_ZN11LevelObject11setMetatypeEi>
  58deb0:	e5943064 	ldr	r3, [r4, #100]
  58deb4:	e5982000 	ldr	r2, [r8]
  58deb8:	e1a00007 	mov	r0, r7
  58debc:	e1a01003 	mov	r1, r3
  58dec0:	e5933000 	ldr	r3, [r3]
  58dec4:	e592407c 	ldr	r4, [r2, #124]
  58dec8:	e1a0e00f 	mov	lr, pc
  58decc:	e593f06c 	ldr	pc, [r3, #108]
  58ded0:	e1a00008 	mov	r0, r8
  58ded4:	e1a01007 	mov	r1, r7
  58ded8:	e12fff34 	blx	r4
  58dedc:	e59f3394 	ldr	r3, [pc, #916]	; 58e278 <_ZN12CharacterTab10onSetValueERKSs+0xbe8>
  58dee0:	e1a01008 	mov	r1, r8
  58dee4:	e3a02002 	mov	r2, #2	; 0x2
  58dee8:	e7954003 	ldr	r4, [r5, r3]
  58deec:	e1a00004 	mov	r0, r4
  58def0:	eb013f58 	bl	5ddc58 <_ZN17GameObjectManager3AddEP11LevelObjecti>
  58def4:	e59f12c0 	ldr	r1, [pc, #704]	; 58e1bc <_ZN12CharacterTab10onSetValueERKSs+0xb2c>
  58def8:	e1a00004 	mov	r0, r4
  58defc:	e1a02008 	mov	r2, r8
  58df00:	e08f1001 	add	r1, pc, r1
  58df04:	eb014188 	bl	5de52c <_ZN17GameObjectManager9MakeAliasEPKcP11LevelObject>
  58df08:	eafffe13 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58df0c:	e59f32ac 	ldr	r3, [pc, #684]	; 58e1c0 <_ZN12CharacterTab10onSetValueERKSs+0xb30>
  58df10:	e28d7094 	add	r7, sp, #148	; 0x94
  58df14:	e59421c4 	ldr	r2, [r4, #452]
  58df18:	e1a00007 	mov	r0, r7
  58df1c:	e5944064 	ldr	r4, [r4, #100]
  58df20:	e7953003 	ldr	r3, [r5, r3]
  58df24:	e5941000 	ldr	r1, [r4]
  58df28:	e5933000 	ldr	r3, [r3]
  58df2c:	e591807c 	ldr	r8, [r1, #124]
  58df30:	e7933102 	ldr	r3, [r3, r2, lsl #2]
  58df34:	e1a01003 	mov	r1, r3
  58df38:	e5933000 	ldr	r3, [r3]
  58df3c:	e1a0e00f 	mov	lr, pc
  58df40:	e593f06c 	ldr	pc, [r3, #108]
  58df44:	e1a00004 	mov	r0, r4
  58df48:	e1a01007 	mov	r1, r7
  58df4c:	e12fff38 	blx	r8
  58df50:	eafffe01 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58df54:	e5941064 	ldr	r1, [r4, #100]
  58df58:	e28d0018 	add	r0, sp, #24	; 0x18
  58df5c:	e3a02007 	mov	r2, #7	; 0x7
  58df60:	ebffcc41 	bl	58106c <_ZN9Character25teleportToNearestTriangleEt>
  58df64:	eafffdfc 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58df68:	e59f1254 	ldr	r1, [pc, #596]	; 58e1c4 <_ZN12CharacterTab10onSetValueERKSs+0xb34>
  58df6c:	e3a03001 	mov	r3, #1	; 0x1
  58df70:	e303247c 	movw	r2, #13436	; 0x347c
  58df74:	e2800088 	add	r0, r0, #136	; 0x88
  58df78:	e08f1001 	add	r1, pc, r1
  58df7c:	e28d7070 	add	r7, sp, #112	; 0x70
  58df80:	ebf7f8c9 	bl	38c2ac <_Z11CustomAllocjPKcii>
  58df84:	e3a01001 	mov	r1, #1	; 0x1
  58df88:	e1a08000 	mov	r8, r0
  58df8c:	ebfcea17 	bl	4c87f0 <_ZN14TransformationC1Eb>
  58df90:	e1a00008 	mov	r0, r8
  58df94:	e3a01f4f 	mov	r1, #316	; 0x13c
  58df98:	ebf8f67d 	bl	3cb994 <_ZN11LevelObject11setMetatypeEi>
  58df9c:	e5943064 	ldr	r3, [r4, #100]
  58dfa0:	e5982000 	ldr	r2, [r8]
  58dfa4:	e1a00007 	mov	r0, r7
  58dfa8:	e1a01003 	mov	r1, r3
  58dfac:	e5933000 	ldr	r3, [r3]
  58dfb0:	e592407c 	ldr	r4, [r2, #124]
  58dfb4:	e1a0e00f 	mov	lr, pc
  58dfb8:	e593f06c 	ldr	pc, [r3, #108]
  58dfbc:	e1a00008 	mov	r0, r8
  58dfc0:	e1a01007 	mov	r1, r7
  58dfc4:	e12fff34 	blx	r4
  58dfc8:	e59f32a8 	ldr	r3, [pc, #680]	; 58e278 <_ZN12CharacterTab10onSetValueERKSs+0xbe8>
  58dfcc:	e1a01008 	mov	r1, r8
  58dfd0:	e3a02002 	mov	r2, #2	; 0x2
  58dfd4:	e7954003 	ldr	r4, [r5, r3]
  58dfd8:	e1a00004 	mov	r0, r4
  58dfdc:	eb013f1d 	bl	5ddc58 <_ZN17GameObjectManager3AddEP11LevelObjecti>
  58dfe0:	e59f11e0 	ldr	r1, [pc, #480]	; 58e1c8 <_ZN12CharacterTab10onSetValueERKSs+0xb38>
  58dfe4:	e1a00004 	mov	r0, r4
  58dfe8:	e1a02008 	mov	r2, r8
  58dfec:	e08f1001 	add	r1, pc, r1
  58dff0:	eb01414d 	bl	5de52c <_ZN17GameObjectManager9MakeAliasEPKcP11LevelObject>
  58dff4:	eafffdd8 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58dff8:	e59f11cc 	ldr	r1, [pc, #460]	; 58e1cc <_ZN12CharacterTab10onSetValueERKSs+0xb3c>
  58dffc:	e1a00008 	mov	r0, r8
  58e000:	e08f1001 	add	r1, pc, r1
  58e004:	eb1b819f 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58e008:	e3500000 	cmp	r0, #0	; 0x0
  58e00c:	0a00000b 	beq	58e040 <_ZN12CharacterTab10onSetValueERKSs+0x9b0>
  58e010:	e59f11b8 	ldr	r1, [pc, #440]	; 58e1d0 <_ZN12CharacterTab10onSetValueERKSs+0xb40>
  58e014:	e1a00008 	mov	r0, r8
  58e018:	e08f1001 	add	r1, pc, r1
  58e01c:	eb1b8199 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58e020:	e3500000 	cmp	r0, #0	; 0x0
  58e024:	1a00000b 	bne	58e058 <_ZN12CharacterTab10onSetValueERKSs+0x9c8>
  58e028:	e59f2224 	ldr	r2, [pc, #548]	; 58e254 <_ZN12CharacterTab10onSetValueERKSs+0xbc4>
  58e02c:	e5943064 	ldr	r3, [r4, #100]
  58e030:	e7952002 	ldr	r2, [r5, r2]
  58e034:	e5922000 	ldr	r2, [r2]
  58e038:	e5832960 	str	r2, [r3, #2400]
  58e03c:	eafffdc6 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58e040:	e59f320c 	ldr	r3, [pc, #524]	; 58e254 <_ZN12CharacterTab10onSetValueERKSs+0xbc4>
  58e044:	e5940064 	ldr	r0, [r4, #100]
  58e048:	e7953003 	ldr	r3, [r5, r3]
  58e04c:	e5931000 	ldr	r1, [r3]
  58e050:	ebff9e7e 	bl	575a50 <_ZN9Character16aiSetDestinationEP11LevelObject>
  58e054:	eafffdc0 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58e058:	e59f1174 	ldr	r1, [pc, #372]	; 58e1d4 <_ZN12CharacterTab10onSetValueERKSs+0xb44>
  58e05c:	e1a00008 	mov	r0, r8
  58e060:	e08f1001 	add	r1, pc, r1
  58e064:	eb1b8187 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58e068:	e3500000 	cmp	r0, #0	; 0x0
  58e06c:	1a000006 	bne	58e08c <_ZN12CharacterTab10onSetValueERKSs+0x9fc>
  58e070:	e59f21dc 	ldr	r2, [pc, #476]	; 58e254 <_ZN12CharacterTab10onSetValueERKSs+0xbc4>
  58e074:	e5943064 	ldr	r3, [r4, #100]
  58e078:	e7952002 	ldr	r2, [r5, r2]
  58e07c:	e5922000 	ldr	r2, [r2]
  58e080:	e5922960 	ldr	r2, [r2, #2400]
  58e084:	e5832960 	str	r2, [r3, #2400]
  58e088:	eafffdb3 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58e08c:	e59f1144 	ldr	r1, [pc, #324]	; 58e1d8 <_ZN12CharacterTab10onSetValueERKSs+0xb48>
  58e090:	e1a00008 	mov	r0, r8
  58e094:	e08f1001 	add	r1, pc, r1
  58e098:	eb1b817a 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58e09c:	e3500000 	cmp	r0, #0	; 0x0
  58e0a0:	1a00000f 	bne	58e0e4 <_ZN12CharacterTab10onSetValueERKSs+0xa54>
  58e0a4:	e59f31a8 	ldr	r3, [pc, #424]	; 58e254 <_ZN12CharacterTab10onSetValueERKSs+0xbc4>
  58e0a8:	e7953003 	ldr	r3, [r5, r3]
  58e0ac:	e5933000 	ldr	r3, [r3]
  58e0b0:	e5931960 	ldr	r1, [r3, #2400]
  58e0b4:	e3510000 	cmp	r1, #0	; 0x0
  58e0b8:	0afffda7 	beq	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58e0bc:	e591304c 	ldr	r3, [r1, #76]
  58e0c0:	e5d33020 	ldrb	r3, [r3, #32]
  58e0c4:	e3530000 	cmp	r3, #0	; 0x0
  58e0c8:	0afffda3 	beq	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58e0cc:	e5943064 	ldr	r3, [r4, #100]
  58e0d0:	e1a00003 	mov	r0, r3
  58e0d4:	e5933000 	ldr	r3, [r3]
  58e0d8:	e1a0e00f 	mov	lr, pc
  58e0dc:	e593f088 	ldr	pc, [r3, #136]
  58e0e0:	eafffd9d 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58e0e4:	e59f10f0 	ldr	r1, [pc, #240]	; 58e1dc <_ZN12CharacterTab10onSetValueERKSs+0xb4c>
  58e0e8:	e1a00008 	mov	r0, r8
  58e0ec:	e08f1001 	add	r1, pc, r1
  58e0f0:	eb1b8164 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58e0f4:	e3500000 	cmp	r0, #0	; 0x0
  58e0f8:	1a000081 	bne	58e304 <_ZN12CharacterTab10onSetValueERKSs+0xc74>
  58e0fc:	e5943064 	ldr	r3, [r4, #100]
  58e100:	e1a00003 	mov	r0, r3
  58e104:	e5933000 	ldr	r3, [r3]
  58e108:	e1a0e00f 	mov	lr, pc
  58e10c:	e593f140 	ldr	pc, [r3, #320]
  58e110:	e3500000 	cmp	r0, #0	; 0x0
  58e114:	0afffd90 	beq	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58e118:	e5943064 	ldr	r3, [r4, #100]
  58e11c:	e1a00003 	mov	r0, r3
  58e120:	e5933000 	ldr	r3, [r3]
  58e124:	e1a0e00f 	mov	lr, pc
  58e128:	e593f1e0 	ldr	pc, [r3, #480]
  58e12c:	eafffd8a 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58e130:	c7ea6000 	.word	0xc7ea6000
  58e134:	46ea6000 	.word	0x46ea6000
  58e138:	43ff8000 	.word	0x43ff8000
  58e13c:	008f7e00 	.word	0x008f7e00
  58e140:	00004038 	.word	0x00004038
  58e144:	007c1b3c 	.word	0x007c1b3c
  58e148:	00004638 	.word	0x00004638
  58e14c:	007c1a9c 	.word	0x007c1a9c
  58e150:	007c1964 	.word	0x007c1964
  58e154:	007c1954 	.word	0x007c1954
  58e158:	007a90c0 	.word	0x007a90c0
  58e15c:	007c18e4 	.word	0x007c18e4
  58e160:	007c18d4 	.word	0x007c18d4
  58e164:	007c104c 	.word	0x007c104c
  58e168:	0079dd90 	.word	0x0079dd90
  58e16c:	007a8fb4 	.word	0x007a8fb4
  58e170:	007c1a28 	.word	0x007c1a28
  58e174:	0079ebe8 	.word	0x0079ebe8
  58e178:	007c1074 	.word	0x007c1074
  58e17c:	007c1070 	.word	0x007c1070
  58e180:	007c1070 	.word	0x007c1070
  58e184:	007c106c 	.word	0x007c106c
  58e188:	007c106c 	.word	0x007c106c
  58e18c:	007c1070 	.word	0x007c1070
  58e190:	007c1078 	.word	0x007c1078
  58e194:	007c1074 	.word	0x007c1074
  58e198:	007c0f9c 	.word	0x007c0f9c
  58e19c:	007c105c 	.word	0x007c105c
  58e1a0:	007c0f64 	.word	0x007c0f64
  58e1a4:	007c0f64 	.word	0x007c0f64
  58e1a8:	007c0ed8 	.word	0x007c0ed8
  58e1ac:	007c0ed4 	.word	0x007c0ed4
  58e1b0:	007c0ed0 	.word	0x007c0ed0
  58e1b4:	007c0e58 	.word	0x007c0e58
  58e1b8:	007c0764 	.word	0x007c0764
  58e1bc:	007c0d28 	.word	0x007c0d28
  58e1c0:	00003d74 	.word	0x00003d74
  58e1c4:	007c0678 	.word	0x007c0678
  58e1c8:	007c0c28 	.word	0x007c0c28
  58e1cc:	007c0aac 	.word	0x007c0aac
  58e1d0:	007c0a6c 	.word	0x007c0a6c
  58e1d4:	007c0a34 	.word	0x007c0a34
  58e1d8:	007c0bc4 	.word	0x007c0bc4
  58e1dc:	007c0b8c 	.word	0x007c0b8c
  58e1e0:	007c0c84 	.word	0x007c0c84
  58e1e4:	007c07b4 	.word	0x007c07b4
  58e1e8:	007b9a14 	.word	0x007b9a14
  58e1ec:	007c078c 	.word	0x007c078c
  58e1f0:	007c0758 	.word	0x007c0758
  58e1f4:	007c074c 	.word	0x007c074c
  58e1f8:	007c0874 	.word	0x007c0874
  58e1fc:	007c0d0c 	.word	0x007c0d0c
  58e200:	007c1094 	.word	0x007c1094
  58e204:	007c0d14 	.word	0x007c0d14
  58e208:	007c0e00 	.word	0x007c0e00
  58e20c:	007b99bc 	.word	0x007b99bc
  58e210:	007c0a18 	.word	0x007c0a18
  58e214:	007c0a1c 	.word	0x007c0a1c
  58e218:	007c0950 	.word	0x007c0950
  58e21c:	007c0950 	.word	0x007c0950
  58e220:	007c0944 	.word	0x007c0944
  58e224:	007c0848 	.word	0x007c0848
  58e228:	007c0844 	.word	0x007c0844
  58e22c:	007c09a8 	.word	0x007c09a8
  58e230:	007c09bc 	.word	0x007c09bc
  58e234:	007c094c 	.word	0x007c094c
  58e238:	007c0910 	.word	0x007c0910
  58e23c:	007c0838 	.word	0x007c0838
  58e240:	007c0894 	.word	0x007c0894
  58e244:	007c088c 	.word	0x007c088c
  58e248:	007c0848 	.word	0x007c0848
  58e24c:	007bfd98 	.word	0x007bfd98
  58e250:	007c0c24 	.word	0x007c0c24
  58e254:	00003748 	.word	0x00003748
  58e258:	007c0770 	.word	0x007c0770
  58e25c:	007c0780 	.word	0x007c0780
  58e260:	007c06b4 	.word	0x007c06b4
  58e264:	007c069c 	.word	0x007c069c
  58e268:	007c0688 	.word	0x007c0688
  58e26c:	007bfad0 	.word	0x007bfad0
  58e270:	007bfb08 	.word	0x007bfb08
  58e274:	000030c8 	.word	0x000030c8
  58e278:	00003600 	.word	0x00003600
  58e27c:	007bf95c 	.word	0x007bf95c
  58e280:	007bfa28 	.word	0x007bfa28
  58e284:	007bf914 	.word	0x007bf914
  58e288:	007bf874 	.word	0x007bf874
  58e28c:	007bf884 	.word	0x007bf884
  58e290:	007bf858 	.word	0x007bf858
  58e294:	007bf868 	.word	0x007bf868
  58e298:	007bf94c 	.word	0x007bf94c
  58e29c:	007bf850 	.word	0x007bf850
  58e2a0:	007bf894 	.word	0x007bf894
  58e2a4:	007bf8e0 	.word	0x007bf8e0
  58e2a8:	007c0794 	.word	0x007c0794
  58e2ac:	007bf350 	.word	0x007bf350
  58e2b0:	007bf360 	.word	0x007bf360
  58e2b4:	007bf380 	.word	0x007bf380
  58e2b8:	007bf318 	.word	0x007bf318
  58e2bc:	007bf334 	.word	0x007bf334
  58e2c0:	007bf350 	.word	0x007bf350
  58e2c4:	007bf354 	.word	0x007bf354
  58e2c8:	007bf58c 	.word	0x007bf58c
  58e2cc:	007c0540 	.word	0x007c0540
  58e2d0:	00000f28 	.word	0x00000f28
  58e2d4:	000005f8 	.word	0x000005f8
  58e2d8:	00000d30 	.word	0x00000d30
  58e2dc:	00002d50 	.word	0x00002d50
  58e2e0:	007bea78 	.word	0x007bea78
  58e2e4:	00002340 	.word	0x00002340
  58e2e8:	007c0270 	.word	0x007c0270
  58e2ec:	007c0268 	.word	0x007c0268
  58e2f0:	007c0264 	.word	0x007c0264
  58e2f4:	007c0150 	.word	0x007c0150
  58e2f8:	007c0094 	.word	0x007c0094
  58e2fc:	007c00b8 	.word	0x007c00b8
  58e300:	007bf8ac 	.word	0x007bf8ac
  58e304:	e51f112c 	ldr	r1, [pc, #-300]	; 58e1e0 <_ZN12CharacterTab10onSetValueERKSs+0xb50>
  58e308:	e1a00008 	mov	r0, r8
  58e30c:	e08f1001 	add	r1, pc, r1
  58e310:	eb1b80dc 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58e314:	e3500000 	cmp	r0, #0	; 0x0
  58e318:	03a02001 	moveq	r2, #1	; 0x1
  58e31c:	05943064 	ldreq	r3, [r4, #100]
  58e320:	05c32735 	strbeq	r2, [r3, #1845]
  58e324:	0afffd0c 	beq	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58e328:	e51f114c 	ldr	r1, [pc, #-332]	; 58e1e4 <_ZN12CharacterTab10onSetValueERKSs+0xb54>
  58e32c:	e1a00008 	mov	r0, r8
  58e330:	e08f1001 	add	r1, pc, r1
  58e334:	eb1b80d3 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58e338:	e3500000 	cmp	r0, #0	; 0x0
  58e33c:	0a00001c 	beq	58e3b4 <_ZN12CharacterTab10onSetValueERKSs+0xd24>
  58e340:	e51f1160 	ldr	r1, [pc, #-352]	; 58e1e8 <_ZN12CharacterTab10onSetValueERKSs+0xb58>
  58e344:	e1a00008 	mov	r0, r8
  58e348:	e08f1001 	add	r1, pc, r1
  58e34c:	eb1b80cd 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58e350:	e2502000 	subs	r2, r0, #0	; 0x0
  58e354:	0a00007b 	beq	58e548 <_ZN12CharacterTab10onSetValueERKSs+0xeb8>
  58e358:	e51f1174 	ldr	r1, [pc, #-372]	; 58e1ec <_ZN12CharacterTab10onSetValueERKSs+0xb5c>
  58e35c:	e1a00008 	mov	r0, r8
  58e360:	e08f1001 	add	r1, pc, r1
  58e364:	eb1b80c7 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58e368:	e2502000 	subs	r2, r0, #0	; 0x0
  58e36c:	0a00006b 	beq	58e520 <_ZN12CharacterTab10onSetValueERKSs+0xe90>
  58e370:	e51f1188 	ldr	r1, [pc, #-392]	; 58e1f0 <_ZN12CharacterTab10onSetValueERKSs+0xb60>
  58e374:	e1a00008 	mov	r0, r8
  58e378:	e08f1001 	add	r1, pc, r1
  58e37c:	eb1b80c1 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58e380:	e2502000 	subs	r2, r0, #0	; 0x0
  58e384:	0a000023 	beq	58e418 <_ZN12CharacterTab10onSetValueERKSs+0xd88>
  58e388:	e51f119c 	ldr	r1, [pc, #-412]	; 58e1f4 <_ZN12CharacterTab10onSetValueERKSs+0xb64>
  58e38c:	e1a00008 	mov	r0, r8
  58e390:	e08f1001 	add	r1, pc, r1
  58e394:	eb1b80bb 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58e398:	e3500000 	cmp	r0, #0	; 0x0
  58e39c:	1a00000b 	bne	58e3d0 <_ZN12CharacterTab10onSetValueERKSs+0xd40>
  58e3a0:	e5943064 	ldr	r3, [r4, #100]
  58e3a4:	e5932008 	ldr	r2, [r3, #8]
  58e3a8:	e3822b02 	orr	r2, r2, #2048	; 0x800
  58e3ac:	e5832008 	str	r2, [r3, #8]
  58e3b0:	eafffce9 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58e3b4:	e51f3168 	ldr	r3, [pc, #-360]	; 58e254 <_ZN12CharacterTab10onSetValueERKSs+0xbc4>
  58e3b8:	e3001182 	movw	r1, #386	; 0x182
  58e3bc:	e3a02001 	mov	r2, #1	; 0x1
  58e3c0:	e7953003 	ldr	r3, [r5, r3]
  58e3c4:	e5930000 	ldr	r0, [r3]
  58e3c8:	ebfc9974 	bl	4b49a0 <_ZN6Player7RespawnEib>
  58e3cc:	eafffce2 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58e3d0:	e51f11e0 	ldr	r1, [pc, #-480]	; 58e1f8 <_ZN12CharacterTab10onSetValueERKSs+0xb68>
  58e3d4:	e1a00008 	mov	r0, r8
  58e3d8:	e08f1001 	add	r1, pc, r1
  58e3dc:	eb1b80a9 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58e3e0:	e3500000 	cmp	r0, #0	; 0x0
  58e3e4:	0a000021 	beq	58e470 <_ZN12CharacterTab10onSetValueERKSs+0xde0>
  58e3e8:	e51f11f4 	ldr	r1, [pc, #-500]	; 58e1fc <_ZN12CharacterTab10onSetValueERKSs+0xb6c>
  58e3ec:	e1a00008 	mov	r0, r8
  58e3f0:	e08f1001 	add	r1, pc, r1
  58e3f4:	eb1b80a3 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58e3f8:	e3500000 	cmp	r0, #0	; 0x0
  58e3fc:	1a000010 	bne	58e444 <_ZN12CharacterTab10onSetValueERKSs+0xdb4>
  58e400:	eef77a00 	fconsts	s15, #112
  58e404:	e5943064 	ldr	r3, [r4, #100]
  58e408:	edc47a51 	fsts	s15, [r4, #324]
  58e40c:	ee172a90 	fmrs	r2, s15
  58e410:	e5832524 	str	r2, [r3, #1316]
  58e414:	eafffcd0 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58e418:	e51f1220 	ldr	r1, [pc, #-544]	; 58e200 <_ZN12CharacterTab10onSetValueERKSs+0xb70>
  58e41c:	e28d7f61 	add	r7, sp, #388	; 0x184
  58e420:	e1a00007 	mov	r0, r7
  58e424:	e08f1001 	add	r1, pc, r1
  58e428:	ebf78b77 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  58e42c:	e51f31bc 	ldr	r3, [pc, #-444]	; 58e278 <_ZN12CharacterTab10onSetValueERKSs+0xbe8>
  58e430:	e1a01007 	mov	r1, r7
  58e434:	e5942064 	ldr	r2, [r4, #100]
  58e438:	e7950003 	ldr	r0, [r5, r3]
  58e43c:	eb01403a 	bl	5de52c <_ZN17GameObjectManager9MakeAliasEPKcP11LevelObject>
  58e440:	eafffcc5 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58e444:	e51f1248 	ldr	r1, [pc, #-584]	; 58e204 <_ZN12CharacterTab10onSetValueERKSs+0xb74>
  58e448:	e1a00008 	mov	r0, r8
  58e44c:	e08f1001 	add	r1, pc, r1
  58e450:	eb1b808c 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58e454:	e3500000 	cmp	r0, #0	; 0x0
  58e458:	1a000007 	bne	58e47c <_ZN12CharacterTab10onSetValueERKSs+0xdec>
  58e45c:	e5942064 	ldr	r2, [r4, #100]
  58e460:	e3a0307d 	mov	r3, #125	; 0x7d
  58e464:	e58431cc 	str	r3, [r4, #460]
  58e468:	e582352c 	str	r3, [r2, #1324]
  58e46c:	eafffcba 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58e470:	e5940064 	ldr	r0, [r4, #100]
  58e474:	ebffc733 	bl	580148 <_ZN9Character9setOnFireEv>
  58e478:	eafffcb7 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58e47c:	e51f127c 	ldr	r1, [pc, #-636]	; 58e208 <_ZN12CharacterTab10onSetValueERKSs+0xb78>
  58e480:	e1a00008 	mov	r0, r8
  58e484:	e08f1001 	add	r1, pc, r1
  58e488:	eb1b807e 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58e48c:	e3500000 	cmp	r0, #0	; 0x0
  58e490:	03a02001 	moveq	r2, #1	; 0x1
  58e494:	05943064 	ldreq	r3, [r4, #100]
  58e498:	05c32755 	strbeq	r2, [r3, #1877]
  58e49c:	0afffcae 	beq	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58e4a0:	e51f129c 	ldr	r1, [pc, #-668]	; 58e20c <_ZN12CharacterTab10onSetValueERKSs+0xb7c>
  58e4a4:	e1a00008 	mov	r0, r8
  58e4a8:	e08f1001 	add	r1, pc, r1
  58e4ac:	eb1b8075 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58e4b0:	e3500000 	cmp	r0, #0	; 0x0
  58e4b4:	0a00006b 	beq	58e668 <_ZN12CharacterTab10onSetValueERKSs+0xfd8>
  58e4b8:	e51f12b0 	ldr	r1, [pc, #-688]	; 58e210 <_ZN12CharacterTab10onSetValueERKSs+0xb80>
  58e4bc:	e1a00008 	mov	r0, r8
  58e4c0:	e08f1001 	add	r1, pc, r1
  58e4c4:	eb1b806f 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58e4c8:	e3500000 	cmp	r0, #0	; 0x0
  58e4cc:	0a00005e 	beq	58e64c <_ZN12CharacterTab10onSetValueERKSs+0xfbc>
  58e4d0:	e51f12c4 	ldr	r1, [pc, #-708]	; 58e214 <_ZN12CharacterTab10onSetValueERKSs+0xb84>
  58e4d4:	e1a00008 	mov	r0, r8
  58e4d8:	e08f1001 	add	r1, pc, r1
  58e4dc:	eb1b8069 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58e4e0:	e3500000 	cmp	r0, #0	; 0x0
  58e4e4:	1a000029 	bne	58e590 <_ZN12CharacterTab10onSetValueERKSs+0xf00>
  58e4e8:	e5940064 	ldr	r0, [r4, #100]
  58e4ec:	ebff71fe 	bl	56acec <_ZNK9Character8isPlayerEv>
  58e4f0:	e3500000 	cmp	r0, #0	; 0x0
  58e4f4:	0a00001d 	beq	58e570 <_ZN12CharacterTab10onSetValueERKSs+0xee0>
  58e4f8:	e5943064 	ldr	r3, [r4, #100]
  58e4fc:	e5942180 	ldr	r2, [r4, #384]
  58e500:	e5832a0c 	str	r2, [r3, #2572]
  58e504:	e5943064 	ldr	r3, [r4, #100]
  58e508:	e5941180 	ldr	r1, [r4, #384]
  58e50c:	e1a00003 	mov	r0, r3
  58e510:	e5933000 	ldr	r3, [r3]
  58e514:	e1a0e00f 	mov	lr, pc
  58e518:	e593f120 	ldr	pc, [r3, #288]
  58e51c:	eafffc8e 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58e520:	e51f32b0 	ldr	r3, [pc, #-688]	; 58e278 <_ZN12CharacterTab10onSetValueERKSs+0xbe8>
  58e524:	e5941064 	ldr	r1, [r4, #100]
  58e528:	e7950003 	ldr	r0, [r5, r3]
  58e52c:	eb0142c0 	bl	5df034 <_ZN17GameObjectManager7disableEP11LevelObjectb>
  58e530:	e5943064 	ldr	r3, [r4, #100]
  58e534:	e1a00003 	mov	r0, r3
  58e538:	e5933000 	ldr	r3, [r3]
  58e53c:	e1a0e00f 	mov	lr, pc
  58e540:	e593f100 	ldr	pc, [r3, #256]
  58e544:	eafffc84 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58e548:	e51f32d8 	ldr	r3, [pc, #-728]	; 58e278 <_ZN12CharacterTab10onSetValueERKSs+0xbe8>
  58e54c:	e5941064 	ldr	r1, [r4, #100]
  58e550:	e7950003 	ldr	r0, [r5, r3]
  58e554:	eb0142b6 	bl	5df034 <_ZN17GameObjectManager7disableEP11LevelObjectb>
  58e558:	e5943064 	ldr	r3, [r4, #100]
  58e55c:	e1a00003 	mov	r0, r3
  58e560:	e5933000 	ldr	r3, [r3]
  58e564:	e1a0e00f 	mov	lr, pc
  58e568:	e593f100 	ldr	pc, [r3, #256]
  58e56c:	eafffc7a 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58e570:	e5940064 	ldr	r0, [r4, #100]
  58e574:	ebffc681 	bl	57ff80 <_ZNK9Character17getPreviousWeaponEv>
  58e578:	e3700001 	cmn	r0, #1	; 0x1
  58e57c:	1affffdd 	bne	58e4f8 <_ZN12CharacterTab10onSetValueERKSs+0xe68>
  58e580:	e5940064 	ldr	r0, [r4, #100]
  58e584:	e5901a0c 	ldr	r1, [r0, #2572]
  58e588:	ebffc67e 	bl	57ff88 <_ZN9Character17setPreviousWeaponEi>
  58e58c:	eaffffd9 	b	58e4f8 <_ZN12CharacterTab10onSetValueERKSs+0xe68>
  58e590:	e51f1380 	ldr	r1, [pc, #-896]	; 58e218 <_ZN12CharacterTab10onSetValueERKSs+0xb88>
  58e594:	e1a00008 	mov	r0, r8
  58e598:	e08f1001 	add	r1, pc, r1
  58e59c:	eb1b8039 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58e5a0:	e3500000 	cmp	r0, #0	; 0x0
  58e5a4:	0a00007a 	beq	58e794 <_ZN12CharacterTab10onSetValueERKSs+0x1104>
  58e5a8:	e51f1394 	ldr	r1, [pc, #-916]	; 58e21c <_ZN12CharacterTab10onSetValueERKSs+0xb8c>
  58e5ac:	e1a00008 	mov	r0, r8
  58e5b0:	e08f1001 	add	r1, pc, r1
  58e5b4:	eb1b8033 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58e5b8:	e3500000 	cmp	r0, #0	; 0x0
  58e5bc:	0a00005e 	beq	58e73c <_ZN12CharacterTab10onSetValueERKSs+0x10ac>
  58e5c0:	e51f13a8 	ldr	r1, [pc, #-936]	; 58e220 <_ZN12CharacterTab10onSetValueERKSs+0xb90>
  58e5c4:	e1a00008 	mov	r0, r8
  58e5c8:	e08f1001 	add	r1, pc, r1
  58e5cc:	eb1b802d 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58e5d0:	e3500000 	cmp	r0, #0	; 0x0
  58e5d4:	0a000074 	beq	58e7ac <_ZN12CharacterTab10onSetValueERKSs+0x111c>
  58e5d8:	e51f13bc 	ldr	r1, [pc, #-956]	; 58e224 <_ZN12CharacterTab10onSetValueERKSs+0xb94>
  58e5dc:	e1a00008 	mov	r0, r8
  58e5e0:	e08f1001 	add	r1, pc, r1
  58e5e4:	eb1b8027 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58e5e8:	e3500000 	cmp	r0, #0	; 0x0
  58e5ec:	0a000047 	beq	58e710 <_ZN12CharacterTab10onSetValueERKSs+0x1080>
  58e5f0:	e51f13d0 	ldr	r1, [pc, #-976]	; 58e228 <_ZN12CharacterTab10onSetValueERKSs+0xb98>
  58e5f4:	e1a00008 	mov	r0, r8
  58e5f8:	e08f1001 	add	r1, pc, r1
  58e5fc:	eb1b8021 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58e600:	e3500000 	cmp	r0, #0	; 0x0
  58e604:	0a00002b 	beq	58e6b8 <_ZN12CharacterTab10onSetValueERKSs+0x1028>
  58e608:	e51f13e4 	ldr	r1, [pc, #-996]	; 58e22c <_ZN12CharacterTab10onSetValueERKSs+0xb9c>
  58e60c:	e1a00008 	mov	r0, r8
  58e610:	e08f1001 	add	r1, pc, r1
  58e614:	eb1b801b 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58e618:	e3500000 	cmp	r0, #0	; 0x0
  58e61c:	0a000020 	beq	58e6a4 <_ZN12CharacterTab10onSetValueERKSs+0x1014>
  58e620:	e51f13f8 	ldr	r1, [pc, #-1016]	; 58e230 <_ZN12CharacterTab10onSetValueERKSs+0xba0>
  58e624:	e1a00008 	mov	r0, r8
  58e628:	e08f1001 	add	r1, pc, r1
  58e62c:	eb1b8015 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58e630:	e3500000 	cmp	r0, #0	; 0x0
  58e634:	1a00000f 	bne	58e678 <_ZN12CharacterTab10onSetValueERKSs+0xfe8>
  58e638:	e5943064 	ldr	r3, [r4, #100]
  58e63c:	edd47a4c 	flds	s15, [r4, #304]
  58e640:	ee172a90 	fmrs	r2, s15
  58e644:	e583293c 	str	r2, [r3, #2364]
  58e648:	eafffc43 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58e64c:	e51f3400 	ldr	r3, [pc, #-1024]	; 58e254 <_ZN12CharacterTab10onSetValueERKSs+0xbc4>
  58e650:	e3a02001 	mov	r2, #1	; 0x1
  58e654:	e5941180 	ldr	r1, [r4, #384]
  58e658:	e7953003 	ldr	r3, [r5, r3]
  58e65c:	e5930000 	ldr	r0, [r3]
  58e660:	ebfc9756 	bl	4b43c0 <_ZN6Player9addWeaponEib>
  58e664:	eafffc3c 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58e668:	e5940064 	ldr	r0, [r4, #100]
  58e66c:	e3a01001 	mov	r1, #1	; 0x1
  58e670:	ebffcb39 	bl	58135c <_ZN9Character4fleeEb>
  58e674:	eafffc38 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58e678:	e51f144c 	ldr	r1, [pc, #-1100]	; 58e234 <_ZN12CharacterTab10onSetValueERKSs+0xba4>
  58e67c:	e1a00008 	mov	r0, r8
  58e680:	e08f1001 	add	r1, pc, r1
  58e684:	eb1b7fff 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58e688:	e3500000 	cmp	r0, #0	; 0x0
  58e68c:	1a000014 	bne	58e6e4 <_ZN12CharacterTab10onSetValueERKSs+0x1054>
  58e690:	e5943064 	ldr	r3, [r4, #100]
  58e694:	edd47a4d 	flds	s15, [r4, #308]
  58e698:	ee172a90 	fmrs	r2, s15
  58e69c:	e5832938 	str	r2, [r3, #2360]
  58e6a0:	eafffc2d 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58e6a4:	e594112c 	ldr	r1, [r4, #300]
  58e6a8:	e3a02000 	mov	r2, #0	; 0x0
  58e6ac:	e5940064 	ldr	r0, [r4, #100]
  58e6b0:	ebffc009 	bl	57e6dc <_ZN9Character8setGuardEfb>
  58e6b4:	eafffc28 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58e6b8:	ebf809d9 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  58e6bc:	e51f3470 	ldr	r3, [pc, #-1136]	; 58e254 <_ZN12CharacterTab10onSetValueERKSs+0xbc4>
  58e6c0:	e7954003 	ldr	r4, [r5, r3]
  58e6c4:	e5943000 	ldr	r3, [r4]
  58e6c8:	e5931700 	ldr	r1, [r3, #1792]
  58e6cc:	ebfaf359 	bl	44b438 <_ZN13WeaponManager14lockAllWeaponsER11WeaponInfos>
  58e6d0:	ebf809d3 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  58e6d4:	e5943000 	ldr	r3, [r4]
  58e6d8:	e5931700 	ldr	r1, [r3, #1792]
  58e6dc:	ebfaf24e 	bl	44b01c <_ZN13WeaponManager14toggleFullListER11WeaponInfos>
  58e6e0:	eafffc1d 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58e6e4:	e51f14b4 	ldr	r1, [pc, #-1204]	; 58e238 <_ZN12CharacterTab10onSetValueERKSs+0xba8>
  58e6e8:	e1a00008 	mov	r0, r8
  58e6ec:	e08f1001 	add	r1, pc, r1
  58e6f0:	eb1b7fe4 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58e6f4:	e3500000 	cmp	r0, #0	; 0x0
  58e6f8:	1a000035 	bne	58e7d4 <_ZN12CharacterTab10onSetValueERKSs+0x1144>
  58e6fc:	e5943064 	ldr	r3, [r4, #100]
  58e700:	edd47a4e 	flds	s15, [r4, #312]
  58e704:	ee172a90 	fmrs	r2, s15
  58e708:	e5832940 	str	r2, [r3, #2368]
  58e70c:	eafffc12 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58e710:	ebf809c3 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  58e714:	e51f34c8 	ldr	r3, [pc, #-1224]	; 58e254 <_ZN12CharacterTab10onSetValueERKSs+0xbc4>
  58e718:	e7954003 	ldr	r4, [r5, r3]
  58e71c:	e5943000 	ldr	r3, [r4]
  58e720:	e5931700 	ldr	r1, [r3, #1792]
  58e724:	ebfaf365 	bl	44b4c0 <_ZN13WeaponManager16unlockAllWeaponsER11WeaponInfos>
  58e728:	ebf809bd 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  58e72c:	e5943000 	ldr	r3, [r4]
  58e730:	e5931700 	ldr	r1, [r3, #1792]
  58e734:	ebfaf238 	bl	44b01c <_ZN13WeaponManager14toggleFullListER11WeaponInfos>
  58e738:	eafffc07 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58e73c:	ebf809b8 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  58e740:	e51f34f4 	ldr	r3, [pc, #-1268]	; 58e254 <_ZN12CharacterTab10onSetValueERKSs+0xbc4>
  58e744:	e5941180 	ldr	r1, [r4, #384]
  58e748:	e7954003 	ldr	r4, [r5, r3]
  58e74c:	e5943000 	ldr	r3, [r4]
  58e750:	e5932700 	ldr	r2, [r3, #1792]
  58e754:	ebfaf643 	bl	44c068 <_ZN13WeaponManager15getWeaponInListEiR11WeaponInfos>
  58e758:	e1a07000 	mov	r7, r0
  58e75c:	ebf809b0 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  58e760:	e1a0a000 	mov	sl, r0
  58e764:	e1a00007 	mov	r0, r7
  58e768:	ebfaed6f 	bl	449d2c <_ZNK6Weapon11getAmmoTypeEv>
  58e76c:	e1a08000 	mov	r8, r0
  58e770:	e1a00007 	mov	r0, r7
  58e774:	ebfaed6e 	bl	449d34 <_ZNK6Weapon11getClipSizeEv>
  58e778:	e5943000 	ldr	r3, [r4]
  58e77c:	e1a01008 	mov	r1, r8
  58e780:	e5933700 	ldr	r3, [r3, #1792]
  58e784:	e1a02000 	mov	r2, r0
  58e788:	e1a0000a 	mov	r0, sl
  58e78c:	ebfafd2b 	bl	44dc40 <_ZN13WeaponManager7addAmmoEiiR11WeaponInfos>
  58e790:	eafffbf1 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58e794:	e51f3548 	ldr	r3, [pc, #-1352]	; 58e254 <_ZN12CharacterTab10onSetValueERKSs+0xbc4>
  58e798:	e5941180 	ldr	r1, [r4, #384]
  58e79c:	e7953003 	ldr	r3, [r5, r3]
  58e7a0:	e5930000 	ldr	r0, [r3]
  58e7a4:	ebfc9716 	bl	4b4404 <_ZN6Player12removeWeaponEi>
  58e7a8:	eafffbeb 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58e7ac:	ebf8099c 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  58e7b0:	e51f3564 	ldr	r3, [pc, #-1380]	; 58e254 <_ZN12CharacterTab10onSetValueERKSs+0xbc4>
  58e7b4:	e5941180 	ldr	r1, [r4, #384]
  58e7b8:	e7953003 	ldr	r3, [r5, r3]
  58e7bc:	e5933000 	ldr	r3, [r3]
  58e7c0:	e5932700 	ldr	r2, [r3, #1792]
  58e7c4:	ebfaf627 	bl	44c068 <_ZN13WeaponManager15getWeaponInListEiR11WeaponInfos>
  58e7c8:	e59431d4 	ldr	r3, [r4, #468]
  58e7cc:	e58030e4 	str	r3, [r0, #228]
  58e7d0:	eafffbe1 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58e7d4:	e51f15a0 	ldr	r1, [pc, #-1440]	; 58e23c <_ZN12CharacterTab10onSetValueERKSs+0xbac>
  58e7d8:	e1a00008 	mov	r0, r8
  58e7dc:	e08f1001 	add	r1, pc, r1
  58e7e0:	eb1b7fa8 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58e7e4:	e2502000 	subs	r2, r0, #0	; 0x0
  58e7e8:	0a0002e5 	beq	58f384 <_ZN12CharacterTab10onSetValueERKSs+0x1cf4>
  58e7ec:	e51f15b4 	ldr	r1, [pc, #-1460]	; 58e240 <_ZN12CharacterTab10onSetValueERKSs+0xbb0>
  58e7f0:	e1a00008 	mov	r0, r8
  58e7f4:	e08f1001 	add	r1, pc, r1
  58e7f8:	eb1b7fa2 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58e7fc:	e3500000 	cmp	r0, #0	; 0x0
  58e800:	0a0002d2 	beq	58f350 <_ZN12CharacterTab10onSetValueERKSs+0x1cc0>
  58e804:	e51f15c8 	ldr	r1, [pc, #-1480]	; 58e244 <_ZN12CharacterTab10onSetValueERKSs+0xbb4>
  58e808:	e1a00008 	mov	r0, r8
  58e80c:	e08f1001 	add	r1, pc, r1
  58e810:	eb1b7f9c 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58e814:	e3500000 	cmp	r0, #0	; 0x0
  58e818:	0a00004c 	beq	58e950 <_ZN12CharacterTab10onSetValueERKSs+0x12c0>
  58e81c:	e51f15dc 	ldr	r1, [pc, #-1500]	; 58e248 <_ZN12CharacterTab10onSetValueERKSs+0xbb8>
  58e820:	e1a00008 	mov	r0, r8
  58e824:	e08f1001 	add	r1, pc, r1
  58e828:	eb1b7f96 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58e82c:	e3500000 	cmp	r0, #0	; 0x0
  58e830:	1a000033 	bne	58e904 <_ZN12CharacterTab10onSetValueERKSs+0x1274>
  58e834:	e51f95c8 	ldr	r9, [pc, #-1480]	; 58e274 <_ZN12CharacterTab10onSetValueERKSs+0xbe4>
  58e838:	e7957009 	ldr	r7, [r5, r9]
  58e83c:	e5978000 	ldr	r8, [r7]
  58e840:	e3580000 	cmp	r8, #0	; 0x0
  58e844:	1a00001f 	bne	58e8c8 <_ZN12CharacterTab10onSetValueERKSs+0x1238>
  58e848:	e51f1604 	ldr	r1, [pc, #-1540]	; 58e24c <_ZN12CharacterTab10onSetValueERKSs+0xbbc>
  58e84c:	e3a03001 	mov	r3, #1	; 0x1
  58e850:	e3032551 	movw	r2, #13649	; 0x3551
  58e854:	e28000bc 	add	r0, r0, #188	; 0xbc
  58e858:	e08f1001 	add	r1, pc, r1
  58e85c:	ebf7f692 	bl	38c2ac <_Z11CustomAllocjPKcii>
  58e860:	e3a01001 	mov	r1, #1	; 0x1
  58e864:	e1a0a000 	mov	sl, r0
  58e868:	ebfc8079 	bl	4aea54 <_ZN4PathC1Eb>
  58e86c:	e1a0000a 	mov	r0, sl
  58e870:	e3001159 	movw	r1, #345	; 0x159
  58e874:	e587a000 	str	sl, [r7]
  58e878:	ebf8f445 	bl	3cb994 <_ZN11LevelObject11setMetatypeEi>
  58e87c:	e51f360c 	ldr	r3, [pc, #-1548]	; 58e278 <_ZN12CharacterTab10onSetValueERKSs+0xbe8>
  58e880:	e5971000 	ldr	r1, [r7]
  58e884:	e3a02002 	mov	r2, #2	; 0x2
  58e888:	e795a003 	ldr	sl, [r5, r3]
  58e88c:	e1a0000a 	mov	r0, sl
  58e890:	eb013cf0 	bl	5ddc58 <_ZN17GameObjectManager3AddEP11LevelObjecti>
  58e894:	e51f164c 	ldr	r1, [pc, #-1612]	; 58e250 <_ZN12CharacterTab10onSetValueERKSs+0xbc0>
  58e898:	e1a0000a 	mov	r0, sl
  58e89c:	e5972000 	ldr	r2, [r7]
  58e8a0:	e08f1001 	add	r1, pc, r1
  58e8a4:	eb013f20 	bl	5de52c <_ZN17GameObjectManager9MakeAliasEPKcP11LevelObject>
  58e8a8:	e5940064 	ldr	r0, [r4, #100]
  58e8ac:	e5971000 	ldr	r1, [r7]
  58e8b0:	e1a02008 	mov	r2, r8
  58e8b4:	e1a03008 	mov	r3, r8
  58e8b8:	e58d8000 	str	r8, [sp]
  58e8bc:	e58d8004 	str	r8, [sp, #4]
  58e8c0:	e58d8008 	str	r8, [sp, #8]
  58e8c4:	ebff6c16 	bl	569924 <_ZN9Character13setFollowPathEPK4Pathbbbii>
  58e8c8:	e51f367c 	ldr	r3, [pc, #-1660]	; 58e254 <_ZN12CharacterTab10onSetValueERKSs+0xbc4>
  58e8cc:	e28d404c 	add	r4, sp, #76	; 0x4c
  58e8d0:	e7952009 	ldr	r2, [r5, r9]
  58e8d4:	e1a00004 	mov	r0, r4
  58e8d8:	e7953003 	ldr	r3, [r5, r3]
  58e8dc:	e5927000 	ldr	r7, [r2]
  58e8e0:	e5933000 	ldr	r3, [r3]
  58e8e4:	e1a01003 	mov	r1, r3
  58e8e8:	e5933000 	ldr	r3, [r3]
  58e8ec:	e1a0e00f 	mov	lr, pc
  58e8f0:	e593f06c 	ldr	pc, [r3, #108]
  58e8f4:	e1a00007 	mov	r0, r7
  58e8f8:	e1a01004 	mov	r1, r4
  58e8fc:	ebfc80a2 	bl	4aeb8c <_ZN4Path11addWaypointEN6glitch4core8vector3dIfEE>
  58e900:	eafffb95 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58e904:	e51f16b4 	ldr	r1, [pc, #-1716]	; 58e258 <_ZN12CharacterTab10onSetValueERKSs+0xbc8>
  58e908:	e1a00008 	mov	r0, r8
  58e90c:	e08f1001 	add	r1, pc, r1
  58e910:	eb1b7f5c 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58e914:	e2507000 	subs	r7, r0, #0	; 0x0
  58e918:	0a00004f 	beq	58ea5c <_ZN12CharacterTab10onSetValueERKSs+0x13cc>
  58e91c:	e51f16c8 	ldr	r1, [pc, #-1736]	; 58e25c <_ZN12CharacterTab10onSetValueERKSs+0xbcc>
  58e920:	e1a00008 	mov	r0, r8
  58e924:	e08f1001 	add	r1, pc, r1
  58e928:	eb1b7f56 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58e92c:	e3500000 	cmp	r0, #0	; 0x0
  58e930:	1a00000f 	bne	58e974 <_ZN12CharacterTab10onSetValueERKSs+0x12e4>
  58e934:	e5943064 	ldr	r3, [r4, #100]
  58e938:	e5930914 	ldr	r0, [r3, #2324]
  58e93c:	e3500000 	cmp	r0, #0	; 0x0
  58e940:	0a000005 	beq	58e95c <_ZN12CharacterTab10onSetValueERKSs+0x12cc>
  58e944:	e28000a4 	add	r0, r0, #164	; 0xa4
  58e948:	ebfe155f 	bl	513ecc <_ZNKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS3_EE4sizeEv>
  58e94c:	eafffb82 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58e950:	e5940064 	ldr	r0, [r4, #100]
  58e954:	ebff6c82 	bl	569b64 <_ZN9Character15clearFollowPathEv>
  58e958:	eafffb7f 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58e95c:	e5930918 	ldr	r0, [r3, #2328]
  58e960:	e3500000 	cmp	r0, #0	; 0x0
  58e964:	0afffb7c 	beq	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58e968:	e28000a4 	add	r0, r0, #164	; 0xa4
  58e96c:	ebfe1556 	bl	513ecc <_ZNKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS3_EE4sizeEv>
  58e970:	eafffb79 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58e974:	e51f171c 	ldr	r1, [pc, #-1820]	; 58e260 <_ZN12CharacterTab10onSetValueERKSs+0xbd0>
  58e978:	e1a00008 	mov	r0, r8
  58e97c:	e08f1001 	add	r1, pc, r1
  58e980:	eb1b7f40 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58e984:	e3500000 	cmp	r0, #0	; 0x0
  58e988:	05d42113 	ldrbeq	r2, [r4, #275]
  58e98c:	05943064 	ldreq	r3, [r4, #100]
  58e990:	05c3291c 	strbeq	r2, [r3, #2332]
  58e994:	0afffb70 	beq	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58e998:	e51f173c 	ldr	r1, [pc, #-1852]	; 58e264 <_ZN12CharacterTab10onSetValueERKSs+0xbd4>
  58e99c:	e1a00008 	mov	r0, r8
  58e9a0:	e08f1001 	add	r1, pc, r1
  58e9a4:	eb1b7f37 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58e9a8:	e3500000 	cmp	r0, #0	; 0x0
  58e9ac:	05d42114 	ldrbeq	r2, [r4, #276]
  58e9b0:	05943064 	ldreq	r3, [r4, #100]
  58e9b4:	05c3291d 	strbeq	r2, [r3, #2333]
  58e9b8:	0afffb67 	beq	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58e9bc:	e51f175c 	ldr	r1, [pc, #-1884]	; 58e268 <_ZN12CharacterTab10onSetValueERKSs+0xbd8>
  58e9c0:	e1a00008 	mov	r0, r8
  58e9c4:	e08f1001 	add	r1, pc, r1
  58e9c8:	eb1b7f2e 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58e9cc:	e3500000 	cmp	r0, #0	; 0x0
  58e9d0:	05d42115 	ldrbeq	r2, [r4, #277]
  58e9d4:	05943064 	ldreq	r3, [r4, #100]
  58e9d8:	05c3291e 	strbeq	r2, [r3, #2334]
  58e9dc:	0afffb5e 	beq	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58e9e0:	e51f177c 	ldr	r1, [pc, #-1916]	; 58e26c <_ZN12CharacterTab10onSetValueERKSs+0xbdc>
  58e9e4:	e1a00008 	mov	r0, r8
  58e9e8:	e08f1001 	add	r1, pc, r1
  58e9ec:	eb1b7f25 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58e9f0:	e3500000 	cmp	r0, #0	; 0x0
  58e9f4:	0a00008d 	beq	58ec30 <_ZN12CharacterTab10onSetValueERKSs+0x15a0>
  58e9f8:	e51f1790 	ldr	r1, [pc, #-1936]	; 58e270 <_ZN12CharacterTab10onSetValueERKSs+0xbe0>
  58e9fc:	e1a00008 	mov	r0, r8
  58ea00:	e08f1001 	add	r1, pc, r1
  58ea04:	eb1b7f1f 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58ea08:	e3500000 	cmp	r0, #0	; 0x0
  58ea0c:	1a000030 	bne	58ead4 <_ZN12CharacterTab10onSetValueERKSs+0x1444>
  58ea10:	e5943064 	ldr	r3, [r4, #100]
  58ea14:	e3a0109f 	mov	r1, #159	; 0x9f
  58ea18:	e5d42107 	ldrb	r2, [r4, #263]
  58ea1c:	e3a08401 	mov	r8, #16777216	; 0x1000000
  58ea20:	e1a00003 	mov	r0, r3
  58ea24:	e3a09000 	mov	r9, #0	; 0x0
  58ea28:	e5933000 	ldr	r3, [r3]
  58ea2c:	e1a0e00f 	mov	lr, pc
  58ea30:	e593f028 	ldr	pc, [r3, #40]
  58ea34:	e5940064 	ldr	r0, [r4, #100]
  58ea38:	e30038b8 	movw	r3, #2232	; 0x8b8
  58ea3c:	e180a0d3 	ldrd	sl, [r0, r3]
  58ea40:	e00a2008 	and	r2, sl, r8
  58ea44:	e00b3009 	and	r3, fp, r9
  58ea48:	e3520401 	cmp	r2, #16777216	; 0x1000000
  58ea4c:	0a00001b 	beq	58eac0 <_ZN12CharacterTab10onSetValueERKSs+0x1430>
  58ea50:	e3a01000 	mov	r1, #0	; 0x0
  58ea54:	eb000c7c 	bl	591c4c <_ZN9Character15setFollowTargetEP11LevelObject>
  58ea58:	eafffb3f 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58ea5c:	e51f37f0 	ldr	r3, [pc, #-2032]	; 58e274 <_ZN12CharacterTab10onSetValueERKSs+0xbe4>
  58ea60:	e7958003 	ldr	r8, [r5, r3]
  58ea64:	e51f37f4 	ldr	r3, [pc, #-2036]	; 58e278 <_ZN12CharacterTab10onSetValueERKSs+0xbe8>
  58ea68:	e5981000 	ldr	r1, [r8]
  58ea6c:	e795a003 	ldr	sl, [r5, r3]
  58ea70:	e1a0000a 	mov	r0, sl
  58ea74:	eb013fac 	bl	5de92c <_ZN17GameObjectManager11RemoveAliasEPK11LevelObject>
  58ea78:	e5981000 	ldr	r1, [r8]
  58ea7c:	e1a0000a 	mov	r0, sl
  58ea80:	eb013ae1 	bl	5dd60c <_ZN17GameObjectManager6RemoveEP11LevelObject>
  58ea84:	e5983000 	ldr	r3, [r8]
  58ea88:	e1a00003 	mov	r0, r3
  58ea8c:	e5933000 	ldr	r3, [r3]
  58ea90:	e1a0e00f 	mov	lr, pc
  58ea94:	e593f020 	ldr	pc, [r3, #32]
  58ea98:	e5887000 	str	r7, [r8]
  58ea9c:	e1a01007 	mov	r1, r7
  58eaa0:	e5940064 	ldr	r0, [r4, #100]
  58eaa4:	e1a02007 	mov	r2, r7
  58eaa8:	e1a03007 	mov	r3, r7
  58eaac:	e58d7000 	str	r7, [sp]
  58eab0:	e58d7004 	str	r7, [sp, #4]
  58eab4:	e58d7008 	str	r7, [sp, #8]
  58eab8:	ebff6b99 	bl	569924 <_ZN9Character13setFollowPathEPK4Pathbbbii>
  58eabc:	eafffb26 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58eac0:	e3530000 	cmp	r3, #0	; 0x0
  58eac4:	1affffe1 	bne	58ea50 <_ZN12CharacterTab10onSetValueERKSs+0x13c0>
  58eac8:	e5901960 	ldr	r1, [r0, #2400]
  58eacc:	eb000c5e 	bl	591c4c <_ZN9Character15setFollowTargetEP11LevelObject>
  58ead0:	eafffb21 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58ead4:	e51f1860 	ldr	r1, [pc, #-2144]	; 58e27c <_ZN12CharacterTab10onSetValueERKSs+0xbec>
  58ead8:	e1a00008 	mov	r0, r8
  58eadc:	e08f1001 	add	r1, pc, r1
  58eae0:	eb1b7ee8 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58eae4:	e3500000 	cmp	r0, #0	; 0x0
  58eae8:	0a000210 	beq	58f330 <_ZN12CharacterTab10onSetValueERKSs+0x1ca0>
  58eaec:	e51f1874 	ldr	r1, [pc, #-2164]	; 58e280 <_ZN12CharacterTab10onSetValueERKSs+0xbf0>
  58eaf0:	e1a00008 	mov	r0, r8
  58eaf4:	e08f1001 	add	r1, pc, r1
  58eaf8:	eb1b7ee2 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58eafc:	e3500000 	cmp	r0, #0	; 0x0
  58eb00:	0a000202 	beq	58f310 <_ZN12CharacterTab10onSetValueERKSs+0x1c80>
  58eb04:	e51f1888 	ldr	r1, [pc, #-2184]	; 58e284 <_ZN12CharacterTab10onSetValueERKSs+0xbf4>
  58eb08:	e1a00008 	mov	r0, r8
  58eb0c:	e08f1001 	add	r1, pc, r1
  58eb10:	eb1b7edc 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58eb14:	e3500000 	cmp	r0, #0	; 0x0
  58eb18:	0a0001f4 	beq	58f2f0 <_ZN12CharacterTab10onSetValueERKSs+0x1c60>
  58eb1c:	e51f189c 	ldr	r1, [pc, #-2204]	; 58e288 <_ZN12CharacterTab10onSetValueERKSs+0xbf8>
  58eb20:	e1a00008 	mov	r0, r8
  58eb24:	e08f1001 	add	r1, pc, r1
  58eb28:	eb1b7ed6 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58eb2c:	e3500000 	cmp	r0, #0	; 0x0
  58eb30:	0a0001e6 	beq	58f2d0 <_ZN12CharacterTab10onSetValueERKSs+0x1c40>
  58eb34:	e51f18b0 	ldr	r1, [pc, #-2224]	; 58e28c <_ZN12CharacterTab10onSetValueERKSs+0xbfc>
  58eb38:	e1a00008 	mov	r0, r8
  58eb3c:	e08f1001 	add	r1, pc, r1
  58eb40:	eb1b7ed0 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58eb44:	e3500000 	cmp	r0, #0	; 0x0
  58eb48:	0a0001d8 	beq	58f2b0 <_ZN12CharacterTab10onSetValueERKSs+0x1c20>
  58eb4c:	e51f18c4 	ldr	r1, [pc, #-2244]	; 58e290 <_ZN12CharacterTab10onSetValueERKSs+0xc00>
  58eb50:	e1a00008 	mov	r0, r8
  58eb54:	e08f1001 	add	r1, pc, r1
  58eb58:	eb1b7eca 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58eb5c:	e3500000 	cmp	r0, #0	; 0x0
  58eb60:	0a0001c5 	beq	58f27c <_ZN12CharacterTab10onSetValueERKSs+0x1bec>
  58eb64:	e51f18d8 	ldr	r1, [pc, #-2264]	; 58e294 <_ZN12CharacterTab10onSetValueERKSs+0xc04>
  58eb68:	e1a00008 	mov	r0, r8
  58eb6c:	e08f1001 	add	r1, pc, r1
  58eb70:	eb1b7ec4 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58eb74:	e3500000 	cmp	r0, #0	; 0x0
  58eb78:	0a000220 	beq	58f400 <_ZN12CharacterTab10onSetValueERKSs+0x1d70>
  58eb7c:	e51f18ec 	ldr	r1, [pc, #-2284]	; 58e298 <_ZN12CharacterTab10onSetValueERKSs+0xc08>
  58eb80:	e1a00008 	mov	r0, r8
  58eb84:	e08f1001 	add	r1, pc, r1
  58eb88:	eb1b7ebe 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58eb8c:	e3500000 	cmp	r0, #0	; 0x0
  58eb90:	0a000212 	beq	58f3e0 <_ZN12CharacterTab10onSetValueERKSs+0x1d50>
  58eb94:	e51f1900 	ldr	r1, [pc, #-2304]	; 58e29c <_ZN12CharacterTab10onSetValueERKSs+0xc0c>
  58eb98:	e1a00008 	mov	r0, r8
  58eb9c:	e08f1001 	add	r1, pc, r1
  58eba0:	eb1b7eb8 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58eba4:	e3500000 	cmp	r0, #0	; 0x0
  58eba8:	0a000204 	beq	58f3c0 <_ZN12CharacterTab10onSetValueERKSs+0x1d30>
  58ebac:	e51f1914 	ldr	r1, [pc, #-2324]	; 58e2a0 <_ZN12CharacterTab10onSetValueERKSs+0xc10>
  58ebb0:	e1a00008 	mov	r0, r8
  58ebb4:	e08f1001 	add	r1, pc, r1
  58ebb8:	eb1b7eb2 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58ebbc:	e3500000 	cmp	r0, #0	; 0x0
  58ebc0:	0a0001f6 	beq	58f3a0 <_ZN12CharacterTab10onSetValueERKSs+0x1d10>
  58ebc4:	e51f1928 	ldr	r1, [pc, #-2344]	; 58e2a4 <_ZN12CharacterTab10onSetValueERKSs+0xc14>
  58ebc8:	e1a00008 	mov	r0, r8
  58ebcc:	e08f1001 	add	r1, pc, r1
  58ebd0:	eb1b7eac 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58ebd4:	e3500000 	cmp	r0, #0	; 0x0
  58ebd8:	0a00005a 	beq	58ed48 <_ZN12CharacterTab10onSetValueERKSs+0x16b8>
  58ebdc:	e51f193c 	ldr	r1, [pc, #-2364]	; 58e2a8 <_ZN12CharacterTab10onSetValueERKSs+0xc18>
  58ebe0:	e1a00008 	mov	r0, r8
  58ebe4:	e08f1001 	add	r1, pc, r1
  58ebe8:	eb1b7ea6 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58ebec:	e3500000 	cmp	r0, #0	; 0x0
  58ebf0:	1a000016 	bne	58ec50 <_ZN12CharacterTab10onSetValueERKSs+0x15c0>
  58ebf4:	edd47a47 	flds	s15, [r4, #284]
  58ebf8:	eef57a40 	fcmpzs	s15
  58ebfc:	eef1fa10 	fmstat
  58ec00:	05943064 	ldreq	r3, [r4, #100]
  58ec04:	03a02001 	moveq	r2, #1	; 0x1
  58ec08:	058326b4 	streq	r2, [r3, #1716]
  58ec0c:	0afffad2 	beq	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58ec10:	eeb07a00 	fconsts	s14, #0
  58ec14:	e5943064 	ldr	r3, [r4, #100]
  58ec18:	eef47a47 	fcmps	s15, s14
  58ec1c:	eef1fa10 	fmstat
  58ec20:	03a02002 	moveq	r2, #2	; 0x2
  58ec24:	158306b4 	strne	r0, [r3, #1716]
  58ec28:	058326b4 	streq	r2, [r3, #1716]
  58ec2c:	eafffaca 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58ec30:	e5943064 	ldr	r3, [r4, #100]
  58ec34:	e3a01099 	mov	r1, #153	; 0x99
  58ec38:	e5d42101 	ldrb	r2, [r4, #257]
  58ec3c:	e1a00003 	mov	r0, r3
  58ec40:	e5933000 	ldr	r3, [r3]
  58ec44:	e1a0e00f 	mov	lr, pc
  58ec48:	e593f028 	ldr	pc, [r3, #40]
  58ec4c:	eafffac2 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58ec50:	e51f19ac 	ldr	r1, [pc, #-2476]	; 58e2ac <_ZN12CharacterTab10onSetValueERKSs+0xc1c>
  58ec54:	e1a00008 	mov	r0, r8
  58ec58:	e08f1001 	add	r1, pc, r1
  58ec5c:	eb1b7e89 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58ec60:	e3500000 	cmp	r0, #0	; 0x0
  58ec64:	0a0001f5 	beq	58f440 <_ZN12CharacterTab10onSetValueERKSs+0x1db0>
  58ec68:	e51f19c0 	ldr	r1, [pc, #-2496]	; 58e2b0 <_ZN12CharacterTab10onSetValueERKSs+0xc20>
  58ec6c:	e1a00008 	mov	r0, r8
  58ec70:	e08f1001 	add	r1, pc, r1
  58ec74:	eb1b7e83 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58ec78:	e3500000 	cmp	r0, #0	; 0x0
  58ec7c:	0a0001e7 	beq	58f420 <_ZN12CharacterTab10onSetValueERKSs+0x1d90>
  58ec80:	e51f19d4 	ldr	r1, [pc, #-2516]	; 58e2b4 <_ZN12CharacterTab10onSetValueERKSs+0xc24>
  58ec84:	e1a00008 	mov	r0, r8
  58ec88:	e08f1001 	add	r1, pc, r1
  58ec8c:	eb1b7e7d 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58ec90:	e3500000 	cmp	r0, #0	; 0x0
  58ec94:	0a0001fa 	beq	58f484 <_ZN12CharacterTab10onSetValueERKSs+0x1df4>
  58ec98:	e51f19e8 	ldr	r1, [pc, #-2536]	; 58e2b8 <_ZN12CharacterTab10onSetValueERKSs+0xc28>
  58ec9c:	e1a00008 	mov	r0, r8
  58eca0:	e08f1001 	add	r1, pc, r1
  58eca4:	eb1b7e77 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58eca8:	e3500000 	cmp	r0, #0	; 0x0
  58ecac:	0a00016a 	beq	58f25c <_ZN12CharacterTab10onSetValueERKSs+0x1bcc>
  58ecb0:	e51f19fc 	ldr	r1, [pc, #-2556]	; 58e2bc <_ZN12CharacterTab10onSetValueERKSs+0xc2c>
  58ecb4:	e1a00008 	mov	r0, r8
  58ecb8:	e08f1001 	add	r1, pc, r1
  58ecbc:	eb1b7e71 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58ecc0:	e3500000 	cmp	r0, #0	; 0x0
  58ecc4:	0a0000d1 	beq	58f010 <_ZN12CharacterTab10onSetValueERKSs+0x1980>
  58ecc8:	e51f1a10 	ldr	r1, [pc, #-2576]	; 58e2c0 <_ZN12CharacterTab10onSetValueERKSs+0xc30>
  58eccc:	e1a00008 	mov	r0, r8
  58ecd0:	e08f1001 	add	r1, pc, r1
  58ecd4:	eb1b7e6b 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58ecd8:	e3500000 	cmp	r0, #0	; 0x0
  58ecdc:	0a0000c3 	beq	58eff0 <_ZN12CharacterTab10onSetValueERKSs+0x1960>
  58ece0:	e51f1a24 	ldr	r1, [pc, #-2596]	; 58e2c4 <_ZN12CharacterTab10onSetValueERKSs+0xc34>
  58ece4:	e1a00008 	mov	r0, r8
  58ece8:	e08f1001 	add	r1, pc, r1
  58ecec:	eb1b7e65 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58ecf0:	e3500000 	cmp	r0, #0	; 0x0
  58ecf4:	0a0000b5 	beq	58efd0 <_ZN12CharacterTab10onSetValueERKSs+0x1940>
  58ecf8:	e51f1a38 	ldr	r1, [pc, #-2616]	; 58e2c8 <_ZN12CharacterTab10onSetValueERKSs+0xc38>
  58ecfc:	e1a00008 	mov	r0, r8
  58ed00:	e08f1001 	add	r1, pc, r1
  58ed04:	eb1b7e5f 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58ed08:	e3500000 	cmp	r0, #0	; 0x0
  58ed0c:	0a0000a7 	beq	58efb0 <_ZN12CharacterTab10onSetValueERKSs+0x1920>
  58ed10:	e51f1a4c 	ldr	r1, [pc, #-2636]	; 58e2cc <_ZN12CharacterTab10onSetValueERKSs+0xc3c>
  58ed14:	e1a00008 	mov	r0, r8
  58ed18:	e08f1001 	add	r1, pc, r1
  58ed1c:	eb1b7e59 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58ed20:	e3500000 	cmp	r0, #0	; 0x0
  58ed24:	1a00005b 	bne	58ee98 <_ZN12CharacterTab10onSetValueERKSs+0x1808>
  58ed28:	e5943168 	ldr	r3, [r4, #360]
  58ed2c:	e3530003 	cmp	r3, #3	; 0x3
  58ed30:	908ff103 	addls	pc, pc, r3, lsl #2
  58ed34:	eafffa88 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58ed38:	ea000043 	b	58ee4c <_ZN12CharacterTab10onSetValueERKSs+0x17bc>
  58ed3c:	ea00002f 	b	58ee00 <_ZN12CharacterTab10onSetValueERKSs+0x1770>
  58ed40:	ea00001b 	b	58edb4 <_ZN12CharacterTab10onSetValueERKSs+0x1724>
  58ed44:	ea000007 	b	58ed68 <_ZN12CharacterTab10onSetValueERKSs+0x16d8>
  58ed48:	e5943064 	ldr	r3, [r4, #100]
  58ed4c:	e3a01098 	mov	r1, #152	; 0x98
  58ed50:	e5d42100 	ldrb	r2, [r4, #256]
  58ed54:	e1a00003 	mov	r0, r3
  58ed58:	e5933000 	ldr	r3, [r3]
  58ed5c:	e1a0e00f 	mov	lr, pc
  58ed60:	e593f028 	ldr	pc, [r3, #40]
  58ed64:	eafffa7c 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58ed68:	e5943064 	ldr	r3, [r4, #100]
  58ed6c:	e1a00003 	mov	r0, r3
  58ed70:	e5933000 	ldr	r3, [r3]
  58ed74:	e1a0e00f 	mov	lr, pc
  58ed78:	e593f17c 	ldr	pc, [r3, #380]
  58ed7c:	ebfafe48 	bl	44e6a4 <_ZNK12AIController11getBehaviorEv>
  58ed80:	e51f3ab8 	ldr	r3, [pc, #-2744]	; 58e2d0 <_ZN12CharacterTab10onSetValueERKSs+0xc40>
  58ed84:	e7957003 	ldr	r7, [r5, r3]
  58ed88:	e5973000 	ldr	r3, [r7]
  58ed8c:	e1530000 	cmp	r3, r0
  58ed90:	0afffa71 	beq	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58ed94:	e5943064 	ldr	r3, [r4, #100]
  58ed98:	e1a00003 	mov	r0, r3
  58ed9c:	e5933000 	ldr	r3, [r3]
  58eda0:	e1a0e00f 	mov	lr, pc
  58eda4:	e593f17c 	ldr	pc, [r3, #380]
  58eda8:	e5971000 	ldr	r1, [r7]
  58edac:	ebfafe3a 	bl	44e69c <_ZN12AIController11setBehaviorEPK8Behavior>
  58edb0:	eafffa69 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58edb4:	e5943064 	ldr	r3, [r4, #100]
  58edb8:	e1a00003 	mov	r0, r3
  58edbc:	e5933000 	ldr	r3, [r3]
  58edc0:	e1a0e00f 	mov	lr, pc
  58edc4:	e593f17c 	ldr	pc, [r3, #380]
  58edc8:	ebfafe35 	bl	44e6a4 <_ZNK12AIController11getBehaviorEv>
  58edcc:	e51f3b00 	ldr	r3, [pc, #-2816]	; 58e2d4 <_ZN12CharacterTab10onSetValueERKSs+0xc44>
  58edd0:	e7957003 	ldr	r7, [r5, r3]
  58edd4:	e5973000 	ldr	r3, [r7]
  58edd8:	e1530000 	cmp	r3, r0
  58eddc:	0afffa5e 	beq	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58ede0:	e5943064 	ldr	r3, [r4, #100]
  58ede4:	e1a00003 	mov	r0, r3
  58ede8:	e5933000 	ldr	r3, [r3]
  58edec:	e1a0e00f 	mov	lr, pc
  58edf0:	e593f17c 	ldr	pc, [r3, #380]
  58edf4:	e5971000 	ldr	r1, [r7]
  58edf8:	ebfafe27 	bl	44e69c <_ZN12AIController11setBehaviorEPK8Behavior>
  58edfc:	eafffa56 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58ee00:	e5943064 	ldr	r3, [r4, #100]
  58ee04:	e1a00003 	mov	r0, r3
  58ee08:	e5933000 	ldr	r3, [r3]
  58ee0c:	e1a0e00f 	mov	lr, pc
  58ee10:	e593f17c 	ldr	pc, [r3, #380]
  58ee14:	ebfafe22 	bl	44e6a4 <_ZNK12AIController11getBehaviorEv>
  58ee18:	e51f3b48 	ldr	r3, [pc, #-2888]	; 58e2d8 <_ZN12CharacterTab10onSetValueERKSs+0xc48>
  58ee1c:	e7957003 	ldr	r7, [r5, r3]
  58ee20:	e5973000 	ldr	r3, [r7]
  58ee24:	e1530000 	cmp	r3, r0
  58ee28:	0afffa4b 	beq	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58ee2c:	e5943064 	ldr	r3, [r4, #100]
  58ee30:	e1a00003 	mov	r0, r3
  58ee34:	e5933000 	ldr	r3, [r3]
  58ee38:	e1a0e00f 	mov	lr, pc
  58ee3c:	e593f17c 	ldr	pc, [r3, #380]
  58ee40:	e5971000 	ldr	r1, [r7]
  58ee44:	ebfafe14 	bl	44e69c <_ZN12AIController11setBehaviorEPK8Behavior>
  58ee48:	eafffa43 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58ee4c:	e5943064 	ldr	r3, [r4, #100]
  58ee50:	e1a00003 	mov	r0, r3
  58ee54:	e5933000 	ldr	r3, [r3]
  58ee58:	e1a0e00f 	mov	lr, pc
  58ee5c:	e593f17c 	ldr	pc, [r3, #380]
  58ee60:	ebfafe0f 	bl	44e6a4 <_ZNK12AIController11getBehaviorEv>
  58ee64:	e51f3b90 	ldr	r3, [pc, #-2960]	; 58e2dc <_ZN12CharacterTab10onSetValueERKSs+0xc4c>
  58ee68:	e7957003 	ldr	r7, [r5, r3]
  58ee6c:	e5973000 	ldr	r3, [r7]
  58ee70:	e1530000 	cmp	r3, r0
  58ee74:	0afffa38 	beq	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58ee78:	e5943064 	ldr	r3, [r4, #100]
  58ee7c:	e1a00003 	mov	r0, r3
  58ee80:	e5933000 	ldr	r3, [r3]
  58ee84:	e1a0e00f 	mov	lr, pc
  58ee88:	e593f17c 	ldr	pc, [r3, #380]
  58ee8c:	e5971000 	ldr	r1, [r7]
  58ee90:	ebfafe01 	bl	44e69c <_ZN12AIController11setBehaviorEPK8Behavior>
  58ee94:	eafffa30 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58ee98:	e51f1bc0 	ldr	r1, [pc, #-3008]	; 58e2e0 <_ZN12CharacterTab10onSetValueERKSs+0xc50>
  58ee9c:	e1a00008 	mov	r0, r8
  58eea0:	e08f1001 	add	r1, pc, r1
  58eea4:	eb1b7df7 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58eea8:	e2507000 	subs	r7, r0, #0	; 0x0
  58eeac:	1a000022 	bne	58ef3c <_ZN12CharacterTab10onSetValueERKSs+0x18ac>
  58eeb0:	ebfc52e9 	bl	4a3a5c <_ZN16AnimationManager11getInstanceEv>
  58eeb4:	e5941064 	ldr	r1, [r4, #100]
  58eeb8:	e594216c 	ldr	r2, [r4, #364]
  58eebc:	e2811070 	add	r1, r1, #112	; 0x70
  58eec0:	eb015fe3 	bl	5e6e54 <_ZNK16AnimationManager12getAnimationERKN4Data12AnimationSetEi>
  58eec4:	e3500000 	cmp	r0, #0	; 0x0
  58eec8:	ba000008 	blt	58eef0 <_ZN12CharacterTab10onSetValueERKSs+0x1860>
  58eecc:	e51f2bf0 	ldr	r2, [pc, #-3056]	; 58e2e4 <_ZN12CharacterTab10onSetValueERKSs+0xc54>
  58eed0:	e3a0307d 	mov	r3, #125	; 0x7d
  58eed4:	e5940064 	ldr	r0, [r4, #100]
  58eed8:	e594116c 	ldr	r1, [r4, #364]
  58eedc:	e795c002 	ldr	ip, [r5, r2]
  58eee0:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  58eee4:	e58d7004 	str	r7, [sp, #4]
  58eee8:	e58dc000 	str	ip, [sp]
  58eeec:	ebffa0e3 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  58eef0:	e5943170 	ldr	r3, [r4, #368]
  58eef4:	e3530000 	cmp	r3, #0	; 0x0
  58eef8:	dafffa17 	ble	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58eefc:	ebfc52d6 	bl	4a3a5c <_ZN16AnimationManager11getInstanceEv>
  58ef00:	e5941064 	ldr	r1, [r4, #100]
  58ef04:	e5942170 	ldr	r2, [r4, #368]
  58ef08:	e2811070 	add	r1, r1, #112	; 0x70
  58ef0c:	eb015fd0 	bl	5e6e54 <_ZNK16AnimationManager12getAnimationERKN4Data12AnimationSetEi>
  58ef10:	e3500000 	cmp	r0, #0	; 0x0
  58ef14:	bafffa10 	blt	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58ef18:	e51f2c3c 	ldr	r2, [pc, #-3132]	; 58e2e4 <_ZN12CharacterTab10onSetValueERKSs+0xc54>
  58ef1c:	e3a0307d 	mov	r3, #125	; 0x7d
  58ef20:	e5941170 	ldr	r1, [r4, #368]
  58ef24:	e5940064 	ldr	r0, [r4, #100]
  58ef28:	e795c002 	ldr	ip, [r5, r2]
  58ef2c:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  58ef30:	e58dc000 	str	ip, [sp]
  58ef34:	ebffa1d4 	bl	57768c <_ZN9Character16setNextAnimationEifiPFbPS_N16AnimationManager4ClipEE>
  58ef38:	eafffa07 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58ef3c:	e51f1c5c 	ldr	r1, [pc, #-3164]	; 58e2e8 <_ZN12CharacterTab10onSetValueERKSs+0xc58>
  58ef40:	e1a00008 	mov	r0, r8
  58ef44:	e08f1001 	add	r1, pc, r1
  58ef48:	eb1b7dce 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58ef4c:	e3500000 	cmp	r0, #0	; 0x0
  58ef50:	0a00007d 	beq	58f14c <_ZN12CharacterTab10onSetValueERKSs+0x1abc>
  58ef54:	e51f1c70 	ldr	r1, [pc, #-3184]	; 58e2ec <_ZN12CharacterTab10onSetValueERKSs+0xc5c>
  58ef58:	e1a00008 	mov	r0, r8
  58ef5c:	e08f1001 	add	r1, pc, r1
  58ef60:	eb1b7dc8 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58ef64:	e3500000 	cmp	r0, #0	; 0x0
  58ef68:	0a000074 	beq	58f140 <_ZN12CharacterTab10onSetValueERKSs+0x1ab0>
  58ef6c:	e51f1c84 	ldr	r1, [pc, #-3204]	; 58e2f0 <_ZN12CharacterTab10onSetValueERKSs+0xc60>
  58ef70:	e1a00008 	mov	r0, r8
  58ef74:	e08f1001 	add	r1, pc, r1
  58ef78:	eb1b7dc2 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58ef7c:	e3500000 	cmp	r0, #0	; 0x0
  58ef80:	0a00005a 	beq	58f0f0 <_ZN12CharacterTab10onSetValueERKSs+0x1a60>
  58ef84:	e51f1c98 	ldr	r1, [pc, #-3224]	; 58e2f4 <_ZN12CharacterTab10onSetValueERKSs+0xc64>
  58ef88:	e1a00008 	mov	r0, r8
  58ef8c:	e08f1001 	add	r1, pc, r1
  58ef90:	eb1b7dbc 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58ef94:	e3500000 	cmp	r0, #0	; 0x0
  58ef98:	1a000024 	bne	58f030 <_ZN12CharacterTab10onSetValueERKSs+0x19a0>
  58ef9c:	e5943064 	ldr	r3, [r4, #100]
  58efa0:	edd47a51 	flds	s15, [r4, #324]
  58efa4:	ee172a90 	fmrs	r2, s15
  58efa8:	e5832524 	str	r2, [r3, #1316]
  58efac:	eafff9ea 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58efb0:	e5943064 	ldr	r3, [r4, #100]
  58efb4:	e3a01078 	mov	r1, #120	; 0x78
  58efb8:	e5d420e0 	ldrb	r2, [r4, #224]
  58efbc:	e1a00003 	mov	r0, r3
  58efc0:	e5933000 	ldr	r3, [r3]
  58efc4:	e1a0e00f 	mov	lr, pc
  58efc8:	e593f028 	ldr	pc, [r3, #40]
  58efcc:	eafff9e2 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58efd0:	e5943064 	ldr	r3, [r4, #100]
  58efd4:	e3a01059 	mov	r1, #89	; 0x59
  58efd8:	e5d420c1 	ldrb	r2, [r4, #193]
  58efdc:	e1a00003 	mov	r0, r3
  58efe0:	e5933000 	ldr	r3, [r3]
  58efe4:	e1a0e00f 	mov	lr, pc
  58efe8:	e593f028 	ldr	pc, [r3, #40]
  58efec:	eafff9da 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58eff0:	e5943064 	ldr	r3, [r4, #100]
  58eff4:	e3a01058 	mov	r1, #88	; 0x58
  58eff8:	e5d420c0 	ldrb	r2, [r4, #192]
  58effc:	e1a00003 	mov	r0, r3
  58f000:	e5933000 	ldr	r3, [r3]
  58f004:	e1a0e00f 	mov	lr, pc
  58f008:	e593f028 	ldr	pc, [r3, #40]
  58f00c:	eafff9d2 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58f010:	e5943064 	ldr	r3, [r4, #100]
  58f014:	e3a01056 	mov	r1, #86	; 0x56
  58f018:	e5d420be 	ldrb	r2, [r4, #190]
  58f01c:	e1a00003 	mov	r0, r3
  58f020:	e5933000 	ldr	r3, [r3]
  58f024:	e1a0e00f 	mov	lr, pc
  58f028:	e593f028 	ldr	pc, [r3, #40]
  58f02c:	eafff9ca 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58f030:	e51f1d40 	ldr	r1, [pc, #-3392]	; 58e2f8 <_ZN12CharacterTab10onSetValueERKSs+0xc68>
  58f034:	e1a00008 	mov	r0, r8
  58f038:	e08f1001 	add	r1, pc, r1
  58f03c:	eb1b7d91 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58f040:	e3500000 	cmp	r0, #0	; 0x0
  58f044:	03a02001 	moveq	r2, #1	; 0x1
  58f048:	05943064 	ldreq	r3, [r4, #100]
  58f04c:	05c32733 	strbeq	r2, [r3, #1843]
  58f050:	0afff9c1 	beq	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58f054:	e51f1d60 	ldr	r1, [pc, #-3424]	; 58e2fc <_ZN12CharacterTab10onSetValueERKSs+0xc6c>
  58f058:	e1a00008 	mov	r0, r8
  58f05c:	e08f1001 	add	r1, pc, r1
  58f060:	eb1b7d88 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58f064:	e3500000 	cmp	r0, #0	; 0x0
  58f068:	059421cc 	ldreq	r2, [r4, #460]
  58f06c:	05943064 	ldreq	r3, [r4, #100]
  58f070:	0583252c 	streq	r2, [r3, #1324]
  58f074:	0afff9b8 	beq	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58f078:	e51f1d80 	ldr	r1, [pc, #-3456]	; 58e300 <_ZN12CharacterTab10onSetValueERKSs+0xc70>
  58f07c:	e1a00008 	mov	r0, r8
  58f080:	e08f1001 	add	r1, pc, r1
  58f084:	eb1b7d7f 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58f088:	e3500000 	cmp	r0, #0	; 0x0
  58f08c:	1a00001a 	bne	58f0fc <_ZN12CharacterTab10onSetValueERKSs+0x1a6c>
  58f090:	e5947064 	ldr	r7, [r4, #100]
  58f094:	e1a00007 	mov	r0, r7
  58f098:	e5973000 	ldr	r3, [r7]
  58f09c:	e1a0e00f 	mov	lr, pc
  58f0a0:	e593f090 	ldr	pc, [r3, #144]
  58f0a4:	ed947a61 	flds	s14, [r4, #388]
  58f0a8:	eeb87ac7 	fsitos	s14, s14
  58f0ac:	eddf7aeb 	flds	s15, [pc, #940]
  58f0b0:	eec77a27 	fdivs	s15, s14, s15
  58f0b4:	ee060a90 	fmsr	s13, r0
  58f0b8:	e1a00007 	mov	r0, r7
  58f0bc:	eeb87ae6 	fsitos	s14, s13
  58f0c0:	ee677a27 	fmuls	s15, s14, s15
  58f0c4:	eefd7ae7 	ftosizs	s15, s15
  58f0c8:	ee171a90 	fmrs	r1, s15
  58f0cc:	eb0013c5 	bl	593fe8 <_ZN9Character9setHealthEi>
  58f0d0:	e5940064 	ldr	r0, [r4, #100]
  58f0d4:	ebff6f0a 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  58f0d8:	e3500000 	cmp	r0, #0	; 0x0
  58f0dc:	0afff99e 	beq	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58f0e0:	ebf7ee84 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  58f0e4:	e3a01001 	mov	r1, #1	; 0x1
  58f0e8:	ebfa55ab 	bl	42479c <_ZN11CHudManager13pokeHealthBarEb>
  58f0ec:	eafff99a 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58f0f0:	e5940064 	ldr	r0, [r4, #100]
  58f0f4:	eb000fa2 	bl	592f84 <_ZN9Character20animationPlayerStartEv>
  58f0f8:	eafff997 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58f0fc:	e59f1364 	ldr	r1, [pc, #868]	; 58f468 <_ZN12CharacterTab10onSetValueERKSs+0x1dd8>
  58f100:	e1a00008 	mov	r0, r8
  58f104:	e08f1001 	add	r1, pc, r1
  58f108:	eb1b7d5e 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58f10c:	e3500000 	cmp	r0, #0	; 0x0
  58f110:	0a000028 	beq	58f1b8 <_ZN12CharacterTab10onSetValueERKSs+0x1b28>
  58f114:	e59f1350 	ldr	r1, [pc, #848]	; 58f46c <_ZN12CharacterTab10onSetValueERKSs+0x1ddc>
  58f118:	e1a00008 	mov	r0, r8
  58f11c:	e08f1001 	add	r1, pc, r1
  58f120:	eb1b7d58 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58f124:	e3500000 	cmp	r0, #0	; 0x0
  58f128:	1a00000b 	bne	58f15c <_ZN12CharacterTab10onSetValueERKSs+0x1acc>
  58f12c:	e5943064 	ldr	r3, [r4, #100]
  58f130:	edd47a4f 	flds	s15, [r4, #316]
  58f134:	ee172a90 	fmrs	r2, s15
  58f138:	e5832528 	str	r2, [r3, #1320]
  58f13c:	eafff986 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58f140:	e5940064 	ldr	r0, [r4, #100]
  58f144:	eb000f8b 	bl	592f78 <_ZN9Character20animationPlayerClearEv>
  58f148:	eafff983 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58f14c:	e5941174 	ldr	r1, [r4, #372]
  58f150:	e5940064 	ldr	r0, [r4, #100]
  58f154:	eb000f0c 	bl	592d8c <_ZN9Character18animationPlayerAddEi>
  58f158:	eafff97f 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58f15c:	e59f130c 	ldr	r1, [pc, #780]	; 58f470 <_ZN12CharacterTab10onSetValueERKSs+0x1de0>
  58f160:	e1a00008 	mov	r0, r8
  58f164:	e08f1001 	add	r1, pc, r1
  58f168:	eb1b7d46 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58f16c:	e3500000 	cmp	r0, #0	; 0x0
  58f170:	1a00002d 	bne	58f22c <_ZN12CharacterTab10onSetValueERKSs+0x1b9c>
  58f174:	e5943064 	ldr	r3, [r4, #100]
  58f178:	e5c306cc 	strb	r0, [r3, #1740]
  58f17c:	edd47a52 	flds	s15, [r4, #328]
  58f180:	eef57ac0 	fcmpezs	s15
  58f184:	eef1fa10 	fmstat
  58f188:	ca00001d 	bgt	58f204 <_ZN12CharacterTab10onSetValueERKSs+0x1b74>
  58f18c:	5afff972 	bpl	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58f190:	eefa7a04 	fconsts	s15, #164
  58f194:	e5943064 	ldr	r3, [r4, #100]
  58f198:	e1a00003 	mov	r0, r3
  58f19c:	e2833e52 	add	r3, r3, #1312	; 0x520
  58f1a0:	e2833008 	add	r3, r3, #8	; 0x8
  58f1a4:	ed937a00 	flds	s14, [r3]
  58f1a8:	ee676a27 	fmuls	s13, s14, s15
  58f1ac:	ee161a90 	fmrs	r1, s13
  58f1b0:	ebff78c7 	bl	56d4d4 <_ZN9Character7elevateEf>
  58f1b4:	eafff968 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58f1b8:	ed947a62 	flds	s14, [r4, #392]
  58f1bc:	eeb87ac7 	fsitos	s14, s14
  58f1c0:	eddf7aa6 	flds	s15, [pc, #664]
  58f1c4:	e59f32a8 	ldr	r3, [pc, #680]	; 58f474 <_ZN12CharacterTab10onSetValueERKSs+0x1de4>
  58f1c8:	e7953003 	ldr	r3, [r5, r3]
  58f1cc:	eec77a27 	fdivs	s15, s14, s15
  58f1d0:	e5933000 	ldr	r3, [r3]
  58f1d4:	e1a00003 	mov	r0, r3
  58f1d8:	e59338a4 	ldr	r3, [r3, #2212]
  58f1dc:	ee073a10 	fmsr	s14, r3
  58f1e0:	eeb87ac7 	fsitos	s14, s14
  58f1e4:	ee677a27 	fmuls	s15, s14, s15
  58f1e8:	eefd7ae7 	ftosizs	s15, s15
  58f1ec:	ee171a90 	fmrs	r1, s15
  58f1f0:	ebfc98b4 	bl	4b54c8 <_ZN6Player8setArmorEi>
  58f1f4:	ebf7ee3f 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  58f1f8:	e3a01001 	mov	r1, #1	; 0x1
  58f1fc:	ebfa5592 	bl	42484c <_ZN11CHudManager12pokeArmorBarEb>
  58f200:	eafff955 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58f204:	eef27a04 	fconsts	s15, #36
  58f208:	e5943064 	ldr	r3, [r4, #100]
  58f20c:	e1a00003 	mov	r0, r3
  58f210:	e2833e52 	add	r3, r3, #1312	; 0x520
  58f214:	e2833008 	add	r3, r3, #8	; 0x8
  58f218:	ed937a00 	flds	s14, [r3]
  58f21c:	ee676a27 	fmuls	s13, s14, s15
  58f220:	ee161a90 	fmrs	r1, s13
  58f224:	ebff78aa 	bl	56d4d4 <_ZN9Character7elevateEf>
  58f228:	eafff94b 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58f22c:	e59f1244 	ldr	r1, [pc, #580]	; 58f478 <_ZN12CharacterTab10onSetValueERKSs+0x1de8>
  58f230:	e1a00008 	mov	r0, r8
  58f234:	e08f1001 	add	r1, pc, r1
  58f238:	eb1b7d12 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58f23c:	e3500000 	cmp	r0, #0	; 0x0
  58f240:	1a000097 	bne	58f4a4 <_ZN12CharacterTab10onSetValueERKSs+0x1e14>
  58f244:	e5943064 	ldr	r3, [r4, #100]
  58f248:	eddf7a85 	flds	s15, [pc, #532]
  58f24c:	e3a02001 	mov	r2, #1	; 0x1
  58f250:	edc47a52 	fsts	s15, [r4, #328]
  58f254:	e5c326cc 	strb	r2, [r3, #1740]
  58f258:	eafff93f 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58f25c:	e5943064 	ldr	r3, [r4, #100]
  58f260:	e3a01054 	mov	r1, #84	; 0x54
  58f264:	e5d420bc 	ldrb	r2, [r4, #188]
  58f268:	e1a00003 	mov	r0, r3
  58f26c:	e5933000 	ldr	r3, [r3]
  58f270:	e1a0e00f 	mov	lr, pc
  58f274:	e593f028 	ldr	pc, [r3, #40]
  58f278:	eafff937 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58f27c:	e5944064 	ldr	r4, [r4, #100]
  58f280:	e3a0108e 	mov	r1, #142	; 0x8e
  58f284:	e1a00004 	mov	r0, r4
  58f288:	e5943000 	ldr	r3, [r4]
  58f28c:	e59371e8 	ldr	r7, [r3, #488]
  58f290:	e1a0e00f 	mov	lr, pc
  58f294:	e593f024 	ldr	pc, [r3, #36]
  58f298:	e3a02000 	mov	r2, #0	; 0x0
  58f29c:	e0501002 	subs	r1, r0, r2
  58f2a0:	13a01001 	movne	r1, #1	; 0x1
  58f2a4:	e1a00004 	mov	r0, r4
  58f2a8:	e12fff37 	blx	r7
  58f2ac:	eafff92a 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58f2b0:	e5943064 	ldr	r3, [r4, #100]
  58f2b4:	e3a0108c 	mov	r1, #140	; 0x8c
  58f2b8:	e5d420f4 	ldrb	r2, [r4, #244]
  58f2bc:	e1a00003 	mov	r0, r3
  58f2c0:	e5933000 	ldr	r3, [r3]
  58f2c4:	e1a0e00f 	mov	lr, pc
  58f2c8:	e593f028 	ldr	pc, [r3, #40]
  58f2cc:	eafff922 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58f2d0:	e5943064 	ldr	r3, [r4, #100]
  58f2d4:	e3a0108a 	mov	r1, #138	; 0x8a
  58f2d8:	e5d420f2 	ldrb	r2, [r4, #242]
  58f2dc:	e1a00003 	mov	r0, r3
  58f2e0:	e5933000 	ldr	r3, [r3]
  58f2e4:	e1a0e00f 	mov	lr, pc
  58f2e8:	e593f028 	ldr	pc, [r3, #40]
  58f2ec:	eafff91a 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58f2f0:	e5943064 	ldr	r3, [r4, #100]
  58f2f4:	e3a01091 	mov	r1, #145	; 0x91
  58f2f8:	e5d420f9 	ldrb	r2, [r4, #249]
  58f2fc:	e1a00003 	mov	r0, r3
  58f300:	e5933000 	ldr	r3, [r3]
  58f304:	e1a0e00f 	mov	lr, pc
  58f308:	e593f028 	ldr	pc, [r3, #40]
  58f30c:	eafff912 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58f310:	e5943064 	ldr	r3, [r4, #100]
  58f314:	e3a010a0 	mov	r1, #160	; 0xa0
  58f318:	e5d42108 	ldrb	r2, [r4, #264]
  58f31c:	e1a00003 	mov	r0, r3
  58f320:	e5933000 	ldr	r3, [r3]
  58f324:	e1a0e00f 	mov	lr, pc
  58f328:	e593f028 	ldr	pc, [r3, #40]
  58f32c:	eafff90a 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58f330:	e5943064 	ldr	r3, [r4, #100]
  58f334:	e3a01092 	mov	r1, #146	; 0x92
  58f338:	e5d420fa 	ldrb	r2, [r4, #250]
  58f33c:	e1a00003 	mov	r0, r3
  58f340:	e5933000 	ldr	r3, [r3]
  58f344:	e1a0e00f 	mov	lr, pc
  58f348:	e593f028 	ldr	pc, [r3, #40]
  58f34c:	eafff902 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58f350:	e59f311c 	ldr	r3, [pc, #284]	; 58f474 <_ZN12CharacterTab10onSetValueERKSs+0x1de4>
  58f354:	e5d4e115 	ldrb	lr, [r4, #277]
  58f358:	e594c1d0 	ldr	ip, [r4, #464]
  58f35c:	e7951003 	ldr	r1, [r5, r3]
  58f360:	e5d42113 	ldrb	r2, [r4, #275]
  58f364:	e5d43114 	ldrb	r3, [r4, #276]
  58f368:	e5911000 	ldr	r1, [r1]
  58f36c:	e58de000 	str	lr, [sp]
  58f370:	e98d1001 	stmib	sp, {r0, ip}
  58f374:	e5940064 	ldr	r0, [r4, #100]
  58f378:	e5911914 	ldr	r1, [r1, #2324]
  58f37c:	ebff6968 	bl	569924 <_ZN9Character13setFollowPathEPK4Pathbbbii>
  58f380:	eafff8f5 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58f384:	e5943064 	ldr	r3, [r4, #100]
  58f388:	e3a01092 	mov	r1, #146	; 0x92
  58f38c:	e1a00003 	mov	r0, r3
  58f390:	e5933000 	ldr	r3, [r3]
  58f394:	e1a0e00f 	mov	lr, pc
  58f398:	e593f028 	ldr	pc, [r3, #40]
  58f39c:	eafff8ee 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58f3a0:	e5943064 	ldr	r3, [r4, #100]
  58f3a4:	e3a01093 	mov	r1, #147	; 0x93
  58f3a8:	e5d420fb 	ldrb	r2, [r4, #251]
  58f3ac:	e1a00003 	mov	r0, r3
  58f3b0:	e5933000 	ldr	r3, [r3]
  58f3b4:	e1a0e00f 	mov	lr, pc
  58f3b8:	e593f028 	ldr	pc, [r3, #40]
  58f3bc:	eafff8e6 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58f3c0:	e5943064 	ldr	r3, [r4, #100]
  58f3c4:	e3a0108e 	mov	r1, #142	; 0x8e
  58f3c8:	e5d420f6 	ldrb	r2, [r4, #246]
  58f3cc:	e1a00003 	mov	r0, r3
  58f3d0:	e5933000 	ldr	r3, [r3]
  58f3d4:	e1a0e00f 	mov	lr, pc
  58f3d8:	e593f028 	ldr	pc, [r3, #40]
  58f3dc:	eafff8de 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58f3e0:	e5943064 	ldr	r3, [r4, #100]
  58f3e4:	e3a0109b 	mov	r1, #155	; 0x9b
  58f3e8:	e5d42103 	ldrb	r2, [r4, #259]
  58f3ec:	e1a00003 	mov	r0, r3
  58f3f0:	e5933000 	ldr	r3, [r3]
  58f3f4:	e1a0e00f 	mov	lr, pc
  58f3f8:	e593f028 	ldr	pc, [r3, #40]
  58f3fc:	eafff8d6 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58f400:	e5943064 	ldr	r3, [r4, #100]
  58f404:	e3a01001 	mov	r1, #1	; 0x1
  58f408:	e1a02001 	mov	r2, r1
  58f40c:	e1a00003 	mov	r0, r3
  58f410:	e5933000 	ldr	r3, [r3]
  58f414:	e1a0e00f 	mov	lr, pc
  58f418:	e593f1e8 	ldr	pc, [r3, #488]
  58f41c:	eafff8ce 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58f420:	e5943064 	ldr	r3, [r4, #100]
  58f424:	e3a01055 	mov	r1, #85	; 0x55
  58f428:	e5d420bd 	ldrb	r2, [r4, #189]
  58f42c:	e1a00003 	mov	r0, r3
  58f430:	e5933000 	ldr	r3, [r3]
  58f434:	e1a0e00f 	mov	lr, pc
  58f438:	e593f028 	ldr	pc, [r3, #40]
  58f43c:	eafff8c6 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58f440:	e5943064 	ldr	r3, [r4, #100]
  58f444:	e3a01053 	mov	r1, #83	; 0x53
  58f448:	e5d420bb 	ldrb	r2, [r4, #187]
  58f44c:	e1a00003 	mov	r0, r3
  58f450:	e5933000 	ldr	r3, [r3]
  58f454:	e1a0e00f 	mov	lr, pc
  58f458:	e593f028 	ldr	pc, [r3, #40]
  58f45c:	eafff8be 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58f460:	42c80000 	.word	0x42c80000
  58f464:	00000000 	.word	0x00000000
  58f468:	007bf840 	.word	0x007bf840
  58f46c:	007bf860 	.word	0x007bf860
  58f470:	007bf838 	.word	0x007bf838
  58f474:	00003748 	.word	0x00003748
  58f478:	007bf7a4 	.word	0x007bf7a4
  58f47c:	007bf928 	.word	0x007bf928
  58f480:	007bf920 	.word	0x007bf920
  58f484:	e5943064 	ldr	r3, [r4, #100]
  58f488:	e3a01057 	mov	r1, #87	; 0x57
  58f48c:	e5d420bf 	ldrb	r2, [r4, #191]
  58f490:	e1a00003 	mov	r0, r3
  58f494:	e5933000 	ldr	r3, [r3]
  58f498:	e1a0e00f 	mov	lr, pc
  58f49c:	e593f028 	ldr	pc, [r3, #40]
  58f4a0:	eafff8ad 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58f4a4:	e51f1030 	ldr	r1, [pc, #-48]	; 58f47c <_ZN12CharacterTab10onSetValueERKSs+0x1dec>
  58f4a8:	e1a00008 	mov	r0, r8
  58f4ac:	e08f1001 	add	r1, pc, r1
  58f4b0:	eb1b7c74 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58f4b4:	e3500000 	cmp	r0, #0	; 0x0
  58f4b8:	0a00000f 	beq	58f4fc <_ZN12CharacterTab10onSetValueERKSs+0x1e6c>
  58f4bc:	e51f1044 	ldr	r1, [pc, #-68]	; 58f480 <_ZN12CharacterTab10onSetValueERKSs+0x1df0>
  58f4c0:	e1a00008 	mov	r0, r8
  58f4c4:	e08f1001 	add	r1, pc, r1
  58f4c8:	eb1b7c6e 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58f4cc:	e3500000 	cmp	r0, #0	; 0x0
  58f4d0:	1a00000f 	bne	58f514 <_ZN12CharacterTab10onSetValueERKSs+0x1e84>
  58f4d4:	eeb77b00 	fconstd	d7, #112
  58f4d8:	ed945a63 	flds	s10, [r4, #396]
  58f4dc:	ed9f6bc7 	vldr	d6, [pc, #796]	; 58f800 <_ZN12CharacterTab10onSetValueERKSs+0x2170>
  58f4e0:	e5943064 	ldr	r3, [r4, #100]
  58f4e4:	eeb85bc5 	fsitod	d5, s10
  58f4e8:	ee057b06 	fmacd	d7, d5, d6
  58f4ec:	eeb77bc7 	fcvtsd	s14, d7
  58f4f0:	ee172a10 	fmrs	r2, s14
  58f4f4:	e5832a30 	str	r2, [r3, #2608]
  58f4f8:	eafff897 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58f4fc:	ebf80648 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  58f500:	e5943064 	ldr	r3, [r4, #100]
  58f504:	e5d42117 	ldrb	r2, [r4, #279]
  58f508:	e5931700 	ldr	r1, [r3, #1792]
  58f50c:	ebfaf084 	bl	44b724 <_ZN13WeaponManager13unlimitedAmmoER11WeaponInfosb>
  58f510:	eafff891 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58f514:	e59f12ec 	ldr	r1, [pc, #748]	; 58f808 <_ZN12CharacterTab10onSetValueERKSs+0x2178>
  58f518:	e1a00008 	mov	r0, r8
  58f51c:	e08f1001 	add	r1, pc, r1
  58f520:	eb1b7c58 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58f524:	e3500000 	cmp	r0, #0	; 0x0
  58f528:	0a000043 	beq	58f63c <_ZN12CharacterTab10onSetValueERKSs+0x1fac>
  58f52c:	e59f12d8 	ldr	r1, [pc, #728]	; 58f80c <_ZN12CharacterTab10onSetValueERKSs+0x217c>
  58f530:	e1a00008 	mov	r0, r8
  58f534:	e08f1001 	add	r1, pc, r1
  58f538:	eb1b7c52 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58f53c:	e3500000 	cmp	r0, #0	; 0x0
  58f540:	0a00007f 	beq	58f744 <_ZN12CharacterTab10onSetValueERKSs+0x20b4>
  58f544:	e59f12c4 	ldr	r1, [pc, #708]	; 58f810 <_ZN12CharacterTab10onSetValueERKSs+0x2180>
  58f548:	e1a00008 	mov	r0, r8
  58f54c:	e08f1001 	add	r1, pc, r1
  58f550:	eb1b7c4c 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58f554:	e3500000 	cmp	r0, #0	; 0x0
  58f558:	1a00003b 	bne	58f64c <_ZN12CharacterTab10onSetValueERKSs+0x1fbc>
  58f55c:	e59f3328 	ldr	r3, [pc, #808]	; 58f88c <_ZN12CharacterTab10onSetValueERKSs+0x21fc>
  58f560:	e28d90e4 	add	r9, sp, #228	; 0xe4
  58f564:	e59f72a8 	ldr	r7, [pc, #680]	; 58f814 <_ZN12CharacterTab10onSetValueERKSs+0x2184>
  58f568:	e28d2f5f 	add	r2, sp, #380	; 0x17c
  58f56c:	e1a00009 	mov	r0, r9
  58f570:	e28db0e0 	add	fp, sp, #224	; 0xe0
  58f574:	e7958003 	ldr	r8, [r5, r3]
  58f578:	e08f7007 	add	r7, pc, r7
  58f57c:	e1a01007 	mov	r1, r7
  58f580:	e28d30dc 	add	r3, sp, #220	; 0xdc
  58f584:	e58d3014 	str	r3, [sp, #20]
  58f588:	e598a000 	ldr	sl, [r8]
  58f58c:	ebf996ad 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  58f590:	e1a01009 	mov	r1, r9
  58f594:	e28aaeb1 	add	sl, sl, #2832	; 0xb10
  58f598:	e1a0000a 	mov	r0, sl
  58f59c:	ebfce80b 	bl	4c95d0 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  58f5a0:	e5943194 	ldr	r3, [r4, #404]
  58f5a4:	e28d1e13 	add	r1, sp, #304	; 0x130
  58f5a8:	e5803004 	str	r3, [r0, #4]
  58f5ac:	e59d00e4 	ldr	r0, [sp, #228]
  58f5b0:	e240000c 	sub	r0, r0, #12	; 0xc
  58f5b4:	ebf9d6a9 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  58f5b8:	e598a000 	ldr	sl, [r8]
  58f5bc:	e28d2f5e 	add	r2, sp, #376	; 0x178
  58f5c0:	e1a01007 	mov	r1, r7
  58f5c4:	e1a0000b 	mov	r0, fp
  58f5c8:	e28aaeb1 	add	sl, sl, #2832	; 0xb10
  58f5cc:	ebf9969d 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  58f5d0:	e1a0100b 	mov	r1, fp
  58f5d4:	e1a0000a 	mov	r0, sl
  58f5d8:	ebfce7fc 	bl	4c95d0 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  58f5dc:	e59421a4 	ldr	r2, [r4, #420]
  58f5e0:	e5941194 	ldr	r1, [r4, #404]
  58f5e4:	ebfcea75 	bl	4c9fc0 <_ZN11HealthSkill22SetSprintDurationBonusEii>
  58f5e8:	e59d00e0 	ldr	r0, [sp, #224]
  58f5ec:	e28d1f4b 	add	r1, sp, #300	; 0x12c
  58f5f0:	e240000c 	sub	r0, r0, #12	; 0xc
  58f5f4:	ebf9d699 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  58f5f8:	e5983000 	ldr	r3, [r8]
  58f5fc:	e28d2f5d 	add	r2, sp, #372	; 0x174
  58f600:	e1a01007 	mov	r1, r7
  58f604:	e59d0014 	ldr	r0, [sp, #20]
  58f608:	e2837eb1 	add	r7, r3, #2832	; 0xb10
  58f60c:	ebf9968d 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  58f610:	e59d1014 	ldr	r1, [sp, #20]
  58f614:	e1a00007 	mov	r0, r7
  58f618:	ebfce7ec 	bl	4c95d0 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  58f61c:	e5941194 	ldr	r1, [r4, #404]
  58f620:	e59421a8 	ldr	r2, [r4, #424]
  58f624:	ebfcea77 	bl	4ca008 <_ZN11HealthSkill14SetHealthBonusEii>
  58f628:	e59d00dc 	ldr	r0, [sp, #220]
  58f62c:	e28d1f4a 	add	r1, sp, #296	; 0x128
  58f630:	e240000c 	sub	r0, r0, #12	; 0xc
  58f634:	ebf9d689 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  58f638:	eafff847 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58f63c:	ebf80648 	bl	390f64 <_ZN18WantedLevelManager11getInstanceEv>
  58f640:	e5941190 	ldr	r1, [r4, #400]
  58f644:	ebfb07be 	bl	451544 <_ZN18WantedLevelManager16forceWantedLevelEi>
  58f648:	eafff843 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58f64c:	e59f11c4 	ldr	r1, [pc, #452]	; 58f818 <_ZN12CharacterTab10onSetValueERKSs+0x2188>
  58f650:	e1a00008 	mov	r0, r8
  58f654:	e08f1001 	add	r1, pc, r1
  58f658:	eb1b7c0a 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58f65c:	e3500000 	cmp	r0, #0	; 0x0
  58f660:	1a00003a 	bne	58f750 <_ZN12CharacterTab10onSetValueERKSs+0x20c0>
  58f664:	e59f3220 	ldr	r3, [pc, #544]	; 58f88c <_ZN12CharacterTab10onSetValueERKSs+0x21fc>
  58f668:	e28d90d8 	add	r9, sp, #216	; 0xd8
  58f66c:	e59f71a8 	ldr	r7, [pc, #424]	; 58f81c <_ZN12CharacterTab10onSetValueERKSs+0x218c>
  58f670:	e28d2e17 	add	r2, sp, #368	; 0x170
  58f674:	e1a00009 	mov	r0, r9
  58f678:	e28db0d4 	add	fp, sp, #212	; 0xd4
  58f67c:	e7958003 	ldr	r8, [r5, r3]
  58f680:	e08f7007 	add	r7, pc, r7
  58f684:	e1a01007 	mov	r1, r7
  58f688:	e28d30d0 	add	r3, sp, #208	; 0xd0
  58f68c:	e58d3014 	str	r3, [sp, #20]
  58f690:	e598a000 	ldr	sl, [r8]
  58f694:	ebf9966b 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  58f698:	e1a01009 	mov	r1, r9
  58f69c:	e28aaeb1 	add	sl, sl, #2832	; 0xb10
  58f6a0:	e1a0000a 	mov	r0, sl
  58f6a4:	ebfce7c9 	bl	4c95d0 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  58f6a8:	e5943198 	ldr	r3, [r4, #408]
  58f6ac:	e28d1f49 	add	r1, sp, #292	; 0x124
  58f6b0:	e5803004 	str	r3, [r0, #4]
  58f6b4:	e59d00d8 	ldr	r0, [sp, #216]
  58f6b8:	e240000c 	sub	r0, r0, #12	; 0xc
  58f6bc:	ebf9d667 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  58f6c0:	e598a000 	ldr	sl, [r8]
  58f6c4:	e28d2f5b 	add	r2, sp, #364	; 0x16c
  58f6c8:	e1a01007 	mov	r1, r7
  58f6cc:	e1a0000b 	mov	r0, fp
  58f6d0:	e28aaeb1 	add	sl, sl, #2832	; 0xb10
  58f6d4:	ebf9965b 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  58f6d8:	e1a0100b 	mov	r1, fp
  58f6dc:	e1a0000a 	mov	r0, sl
  58f6e0:	ebfce7ba 	bl	4c95d0 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  58f6e4:	e59421ac 	ldr	r2, [r4, #428]
  58f6e8:	e5941198 	ldr	r1, [r4, #408]
  58f6ec:	ebfcea99 	bl	4ca158 <_ZN13StrengthSkill19SetBonusMeleeDamageEii>
  58f6f0:	e59d00d4 	ldr	r0, [sp, #212]
  58f6f4:	e28d1e12 	add	r1, sp, #288	; 0x120
  58f6f8:	e240000c 	sub	r0, r0, #12	; 0xc
  58f6fc:	ebf9d657 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  58f700:	e5983000 	ldr	r3, [r8]
  58f704:	e28d2f5a 	add	r2, sp, #360	; 0x168
  58f708:	e1a01007 	mov	r1, r7
  58f70c:	e59d0014 	ldr	r0, [sp, #20]
  58f710:	e2837eb1 	add	r7, r3, #2832	; 0xb10
  58f714:	ebf9964b 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  58f718:	e59d1014 	ldr	r1, [sp, #20]
  58f71c:	e1a00007 	mov	r0, r7
  58f720:	ebfce7aa 	bl	4c95d0 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  58f724:	e5941198 	ldr	r1, [r4, #408]
  58f728:	e59421b0 	ldr	r2, [r4, #432]
  58f72c:	ebfcea9f 	bl	4ca1b0 <_ZN13StrengthSkill25SetNaturalArmorAbsorptionEii>
  58f730:	e59d00d0 	ldr	r0, [sp, #208]
  58f734:	e28d1f47 	add	r1, sp, #284	; 0x11c
  58f738:	e240000c 	sub	r0, r0, #12	; 0xc
  58f73c:	ebf9d647 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  58f740:	eafff805 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58f744:	e5940064 	ldr	r0, [r4, #100]
  58f748:	eb000482 	bl	590958 <_ZN9Character16debugWeaponClearEv>
  58f74c:	eafff802 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58f750:	e59f10c8 	ldr	r1, [pc, #200]	; 58f820 <_ZN12CharacterTab10onSetValueERKSs+0x2190>
  58f754:	e1a00008 	mov	r0, r8
  58f758:	e08f1001 	add	r1, pc, r1
  58f75c:	eb1b7bc9 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58f760:	e3500000 	cmp	r0, #0	; 0x0
  58f764:	1a00004a 	bne	58f894 <_ZN12CharacterTab10onSetValueERKSs+0x2204>
  58f768:	e59f311c 	ldr	r3, [pc, #284]	; 58f88c <_ZN12CharacterTab10onSetValueERKSs+0x21fc>
  58f76c:	e28d90cc 	add	r9, sp, #204	; 0xcc
  58f770:	e59f70ac 	ldr	r7, [pc, #172]	; 58f824 <_ZN12CharacterTab10onSetValueERKSs+0x2194>
  58f774:	e28d2f59 	add	r2, sp, #356	; 0x164
  58f778:	e1a00009 	mov	r0, r9
  58f77c:	e28db0c8 	add	fp, sp, #200	; 0xc8
  58f780:	e7958003 	ldr	r8, [r5, r3]
  58f784:	e08f7007 	add	r7, pc, r7
  58f788:	e1a01007 	mov	r1, r7
  58f78c:	e598a000 	ldr	sl, [r8]
  58f790:	ebf9962c 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  58f794:	e1a01009 	mov	r1, r9
  58f798:	e28aaeb1 	add	sl, sl, #2832	; 0xb10
  58f79c:	e1a0000a 	mov	r0, sl
  58f7a0:	ebfce78a 	bl	4c95d0 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  58f7a4:	e594319c 	ldr	r3, [r4, #412]
  58f7a8:	e28d1f46 	add	r1, sp, #280	; 0x118
  58f7ac:	e5803004 	str	r3, [r0, #4]
  58f7b0:	e59d00cc 	ldr	r0, [sp, #204]
  58f7b4:	e240000c 	sub	r0, r0, #12	; 0xc
  58f7b8:	ebf9d628 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  58f7bc:	e5983000 	ldr	r3, [r8]
  58f7c0:	e28d2e16 	add	r2, sp, #352	; 0x160
  58f7c4:	e1a01007 	mov	r1, r7
  58f7c8:	e1a0000b 	mov	r0, fp
  58f7cc:	e2837eb1 	add	r7, r3, #2832	; 0xb10
  58f7d0:	ebf9961c 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  58f7d4:	e1a0100b 	mov	r1, fp
  58f7d8:	e1a00007 	mov	r0, r7
  58f7dc:	ebfce77b 	bl	4c95d0 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  58f7e0:	e594119c 	ldr	r1, [r4, #412]
  58f7e4:	e59421b4 	ldr	r2, [r4, #436]
  58f7e8:	ebfcea3c 	bl	4ca0e0 <_ZN12DrivingSkill20SetAccelerationBonusEii>
  58f7ec:	e59d00c8 	ldr	r0, [sp, #200]
  58f7f0:	e28d1f45 	add	r1, sp, #276	; 0x114
  58f7f4:	e240000c 	sub	r0, r0, #12	; 0xc
  58f7f8:	ebf9d618 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  58f7fc:	eafff7d6 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58f800:	47ae147b 	.word	0x47ae147b
  58f804:	bf847ae1 	.word	0xbf847ae1
  58f808:	007bf450 	.word	0x007bf450
  58f80c:	007bf87c 	.word	0x007bf87c
  58f810:	007bfe5c 	.word	0x007bfe5c
  58f814:	0079e178 	.word	0x0079e178
  58f818:	007bfd64 	.word	0x007bfd64
  58f81c:	0079e078 	.word	0x0079e078
  58f820:	007bfc70 	.word	0x007bfc70
  58f824:	0079df80 	.word	0x0079df80
  58f828:	007bfb3c 	.word	0x007bfb3c
  58f82c:	0079de44 	.word	0x0079de44
  58f830:	007bfa54 	.word	0x007bfa54
  58f834:	0079dd34 	.word	0x0079dd34
  58f838:	007bfa00 	.word	0x007bfa00
  58f83c:	0079dcc8 	.word	0x0079dcc8
  58f840:	007bf9a8 	.word	0x007bf9a8
  58f844:	0079dc64 	.word	0x0079dc64
  58f848:	007bf954 	.word	0x007bf954
  58f84c:	0079dbf8 	.word	0x0079dbf8
  58f850:	007bf904 	.word	0x007bf904
  58f854:	0079db98 	.word	0x0079db98
  58f858:	007bf8b8 	.word	0x007bf8b8
  58f85c:	0079db30 	.word	0x0079db30
  58f860:	007bf064 	.word	0x007bf064
  58f864:	007bf0c4 	.word	0x007bf0c4
  58f868:	007bf0c0 	.word	0x007bf0c0
  58f86c:	007bf03c 	.word	0x007bf03c
  58f870:	007bf09c 	.word	0x007bf09c
  58f874:	007bf090 	.word	0x007bf090
  58f878:	007bf084 	.word	0x007bf084
  58f87c:	007bf078 	.word	0x007bf078
  58f880:	007bef70 	.word	0x007bef70
  58f884:	007bed38 	.word	0x007bed38
  58f888:	007bef84 	.word	0x007bef84
  58f88c:	00003748 	.word	0x00003748
  58f890:	007bef0c 	.word	0x007bef0c
  58f894:	e51f1074 	ldr	r1, [pc, #-116]	; 58f828 <_ZN12CharacterTab10onSetValueERKSs+0x2198>
  58f898:	e1a00008 	mov	r0, r8
  58f89c:	e08f1001 	add	r1, pc, r1
  58f8a0:	eb1b7b78 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58f8a4:	e3500000 	cmp	r0, #0	; 0x0
  58f8a8:	1a000037 	bne	58f98c <_ZN12CharacterTab10onSetValueERKSs+0x22fc>
  58f8ac:	e51f3028 	ldr	r3, [pc, #-40]	; 58f88c <_ZN12CharacterTab10onSetValueERKSs+0x21fc>
  58f8b0:	e28d90c4 	add	r9, sp, #196	; 0xc4
  58f8b4:	e51f7090 	ldr	r7, [pc, #-144]	; 58f82c <_ZN12CharacterTab10onSetValueERKSs+0x219c>
  58f8b8:	e28d2f57 	add	r2, sp, #348	; 0x15c
  58f8bc:	e1a00009 	mov	r0, r9
  58f8c0:	e28db0c0 	add	fp, sp, #192	; 0xc0
  58f8c4:	e7958003 	ldr	r8, [r5, r3]
  58f8c8:	e08f7007 	add	r7, pc, r7
  58f8cc:	e1a01007 	mov	r1, r7
  58f8d0:	e28d30bc 	add	r3, sp, #188	; 0xbc
  58f8d4:	e58d3014 	str	r3, [sp, #20]
  58f8d8:	e598a000 	ldr	sl, [r8]
  58f8dc:	ebf995d9 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  58f8e0:	e1a01009 	mov	r1, r9
  58f8e4:	e28aaeb1 	add	sl, sl, #2832	; 0xb10
  58f8e8:	e1a0000a 	mov	r0, sl
  58f8ec:	ebfce737 	bl	4c95d0 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  58f8f0:	e59431a0 	ldr	r3, [r4, #416]
  58f8f4:	e28d1e11 	add	r1, sp, #272	; 0x110
  58f8f8:	e5803004 	str	r3, [r0, #4]
  58f8fc:	e59d00c4 	ldr	r0, [sp, #196]
  58f900:	e240000c 	sub	r0, r0, #12	; 0xc
  58f904:	ebf9d5d5 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  58f908:	e598a000 	ldr	sl, [r8]
  58f90c:	e28d2f56 	add	r2, sp, #344	; 0x158
  58f910:	e1a01007 	mov	r1, r7
  58f914:	e1a0000b 	mov	r0, fp
  58f918:	e28aaeb1 	add	sl, sl, #2832	; 0xb10
  58f91c:	ebf995c9 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  58f920:	e1a0100b 	mov	r1, fp
  58f924:	e1a0000a 	mov	r0, sl
  58f928:	ebfce728 	bl	4c95d0 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  58f92c:	e59421b8 	ldr	r2, [r4, #440]
  58f930:	e59411a0 	ldr	r1, [r4, #416]
  58f934:	ebfcea39 	bl	4ca220 <_ZN13ShootingSkill14SetBonusDamageEii>
  58f938:	e59d00c0 	ldr	r0, [sp, #192]
  58f93c:	e28d1f43 	add	r1, sp, #268	; 0x10c
  58f940:	e240000c 	sub	r0, r0, #12	; 0xc
  58f944:	ebf9d5c5 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  58f948:	e5983000 	ldr	r3, [r8]
  58f94c:	e28d2f55 	add	r2, sp, #340	; 0x154
  58f950:	e1a01007 	mov	r1, r7
  58f954:	e59d0014 	ldr	r0, [sp, #20]
  58f958:	e2837eb1 	add	r7, r3, #2832	; 0xb10
  58f95c:	ebf995b9 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  58f960:	e59d1014 	ldr	r1, [sp, #20]
  58f964:	e1a00007 	mov	r0, r7
  58f968:	ebfce718 	bl	4c95d0 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  58f96c:	e59411a0 	ldr	r1, [r4, #416]
  58f970:	e59421b8 	ldr	r2, [r4, #440]
  58f974:	ebfcea3f 	bl	4ca278 <_ZN13ShootingSkill16SetAccuracyBonusEii>
  58f978:	e59d00bc 	ldr	r0, [sp, #188]
  58f97c:	e28d1f42 	add	r1, sp, #264	; 0x108
  58f980:	e240000c 	sub	r0, r0, #12	; 0xc
  58f984:	ebf9d5b5 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  58f988:	eafff773 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58f98c:	e51f1164 	ldr	r1, [pc, #-356]	; 58f830 <_ZN12CharacterTab10onSetValueERKSs+0x21a0>
  58f990:	e1a00008 	mov	r0, r8
  58f994:	e08f1001 	add	r1, pc, r1
  58f998:	eb1b7b3a 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58f99c:	e3500000 	cmp	r0, #0	; 0x0
  58f9a0:	1a000014 	bne	58f9f8 <_ZN12CharacterTab10onSetValueERKSs+0x2368>
  58f9a4:	e51f3120 	ldr	r3, [pc, #-288]	; 58f88c <_ZN12CharacterTab10onSetValueERKSs+0x21fc>
  58f9a8:	e28d70b8 	add	r7, sp, #184	; 0xb8
  58f9ac:	e51f1180 	ldr	r1, [pc, #-384]	; 58f834 <_ZN12CharacterTab10onSetValueERKSs+0x21a4>
  58f9b0:	e28d2e15 	add	r2, sp, #336	; 0x150
  58f9b4:	e1a00007 	mov	r0, r7
  58f9b8:	e7953003 	ldr	r3, [r5, r3]
  58f9bc:	e08f1001 	add	r1, pc, r1
  58f9c0:	e5938000 	ldr	r8, [r3]
  58f9c4:	ebf9959f 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  58f9c8:	e1a01007 	mov	r1, r7
  58f9cc:	e2888eb1 	add	r8, r8, #2832	; 0xb10
  58f9d0:	e1a00008 	mov	r0, r8
  58f9d4:	ebfce6fd 	bl	4c95d0 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  58f9d8:	e5941194 	ldr	r1, [r4, #404]
  58f9dc:	e59421a4 	ldr	r2, [r4, #420]
  58f9e0:	ebfce976 	bl	4c9fc0 <_ZN11HealthSkill22SetSprintDurationBonusEii>
  58f9e4:	e59d00b8 	ldr	r0, [sp, #184]
  58f9e8:	e28d1f41 	add	r1, sp, #260	; 0x104
  58f9ec:	e240000c 	sub	r0, r0, #12	; 0xc
  58f9f0:	ebf9d59a 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  58f9f4:	eafff758 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58f9f8:	e51f11c8 	ldr	r1, [pc, #-456]	; 58f838 <_ZN12CharacterTab10onSetValueERKSs+0x21a8>
  58f9fc:	e1a00008 	mov	r0, r8
  58fa00:	e08f1001 	add	r1, pc, r1
  58fa04:	eb1b7b1f 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58fa08:	e3500000 	cmp	r0, #0	; 0x0
  58fa0c:	1a000014 	bne	58fa64 <_ZN12CharacterTab10onSetValueERKSs+0x23d4>
  58fa10:	e51f318c 	ldr	r3, [pc, #-396]	; 58f88c <_ZN12CharacterTab10onSetValueERKSs+0x21fc>
  58fa14:	e28d70b4 	add	r7, sp, #180	; 0xb4
  58fa18:	e51f11e4 	ldr	r1, [pc, #-484]	; 58f83c <_ZN12CharacterTab10onSetValueERKSs+0x21ac>
  58fa1c:	e28d2f53 	add	r2, sp, #332	; 0x14c
  58fa20:	e1a00007 	mov	r0, r7
  58fa24:	e7953003 	ldr	r3, [r5, r3]
  58fa28:	e08f1001 	add	r1, pc, r1
  58fa2c:	e5938000 	ldr	r8, [r3]
  58fa30:	ebf99584 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  58fa34:	e1a01007 	mov	r1, r7
  58fa38:	e2888eb1 	add	r8, r8, #2832	; 0xb10
  58fa3c:	e1a00008 	mov	r0, r8
  58fa40:	ebfce6e2 	bl	4c95d0 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  58fa44:	e5941194 	ldr	r1, [r4, #404]
  58fa48:	e59421a8 	ldr	r2, [r4, #424]
  58fa4c:	ebfce96d 	bl	4ca008 <_ZN11HealthSkill14SetHealthBonusEii>
  58fa50:	e59d00b4 	ldr	r0, [sp, #180]
  58fa54:	e28d1c01 	add	r1, sp, #256	; 0x100
  58fa58:	e240000c 	sub	r0, r0, #12	; 0xc
  58fa5c:	ebf9d57f 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  58fa60:	eafff73d 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58fa64:	e51f122c 	ldr	r1, [pc, #-556]	; 58f840 <_ZN12CharacterTab10onSetValueERKSs+0x21b0>
  58fa68:	e1a00008 	mov	r0, r8
  58fa6c:	e08f1001 	add	r1, pc, r1
  58fa70:	eb1b7b04 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58fa74:	e3500000 	cmp	r0, #0	; 0x0
  58fa78:	1a000014 	bne	58fad0 <_ZN12CharacterTab10onSetValueERKSs+0x2440>
  58fa7c:	e51f31f8 	ldr	r3, [pc, #-504]	; 58f88c <_ZN12CharacterTab10onSetValueERKSs+0x21fc>
  58fa80:	e28d70b0 	add	r7, sp, #176	; 0xb0
  58fa84:	e51f1248 	ldr	r1, [pc, #-584]	; 58f844 <_ZN12CharacterTab10onSetValueERKSs+0x21b4>
  58fa88:	e28d2f52 	add	r2, sp, #328	; 0x148
  58fa8c:	e1a00007 	mov	r0, r7
  58fa90:	e7953003 	ldr	r3, [r5, r3]
  58fa94:	e08f1001 	add	r1, pc, r1
  58fa98:	e5938000 	ldr	r8, [r3]
  58fa9c:	ebf99569 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  58faa0:	e1a01007 	mov	r1, r7
  58faa4:	e2888eb1 	add	r8, r8, #2832	; 0xb10
  58faa8:	e1a00008 	mov	r0, r8
  58faac:	ebfce6c7 	bl	4c95d0 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  58fab0:	e5941198 	ldr	r1, [r4, #408]
  58fab4:	e59421ac 	ldr	r2, [r4, #428]
  58fab8:	ebfce9a6 	bl	4ca158 <_ZN13StrengthSkill19SetBonusMeleeDamageEii>
  58fabc:	e59d00b0 	ldr	r0, [sp, #176]
  58fac0:	e28d10fc 	add	r1, sp, #252	; 0xfc
  58fac4:	e240000c 	sub	r0, r0, #12	; 0xc
  58fac8:	ebf9d564 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  58facc:	eafff722 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58fad0:	e51f1290 	ldr	r1, [pc, #-656]	; 58f848 <_ZN12CharacterTab10onSetValueERKSs+0x21b8>
  58fad4:	e1a00008 	mov	r0, r8
  58fad8:	e08f1001 	add	r1, pc, r1
  58fadc:	eb1b7ae9 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58fae0:	e3500000 	cmp	r0, #0	; 0x0
  58fae4:	1a000014 	bne	58fb3c <_ZN12CharacterTab10onSetValueERKSs+0x24ac>
  58fae8:	e51f3264 	ldr	r3, [pc, #-612]	; 58f88c <_ZN12CharacterTab10onSetValueERKSs+0x21fc>
  58faec:	e28d70ac 	add	r7, sp, #172	; 0xac
  58faf0:	e51f12ac 	ldr	r1, [pc, #-684]	; 58f84c <_ZN12CharacterTab10onSetValueERKSs+0x21bc>
  58faf4:	e28d2f51 	add	r2, sp, #324	; 0x144
  58faf8:	e1a00007 	mov	r0, r7
  58fafc:	e7953003 	ldr	r3, [r5, r3]
  58fb00:	e08f1001 	add	r1, pc, r1
  58fb04:	e5938000 	ldr	r8, [r3]
  58fb08:	ebf9954e 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  58fb0c:	e1a01007 	mov	r1, r7
  58fb10:	e2888eb1 	add	r8, r8, #2832	; 0xb10
  58fb14:	e1a00008 	mov	r0, r8
  58fb18:	ebfce6ac 	bl	4c95d0 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  58fb1c:	e5941198 	ldr	r1, [r4, #408]
  58fb20:	e59421b0 	ldr	r2, [r4, #432]
  58fb24:	ebfce9a1 	bl	4ca1b0 <_ZN13StrengthSkill25SetNaturalArmorAbsorptionEii>
  58fb28:	e59d00ac 	ldr	r0, [sp, #172]
  58fb2c:	e28d10f8 	add	r1, sp, #248	; 0xf8
  58fb30:	e240000c 	sub	r0, r0, #12	; 0xc
  58fb34:	ebf9d549 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  58fb38:	eafff707 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58fb3c:	e51f12f4 	ldr	r1, [pc, #-756]	; 58f850 <_ZN12CharacterTab10onSetValueERKSs+0x21c0>
  58fb40:	e1a00008 	mov	r0, r8
  58fb44:	e08f1001 	add	r1, pc, r1
  58fb48:	eb1b7ace 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58fb4c:	e3500000 	cmp	r0, #0	; 0x0
  58fb50:	1a000014 	bne	58fba8 <_ZN12CharacterTab10onSetValueERKSs+0x2518>
  58fb54:	e51f32d0 	ldr	r3, [pc, #-720]	; 58f88c <_ZN12CharacterTab10onSetValueERKSs+0x21fc>
  58fb58:	e28d70a8 	add	r7, sp, #168	; 0xa8
  58fb5c:	e51f1310 	ldr	r1, [pc, #-784]	; 58f854 <_ZN12CharacterTab10onSetValueERKSs+0x21c4>
  58fb60:	e28d2d05 	add	r2, sp, #320	; 0x140
  58fb64:	e1a00007 	mov	r0, r7
  58fb68:	e7953003 	ldr	r3, [r5, r3]
  58fb6c:	e08f1001 	add	r1, pc, r1
  58fb70:	e5938000 	ldr	r8, [r3]
  58fb74:	ebf99533 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  58fb78:	e1a01007 	mov	r1, r7
  58fb7c:	e2888eb1 	add	r8, r8, #2832	; 0xb10
  58fb80:	e1a00008 	mov	r0, r8
  58fb84:	ebfce691 	bl	4c95d0 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  58fb88:	e594119c 	ldr	r1, [r4, #412]
  58fb8c:	e59421b4 	ldr	r2, [r4, #436]
  58fb90:	ebfce952 	bl	4ca0e0 <_ZN12DrivingSkill20SetAccelerationBonusEii>
  58fb94:	e59d00a8 	ldr	r0, [sp, #168]
  58fb98:	e28d10f4 	add	r1, sp, #244	; 0xf4
  58fb9c:	e240000c 	sub	r0, r0, #12	; 0xc
  58fba0:	ebf9d52e 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  58fba4:	eafff6ec 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58fba8:	e51f1358 	ldr	r1, [pc, #-856]	; 58f858 <_ZN12CharacterTab10onSetValueERKSs+0x21c8>
  58fbac:	e1a00008 	mov	r0, r8
  58fbb0:	e08f1001 	add	r1, pc, r1
  58fbb4:	eb1b7ab3 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58fbb8:	e3500000 	cmp	r0, #0	; 0x0
  58fbbc:	1a000026 	bne	58fc5c <_ZN12CharacterTab10onSetValueERKSs+0x25cc>
  58fbc0:	e51f333c 	ldr	r3, [pc, #-828]	; 58f88c <_ZN12CharacterTab10onSetValueERKSs+0x21fc>
  58fbc4:	e28d90a4 	add	r9, sp, #164	; 0xa4
  58fbc8:	e51f7374 	ldr	r7, [pc, #-884]	; 58f85c <_ZN12CharacterTab10onSetValueERKSs+0x21cc>
  58fbcc:	e28d2f4f 	add	r2, sp, #316	; 0x13c
  58fbd0:	e1a00009 	mov	r0, r9
  58fbd4:	e28db0a0 	add	fp, sp, #160	; 0xa0
  58fbd8:	e7958003 	ldr	r8, [r5, r3]
  58fbdc:	e08f7007 	add	r7, pc, r7
  58fbe0:	e1a01007 	mov	r1, r7
  58fbe4:	e598a000 	ldr	sl, [r8]
  58fbe8:	ebf99516 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  58fbec:	e1a01009 	mov	r1, r9
  58fbf0:	e28aaeb1 	add	sl, sl, #2832	; 0xb10
  58fbf4:	e1a0000a 	mov	r0, sl
  58fbf8:	ebfce674 	bl	4c95d0 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  58fbfc:	e59421b8 	ldr	r2, [r4, #440]
  58fc00:	e59411a0 	ldr	r1, [r4, #416]
  58fc04:	ebfce985 	bl	4ca220 <_ZN13ShootingSkill14SetBonusDamageEii>
  58fc08:	e59d00a4 	ldr	r0, [sp, #164]
  58fc0c:	e28d10f0 	add	r1, sp, #240	; 0xf0
  58fc10:	e240000c 	sub	r0, r0, #12	; 0xc
  58fc14:	ebf9d511 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  58fc18:	e5983000 	ldr	r3, [r8]
  58fc1c:	e28d2f4e 	add	r2, sp, #312	; 0x138
  58fc20:	e1a01007 	mov	r1, r7
  58fc24:	e1a0000b 	mov	r0, fp
  58fc28:	e2837eb1 	add	r7, r3, #2832	; 0xb10
  58fc2c:	ebf99505 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  58fc30:	e1a0100b 	mov	r1, fp
  58fc34:	e1a00007 	mov	r0, r7
  58fc38:	ebfce664 	bl	4c95d0 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  58fc3c:	e59411a0 	ldr	r1, [r4, #416]
  58fc40:	e59421b8 	ldr	r2, [r4, #440]
  58fc44:	ebfce98b 	bl	4ca278 <_ZN13ShootingSkill16SetAccuracyBonusEii>
  58fc48:	e59d00a0 	ldr	r0, [sp, #160]
  58fc4c:	e28d10ec 	add	r1, sp, #236	; 0xec
  58fc50:	e240000c 	sub	r0, r0, #12	; 0xc
  58fc54:	ebf9d501 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  58fc58:	eafff6bf 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58fc5c:	e51f1404 	ldr	r1, [pc, #-1028]	; 58f860 <_ZN12CharacterTab10onSetValueERKSs+0x21d0>
  58fc60:	e1a00008 	mov	r0, r8
  58fc64:	e08f1001 	add	r1, pc, r1
  58fc68:	eb1b7a86 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58fc6c:	e3500000 	cmp	r0, #0	; 0x0
  58fc70:	0a000035 	beq	58fd4c <_ZN12CharacterTab10onSetValueERKSs+0x26bc>
  58fc74:	e51f1418 	ldr	r1, [pc, #-1048]	; 58f864 <_ZN12CharacterTab10onSetValueERKSs+0x21d4>
  58fc78:	e1a00008 	mov	r0, r8
  58fc7c:	e08f1001 	add	r1, pc, r1
  58fc80:	eb1b7a80 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58fc84:	e2501000 	subs	r1, r0, #0	; 0x0
  58fc88:	0a00009e 	beq	58ff08 <_ZN12CharacterTab10onSetValueERKSs+0x2878>
  58fc8c:	e51f142c 	ldr	r1, [pc, #-1068]	; 58f868 <_ZN12CharacterTab10onSetValueERKSs+0x21d8>
  58fc90:	e1a00008 	mov	r0, r8
  58fc94:	e08f1001 	add	r1, pc, r1
  58fc98:	eb1b7a7a 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58fc9c:	e3500000 	cmp	r0, #0	; 0x0
  58fca0:	0a000093 	beq	58fef4 <_ZN12CharacterTab10onSetValueERKSs+0x2864>
  58fca4:	e51f1440 	ldr	r1, [pc, #-1088]	; 58f86c <_ZN12CharacterTab10onSetValueERKSs+0x21dc>
  58fca8:	e1a00008 	mov	r0, r8
  58fcac:	e08f1001 	add	r1, pc, r1
  58fcb0:	eb1b7a74 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58fcb4:	e3500000 	cmp	r0, #0	; 0x0
  58fcb8:	0a00009f 	beq	58ff3c <_ZN12CharacterTab10onSetValueERKSs+0x28ac>
  58fcbc:	e51f1454 	ldr	r1, [pc, #-1108]	; 58f870 <_ZN12CharacterTab10onSetValueERKSs+0x21e0>
  58fcc0:	e1a00008 	mov	r0, r8
  58fcc4:	e08f1001 	add	r1, pc, r1
  58fcc8:	eb1b7a6e 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58fccc:	e2507000 	subs	r7, r0, #0	; 0x0
  58fcd0:	0a00007e 	beq	58fed0 <_ZN12CharacterTab10onSetValueERKSs+0x2840>
  58fcd4:	e51f1468 	ldr	r1, [pc, #-1128]	; 58f874 <_ZN12CharacterTab10onSetValueERKSs+0x21e4>
  58fcd8:	e1a00008 	mov	r0, r8
  58fcdc:	e08f1001 	add	r1, pc, r1
  58fce0:	eb1b7a68 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58fce4:	e3500000 	cmp	r0, #0	; 0x0
  58fce8:	0a00005f 	beq	58fe6c <_ZN12CharacterTab10onSetValueERKSs+0x27dc>
  58fcec:	e51f147c 	ldr	r1, [pc, #-1148]	; 58f878 <_ZN12CharacterTab10onSetValueERKSs+0x21e8>
  58fcf0:	e1a00008 	mov	r0, r8
  58fcf4:	e08f1001 	add	r1, pc, r1
  58fcf8:	eb1b7a62 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58fcfc:	e3500000 	cmp	r0, #0	; 0x0
  58fd00:	0a000052 	beq	58fe50 <_ZN12CharacterTab10onSetValueERKSs+0x27c0>
  58fd04:	e51f1490 	ldr	r1, [pc, #-1168]	; 58f87c <_ZN12CharacterTab10onSetValueERKSs+0x21ec>
  58fd08:	e1a00008 	mov	r0, r8
  58fd0c:	e08f1001 	add	r1, pc, r1
  58fd10:	eb1b7a5c 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58fd14:	e3500000 	cmp	r0, #0	; 0x0
  58fd18:	0a00002c 	beq	58fdd0 <_ZN12CharacterTab10onSetValueERKSs+0x2740>
  58fd1c:	e51f14a4 	ldr	r1, [pc, #-1188]	; 58f880 <_ZN12CharacterTab10onSetValueERKSs+0x21f0>
  58fd20:	e1a00008 	mov	r0, r8
  58fd24:	e08f1001 	add	r1, pc, r1
  58fd28:	eb1b7a56 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58fd2c:	e3500000 	cmp	r0, #0	; 0x0
  58fd30:	1a000012 	bne	58fd80 <_ZN12CharacterTab10onSetValueERKSs+0x26f0>
  58fd34:	e5d41116 	ldrb	r1, [r4, #278]
  58fd38:	e3510000 	cmp	r1, #0	; 0x0
  58fd3c:	0a00000c 	beq	58fd74 <_ZN12CharacterTab10onSetValueERKSs+0x26e4>
  58fd40:	e5940064 	ldr	r0, [r4, #100]
  58fd44:	ebff7f72 	bl	56fb14 <_ZN9Character15resetCollisionsEv>
  58fd48:	eafff683 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58fd4c:	e5944064 	ldr	r4, [r4, #100]
  58fd50:	e1a00004 	mov	r0, r4
  58fd54:	eb00095c 	bl	5922cc <_ZNK9Character10isInTurretEv>
  58fd58:	e3001fdb 	movw	r1, #4059	; 0xfdb
  58fd5c:	e3441049 	movt	r1, #16457	; 0x4049
  58fd60:	e2202001 	eor	r2, r0, #1	; 0x1
  58fd64:	e1a00004 	mov	r0, r4
  58fd68:	e6ef2072 	uxtb	r2, r2
  58fd6c:	ebffac53 	bl	57aec0 <_ZN9Character6rotateEfb>
  58fd70:	eafff679 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58fd74:	e5940064 	ldr	r0, [r4, #100]
  58fd78:	ebff7f45 	bl	56fa94 <_ZN9Character16removeCollisionsEb>
  58fd7c:	eafff676 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58fd80:	e51f1504 	ldr	r1, [pc, #-1284]	; 58f884 <_ZN12CharacterTab10onSetValueERKSs+0x21f4>
  58fd84:	e1a00008 	mov	r0, r8
  58fd88:	e08f1001 	add	r1, pc, r1
  58fd8c:	eb1b7a3d 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58fd90:	e250a000 	subs	sl, r0, #0	; 0x0
  58fd94:	1a00001a 	bne	58fe04 <_ZN12CharacterTab10onSetValueERKSs+0x2774>
  58fd98:	ebfdc601 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  58fd9c:	e3a01005 	mov	r1, #5	; 0x5
  58fda0:	ebfdc902 	bl	5021b0 <_ZNK13CameraManager14isActiveCameraEi>
  58fda4:	e2507000 	subs	r7, r0, #0	; 0x0
  58fda8:	0a00000e 	beq	58fde8 <_ZN12CharacterTab10onSetValueERKSs+0x2758>
  58fdac:	ebfdc5fc 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  58fdb0:	e51f252c 	ldr	r2, [pc, #-1324]	; 58f88c <_ZN12CharacterTab10onSetValueERKSs+0x21fc>
  58fdb4:	e58da000 	str	sl, [sp]
  58fdb8:	e1a0100a 	mov	r1, sl
  58fdbc:	e3a03000 	mov	r3, #0	; 0x0
  58fdc0:	e7952002 	ldr	r2, [r5, r2]
  58fdc4:	e5922000 	ldr	r2, [r2]
  58fdc8:	ebfdc93c 	bl	5022c0 <_ZN13CameraManager9enterModeEiP11LevelObjectfi>
  58fdcc:	eafff662 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58fdd0:	e51f354c 	ldr	r3, [pc, #-1356]	; 58f88c <_ZN12CharacterTab10onSetValueERKSs+0x21fc>
  58fdd4:	e59411c8 	ldr	r1, [r4, #456]
  58fdd8:	e7953003 	ldr	r3, [r5, r3]
  58fddc:	e5930000 	ldr	r0, [r3]
  58fde0:	ebfc9514 	bl	4b5238 <_ZN6Player7subCashEi>
  58fde4:	eafff65c 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58fde8:	ebfdc5ed 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  58fdec:	e5942064 	ldr	r2, [r4, #100]
  58fdf0:	e3a01005 	mov	r1, #5	; 0x5
  58fdf4:	e3a03000 	mov	r3, #0	; 0x0
  58fdf8:	e58d7000 	str	r7, [sp]
  58fdfc:	ebfdc92f 	bl	5022c0 <_ZN13CameraManager9enterModeEiP11LevelObjectfi>
  58fe00:	eafff655 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58fe04:	e51f1584 	ldr	r1, [pc, #-1412]	; 58f888 <_ZN12CharacterTab10onSetValueERKSs+0x21f8>
  58fe08:	e1a00008 	mov	r0, r8
  58fe0c:	e08f1001 	add	r1, pc, r1
  58fe10:	eb1b7a1c 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58fe14:	e3500000 	cmp	r0, #0	; 0x0
  58fe18:	1a000019 	bne	58fe84 <_ZN12CharacterTab10onSetValueERKSs+0x27f4>
  58fe1c:	eef77a00 	fconsts	s15, #112
  58fe20:	e5943064 	ldr	r3, [r4, #100]
  58fe24:	e28d1030 	add	r1, sp, #48	; 0x30
  58fe28:	edcd7a0f 	fsts	s15, [sp, #60]
  58fe2c:	edcd7a0c 	fsts	s15, [sp, #48]
  58fe30:	edcd7a0d 	fsts	s15, [sp, #52]
  58fe34:	edcd7a0e 	fsts	s15, [sp, #56]
  58fe38:	e5933024 	ldr	r3, [r3, #36]
  58fe3c:	e1a00003 	mov	r0, r3
  58fe40:	e5933000 	ldr	r3, [r3]
  58fe44:	e1a0e00f 	mov	lr, pc
  58fe48:	e593f0a0 	ldr	pc, [r3, #160]
  58fe4c:	eafff642 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58fe50:	e51f35cc 	ldr	r3, [pc, #-1484]	; 58f88c <_ZN12CharacterTab10onSetValueERKSs+0x21fc>
  58fe54:	e3002bb8 	movw	r2, #3000	; 0xbb8
  58fe58:	e59411c8 	ldr	r1, [r4, #456]
  58fe5c:	e7953003 	ldr	r3, [r5, r3]
  58fe60:	e5930000 	ldr	r0, [r3]
  58fe64:	ebfc9487 	bl	4b5088 <_ZN6Player7addCashEii>
  58fe68:	eafff63b 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58fe6c:	e51f35e8 	ldr	r3, [pc, #-1512]	; 58f88c <_ZN12CharacterTab10onSetValueERKSs+0x21fc>
  58fe70:	e7953003 	ldr	r3, [r5, r3]
  58fe74:	e5933000 	ldr	r3, [r3]
  58fe78:	e5930b54 	ldr	r0, [r3, #2900]
  58fe7c:	ebfbdbc7 	bl	486da0 <_ZN14ConsumableItem6subOneEv>
  58fe80:	eafff635 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58fe84:	e51f15fc 	ldr	r1, [pc, #-1532]	; 58f890 <_ZN12CharacterTab10onSetValueERKSs+0x2200>
  58fe88:	e1a00008 	mov	r0, r8
  58fe8c:	e08f1001 	add	r1, pc, r1
  58fe90:	eb1b79fc 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58fe94:	e3500000 	cmp	r0, #0	; 0x0
  58fe98:	1a00002b 	bne	58ff4c <_ZN12CharacterTab10onSetValueERKSs+0x28bc>
  58fe9c:	e5943064 	ldr	r3, [r4, #100]
  58fea0:	eddf7a47 	flds	s15, [pc, #284]
  58fea4:	edcd7a0f 	fsts	s15, [sp, #60]
  58fea8:	edcd7a0c 	fsts	s15, [sp, #48]
  58feac:	edcd7a0d 	fsts	s15, [sp, #52]
  58feb0:	edcd7a0e 	fsts	s15, [sp, #56]
  58feb4:	e5933024 	ldr	r3, [r3, #36]
  58feb8:	e28d1030 	add	r1, sp, #48	; 0x30
  58febc:	e1a00003 	mov	r0, r3
  58fec0:	e5933000 	ldr	r3, [r3]
  58fec4:	e1a0e00f 	mov	lr, pc
  58fec8:	e593f0a0 	ldr	pc, [r3, #160]
  58fecc:	eafff622 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58fed0:	e59f30f4 	ldr	r3, [pc, #244]	; 58ffcc <_ZN12CharacterTab10onSetValueERKSs+0x293c>
  58fed4:	e7953003 	ldr	r3, [r5, r3]
  58fed8:	e5933000 	ldr	r3, [r3]
  58fedc:	e5930b54 	ldr	r0, [r3, #2900]
  58fee0:	ebfbdba4 	bl	486d78 <_ZN14ConsumableItem6addOneEv>
  58fee4:	ebf7eb03 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  58fee8:	e1a01007 	mov	r1, r7
  58feec:	ebfa522a 	bl	42479c <_ZN11CHudManager13pokeHealthBarEb>
  58fef0:	eafff619 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58fef4:	e59f30d0 	ldr	r3, [pc, #208]	; 58ffcc <_ZN12CharacterTab10onSetValueERKSs+0x293c>
  58fef8:	e7953003 	ldr	r3, [r5, r3]
  58fefc:	e5930000 	ldr	r0, [r3]
  58ff00:	ebfca115 	bl	4b835c <_ZN6Player14printFollowersEv>
  58ff04:	eafff614 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58ff08:	e59f30bc 	ldr	r3, [pc, #188]	; 58ffcc <_ZN12CharacterTab10onSetValueERKSs+0x293c>
  58ff0c:	e3a02001 	mov	r2, #1	; 0x1
  58ff10:	e7957003 	ldr	r7, [r5, r3]
  58ff14:	e5970000 	ldr	r0, [r7]
  58ff18:	ebfc9e83 	bl	4b792c <_ZN6Player8setLevelEib>
  58ff1c:	e5977000 	ldr	r7, [r7]
  58ff20:	ebfb43dd 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  58ff24:	e59411c0 	ldr	r1, [r4, #448]
  58ff28:	ebfb4c35 	bl	463004 <_ZNK12StoryManager13getReputationEi>
  58ff2c:	e1a01000 	mov	r1, r0
  58ff30:	e1a00007 	mov	r0, r7
  58ff34:	ebfc9de9 	bl	4b76e0 <_ZN6Player13setReputationEi>
  58ff38:	eafff607 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58ff3c:	e5941140 	ldr	r1, [r4, #320]
  58ff40:	e5940064 	ldr	r0, [r4, #100]
  58ff44:	ebff7b9d 	bl	56edc0 <_ZN9Character7setMassEf>
  58ff48:	eafff603 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58ff4c:	e59f107c 	ldr	r1, [pc, #124]	; 58ffd0 <_ZN12CharacterTab10onSetValueERKSs+0x2940>
  58ff50:	e1a00008 	mov	r0, r8
  58ff54:	e08f1001 	add	r1, pc, r1
  58ff58:	eb1b79ca 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  58ff5c:	e3500000 	cmp	r0, #0	; 0x0
  58ff60:	1afff5fd 	bne	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58ff64:	eeb78a00 	fconsts	s16, #112
  58ff68:	e5943064 	ldr	r3, [r4, #100]
  58ff6c:	e28d1040 	add	r1, sp, #64	; 0x40
  58ff70:	e5933024 	ldr	r3, [r3, #36]
  58ff74:	e1a00003 	mov	r0, r3
  58ff78:	e5933000 	ldr	r3, [r3]
  58ff7c:	e5933098 	ldr	r3, [r3, #152]
  58ff80:	ed8d8a10 	fsts	s16, [sp, #64]
  58ff84:	ed8d8a11 	fsts	s16, [sp, #68]
  58ff88:	ed8d8a12 	fsts	s16, [sp, #72]
  58ff8c:	e12fff33 	blx	r3
  58ff90:	e5943064 	ldr	r3, [r4, #100]
  58ff94:	eddf7a0b 	flds	s15, [pc, #44]
  58ff98:	e28d1020 	add	r1, sp, #32	; 0x20
  58ff9c:	e5933024 	ldr	r3, [r3, #36]
  58ffa0:	e1a00003 	mov	r0, r3
  58ffa4:	e5933000 	ldr	r3, [r3]
  58ffa8:	e59330a0 	ldr	r3, [r3, #160]
  58ffac:	edcd7a0a 	fsts	s15, [sp, #40]
  58ffb0:	ed8d8a0b 	fsts	s16, [sp, #44]
  58ffb4:	edcd7a08 	fsts	s15, [sp, #32]
  58ffb8:	edcd7a09 	fsts	s15, [sp, #36]
  58ffbc:	e12fff33 	blx	r3
  58ffc0:	eafff5e5 	b	58d75c <_ZN12CharacterTab10onSetValueERKSs+0xcc>
  58ffc4:	3dcccccd 	.word	0x3dcccccd
  58ffc8:	00000000 	.word	0x00000000
  58ffcc:	00003748 	.word	0x00003748
  58ffd0:	007bee4c 	.word	0x007bee4c
