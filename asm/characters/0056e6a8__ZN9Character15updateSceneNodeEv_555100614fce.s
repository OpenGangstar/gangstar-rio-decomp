/* _ZN9Character15updateSceneNodeEv
 * Character::updateSceneNode()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22514
 * Address: 0x0056e6a8  Size: 0x370
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 22514
 * Status: analysis listing
 */

0056e6a8 <_ZN9Character15updateSceneNodeEv>:
  56e6a8:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  56e6ac:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  56e6b0:	e5903884 	ldr	r3, [r0, #2180]
  56e6b4:	e24dd084 	sub	sp, sp, #132	; 0x84
  56e6b8:	e1a04000 	mov	r4, r0
  56e6bc:	e3530000 	cmp	r3, #0	; 0x0
  56e6c0:	0a000007 	beq	56e6e4 <_ZN9Character15updateSceneNodeEv+0x3c>
  56e6c4:	e30038b8 	movw	r3, #2232	; 0x8b8
  56e6c8:	e3a01000 	mov	r1, #0	; 0x0
  56e6cc:	e18060d3 	ldrd	r6, [r0, r3]
  56e6d0:	e3a00c01 	mov	r0, #256	; 0x100
  56e6d4:	e0062000 	and	r2, r6, r0
  56e6d8:	e0073001 	and	r3, r7, r1
  56e6dc:	e3520c01 	cmp	r2, #256	; 0x100
  56e6e0:	0a0000b7 	beq	56e9c4 <_ZN9Character15updateSceneNodeEv+0x31c>
  56e6e4:	e5d4361f 	ldrb	r3, [r4, #1567]
  56e6e8:	e3530000 	cmp	r3, #0	; 0x0
  56e6ec:	0a00008b 	beq	56e920 <_ZN9Character15updateSceneNodeEv+0x278>
  56e6f0:	e5946024 	ldr	r6, [r4, #36]
  56e6f4:	e3560000 	cmp	r6, #0	; 0x0
  56e6f8:	0a00009f 	beq	56e97c <_ZN9Character15updateSceneNodeEv+0x2d4>
  56e6fc:	e5962000 	ldr	r2, [r6]
  56e700:	e1a00004 	mov	r0, r4
  56e704:	e5943000 	ldr	r3, [r4]
  56e708:	e59250a0 	ldr	r5, [r2, #160]
  56e70c:	e1a0e00f 	mov	lr, pc
  56e710:	e593f070 	ldr	pc, [r3, #112]
  56e714:	e1a01000 	mov	r1, r0
  56e718:	e1a00006 	mov	r0, r6
  56e71c:	e12fff35 	blx	r5
  56e720:	e5943480 	ldr	r3, [r4, #1152]
  56e724:	eddf7ab3 	flds	s15, [pc, #716]
  56e728:	edcd7a19 	fsts	s15, [sp, #100]
  56e72c:	e3530008 	cmp	r3, #8	; 0x8
  56e730:	edcd7a17 	fsts	s15, [sp, #92]
  56e734:	edcd7a18 	fsts	s15, [sp, #96]
  56e738:	0a000099 	beq	56e9a4 <_ZN9Character15updateSceneNodeEv+0x2fc>
  56e73c:	e5941024 	ldr	r1, [r4, #36]
  56e740:	e3510000 	cmp	r1, #0	; 0x0
  56e744:	0a0000a1 	beq	56e9d0 <_ZN9Character15updateSceneNodeEv+0x328>
  56e748:	e28d0044 	add	r0, sp, #68	; 0x44
  56e74c:	eb04a863 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  56e750:	eddd7a11 	flds	s15, [sp, #68]
  56e754:	edcd7a17 	fsts	s15, [sp, #92]
  56e758:	eddd7a12 	flds	s15, [sp, #72]
  56e75c:	edcd7a18 	fsts	s15, [sp, #96]
  56e760:	eef17a08 	fconsts	s15, #24
  56e764:	e2843e87 	add	r3, r4, #2160	; 0x870
  56e768:	e283300c 	add	r3, r3, #12	; 0xc
  56e76c:	ed937a00 	flds	s14, [r3]
  56e770:	e5943438 	ldr	r3, [r4, #1080]
  56e774:	e3530000 	cmp	r3, #0	; 0x0
  56e778:	ee777a27 	fadds	s15, s14, s15
  56e77c:	edcd7a19 	fsts	s15, [sp, #100]
  56e780:	0a000048 	beq	56e8a8 <_ZN9Character15updateSceneNodeEv+0x200>
  56e784:	eef78a00 	fconsts	s17, #112
  56e788:	e1a00003 	mov	r0, r3
  56e78c:	e28d105c 	add	r1, sp, #92	; 0x5c
  56e790:	e5933000 	ldr	r3, [r3]
  56e794:	e1a0e00f 	mov	lr, pc
  56e798:	e593f0a8 	ldr	pc, [r3, #168]
  56e79c:	ed9f8a95 	flds	s16, [pc, #596]
  56e7a0:	e1a00004 	mov	r0, r4
  56e7a4:	ed8d8a00 	fsts	s16, [sp]
  56e7a8:	ed8d8a01 	fsts	s16, [sp, #4]
  56e7ac:	ed8d8a02 	fsts	s16, [sp, #8]
  56e7b0:	ed8d8a0e 	fsts	s16, [sp, #56]
  56e7b4:	ed8d8a0f 	fsts	s16, [sp, #60]
  56e7b8:	ed8d8a10 	fsts	s16, [sp, #64]
  56e7bc:	e5943000 	ldr	r3, [r4]
  56e7c0:	edcd8a03 	fsts	s17, [sp, #12]
  56e7c4:	e1a0e00f 	mov	lr, pc
  56e7c8:	e593f070 	ldr	pc, [r3, #112]
  56e7cc:	e28d1038 	add	r1, sp, #56	; 0x38
  56e7d0:	ebffc5be 	bl	55fed0 <_ZNK6glitch4core10quaternion7toEulerERNS0_8vector3dIfEE>
  56e7d4:	e594302c 	ldr	r3, [r4, #44]
  56e7d8:	edcd8a0d 	fsts	s17, [sp, #52]
  56e7dc:	ed8d8a0b 	fsts	s16, [sp, #44]
  56e7e0:	ed8d8a0c 	fsts	s16, [sp, #48]
  56e7e4:	e28d102c 	add	r1, sp, #44	; 0x2c
  56e7e8:	e5932094 	ldr	r2, [r3, #148]
  56e7ec:	e1a0000d 	mov	r0, sp
  56e7f0:	eddd8a10 	flds	s17, [sp, #64]
  56e7f4:	e2822028 	add	r2, r2, #40	; 0x28
  56e7f8:	ebf86ad3 	bl	38934c <_ZN6glitch4core10quaternion14rotationFromToERKNS0_8vector3dIfEES5_>
  56e7fc:	eef67a00 	fconsts	s15, #96
  56e800:	ee688aa7 	fmuls	s17, s17, s15
  56e804:	ee180a90 	fmrs	r0, s17
  56e808:	ebf80a8e 	bl	371248 <_ZN3glf11GlobalsBaseD1Ev-0x300>
  56e80c:	ee090a10 	fmsr	s18, r0
  56e810:	ee180a90 	fmrs	r0, s17
  56e814:	ebf8099e 	bl	370e94 <_ZN3glf11GlobalsBaseD1Ev-0x6b4>
  56e818:	ee298a08 	fmuls	s16, s18, s16
  56e81c:	ed9d4a03 	flds	s8, [sp, #12]
  56e820:	eddd5a00 	flds	s11, [sp]
  56e824:	ed9d5a02 	flds	s10, [sp, #8]
  56e828:	eddd4a01 	flds	s9, [sp, #4]
  56e82c:	e5943438 	ldr	r3, [r4, #1080]
  56e830:	e28d1010 	add	r1, sp, #16	; 0x10
  56e834:	ee683a04 	fmuls	s7, s16, s8
  56e838:	ee682a25 	fmuls	s5, s16, s11
  56e83c:	ee070a90 	fmsr	s15, r0
  56e840:	e1a00003 	mov	r0, r3
  56e844:	e5933000 	ldr	r3, [r3]
  56e848:	eeb07a63 	fcpys	s14, s7
  56e84c:	e59330a0 	ldr	r3, [r3, #160]
  56e850:	ee473aa5 	fmacs	s7, s15, s11
  56e854:	eeb06a62 	fcpys	s12, s5
  56e858:	ee676a85 	fmuls	s13, s15, s10
  56e85c:	ee176a84 	fmscs	s12, s15, s8
  56e860:	ee077aa4 	fmacs	s14, s15, s9
  56e864:	ee283a05 	fmuls	s6, s16, s10
  56e868:	eef07a63 	fcpys	s15, s7
  56e86c:	ee683a24 	fmuls	s7, s16, s9
  56e870:	ee496a04 	fmacs	s13, s18, s8
  56e874:	ee366a63 	fsubs	s12, s12, s7
  56e878:	ee337a07 	fadds	s14, s6, s14
  56e87c:	ee497a24 	fmacs	s15, s18, s9
  56e880:	ee096a45 	fnmacs	s12, s18, s10
  56e884:	ee097a65 	fnmacs	s14, s18, s11
  56e888:	ed8d6a07 	fsts	s12, [sp, #28]
  56e88c:	ee766aa2 	fadds	s13, s13, s5
  56e890:	ed8d7a05 	fsts	s14, [sp, #20]
  56e894:	ee777ac3 	fsubs	s15, s15, s6
  56e898:	ee763ae3 	fsubs	s7, s13, s7
  56e89c:	edcd7a04 	fsts	s15, [sp, #16]
  56e8a0:	edcd3a06 	fsts	s7, [sp, #24]
  56e8a4:	e12fff33 	blx	r3
  56e8a8:	e594302c 	ldr	r3, [r4, #44]
  56e8ac:	e5932094 	ldr	r2, [r3, #148]
  56e8b0:	e5d23034 	ldrb	r3, [r2, #52]
  56e8b4:	e3530000 	cmp	r3, #0	; 0x0
  56e8b8:	0a000015 	beq	56e914 <_ZN9Character15updateSceneNodeEv+0x26c>
  56e8bc:	eeb77a00 	fconsts	s14, #112
  56e8c0:	e2822028 	add	r2, r2, #40	; 0x28
  56e8c4:	e1a0000d 	mov	r0, sp
  56e8c8:	e28d1020 	add	r1, sp, #32	; 0x20
  56e8cc:	eddf7a49 	flds	s15, [pc, #292]
  56e8d0:	edcd7a09 	fsts	s15, [sp, #36]
  56e8d4:	edcd7a00 	fsts	s15, [sp]
  56e8d8:	edcd7a01 	fsts	s15, [sp, #4]
  56e8dc:	edcd7a02 	fsts	s15, [sp, #8]
  56e8e0:	edcd7a08 	fsts	s15, [sp, #32]
  56e8e4:	e1a0500d 	mov	r5, sp
  56e8e8:	ed8d7a0a 	fsts	s14, [sp, #40]
  56e8ec:	ed8d7a03 	fsts	s14, [sp, #12]
  56e8f0:	ebf86a95 	bl	38934c <_ZN6glitch4core10quaternion14rotationFromToERKNS0_8vector3dIfEES5_>
  56e8f4:	e5943438 	ldr	r3, [r4, #1080]
  56e8f8:	e3530000 	cmp	r3, #0	; 0x0
  56e8fc:	0a000004 	beq	56e914 <_ZN9Character15updateSceneNodeEv+0x26c>
  56e900:	e1a00003 	mov	r0, r3
  56e904:	e1a0100d 	mov	r1, sp
  56e908:	e5933000 	ldr	r3, [r3]
  56e90c:	e1a0e00f 	mov	lr, pc
  56e910:	e593f0a0 	ldr	pc, [r3, #160]
  56e914:	e28dd084 	add	sp, sp, #132	; 0x84
  56e918:	ecbd8b04 	vldmia	sp!, {d8-d9}
  56e91c:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  56e920:	e5943880 	ldr	r3, [r4, #2176]
  56e924:	e3530000 	cmp	r3, #0	; 0x0
  56e928:	0affff70 	beq	56e6f0 <_ZN9Character15updateSceneNodeEv+0x48>
  56e92c:	edd36a04 	flds	s13, [r3, #16]
  56e930:	ed937a03 	flds	s14, [r3, #12]
  56e934:	eddf7a30 	flds	s15, [pc, #192]
  56e938:	ee268aa7 	fmuls	s16, s13, s15
  56e93c:	e28d0074 	add	r0, sp, #116	; 0x74
  56e940:	e1a01004 	mov	r1, r4
  56e944:	e5943000 	ldr	r3, [r4]
  56e948:	ee678a27 	fmuls	s17, s14, s15
  56e94c:	e1a0e00f 	mov	lr, pc
  56e950:	e593f06c 	ldr	pc, [r3, #108]
  56e954:	e1a00004 	mov	r0, r4
  56e958:	e28d1068 	add	r1, sp, #104	; 0x68
  56e95c:	eddd7a1f 	flds	s15, [sp, #124]
  56e960:	ed8d8a1b 	fsts	s16, [sp, #108]
  56e964:	edcd7a1c 	fsts	s15, [sp, #112]
  56e968:	edcd8a1a 	fsts	s17, [sp, #104]
  56e96c:	ebf97b45 	bl	3cd688 <_ZN11LevelObject11SetPositionERKN6glitch4core8vector3dIfEE>
  56e970:	e5946024 	ldr	r6, [r4, #36]
  56e974:	e3560000 	cmp	r6, #0	; 0x0
  56e978:	1affff5f 	bne	56e6fc <_ZN9Character15updateSceneNodeEv+0x54>
  56e97c:	e59f007c 	ldr	r0, [pc, #124]	; 56ea00 <_ZN9Character15updateSceneNodeEv+0x358>
  56e980:	e3a010a6 	mov	r1, #166	; 0xa6
  56e984:	e59f2078 	ldr	r2, [pc, #120]	; 56ea04 <_ZN9Character15updateSceneNodeEv+0x35c>
  56e988:	e59f3078 	ldr	r3, [pc, #120]	; 56ea08 <_ZN9Character15updateSceneNodeEv+0x360>
  56e98c:	e08f0000 	add	r0, pc, r0
  56e990:	e08f2002 	add	r2, pc, r2
  56e994:	e08f3003 	add	r3, pc, r3
  56e998:	ebf80a78 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  56e99c:	e5946024 	ldr	r6, [r4, #36]
  56e9a0:	eaffff55 	b	56e6fc <_ZN9Character15updateSceneNodeEv+0x54>
  56e9a4:	e28d0050 	add	r0, sp, #80	; 0x50
  56e9a8:	e5941430 	ldr	r1, [r4, #1072]
  56e9ac:	eb04a7cb 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  56e9b0:	eddd7a14 	flds	s15, [sp, #80]
  56e9b4:	edcd7a17 	fsts	s15, [sp, #92]
  56e9b8:	eddd7a15 	flds	s15, [sp, #84]
  56e9bc:	edcd7a18 	fsts	s15, [sp, #96]
  56e9c0:	eaffff66 	b	56e760 <_ZN9Character15updateSceneNodeEv+0xb8>
  56e9c4:	e3530000 	cmp	r3, #0	; 0x0
  56e9c8:	1affff45 	bne	56e6e4 <_ZN9Character15updateSceneNodeEv+0x3c>
  56e9cc:	eaffff47 	b	56e6f0 <_ZN9Character15updateSceneNodeEv+0x48>
  56e9d0:	e59f0034 	ldr	r0, [pc, #52]	; 56ea0c <_ZN9Character15updateSceneNodeEv+0x364>
  56e9d4:	e3a010a6 	mov	r1, #166	; 0xa6
  56e9d8:	e59f2030 	ldr	r2, [pc, #48]	; 56ea10 <_ZN9Character15updateSceneNodeEv+0x368>
  56e9dc:	e59f3030 	ldr	r3, [pc, #48]	; 56ea14 <_ZN9Character15updateSceneNodeEv+0x36c>
  56e9e0:	e08f0000 	add	r0, pc, r0
  56e9e4:	e08f2002 	add	r2, pc, r2
  56e9e8:	e08f3003 	add	r3, pc, r3
  56e9ec:	ebf80a63 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  56e9f0:	e5941024 	ldr	r1, [r4, #36]
  56e9f4:	eaffff53 	b	56e748 <_ZN9Character15updateSceneNodeEv+0xa0>
  56e9f8:	00000000 	.word	0x00000000
  56e9fc:	42c80000 	.word	0x42c80000
  56ea00:	007bb408 	.word	0x007bb408
  56ea04:	007e0ff0 	.word	0x007e0ff0
  56ea08:	007bb43c 	.word	0x007bb43c
  56ea0c:	007bb3b4 	.word	0x007bb3b4
  56ea10:	007e0f9c 	.word	0x007e0f9c
  56ea14:	007bb3e8 	.word	0x007bb3e8
