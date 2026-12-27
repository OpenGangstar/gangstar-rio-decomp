/* _ZN4Boat10stepPhysicEv
 * Boat::stepPhysic()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23821
 * Address: 0x004db698  Size: 0xa7c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Boat; source candidate from embedded path
 * Source file candidate: Boat.cpp
 * Section: .text
 * Alias symbol indices: 23821
 * Status: analysis listing
 */

004db698 <_ZN4Boat10stepPhysicEv>:
  4db698:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  4db69c:	ed2d8b0c 	vstmdb	sp!, {d8-d13}
  4db6a0:	e5903024 	ldr	r3, [r0, #36]
  4db6a4:	e59052e0 	ldr	r5, [r0, #736]
  4db6a8:	e24dd07c 	sub	sp, sp, #124	; 0x7c
  4db6ac:	e59fa454 	ldr	sl, [pc, #1108]	; 4dbb08 <_ZN4Boat10stepPhysicEv+0x470>
  4db6b0:	e3530000 	cmp	r3, #0	; 0x0
  4db6b4:	e1a04000 	mov	r4, r0
  4db6b8:	e2858050 	add	r8, r5, #80	; 0x50
  4db6bc:	e08fa00a 	add	sl, pc, sl
  4db6c0:	e28560a0 	add	r6, r5, #160	; 0xa0
  4db6c4:	e28570f0 	add	r7, r5, #240	; 0xf0
  4db6c8:	0a00026d 	beq	4dc084 <_ZN4Boat10stepPhysicEv+0x9ec>
  4db6cc:	e1a00003 	mov	r0, r3
  4db6d0:	e5933000 	ldr	r3, [r3]
  4db6d4:	e1a0e00f 	mov	lr, pc
  4db6d8:	e593f050 	ldr	pc, [r3, #80]
  4db6dc:	ed946a5f 	flds	s12, [r4, #380]
  4db6e0:	edd46a5e 	flds	s13, [r4, #376]
  4db6e4:	ed947a60 	flds	s14, [r4, #384]
  4db6e8:	edd44ab7 	flds	s9, [r4, #732]
  4db6ec:	e5943184 	ldr	r3, [r4, #388]
  4db6f0:	eddf5afd 	flds	s11, [pc, #1012]
  4db6f4:	edd07a04 	flds	s15, [r0, #16]
  4db6f8:	ee667a27 	fmuls	s15, s12, s15
  4db6fc:	ed904a00 	flds	s8, [r0]
  4db700:	ed905a08 	flds	s10, [r0, #32]
  4db704:	ee467a84 	fmacs	s15, s13, s8
  4db708:	ee477a05 	fmacs	s15, s14, s10
  4db70c:	edc47a45 	fsts	s15, [r4, #276]
  4db710:	edd07a05 	flds	s15, [r0, #20]
  4db714:	ee667a27 	fmuls	s15, s12, s15
  4db718:	ed904a01 	flds	s8, [r0, #4]
  4db71c:	ed905a09 	flds	s10, [r0, #36]
  4db720:	ee467a84 	fmacs	s15, s13, s8
  4db724:	ee477a05 	fmacs	s15, s14, s10
  4db728:	edc47a46 	fsts	s15, [r4, #280]
  4db72c:	edd07a06 	flds	s15, [r0, #24]
  4db730:	ee667a27 	fmuls	s15, s12, s15
  4db734:	ed905a02 	flds	s10, [r0, #8]
  4db738:	ed906a0a 	flds	s12, [r0, #40]
  4db73c:	ee467a85 	fmacs	s15, s13, s10
  4db740:	ee477a06 	fmacs	s15, s14, s12
  4db744:	edc47a47 	fsts	s15, [r4, #284]
  4db748:	ed987a05 	flds	s14, [r8, #20]
  4db74c:	ed955a05 	flds	s10, [r5, #20]
  4db750:	ee355a07 	fadds	s10, s10, s14
  4db754:	ed964a05 	flds	s8, [r6, #20]
  4db758:	edd76a05 	flds	s13, [r7, #20]
  4db75c:	ed936a03 	flds	s12, [r3, #12]
  4db760:	ed937a04 	flds	s14, [r3, #16]
  4db764:	ee355a04 	fadds	s10, s10, s8
  4db768:	ee355a26 	fadds	s10, s10, s13
  4db76c:	eef86ae4 	fsitos	s13, s9
  4db770:	eec56a26 	fdivs	s13, s10, s13
  4db774:	ee266a25 	fmuls	s12, s12, s11
  4db778:	ee277a25 	fmuls	s14, s14, s11
  4db77c:	ed8d6a1b 	fsts	s12, [sp, #108]
  4db780:	ee767ae7 	fsubs	s15, s13, s15
  4db784:	ed8d7a1c 	fsts	s14, [sp, #112]
  4db788:	edcd7a1d 	fsts	s15, [sp, #116]
  4db78c:	eef67a00 	fconsts	s15, #96
  4db790:	edd74a03 	flds	s9, [r7, #12]
  4db794:	edd75a04 	flds	s11, [r7, #16]
  4db798:	edd61a03 	flds	s3, [r6, #12]
  4db79c:	edd62a04 	flds	s5, [r6, #16]
  4db7a0:	ed984a03 	flds	s8, [r8, #12]
  4db7a4:	ed985a04 	flds	s10, [r8, #16]
  4db7a8:	ed951a03 	flds	s2, [r5, #12]
  4db7ac:	ed952a04 	flds	s4, [r5, #16]
  4db7b0:	edd76a05 	flds	s13, [r7, #20]
  4db7b4:	edd63a05 	flds	s7, [r6, #20]
  4db7b8:	ed986a05 	flds	s12, [r8, #20]
  4db7bc:	ed953a05 	flds	s6, [r5, #20]
  4db7c0:	ee740aa1 	fadds	s1, s9, s3
  4db7c4:	ee357aa2 	fadds	s14, s11, s5
  4db7c8:	ee609aa7 	fmuls	s19, s1, s15
  4db7cc:	ee279a27 	fmuls	s18, s14, s15
  4db7d0:	ee740a01 	fadds	s1, s8, s2
  4db7d4:	ee357a02 	fadds	s14, s10, s4
  4db7d8:	ee509aa7 	fmscs	s19, s1, s15
  4db7dc:	ee179a27 	fmscs	s18, s14, s15
  4db7e0:	ee367aa3 	fadds	s14, s13, s7
  4db7e4:	ee27aa27 	fmuls	s20, s14, s15
  4db7e8:	ee367a03 	fadds	s14, s12, s6
  4db7ec:	ee29baa9 	fmuls	s22, s19, s19
  4db7f0:	ee69ba09 	fmuls	s23, s18, s18
  4db7f4:	ee17aa27 	fmscs	s20, s14, s15
  4db7f8:	ee3b7a2b 	fadds	s14, s22, s23
  4db7fc:	ee0a7a0a 	fmacs	s14, s20, s20
  4db800:	ee711a21 	fadds	s3, s2, s3
  4db804:	ee722a22 	fadds	s5, s4, s5
  4db808:	ee733a23 	fadds	s7, s6, s7
  4db80c:	ee618aa7 	fmuls	s17, s3, s15
  4db810:	ee228aa7 	fmuls	s16, s5, s15
  4db814:	ee63aaa7 	fmuls	s21, s7, s15
  4db818:	ee744a24 	fadds	s9, s8, s9
  4db81c:	ee755a25 	fadds	s11, s10, s11
  4db820:	ee766a26 	fadds	s13, s12, s13
  4db824:	eeb57a40 	fcmpzs	s14
  4db828:	ee56aaa7 	fmscs	s21, s13, s15
  4db82c:	eef1fa10 	fmstat
  4db830:	ee548aa7 	fmscs	s17, s9, s15
  4db834:	ee158aa7 	fmscs	s16, s11, s15
  4db838:	1a000199 	bne	4dbea4 <_ZN4Boat10stepPhysicEv+0x80c>
  4db83c:	ee28caa8 	fmuls	s24, s17, s17
  4db840:	ee68ca08 	fmuls	s25, s16, s16
  4db844:	ee7c7a2c 	fadds	s15, s24, s25
  4db848:	ee4a7aaa 	fmacs	s15, s21, s21
  4db84c:	eef57a40 	fcmpzs	s15
  4db850:	eef1fa10 	fmstat
  4db854:	1a000186 	bne	4dbe74 <_ZN4Boat10stepPhysicEv+0x7dc>
  4db858:	ee687a8a 	fmuls	s15, s17, s20
  4db85c:	ee6a6a89 	fmuls	s13, s21, s18
  4db860:	ee5a7aa9 	fmscs	s15, s21, s19
  4db864:	ee586a0a 	fmscs	s13, s16, s20
  4db868:	ee677aa7 	fmuls	s15, s15, s15
  4db86c:	ee287a29 	fmuls	s14, s16, s19
  4db870:	ee467aa6 	fmacs	s15, s13, s13
  4db874:	ee187a89 	fmscs	s14, s17, s18
  4db878:	ee477a07 	fmacs	s15, s14, s14
  4db87c:	eef57a40 	fcmpzs	s15
  4db880:	eef1fa10 	fmstat
  4db884:	1a000173 	bne	4dbe58 <_ZN4Boat10stepPhysicEv+0x7c0>
  4db888:	eebd7aca 	ftosizs	s14, s20
  4db88c:	eddf7a97 	flds	s15, [pc, #604]
  4db890:	ee173a10 	fmrs	r3, s14
  4db894:	e3530000 	cmp	r3, #0	; 0x0
  4db898:	b2633000 	rsblt	r3, r3, #0	; 0x0
  4db89c:	ee073a10 	fmsr	s14, r3
  4db8a0:	eeb87ac7 	fsitos	s14, s14
  4db8a4:	eeb47ae7 	fcmpes	s14, s15
  4db8a8:	eef1fa10 	fmstat
  4db8ac:	da00000b 	ble	4db8e0 <_ZN4Boat10stepPhysicEv+0x248>
  4db8b0:	e59422e0 	ldr	r2, [r4, #736]
  4db8b4:	e3a03000 	mov	r3, #0	; 0x0
  4db8b8:	eddf7a8d 	flds	s15, [pc, #564]
  4db8bc:	e5c23034 	strb	r3, [r2, #52]
  4db8c0:	e59422e0 	ldr	r2, [r4, #736]
  4db8c4:	e5c23084 	strb	r3, [r2, #132]
  4db8c8:	e59422e0 	ldr	r2, [r4, #736]
  4db8cc:	e5c230d4 	strb	r3, [r2, #212]
  4db8d0:	e59422e0 	ldr	r2, [r4, #736]
  4db8d4:	e5c23124 	strb	r3, [r2, #292]
  4db8d8:	ee173a90 	fmrs	r3, s15
  4db8dc:	e58436d4 	str	r3, [r4, #1748]
  4db8e0:	ee3bba2b 	fadds	s22, s22, s23
  4db8e4:	eddfda90 	flds	s27, [pc, #576]
  4db8e8:	ee3bba2d 	fadds	s22, s22, s27
  4db8ec:	eeb4ba6d 	fcmps	s22, s27
  4db8f0:	eef1fa10 	fmstat
  4db8f4:	0ef0ba69 	fcpyseq	s23, s19
  4db8f8:	0eb0ba49 	fcpyseq	s22, s18
  4db8fc:	1a00014a 	bne	4dbe2c <_ZN4Boat10stepPhysicEv+0x794>
  4db900:	ee3cca2c 	fadds	s24, s24, s25
  4db904:	ed9fda88 	flds	s26, [pc, #544]
  4db908:	ee3cca0d 	fadds	s24, s24, s26
  4db90c:	eeb4ca4d 	fcmps	s24, s26
  4db910:	eef1fa10 	fmstat
  4db914:	0ef0ca68 	fcpyseq	s25, s17
  4db918:	0eb0ca48 	fcpyseq	s24, s16
  4db91c:	1a000137 	bne	4dbe00 <_ZN4Boat10stepPhysicEv+0x768>
  4db920:	ee697a0b 	fmuls	s15, s18, s22
  4db924:	ee497aab 	fmacs	s15, s19, s23
  4db928:	ee4d7a8a 	fmacs	s15, s27, s20
  4db92c:	eeb77a00 	fconsts	s14, #112
  4db930:	eef47ac7 	fcmpes	s15, s14
  4db934:	eef1fa10 	fmstat
  4db938:	cef07a47 	fcpysgt	s15, s14
  4db93c:	ca000003 	bgt	4db950 <_ZN4Boat10stepPhysicEv+0x2b8>
  4db940:	eebf7a00 	fconsts	s14, #240
  4db944:	eef47a47 	fcmps	s15, s14
  4db948:	eef1fa10 	fmstat
  4db94c:	4ef07a47 	fcpysmi	s15, s14
  4db950:	ee170a90 	fmrs	r0, s15
  4db954:	ebfa545e 	bl	370ad4 <_ZN3glf11GlobalsBaseD1Ev-0xa74>
  4db958:	ee687a0c 	fmuls	s15, s16, s24
  4db95c:	ee487aac 	fmacs	s15, s17, s25
  4db960:	ee0b0a10 	fmsr	s22, r0
  4db964:	ee4a7a8d 	fmacs	s15, s21, s26
  4db968:	eeb77a00 	fconsts	s14, #112
  4db96c:	eef47ac7 	fcmpes	s15, s14
  4db970:	eef1fa10 	fmstat
  4db974:	cef07a47 	fcpysgt	s15, s14
  4db978:	ca000003 	bgt	4db98c <_ZN4Boat10stepPhysicEv+0x2f4>
  4db97c:	eebf7a00 	fconsts	s14, #240
  4db980:	eef47a47 	fcmps	s15, s14
  4db984:	eef1fa10 	fmstat
  4db988:	4ef07a47 	fcpysmi	s15, s14
  4db98c:	ee170a90 	fmrs	r0, s15
  4db990:	ebfa544f 	bl	370ad4 <_ZN3glf11GlobalsBaseD1Ev-0xa74>
  4db994:	e5d4383c 	ldrb	r3, [r4, #2108]
  4db998:	e3530000 	cmp	r3, #0	; 0x0
  4db99c:	ee0b0a90 	fmsr	s23, r0
  4db9a0:	1a00000a 	bne	4db9d0 <_ZN4Boat10stepPhysicEv+0x338>
  4db9a4:	ed946a52 	flds	s12, [r4, #328]
  4db9a8:	ee667a06 	fmuls	s15, s12, s12
  4db9ac:	edd46a51 	flds	s13, [r4, #324]
  4db9b0:	ed947a53 	flds	s14, [r4, #332]
  4db9b4:	eddf5a5c 	flds	s11, [pc, #368]
  4db9b8:	ee467aa6 	fmacs	s15, s13, s13
  4db9bc:	ee477a07 	fmacs	s15, s14, s14
  4db9c0:	eef47a65 	fcmps	s15, s11
  4db9c4:	eef1fa10 	fmstat
  4db9c8:	0dc45ab6 	fstseq	s11, [r4, #728]
  4db9cc:	1a0000d8 	bne	4dbd34 <_ZN4Boat10stepPhysicEv+0x69c>
  4db9d0:	ed9f7a55 	flds	s14, [pc, #340]
  4db9d4:	ee687a07 	fmuls	s15, s16, s14
  4db9d8:	ee487a87 	fmacs	s15, s17, s14
  4db9dc:	eddf8a45 	flds	s17, [pc, #276]
  4db9e0:	ee77aaaa 	fadds	s21, s15, s21
  4db9e4:	eef4aac7 	fcmpes	s21, s14
  4db9e8:	ed9f7a4f 	flds	s14, [pc, #316]
  4db9ec:	ee697a07 	fmuls	s15, s18, s14
  4db9f0:	eef1fa10 	fmstat
  4db9f4:	ee497a87 	fmacs	s15, s19, s14
  4db9f8:	ee37aa8a 	fadds	s20, s15, s20
  4db9fc:	cef1ba6b 	fnegsgt	s23, s23
  4dba00:	eeb4aac7 	fcmpes	s20, s14
  4dba04:	eef1fa10 	fmstat
  4dba08:	eef4bae8 	fcmpes	s23, s17
  4dba0c:	ceb1ba4b 	fnegsgt	s22, s22
  4dba10:	eef1fa10 	fmstat
  4dba14:	da0000ab 	ble	4dbcc8 <_ZN4Boat10stepPhysicEv+0x630>
  4dba18:	e308635e 	movw	r6, #33630	; 0x835e
  4dba1c:	ed9faa36 	flds	s20, [pc, #216]
  4dba20:	e3436f6c 	movt	r6, #16236	; 0x3f6c
  4dba24:	eddf7a33 	flds	s15, [pc, #204]
  4dba28:	eeb4bae7 	fcmpes	s22, s15
  4dba2c:	eef1fa10 	fmstat
  4dba30:	da00009c 	ble	4dbca8 <_ZN4Boat10stepPhysicEv+0x610>
  4dba34:	e308735e 	movw	r7, #33630	; 0x835e
  4dba38:	eddf9a2f 	flds	s19, [pc, #188]
  4dba3c:	e3437f6c 	movt	r7, #16236	; 0x3f6c
  4dba40:	eeb4ba67 	fcmps	s22, s15
  4dba44:	eef1fa10 	fmstat
  4dba48:	1a000087 	bne	4dbc6c <_ZN4Boat10stepPhysicEv+0x5d4>
  4dba4c:	eef4ba68 	fcmps	s23, s17
  4dba50:	eef1fa10 	fmstat
  4dba54:	1a000084 	bne	4dbc6c <_ZN4Boat10stepPhysicEv+0x5d4>
  4dba58:	e5943184 	ldr	r3, [r4, #388]
  4dba5c:	eddf7a27 	flds	s15, [pc, #156]
  4dba60:	ed937a14 	flds	s14, [r3, #80]
  4dba64:	ee677a27 	fmuls	s15, s14, s15
  4dba68:	ed9f8a25 	flds	s16, [pc, #148]
  4dba6c:	e1a00004 	mov	r0, r4
  4dba70:	eddf8a2d 	flds	s17, [pc, #180]
  4dba74:	ee277a88 	fmuls	s14, s15, s16
  4dba78:	edc47ab4 	fsts	s15, [r4, #720]
  4dba7c:	ee171a10 	fmrs	r1, s14
  4dba80:	eb05220e 	bl	6242c0 <_ZN7Vehicle7_setYawEf>
  4dba84:	edd47ab4 	flds	s15, [r4, #720]
  4dba88:	ee277a88 	fmuls	s14, s15, s16
  4dba8c:	eef67a00 	fconsts	s15, #96
  4dba90:	ee278a27 	fmuls	s16, s14, s15
  4dba94:	ee180a10 	fmrs	r0, s16
  4dba98:	ebfa55ea 	bl	371248 <_ZN3glf11GlobalsBaseD1Ev-0x300>
  4dba9c:	ee090a10 	fmsr	s18, r0
  4dbaa0:	ee180a10 	fmrs	r0, s16
  4dbaa4:	ebfa54fa 	bl	370e94 <_ZN3glf11GlobalsBaseD1Ev-0x6b4>
  4dbaa8:	ee298a28 	fmuls	s16, s18, s17
  4dbaac:	e5945024 	ldr	r5, [r4, #36]
  4dbab0:	ed8d9a13 	fsts	s18, [sp, #76]
  4dbab4:	edcd9a0d 	fsts	s19, [sp, #52]
  4dbab8:	e58d7040 	str	r7, [sp, #64]
  4dbabc:	e3550000 	cmp	r5, #0	; 0x0
  4dbac0:	ed8daa0a 	fsts	s20, [sp, #40]
  4dbac4:	e58d6030 	str	r6, [sp, #48]
  4dbac8:	ee2a7a28 	fmuls	s14, s20, s17
  4dbacc:	ed8d8a12 	fsts	s16, [sp, #72]
  4dbad0:	ed8d8a11 	fsts	s16, [sp, #68]
  4dbad4:	ee697aa8 	fmuls	s15, s19, s17
  4dbad8:	ed8d7a0b 	fsts	s14, [sp, #44]
  4dbadc:	ed8d7a09 	fsts	s14, [sp, #36]
  4dbae0:	e58d0050 	str	r0, [sp, #80]
  4dbae4:	edcd7a0f 	fsts	s15, [sp, #60]
  4dbae8:	ea000010 	b	4dbb30 <_ZN4Boat10stepPhysicEv+0x498>
  4dbaec:	42c80000 	.word	0x42c80000
  4dbaf0:	3f733333 	.word	0x3f733333
  4dbaf4:	447a0000 	.word	0x447a0000
  4dbaf8:	3f490fdb 	.word	0x3f490fdb
  4dbafc:	3ec3ef16 	.word	0x3ec3ef16
  4dbb00:	42652ee0 	.word	0x42652ee0
  4dbb04:	3c8efa35 	.word	0x3c8efa35
  4dbb08:	009a9de8 	.word	0x009a9de8
  4dbb0c:	00003748 	.word	0x00003748
  4dbb10:	42c80000 	.word	0x42c80000
  4dbb14:	bf490fdb 	.word	0xbf490fdb
  4dbb18:	bec3ef16 	.word	0xbec3ef16
  4dbb1c:	3c23d70a 	.word	0x3c23d70a
  4dbb20:	3eb33333 	.word	0x3eb33333
  4dbb24:	3e666666 	.word	0x3e666666
  4dbb28:	be666666 	.word	0xbe666666
  4dbb2c:	00000000 	.word	0x00000000
  4dbb30:	edcd7a0e 	fsts	s15, [sp, #56]
  4dbb34:	0a00015c 	beq	4dc0ac <_ZN4Boat10stepPhysicEv+0xa14>
  4dbb38:	e5953000 	ldr	r3, [r5]
  4dbb3c:	e28d7014 	add	r7, sp, #20	; 0x14
  4dbb40:	e1a00007 	mov	r0, r7
  4dbb44:	e28d1044 	add	r1, sp, #68	; 0x44
  4dbb48:	e28d2034 	add	r2, sp, #52	; 0x34
  4dbb4c:	e28d6004 	add	r6, sp, #4	; 0x4
  4dbb50:	e59380a0 	ldr	r8, [r3, #160]
  4dbb54:	ebff1d6e 	bl	4a3114 <_ZNK6glitch4core10quaternionmlERKS1_>
  4dbb58:	e1a01007 	mov	r1, r7
  4dbb5c:	e28d2024 	add	r2, sp, #36	; 0x24
  4dbb60:	e1a00006 	mov	r0, r6
  4dbb64:	ebff1d6a 	bl	4a3114 <_ZNK6glitch4core10quaternionmlERKS1_>
  4dbb68:	e1a00005 	mov	r0, r5
  4dbb6c:	e1a01006 	mov	r1, r6
  4dbb70:	e12fff38 	blx	r8
  4dbb74:	e5943024 	ldr	r3, [r4, #36]
  4dbb78:	e3530000 	cmp	r3, #0	; 0x0
  4dbb7c:	0a00012c 	beq	4dc034 <_ZN4Boat10stepPhysicEv+0x99c>
  4dbb80:	e1a00003 	mov	r0, r3
  4dbb84:	e28d106c 	add	r1, sp, #108	; 0x6c
  4dbb88:	e5933000 	ldr	r3, [r3]
  4dbb8c:	e1a0e00f 	mov	lr, pc
  4dbb90:	e593f0a8 	ldr	pc, [r3, #168]
  4dbb94:	e5940024 	ldr	r0, [r4, #36]
  4dbb98:	e3500000 	cmp	r0, #0	; 0x0
  4dbb9c:	0a00012e 	beq	4dc05c <_ZN4Boat10stepPhysicEv+0x9c4>
  4dbba0:	e3a01000 	mov	r1, #0	; 0x0
  4dbba4:	eb06f455 	bl	698d00 <_ZN6glitch5scene10ISceneNode22updateAbsolutePositionEb>
  4dbba8:	e59437d0 	ldr	r3, [r4, #2000]
  4dbbac:	e3530000 	cmp	r3, #0	; 0x0
  4dbbb0:	da000006 	ble	4dbbd0 <_ZN4Boat10stepPhysicEv+0x538>
  4dbbb4:	e51f50b0 	ldr	r5, [pc, #-176]	; 4dbb0c <_ZN4Boat10stepPhysicEv+0x474>
  4dbbb8:	e59437dc 	ldr	r3, [r4, #2012]
  4dbbbc:	e79a6005 	ldr	r6, [sl, r5]
  4dbbc0:	e5930000 	ldr	r0, [r3]
  4dbbc4:	e5963000 	ldr	r3, [r6]
  4dbbc8:	e1500003 	cmp	r0, r3
  4dbbcc:	0a0000ea 	beq	4dbf7c <_ZN4Boat10stepPhysicEv+0x8e4>
  4dbbd0:	ed9d7a1c 	flds	s14, [sp, #112]
  4dbbd4:	eddd7a1d 	flds	s15, [sp, #116]
  4dbbd8:	eddd6a1b 	flds	s13, [sp, #108]
  4dbbdc:	e28d0060 	add	r0, sp, #96	; 0x60
  4dbbe0:	ee163a90 	fmrs	r3, s13
  4dbbe4:	e1a01004 	mov	r1, r4
  4dbbe8:	e58435bc 	str	r3, [r4, #1468]
  4dbbec:	ee173a10 	fmrs	r3, s14
  4dbbf0:	e58435c0 	str	r3, [r4, #1472]
  4dbbf4:	ee173a90 	fmrs	r3, s15
  4dbbf8:	e58435c4 	str	r3, [r4, #1476]
  4dbbfc:	e5943000 	ldr	r3, [r4]
  4dbc00:	e5945184 	ldr	r5, [r4, #388]
  4dbc04:	e1a0e00f 	mov	lr, pc
  4dbc08:	e593f06c 	ldr	pc, [r3, #108]
  4dbc0c:	e5943024 	ldr	r3, [r4, #36]
  4dbc10:	ed5f7a42 	flds	s15, [pc, #-264]
  4dbc14:	ed9d7a1a 	flds	s14, [sp, #104]
  4dbc18:	ee878a27 	fdivs	s16, s14, s15
  4dbc1c:	e3530000 	cmp	r3, #0	; 0x0
  4dbc20:	0a0000f9 	beq	4dc00c <_ZN4Boat10stepPhysicEv+0x974>
  4dbc24:	e1a00003 	mov	r0, r3
  4dbc28:	e5933000 	ldr	r3, [r3]
  4dbc2c:	e1a0e00f 	mov	lr, pc
  4dbc30:	e593f050 	ldr	pc, [r3, #80]
  4dbc34:	ee181a10 	fmrs	r1, s16
  4dbc38:	e28d2054 	add	r2, sp, #84	; 0x54
  4dbc3c:	e1a03000 	mov	r3, r0
  4dbc40:	e1a00005 	mov	r0, r5
  4dbc44:	edd36a08 	flds	s13, [r3, #32]
  4dbc48:	ed937a09 	flds	s14, [r3, #36]
  4dbc4c:	edd37a0a 	flds	s15, [r3, #40]
  4dbc50:	edcd6a15 	fsts	s13, [sp, #84]
  4dbc54:	ed8d7a16 	fsts	s14, [sp, #88]
  4dbc58:	edcd7a17 	fsts	s15, [sp, #92]
  4dbc5c:	eb1238a1 	bl	969ee8 <_ZN6b2Body13SetTransformZEfPKf>
  4dbc60:	e28dd07c 	add	sp, sp, #124	; 0x7c
  4dbc64:	ecbd8b0c 	vldmia	sp!, {d8-d13}
  4dbc68:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  4dbc6c:	e59432dc 	ldr	r3, [r4, #732]
  4dbc70:	e3530000 	cmp	r3, #0	; 0x0
  4dbc74:	daffff77 	ble	4dba58 <_ZN4Boat10stepPhysicEv+0x3c0>
  4dbc78:	e3a03000 	mov	r3, #0	; 0x0
  4dbc7c:	ed5f7a56 	flds	s15, [pc, #-344]
  4dbc80:	e1a02003 	mov	r2, r3
  4dbc84:	e59412e0 	ldr	r1, [r4, #736]
  4dbc88:	e2822001 	add	r2, r2, #1	; 0x1
  4dbc8c:	e0811003 	add	r1, r1, r3
  4dbc90:	edc17a0c 	fsts	s15, [r1, #48]
  4dbc94:	e59412dc 	ldr	r1, [r4, #732]
  4dbc98:	e2833050 	add	r3, r3, #80	; 0x50
  4dbc9c:	e1510002 	cmp	r1, r2
  4dbca0:	cafffff7 	bgt	4dbc84 <_ZN4Boat10stepPhysicEv+0x5ec>
  4dbca4:	eaffff6b 	b	4dba58 <_ZN4Boat10stepPhysicEv+0x3c0>
  4dbca8:	ed5f7a67 	flds	s15, [pc, #-412]
  4dbcac:	eeb4bae7 	fcmpes	s22, s15
  4dbcb0:	eef1fa10 	fmstat
  4dbcb4:	5a000014 	bpl	4dbd0c <_ZN4Boat10stepPhysicEv+0x674>
  4dbcb8:	e308735e 	movw	r7, #33630	; 0x835e
  4dbcbc:	ed5f9a6b 	flds	s19, [pc, #-428]
  4dbcc0:	e3437f6c 	movt	r7, #16236	; 0x3f6c
  4dbcc4:	eaffff5d 	b	4dba40 <_ZN4Boat10stepPhysicEv+0x3a8>
  4dbcc8:	ed5f8a6f 	flds	s17, [pc, #-444]
  4dbccc:	eef4bae8 	fcmpes	s23, s17
  4dbcd0:	eef1fa10 	fmstat
  4dbcd4:	4308635e 	movwmi	r6, #33630	; 0x835e
  4dbcd8:	4d1faa72 	fldsmi	s20, [pc, #-456]
  4dbcdc:	43436f6c 	movtmi	r6, #16236	; 0x3f6c
  4dbce0:	4affff4f 	bmi	4dba24 <_ZN4Boat10stepPhysicEv+0x38c>
  4dbce4:	eef67a00 	fconsts	s15, #96
  4dbce8:	ee2b8aa7 	fmuls	s16, s23, s15
  4dbcec:	ee180a10 	fmrs	r0, s16
  4dbcf0:	eef08a6b 	fcpys	s17, s23
  4dbcf4:	ebfa5466 	bl	370e94 <_ZN3glf11GlobalsBaseD1Ev-0x6b4>
  4dbcf8:	e1a06000 	mov	r6, r0
  4dbcfc:	ee180a10 	fmrs	r0, s16
  4dbd00:	ebfa5550 	bl	371248 <_ZN3glf11GlobalsBaseD1Ev-0x300>
  4dbd04:	ee0a0a10 	fmsr	s20, r0
  4dbd08:	eaffff45 	b	4dba24 <_ZN4Boat10stepPhysicEv+0x38c>
  4dbd0c:	eef67a00 	fconsts	s15, #96
  4dbd10:	ee2b8a27 	fmuls	s16, s22, s15
  4dbd14:	ee180a10 	fmrs	r0, s16
  4dbd18:	ebfa545d 	bl	370e94 <_ZN3glf11GlobalsBaseD1Ev-0x6b4>
  4dbd1c:	e1a07000 	mov	r7, r0
  4dbd20:	ee180a10 	fmrs	r0, s16
  4dbd24:	ebfa5547 	bl	371248 <_ZN3glf11GlobalsBaseD1Ev-0x300>
  4dbd28:	eef07a4b 	fcpys	s15, s22
  4dbd2c:	ee090a90 	fmsr	s19, r0
  4dbd30:	eaffff42 	b	4dba40 <_ZN4Boat10stepPhysicEv+0x3a8>
  4dbd34:	ed1f5a88 	flds	s10, [pc, #-544]
  4dbd38:	eef47ac5 	fcmpes	s15, s10
  4dbd3c:	e5d4350c 	ldrb	r3, [r4, #1292]
  4dbd40:	eef1fa10 	fmstat
  4dbd44:	ce266a0c 	fmulsgt	s12, s12, s24
  4dbd48:	ce066aac 	fmacsgt	s12, s13, s25
  4dbd4c:	ce076a0d 	fmacsgt	s12, s14, s26
  4dbd50:	ce267a06 	fmulsgt	s14, s12, s12
  4dbd54:	ed946a26 	flds	s12, [r4, #152]
  4dbd58:	cec75a27 	fdivsgt	s11, s14, s15
  4dbd5c:	e3530000 	cmp	r3, #0	; 0x0
  4dbd60:	ed947a3d 	flds	s14, [r4, #244]
  4dbd64:	e2843e51 	add	r3, r4, #1296	; 0x510
  4dbd68:	edd36a00 	flds	s13, [r3]
  4dbd6c:	eef77a00 	fconsts	s15, #112
  4dbd70:	eebf5a00 	fconsts	s10, #240
  4dbd74:	ee775ae5 	fsubs	s11, s15, s11
  4dbd78:	1ef07a45 	fcpysne	s15, s10
  4dbd7c:	ee867a07 	fdivs	s14, s12, s14
  4dbd80:	ee276aa5 	fmuls	s12, s15, s11
  4dbd84:	ed5f7a9b 	flds	s15, [pc, #-620]
  4dbd88:	ee667a27 	fmuls	s15, s12, s15
  4dbd8c:	ee677aa6 	fmuls	s15, s15, s13
  4dbd90:	ee277a87 	fmuls	s14, s15, s14
  4dbd94:	eef77a04 	fconsts	s15, #116
  4dbd98:	eeb47ae7 	fcmpes	s14, s15
  4dbd9c:	eef1fa10 	fmstat
  4dbda0:	ceb07a67 	fcpysgt	s14, s15
  4dbda4:	ca000003 	bgt	4dbdb8 <_ZN4Boat10stepPhysicEv+0x720>
  4dbda8:	eeff7a04 	fconsts	s15, #244
  4dbdac:	eeb47a67 	fcmps	s14, s15
  4dbdb0:	eef1fa10 	fmstat
  4dbdb4:	4eb07a67 	fcpysmi	s14, s15
  4dbdb8:	edd47ab6 	flds	s15, [r4, #728]
  4dbdbc:	eef65a08 	fconsts	s11, #104
  4dbdc0:	e2843d21 	add	r3, r4, #2112	; 0x840
  4dbdc4:	ed936a00 	flds	s12, [r3]
  4dbdc8:	ed5f6aab 	flds	s13, [pc, #-684]
  4dbdcc:	ee377a67 	fsubs	s14, s14, s15
  4dbdd0:	ee877a25 	fdivs	s14, s14, s11
  4dbdd4:	ee477a06 	fmacs	s15, s14, s12
  4dbdd8:	eef47ae6 	fcmpes	s15, s13
  4dbddc:	eef1fa10 	fmstat
  4dbde0:	cef07a66 	fcpysgt	s15, s13
  4dbde4:	ca000003 	bgt	4dbdf8 <_ZN4Boat10stepPhysicEv+0x760>
  4dbde8:	ed1f7ab2 	flds	s14, [pc, #-712]
  4dbdec:	eef47a47 	fcmps	s15, s14
  4dbdf0:	eef1fa10 	fmstat
  4dbdf4:	4ef07a47 	fcpysmi	s15, s14
  4dbdf8:	edc47ab6 	fsts	s15, [r4, #728]
  4dbdfc:	eafffef3 	b	4db9d0 <_ZN4Boat10stepPhysicEv+0x338>
  4dbe00:	eef17acc 	fsqrts	s15, s24
  4dbe04:	eef47a67 	fcmps	s15, s15
  4dbe08:	eef1fa10 	fmstat
  4dbe0c:	1a000050 	bne	4dbf54 <_ZN4Boat10stepPhysicEv+0x8bc>
  4dbe10:	eeb77a00 	fconsts	s14, #112
  4dbe14:	eec77a27 	fdivs	s15, s14, s15
  4dbe18:	ed1f7abd 	flds	s14, [pc, #-756]
  4dbe1c:	ee68caa7 	fmuls	s25, s17, s15
  4dbe20:	ee27da87 	fmuls	s26, s15, s14
  4dbe24:	ee28ca27 	fmuls	s24, s16, s15
  4dbe28:	eafffebc 	b	4db920 <_ZN4Boat10stepPhysicEv+0x288>
  4dbe2c:	eef17acb 	fsqrts	s15, s22
  4dbe30:	eef47a67 	fcmps	s15, s15
  4dbe34:	eef1fa10 	fmstat
  4dbe38:	1a00003b 	bne	4dbf2c <_ZN4Boat10stepPhysicEv+0x894>
  4dbe3c:	eeb77a00 	fconsts	s14, #112
  4dbe40:	eec77a27 	fdivs	s15, s14, s15
  4dbe44:	ed1f7ac8 	flds	s14, [pc, #-800]
  4dbe48:	ee67baa9 	fmuls	s23, s15, s19
  4dbe4c:	ee67da87 	fmuls	s27, s15, s14
  4dbe50:	ee27ba89 	fmuls	s22, s15, s18
  4dbe54:	eafffea9 	b	4db900 <_ZN4Boat10stepPhysicEv+0x268>
  4dbe58:	eeb17ae7 	fsqrts	s14, s15
  4dbe5c:	eeb47a47 	fcmps	s14, s14
  4dbe60:	eef1fa10 	fmstat
  4dbe64:	0afffe87 	beq	4db888 <_ZN4Boat10stepPhysicEv+0x1f0>
  4dbe68:	ee170a90 	fmrs	r0, s15
  4dbe6c:	ebfa526d 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  4dbe70:	eafffe84 	b	4db888 <_ZN4Boat10stepPhysicEv+0x1f0>
  4dbe74:	eeb17ae7 	fsqrts	s14, s15
  4dbe78:	eeb47a47 	fcmps	s14, s14
  4dbe7c:	eef1fa10 	fmstat
  4dbe80:	1a00001e 	bne	4dbf00 <_ZN4Boat10stepPhysicEv+0x868>
  4dbe84:	eef77a00 	fconsts	s15, #112
  4dbe88:	eec77a87 	fdivs	s15, s15, s14
  4dbe8c:	ee688aa7 	fmuls	s17, s17, s15
  4dbe90:	ee288a27 	fmuls	s16, s16, s15
  4dbe94:	ee6aaaa7 	fmuls	s21, s21, s15
  4dbe98:	ee28caa8 	fmuls	s24, s17, s17
  4dbe9c:	ee68ca08 	fmuls	s25, s16, s16
  4dbea0:	eafffe6c 	b	4db858 <_ZN4Boat10stepPhysicEv+0x1c0>
  4dbea4:	eef17ac7 	fsqrts	s15, s14
  4dbea8:	eef47a67 	fcmps	s15, s15
  4dbeac:	eef1fa10 	fmstat
  4dbeb0:	1a000007 	bne	4dbed4 <_ZN4Boat10stepPhysicEv+0x83c>
  4dbeb4:	eeb77a00 	fconsts	s14, #112
  4dbeb8:	eec77a27 	fdivs	s15, s14, s15
  4dbebc:	ee699aa7 	fmuls	s19, s19, s15
  4dbec0:	ee299a27 	fmuls	s18, s18, s15
  4dbec4:	ee2aaa27 	fmuls	s20, s20, s15
  4dbec8:	ee29baa9 	fmuls	s22, s19, s19
  4dbecc:	ee69ba09 	fmuls	s23, s18, s18
  4dbed0:	eafffe59 	b	4db83c <_ZN4Boat10stepPhysicEv+0x1a4>
  4dbed4:	ee170a10 	fmrs	r0, s14
  4dbed8:	ebfa5252 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  4dbedc:	eeb77a00 	fconsts	s14, #112
  4dbee0:	ee070a90 	fmsr	s15, r0
  4dbee4:	eec77a27 	fdivs	s15, s14, s15
  4dbee8:	ee699aa7 	fmuls	s19, s19, s15
  4dbeec:	ee299a27 	fmuls	s18, s18, s15
  4dbef0:	ee2aaa27 	fmuls	s20, s20, s15
  4dbef4:	ee29baa9 	fmuls	s22, s19, s19
  4dbef8:	ee69ba09 	fmuls	s23, s18, s18
  4dbefc:	eafffe4e 	b	4db83c <_ZN4Boat10stepPhysicEv+0x1a4>
  4dbf00:	ee170a90 	fmrs	r0, s15
  4dbf04:	ebfa5247 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  4dbf08:	eef77a00 	fconsts	s15, #112
  4dbf0c:	ee070a10 	fmsr	s14, r0
  4dbf10:	eec77a87 	fdivs	s15, s15, s14
  4dbf14:	ee688aa7 	fmuls	s17, s17, s15
  4dbf18:	ee288a27 	fmuls	s16, s16, s15
  4dbf1c:	ee6aaaa7 	fmuls	s21, s21, s15
  4dbf20:	ee28caa8 	fmuls	s24, s17, s17
  4dbf24:	ee68ca08 	fmuls	s25, s16, s16
  4dbf28:	eafffe4a 	b	4db858 <_ZN4Boat10stepPhysicEv+0x1c0>
  4dbf2c:	ee1b0a10 	fmrs	r0, s22
  4dbf30:	ebfa523c 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  4dbf34:	eeb77a00 	fconsts	s14, #112
  4dbf38:	ee070a90 	fmsr	s15, r0
  4dbf3c:	eec77a27 	fdivs	s15, s14, s15
  4dbf40:	ed9f7a63 	flds	s14, [pc, #396]
  4dbf44:	ee67baa9 	fmuls	s23, s15, s19
  4dbf48:	ee67da87 	fmuls	s27, s15, s14
  4dbf4c:	ee27ba89 	fmuls	s22, s15, s18
  4dbf50:	eafffe6a 	b	4db900 <_ZN4Boat10stepPhysicEv+0x268>
  4dbf54:	ee1c0a10 	fmrs	r0, s24
  4dbf58:	ebfa5232 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  4dbf5c:	eeb77a00 	fconsts	s14, #112
  4dbf60:	ee070a90 	fmsr	s15, r0
  4dbf64:	eec77a27 	fdivs	s15, s14, s15
  4dbf68:	ed9f7a59 	flds	s14, [pc, #356]
  4dbf6c:	ee68caa7 	fmuls	s25, s17, s15
  4dbf70:	ee27da87 	fmuls	s26, s15, s14
  4dbf74:	ee28ca27 	fmuls	s24, s16, s15
  4dbf78:	eafffe68 	b	4db920 <_ZN4Boat10stepPhysicEv+0x288>
  4dbf7c:	e2843d17 	add	r3, r4, #1472	; 0x5c0
  4dbf80:	eddd6a1c 	flds	s13, [sp, #112]
  4dbf84:	edd37a00 	flds	s15, [r3]
  4dbf88:	ee766ae7 	fsubs	s13, s13, s15
  4dbf8c:	e2843e5b 	add	r3, r4, #1456	; 0x5b0
  4dbf90:	e3a02003 	mov	r2, #3	; 0x3
  4dbf94:	e283300c 	add	r3, r3, #12	; 0xc
  4dbf98:	ed937a00 	flds	s14, [r3]
  4dbf9c:	e2843d17 	add	r3, r4, #1472	; 0x5c0
  4dbfa0:	e2833004 	add	r3, r3, #4	; 0x4
  4dbfa4:	edd37a00 	flds	s15, [r3]
  4dbfa8:	ee268aa6 	fmuls	s16, s13, s13
  4dbfac:	eddd6a1b 	flds	s13, [sp, #108]
  4dbfb0:	ee367ac7 	fsubs	s14, s13, s14
  4dbfb4:	ee078a07 	fmacs	s16, s14, s14
  4dbfb8:	ed9d7a1d 	flds	s14, [sp, #116]
  4dbfbc:	ee777a67 	fsubs	s15, s14, s15
  4dbfc0:	ee078aa7 	fmacs	s16, s15, s15
  4dbfc4:	eeb18ac8 	fsqrts	s16, s16
  4dbfc8:	ee181a10 	fmrs	r1, s16
  4dbfcc:	ebff6555 	bl	4b5528 <_ZN6Player20addDistanceTravelledEfi>
  4dbfd0:	edd47a40 	flds	s15, [r4, #256]
  4dbfd4:	eef57ac0 	fcmpezs	s15
  4dbfd8:	eef1fa10 	fmstat
  4dbfdc:	da000002 	ble	4dbfec <_ZN4Boat10stepPhysicEv+0x954>
  4dbfe0:	e5960000 	ldr	r0, [r6]
  4dbfe4:	ee181a10 	fmrs	r1, s16
  4dbfe8:	ebff659b 	bl	4b565c <_ZN6Player23addCurrentDriftDistanceEf>
  4dbfec:	e5d435c9 	ldrb	r3, [r4, #1481]
  4dbff0:	e3530000 	cmp	r3, #0	; 0x0
  4dbff4:	0afffef5 	beq	4dbbd0 <_ZN4Boat10stepPhysicEv+0x538>
  4dbff8:	e79a3005 	ldr	r3, [sl, r5]
  4dbffc:	ee181a10 	fmrs	r1, s16
  4dc000:	e5930000 	ldr	r0, [r3]
  4dc004:	ebff661e 	bl	4b5884 <_ZN6Player22addCurrentJumpDistanceEf>
  4dc008:	eafffef0 	b	4dbbd0 <_ZN4Boat10stepPhysicEv+0x538>
  4dc00c:	e59f00c4 	ldr	r0, [pc, #196]	; 4dc0d8 <_ZN4Boat10stepPhysicEv+0xa40>
  4dc010:	e3a010a6 	mov	r1, #166	; 0xa6
  4dc014:	e59f20c0 	ldr	r2, [pc, #192]	; 4dc0dc <_ZN4Boat10stepPhysicEv+0xa44>
  4dc018:	e59f30c0 	ldr	r3, [pc, #192]	; 4dc0e0 <_ZN4Boat10stepPhysicEv+0xa48>
  4dc01c:	e08f0000 	add	r0, pc, r0
  4dc020:	e08f2002 	add	r2, pc, r2
  4dc024:	e08f3003 	add	r3, pc, r3
  4dc028:	ebfa54d4 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4dc02c:	e5943024 	ldr	r3, [r4, #36]
  4dc030:	eafffefb 	b	4dbc24 <_ZN4Boat10stepPhysicEv+0x58c>
  4dc034:	e59f00a8 	ldr	r0, [pc, #168]	; 4dc0e4 <_ZN4Boat10stepPhysicEv+0xa4c>
  4dc038:	e3a010a6 	mov	r1, #166	; 0xa6
  4dc03c:	e59f20a4 	ldr	r2, [pc, #164]	; 4dc0e8 <_ZN4Boat10stepPhysicEv+0xa50>
  4dc040:	e59f30a4 	ldr	r3, [pc, #164]	; 4dc0ec <_ZN4Boat10stepPhysicEv+0xa54>
  4dc044:	e08f0000 	add	r0, pc, r0
  4dc048:	e08f2002 	add	r2, pc, r2
  4dc04c:	e08f3003 	add	r3, pc, r3
  4dc050:	ebfa54ca 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4dc054:	e5943024 	ldr	r3, [r4, #36]
  4dc058:	eafffec8 	b	4dbb80 <_ZN4Boat10stepPhysicEv+0x4e8>
  4dc05c:	e59f008c 	ldr	r0, [pc, #140]	; 4dc0f0 <_ZN4Boat10stepPhysicEv+0xa58>
  4dc060:	e3a010a6 	mov	r1, #166	; 0xa6
  4dc064:	e59f2088 	ldr	r2, [pc, #136]	; 4dc0f4 <_ZN4Boat10stepPhysicEv+0xa5c>
  4dc068:	e59f3088 	ldr	r3, [pc, #136]	; 4dc0f8 <_ZN4Boat10stepPhysicEv+0xa60>
  4dc06c:	e08f0000 	add	r0, pc, r0
  4dc070:	e08f2002 	add	r2, pc, r2
  4dc074:	e08f3003 	add	r3, pc, r3
  4dc078:	ebfa54c0 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4dc07c:	e5940024 	ldr	r0, [r4, #36]
  4dc080:	eafffec6 	b	4dbba0 <_ZN4Boat10stepPhysicEv+0x508>
  4dc084:	e59f0070 	ldr	r0, [pc, #112]	; 4dc0fc <_ZN4Boat10stepPhysicEv+0xa64>
  4dc088:	e3a010a6 	mov	r1, #166	; 0xa6
  4dc08c:	e59f206c 	ldr	r2, [pc, #108]	; 4dc100 <_ZN4Boat10stepPhysicEv+0xa68>
  4dc090:	e59f306c 	ldr	r3, [pc, #108]	; 4dc104 <_ZN4Boat10stepPhysicEv+0xa6c>
  4dc094:	e08f0000 	add	r0, pc, r0
  4dc098:	e08f2002 	add	r2, pc, r2
  4dc09c:	e08f3003 	add	r3, pc, r3
  4dc0a0:	ebfa54b6 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4dc0a4:	e5943024 	ldr	r3, [r4, #36]
  4dc0a8:	eafffd87 	b	4db6cc <_ZN4Boat10stepPhysicEv+0x34>
  4dc0ac:	e59f0054 	ldr	r0, [pc, #84]	; 4dc108 <_ZN4Boat10stepPhysicEv+0xa70>
  4dc0b0:	e3a010a6 	mov	r1, #166	; 0xa6
  4dc0b4:	e59f2050 	ldr	r2, [pc, #80]	; 4dc10c <_ZN4Boat10stepPhysicEv+0xa74>
  4dc0b8:	e59f3050 	ldr	r3, [pc, #80]	; 4dc110 <_ZN4Boat10stepPhysicEv+0xa78>
  4dc0bc:	e08f0000 	add	r0, pc, r0
  4dc0c0:	e08f2002 	add	r2, pc, r2
  4dc0c4:	e08f3003 	add	r3, pc, r3
  4dc0c8:	ebfa54ac 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4dc0cc:	e5945024 	ldr	r5, [r4, #36]
  4dc0d0:	eafffe98 	b	4dbb38 <_ZN4Boat10stepPhysicEv+0x4a0>
  4dc0d4:	00000000 	.word	0x00000000
  4dc0d8:	0084dd78 	.word	0x0084dd78
  4dc0dc:	00868a60 	.word	0x00868a60
  4dc0e0:	0084ddac 	.word	0x0084ddac
  4dc0e4:	0084dd50 	.word	0x0084dd50
  4dc0e8:	00868a38 	.word	0x00868a38
  4dc0ec:	0084dd84 	.word	0x0084dd84
  4dc0f0:	0084dd28 	.word	0x0084dd28
  4dc0f4:	00868a10 	.word	0x00868a10
  4dc0f8:	0084dd5c 	.word	0x0084dd5c
  4dc0fc:	0084dd00 	.word	0x0084dd00
  4dc100:	008689e8 	.word	0x008689e8
  4dc104:	0084dd34 	.word	0x0084dd34
  4dc108:	0084dcd8 	.word	0x0084dcd8
  4dc10c:	008689c0 	.word	0x008689c0
  4dc110:	0084dd0c 	.word	0x0084dd0c
