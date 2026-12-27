/* _Z21ComputeFadeParametersRKN5boost13intrusive_ptrIN6glitch5scene16ICameraSceneNodeEEEffb
 * ComputeFadeParameters(boost::intrusive_ptr<glitch::scene::ICameraSceneNode> const&, float, float, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22842
 * Address: 0x004697e8  Size: 0x1f0
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ComputeFadeParameters
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22842
 * Status: analysis listing
 */

004697e8 <_Z21ComputeFadeParametersRKN5boost13intrusive_ptrIN6glitch5scene16ICameraSceneNodeEEEffb>:
  4697e8:	e92d4070 	push	{r4, r5, r6, lr}
  4697ec:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  4697f0:	e5ddc020 	ldrb	ip, [sp, #32]
  4697f4:	ee092a10 	fmsr	s18, r2
  4697f8:	e1a04000 	mov	r4, r0
  4697fc:	e1a05001 	mov	r5, r1
  469800:	e35c0000 	cmp	ip, #0	; 0x0
  469804:	ee083a90 	fmsr	s17, r3
  469808:	0a00002f 	beq	4698cc <_Z21ComputeFadeParametersRKN5boost13intrusive_ptrIN6glitch5scene16ICameraSceneNodeEEEffb+0xe4>
  46980c:	e5913000 	ldr	r3, [r1]
  469810:	e3530000 	cmp	r3, #0	; 0x0
  469814:	0a00004e 	beq	469954 <_Z21ComputeFadeParametersRKN5boost13intrusive_ptrIN6glitch5scene16ICameraSceneNodeEEEffb+0x16c>
  469818:	e1a00003 	mov	r0, r3
  46981c:	e5933000 	ldr	r3, [r3]
  469820:	e1a0e00f 	mov	lr, pc
  469824:	e593f114 	ldr	pc, [r3, #276]
  469828:	e5953000 	ldr	r3, [r5]
  46982c:	e3530000 	cmp	r3, #0	; 0x0
  469830:	ee080a10 	fmsr	s16, r0
  469834:	0a000050 	beq	46997c <_Z21ComputeFadeParametersRKN5boost13intrusive_ptrIN6glitch5scene16ICameraSceneNodeEEEffb+0x194>
  469838:	e1a00003 	mov	r0, r3
  46983c:	e5933000 	ldr	r3, [r3]
  469840:	e1a0e00f 	mov	lr, pc
  469844:	e593f118 	ldr	pc, [r3, #280]
  469848:	e5953000 	ldr	r3, [r5]
  46984c:	e3530000 	cmp	r3, #0	; 0x0
  469850:	ee070a10 	fmsr	s14, r0
  469854:	ee777a48 	fsubs	s15, s14, s16
  469858:	eeb07a48 	fcpys	s14, s16
  46985c:	ee098a27 	fmacs	s16, s18, s15
  469860:	ee087aa7 	fmacs	s14, s17, s15
  469864:	eeb18a48 	fnegs	s16, s16
  469868:	eef18a47 	fnegs	s17, s14
  46986c:	0a000024 	beq	469904 <_Z21ComputeFadeParametersRKN5boost13intrusive_ptrIN6glitch5scene16ICameraSceneNodeEEEffb+0x11c>
  469870:	e1a00003 	mov	r0, r3
  469874:	e5933000 	ldr	r3, [r3]
  469878:	e1a0e00f 	mov	lr, pc
  46987c:	e593f0f8 	ldr	pc, [r3, #248]
  469880:	ed907a0e 	flds	s14, [r0, #56]
  469884:	eef07a47 	fcpys	s15, s14
  469888:	edd06a0a 	flds	s13, [r0, #40]
  46988c:	e1a00004 	mov	r0, r4
  469890:	ee467a88 	fmacs	s15, s13, s16
  469894:	ee087aa6 	fmacs	s14, s17, s13
  469898:	eeb08a67 	fcpys	s16, s15
  46989c:	eddf7a40 	flds	s15, [pc, #256]
  4698a0:	ed847a00 	fsts	s14, [r4]
  4698a4:	ee378a48 	fsubs	s16, s14, s16
  4698a8:	eeb48a67 	fcmps	s16, s15
  4698ac:	eef1fa10 	fmstat
  4698b0:	4eb08a67 	fcpysmi	s16, s15
  4698b4:	eef77a00 	fconsts	s15, #112
  4698b8:	eec77a88 	fdivs	s15, s15, s16
  4698bc:	eef08a47 	fcpys	s17, s14
  4698c0:	edc47a01 	fsts	s15, [r4, #4]
  4698c4:	ecbd8b04 	vldmia	sp!, {d8-d9}
  4698c8:	e8bd8070 	pop	{r4, r5, r6, pc}
  4698cc:	e5913000 	ldr	r3, [r1]
  4698d0:	e3530000 	cmp	r3, #0	; 0x0
  4698d4:	0a000014 	beq	46992c <_Z21ComputeFadeParametersRKN5boost13intrusive_ptrIN6glitch5scene16ICameraSceneNodeEEEffb+0x144>
  4698d8:	e1a00003 	mov	r0, r3
  4698dc:	e5933000 	ldr	r3, [r3]
  4698e0:	e1a0e00f 	mov	lr, pc
  4698e4:	e593f118 	ldr	pc, [r3, #280]
  4698e8:	e5953000 	ldr	r3, [r5]
  4698ec:	e3530000 	cmp	r3, #0	; 0x0
  4698f0:	ee070a10 	fmsr	s14, r0
  4698f4:	eef17a47 	fnegs	s15, s14
  4698f8:	ee688aa7 	fmuls	s17, s17, s15
  4698fc:	ee298a27 	fmuls	s16, s18, s15
  469900:	1affffda 	bne	469870 <_Z21ComputeFadeParametersRKN5boost13intrusive_ptrIN6glitch5scene16ICameraSceneNodeEEEffb+0x88>
  469904:	e59f009c 	ldr	r0, [pc, #156]	; 4699a8 <_Z21ComputeFadeParametersRKN5boost13intrusive_ptrIN6glitch5scene16ICameraSceneNodeEEEffb+0x1c0>
  469908:	e3a010a6 	mov	r1, #166	; 0xa6
  46990c:	e59f2098 	ldr	r2, [pc, #152]	; 4699ac <_Z21ComputeFadeParametersRKN5boost13intrusive_ptrIN6glitch5scene16ICameraSceneNodeEEEffb+0x1c4>
  469910:	e59f3098 	ldr	r3, [pc, #152]	; 4699b0 <_Z21ComputeFadeParametersRKN5boost13intrusive_ptrIN6glitch5scene16ICameraSceneNodeEEEffb+0x1c8>
  469914:	e08f0000 	add	r0, pc, r0
  469918:	e08f2002 	add	r2, pc, r2
  46991c:	e08f3003 	add	r3, pc, r3
  469920:	ebfc1e96 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  469924:	e5953000 	ldr	r3, [r5]
  469928:	eaffffd0 	b	469870 <_Z21ComputeFadeParametersRKN5boost13intrusive_ptrIN6glitch5scene16ICameraSceneNodeEEEffb+0x88>
  46992c:	e59f0080 	ldr	r0, [pc, #128]	; 4699b4 <_Z21ComputeFadeParametersRKN5boost13intrusive_ptrIN6glitch5scene16ICameraSceneNodeEEEffb+0x1cc>
  469930:	e3a010a6 	mov	r1, #166	; 0xa6
  469934:	e59f207c 	ldr	r2, [pc, #124]	; 4699b8 <_Z21ComputeFadeParametersRKN5boost13intrusive_ptrIN6glitch5scene16ICameraSceneNodeEEEffb+0x1d0>
  469938:	e59f307c 	ldr	r3, [pc, #124]	; 4699bc <_Z21ComputeFadeParametersRKN5boost13intrusive_ptrIN6glitch5scene16ICameraSceneNodeEEEffb+0x1d4>
  46993c:	e08f0000 	add	r0, pc, r0
  469940:	e08f2002 	add	r2, pc, r2
  469944:	e08f3003 	add	r3, pc, r3
  469948:	ebfc1e8c 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  46994c:	e5953000 	ldr	r3, [r5]
  469950:	eaffffe0 	b	4698d8 <_Z21ComputeFadeParametersRKN5boost13intrusive_ptrIN6glitch5scene16ICameraSceneNodeEEEffb+0xf0>
  469954:	e59f0064 	ldr	r0, [pc, #100]	; 4699c0 <_Z21ComputeFadeParametersRKN5boost13intrusive_ptrIN6glitch5scene16ICameraSceneNodeEEEffb+0x1d8>
  469958:	e3a010a6 	mov	r1, #166	; 0xa6
  46995c:	e59f2060 	ldr	r2, [pc, #96]	; 4699c4 <_Z21ComputeFadeParametersRKN5boost13intrusive_ptrIN6glitch5scene16ICameraSceneNodeEEEffb+0x1dc>
  469960:	e59f3060 	ldr	r3, [pc, #96]	; 4699c8 <_Z21ComputeFadeParametersRKN5boost13intrusive_ptrIN6glitch5scene16ICameraSceneNodeEEEffb+0x1e0>
  469964:	e08f0000 	add	r0, pc, r0
  469968:	e08f2002 	add	r2, pc, r2
  46996c:	e08f3003 	add	r3, pc, r3
  469970:	ebfc1e82 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  469974:	e5953000 	ldr	r3, [r5]
  469978:	eaffffa6 	b	469818 <_Z21ComputeFadeParametersRKN5boost13intrusive_ptrIN6glitch5scene16ICameraSceneNodeEEEffb+0x30>
  46997c:	e59f0048 	ldr	r0, [pc, #72]	; 4699cc <_Z21ComputeFadeParametersRKN5boost13intrusive_ptrIN6glitch5scene16ICameraSceneNodeEEEffb+0x1e4>
  469980:	e3a010a6 	mov	r1, #166	; 0xa6
  469984:	e59f2044 	ldr	r2, [pc, #68]	; 4699d0 <_Z21ComputeFadeParametersRKN5boost13intrusive_ptrIN6glitch5scene16ICameraSceneNodeEEEffb+0x1e8>
  469988:	e59f3044 	ldr	r3, [pc, #68]	; 4699d4 <_Z21ComputeFadeParametersRKN5boost13intrusive_ptrIN6glitch5scene16ICameraSceneNodeEEEffb+0x1ec>
  46998c:	e08f0000 	add	r0, pc, r0
  469990:	e08f2002 	add	r2, pc, r2
  469994:	e08f3003 	add	r3, pc, r3
  469998:	ebfc1e78 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  46999c:	e5953000 	ldr	r3, [r5]
  4699a0:	eaffffa4 	b	469838 <_Z21ComputeFadeParametersRKN5boost13intrusive_ptrIN6glitch5scene16ICameraSceneNodeEEEffb+0x50>
  4699a4:	3c23d70a 	.word	0x3c23d70a
  4699a8:	008c0480 	.word	0x008c0480
  4699ac:	008cfdc0 	.word	0x008cfdc0
  4699b0:	008c04b4 	.word	0x008c04b4
  4699b4:	008c0458 	.word	0x008c0458
  4699b8:	008cfd98 	.word	0x008cfd98
  4699bc:	008c048c 	.word	0x008c048c
  4699c0:	008c0430 	.word	0x008c0430
  4699c4:	008cfd70 	.word	0x008cfd70
  4699c8:	008c0464 	.word	0x008c0464
  4699cc:	008c0408 	.word	0x008c0408
  4699d0:	008cfd48 	.word	0x008cfd48
  4699d4:	008c043c 	.word	0x008c043c
