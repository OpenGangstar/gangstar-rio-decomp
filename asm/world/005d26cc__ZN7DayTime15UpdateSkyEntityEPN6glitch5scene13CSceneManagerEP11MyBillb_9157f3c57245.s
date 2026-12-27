/* _ZN7DayTime15UpdateSkyEntityEPN6glitch5scene13CSceneManagerEP11MyBillboardPNS1_10ISceneNodeERKN5boost13intrusive_ptrINS1_19CBillboardSceneNodeEEES7_
 * DayTime::UpdateSkyEntity(glitch::scene::CSceneManager*, MyBillboard*, glitch::scene::ISceneNode*, boost::intrusive_ptr<glitch::scene::CBillboardSceneNode> const&, glitch::scene::ISceneNode*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27910
 * Address: 0x005d26cc  Size: 0xcc4
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:DayTime; source candidate from embedded path
 * Source file candidate: DayTime.cpp
 * Section: .text
 * Alias symbol indices: 27910
 * Status: analysis listing
 */

005d26cc <_ZN7DayTime15UpdateSkyEntityEPN6glitch5scene13CSceneManagerEP11MyBillboardPNS1_10ISceneNodeERKN5boost13intrusive_ptrINS1_19CBillboardSceneNodeEEES7_>:
  5d26cc:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5d26d0:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  5d26d4:	e2536000 	subs	r6, r3, #0	; 0x0
  5d26d8:	e24ddf6b 	sub	sp, sp, #428	; 0x1ac
  5d26dc:	e1a07000 	mov	r7, r0
  5d26e0:	e1a0a001 	mov	sl, r1
  5d26e4:	e1a05002 	mov	r5, r2
  5d26e8:	e59d91e0 	ldr	r9, [sp, #480]
  5d26ec:	e59d41e4 	ldr	r4, [sp, #484]
  5d26f0:	0a000188 	beq	5d2d18 <_ZN7DayTime15UpdateSkyEntityEPN6glitch5scene13CSceneManagerEP11MyBillboardPNS1_10ISceneNodeERKN5boost13intrusive_ptrINS1_19CBillboardSceneNodeEEES7_+0x64c>
  5d26f4:	e59610d8 	ldr	r1, [r6, #216]
  5d26f8:	e3510000 	cmp	r1, #0	; 0x0
  5d26fc:	0a000185 	beq	5d2d18 <_ZN7DayTime15UpdateSkyEntityEPN6glitch5scene13CSceneManagerEP11MyBillboardPNS1_10ISceneNodeERKN5boost13intrusive_ptrINS1_19CBillboardSceneNodeEEES7_+0x64c>
  5d2700:	e28d8f59 	add	r8, sp, #356	; 0x164
  5d2704:	e1a00008 	mov	r0, r8
  5d2708:	eb031874 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  5d270c:	e59630d8 	ldr	r3, [r6, #216]
  5d2710:	e1a00003 	mov	r0, r3
  5d2714:	e5933000 	ldr	r3, [r3]
  5d2718:	e1a0e00f 	mov	lr, pc
  5d271c:	e593f094 	ldr	pc, [r3, #148]
  5d2720:	ed9d6a5a 	flds	s12, [sp, #360]
  5d2724:	ee667a06 	fmuls	s15, s12, s12
  5d2728:	ed9d7a59 	flds	s14, [sp, #356]
  5d272c:	eddd6a5b 	flds	s13, [sp, #364]
  5d2730:	ee477a07 	fmacs	s15, s14, s14
  5d2734:	ed908a00 	flds	s16, [r0]
  5d2738:	ee467aa6 	fmacs	s15, s13, s13
  5d273c:	eef57a40 	fcmpzs	s15
  5d2740:	eef05a47 	fcpys	s11, s14
  5d2744:	eef1fa10 	fmstat
  5d2748:	1a000175 	bne	5d2d24 <_ZN7DayTime15UpdateSkyEntityEPN6glitch5scene13CSceneManagerEP11MyBillboardPNS1_10ISceneNodeERKN5boost13intrusive_ptrINS1_19CBillboardSceneNodeEEES7_+0x658>
  5d274c:	eddf7ad1 	flds	s15, [pc, #836]
  5d2750:	ee666aa7 	fmuls	s13, s13, s15
  5d2754:	e5993000 	ldr	r3, [r9]
  5d2758:	e59a60d8 	ldr	r6, [sl, #216]
  5d275c:	e3530000 	cmp	r3, #0	; 0x0
  5d2760:	01a01006 	moveq	r1, r6
  5d2764:	ee257aa7 	fmuls	s14, s11, s15
  5d2768:	edcd6a5b 	fsts	s13, [sp, #364]
  5d276c:	ee667a27 	fmuls	s15, s12, s15
  5d2770:	ed8d7a59 	fsts	s14, [sp, #356]
  5d2774:	edcd7a5a 	fsts	s15, [sp, #360]
  5d2778:	0a00002f 	beq	5d283c <_ZN7DayTime15UpdateSkyEntityEPN6glitch5scene13CSceneManagerEP11MyBillboardPNS1_10ISceneNodeERKN5boost13intrusive_ptrINS1_19CBillboardSceneNodeEEES7_+0x170>
  5d277c:	ebfcbb88 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  5d2780:	e3a01006 	mov	r1, #6	; 0x6
  5d2784:	ebfcbe89 	bl	5021b0 <_ZNK13CameraManager14isActiveCameraEi>
  5d2788:	e3500000 	cmp	r0, #0	; 0x0
  5d278c:	1a000174 	bne	5d2d64 <_ZN7DayTime15UpdateSkyEntityEPN6glitch5scene13CSceneManagerEP11MyBillboardPNS1_10ISceneNodeERKN5boost13intrusive_ptrINS1_19CBillboardSceneNodeEEES7_+0x698>
  5d2790:	e1a00009 	mov	r0, r9
  5d2794:	eb00177f 	bl	5d8598 <_ZNK5boost13intrusive_ptrIN6glitch5scene19CBillboardSceneNodeEEptEv>
  5d2798:	e59030dc 	ldr	r3, [r0, #220]
  5d279c:	e1560003 	cmp	r6, r3
  5d27a0:	0a00001c 	beq	5d2818 <_ZN7DayTime15UpdateSkyEntityEPN6glitch5scene13CSceneManagerEP11MyBillboardPNS1_10ISceneNodeERKN5boost13intrusive_ptrINS1_19CBillboardSceneNodeEEES7_+0x14c>
  5d27a4:	e1a00009 	mov	r0, r9
  5d27a8:	eb00177a 	bl	5d8598 <_ZNK5boost13intrusive_ptrIN6glitch5scene19CBillboardSceneNodeEEptEv>
  5d27ac:	e1a03000 	mov	r3, r0
  5d27b0:	e2800004 	add	r0, r0, #4	; 0x4
  5d27b4:	e5933004 	ldr	r3, [r3, #4]
  5d27b8:	e1a0e00f 	mov	lr, pc
  5d27bc:	e593f07c 	ldr	pc, [r3, #124]
  5d27c0:	e5991000 	ldr	r1, [r9]
  5d27c4:	e5963000 	ldr	r3, [r6]
  5d27c8:	e3510000 	cmp	r1, #0	; 0x0
  5d27cc:	e5933070 	ldr	r3, [r3, #112]
  5d27d0:	058d11a0 	streq	r1, [sp, #416]
  5d27d4:	0a000009 	beq	5d2800 <_ZN7DayTime15UpdateSkyEntityEPN6glitch5scene13CSceneManagerEP11MyBillboardPNS1_10ISceneNodeERKN5boost13intrusive_ptrINS1_19CBillboardSceneNodeEEES7_+0x134>
  5d27d8:	e2812004 	add	r2, r1, #4	; 0x4
  5d27dc:	e58d21a0 	str	r2, [sp, #416]
  5d27e0:	e5910004 	ldr	r0, [r1, #4]
  5d27e4:	e3a01001 	mov	r1, #1	; 0x1
  5d27e8:	e510000c 	ldr	r0, [r0, #-12]
  5d27ec:	e58d3000 	str	r3, [sp]
  5d27f0:	e2800004 	add	r0, r0, #4	; 0x4
  5d27f4:	e0820000 	add	r0, r2, r0
  5d27f8:	ebf6d110 	bl	386c40 <__aeabi_uwrite8+0x610>
  5d27fc:	e59d3000 	ldr	r3, [sp]
  5d2800:	e28dbe1a 	add	fp, sp, #416	; 0x1a0
  5d2804:	e1a00006 	mov	r0, r6
  5d2808:	e1a0100b 	mov	r1, fp
  5d280c:	e12fff33 	blx	r3
  5d2810:	e1a0000b 	mov	r0, fp
  5d2814:	ebf88929 	bl	3f4cc0 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEED1Ev>
  5d2818:	e1a00009 	mov	r0, r9
  5d281c:	eb00175d 	bl	5d8598 <_ZNK5boost13intrusive_ptrIN6glitch5scene19CBillboardSceneNodeEEptEv>
  5d2820:	e1a01008 	mov	r1, r8
  5d2824:	e1a03000 	mov	r3, r0
  5d2828:	e2800004 	add	r0, r0, #4	; 0x4
  5d282c:	e5933004 	ldr	r3, [r3, #4]
  5d2830:	e1a0e00f 	mov	lr, pc
  5d2834:	e593f0a8 	ldr	pc, [r3, #168]
  5d2838:	e59a10d8 	ldr	r1, [sl, #216]
  5d283c:	e3510000 	cmp	r1, #0	; 0x0
  5d2840:	0a0002b4 	beq	5d3318 <_ZN7DayTime15UpdateSkyEntityEPN6glitch5scene13CSceneManagerEP11MyBillboardPNS1_10ISceneNodeERKN5boost13intrusive_ptrINS1_19CBillboardSceneNodeEEES7_+0xc4c>
  5d2844:	e28d0f56 	add	r0, sp, #344	; 0x158
  5d2848:	eb031824 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  5d284c:	e3550000 	cmp	r5, #0	; 0x0
  5d2850:	ed9d7a59 	flds	s14, [sp, #356]
  5d2854:	0d9d6a5a 	fldseq	s12, [sp, #360]
  5d2858:	1d857a74 	fstsne	s14, [r5, #464]
  5d285c:	0ddd6a5b 	fldseq	s13, [sp, #364]
  5d2860:	1d9d6a5a 	fldsne	s12, [sp, #360]
  5d2864:	1d856a75 	fstsne	s12, [r5, #468]
  5d2868:	1ddd6a5b 	fldsne	s13, [sp, #364]
  5d286c:	1dc56a76 	fstsne	s13, [r5, #472]
  5d2870:	eddd7a57 	flds	s15, [sp, #348]
  5d2874:	ee366a27 	fadds	s12, s12, s15
  5d2878:	eddd7a58 	flds	s15, [sp, #352]
  5d287c:	e3550000 	cmp	r5, #0	; 0x0
  5d2880:	ee766aa7 	fadds	s13, s13, s15
  5d2884:	eddd7a56 	flds	s15, [sp, #344]
  5d2888:	ed8d6a5a 	fsts	s12, [sp, #360]
  5d288c:	ee377a27 	fadds	s14, s14, s15
  5d2890:	edcd6a5b 	fsts	s13, [sp, #364]
  5d2894:	ed8d7a59 	fsts	s14, [sp, #356]
  5d2898:	0a000013 	beq	5d28ec <_ZN7DayTime15UpdateSkyEntityEPN6glitch5scene13CSceneManagerEP11MyBillboardPNS1_10ISceneNodeERKN5boost13intrusive_ptrINS1_19CBillboardSceneNodeEEES7_+0x220>
  5d289c:	e1a01008 	mov	r1, r8
  5d28a0:	e2850004 	add	r0, r5, #4	; 0x4
  5d28a4:	e5953004 	ldr	r3, [r5, #4]
  5d28a8:	e1a0e00f 	mov	lr, pc
  5d28ac:	e593f0a8 	ldr	pc, [r3, #168]
  5d28b0:	e1a01005 	mov	r1, r5
  5d28b4:	e28d2e17 	add	r2, sp, #368	; 0x170
  5d28b8:	e49131c8 	ldr	r3, [r1], #456
  5d28bc:	e8910003 	ldm	r1, {r0, r1}
  5d28c0:	e5933008 	ldr	r3, [r3, #8]
  5d28c4:	e8820003 	stm	r2, {r0, r1}
  5d28c8:	eddd7a5c 	flds	s15, [sp, #368]
  5d28cc:	ee277a88 	fmuls	s14, s15, s16
  5d28d0:	eddd7a5d 	flds	s15, [sp, #372]
  5d28d4:	e1a01002 	mov	r1, r2
  5d28d8:	e1a00005 	mov	r0, r5
  5d28dc:	ee677a88 	fmuls	s15, s15, s16
  5d28e0:	ed8d7a5c 	fsts	s14, [sp, #368]
  5d28e4:	edcd7a5d 	fsts	s15, [sp, #372]
  5d28e8:	e12fff33 	blx	r3
  5d28ec:	e3540000 	cmp	r4, #0	; 0x0
  5d28f0:	0a000108 	beq	5d2d18 <_ZN7DayTime15UpdateSkyEntityEPN6glitch5scene13CSceneManagerEP11MyBillboardPNS1_10ISceneNodeERKN5boost13intrusive_ptrINS1_19CBillboardSceneNodeEEES7_+0x64c>
  5d28f4:	ebfcbb2a 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  5d28f8:	e3a01006 	mov	r1, #6	; 0x6
  5d28fc:	ebfcbe2b 	bl	5021b0 <_ZNK13CameraManager14isActiveCameraEi>
  5d2900:	e3500000 	cmp	r0, #0	; 0x0
  5d2904:	1a00015b 	bne	5d2e78 <_ZN7DayTime15UpdateSkyEntityEPN6glitch5scene13CSceneManagerEP11MyBillboardPNS1_10ISceneNodeERKN5boost13intrusive_ptrINS1_19CBillboardSceneNodeEEES7_+0x7ac>
  5d2908:	e59430d8 	ldr	r3, [r4, #216]
  5d290c:	e1560003 	cmp	r6, r3
  5d2910:	0a00001b 	beq	5d2984 <_ZN7DayTime15UpdateSkyEntityEPN6glitch5scene13CSceneManagerEP11MyBillboardPNS1_10ISceneNodeERKN5boost13intrusive_ptrINS1_19CBillboardSceneNodeEEES7_+0x2b8>
  5d2914:	e1a00004 	mov	r0, r4
  5d2918:	e5943000 	ldr	r3, [r4]
  5d291c:	e1a0e00f 	mov	lr, pc
  5d2920:	e593f07c 	ldr	pc, [r3, #124]
  5d2924:	e5962000 	ldr	r2, [r6]
  5d2928:	e5943000 	ldr	r3, [r4]
  5d292c:	e28d8f6a 	add	r8, sp, #424	; 0x1a8
  5d2930:	e3a01001 	mov	r1, #1	; 0x1
  5d2934:	e592a070 	ldr	sl, [r2, #112]
  5d2938:	e5284020 	str	r4, [r8, #-32]!
  5d293c:	e513000c 	ldr	r0, [r3, #-12]
  5d2940:	e2800004 	add	r0, r0, #4	; 0x4
  5d2944:	e0840000 	add	r0, r4, r0
  5d2948:	ebf6d0bc 	bl	386c40 <__aeabi_uwrite8+0x610>
  5d294c:	e1a01008 	mov	r1, r8
  5d2950:	e1a00006 	mov	r0, r6
  5d2954:	e12fff3a 	blx	sl
  5d2958:	e59d8188 	ldr	r8, [sp, #392]
  5d295c:	e3580000 	cmp	r8, #0	; 0x0
  5d2960:	0a000007 	beq	5d2984 <_ZN7DayTime15UpdateSkyEntityEPN6glitch5scene13CSceneManagerEP11MyBillboardPNS1_10ISceneNodeERKN5boost13intrusive_ptrINS1_19CBillboardSceneNodeEEES7_+0x2b8>
  5d2964:	e5983000 	ldr	r3, [r8]
  5d2968:	e3a01001 	mov	r1, #1	; 0x1
  5d296c:	e513900c 	ldr	r9, [r3, #-12]
  5d2970:	e088a009 	add	sl, r8, r9
  5d2974:	e28a0004 	add	r0, sl, #4	; 0x4
  5d2978:	ebf6d0be 	bl	386c78 <__aeabi_uwrite8+0x648>
  5d297c:	e3500000 	cmp	r0, #0	; 0x0
  5d2980:	0a000133 	beq	5d2e54 <_ZN7DayTime15UpdateSkyEntityEPN6glitch5scene13CSceneManagerEP11MyBillboardPNS1_10ISceneNodeERKN5boost13intrusive_ptrINS1_19CBillboardSceneNodeEEES7_+0x788>
  5d2984:	e5963000 	ldr	r3, [r6]
  5d2988:	e1a00006 	mov	r0, r6
  5d298c:	e1a0e00f 	mov	lr, pc
  5d2990:	e593f104 	ldr	pc, [r3, #260]
  5d2994:	e5963000 	ldr	r3, [r6]
  5d2998:	e1a08000 	mov	r8, r0
  5d299c:	e1a00006 	mov	r0, r6
  5d29a0:	e1a0e00f 	mov	lr, pc
  5d29a4:	e593f0a4 	ldr	pc, [r3, #164]
  5d29a8:	ed989a01 	flds	s18, [r8, #4]
  5d29ac:	edd88a00 	flds	s17, [r8]
  5d29b0:	ed988a02 	flds	s16, [r8, #8]
  5d29b4:	edd07a01 	flds	s15, [r0, #4]
  5d29b8:	ee399a67 	fsubs	s18, s18, s15
  5d29bc:	edd06a00 	flds	s13, [r0]
  5d29c0:	ed907a02 	flds	s14, [r0, #8]
  5d29c4:	ee697a09 	fmuls	s15, s18, s18
  5d29c8:	ee788ae6 	fsubs	s17, s17, s13
  5d29cc:	ee487aa8 	fmacs	s15, s17, s17
  5d29d0:	ee388a47 	fsubs	s16, s16, s14
  5d29d4:	ee487a08 	fmacs	s15, s16, s16
  5d29d8:	eef57a40 	fcmpzs	s15
  5d29dc:	eef1fa10 	fmstat
  5d29e0:	1a000107 	bne	5d2e04 <_ZN7DayTime15UpdateSkyEntityEPN6glitch5scene13CSceneManagerEP11MyBillboardPNS1_10ISceneNodeERKN5boost13intrusive_ptrINS1_19CBillboardSceneNodeEEES7_+0x738>
  5d29e4:	eddf7a2b 	flds	s15, [pc, #172]
  5d29e8:	ee686a27 	fmuls	s13, s16, s15
  5d29ec:	e5943000 	ldr	r3, [r4]
  5d29f0:	e28d1074 	add	r1, sp, #116	; 0x74
  5d29f4:	e1a00004 	mov	r0, r4
  5d29f8:	ee287aa7 	fmuls	s14, s17, s15
  5d29fc:	edcd6a1f 	fsts	s13, [sp, #124]
  5d2a00:	ee697a27 	fmuls	s15, s18, s15
  5d2a04:	ed8d7a1d 	fsts	s14, [sp, #116]
  5d2a08:	edcd7a1e 	fsts	s15, [sp, #120]
  5d2a0c:	e1a0e00f 	mov	lr, pc
  5d2a10:	e593f0a8 	ldr	pc, [r3, #168]
  5d2a14:	e5953004 	ldr	r3, [r5, #4]
  5d2a18:	e2850004 	add	r0, r5, #4	; 0x4
  5d2a1c:	e1a0e00f 	mov	lr, pc
  5d2a20:	e593f0a4 	ldr	pc, [r3, #164]
  5d2a24:	e5963000 	ldr	r3, [r6]
  5d2a28:	e1a05000 	mov	r5, r0
  5d2a2c:	e1a00006 	mov	r0, r6
  5d2a30:	e1a0e00f 	mov	lr, pc
  5d2a34:	e593f104 	ldr	pc, [r3, #260]
  5d2a38:	ed959a01 	flds	s18, [r5, #4]
  5d2a3c:	edd58a00 	flds	s17, [r5]
  5d2a40:	ed958a02 	flds	s16, [r5, #8]
  5d2a44:	edd07a01 	flds	s15, [r0, #4]
  5d2a48:	ee399a67 	fsubs	s18, s18, s15
  5d2a4c:	edd06a00 	flds	s13, [r0]
  5d2a50:	ed907a02 	flds	s14, [r0, #8]
  5d2a54:	ee697a09 	fmuls	s15, s18, s18
  5d2a58:	ee788ae6 	fsubs	s17, s17, s13
  5d2a5c:	ee487aa8 	fmacs	s15, s17, s17
  5d2a60:	ee388a47 	fsubs	s16, s16, s14
  5d2a64:	ee487a08 	fmacs	s15, s16, s16
  5d2a68:	eef57a40 	fcmpzs	s15
  5d2a6c:	eef1fa10 	fmstat
  5d2a70:	1a0000ed 	bne	5d2e2c <_ZN7DayTime15UpdateSkyEntityEPN6glitch5scene13CSceneManagerEP11MyBillboardPNS1_10ISceneNodeERKN5boost13intrusive_ptrINS1_19CBillboardSceneNodeEEES7_+0x760>
  5d2a74:	e59f2020 	ldr	r2, [pc, #32]	; 5d2a9c <_ZN7DayTime15UpdateSkyEntityEPN6glitch5scene13CSceneManagerEP11MyBillboardPNS1_10ISceneNodeERKN5boost13intrusive_ptrINS1_19CBillboardSceneNodeEEES7_+0x3d0>
  5d2a78:	e28d0f61 	add	r0, sp, #388	; 0x184
  5d2a7c:	e1a01004 	mov	r1, r4
  5d2a80:	e08f2002 	add	r2, pc, r2
  5d2a84:	eb0317cd 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  5d2a88:	e59d0184 	ldr	r0, [sp, #388]
  5d2a8c:	e3500000 	cmp	r0, #0	; 0x0
  5d2a90:	0a000216 	beq	5d32f0 <_ZN7DayTime15UpdateSkyEntityEPN6glitch5scene13CSceneManagerEP11MyBillboardPNS1_10ISceneNodeERKN5boost13intrusive_ptrINS1_19CBillboardSceneNodeEEES7_+0xc24>
  5d2a94:	ea000006 	b	5d2ab4 <_ZN7DayTime15UpdateSkyEntityEPN6glitch5scene13CSceneManagerEP11MyBillboardPNS1_10ISceneNodeERKN5boost13intrusive_ptrINS1_19CBillboardSceneNodeEEES7_+0x3e8>
  5d2a98:	447a0000 	.word	0x447a0000
  5d2a9c:	0077fe9c 	.word	0x0077fe9c
  5d2aa0:	0077fdec 	.word	0x0077fdec
  5d2aa4:	0077fd5c 	.word	0x0077fd5c
  5d2aa8:	0077fccc 	.word	0x0077fccc
  5d2aac:	008b4ce8 	.word	0x008b4ce8
  5d2ab0:	008b4bd8 	.word	0x008b4bd8
  5d2ab4:	eef06a48 	fcpys	s13, s16
  5d2ab8:	edd77a2b 	flds	s15, [r7, #172]
  5d2abc:	e5903000 	ldr	r3, [r0]
  5d2ac0:	e28d1068 	add	r1, sp, #104	; 0x68
  5d2ac4:	ee476a88 	fmacs	s13, s15, s16
  5d2ac8:	e59330a8 	ldr	r3, [r3, #168]
  5d2acc:	eeb07a68 	fcpys	s14, s17
  5d2ad0:	edcd6a1c 	fsts	s13, [sp, #112]
  5d2ad4:	eef06a49 	fcpys	s13, s18
  5d2ad8:	ee077aa8 	fmacs	s14, s15, s17
  5d2adc:	ee476a89 	fmacs	s13, s15, s18
  5d2ae0:	ed8d7a1a 	fsts	s14, [sp, #104]
  5d2ae4:	edcd6a1b 	fsts	s13, [sp, #108]
  5d2ae8:	e12fff33 	blx	r3
  5d2aec:	e59d5184 	ldr	r5, [sp, #388]
  5d2af0:	e3550000 	cmp	r5, #0	; 0x0
  5d2af4:	0a00000f 	beq	5d2b38 <_ZN7DayTime15UpdateSkyEntityEPN6glitch5scene13CSceneManagerEP11MyBillboardPNS1_10ISceneNodeERKN5boost13intrusive_ptrINS1_19CBillboardSceneNodeEEES7_+0x46c>
  5d2af8:	e5953000 	ldr	r3, [r5]
  5d2afc:	e3a01001 	mov	r1, #1	; 0x1
  5d2b00:	e513800c 	ldr	r8, [r3, #-12]
  5d2b04:	e0856008 	add	r6, r5, r8
  5d2b08:	e2860004 	add	r0, r6, #4	; 0x4
  5d2b0c:	ebf6d059 	bl	386c78 <__aeabi_uwrite8+0x648>
  5d2b10:	e3500000 	cmp	r0, #0	; 0x0
  5d2b14:	1a000007 	bne	5d2b38 <_ZN7DayTime15UpdateSkyEntityEPN6glitch5scene13CSceneManagerEP11MyBillboardPNS1_10ISceneNodeERKN5boost13intrusive_ptrINS1_19CBillboardSceneNodeEEES7_+0x46c>
  5d2b18:	e1a00006 	mov	r0, r6
  5d2b1c:	e7953008 	ldr	r3, [r5, r8]
  5d2b20:	e1a0e00f 	mov	lr, pc
  5d2b24:	e593f008 	ldr	pc, [r3, #8]
  5d2b28:	e7953008 	ldr	r3, [r5, r8]
  5d2b2c:	e1a00006 	mov	r0, r6
  5d2b30:	e1a0e00f 	mov	lr, pc
  5d2b34:	e593f004 	ldr	pc, [r3, #4]
  5d2b38:	e51f20a0 	ldr	r2, [pc, #-160]	; 5d2aa0 <_ZN7DayTime15UpdateSkyEntityEPN6glitch5scene13CSceneManagerEP11MyBillboardPNS1_10ISceneNodeERKN5boost13intrusive_ptrINS1_19CBillboardSceneNodeEEES7_+0x3d4>
  5d2b3c:	e28d0d06 	add	r0, sp, #384	; 0x180
  5d2b40:	e1a01004 	mov	r1, r4
  5d2b44:	e08f2002 	add	r2, pc, r2
  5d2b48:	eb03179c 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  5d2b4c:	e59d0180 	ldr	r0, [sp, #384]
  5d2b50:	e3500000 	cmp	r0, #0	; 0x0
  5d2b54:	0a0001db 	beq	5d32c8 <_ZN7DayTime15UpdateSkyEntityEPN6glitch5scene13CSceneManagerEP11MyBillboardPNS1_10ISceneNodeERKN5boost13intrusive_ptrINS1_19CBillboardSceneNodeEEES7_+0xbfc>
  5d2b58:	eef06a48 	fcpys	s13, s16
  5d2b5c:	edd77a2c 	flds	s15, [r7, #176]
  5d2b60:	e5903000 	ldr	r3, [r0]
  5d2b64:	e28d105c 	add	r1, sp, #92	; 0x5c
  5d2b68:	ee476a88 	fmacs	s13, s15, s16
  5d2b6c:	e59330a8 	ldr	r3, [r3, #168]
  5d2b70:	eeb07a68 	fcpys	s14, s17
  5d2b74:	edcd6a19 	fsts	s13, [sp, #100]
  5d2b78:	eef06a49 	fcpys	s13, s18
  5d2b7c:	ee077aa8 	fmacs	s14, s15, s17
  5d2b80:	ee476a89 	fmacs	s13, s15, s18
  5d2b84:	ed8d7a17 	fsts	s14, [sp, #92]
  5d2b88:	edcd6a18 	fsts	s13, [sp, #96]
  5d2b8c:	e12fff33 	blx	r3
  5d2b90:	e59d5180 	ldr	r5, [sp, #384]
  5d2b94:	e3550000 	cmp	r5, #0	; 0x0
  5d2b98:	0a00000f 	beq	5d2bdc <_ZN7DayTime15UpdateSkyEntityEPN6glitch5scene13CSceneManagerEP11MyBillboardPNS1_10ISceneNodeERKN5boost13intrusive_ptrINS1_19CBillboardSceneNodeEEES7_+0x510>
  5d2b9c:	e5953000 	ldr	r3, [r5]
  5d2ba0:	e3a01001 	mov	r1, #1	; 0x1
  5d2ba4:	e513800c 	ldr	r8, [r3, #-12]
  5d2ba8:	e0856008 	add	r6, r5, r8
  5d2bac:	e2860004 	add	r0, r6, #4	; 0x4
  5d2bb0:	ebf6d030 	bl	386c78 <__aeabi_uwrite8+0x648>
  5d2bb4:	e3500000 	cmp	r0, #0	; 0x0
  5d2bb8:	1a000007 	bne	5d2bdc <_ZN7DayTime15UpdateSkyEntityEPN6glitch5scene13CSceneManagerEP11MyBillboardPNS1_10ISceneNodeERKN5boost13intrusive_ptrINS1_19CBillboardSceneNodeEEES7_+0x510>
  5d2bbc:	e1a00006 	mov	r0, r6
  5d2bc0:	e7953008 	ldr	r3, [r5, r8]
  5d2bc4:	e1a0e00f 	mov	lr, pc
  5d2bc8:	e593f008 	ldr	pc, [r3, #8]
  5d2bcc:	e7953008 	ldr	r3, [r5, r8]
  5d2bd0:	e1a00006 	mov	r0, r6
  5d2bd4:	e1a0e00f 	mov	lr, pc
  5d2bd8:	e593f004 	ldr	pc, [r3, #4]
  5d2bdc:	e51f2140 	ldr	r2, [pc, #-320]	; 5d2aa4 <_ZN7DayTime15UpdateSkyEntityEPN6glitch5scene13CSceneManagerEP11MyBillboardPNS1_10ISceneNodeERKN5boost13intrusive_ptrINS1_19CBillboardSceneNodeEEES7_+0x3d8>
  5d2be0:	e28d0f5f 	add	r0, sp, #380	; 0x17c
  5d2be4:	e1a01004 	mov	r1, r4
  5d2be8:	e08f2002 	add	r2, pc, r2
  5d2bec:	eb031773 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  5d2bf0:	e59d017c 	ldr	r0, [sp, #380]
  5d2bf4:	e3500000 	cmp	r0, #0	; 0x0
  5d2bf8:	0a00019e 	beq	5d3278 <_ZN7DayTime15UpdateSkyEntityEPN6glitch5scene13CSceneManagerEP11MyBillboardPNS1_10ISceneNodeERKN5boost13intrusive_ptrINS1_19CBillboardSceneNodeEEES7_+0xbac>
  5d2bfc:	eef06a48 	fcpys	s13, s16
  5d2c00:	edd77a2d 	flds	s15, [r7, #180]
  5d2c04:	e5903000 	ldr	r3, [r0]
  5d2c08:	e28d1050 	add	r1, sp, #80	; 0x50
  5d2c0c:	ee476a88 	fmacs	s13, s15, s16
  5d2c10:	e59330a8 	ldr	r3, [r3, #168]
  5d2c14:	eeb07a68 	fcpys	s14, s17
  5d2c18:	edcd6a16 	fsts	s13, [sp, #88]
  5d2c1c:	eef06a49 	fcpys	s13, s18
  5d2c20:	ee077aa8 	fmacs	s14, s15, s17
  5d2c24:	ee476a89 	fmacs	s13, s15, s18
  5d2c28:	ed8d7a14 	fsts	s14, [sp, #80]
  5d2c2c:	edcd6a15 	fsts	s13, [sp, #84]
  5d2c30:	e12fff33 	blx	r3
  5d2c34:	e59d517c 	ldr	r5, [sp, #380]
  5d2c38:	e3550000 	cmp	r5, #0	; 0x0
  5d2c3c:	0a00000f 	beq	5d2c80 <_ZN7DayTime15UpdateSkyEntityEPN6glitch5scene13CSceneManagerEP11MyBillboardPNS1_10ISceneNodeERKN5boost13intrusive_ptrINS1_19CBillboardSceneNodeEEES7_+0x5b4>
  5d2c40:	e5953000 	ldr	r3, [r5]
  5d2c44:	e3a01001 	mov	r1, #1	; 0x1
  5d2c48:	e513800c 	ldr	r8, [r3, #-12]
  5d2c4c:	e0856008 	add	r6, r5, r8
  5d2c50:	e2860004 	add	r0, r6, #4	; 0x4
  5d2c54:	ebf6d007 	bl	386c78 <__aeabi_uwrite8+0x648>
  5d2c58:	e3500000 	cmp	r0, #0	; 0x0
  5d2c5c:	1a000007 	bne	5d2c80 <_ZN7DayTime15UpdateSkyEntityEPN6glitch5scene13CSceneManagerEP11MyBillboardPNS1_10ISceneNodeERKN5boost13intrusive_ptrINS1_19CBillboardSceneNodeEEES7_+0x5b4>
  5d2c60:	e1a00006 	mov	r0, r6
  5d2c64:	e7953008 	ldr	r3, [r5, r8]
  5d2c68:	e1a0e00f 	mov	lr, pc
  5d2c6c:	e593f008 	ldr	pc, [r3, #8]
  5d2c70:	e7953008 	ldr	r3, [r5, r8]
  5d2c74:	e1a00006 	mov	r0, r6
  5d2c78:	e1a0e00f 	mov	lr, pc
  5d2c7c:	e593f004 	ldr	pc, [r3, #4]
  5d2c80:	e51f21e0 	ldr	r2, [pc, #-480]	; 5d2aa8 <_ZN7DayTime15UpdateSkyEntityEPN6glitch5scene13CSceneManagerEP11MyBillboardPNS1_10ISceneNodeERKN5boost13intrusive_ptrINS1_19CBillboardSceneNodeEEES7_+0x3dc>
  5d2c84:	e28d0f5e 	add	r0, sp, #376	; 0x178
  5d2c88:	e1a01004 	mov	r1, r4
  5d2c8c:	e08f2002 	add	r2, pc, r2
  5d2c90:	eb03174a 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  5d2c94:	e59d0178 	ldr	r0, [sp, #376]
  5d2c98:	e3500000 	cmp	r0, #0	; 0x0
  5d2c9c:	0a00017f 	beq	5d32a0 <_ZN7DayTime15UpdateSkyEntityEPN6glitch5scene13CSceneManagerEP11MyBillboardPNS1_10ISceneNodeERKN5boost13intrusive_ptrINS1_19CBillboardSceneNodeEEES7_+0xbd4>
  5d2ca0:	edd77a2e 	flds	s15, [r7, #184]
  5d2ca4:	ee078a88 	fmacs	s16, s15, s16
  5d2ca8:	e5903000 	ldr	r3, [r0]
  5d2cac:	e28d1044 	add	r1, sp, #68	; 0x44
  5d2cb0:	e59330a8 	ldr	r3, [r3, #168]
  5d2cb4:	ee478aa8 	fmacs	s17, s15, s17
  5d2cb8:	ed8d8a13 	fsts	s16, [sp, #76]
  5d2cbc:	ee079a89 	fmacs	s18, s15, s18
  5d2cc0:	edcd8a11 	fsts	s17, [sp, #68]
  5d2cc4:	ed8d9a12 	fsts	s18, [sp, #72]
  5d2cc8:	e12fff33 	blx	r3
  5d2ccc:	e59d4178 	ldr	r4, [sp, #376]
  5d2cd0:	e3540000 	cmp	r4, #0	; 0x0
  5d2cd4:	0a00000f 	beq	5d2d18 <_ZN7DayTime15UpdateSkyEntityEPN6glitch5scene13CSceneManagerEP11MyBillboardPNS1_10ISceneNodeERKN5boost13intrusive_ptrINS1_19CBillboardSceneNodeEEES7_+0x64c>
  5d2cd8:	e5943000 	ldr	r3, [r4]
  5d2cdc:	e3a01001 	mov	r1, #1	; 0x1
  5d2ce0:	e513600c 	ldr	r6, [r3, #-12]
  5d2ce4:	e0845006 	add	r5, r4, r6
  5d2ce8:	e2850004 	add	r0, r5, #4	; 0x4
  5d2cec:	ebf6cfe1 	bl	386c78 <__aeabi_uwrite8+0x648>
  5d2cf0:	e3500000 	cmp	r0, #0	; 0x0
  5d2cf4:	1a000007 	bne	5d2d18 <_ZN7DayTime15UpdateSkyEntityEPN6glitch5scene13CSceneManagerEP11MyBillboardPNS1_10ISceneNodeERKN5boost13intrusive_ptrINS1_19CBillboardSceneNodeEEES7_+0x64c>
  5d2cf8:	e1a00005 	mov	r0, r5
  5d2cfc:	e7943006 	ldr	r3, [r4, r6]
  5d2d00:	e1a0e00f 	mov	lr, pc
  5d2d04:	e593f008 	ldr	pc, [r3, #8]
  5d2d08:	e7943006 	ldr	r3, [r4, r6]
  5d2d0c:	e1a00005 	mov	r0, r5
  5d2d10:	e1a0e00f 	mov	lr, pc
  5d2d14:	e593f004 	ldr	pc, [r3, #4]
  5d2d18:	e28ddf6b 	add	sp, sp, #428	; 0x1ac
  5d2d1c:	ecbd8b04 	vldmia	sp!, {d8-d9}
  5d2d20:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5d2d24:	eef15ae7 	fsqrts	s11, s15
  5d2d28:	eef45a65 	fcmps	s11, s11
  5d2d2c:	eef1fa10 	fmstat
  5d2d30:	0a000005 	beq	5d2d4c <_ZN7DayTime15UpdateSkyEntityEPN6glitch5scene13CSceneManagerEP11MyBillboardPNS1_10ISceneNodeERKN5boost13intrusive_ptrINS1_19CBillboardSceneNodeEEES7_+0x680>
  5d2d34:	ee170a90 	fmrs	r0, s15
  5d2d38:	ebf676ba 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  5d2d3c:	ed9d7a59 	flds	s14, [sp, #356]
  5d2d40:	ed9d6a5a 	flds	s12, [sp, #360]
  5d2d44:	eddd6a5b 	flds	s13, [sp, #364]
  5d2d48:	ee050a90 	fmsr	s11, r0
  5d2d4c:	eef77a00 	fconsts	s15, #112
  5d2d50:	eec77aa5 	fdivs	s15, s15, s11
  5d2d54:	ee666aa7 	fmuls	s13, s13, s15
  5d2d58:	ee675a87 	fmuls	s11, s15, s14
  5d2d5c:	ee266a27 	fmuls	s12, s12, s15
  5d2d60:	eafffe79 	b	5d274c <_ZN7DayTime15UpdateSkyEntityEPN6glitch5scene13CSceneManagerEP11MyBillboardPNS1_10ISceneNodeERKN5boost13intrusive_ptrINS1_19CBillboardSceneNodeEEES7_+0x80>
  5d2d64:	e1a00009 	mov	r0, r9
  5d2d68:	eb00160a 	bl	5d8598 <_ZNK5boost13intrusive_ptrIN6glitch5scene19CBillboardSceneNodeEEptEv>
  5d2d6c:	e51f32c8 	ldr	r3, [pc, #-712]	; 5d2aac <_ZN7DayTime15UpdateSkyEntityEPN6glitch5scene13CSceneManagerEP11MyBillboardPNS1_10ISceneNodeERKN5boost13intrusive_ptrINS1_19CBillboardSceneNodeEEES7_+0x3e0>
  5d2d70:	e79fb003 	ldr	fp, [pc, r3]
  5d2d74:	e59030dc 	ldr	r3, [r0, #220]
  5d2d78:	e1a0000b 	mov	r0, fp
  5d2d7c:	e58d3000 	str	r3, [sp]
  5d2d80:	ebf86d1c 	bl	3ee1f8 <_ZN5World13GetObjectRootEv>
  5d2d84:	e59d3000 	ldr	r3, [sp]
  5d2d88:	e1530000 	cmp	r3, r0
  5d2d8c:	0afffea9 	beq	5d2838 <_ZN7DayTime15UpdateSkyEntityEPN6glitch5scene13CSceneManagerEP11MyBillboardPNS1_10ISceneNodeERKN5boost13intrusive_ptrINS1_19CBillboardSceneNodeEEES7_+0x16c>
  5d2d90:	e1a0000b 	mov	r0, fp
  5d2d94:	ebf86d17 	bl	3ee1f8 <_ZN5World13GetObjectRootEv>
  5d2d98:	e5991000 	ldr	r1, [r9]
  5d2d9c:	e3510000 	cmp	r1, #0	; 0x0
  5d2da0:	e5902000 	ldr	r2, [r0]
  5d2da4:	e1a03000 	mov	r3, r0
  5d2da8:	e5922070 	ldr	r2, [r2, #112]
  5d2dac:	058d11a4 	streq	r1, [sp, #420]
  5d2db0:	0a00000b 	beq	5d2de4 <_ZN7DayTime15UpdateSkyEntityEPN6glitch5scene13CSceneManagerEP11MyBillboardPNS1_10ISceneNodeERKN5boost13intrusive_ptrINS1_19CBillboardSceneNodeEEES7_+0x718>
  5d2db4:	e2810004 	add	r0, r1, #4	; 0x4
  5d2db8:	e58d01a4 	str	r0, [sp, #420]
  5d2dbc:	e591c004 	ldr	ip, [r1, #4]
  5d2dc0:	e3a01001 	mov	r1, #1	; 0x1
  5d2dc4:	e51cc00c 	ldr	ip, [ip, #-12]
  5d2dc8:	e58d2004 	str	r2, [sp, #4]
  5d2dcc:	e28cc004 	add	ip, ip, #4	; 0x4
  5d2dd0:	e58d3000 	str	r3, [sp]
  5d2dd4:	e080000c 	add	r0, r0, ip
  5d2dd8:	ebf6cf98 	bl	386c40 <__aeabi_uwrite8+0x610>
  5d2ddc:	e59d3000 	ldr	r3, [sp]
  5d2de0:	e59d2004 	ldr	r2, [sp, #4]
  5d2de4:	e28dbf69 	add	fp, sp, #420	; 0x1a4
  5d2de8:	e1a00003 	mov	r0, r3
  5d2dec:	e1a0100b 	mov	r1, fp
  5d2df0:	e12fff32 	blx	r2
  5d2df4:	e1a0000b 	mov	r0, fp
  5d2df8:	ebf887b0 	bl	3f4cc0 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEED1Ev>
  5d2dfc:	e59a10d8 	ldr	r1, [sl, #216]
  5d2e00:	eafffe8d 	b	5d283c <_ZN7DayTime15UpdateSkyEntityEPN6glitch5scene13CSceneManagerEP11MyBillboardPNS1_10ISceneNodeERKN5boost13intrusive_ptrINS1_19CBillboardSceneNodeEEES7_+0x170>
  5d2e04:	eeb17ae7 	fsqrts	s14, s15
  5d2e08:	eeb47a47 	fcmps	s14, s14
  5d2e0c:	eef1fa10 	fmstat
  5d2e10:	1a000114 	bne	5d3268 <_ZN7DayTime15UpdateSkyEntityEPN6glitch5scene13CSceneManagerEP11MyBillboardPNS1_10ISceneNodeERKN5boost13intrusive_ptrINS1_19CBillboardSceneNodeEEES7_+0xb9c>
  5d2e14:	eef77a00 	fconsts	s15, #112
  5d2e18:	eec77a87 	fdivs	s15, s15, s14
  5d2e1c:	ee288a27 	fmuls	s16, s16, s15
  5d2e20:	ee688aa7 	fmuls	s17, s17, s15
  5d2e24:	ee299a27 	fmuls	s18, s18, s15
  5d2e28:	eafffeed 	b	5d29e4 <_ZN7DayTime15UpdateSkyEntityEPN6glitch5scene13CSceneManagerEP11MyBillboardPNS1_10ISceneNodeERKN5boost13intrusive_ptrINS1_19CBillboardSceneNodeEEES7_+0x318>
  5d2e2c:	eeb17ae7 	fsqrts	s14, s15
  5d2e30:	eeb47a47 	fcmps	s14, s14
  5d2e34:	eef1fa10 	fmstat
  5d2e38:	1a000106 	bne	5d3258 <_ZN7DayTime15UpdateSkyEntityEPN6glitch5scene13CSceneManagerEP11MyBillboardPNS1_10ISceneNodeERKN5boost13intrusive_ptrINS1_19CBillboardSceneNodeEEES7_+0xb8c>
  5d2e3c:	eef77a00 	fconsts	s15, #112
  5d2e40:	eec77a87 	fdivs	s15, s15, s14
  5d2e44:	ee288a27 	fmuls	s16, s16, s15
  5d2e48:	ee688aa7 	fmuls	s17, s17, s15
  5d2e4c:	ee299a27 	fmuls	s18, s18, s15
  5d2e50:	eaffff07 	b	5d2a74 <_ZN7DayTime15UpdateSkyEntityEPN6glitch5scene13CSceneManagerEP11MyBillboardPNS1_10ISceneNodeERKN5boost13intrusive_ptrINS1_19CBillboardSceneNodeEEES7_+0x3a8>
  5d2e54:	e1a0000a 	mov	r0, sl
  5d2e58:	e7983009 	ldr	r3, [r8, r9]
  5d2e5c:	e1a0e00f 	mov	lr, pc
  5d2e60:	e593f008 	ldr	pc, [r3, #8]
  5d2e64:	e7983009 	ldr	r3, [r8, r9]
  5d2e68:	e1a0000a 	mov	r0, sl
  5d2e6c:	e1a0e00f 	mov	lr, pc
  5d2e70:	e593f004 	ldr	pc, [r3, #4]
  5d2e74:	eafffec2 	b	5d2984 <_ZN7DayTime15UpdateSkyEntityEPN6glitch5scene13CSceneManagerEP11MyBillboardPNS1_10ISceneNodeERKN5boost13intrusive_ptrINS1_19CBillboardSceneNodeEEES7_+0x2b8>
  5d2e78:	e51f33d0 	ldr	r3, [pc, #-976]	; 5d2ab0 <_ZN7DayTime15UpdateSkyEntityEPN6glitch5scene13CSceneManagerEP11MyBillboardPNS1_10ISceneNodeERKN5boost13intrusive_ptrINS1_19CBillboardSceneNodeEEES7_+0x3e4>
  5d2e7c:	e594a0d8 	ldr	sl, [r4, #216]
  5d2e80:	e79f8003 	ldr	r8, [pc, r3]
  5d2e84:	e1a00008 	mov	r0, r8
  5d2e88:	ebf86cda 	bl	3ee1f8 <_ZN5World13GetObjectRootEv>
  5d2e8c:	e15a0000 	cmp	sl, r0
  5d2e90:	0a000015 	beq	5d2eec <_ZN7DayTime15UpdateSkyEntityEPN6glitch5scene13CSceneManagerEP11MyBillboardPNS1_10ISceneNodeERKN5boost13intrusive_ptrINS1_19CBillboardSceneNodeEEES7_+0x820>
  5d2e94:	e5943000 	ldr	r3, [r4]
  5d2e98:	e1a00004 	mov	r0, r4
  5d2e9c:	e1a0e00f 	mov	lr, pc
  5d2ea0:	e593f07c 	ldr	pc, [r3, #124]
  5d2ea4:	e1a00008 	mov	r0, r8
  5d2ea8:	ebf86cd2 	bl	3ee1f8 <_ZN5World13GetObjectRootEv>
  5d2eac:	e5943000 	ldr	r3, [r4]
  5d2eb0:	e28d8f6a 	add	r8, sp, #424	; 0x1a8
  5d2eb4:	e3a01001 	mov	r1, #1	; 0x1
  5d2eb8:	e5902000 	ldr	r2, [r0]
  5d2ebc:	e1a0a000 	mov	sl, r0
  5d2ec0:	e592b070 	ldr	fp, [r2, #112]
  5d2ec4:	e528400c 	str	r4, [r8, #-12]!
  5d2ec8:	e513000c 	ldr	r0, [r3, #-12]
  5d2ecc:	e2800004 	add	r0, r0, #4	; 0x4
  5d2ed0:	e0840000 	add	r0, r4, r0
  5d2ed4:	ebf6cf59 	bl	386c40 <__aeabi_uwrite8+0x610>
  5d2ed8:	e1a0000a 	mov	r0, sl
  5d2edc:	e1a01008 	mov	r1, r8
  5d2ee0:	e12fff3b 	blx	fp
  5d2ee4:	e1a00008 	mov	r0, r8
  5d2ee8:	ebf88774 	bl	3f4cc0 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEED1Ev>
  5d2eec:	e1a00009 	mov	r0, r9
  5d2ef0:	e2855004 	add	r5, r5, #4	; 0x4
  5d2ef4:	e58d5010 	str	r5, [sp, #16]
  5d2ef8:	eb0015a6 	bl	5d8598 <_ZNK5boost13intrusive_ptrIN6glitch5scene19CBillboardSceneNodeEEptEv>
  5d2efc:	e28d5f53 	add	r5, sp, #332	; 0x14c
  5d2f00:	e59d1010 	ldr	r1, [sp, #16]
  5d2f04:	e28d2e11 	add	r2, sp, #272	; 0x110
  5d2f08:	e28dbf47 	add	fp, sp, #284	; 0x11c
  5d2f0c:	e28d9f65 	add	r9, sp, #404	; 0x194
  5d2f10:	e5903004 	ldr	r3, [r0, #4]
  5d2f14:	e280a004 	add	sl, r0, #4	; 0x4
  5d2f18:	e1a00005 	mov	r0, r5
  5d2f1c:	e58d2014 	str	r2, [sp, #20]
  5d2f20:	e28d2d05 	add	r2, sp, #320	; 0x140
  5d2f24:	e58d2018 	str	r2, [sp, #24]
  5d2f28:	e59380a8 	ldr	r8, [r3, #168]
  5d2f2c:	eb03166b 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  5d2f30:	e1a01005 	mov	r1, r5
  5d2f34:	e1a0000a 	mov	r0, sl
  5d2f38:	e12fff38 	blx	r8
  5d2f3c:	e28d30f8 	add	r3, sp, #248	; 0xf8
  5d2f40:	e58d301c 	str	r3, [sp, #28]
  5d2f44:	ebfcb996 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  5d2f48:	ebfcc41a 	bl	503fb8 <_ZNK13CameraManager9getCameraEv>
  5d2f4c:	e28d20d4 	add	r2, sp, #212	; 0xd4
  5d2f50:	e28d30c8 	add	r3, sp, #200	; 0xc8
  5d2f54:	e58d2020 	str	r2, [sp, #32]
  5d2f58:	e58d3024 	str	r3, [sp, #36]
  5d2f5c:	e28d20bc 	add	r2, sp, #188	; 0xbc
  5d2f60:	e28d30b0 	add	r3, sp, #176	; 0xb0
  5d2f64:	e58d2028 	str	r2, [sp, #40]
  5d2f68:	e58d302c 	str	r3, [sp, #44]
  5d2f6c:	e28d2e19 	add	r2, sp, #400	; 0x190
  5d2f70:	e28d30a4 	add	r3, sp, #164	; 0xa4
  5d2f74:	e58d2008 	str	r2, [sp, #8]
  5d2f78:	e58d3030 	str	r3, [sp, #48]
  5d2f7c:	e28d2098 	add	r2, sp, #152	; 0x98
  5d2f80:	e28d3f63 	add	r3, sp, #396	; 0x18c
  5d2f84:	e58d2034 	str	r2, [sp, #52]
  5d2f88:	e58d300c 	str	r3, [sp, #12]
  5d2f8c:	e28d208c 	add	r2, sp, #140	; 0x8c
  5d2f90:	e28d3080 	add	r3, sp, #128	; 0x80
  5d2f94:	e58d2038 	str	r2, [sp, #56]
  5d2f98:	e58d303c 	str	r3, [sp, #60]
  5d2f9c:	e28d8f66 	add	r8, sp, #408	; 0x198
  5d2fa0:	e28d5074 	add	r5, sp, #116	; 0x74
  5d2fa4:	e5903000 	ldr	r3, [r0]
  5d2fa8:	e1a0e00f 	mov	lr, pc
  5d2fac:	e593f104 	ldr	pc, [r3, #260]
  5d2fb0:	e1a0a000 	mov	sl, r0
  5d2fb4:	ebfcb97a 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  5d2fb8:	ebfcc3fe 	bl	503fb8 <_ZNK13CameraManager9getCameraEv>
  5d2fbc:	e1a01000 	mov	r1, r0
  5d2fc0:	e28d0f4d 	add	r0, sp, #308	; 0x134
  5d2fc4:	eb031645 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  5d2fc8:	edda7a00 	flds	s15, [sl]
  5d2fcc:	ed9d7a4d 	flds	s14, [sp, #308]
  5d2fd0:	ee377ac7 	fsubs	s14, s15, s14
  5d2fd4:	edcd7a4a 	fsts	s15, [sp, #296]
  5d2fd8:	ed9d6a4e 	flds	s12, [sp, #312]
  5d2fdc:	edda7a01 	flds	s15, [sl, #4]
  5d2fe0:	edcd7a4b 	fsts	s15, [sp, #300]
  5d2fe4:	edda6a02 	flds	s13, [sl, #8]
  5d2fe8:	e28d0f4a 	add	r0, sp, #296	; 0x128
  5d2fec:	ee777ac6 	fsubs	s15, s15, s12
  5d2ff0:	ed8d7a4a 	fsts	s14, [sp, #296]
  5d2ff4:	ed9d7a4f 	flds	s14, [sp, #316]
  5d2ff8:	ee367ac7 	fsubs	s14, s13, s14
  5d2ffc:	edcd7a4b 	fsts	s15, [sp, #300]
  5d3000:	ed8d7a4c 	fsts	s14, [sp, #304]
  5d3004:	ebf885f3 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  5d3008:	eddf7acc 	flds	s15, [pc, #816]
  5d300c:	e1a01006 	mov	r1, r6
  5d3010:	ed907a00 	flds	s14, [r0]
  5d3014:	ee276a27 	fmuls	s12, s14, s15
  5d3018:	ed8d7a50 	fsts	s14, [sp, #320]
  5d301c:	ed907a01 	flds	s14, [r0, #4]
  5d3020:	ed8d7a51 	fsts	s14, [sp, #324]
  5d3024:	edd06a02 	flds	s13, [r0, #8]
  5d3028:	e5943000 	ldr	r3, [r4]
  5d302c:	e1a0000b 	mov	r0, fp
  5d3030:	ee666aa7 	fmuls	s13, s13, s15
  5d3034:	ed8d6a50 	fsts	s12, [sp, #320]
  5d3038:	ee677a27 	fmuls	s15, s14, s15
  5d303c:	edcd6a52 	fsts	s13, [sp, #328]
  5d3040:	edcd7a51 	fsts	s15, [sp, #324]
  5d3044:	e593a0a8 	ldr	sl, [r3, #168]
  5d3048:	eb031624 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  5d304c:	e59d2018 	ldr	r2, [sp, #24]
  5d3050:	e1a0100b 	mov	r1, fp
  5d3054:	e59d0014 	ldr	r0, [sp, #20]
  5d3058:	ebf885ce 	bl	3f4798 <_ZNK6glitch4core8vector3dIfEplERKS2_>
  5d305c:	e1a00004 	mov	r0, r4
  5d3060:	e59d1014 	ldr	r1, [sp, #20]
  5d3064:	e12fff3a 	blx	sl
  5d3068:	e59d1010 	ldr	r1, [sp, #16]
  5d306c:	e28d0f41 	add	r0, sp, #260	; 0x104
  5d3070:	eb03161a 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  5d3074:	e1a01006 	mov	r1, r6
  5d3078:	e59d001c 	ldr	r0, [sp, #28]
  5d307c:	eb031617 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  5d3080:	e59d101c 	ldr	r1, [sp, #28]
  5d3084:	e59d2018 	ldr	r2, [sp, #24]
  5d3088:	e28d00ec 	add	r0, sp, #236	; 0xec
  5d308c:	ebf885c1 	bl	3f4798 <_ZNK6glitch4core8vector3dIfEplERKS2_>
  5d3090:	ed9d7a41 	flds	s14, [sp, #260]
  5d3094:	eddd7a3b 	flds	s15, [sp, #236]
  5d3098:	ee777a67 	fsubs	s15, s14, s15
  5d309c:	eddd6a42 	flds	s13, [sp, #264]
  5d30a0:	ed9d7a3c 	flds	s14, [sp, #240]
  5d30a4:	e28d00e0 	add	r0, sp, #224	; 0xe0
  5d30a8:	ee367ac7 	fsubs	s14, s13, s14
  5d30ac:	edcd7a38 	fsts	s15, [sp, #224]
  5d30b0:	eddd6a43 	flds	s13, [sp, #268]
  5d30b4:	eddd7a3d 	flds	s15, [sp, #244]
  5d30b8:	ee767ae7 	fsubs	s15, s13, s15
  5d30bc:	ed8d7a39 	fsts	s14, [sp, #228]
  5d30c0:	edcd7a3a 	fsts	s15, [sp, #232]
  5d30c4:	ebf885c3 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  5d30c8:	e59f2274 	ldr	r2, [pc, #628]	; 5d3344 <_ZN7DayTime15UpdateSkyEntityEPN6glitch5scene13CSceneManagerEP11MyBillboardPNS1_10ISceneNodeERKN5boost13intrusive_ptrINS1_19CBillboardSceneNodeEEES7_+0xc78>
  5d30cc:	e1a01004 	mov	r1, r4
  5d30d0:	e08f2002 	add	r2, pc, r2
  5d30d4:	e1a03000 	mov	r3, r0
  5d30d8:	e1a00008 	mov	r0, r8
  5d30dc:	edd37a00 	flds	s15, [r3]
  5d30e0:	edcd7a1d 	fsts	s15, [sp, #116]
  5d30e4:	edd37a01 	flds	s15, [r3, #4]
  5d30e8:	edcd7a1e 	fsts	s15, [sp, #120]
  5d30ec:	edd37a02 	flds	s15, [r3, #8]
  5d30f0:	edcd7a1f 	fsts	s15, [sp, #124]
  5d30f4:	eb031631 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  5d30f8:	e1a00008 	mov	r0, r8
  5d30fc:	ebf886dd 	bl	3f4c78 <_ZNK5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEptEv>
  5d3100:	e1a01005 	mov	r1, r5
  5d3104:	e59720ac 	ldr	r2, [r7, #172]
  5d3108:	e1a06000 	mov	r6, r0
  5d310c:	e59d0020 	ldr	r0, [sp, #32]
  5d3110:	e5963000 	ldr	r3, [r6]
  5d3114:	e593a0a8 	ldr	sl, [r3, #168]
  5d3118:	ebf885c7 	bl	3f483c <_ZNK6glitch4core8vector3dIfEmlEf>
  5d311c:	e59d2020 	ldr	r2, [sp, #32]
  5d3120:	e1a01005 	mov	r1, r5
  5d3124:	e59d0024 	ldr	r0, [sp, #36]
  5d3128:	ebf8859a 	bl	3f4798 <_ZNK6glitch4core8vector3dIfEplERKS2_>
  5d312c:	e59d1024 	ldr	r1, [sp, #36]
  5d3130:	e1a00006 	mov	r0, r6
  5d3134:	e12fff3a 	blx	sl
  5d3138:	e1a00008 	mov	r0, r8
  5d313c:	ebf886df 	bl	3f4cc0 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEED1Ev>
  5d3140:	e59f2200 	ldr	r2, [pc, #512]	; 5d3348 <_ZN7DayTime15UpdateSkyEntityEPN6glitch5scene13CSceneManagerEP11MyBillboardPNS1_10ISceneNodeERKN5boost13intrusive_ptrINS1_19CBillboardSceneNodeEEES7_+0xc7c>
  5d3144:	e1a01004 	mov	r1, r4
  5d3148:	e1a00009 	mov	r0, r9
  5d314c:	e08f2002 	add	r2, pc, r2
  5d3150:	eb03161a 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  5d3154:	e1a00009 	mov	r0, r9
  5d3158:	ebf886c6 	bl	3f4c78 <_ZNK5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEptEv>
  5d315c:	e1a01005 	mov	r1, r5
  5d3160:	e59720b0 	ldr	r2, [r7, #176]
  5d3164:	e1a06000 	mov	r6, r0
  5d3168:	e59d0028 	ldr	r0, [sp, #40]
  5d316c:	e5963000 	ldr	r3, [r6]
  5d3170:	e59380a8 	ldr	r8, [r3, #168]
  5d3174:	ebf885b0 	bl	3f483c <_ZNK6glitch4core8vector3dIfEmlEf>
  5d3178:	e59d2028 	ldr	r2, [sp, #40]
  5d317c:	e1a01005 	mov	r1, r5
  5d3180:	e59d002c 	ldr	r0, [sp, #44]
  5d3184:	ebf88583 	bl	3f4798 <_ZNK6glitch4core8vector3dIfEplERKS2_>
  5d3188:	e59d102c 	ldr	r1, [sp, #44]
  5d318c:	e1a00006 	mov	r0, r6
  5d3190:	e12fff38 	blx	r8
  5d3194:	e1a00009 	mov	r0, r9
  5d3198:	ebf886c8 	bl	3f4cc0 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEED1Ev>
  5d319c:	e59f21a8 	ldr	r2, [pc, #424]	; 5d334c <_ZN7DayTime15UpdateSkyEntityEPN6glitch5scene13CSceneManagerEP11MyBillboardPNS1_10ISceneNodeERKN5boost13intrusive_ptrINS1_19CBillboardSceneNodeEEES7_+0xc80>
  5d31a0:	e1a01004 	mov	r1, r4
  5d31a4:	e59d0008 	ldr	r0, [sp, #8]
  5d31a8:	e08f2002 	add	r2, pc, r2
  5d31ac:	eb031603 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  5d31b0:	e59d0008 	ldr	r0, [sp, #8]
  5d31b4:	ebf886af 	bl	3f4c78 <_ZNK5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEptEv>
  5d31b8:	e1a01005 	mov	r1, r5
  5d31bc:	e59720b4 	ldr	r2, [r7, #180]
  5d31c0:	e1a06000 	mov	r6, r0
  5d31c4:	e59d0030 	ldr	r0, [sp, #48]
  5d31c8:	e5963000 	ldr	r3, [r6]
  5d31cc:	e59380a8 	ldr	r8, [r3, #168]
  5d31d0:	ebf88599 	bl	3f483c <_ZNK6glitch4core8vector3dIfEmlEf>
  5d31d4:	e59d2030 	ldr	r2, [sp, #48]
  5d31d8:	e1a01005 	mov	r1, r5
  5d31dc:	e59d0034 	ldr	r0, [sp, #52]
  5d31e0:	ebf8856c 	bl	3f4798 <_ZNK6glitch4core8vector3dIfEplERKS2_>
  5d31e4:	e59d1034 	ldr	r1, [sp, #52]
  5d31e8:	e1a00006 	mov	r0, r6
  5d31ec:	e12fff38 	blx	r8
  5d31f0:	e59d0008 	ldr	r0, [sp, #8]
  5d31f4:	ebf886b1 	bl	3f4cc0 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEED1Ev>
  5d31f8:	e59f2150 	ldr	r2, [pc, #336]	; 5d3350 <_ZN7DayTime15UpdateSkyEntityEPN6glitch5scene13CSceneManagerEP11MyBillboardPNS1_10ISceneNodeERKN5boost13intrusive_ptrINS1_19CBillboardSceneNodeEEES7_+0xc84>
  5d31fc:	e1a01004 	mov	r1, r4
  5d3200:	e59d000c 	ldr	r0, [sp, #12]
  5d3204:	e08f2002 	add	r2, pc, r2
  5d3208:	eb0315ec 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  5d320c:	e59d000c 	ldr	r0, [sp, #12]
  5d3210:	ebf88698 	bl	3f4c78 <_ZNK5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEptEv>
  5d3214:	e59720b8 	ldr	r2, [r7, #184]
  5d3218:	e1a01005 	mov	r1, r5
  5d321c:	e1a04000 	mov	r4, r0
  5d3220:	e59d0038 	ldr	r0, [sp, #56]
  5d3224:	e5943000 	ldr	r3, [r4]
  5d3228:	e59360a8 	ldr	r6, [r3, #168]
  5d322c:	ebf88582 	bl	3f483c <_ZNK6glitch4core8vector3dIfEmlEf>
  5d3230:	e59d2038 	ldr	r2, [sp, #56]
  5d3234:	e1a01005 	mov	r1, r5
  5d3238:	e59d003c 	ldr	r0, [sp, #60]
  5d323c:	ebf88555 	bl	3f4798 <_ZNK6glitch4core8vector3dIfEplERKS2_>
  5d3240:	e1a00004 	mov	r0, r4
  5d3244:	e59d103c 	ldr	r1, [sp, #60]
  5d3248:	e12fff36 	blx	r6
  5d324c:	e59d000c 	ldr	r0, [sp, #12]
  5d3250:	ebf8869a 	bl	3f4cc0 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEED1Ev>
  5d3254:	eafffeaf 	b	5d2d18 <_ZN7DayTime15UpdateSkyEntityEPN6glitch5scene13CSceneManagerEP11MyBillboardPNS1_10ISceneNodeERKN5boost13intrusive_ptrINS1_19CBillboardSceneNodeEEES7_+0x64c>
  5d3258:	ee170a90 	fmrs	r0, s15
  5d325c:	ebf67571 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  5d3260:	ee070a10 	fmsr	s14, r0
  5d3264:	eafffef4 	b	5d2e3c <_ZN7DayTime15UpdateSkyEntityEPN6glitch5scene13CSceneManagerEP11MyBillboardPNS1_10ISceneNodeERKN5boost13intrusive_ptrINS1_19CBillboardSceneNodeEEES7_+0x770>
  5d3268:	ee170a90 	fmrs	r0, s15
  5d326c:	ebf6756d 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  5d3270:	ee070a10 	fmsr	s14, r0
  5d3274:	eafffee6 	b	5d2e14 <_ZN7DayTime15UpdateSkyEntityEPN6glitch5scene13CSceneManagerEP11MyBillboardPNS1_10ISceneNodeERKN5boost13intrusive_ptrINS1_19CBillboardSceneNodeEEES7_+0x748>
  5d3278:	e59f00d4 	ldr	r0, [pc, #212]	; 5d3354 <_ZN7DayTime15UpdateSkyEntityEPN6glitch5scene13CSceneManagerEP11MyBillboardPNS1_10ISceneNodeERKN5boost13intrusive_ptrINS1_19CBillboardSceneNodeEEES7_+0xc88>
  5d327c:	e3a010a6 	mov	r1, #166	; 0xa6
  5d3280:	e59f20d0 	ldr	r2, [pc, #208]	; 5d3358 <_ZN7DayTime15UpdateSkyEntityEPN6glitch5scene13CSceneManagerEP11MyBillboardPNS1_10ISceneNodeERKN5boost13intrusive_ptrINS1_19CBillboardSceneNodeEEES7_+0xc8c>
  5d3284:	e59f30d0 	ldr	r3, [pc, #208]	; 5d335c <_ZN7DayTime15UpdateSkyEntityEPN6glitch5scene13CSceneManagerEP11MyBillboardPNS1_10ISceneNodeERKN5boost13intrusive_ptrINS1_19CBillboardSceneNodeEEES7_+0xc90>
  5d3288:	e08f0000 	add	r0, pc, r0
  5d328c:	e08f2002 	add	r2, pc, r2
  5d3290:	e08f3003 	add	r3, pc, r3
  5d3294:	ebf67839 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5d3298:	e59d017c 	ldr	r0, [sp, #380]
  5d329c:	eafffe56 	b	5d2bfc <_ZN7DayTime15UpdateSkyEntityEPN6glitch5scene13CSceneManagerEP11MyBillboardPNS1_10ISceneNodeERKN5boost13intrusive_ptrINS1_19CBillboardSceneNodeEEES7_+0x530>
  5d32a0:	e59f00b8 	ldr	r0, [pc, #184]	; 5d3360 <_ZN7DayTime15UpdateSkyEntityEPN6glitch5scene13CSceneManagerEP11MyBillboardPNS1_10ISceneNodeERKN5boost13intrusive_ptrINS1_19CBillboardSceneNodeEEES7_+0xc94>
  5d32a4:	e3a010a6 	mov	r1, #166	; 0xa6
  5d32a8:	e59f20b4 	ldr	r2, [pc, #180]	; 5d3364 <_ZN7DayTime15UpdateSkyEntityEPN6glitch5scene13CSceneManagerEP11MyBillboardPNS1_10ISceneNodeERKN5boost13intrusive_ptrINS1_19CBillboardSceneNodeEEES7_+0xc98>
  5d32ac:	e59f30b4 	ldr	r3, [pc, #180]	; 5d3368 <_ZN7DayTime15UpdateSkyEntityEPN6glitch5scene13CSceneManagerEP11MyBillboardPNS1_10ISceneNodeERKN5boost13intrusive_ptrINS1_19CBillboardSceneNodeEEES7_+0xc9c>
  5d32b0:	e08f0000 	add	r0, pc, r0
  5d32b4:	e08f2002 	add	r2, pc, r2
  5d32b8:	e08f3003 	add	r3, pc, r3
  5d32bc:	ebf6782f 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5d32c0:	e59d0178 	ldr	r0, [sp, #376]
  5d32c4:	eafffe75 	b	5d2ca0 <_ZN7DayTime15UpdateSkyEntityEPN6glitch5scene13CSceneManagerEP11MyBillboardPNS1_10ISceneNodeERKN5boost13intrusive_ptrINS1_19CBillboardSceneNodeEEES7_+0x5d4>
  5d32c8:	e59f009c 	ldr	r0, [pc, #156]	; 5d336c <_ZN7DayTime15UpdateSkyEntityEPN6glitch5scene13CSceneManagerEP11MyBillboardPNS1_10ISceneNodeERKN5boost13intrusive_ptrINS1_19CBillboardSceneNodeEEES7_+0xca0>
  5d32cc:	e3a010a6 	mov	r1, #166	; 0xa6
  5d32d0:	e59f2098 	ldr	r2, [pc, #152]	; 5d3370 <_ZN7DayTime15UpdateSkyEntityEPN6glitch5scene13CSceneManagerEP11MyBillboardPNS1_10ISceneNodeERKN5boost13intrusive_ptrINS1_19CBillboardSceneNodeEEES7_+0xca4>
  5d32d4:	e59f3098 	ldr	r3, [pc, #152]	; 5d3374 <_ZN7DayTime15UpdateSkyEntityEPN6glitch5scene13CSceneManagerEP11MyBillboardPNS1_10ISceneNodeERKN5boost13intrusive_ptrINS1_19CBillboardSceneNodeEEES7_+0xca8>
  5d32d8:	e08f0000 	add	r0, pc, r0
  5d32dc:	e08f2002 	add	r2, pc, r2
  5d32e0:	e08f3003 	add	r3, pc, r3
  5d32e4:	ebf67825 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5d32e8:	e59d0180 	ldr	r0, [sp, #384]
  5d32ec:	eafffe19 	b	5d2b58 <_ZN7DayTime15UpdateSkyEntityEPN6glitch5scene13CSceneManagerEP11MyBillboardPNS1_10ISceneNodeERKN5boost13intrusive_ptrINS1_19CBillboardSceneNodeEEES7_+0x48c>
  5d32f0:	e59f0080 	ldr	r0, [pc, #128]	; 5d3378 <_ZN7DayTime15UpdateSkyEntityEPN6glitch5scene13CSceneManagerEP11MyBillboardPNS1_10ISceneNodeERKN5boost13intrusive_ptrINS1_19CBillboardSceneNodeEEES7_+0xcac>
  5d32f4:	e3a010a6 	mov	r1, #166	; 0xa6
  5d32f8:	e59f207c 	ldr	r2, [pc, #124]	; 5d337c <_ZN7DayTime15UpdateSkyEntityEPN6glitch5scene13CSceneManagerEP11MyBillboardPNS1_10ISceneNodeERKN5boost13intrusive_ptrINS1_19CBillboardSceneNodeEEES7_+0xcb0>
  5d32fc:	e59f307c 	ldr	r3, [pc, #124]	; 5d3380 <_ZN7DayTime15UpdateSkyEntityEPN6glitch5scene13CSceneManagerEP11MyBillboardPNS1_10ISceneNodeERKN5boost13intrusive_ptrINS1_19CBillboardSceneNodeEEES7_+0xcb4>
  5d3300:	e08f0000 	add	r0, pc, r0
  5d3304:	e08f2002 	add	r2, pc, r2
  5d3308:	e08f3003 	add	r3, pc, r3
  5d330c:	ebf6781b 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5d3310:	e59d0184 	ldr	r0, [sp, #388]
  5d3314:	eafffde6 	b	5d2ab4 <_ZN7DayTime15UpdateSkyEntityEPN6glitch5scene13CSceneManagerEP11MyBillboardPNS1_10ISceneNodeERKN5boost13intrusive_ptrINS1_19CBillboardSceneNodeEEES7_+0x3e8>
  5d3318:	e59f0064 	ldr	r0, [pc, #100]	; 5d3384 <_ZN7DayTime15UpdateSkyEntityEPN6glitch5scene13CSceneManagerEP11MyBillboardPNS1_10ISceneNodeERKN5boost13intrusive_ptrINS1_19CBillboardSceneNodeEEES7_+0xcb8>
  5d331c:	e3a010a6 	mov	r1, #166	; 0xa6
  5d3320:	e59f2060 	ldr	r2, [pc, #96]	; 5d3388 <_ZN7DayTime15UpdateSkyEntityEPN6glitch5scene13CSceneManagerEP11MyBillboardPNS1_10ISceneNodeERKN5boost13intrusive_ptrINS1_19CBillboardSceneNodeEEES7_+0xcbc>
  5d3324:	e59f3060 	ldr	r3, [pc, #96]	; 5d338c <_ZN7DayTime15UpdateSkyEntityEPN6glitch5scene13CSceneManagerEP11MyBillboardPNS1_10ISceneNodeERKN5boost13intrusive_ptrINS1_19CBillboardSceneNodeEEES7_+0xcc0>
  5d3328:	e08f0000 	add	r0, pc, r0
  5d332c:	e08f2002 	add	r2, pc, r2
  5d3330:	e08f3003 	add	r3, pc, r3
  5d3334:	ebf67811 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5d3338:	e59a10d8 	ldr	r1, [sl, #216]
  5d333c:	eafffd40 	b	5d2844 <_ZN7DayTime15UpdateSkyEntityEPN6glitch5scene13CSceneManagerEP11MyBillboardPNS1_10ISceneNodeERKN5boost13intrusive_ptrINS1_19CBillboardSceneNodeEEES7_+0x178>
  5d3340:	44bb8000 	.word	0x44bb8000
  5d3344:	0077f84c 	.word	0x0077f84c
  5d3348:	0077f7e4 	.word	0x0077f7e4
  5d334c:	0077f79c 	.word	0x0077f79c
  5d3350:	0077f754 	.word	0x0077f754
  5d3354:	00756b0c 	.word	0x00756b0c
  5d3358:	0077f1b0 	.word	0x0077f1b0
  5d335c:	00756b40 	.word	0x00756b40
  5d3360:	00756ae4 	.word	0x00756ae4
  5d3364:	0077f188 	.word	0x0077f188
  5d3368:	00756b18 	.word	0x00756b18
  5d336c:	00756abc 	.word	0x00756abc
  5d3370:	0077f160 	.word	0x0077f160
  5d3374:	00756af0 	.word	0x00756af0
  5d3378:	00756a94 	.word	0x00756a94
  5d337c:	0077f138 	.word	0x0077f138
  5d3380:	00756ac8 	.word	0x00756ac8
  5d3384:	00756a6c 	.word	0x00756a6c
  5d3388:	0077f45c 	.word	0x0077f45c
  5d338c:	00756aa0 	.word	0x00756aa0
