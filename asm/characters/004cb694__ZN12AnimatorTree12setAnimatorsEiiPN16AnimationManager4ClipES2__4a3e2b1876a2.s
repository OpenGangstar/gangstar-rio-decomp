/* _ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_
 * AnimatorTree::setAnimators(int, int, AnimationManager::Clip*, AnimationManager::Clip*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5266
 * Address: 0x004cb694  Size: 0xa98
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimatorTree; source candidate from embedded path
 * Source file candidate: AnimatorTree.cpp
 * Section: .text
 * Alias symbol indices: 5266
 * Status: analysis listing
 */

004cb694 <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_>:
  4cb694:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  4cb698:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  4cb69c:	e1a07001 	mov	r7, r1
  4cb6a0:	e5d31001 	ldrb	r1, [r3, #1]
  4cb6a4:	e24dd014 	sub	sp, sp, #20	; 0x14
  4cb6a8:	e1a05003 	mov	r5, r3
  4cb6ac:	e1a08002 	mov	r8, r2
  4cb6b0:	e3510000 	cmp	r1, #0	; 0x0
  4cb6b4:	e1a04000 	mov	r4, r0
  4cb6b8:	e59d6040 	ldr	r6, [sp, #64]
  4cb6bc:	0a000173 	beq	4cbc90 <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x5fc>
  4cb6c0:	e3560000 	cmp	r6, #0	; 0x0
  4cb6c4:	0a000005 	beq	4cb6e0 <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x4c>
  4cb6c8:	e5963008 	ldr	r3, [r6, #8]
  4cb6cc:	e3530000 	cmp	r3, #0	; 0x0
  4cb6d0:	ba000002 	blt	4cb6e0 <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x4c>
  4cb6d4:	e5d6a001 	ldrb	sl, [r6, #1]
  4cb6d8:	e35a0000 	cmp	sl, #0	; 0x0
  4cb6dc:	0a0001a8 	beq	4cbd84 <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x6f0>
  4cb6e0:	e595000c 	ldr	r0, [r5, #12]
  4cb6e4:	eb04696b 	bl	5e5c98 <_ZN16AnimationManager15isFullAnimationEi>
  4cb6e8:	e3500000 	cmp	r0, #0	; 0x0
  4cb6ec:	1a000028 	bne	4cb794 <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x100>
  4cb6f0:	e3a01004 	mov	r1, #4	; 0x4
  4cb6f4:	e1a00004 	mov	r0, r4
  4cb6f8:	ebfffe2d 	bl	4cafb4 <_ZNK12AnimatorTree10getBlenderEi>
  4cb6fc:	e3a01004 	mov	r1, #4	; 0x4
  4cb700:	e5903028 	ldr	r3, [r0, #40]
  4cb704:	edd37a00 	flds	s15, [r3]
  4cb708:	eef57a40 	fcmpzs	s15
  4cb70c:	eef77a00 	fconsts	s15, #112
  4cb710:	eef1fa10 	fmstat
  4cb714:	edc37a00 	fsts	s15, [r3]
  4cb718:	05903040 	ldreq	r3, [r0, #64]
  4cb71c:	02833001 	addeq	r3, r3, #1	; 0x1
  4cb720:	05803040 	streq	r3, [r0, #64]
  4cb724:	e1a00004 	mov	r0, r4
  4cb728:	ebfffe21 	bl	4cafb4 <_ZNK12AnimatorTree10getBlenderEi>
  4cb72c:	e5903028 	ldr	r3, [r0, #40]
  4cb730:	edd37a01 	flds	s15, [r3, #4]
  4cb734:	eef57a40 	fcmpzs	s15
  4cb738:	eddf7a27 	flds	s15, [pc, #156]
  4cb73c:	edc37a01 	fsts	s15, [r3, #4]
  4cb740:	eef1fa10 	fmstat
  4cb744:	15903040 	ldrne	r3, [r0, #64]
  4cb748:	12433001 	subne	r3, r3, #1	; 0x1
  4cb74c:	15803040 	strne	r3, [r0, #64]
  4cb750:	e5953020 	ldr	r3, [r5, #32]
  4cb754:	e3530000 	cmp	r3, #0	; 0x0
  4cb758:	da000005 	ble	4cb774 <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0xe0>
  4cb75c:	e1a00004 	mov	r0, r4
  4cb760:	ebfffe29 	bl	4cb00c <_ZNK12AnimatorTree11getSnapShotEv>
  4cb764:	eb0ccf65 	bl	7ff500 <_ZN6glitch7collada26CSceneNodeAnimatorSnapShot12captureFrameEv>
  4cb768:	e5953020 	ldr	r3, [r5, #32]
  4cb76c:	e584300c 	str	r3, [r4, #12]
  4cb770:	e5843008 	str	r3, [r4, #8]
  4cb774:	e59f3064 	ldr	r3, [pc, #100]	; 4cb7e0 <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x14c>
  4cb778:	e79f3003 	ldr	r3, [pc, r3]
  4cb77c:	e5d33000 	ldrb	r3, [r3]
  4cb780:	e3530000 	cmp	r3, #0	; 0x0
  4cb784:	1a00004f 	bne	4cb8c8 <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x234>
  4cb788:	e28dd014 	add	sp, sp, #20	; 0x14
  4cb78c:	ecbd8b04 	vldmia	sp!, {d8-d9}
  4cb790:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  4cb794:	e3560000 	cmp	r6, #0	; 0x0
  4cb798:	0a000002 	beq	4cb7a8 <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x114>
  4cb79c:	e5d63001 	ldrb	r3, [r6, #1]
  4cb7a0:	e3530000 	cmp	r3, #0	; 0x0
  4cb7a4:	1a0001c6 	bne	4cbec4 <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x830>
  4cb7a8:	e1a00004 	mov	r0, r4
  4cb7ac:	ebfffdfd 	bl	4cafa8 <_ZNK12AnimatorTree15getTrackBlenderEv>
  4cb7b0:	e3a01000 	mov	r1, #0	; 0x0
  4cb7b4:	e3a02000 	mov	r2, #0	; 0x0
  4cb7b8:	e2800028 	add	r0, r0, #40	; 0x28
  4cb7bc:	ebff5fb7 	bl	4a36a0 <_ZN6glitch7collada29CSceneNodeAnimatorBlenderBase9setWeightEif>
  4cb7c0:	e1a00004 	mov	r0, r4
  4cb7c4:	ebfffdf7 	bl	4cafa8 <_ZNK12AnimatorTree15getTrackBlenderEv>
  4cb7c8:	e3a01001 	mov	r1, #1	; 0x1
  4cb7cc:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  4cb7d0:	e2800028 	add	r0, r0, #40	; 0x28
  4cb7d4:	ebff5fb1 	bl	4a36a0 <_ZN6glitch7collada29CSceneNodeAnimatorBlenderBase9setWeightEif>
  4cb7d8:	eaffffc4 	b	4cb6f0 <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x5c>
  4cb7dc:	00000000 	.word	0x00000000
  4cb7e0:	009be26c 	.word	0x009be26c
  4cb7e4:	0086fa80 	.word	0x0086fa80
  4cb7e8:	0086fa8c 	.word	0x0086fa8c
  4cb7ec:	0086fa78 	.word	0x0086fa78
  4cb7f0:	0086fa64 	.word	0x0086fa64
  4cb7f4:	0086f99c 	.word	0x0086f99c
  4cb7f8:	0086f8dc 	.word	0x0086f8dc
  4cb7fc:	0086f8d0 	.word	0x0086f8d0
  4cb800:	0086f8b8 	.word	0x0086f8b8
  4cb804:	0086f868 	.word	0x0086f868
  4cb808:	0086f81c 	.word	0x0086f81c
  4cb80c:	0086f7d0 	.word	0x0086f7d0
  4cb810:	0086f7c4 	.word	0x0086f7c4
  4cb814:	0085deb0 	.word	0x0085deb0
  4cb818:	00878f00 	.word	0x00878f00
  4cb81c:	0085dee4 	.word	0x0085dee4
  4cb820:	0085de88 	.word	0x0085de88
  4cb824:	00878ed8 	.word	0x00878ed8
  4cb828:	0085debc 	.word	0x0085debc
  4cb82c:	0085de60 	.word	0x0085de60
  4cb830:	00878eb0 	.word	0x00878eb0
  4cb834:	0085de94 	.word	0x0085de94
  4cb838:	0085de38 	.word	0x0085de38
  4cb83c:	00878e88 	.word	0x00878e88
  4cb840:	0085de6c 	.word	0x0085de6c
  4cb844:	0085de10 	.word	0x0085de10
  4cb848:	00878e60 	.word	0x00878e60
  4cb84c:	0085de44 	.word	0x0085de44
  4cb850:	0085dde8 	.word	0x0085dde8
  4cb854:	00878e38 	.word	0x00878e38
  4cb858:	0085de1c 	.word	0x0085de1c
  4cb85c:	0085ddc0 	.word	0x0085ddc0
  4cb860:	00878e10 	.word	0x00878e10
  4cb864:	0085ddf4 	.word	0x0085ddf4
  4cb868:	0085dd98 	.word	0x0085dd98
  4cb86c:	00878de8 	.word	0x00878de8
  4cb870:	0085ddcc 	.word	0x0085ddcc
  4cb874:	0085dd70 	.word	0x0085dd70
  4cb878:	00878dc0 	.word	0x00878dc0
  4cb87c:	0085dda4 	.word	0x0085dda4
  4cb880:	0085dd48 	.word	0x0085dd48
  4cb884:	00878d98 	.word	0x00878d98
  4cb888:	0085dd7c 	.word	0x0085dd7c
  4cb88c:	0085dd20 	.word	0x0085dd20
  4cb890:	00878d70 	.word	0x00878d70
  4cb894:	0085dd54 	.word	0x0085dd54
  4cb898:	0085dcf8 	.word	0x0085dcf8
  4cb89c:	00878d48 	.word	0x00878d48
  4cb8a0:	0085dd2c 	.word	0x0085dd2c
  4cb8a4:	0085dcd0 	.word	0x0085dcd0
  4cb8a8:	00878d20 	.word	0x00878d20
  4cb8ac:	0085dd04 	.word	0x0085dd04
  4cb8b0:	0085dca8 	.word	0x0085dca8
  4cb8b4:	00878cf8 	.word	0x00878cf8
  4cb8b8:	0085dcdc 	.word	0x0085dcdc
  4cb8bc:	0085dc80 	.word	0x0085dc80
  4cb8c0:	00878cd0 	.word	0x00878cd0
  4cb8c4:	0085dcb4 	.word	0x0085dcb4
  4cb8c8:	e51f00ec 	ldr	r0, [pc, #-236]	; 4cb7e4 <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x150>
  4cb8cc:	e08f0000 	add	r0, pc, r0
  4cb8d0:	eb10e58c 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  4cb8d4:	e51f00f4 	ldr	r0, [pc, #-244]	; 4cb7e8 <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x154>
  4cb8d8:	e08f0000 	add	r0, pc, r0
  4cb8dc:	eb10e589 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  4cb8e0:	e3a01004 	mov	r1, #4	; 0x4
  4cb8e4:	e1a00004 	mov	r0, r4
  4cb8e8:	ebfffdb1 	bl	4cafb4 <_ZNK12AnimatorTree10getBlenderEi>
  4cb8ec:	e5903028 	ldr	r3, [r0, #40]
  4cb8f0:	edd37a00 	flds	s15, [r3]
  4cb8f4:	eeb76ae7 	fcvtds	d6, s15
  4cb8f8:	e51f0114 	ldr	r0, [pc, #-276]	; 4cb7ec <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x158>
  4cb8fc:	e08f0000 	add	r0, pc, r0
  4cb900:	ec532b16 	vmov	r2, r3, d6
  4cb904:	eb10e57f 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  4cb908:	e1a00004 	mov	r0, r4
  4cb90c:	ebfffda5 	bl	4cafa8 <_ZNK12AnimatorTree15getTrackBlenderEv>
  4cb910:	e5903028 	ldr	r3, [r0, #40]
  4cb914:	edd37a00 	flds	s15, [r3]
  4cb918:	eeb76ae7 	fcvtds	d6, s15
  4cb91c:	e51f0134 	ldr	r0, [pc, #-308]	; 4cb7f0 <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x15c>
  4cb920:	e08f0000 	add	r0, pc, r0
  4cb924:	ec532b16 	vmov	r2, r3, d6
  4cb928:	eb10e576 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  4cb92c:	e3a01003 	mov	r1, #3	; 0x3
  4cb930:	e1a00004 	mov	r0, r4
  4cb934:	ebfffd9e 	bl	4cafb4 <_ZNK12AnimatorTree10getBlenderEi>
  4cb938:	e3a01000 	mov	r1, #0	; 0x0
  4cb93c:	e5903028 	ldr	r3, [r0, #40]
  4cb940:	e1a00004 	mov	r0, r4
  4cb944:	ed939a00 	flds	s18, [r3]
  4cb948:	ebfffd7d 	bl	4caf44 <_ZNK12AnimatorTree11getAnimatorEi>
  4cb94c:	eeb79ac9 	fcvtds	d9, s18
  4cb950:	e5903000 	ldr	r3, [r0]
  4cb954:	e1a0e00f 	mov	lr, pc
  4cb958:	e593f044 	ldr	pc, [r3, #68]
  4cb95c:	e5903000 	ldr	r3, [r0]
  4cb960:	e1a05000 	mov	r5, r0
  4cb964:	e3530000 	cmp	r3, #0	; 0x0
  4cb968:	0a000163 	beq	4cbefc <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x868>
  4cb96c:	e1a00003 	mov	r0, r3
  4cb970:	e5933000 	ldr	r3, [r3]
  4cb974:	e1a0e00f 	mov	lr, pc
  4cb978:	e593f03c 	ldr	pc, [r3, #60]
  4cb97c:	e3a01000 	mov	r1, #0	; 0x0
  4cb980:	e1a06000 	mov	r6, r0
  4cb984:	e1a00004 	mov	r0, r4
  4cb988:	ebfffd6d 	bl	4caf44 <_ZNK12AnimatorTree11getAnimatorEi>
  4cb98c:	e5903000 	ldr	r3, [r0]
  4cb990:	e1a0e00f 	mov	lr, pc
  4cb994:	e593f044 	ldr	pc, [r3, #68]
  4cb998:	e5903000 	ldr	r3, [r0]
  4cb99c:	e1a05000 	mov	r5, r0
  4cb9a0:	e3530000 	cmp	r3, #0	; 0x0
  4cb9a4:	0a00015e 	beq	4cbf24 <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x890>
  4cb9a8:	e3a01000 	mov	r1, #0	; 0x0
  4cb9ac:	e1a00004 	mov	r0, r4
  4cb9b0:	ed938a01 	flds	s16, [r3, #4]
  4cb9b4:	ebfffd62 	bl	4caf44 <_ZNK12AnimatorTree11getAnimatorEi>
  4cb9b8:	e5903000 	ldr	r3, [r0]
  4cb9bc:	e1a0e00f 	mov	lr, pc
  4cb9c0:	e593f044 	ldr	pc, [r3, #68]
  4cb9c4:	e5903000 	ldr	r3, [r0]
  4cb9c8:	e1a05000 	mov	r5, r0
  4cb9cc:	e3530000 	cmp	r3, #0	; 0x0
  4cb9d0:	0a00015d 	beq	4cbf4c <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x8b8>
  4cb9d4:	e1a00003 	mov	r0, r3
  4cb9d8:	e5933000 	ldr	r3, [r3]
  4cb9dc:	e1a0e00f 	mov	lr, pc
  4cb9e0:	e593f030 	ldr	pc, [r3, #48]
  4cb9e4:	ec532b19 	vmov	r2, r3, d9
  4cb9e8:	e58d6000 	str	r6, [sp]
  4cb9ec:	ee060a90 	fmsr	s13, r0
  4cb9f0:	ee388a66 	fsubs	s16, s16, s13
  4cb9f4:	e51f0208 	ldr	r0, [pc, #-520]	; 4cb7f4 <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x160>
  4cb9f8:	e08f0000 	add	r0, pc, r0
  4cb9fc:	eeb78ac8 	fcvtds	d8, s16
  4cba00:	ed8d8b02 	vstr	d8, [sp, #8]
  4cba04:	eb10e53f 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  4cba08:	e3a01003 	mov	r1, #3	; 0x3
  4cba0c:	e1a00004 	mov	r0, r4
  4cba10:	ebfffd67 	bl	4cafb4 <_ZNK12AnimatorTree10getBlenderEi>
  4cba14:	e3a01004 	mov	r1, #4	; 0x4
  4cba18:	e5903028 	ldr	r3, [r0, #40]
  4cba1c:	e1a00004 	mov	r0, r4
  4cba20:	ed939a01 	flds	s18, [r3, #4]
  4cba24:	ebfffd46 	bl	4caf44 <_ZNK12AnimatorTree11getAnimatorEi>
  4cba28:	eeb79ac9 	fcvtds	d9, s18
  4cba2c:	e5903000 	ldr	r3, [r0]
  4cba30:	e1a0e00f 	mov	lr, pc
  4cba34:	e593f044 	ldr	pc, [r3, #68]
  4cba38:	e5903000 	ldr	r3, [r0]
  4cba3c:	e1a05000 	mov	r5, r0
  4cba40:	e3530000 	cmp	r3, #0	; 0x0
  4cba44:	0a00014a 	beq	4cbf74 <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x8e0>
  4cba48:	e1a00003 	mov	r0, r3
  4cba4c:	e5933000 	ldr	r3, [r3]
  4cba50:	e1a0e00f 	mov	lr, pc
  4cba54:	e593f03c 	ldr	pc, [r3, #60]
  4cba58:	e3a01004 	mov	r1, #4	; 0x4
  4cba5c:	e1a06000 	mov	r6, r0
  4cba60:	e1a00004 	mov	r0, r4
  4cba64:	ebfffd36 	bl	4caf44 <_ZNK12AnimatorTree11getAnimatorEi>
  4cba68:	e5903000 	ldr	r3, [r0]
  4cba6c:	e1a0e00f 	mov	lr, pc
  4cba70:	e593f044 	ldr	pc, [r3, #68]
  4cba74:	e5903000 	ldr	r3, [r0]
  4cba78:	e1a05000 	mov	r5, r0
  4cba7c:	e3530000 	cmp	r3, #0	; 0x0
  4cba80:	0a000145 	beq	4cbf9c <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x908>
  4cba84:	e3a01004 	mov	r1, #4	; 0x4
  4cba88:	e1a00004 	mov	r0, r4
  4cba8c:	ed938a01 	flds	s16, [r3, #4]
  4cba90:	ebfffd2b 	bl	4caf44 <_ZNK12AnimatorTree11getAnimatorEi>
  4cba94:	e5903000 	ldr	r3, [r0]
  4cba98:	e1a0e00f 	mov	lr, pc
  4cba9c:	e593f044 	ldr	pc, [r3, #68]
  4cbaa0:	e5903000 	ldr	r3, [r0]
  4cbaa4:	e1a05000 	mov	r5, r0
  4cbaa8:	e3530000 	cmp	r3, #0	; 0x0
  4cbaac:	0a000144 	beq	4cbfc4 <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x930>
  4cbab0:	e1a00003 	mov	r0, r3
  4cbab4:	e5933000 	ldr	r3, [r3]
  4cbab8:	e1a0e00f 	mov	lr, pc
  4cbabc:	e593f030 	ldr	pc, [r3, #48]
  4cbac0:	ec532b19 	vmov	r2, r3, d9
  4cbac4:	e58d6000 	str	r6, [sp]
  4cbac8:	ee070a90 	fmsr	s15, r0
  4cbacc:	ee388a67 	fsubs	s16, s16, s15
  4cbad0:	e51f02e0 	ldr	r0, [pc, #-736]	; 4cb7f8 <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x164>
  4cbad4:	e08f0000 	add	r0, pc, r0
  4cbad8:	eeb78ac8 	fcvtds	d8, s16
  4cbadc:	ed8d8b02 	vstr	d8, [sp, #8]
  4cbae0:	eb10e508 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  4cbae4:	e1a00004 	mov	r0, r4
  4cbae8:	ebfffd2e 	bl	4cafa8 <_ZNK12AnimatorTree15getTrackBlenderEv>
  4cbaec:	e5903028 	ldr	r3, [r0, #40]
  4cbaf0:	edd37a01 	flds	s15, [r3, #4]
  4cbaf4:	eeb76ae7 	fcvtds	d6, s15
  4cbaf8:	e51f0304 	ldr	r0, [pc, #-772]	; 4cb7fc <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x168>
  4cbafc:	e08f0000 	add	r0, pc, r0
  4cbb00:	ec532b16 	vmov	r2, r3, d6
  4cbb04:	eb10e4ff 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  4cbb08:	e3a01001 	mov	r1, #1	; 0x1
  4cbb0c:	e1a00004 	mov	r0, r4
  4cbb10:	ebfffd27 	bl	4cafb4 <_ZNK12AnimatorTree10getBlenderEi>
  4cbb14:	e5903028 	ldr	r3, [r0, #40]
  4cbb18:	edd37a00 	flds	s15, [r3]
  4cbb1c:	eeb76ae7 	fcvtds	d6, s15
  4cbb20:	e51f0328 	ldr	r0, [pc, #-808]	; 4cb800 <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x16c>
  4cbb24:	e08f0000 	add	r0, pc, r0
  4cbb28:	ec532b16 	vmov	r2, r3, d6
  4cbb2c:	eb10e4f5 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  4cbb30:	e3a01002 	mov	r1, #2	; 0x2
  4cbb34:	e1a00004 	mov	r0, r4
  4cbb38:	ebfffd1d 	bl	4cafb4 <_ZNK12AnimatorTree10getBlenderEi>
  4cbb3c:	e3a01002 	mov	r1, #2	; 0x2
  4cbb40:	e5903028 	ldr	r3, [r0, #40]
  4cbb44:	e1a00004 	mov	r0, r4
  4cbb48:	ed938a00 	flds	s16, [r3]
  4cbb4c:	ebfffcfc 	bl	4caf44 <_ZNK12AnimatorTree11getAnimatorEi>
  4cbb50:	eeb78ac8 	fcvtds	d8, s16
  4cbb54:	e5903000 	ldr	r3, [r0]
  4cbb58:	e1a0e00f 	mov	lr, pc
  4cbb5c:	e593f044 	ldr	pc, [r3, #68]
  4cbb60:	e5903000 	ldr	r3, [r0]
  4cbb64:	e1a05000 	mov	r5, r0
  4cbb68:	e3530000 	cmp	r3, #0	; 0x0
  4cbb6c:	0a00011e 	beq	4cbfec <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x958>
  4cbb70:	e1a00003 	mov	r0, r3
  4cbb74:	e5933000 	ldr	r3, [r3]
  4cbb78:	e1a0e00f 	mov	lr, pc
  4cbb7c:	e593f03c 	ldr	pc, [r3, #60]
  4cbb80:	ec532b18 	vmov	r2, r3, d8
  4cbb84:	e58d0000 	str	r0, [sp]
  4cbb88:	e51f038c 	ldr	r0, [pc, #-908]	; 4cb804 <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x170>
  4cbb8c:	e08f0000 	add	r0, pc, r0
  4cbb90:	eb10e4dc 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  4cbb94:	e3a01002 	mov	r1, #2	; 0x2
  4cbb98:	e1a00004 	mov	r0, r4
  4cbb9c:	ebfffd04 	bl	4cafb4 <_ZNK12AnimatorTree10getBlenderEi>
  4cbba0:	e3a01003 	mov	r1, #3	; 0x3
  4cbba4:	e5903028 	ldr	r3, [r0, #40]
  4cbba8:	e1a00004 	mov	r0, r4
  4cbbac:	ed938a01 	flds	s16, [r3, #4]
  4cbbb0:	ebfffce3 	bl	4caf44 <_ZNK12AnimatorTree11getAnimatorEi>
  4cbbb4:	eeb78ac8 	fcvtds	d8, s16
  4cbbb8:	e5903000 	ldr	r3, [r0]
  4cbbbc:	e1a0e00f 	mov	lr, pc
  4cbbc0:	e593f044 	ldr	pc, [r3, #68]
  4cbbc4:	e5903000 	ldr	r3, [r0]
  4cbbc8:	e1a05000 	mov	r5, r0
  4cbbcc:	e3530000 	cmp	r3, #0	; 0x0
  4cbbd0:	0a00010f 	beq	4cc014 <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x980>
  4cbbd4:	e1a00003 	mov	r0, r3
  4cbbd8:	e5933000 	ldr	r3, [r3]
  4cbbdc:	e1a0e00f 	mov	lr, pc
  4cbbe0:	e593f03c 	ldr	pc, [r3, #60]
  4cbbe4:	ec532b18 	vmov	r2, r3, d8
  4cbbe8:	e58d0000 	str	r0, [sp]
  4cbbec:	e51f03ec 	ldr	r0, [pc, #-1004]	; 4cb808 <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x174>
  4cbbf0:	e08f0000 	add	r0, pc, r0
  4cbbf4:	eb10e4c3 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  4cbbf8:	e3a01001 	mov	r1, #1	; 0x1
  4cbbfc:	e1a00004 	mov	r0, r4
  4cbc00:	ebfffceb 	bl	4cafb4 <_ZNK12AnimatorTree10getBlenderEi>
  4cbc04:	e3a01001 	mov	r1, #1	; 0x1
  4cbc08:	e5903028 	ldr	r3, [r0, #40]
  4cbc0c:	e1a00004 	mov	r0, r4
  4cbc10:	ed938a01 	flds	s16, [r3, #4]
  4cbc14:	ebfffcca 	bl	4caf44 <_ZNK12AnimatorTree11getAnimatorEi>
  4cbc18:	eeb78ac8 	fcvtds	d8, s16
  4cbc1c:	e5903000 	ldr	r3, [r0]
  4cbc20:	e1a0e00f 	mov	lr, pc
  4cbc24:	e593f044 	ldr	pc, [r3, #68]
  4cbc28:	e5903000 	ldr	r3, [r0]
  4cbc2c:	e1a05000 	mov	r5, r0
  4cbc30:	e3530000 	cmp	r3, #0	; 0x0
  4cbc34:	0a0000a6 	beq	4cbed4 <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x840>
  4cbc38:	e1a00003 	mov	r0, r3
  4cbc3c:	e5933000 	ldr	r3, [r3]
  4cbc40:	e1a0e00f 	mov	lr, pc
  4cbc44:	e593f03c 	ldr	pc, [r3, #60]
  4cbc48:	ec532b18 	vmov	r2, r3, d8
  4cbc4c:	e58d0000 	str	r0, [sp]
  4cbc50:	e51f044c 	ldr	r0, [pc, #-1100]	; 4cb80c <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x178>
  4cbc54:	e08f0000 	add	r0, pc, r0
  4cbc58:	eb10e4aa 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  4cbc5c:	e1a00004 	mov	r0, r4
  4cbc60:	e3a01004 	mov	r1, #4	; 0x4
  4cbc64:	ebfffcd2 	bl	4cafb4 <_ZNK12AnimatorTree10getBlenderEi>
  4cbc68:	e5903028 	ldr	r3, [r0, #40]
  4cbc6c:	edd37a01 	flds	s15, [r3, #4]
  4cbc70:	eeb76ae7 	fcvtds	d6, s15
  4cbc74:	e51f046c 	ldr	r0, [pc, #-1132]	; 4cb810 <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x17c>
  4cbc78:	e08f0000 	add	r0, pc, r0
  4cbc7c:	ec532b16 	vmov	r2, r3, d6
  4cbc80:	e28dd014 	add	sp, sp, #20	; 0x14
  4cbc84:	ecbd8b04 	vldmia	sp!, {d8-d9}
  4cbc88:	e8bd45f0 	pop	{r4, r5, r6, r7, r8, sl, lr}
  4cbc8c:	ea10e49d 	b	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  4cbc90:	ebfffcab 	bl	4caf44 <_ZNK12AnimatorTree11getAnimatorEi>
  4cbc94:	e5903000 	ldr	r3, [r0]
  4cbc98:	e1a0e00f 	mov	lr, pc
  4cbc9c:	e593f044 	ldr	pc, [r3, #68]
  4cbca0:	e5903000 	ldr	r3, [r0]
  4cbca4:	e1a0a000 	mov	sl, r0
  4cbca8:	e3530000 	cmp	r3, #0	; 0x0
  4cbcac:	0a0000f6 	beq	4cc08c <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x9f8>
  4cbcb0:	e1a00003 	mov	r0, r3
  4cbcb4:	e5951008 	ldr	r1, [r5, #8]
  4cbcb8:	e5933000 	ldr	r3, [r3]
  4cbcbc:	e1a0e00f 	mov	lr, pc
  4cbcc0:	e593f014 	ldr	pc, [r3, #20]
  4cbcc4:	e3a01000 	mov	r1, #0	; 0x0
  4cbcc8:	e1a00004 	mov	r0, r4
  4cbccc:	ebfffc9c 	bl	4caf44 <_ZNK12AnimatorTree11getAnimatorEi>
  4cbcd0:	e5903000 	ldr	r3, [r0]
  4cbcd4:	e1a0e00f 	mov	lr, pc
  4cbcd8:	e593f044 	ldr	pc, [r3, #68]
  4cbcdc:	e5903000 	ldr	r3, [r0]
  4cbce0:	e1a0a000 	mov	sl, r0
  4cbce4:	e3530000 	cmp	r3, #0	; 0x0
  4cbce8:	0a0000d3 	beq	4cc03c <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x9a8>
  4cbcec:	e1a00003 	mov	r0, r3
  4cbcf0:	e5d51000 	ldrb	r1, [r5]
  4cbcf4:	e5933000 	ldr	r3, [r3]
  4cbcf8:	e1a0e00f 	mov	lr, pc
  4cbcfc:	e593f044 	ldr	pc, [r3, #68]
  4cbd00:	e3a01000 	mov	r1, #0	; 0x0
  4cbd04:	e1a00004 	mov	r0, r4
  4cbd08:	ebfffc8d 	bl	4caf44 <_ZNK12AnimatorTree11getAnimatorEi>
  4cbd0c:	e5903000 	ldr	r3, [r0]
  4cbd10:	e1a0e00f 	mov	lr, pc
  4cbd14:	e593f044 	ldr	pc, [r3, #68]
  4cbd18:	e5903000 	ldr	r3, [r0]
  4cbd1c:	e1a0a000 	mov	sl, r0
  4cbd20:	e3530000 	cmp	r3, #0	; 0x0
  4cbd24:	0a0000ce 	beq	4cc064 <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x9d0>
  4cbd28:	e1a00003 	mov	r0, r3
  4cbd2c:	e5951014 	ldr	r1, [r5, #20]
  4cbd30:	e5933000 	ldr	r3, [r3]
  4cbd34:	e1a0e00f 	mov	lr, pc
  4cbd38:	e593f04c 	ldr	pc, [r3, #76]
  4cbd3c:	e3a01003 	mov	r1, #3	; 0x3
  4cbd40:	e1a00004 	mov	r0, r4
  4cbd44:	ebfffc9a 	bl	4cafb4 <_ZNK12AnimatorTree10getBlenderEi>
  4cbd48:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  4cbd4c:	e3a01000 	mov	r1, #0	; 0x0
  4cbd50:	e2800028 	add	r0, r0, #40	; 0x28
  4cbd54:	ebff5e51 	bl	4a36a0 <_ZN6glitch7collada29CSceneNodeAnimatorBlenderBase9setWeightEif>
  4cbd58:	e3a01003 	mov	r1, #3	; 0x3
  4cbd5c:	e1a00004 	mov	r0, r4
  4cbd60:	ebfffc93 	bl	4cafb4 <_ZNK12AnimatorTree10getBlenderEi>
  4cbd64:	e3a01001 	mov	r1, #1	; 0x1
  4cbd68:	e3a02000 	mov	r2, #0	; 0x0
  4cbd6c:	e2800028 	add	r0, r0, #40	; 0x28
  4cbd70:	ebff5e4a 	bl	4a36a0 <_ZN6glitch7collada29CSceneNodeAnimatorBlenderBase9setWeightEif>
  4cbd74:	e3a03001 	mov	r3, #1	; 0x1
  4cbd78:	e5c53024 	strb	r3, [r5, #36]
  4cbd7c:	e5c53001 	strb	r3, [r5, #1]
  4cbd80:	eafffe4e 	b	4cb6c0 <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x2c>
  4cbd84:	e1a00004 	mov	r0, r4
  4cbd88:	ebfffc86 	bl	4cafa8 <_ZNK12AnimatorTree15getTrackBlenderEv>
  4cbd8c:	e1a0100a 	mov	r1, sl
  4cbd90:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  4cbd94:	e2800028 	add	r0, r0, #40	; 0x28
  4cbd98:	ebff5e40 	bl	4a36a0 <_ZN6glitch7collada29CSceneNodeAnimatorBlenderBase9setWeightEif>
  4cbd9c:	e1a00004 	mov	r0, r4
  4cbda0:	ebfffc80 	bl	4cafa8 <_ZNK12AnimatorTree15getTrackBlenderEv>
  4cbda4:	e3a01001 	mov	r1, #1	; 0x1
  4cbda8:	e3a02000 	mov	r2, #0	; 0x0
  4cbdac:	e2800028 	add	r0, r0, #40	; 0x28
  4cbdb0:	ebff5e3a 	bl	4a36a0 <_ZN6glitch7collada29CSceneNodeAnimatorBlenderBase9setWeightEif>
  4cbdb4:	e1a00004 	mov	r0, r4
  4cbdb8:	ebfffc7a 	bl	4cafa8 <_ZNK12AnimatorTree15getTrackBlenderEv>
  4cbdbc:	e1a01007 	mov	r1, r7
  4cbdc0:	e1a02008 	mov	r2, r8
  4cbdc4:	ebfe88ef 	bl	46e188 <_ZN35CustomSceneNodeAnimatorTrackBlender9setFilterEii>
  4cbdc8:	e3a01001 	mov	r1, #1	; 0x1
  4cbdcc:	e1a00004 	mov	r0, r4
  4cbdd0:	ebfffc5b 	bl	4caf44 <_ZNK12AnimatorTree11getAnimatorEi>
  4cbdd4:	e5903000 	ldr	r3, [r0]
  4cbdd8:	e1a0e00f 	mov	lr, pc
  4cbddc:	e593f044 	ldr	pc, [r3, #68]
  4cbde0:	e5903000 	ldr	r3, [r0]
  4cbde4:	e1a07000 	mov	r7, r0
  4cbde8:	e3530000 	cmp	r3, #0	; 0x0
  4cbdec:	0a0000b0 	beq	4cc0b4 <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0xa20>
  4cbdf0:	e1a00003 	mov	r0, r3
  4cbdf4:	e5961008 	ldr	r1, [r6, #8]
  4cbdf8:	e5933000 	ldr	r3, [r3]
  4cbdfc:	e1a0e00f 	mov	lr, pc
  4cbe00:	e593f014 	ldr	pc, [r3, #20]
  4cbe04:	e3a01001 	mov	r1, #1	; 0x1
  4cbe08:	e1a00004 	mov	r0, r4
  4cbe0c:	ebfffc4c 	bl	4caf44 <_ZNK12AnimatorTree11getAnimatorEi>
  4cbe10:	e5903000 	ldr	r3, [r0]
  4cbe14:	e1a0e00f 	mov	lr, pc
  4cbe18:	e593f044 	ldr	pc, [r3, #68]
  4cbe1c:	e5903000 	ldr	r3, [r0]
  4cbe20:	e1a07000 	mov	r7, r0
  4cbe24:	e3530000 	cmp	r3, #0	; 0x0
  4cbe28:	0a0000b5 	beq	4cc104 <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0xa70>
  4cbe2c:	e1a00003 	mov	r0, r3
  4cbe30:	e5d61000 	ldrb	r1, [r6]
  4cbe34:	e5933000 	ldr	r3, [r3]
  4cbe38:	e1a0e00f 	mov	lr, pc
  4cbe3c:	e593f044 	ldr	pc, [r3, #68]
  4cbe40:	e3a01001 	mov	r1, #1	; 0x1
  4cbe44:	e1a00004 	mov	r0, r4
  4cbe48:	ebfffc3d 	bl	4caf44 <_ZNK12AnimatorTree11getAnimatorEi>
  4cbe4c:	e5903000 	ldr	r3, [r0]
  4cbe50:	e1a0e00f 	mov	lr, pc
  4cbe54:	e593f044 	ldr	pc, [r3, #68]
  4cbe58:	e5903000 	ldr	r3, [r0]
  4cbe5c:	e1a07000 	mov	r7, r0
  4cbe60:	e3530000 	cmp	r3, #0	; 0x0
  4cbe64:	0a00009c 	beq	4cc0dc <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0xa48>
  4cbe68:	e1a00003 	mov	r0, r3
  4cbe6c:	e5961014 	ldr	r1, [r6, #20]
  4cbe70:	e5933000 	ldr	r3, [r3]
  4cbe74:	e1a0e00f 	mov	lr, pc
  4cbe78:	e593f04c 	ldr	pc, [r3, #76]
  4cbe7c:	e3a01001 	mov	r1, #1	; 0x1
  4cbe80:	e1a00004 	mov	r0, r4
  4cbe84:	ebfffc4a 	bl	4cafb4 <_ZNK12AnimatorTree10getBlenderEi>
  4cbe88:	e3a02000 	mov	r2, #0	; 0x0
  4cbe8c:	e3a01000 	mov	r1, #0	; 0x0
  4cbe90:	e2800028 	add	r0, r0, #40	; 0x28
  4cbe94:	ebff5e01 	bl	4a36a0 <_ZN6glitch7collada29CSceneNodeAnimatorBlenderBase9setWeightEif>
  4cbe98:	e3a01001 	mov	r1, #1	; 0x1
  4cbe9c:	e1a00004 	mov	r0, r4
  4cbea0:	ebfffc43 	bl	4cafb4 <_ZNK12AnimatorTree10getBlenderEi>
  4cbea4:	e3a01001 	mov	r1, #1	; 0x1
  4cbea8:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  4cbeac:	e2800028 	add	r0, r0, #40	; 0x28
  4cbeb0:	ebff5dfa 	bl	4a36a0 <_ZN6glitch7collada29CSceneNodeAnimatorBlenderBase9setWeightEif>
  4cbeb4:	e3a03001 	mov	r3, #1	; 0x1
  4cbeb8:	e5c63001 	strb	r3, [r6, #1]
  4cbebc:	e5c63024 	strb	r3, [r6, #36]
  4cbec0:	eafffe0a 	b	4cb6f0 <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x5c>
  4cbec4:	e5d63002 	ldrb	r3, [r6, #2]
  4cbec8:	e3530000 	cmp	r3, #0	; 0x0
  4cbecc:	0afffe07 	beq	4cb6f0 <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x5c>
  4cbed0:	eafffe34 	b	4cb7a8 <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x114>
  4cbed4:	e51f06c8 	ldr	r0, [pc, #-1736]	; 4cb814 <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x180>
  4cbed8:	e3a010a6 	mov	r1, #166	; 0xa6
  4cbedc:	e51f26cc 	ldr	r2, [pc, #-1740]	; 4cb818 <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x184>
  4cbee0:	e51f36cc 	ldr	r3, [pc, #-1740]	; 4cb81c <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x188>
  4cbee4:	e08f0000 	add	r0, pc, r0
  4cbee8:	e08f2002 	add	r2, pc, r2
  4cbeec:	e08f3003 	add	r3, pc, r3
  4cbef0:	ebfa9522 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4cbef4:	e5953000 	ldr	r3, [r5]
  4cbef8:	eaffff4e 	b	4cbc38 <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x5a4>
  4cbefc:	e51f06e4 	ldr	r0, [pc, #-1764]	; 4cb820 <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x18c>
  4cbf00:	e3a010a6 	mov	r1, #166	; 0xa6
  4cbf04:	e51f26e8 	ldr	r2, [pc, #-1768]	; 4cb824 <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x190>
  4cbf08:	e51f36e8 	ldr	r3, [pc, #-1768]	; 4cb828 <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x194>
  4cbf0c:	e08f0000 	add	r0, pc, r0
  4cbf10:	e08f2002 	add	r2, pc, r2
  4cbf14:	e08f3003 	add	r3, pc, r3
  4cbf18:	ebfa9518 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4cbf1c:	e5953000 	ldr	r3, [r5]
  4cbf20:	eafffe91 	b	4cb96c <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x2d8>
  4cbf24:	e51f0700 	ldr	r0, [pc, #-1792]	; 4cb82c <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x198>
  4cbf28:	e3a010a6 	mov	r1, #166	; 0xa6
  4cbf2c:	e51f2704 	ldr	r2, [pc, #-1796]	; 4cb830 <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x19c>
  4cbf30:	e51f3704 	ldr	r3, [pc, #-1796]	; 4cb834 <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x1a0>
  4cbf34:	e08f0000 	add	r0, pc, r0
  4cbf38:	e08f2002 	add	r2, pc, r2
  4cbf3c:	e08f3003 	add	r3, pc, r3
  4cbf40:	ebfa950e 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4cbf44:	e5953000 	ldr	r3, [r5]
  4cbf48:	eafffe96 	b	4cb9a8 <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x314>
  4cbf4c:	e51f071c 	ldr	r0, [pc, #-1820]	; 4cb838 <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x1a4>
  4cbf50:	e3a010a6 	mov	r1, #166	; 0xa6
  4cbf54:	e51f2720 	ldr	r2, [pc, #-1824]	; 4cb83c <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x1a8>
  4cbf58:	e51f3720 	ldr	r3, [pc, #-1824]	; 4cb840 <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x1ac>
  4cbf5c:	e08f0000 	add	r0, pc, r0
  4cbf60:	e08f2002 	add	r2, pc, r2
  4cbf64:	e08f3003 	add	r3, pc, r3
  4cbf68:	ebfa9504 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4cbf6c:	e5953000 	ldr	r3, [r5]
  4cbf70:	eafffe97 	b	4cb9d4 <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x340>
  4cbf74:	e51f0738 	ldr	r0, [pc, #-1848]	; 4cb844 <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x1b0>
  4cbf78:	e3a010a6 	mov	r1, #166	; 0xa6
  4cbf7c:	e51f273c 	ldr	r2, [pc, #-1852]	; 4cb848 <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x1b4>
  4cbf80:	e51f373c 	ldr	r3, [pc, #-1852]	; 4cb84c <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x1b8>
  4cbf84:	e08f0000 	add	r0, pc, r0
  4cbf88:	e08f2002 	add	r2, pc, r2
  4cbf8c:	e08f3003 	add	r3, pc, r3
  4cbf90:	ebfa94fa 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4cbf94:	e5953000 	ldr	r3, [r5]
  4cbf98:	eafffeaa 	b	4cba48 <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x3b4>
  4cbf9c:	e51f0754 	ldr	r0, [pc, #-1876]	; 4cb850 <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x1bc>
  4cbfa0:	e3a010a6 	mov	r1, #166	; 0xa6
  4cbfa4:	e51f2758 	ldr	r2, [pc, #-1880]	; 4cb854 <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x1c0>
  4cbfa8:	e51f3758 	ldr	r3, [pc, #-1880]	; 4cb858 <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x1c4>
  4cbfac:	e08f0000 	add	r0, pc, r0
  4cbfb0:	e08f2002 	add	r2, pc, r2
  4cbfb4:	e08f3003 	add	r3, pc, r3
  4cbfb8:	ebfa94f0 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4cbfbc:	e5953000 	ldr	r3, [r5]
  4cbfc0:	eafffeaf 	b	4cba84 <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x3f0>
  4cbfc4:	e51f0770 	ldr	r0, [pc, #-1904]	; 4cb85c <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x1c8>
  4cbfc8:	e3a010a6 	mov	r1, #166	; 0xa6
  4cbfcc:	e51f2774 	ldr	r2, [pc, #-1908]	; 4cb860 <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x1cc>
  4cbfd0:	e51f3774 	ldr	r3, [pc, #-1908]	; 4cb864 <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x1d0>
  4cbfd4:	e08f0000 	add	r0, pc, r0
  4cbfd8:	e08f2002 	add	r2, pc, r2
  4cbfdc:	e08f3003 	add	r3, pc, r3
  4cbfe0:	ebfa94e6 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4cbfe4:	e5953000 	ldr	r3, [r5]
  4cbfe8:	eafffeb0 	b	4cbab0 <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x41c>
  4cbfec:	e51f078c 	ldr	r0, [pc, #-1932]	; 4cb868 <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x1d4>
  4cbff0:	e3a010a6 	mov	r1, #166	; 0xa6
  4cbff4:	e51f2790 	ldr	r2, [pc, #-1936]	; 4cb86c <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x1d8>
  4cbff8:	e51f3790 	ldr	r3, [pc, #-1936]	; 4cb870 <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x1dc>
  4cbffc:	e08f0000 	add	r0, pc, r0
  4cc000:	e08f2002 	add	r2, pc, r2
  4cc004:	e08f3003 	add	r3, pc, r3
  4cc008:	ebfa94dc 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4cc00c:	e5953000 	ldr	r3, [r5]
  4cc010:	eafffed6 	b	4cbb70 <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x4dc>
  4cc014:	e51f07a8 	ldr	r0, [pc, #-1960]	; 4cb874 <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x1e0>
  4cc018:	e3a010a6 	mov	r1, #166	; 0xa6
  4cc01c:	e51f27ac 	ldr	r2, [pc, #-1964]	; 4cb878 <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x1e4>
  4cc020:	e51f37ac 	ldr	r3, [pc, #-1964]	; 4cb87c <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x1e8>
  4cc024:	e08f0000 	add	r0, pc, r0
  4cc028:	e08f2002 	add	r2, pc, r2
  4cc02c:	e08f3003 	add	r3, pc, r3
  4cc030:	ebfa94d2 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4cc034:	e5953000 	ldr	r3, [r5]
  4cc038:	eafffee5 	b	4cbbd4 <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x540>
  4cc03c:	e51f07c4 	ldr	r0, [pc, #-1988]	; 4cb880 <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x1ec>
  4cc040:	e3a010a6 	mov	r1, #166	; 0xa6
  4cc044:	e51f27c8 	ldr	r2, [pc, #-1992]	; 4cb884 <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x1f0>
  4cc048:	e51f37c8 	ldr	r3, [pc, #-1992]	; 4cb888 <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x1f4>
  4cc04c:	e08f0000 	add	r0, pc, r0
  4cc050:	e08f2002 	add	r2, pc, r2
  4cc054:	e08f3003 	add	r3, pc, r3
  4cc058:	ebfa94c8 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4cc05c:	e59a3000 	ldr	r3, [sl]
  4cc060:	eaffff21 	b	4cbcec <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x658>
  4cc064:	e51f07e0 	ldr	r0, [pc, #-2016]	; 4cb88c <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x1f8>
  4cc068:	e3a010a6 	mov	r1, #166	; 0xa6
  4cc06c:	e51f27e4 	ldr	r2, [pc, #-2020]	; 4cb890 <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x1fc>
  4cc070:	e51f37e4 	ldr	r3, [pc, #-2020]	; 4cb894 <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x200>
  4cc074:	e08f0000 	add	r0, pc, r0
  4cc078:	e08f2002 	add	r2, pc, r2
  4cc07c:	e08f3003 	add	r3, pc, r3
  4cc080:	ebfa94be 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4cc084:	e59a3000 	ldr	r3, [sl]
  4cc088:	eaffff26 	b	4cbd28 <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x694>
  4cc08c:	e51f07fc 	ldr	r0, [pc, #-2044]	; 4cb898 <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x204>
  4cc090:	e3a010a6 	mov	r1, #166	; 0xa6
  4cc094:	e51f2800 	ldr	r2, [pc, #-2048]	; 4cb89c <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x208>
  4cc098:	e51f3800 	ldr	r3, [pc, #-2048]	; 4cb8a0 <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x20c>
  4cc09c:	e08f0000 	add	r0, pc, r0
  4cc0a0:	e08f2002 	add	r2, pc, r2
  4cc0a4:	e08f3003 	add	r3, pc, r3
  4cc0a8:	ebfa94b4 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4cc0ac:	e59a3000 	ldr	r3, [sl]
  4cc0b0:	eafffefe 	b	4cbcb0 <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x61c>
  4cc0b4:	e51f0818 	ldr	r0, [pc, #-2072]	; 4cb8a4 <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x210>
  4cc0b8:	e3a010a6 	mov	r1, #166	; 0xa6
  4cc0bc:	e51f281c 	ldr	r2, [pc, #-2076]	; 4cb8a8 <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x214>
  4cc0c0:	e51f381c 	ldr	r3, [pc, #-2076]	; 4cb8ac <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x218>
  4cc0c4:	e08f0000 	add	r0, pc, r0
  4cc0c8:	e08f2002 	add	r2, pc, r2
  4cc0cc:	e08f3003 	add	r3, pc, r3
  4cc0d0:	ebfa94aa 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4cc0d4:	e5973000 	ldr	r3, [r7]
  4cc0d8:	eaffff44 	b	4cbdf0 <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x75c>
  4cc0dc:	e51f0834 	ldr	r0, [pc, #-2100]	; 4cb8b0 <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x21c>
  4cc0e0:	e3a010a6 	mov	r1, #166	; 0xa6
  4cc0e4:	e51f2838 	ldr	r2, [pc, #-2104]	; 4cb8b4 <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x220>
  4cc0e8:	e51f3838 	ldr	r3, [pc, #-2104]	; 4cb8b8 <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x224>
  4cc0ec:	e08f0000 	add	r0, pc, r0
  4cc0f0:	e08f2002 	add	r2, pc, r2
  4cc0f4:	e08f3003 	add	r3, pc, r3
  4cc0f8:	ebfa94a0 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4cc0fc:	e5973000 	ldr	r3, [r7]
  4cc100:	eaffff58 	b	4cbe68 <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x7d4>
  4cc104:	e51f0850 	ldr	r0, [pc, #-2128]	; 4cb8bc <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x228>
  4cc108:	e3a010a6 	mov	r1, #166	; 0xa6
  4cc10c:	e51f2854 	ldr	r2, [pc, #-2132]	; 4cb8c0 <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x22c>
  4cc110:	e51f3854 	ldr	r3, [pc, #-2132]	; 4cb8c4 <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x230>
  4cc114:	e08f0000 	add	r0, pc, r0
  4cc118:	e08f2002 	add	r2, pc, r2
  4cc11c:	e08f3003 	add	r3, pc, r3
  4cc120:	ebfa9496 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4cc124:	e5973000 	ldr	r3, [r7]
  4cc128:	eaffff3f 	b	4cbe2c <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_+0x798>
