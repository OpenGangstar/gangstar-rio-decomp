/* _ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_
 * Weapon::shoot(Character*, glitch::core::vector3d<float>, glitch::core::vector3d<float>)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30589
 * Address: 0x00447738  Size: 0x188c
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 30589
 * Status: analysis listing
 */

00447738 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_>:
  447738:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  44773c:	ed2d8b0c 	vstmdb	sp!, {d8-d13}
  447740:	e1a07002 	mov	r7, r2
  447744:	e5912884 	ldr	r2, [r1, #2180]
  447748:	e24ddf8b 	sub	sp, sp, #556	; 0x22c
  44774c:	e59fb3f8 	ldr	fp, [pc, #1016]	; 447b4c <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x414>
  447750:	e1a05001 	mov	r5, r1
  447754:	e3520000 	cmp	r2, #0	; 0x0
  447758:	e1a04000 	mov	r4, r0
  44775c:	e08fb00b 	add	fp, pc, fp
  447760:	e1a06003 	mov	r6, r3
  447764:	0a000007 	beq	447788 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x50>
  447768:	e30088b8 	movw	r8, #2232	; 0x8b8
  44776c:	e3a00c01 	mov	r0, #256	; 0x100
  447770:	e3a01000 	mov	r1, #0	; 0x0
  447774:	e18520d8 	ldrd	r2, [r5, r8]
  447778:	e0022000 	and	r2, r2, r0
  44777c:	e0033001 	and	r3, r3, r1
  447780:	e3520c01 	cmp	r2, #256	; 0x100
  447784:	0a00052c 	beq	448c3c <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x1504>
  447788:	ebfd25a5 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  44778c:	e1a08000 	mov	r8, r0
  447790:	e1a00004 	mov	r0, r4
  447794:	eb000964 	bl	449d2c <_ZNK6Weapon11getAmmoTypeEv>
  447798:	e5953700 	ldr	r3, [r5, #1792]
  44779c:	e3a02001 	mov	r2, #1	; 0x1
  4477a0:	e1a01000 	mov	r1, r0
  4477a4:	e1a00008 	mov	r0, r8
  4477a8:	eb001946 	bl	44dcc8 <_ZN13WeaponManager7subAmmoEiiR11WeaponInfos>
  4477ac:	e1a00004 	mov	r0, r4
  4477b0:	eb0009d8 	bl	449f18 <_ZNK6Weapon9isGrenadeEv>
  4477b4:	e3500000 	cmp	r0, #0	; 0x0
  4477b8:	058d003c 	streq	r0, [sp, #60]
  4477bc:	13a01000 	movne	r1, #0	; 0x0
  4477c0:	158d103c 	strne	r1, [sp, #60]
  4477c4:	0594309c 	ldreq	r3, [r4, #156]
  4477c8:	02433001 	subeq	r3, r3, #1	; 0x1
  4477cc:	0584309c 	streq	r3, [r4, #156]
  4477d0:	e59430c0 	ldr	r3, [r4, #192]
  4477d4:	e3530000 	cmp	r3, #0	; 0x0
  4477d8:	da0001c2 	ble	447ee8 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x7b0>
  4477dc:	e59f336c 	ldr	r3, [pc, #876]	; 447b50 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x418>
  4477e0:	e3a0a000 	mov	sl, #0	; 0x0
  4477e4:	e59f2368 	ldr	r2, [pc, #872]	; 447b54 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x41c>
  4477e8:	e08f3003 	add	r3, pc, r3
  4477ec:	e58d3040 	str	r3, [sp, #64]
  4477f0:	e59f3360 	ldr	r3, [pc, #864]	; 447b58 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x420>
  4477f4:	e58d2038 	str	r2, [sp, #56]
  4477f8:	e08f3003 	add	r3, pc, r3
  4477fc:	e58d3048 	str	r3, [sp, #72]
  447800:	e59f3354 	ldr	r3, [pc, #852]	; 447b5c <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x424>
  447804:	e58db030 	str	fp, [sp, #48]
  447808:	e08f3003 	add	r3, pc, r3
  44780c:	e58d3044 	str	r3, [sp, #68]
  447810:	e59f3348 	ldr	r3, [pc, #840]	; 447b60 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x428>
  447814:	e08f3003 	add	r3, pc, r3
  447818:	e58d304c 	str	r3, [sp, #76]
  44781c:	eddf7ad8 	flds	s15, [pc, #864]
  447820:	e1a00005 	mov	r0, r5
  447824:	edcd7a85 	fsts	s15, [sp, #532]
  447828:	edcd7a83 	fsts	s15, [sp, #524]
  44782c:	edcd7a84 	fsts	s15, [sp, #528]
  447830:	e5953000 	ldr	r3, [r5]
  447834:	e1a0e00f 	mov	lr, pc
  447838:	e593f184 	ldr	pc, [r3, #388]
  44783c:	e3500000 	cmp	r0, #0	; 0x0
  447840:	1a000260 	bne	4481c8 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0xa90>
  447844:	e5953960 	ldr	r3, [r5, #2400]
  447848:	e3530000 	cmp	r3, #0	; 0x0
  44784c:	0a0003d1 	beq	448798 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x1060>
  447850:	e593204c 	ldr	r2, [r3, #76]
  447854:	e3a08002 	mov	r8, #2	; 0x2
  447858:	e3a09000 	mov	r9, #0	; 0x0
  44785c:	e1c201d8 	ldrd	r0, [r2, #24]
  447860:	e1cd02f8 	strd	r0, [sp, #40]
  447864:	e0000008 	and	r0, r0, r8
  447868:	e0011009 	and	r1, r1, r9
  44786c:	e1902001 	orrs	r2, r0, r1
  447870:	0a000390 	beq	4486b8 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0xf80>
  447874:	e5932884 	ldr	r2, [r3, #2180]
  447878:	e3520000 	cmp	r2, #0	; 0x0
  44787c:	0a000008 	beq	4478a4 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x16c>
  447880:	e30028b8 	movw	r2, #2232	; 0x8b8
  447884:	e3a08c01 	mov	r8, #256	; 0x100
  447888:	e3a09000 	mov	r9, #0	; 0x0
  44788c:	e18300d2 	ldrd	r0, [r3, r2]
  447890:	e1cd02f8 	strd	r0, [sp, #40]
  447894:	e0000008 	and	r0, r0, r8
  447898:	e3500c01 	cmp	r0, #256	; 0x100
  44789c:	e0011009 	and	r1, r1, r9
  4478a0:	0a0003cd 	beq	4487dc <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x10a4>
  4478a4:	e5d32554 	ldrb	r2, [r3, #1364]
  4478a8:	e3520000 	cmp	r2, #0	; 0x0
  4478ac:	0a0003a4 	beq	448744 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x100c>
  4478b0:	e593143c 	ldr	r1, [r3, #1084]
  4478b4:	e28d0f77 	add	r0, sp, #476	; 0x1dc
  4478b8:	eb094408 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  4478bc:	eddd7a77 	flds	s15, [sp, #476]
  4478c0:	edc67a00 	fsts	s15, [r6]
  4478c4:	e28d0e1d 	add	r0, sp, #464	; 0x1d0
  4478c8:	eddd7a78 	flds	s15, [sp, #480]
  4478cc:	edc67a01 	fsts	s15, [r6, #4]
  4478d0:	eddd7a79 	flds	s15, [sp, #484]
  4478d4:	edc67a02 	fsts	s15, [r6, #8]
  4478d8:	e5953960 	ldr	r3, [r5, #2400]
  4478dc:	e593143c 	ldr	r1, [r3, #1084]
  4478e0:	eb0943fe 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  4478e4:	ed965a02 	flds	s10, [r6, #8]
  4478e8:	eeb03a45 	fcpys	s6, s10
  4478ec:	eddd3a74 	flds	s7, [sp, #464]
  4478f0:	eddd6a75 	flds	s13, [sp, #468]
  4478f4:	ed9d4a76 	flds	s8, [sp, #472]
  4478f8:	edd77a01 	flds	s15, [r7, #4]
  4478fc:	ee766ae7 	fsubs	s13, s13, s15
  447900:	edd67a01 	flds	s15, [r6, #4]
  447904:	edd74a00 	flds	s9, [r7]
  447908:	ed967a00 	flds	s14, [r6]
  44790c:	edd72a02 	flds	s5, [r7, #8]
  447910:	ee665aa6 	fmuls	s11, s13, s13
  447914:	ee276aa7 	fmuls	s12, s15, s15
  447918:	ee733ae4 	fsubs	s7, s7, s9
  44791c:	ee076a07 	fmacs	s12, s14, s14
  447920:	ee435aa3 	fmacs	s11, s7, s7
  447924:	ee344a62 	fsubs	s8, s8, s5
  447928:	ee056a05 	fmacs	s12, s10, s10
  44792c:	ee445a04 	fmacs	s11, s8, s8
  447930:	ee666aa7 	fmuls	s13, s13, s15
  447934:	eef15ae5 	fsqrts	s11, s11
  447938:	eeb16ac6 	fsqrts	s12, s12
  44793c:	ee436a87 	fmacs	s13, s7, s14
  447940:	ee446a03 	fmacs	s13, s8, s6
  447944:	ee256a86 	fmuls	s12, s11, s12
  447948:	ee866a86 	fdivs	s12, s13, s12
  44794c:	eef76a00 	fconsts	s13, #112
  447950:	eeb46ae6 	fcmpes	s12, s13
  447954:	eef1fa10 	fmstat
  447958:	da00017f 	ble	447f5c <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x824>
  44795c:	eeb76b00 	fconstd	d6, #112
  447960:	eebf3b00 	fconstd	d3, #240
  447964:	eeb46bc3 	fcmped	d6, d3
  447968:	eef1fa10 	fmstat
  44796c:	4a000183 	bmi	447f80 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x848>
  447970:	ee377a64 	fsubs	s14, s14, s9
  447974:	ed867a00 	fsts	s14, [r6]
  447978:	edd76a01 	flds	s13, [r7, #4]
  44797c:	ee776ae6 	fsubs	s13, s15, s13
  447980:	ee667aa6 	fmuls	s15, s13, s13
  447984:	edc66a01 	fsts	s13, [r6, #4]
  447988:	edd76a02 	flds	s13, [r7, #8]
  44798c:	ee477a07 	fmacs	s15, s14, s14
  447990:	ee355a66 	fsubs	s10, s10, s13
  447994:	ee457a05 	fmacs	s15, s10, s10
  447998:	ed865a02 	fsts	s10, [r6, #8]
  44799c:	eef57a40 	fcmpzs	s15
  4479a0:	eef1fa10 	fmstat
  4479a4:	1a00027b 	bne	448398 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0xc60>
  4479a8:	e30038b8 	movw	r3, #2232	; 0x8b8
  4479ac:	e3a08c01 	mov	r8, #256	; 0x100
  4479b0:	e3a09000 	mov	r9, #0	; 0x0
  4479b4:	e18500d3 	ldrd	r0, [r5, r3]
  4479b8:	e0002008 	and	r2, r0, r8
  4479bc:	e0013009 	and	r3, r1, r9
  4479c0:	e3520c01 	cmp	r2, #256	; 0x100
  4479c4:	0a000294 	beq	44841c <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0xce4>
  4479c8:	e1a00005 	mov	r0, r5
  4479cc:	ed948a2b 	flds	s16, [r4, #172]
  4479d0:	edd48a2c 	flds	s17, [r4, #176]
  4479d4:	eb048cca 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  4479d8:	e3500000 	cmp	r0, #0	; 0x0
  4479dc:	0a000009 	beq	447a08 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x2d0>
  4479e0:	e59d3030 	ldr	r3, [sp, #48]
  4479e4:	e59d1038 	ldr	r1, [sp, #56]
  4479e8:	e59dc030 	ldr	ip, [sp, #48]
  4479ec:	e7932001 	ldr	r2, [r3, r1]
  4479f0:	ed928a00 	flds	s16, [r2]
  4479f4:	e59f3168 	ldr	r3, [pc, #360]	; 447b64 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x42c>
  4479f8:	eeb88ac8 	fsitos	s16, s16
  4479fc:	e79c3003 	ldr	r3, [ip, r3]
  447a00:	edd38a00 	flds	s17, [r3]
  447a04:	eef88ae8 	fsitos	s17, s17
  447a08:	eeb58a40 	fcmpzs	s16
  447a0c:	eef1fa10 	fmstat
  447a10:	1a000161 	bne	447f9c <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x864>
  447a14:	eef58a40 	fcmpzs	s17
  447a18:	eef1fa10 	fmstat
  447a1c:	1a00015e 	bne	447f9c <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x864>
  447a20:	edd67a00 	flds	s15, [r6]
  447a24:	edcd7a83 	fsts	s15, [sp, #524]
  447a28:	edd67a01 	flds	s15, [r6, #4]
  447a2c:	edcd7a84 	fsts	s15, [sp, #528]
  447a30:	edd67a02 	flds	s15, [r6, #8]
  447a34:	edcd7a85 	fsts	s15, [sp, #532]
  447a38:	e1a00004 	mov	r0, r4
  447a3c:	ebfff765 	bl	4457d8 <_ZN6Weapon12registerShotEv>
  447a40:	e1a00004 	mov	r0, r4
  447a44:	eb000912 	bl	449e94 <_ZNK6Weapon12isProjectileEv>
  447a48:	e3500000 	cmp	r0, #0	; 0x0
  447a4c:	1a0001f9 	bne	448238 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0xb00>
  447a50:	e5943080 	ldr	r3, [r4, #128]
  447a54:	e3530020 	cmp	r3, #32	; 0x20
  447a58:	0a000386 	beq	448878 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x1140>
  447a5c:	eddd6a84 	flds	s13, [sp, #528]
  447a60:	ee267aa6 	fmuls	s14, s13, s13
  447a64:	ed9d6a83 	flds	s12, [sp, #524]
  447a68:	eddd5a85 	flds	s11, [sp, #532]
  447a6c:	eddf7a44 	flds	s15, [pc, #272]
  447a70:	edcd7a4c 	fsts	s15, [sp, #304]
  447a74:	edcd7a4d 	fsts	s15, [sp, #308]
  447a78:	edcd7a4e 	fsts	s15, [sp, #312]
  447a7c:	edcd7a4f 	fsts	s15, [sp, #316]
  447a80:	edcd7a4a 	fsts	s15, [sp, #296]
  447a84:	edcd7a4b 	fsts	s15, [sp, #300]
  447a88:	ee067a06 	fmacs	s14, s12, s12
  447a8c:	ee057aa5 	fmacs	s14, s11, s11
  447a90:	eeb47a67 	fcmps	s14, s15
  447a94:	eef1fa10 	fmstat
  447a98:	1a000225 	bne	448334 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0xbfc>
  447a9c:	e1a00004 	mov	r0, r4
  447aa0:	e3a08000 	mov	r8, #0	; 0x0
  447aa4:	e58d8224 	str	r8, [sp, #548]
  447aa8:	eb0008a7 	bl	449d4c <_ZNK6Weapon8getRangeEv>
  447aac:	ed9d7a85 	flds	s14, [sp, #532]
  447ab0:	e3a0c001 	mov	ip, #1	; 0x1
  447ab4:	e1a0300c 	mov	r3, ip
  447ab8:	e1a01007 	mov	r1, r7
  447abc:	e28d2f47 	add	r2, sp, #284	; 0x11c
  447ac0:	e28def4d 	add	lr, sp, #308	; 0x134
  447ac4:	e58dc000 	str	ip, [sp]
  447ac8:	e28d9f4a 	add	r9, sp, #296	; 0x128
  447acc:	e58dc008 	str	ip, [sp, #8]
  447ad0:	e28dcf89 	add	ip, sp, #548	; 0x224
  447ad4:	e58d8018 	str	r8, [sp, #24]
  447ad8:	e58de034 	str	lr, [sp, #52]
  447adc:	e58d8004 	str	r8, [sp, #4]
  447ae0:	e58dc014 	str	ip, [sp, #20]
  447ae4:	e58de00c 	str	lr, [sp, #12]
  447ae8:	e58d9010 	str	r9, [sp, #16]
  447aec:	ee050a10 	fmsr	s10, r0
  447af0:	eef87ac5 	fsitos	s15, s10
  447af4:	e1a00005 	mov	r0, r5
  447af8:	ee676a87 	fmuls	s13, s15, s14
  447afc:	ed9d7a83 	flds	s14, [sp, #524]
  447b00:	edcd6a49 	fsts	s13, [sp, #292]
  447b04:	ee277a87 	fmuls	s14, s15, s14
  447b08:	eddd6a84 	flds	s13, [sp, #528]
  447b0c:	ee677aa6 	fmuls	s15, s15, s13
  447b10:	ed8d7a47 	fsts	s14, [sp, #284]
  447b14:	edcd7a48 	fsts	s15, [sp, #288]
  447b18:	ebfe13ad 	bl	3cc9d4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi>
  447b1c:	e59d3224 	ldr	r3, [sp, #548]
  447b20:	e1530008 	cmp	r3, r8
  447b24:	e2200001 	eor	r0, r0, #1	; 0x1
  447b28:	e6ef0070 	uxtb	r0, r0
  447b2c:	e58d0028 	str	r0, [sp, #40]
  447b30:	0a000301 	beq	44873c <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x1004>
  447b34:	e5933020 	ldr	r3, [r3, #32]
  447b38:	e59330a4 	ldr	r3, [r3, #164]
  447b3c:	e1530008 	cmp	r3, r8
  447b40:	15938000 	ldrne	r8, [r3]
  447b44:	0a0002fc 	beq	44873c <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x1004>
  447b48:	ea00000e 	b	447b88 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x450>
  447b4c:	00a3dd48 	.word	0x00a3dd48
  447b50:	008ef258 	.word	0x008ef258
  447b54:	00004728 	.word	0x00004728
  447b58:	008e2740 	.word	0x008e2740
  447b5c:	008ef220 	.word	0x008ef220
  447b60:	008e2724 	.word	0x008e2724
  447b64:	00003a24 	.word	0x00003a24
  447b68:	000047e0 	.word	0x000047e0
  447b6c:	00003748 	.word	0x00003748
  447b70:	80000000 	.word	0x80000000
  447b74:	b33bbd2e 	.word	0xb33bbd2e
  447b78:	34000000 	.word	0x34000000
  447b7c:	42c80000 	.word	0x42c80000
  447b80:	47435000 	.word	0x47435000
  447b84:	00000000 	.word	0x00000000
  447b88:	e59d0028 	ldr	r0, [sp, #40]
  447b8c:	e3500000 	cmp	r0, #0	; 0x0
  447b90:	0a000213 	beq	4483e4 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0xcac>
  447b94:	eddd7a4d 	flds	s15, [sp, #308]
  447b98:	edcd7a83 	fsts	s15, [sp, #524]
  447b9c:	eddd7a4e 	flds	s15, [sp, #312]
  447ba0:	edcd7a84 	fsts	s15, [sp, #528]
  447ba4:	eddd7a4f 	flds	s15, [sp, #316]
  447ba8:	edcd7a85 	fsts	s15, [sp, #532]
  447bac:	e1a00004 	mov	r0, r4
  447bb0:	e594b0d4 	ldr	fp, [r4, #212]
  447bb4:	eb000858 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  447bb8:	e7e0b55b 	ubfx	fp, fp, #10, #1
  447bbc:	e3500012 	cmp	r0, #18	; 0x12
  447bc0:	0a000008 	beq	447be8 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x4b0>
  447bc4:	ebfd80a8 	bl	3a7e6c <_ZN9GS3DStuff16GetBulletManagerEv>
  447bc8:	e59d3028 	ldr	r3, [sp, #40]
  447bcc:	e1a01007 	mov	r1, r7
  447bd0:	e28d2f83 	add	r2, sp, #524	; 0x20c
  447bd4:	e58d9000 	str	r9, [sp]
  447bd8:	edd47a25 	flds	s15, [r4, #148]
  447bdc:	e58db008 	str	fp, [sp, #8]
  447be0:	edcd7a01 	fsts	s15, [sp, #4]
  447be4:	eb00f884 	bl	485dfc <_ZN18BulletTraceManager15PlayBulletTraceERKN6glitch4core8vector3dIfEES5_bS5_fNS_11eImpactSizeE>
  447be8:	e5d5373a 	ldrb	r3, [r5, #1850]
  447bec:	e3530000 	cmp	r3, #0	; 0x0
  447bf0:	0a000010 	beq	447c38 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x500>
  447bf4:	e1a00005 	mov	r0, r5
  447bf8:	e28d1e11 	add	r1, sp, #272	; 0x110
  447bfc:	e28d2f41 	add	r2, sp, #260	; 0x104
  447c00:	e1a03008 	mov	r3, r8
  447c04:	eddd7a83 	flds	s15, [sp, #524]
  447c08:	ed9d7a85 	flds	s14, [sp, #532]
  447c0c:	edcd7a41 	fsts	s15, [sp, #260]
  447c10:	eddd7a84 	flds	s15, [sp, #528]
  447c14:	edcd7a42 	fsts	s15, [sp, #264]
  447c18:	edd77a00 	flds	s15, [r7]
  447c1c:	ed8d7a43 	fsts	s14, [sp, #268]
  447c20:	ed977a01 	flds	s14, [r7, #4]
  447c24:	edcd7a44 	fsts	s15, [sp, #272]
  447c28:	edd77a02 	flds	s15, [r7, #8]
  447c2c:	ed8d7a45 	fsts	s14, [sp, #276]
  447c30:	edcd7a46 	fsts	s15, [sp, #280]
  447c34:	eb052279 	bl	590620 <_ZN9Character14debugWeaponAddEN6glitch4core8vector3dIfEES3_P11LevelObject>
  447c38:	e3580000 	cmp	r8, #0	; 0x0
  447c3c:	0a0000a4 	beq	447ed4 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x79c>
  447c40:	e5983000 	ldr	r3, [r8]
  447c44:	e1a00004 	mov	r0, r4
  447c48:	e593c0d0 	ldr	ip, [r3, #208]
  447c4c:	e58dc020 	str	ip, [sp, #32]
  447c50:	eb000850 	bl	449d98 <_ZNK6Weapon9getDamageEv>
  447c54:	e594e050 	ldr	lr, [r4, #80]
  447c58:	e1a03005 	mov	r3, r5
  447c5c:	e59420d8 	ldr	r2, [r4, #216]
  447c60:	e59dc020 	ldr	ip, [sp, #32]
  447c64:	e58de000 	str	lr, [sp]
  447c68:	e1a01000 	mov	r1, r0
  447c6c:	e1a00008 	mov	r0, r8
  447c70:	e12fff3c 	blx	ip
  447c74:	e598c04c 	ldr	ip, [r8, #76]
  447c78:	e3a01000 	mov	r1, #0	; 0x0
  447c7c:	e1cc21d8 	ldrd	r2, [ip, #24]
  447c80:	e0033001 	and	r3, r3, r1
  447c84:	e1a0e000 	mov	lr, r0
  447c88:	e3a00002 	mov	r0, #2	; 0x2
  447c8c:	e0022000 	and	r2, r2, r0
  447c90:	e1921003 	orrs	r1, r2, r3
  447c94:	0a000049 	beq	447dc0 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x688>
  447c98:	e35e0000 	cmp	lr, #0	; 0x0
  447c9c:	0a000047 	beq	447dc0 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x688>
  447ca0:	e1a00004 	mov	r0, r4
  447ca4:	eb00081c 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  447ca8:	e2401013 	sub	r1, r0, #19	; 0x13
  447cac:	e350001f 	cmp	r0, #31	; 0x1f
  447cb0:	13510002 	cmpne	r1, #2	; 0x2
  447cb4:	83a01000 	movhi	r1, #0	; 0x0
  447cb8:	93a01001 	movls	r1, #1	; 0x1
  447cbc:	8a000331 	bhi	448988 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x1250>
  447cc0:	e5953000 	ldr	r3, [r5]
  447cc4:	e1a00005 	mov	r0, r5
  447cc8:	e1a0e00f 	mov	lr, pc
  447ccc:	e593f070 	ldr	pc, [r3, #112]
  447cd0:	e28db0a0 	add	fp, sp, #160	; 0xa0
  447cd4:	e890000f 	ldm	r0, {r0, r1, r2, r3}
  447cd8:	e88b000f 	stm	fp, {r0, r1, r2, r3}
  447cdc:	e28d00f8 	add	r0, sp, #248	; 0xf8
  447ce0:	e5983000 	ldr	r3, [r8]
  447ce4:	e1a01008 	mov	r1, r8
  447ce8:	e1a0e00f 	mov	lr, pc
  447cec:	e593f078 	ldr	pc, [r3, #120]
  447cf0:	ed9d7a4b 	flds	s14, [sp, #300]
  447cf4:	eddd7a3f 	flds	s15, [sp, #252]
  447cf8:	ee677a27 	fmuls	s15, s14, s15
  447cfc:	eddd6a4a 	flds	s13, [sp, #296]
  447d00:	ed9d7a3e 	flds	s14, [sp, #248]
  447d04:	ee467a87 	fmacs	s15, s13, s14
  447d08:	ed9d7a40 	flds	s14, [sp, #256]
  447d0c:	eddd6a4c 	flds	s13, [sp, #304]
  447d10:	ee467a87 	fmacs	s15, s13, s14
  447d14:	eeb77a00 	fconsts	s14, #112
  447d18:	eef47ac7 	fcmpes	s15, s14
  447d1c:	eef1fa10 	fmstat
  447d20:	da000374 	ble	448af8 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x13c0>
  447d24:	e1a00004 	mov	r0, r4
  447d28:	e3a01000 	mov	r1, #0	; 0x0
  447d2c:	eb000ac9 	bl	44a858 <_ZNK6Weapon23getWeaponDeathAnimationEb>
  447d30:	ed9d3a2b 	flds	s6, [sp, #172]
  447d34:	eef06a43 	fcpys	s13, s6
  447d38:	ed9d4a28 	flds	s8, [sp, #160]
  447d3c:	ed1f5a75 	flds	s10, [pc, #-468]
  447d40:	ed5f4a71 	flds	s9, [pc, #-452]
  447d44:	eddd5a2a 	flds	s11, [sp, #168]
  447d48:	ed5f3a77 	flds	s7, [pc, #-476]
  447d4c:	ed9d6a29 	flds	s12, [sp, #164]
  447d50:	ee247a05 	fmuls	s14, s8, s10
  447d54:	ee637a05 	fmuls	s15, s6, s10
  447d58:	ee632a24 	fmuls	s5, s6, s9
  447d5c:	e1a0c000 	mov	ip, r0
  447d60:	ee456aa3 	fmacs	s13, s11, s7
  447d64:	ee137a23 	fmscs	s14, s6, s7
  447d68:	ee447a23 	fmacs	s15, s8, s7
  447d6c:	ee462a23 	fmacs	s5, s12, s7
  447d70:	ee466a05 	fmacs	s13, s12, s10
  447d74:	ee067a64 	fnmacs	s14, s12, s9
  447d78:	ee457aa4 	fmacs	s15, s11, s9
  447d7c:	ee743a22 	fadds	s7, s8, s5
  447d80:	ee446a64 	fnmacs	s13, s8, s9
  447d84:	ee453ac5 	fnmacs	s7, s11, s10
  447d88:	edcd6a2a 	fsts	s13, [sp, #168]
  447d8c:	ee377a65 	fsubs	s14, s14, s11
  447d90:	edcd3a29 	fsts	s7, [sp, #164]
  447d94:	ee777ac6 	fsubs	s15, s15, s12
  447d98:	ed8d7a2b 	fsts	s14, [sp, #172]
  447d9c:	edcd7a28 	fsts	s15, [sp, #160]
  447da0:	e5983000 	ldr	r3, [r8]
  447da4:	e1a0100b 	mov	r1, fp
  447da8:	e58dc020 	str	ip, [sp, #32]
  447dac:	e1a00008 	mov	r0, r8
  447db0:	e1a0e00f 	mov	lr, pc
  447db4:	e593f084 	ldr	pc, [r3, #132]
  447db8:	e59dc020 	ldr	ip, [sp, #32]
  447dbc:	ea0002f4 	b	448994 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x125c>
  447dc0:	e5dc3020 	ldrb	r3, [ip, #32]
  447dc4:	e3530000 	cmp	r3, #0	; 0x0
  447dc8:	0a000041 	beq	447ed4 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x79c>
  447dcc:	e35b0001 	cmp	fp, #1	; 0x1
  447dd0:	1a00003f 	bne	447ed4 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x79c>
  447dd4:	edd76a00 	flds	s13, [r7]
  447dd8:	ed977a01 	flds	s14, [r7, #4]
  447ddc:	ed9d8a83 	flds	s16, [sp, #524]
  447de0:	eddd8a84 	flds	s17, [sp, #528]
  447de4:	ee388a66 	fsubs	s16, s16, s13
  447de8:	edd77a02 	flds	s15, [r7, #8]
  447dec:	ed9daa85 	flds	s20, [sp, #532]
  447df0:	ee788ac7 	fsubs	s17, s17, s14
  447df4:	ee289a08 	fmuls	s18, s16, s16
  447df8:	ee689aa8 	fmuls	s19, s17, s17
  447dfc:	ee3aaa67 	fsubs	s20, s20, s15
  447e00:	ee797a29 	fadds	s15, s18, s19
  447e04:	ee4a7a0a 	fmacs	s15, s20, s20
  447e08:	eef57a40 	fcmpzs	s15
  447e0c:	eef1fa10 	fmstat
  447e10:	1a000346 	bne	448b30 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x13f8>
  447e14:	e59d3224 	ldr	r3, [sp, #548]
  447e18:	e5932020 	ldr	r2, [r3, #32]
  447e1c:	edd2aa22 	flds	s21, [r2, #136]
  447e20:	eef5aac0 	fcmpezs	s21
  447e24:	eef1fa10 	fmstat
  447e28:	ca000351 	bgt	448b74 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x143c>
  447e2c:	ee399a29 	fadds	s18, s18, s19
  447e30:	ed5f7ab0 	flds	s15, [pc, #-704]
  447e34:	e5933020 	ldr	r3, [r3, #32]
  447e38:	ed9d7a4e 	flds	s14, [sp, #312]
  447e3c:	e5932000 	ldr	r2, [r3]
  447e40:	eeb19ac9 	fsqrts	s18, s18
  447e44:	eeb49ae7 	fcmpes	s18, s15
  447e48:	eef1fa10 	fmstat
  447e4c:	5ef77a00 	fconstspl	s15, #112
  447e50:	5ec77a89 	fdivspl	s15, s15, s18
  447e54:	5e688aa7 	fmulspl	s17, s17, s15
  447e58:	5e288a27 	fmulspl	s16, s16, s15
  447e5c:	e3520002 	cmp	r2, #2	; 0x2
  447e60:	eddd7a4d 	flds	s15, [sp, #308]
  447e64:	1a00001a 	bne	447ed4 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x79c>
  447e68:	ed5f5abd 	flds	s11, [pc, #-756]
  447e6c:	ee873a25 	fdivs	s6, s14, s11
  447e70:	e1d320b4 	ldrh	r2, [r3, #4]
  447e74:	ed1f6abf 	flds	s12, [pc, #-764]
  447e78:	ed937a12 	flds	s14, [r3, #72]
  447e7c:	edd33a11 	flds	s7, [r3, #68]
  447e80:	e3120b01 	tst	r2, #1024	; 0x400
  447e84:	0d5f6ac2 	fldseq	s13, [pc, #-776]
  447e88:	0dc36a28 	fstseq	s13, [r3, #160]
  447e8c:	edd34a18 	flds	s9, [r3, #96]
  447e90:	ed935a19 	flds	s10, [r3, #100]
  447e94:	ed934a1a 	flds	s8, [r3, #104]
  447e98:	03822b01 	orreq	r2, r2, #1024	; 0x400
  447e9c:	01c320b4 	strheq	r2, [r3, #4]
  447ea0:	eec75aa5 	fdivs	s11, s15, s11
  447ea4:	ee686a06 	fmuls	s13, s16, s12
  447ea8:	ee737a47 	fsubs	s15, s6, s14
  447eac:	ee287a86 	fmuls	s14, s17, s12
  447eb0:	ee667aa7 	fmuls	s15, s13, s15
  447eb4:	ee356ae3 	fsubs	s12, s11, s7
  447eb8:	ee577a06 	fmscs	s15, s14, s12
  447ebc:	ee746aa6 	fadds	s13, s9, s13
  447ec0:	ee747a27 	fadds	s15, s8, s15
  447ec4:	edc36a18 	fsts	s13, [r3, #96]
  447ec8:	ee357a07 	fadds	s14, s10, s14
  447ecc:	edc37a1a 	fsts	s15, [r3, #104]
  447ed0:	ed837a19 	fsts	s14, [r3, #100]
  447ed4:	e59430c0 	ldr	r3, [r4, #192]
  447ed8:	e28aa001 	add	sl, sl, #1	; 0x1
  447edc:	e153000a 	cmp	r3, sl
  447ee0:	cafffe4d 	bgt	44781c <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0xe4>
  447ee4:	e59db030 	ldr	fp, [sp, #48]
  447ee8:	e5953000 	ldr	r3, [r5]
  447eec:	e1a00005 	mov	r0, r5
  447ef0:	e1a0e00f 	mov	lr, pc
  447ef4:	e593f184 	ldr	pc, [r3, #388]
  447ef8:	e3500000 	cmp	r0, #0	; 0x0
  447efc:	1a000347 	bne	448c20 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x14e8>
  447f00:	e51f23a0 	ldr	r2, [pc, #-928]	; 447b68 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x430>
  447f04:	e3073abc 	movw	r3, #31420	; 0x7abc
  447f08:	e3403001 	movt	r3, #1	; 0x1
  447f0c:	e51f63a8 	ldr	r6, [pc, #-936]	; 447b6c <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x434>
  447f10:	e79b2002 	ldr	r2, [fp, r2]
  447f14:	e5922000 	ldr	r2, [r2]
  447f18:	e7923003 	ldr	r3, [r2, r3]
  447f1c:	e593301c 	ldr	r3, [r3, #28]
  447f20:	e1a00003 	mov	r0, r3
  447f24:	e5933000 	ldr	r3, [r3]
  447f28:	e1a0e00f 	mov	lr, pc
  447f2c:	e593f010 	ldr	pc, [r3, #16]
  447f30:	e79b3006 	ldr	r3, [fp, r6]
  447f34:	e58400f4 	str	r0, [r4, #244]
  447f38:	e5933000 	ldr	r3, [r3]
  447f3c:	e1530005 	cmp	r3, r5
  447f40:	0a0003b0 	beq	448e08 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x16d0>
  447f44:	e1a00004 	mov	r0, r4
  447f48:	e1a01005 	mov	r1, r5
  447f4c:	ebfffbdd 	bl	446ec8 <_ZN6Weapon14playShootSoundEP9Character>
  447f50:	e28ddf8b 	add	sp, sp, #556	; 0x22c
  447f54:	ecbd8b0c 	vldmia	sp!, {d8-d13}
  447f58:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  447f5c:	eeff6a00 	fconsts	s13, #240
  447f60:	eeb46ae6 	fcmpes	s12, s13
  447f64:	eef1fa10 	fmstat
  447f68:	4a000208 	bmi	448790 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x1058>
  447f6c:	eeb73b00 	fconstd	d3, #112
  447f70:	eeb76ac6 	fcvtds	d6, s12
  447f74:	eeb46bc3 	fcmped	d6, d3
  447f78:	eef1fa10 	fmstat
  447f7c:	dafffe77 	ble	447960 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x228>
  447f80:	ec510b16 	vmov	r0, r1, d6
  447f84:	ebfca3f2 	bl	370f54 <_ZN3glf11GlobalsBaseD1Ev-0x5f4>
  447f88:	edd74a00 	flds	s9, [r7]
  447f8c:	ed965a02 	flds	s10, [r6, #8]
  447f90:	ed967a00 	flds	s14, [r6]
  447f94:	edd67a01 	flds	s15, [r6, #4]
  447f98:	eafffe74 	b	447970 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x238>
  447f9c:	e5953000 	ldr	r3, [r5]
  447fa0:	e1a00005 	mov	r0, r5
  447fa4:	e1a0e00f 	mov	lr, pc
  447fa8:	e593f144 	ldr	pc, [r3, #324]
  447fac:	ee788ac8 	fsubs	s17, s17, s16
  447fb0:	edd46a2a 	flds	s13, [r4, #168]
  447fb4:	e2851ea3 	add	r1, r5, #2608	; 0xa30
  447fb8:	edd17a00 	flds	s15, [r1]
  447fbc:	e3018979 	movw	r8, #6521	; 0x1979
  447fc0:	e340828c 	movt	r8, #652	; 0x28c
  447fc4:	e3a090c9 	mov	r9, #201	; 0xc9
  447fc8:	eddf9aec 	flds	s19, [pc, #944]
  447fcc:	ee088aa6 	fmacs	s16, s17, s13
  447fd0:	eeb69a00 	fconsts	s18, #96
  447fd4:	e3500000 	cmp	r0, #0	; 0x0
  447fd8:	1285eea3 	addne	lr, r5, #2608	; 0xa30
  447fdc:	02850ea2 	addeq	r0, r5, #2592	; 0xa20
  447fe0:	128ee004 	addne	lr, lr, #4	; 0x4
  447fe4:	0280000c 	addeq	r0, r0, #12	; 0xc
  447fe8:	1d9e7a00 	fldsne	s14, [lr]
  447fec:	0d907a00 	fldseq	s14, [r0]
  447ff0:	ee677a27 	fmuls	s15, s14, s15
  447ff4:	ee288a27 	fmuls	s16, s16, s15
  447ff8:	ed848a29 	fsts	s16, [r4, #164]
  447ffc:	ebfca539 	bl	3714e8 <_ZN3glf11GlobalsBaseD1Ev-0x60>
  448000:	ee686a09 	fmuls	s13, s16, s18
  448004:	ed9f7ade 	flds	s14, [pc, #888]
  448008:	ee267a87 	fmuls	s14, s13, s14
  44800c:	e0c23098 	smull	r3, r2, r8, r0
  448010:	e1a03fc0 	asr	r3, r0, #31
  448014:	e06330c2 	rsb	r3, r3, r2, asr #1
  448018:	e0630399 	mls	r3, r9, r3, r0
  44801c:	e2433064 	sub	r3, r3, #100	; 0x64
  448020:	ee073a90 	fmsr	s15, r3
  448024:	eef87ae7 	fsitos	s15, s15
  448028:	ee677a27 	fmuls	s15, s14, s15
  44802c:	ee278aa9 	fmuls	s16, s15, s19
  448030:	ebfca52c 	bl	3714e8 <_ZN3glf11GlobalsBaseD1Ev-0x60>
  448034:	eddf7ad3 	flds	s15, [pc, #844]
  448038:	ee288a09 	fmuls	s16, s16, s18
  44803c:	e0c8c098 	smull	ip, r8, r8, r0
  448040:	e1a03fc0 	asr	r3, r0, #31
  448044:	e06380c8 	rsb	r8, r3, r8, asr #1
  448048:	e0680899 	mls	r8, r9, r8, r0
  44804c:	ee180a10 	fmrs	r0, s16
  448050:	e2488064 	sub	r8, r8, #100	; 0x64
  448054:	ee078a10 	fmsr	s14, r8
  448058:	eeb87ac7 	fsitos	s14, s14
  44805c:	ee677a27 	fmuls	s15, s14, s15
  448060:	ee678aa9 	fmuls	s17, s15, s19
  448064:	ebfca477 	bl	371248 <_ZN3glf11GlobalsBaseD1Ev-0x300>
  448068:	eddf7ac7 	flds	s15, [pc, #796]
  44806c:	ee688a89 	fmuls	s17, s17, s18
  448070:	ee0a0a10 	fmsr	s20, r0
  448074:	ee180a10 	fmrs	r0, s16
  448078:	ee2a8a27 	fmuls	s16, s20, s15
  44807c:	ebfca384 	bl	370e94 <_ZN3glf11GlobalsBaseD1Ev-0x6b4>
  448080:	ee0b0a10 	fmsr	s22, r0
  448084:	ee180a90 	fmrs	r0, s17
  448088:	ebfca46e 	bl	371248 <_ZN3glf11GlobalsBaseD1Ev-0x300>
  44808c:	ed96ca00 	flds	s24, [r6]
  448090:	edd6ba01 	flds	s23, [r6, #4]
  448094:	edd6aa02 	flds	s21, [r6, #8]
  448098:	ee070a90 	fmsr	s15, r0
  44809c:	ee180a90 	fmrs	r0, s17
  4480a0:	ee6a9aa7 	fmuls	s19, s21, s15
  4480a4:	ee6c8a27 	fmuls	s17, s24, s15
  4480a8:	ee2b9aa7 	fmuls	s18, s23, s15
  4480ac:	ebfca378 	bl	370e94 <_ZN3glf11GlobalsBaseD1Ev-0x6b4>
  4480b0:	ee2b5a29 	fmuls	s10, s22, s19
  4480b4:	ee286a29 	fmuls	s12, s16, s19
  4480b8:	ee060a90 	fmsr	s13, r0
  4480bc:	ee684a26 	fmuls	s9, s16, s13
  4480c0:	eef07a64 	fcpys	s15, s9
  4480c4:	ee4b7a09 	fmacs	s15, s22, s18
  4480c8:	ee0a5a26 	fmacs	s10, s20, s13
  4480cc:	ee4b4a28 	fmacs	s9, s22, s17
  4480d0:	ee287a28 	fmuls	s14, s16, s17
  4480d4:	ee767a27 	fadds	s15, s12, s15
  4480d8:	ee355a07 	fadds	s10, s10, s14
  4480dc:	ee4a7a68 	fnmacs	s15, s20, s17
  4480e0:	ee1b7a26 	fmscs	s14, s22, s13
  4480e4:	ee4a4a09 	fmacs	s9, s20, s18
  4480e8:	ee685a09 	fmuls	s11, s16, s18
  4480ec:	eeb0ba47 	fcpys	s22, s14
  4480f0:	ee2c7a27 	fmuls	s14, s24, s15
  4480f4:	ee744ac6 	fsubs	s9, s9, s12
  4480f8:	ee355a65 	fsubs	s10, s10, s11
  4480fc:	ee1b7aa4 	fmscs	s14, s23, s9
  448100:	ee2b6a85 	fmuls	s12, s23, s10
  448104:	ee6a6aa4 	fmuls	s13, s21, s9
  448108:	ee3bba65 	fsubs	s22, s22, s11
  44810c:	ee1a6aa7 	fmscs	s12, s21, s15
  448110:	ee5c6a05 	fmscs	s13, s24, s10
  448114:	ee0aba69 	fnmacs	s22, s20, s19
  448118:	ee244a87 	fmuls	s8, s9, s14
  44811c:	ee3bba0b 	fadds	s22, s22, s22
  448120:	ee154a06 	fmscs	s8, s10, s12
  448124:	ee255a26 	fmuls	s10, s10, s13
  448128:	ee4bba26 	fmacs	s23, s22, s13
  44812c:	ee175a87 	fmscs	s10, s15, s14
  448130:	ee675a86 	fmuls	s11, s15, s12
  448134:	ee344a04 	fadds	s8, s8, s8
  448138:	ee0bca06 	fmacs	s24, s22, s12
  44813c:	ee74ba2b 	fadds	s23, s8, s23
  448140:	ee545aa6 	fmscs	s11, s9, s13
  448144:	edcdba84 	fsts	s23, [sp, #528]
  448148:	ee355a05 	fadds	s10, s10, s10
  44814c:	ee6b7aab 	fmuls	s15, s23, s23
  448150:	ee35ca0c 	fadds	s24, s10, s24
  448154:	ee4baa07 	fmacs	s21, s22, s14
  448158:	ed8dca83 	fsts	s24, [sp, #524]
  44815c:	ee4c7a0c 	fmacs	s15, s24, s24
  448160:	ee755aa5 	fadds	s11, s11, s11
  448164:	ee75aaaa 	fadds	s21, s11, s21
  448168:	ee4a7aaa 	fmacs	s15, s21, s21
  44816c:	edcdaa85 	fsts	s21, [sp, #532]
  448170:	eef57a40 	fcmpzs	s15
  448174:	eef1fa10 	fmstat
  448178:	0afffe2e 	beq	447a38 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x300>
  44817c:	eeb17ae7 	fsqrts	s14, s15
  448180:	eeb47a47 	fcmps	s14, s14
  448184:	eef1fa10 	fmstat
  448188:	0a000002 	beq	448198 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0xa60>
  44818c:	ee170a90 	fmrs	r0, s15
  448190:	ebfca1a4 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  448194:	ee070a10 	fmsr	s14, r0
  448198:	eef77a00 	fconsts	s15, #112
  44819c:	eec77a87 	fdivs	s15, s15, s14
  4481a0:	ed9d7a85 	flds	s14, [sp, #532]
  4481a4:	ee676a27 	fmuls	s13, s14, s15
  4481a8:	ed9d7a83 	flds	s14, [sp, #524]
  4481ac:	edcd6a85 	fsts	s13, [sp, #532]
  4481b0:	ee277a27 	fmuls	s14, s14, s15
  4481b4:	eddd6a84 	flds	s13, [sp, #528]
  4481b8:	ee667aa7 	fmuls	s15, s13, s15
  4481bc:	ed8d7a83 	fsts	s14, [sp, #524]
  4481c0:	edcd7a84 	fsts	s15, [sp, #528]
  4481c4:	eafffe1b 	b	447a38 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x300>
  4481c8:	eb02e4f5 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  4481cc:	eb02e7c1 	bl	5020d8 <_ZNK13CameraManager11getPositionEv>
  4481d0:	edd07a00 	flds	s15, [r0]
  4481d4:	edc77a00 	fsts	s15, [r7]
  4481d8:	edd07a01 	flds	s15, [r0, #4]
  4481dc:	edc77a01 	fsts	s15, [r7, #4]
  4481e0:	edd07a02 	flds	s15, [r0, #8]
  4481e4:	edc77a02 	fsts	s15, [r7, #8]
  4481e8:	eb02e4ed 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  4481ec:	e1a01000 	mov	r1, r0
  4481f0:	e28d0c02 	add	r0, sp, #512	; 0x200
  4481f4:	eb02e7d7 	bl	502158 <_ZNK13CameraManager9getLookAtEv>
  4481f8:	edd76a00 	flds	s13, [r7]
  4481fc:	ed9d6a80 	flds	s12, [sp, #512]
  448200:	ee766a66 	fsubs	s13, s12, s13
  448204:	ed977a01 	flds	s14, [r7, #4]
  448208:	edd77a02 	flds	s15, [r7, #8]
  44820c:	ed9d6a81 	flds	s12, [sp, #516]
  448210:	e1a00004 	mov	r0, r4
  448214:	ee367a47 	fsubs	s14, s12, s14
  448218:	edcd6a83 	fsts	s13, [sp, #524]
  44821c:	eddd6a82 	flds	s13, [sp, #520]
  448220:	ee767ae7 	fsubs	s15, s13, s15
  448224:	ed8d7a84 	fsts	s14, [sp, #528]
  448228:	edcd7a85 	fsts	s15, [sp, #532]
  44822c:	eb000718 	bl	449e94 <_ZNK6Weapon12isProjectileEv>
  448230:	e3500000 	cmp	r0, #0	; 0x0
  448234:	0afffe05 	beq	447a50 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x318>
  448238:	e1a00004 	mov	r0, r4
  44823c:	eb000735 	bl	449f18 <_ZNK6Weapon9isGrenadeEv>
  448240:	e3500000 	cmp	r0, #0	; 0x0
  448244:	1a0001c9 	bne	448970 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x1238>
  448248:	e5952960 	ldr	r2, [r5, #2400]
  44824c:	e1a01005 	mov	r1, r5
  448250:	e5940100 	ldr	r0, [r4, #256]
  448254:	e28d8f62 	add	r8, sp, #392	; 0x188
  448258:	ebffedfa 	bl	443a48 <_ZN10Projectile11setLauncherEP9CharacterP11LevelObject>
  44825c:	e1a01004 	mov	r1, r4
  448260:	e1a00008 	mov	r0, r8
  448264:	eddd7a83 	flds	s15, [sp, #524]
  448268:	edcd7a5f 	fsts	s15, [sp, #380]
  44826c:	eddd7a84 	flds	s15, [sp, #528]
  448270:	edcd7a60 	fsts	s15, [sp, #384]
  448274:	eddd7a85 	flds	s15, [sp, #532]
  448278:	edcd7a61 	fsts	s15, [sp, #388]
  44827c:	e594b100 	ldr	fp, [r4, #256]
  448280:	ebfff9cf 	bl	4469c4 <_ZNK6Weapon19getWeaponShootStartEv>
  448284:	e1a00004 	mov	r0, r4
  448288:	eb0006af 	bl	449d4c <_ZNK6Weapon8getRangeEv>
  44828c:	e1a02008 	mov	r2, r8
  448290:	e28d1f5f 	add	r1, sp, #380	; 0x17c
  448294:	e3a09000 	mov	r9, #0	; 0x0
  448298:	ee050a10 	fmsr	s10, r0
  44829c:	eef87ac5 	fsitos	s15, s10
  4482a0:	e1a0000b 	mov	r0, fp
  4482a4:	ee173a90 	fmrs	r3, s15
  4482a8:	ebfff0b8 	bl	444590 <_ZN10Projectile6launchEN6glitch4core8vector3dIfEES3_f>
  4482ac:	e5849100 	str	r9, [r4, #256]
  4482b0:	e5d5373a 	ldrb	r3, [r5, #1850]
  4482b4:	e1530009 	cmp	r3, r9
  4482b8:	0affff05 	beq	447ed4 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x79c>
  4482bc:	e28d8e17 	add	r8, sp, #368	; 0x170
  4482c0:	e1a01004 	mov	r1, r4
  4482c4:	e1a00008 	mov	r0, r8
  4482c8:	e28aa001 	add	sl, sl, #1	; 0x1
  4482cc:	ebfff9bc 	bl	4469c4 <_ZNK6Weapon19getWeaponShootStartEv>
  4482d0:	e28d0f59 	add	r0, sp, #356	; 0x164
  4482d4:	e1a01004 	mov	r1, r4
  4482d8:	ebfff9b9 	bl	4469c4 <_ZNK6Weapon19getWeaponShootStartEv>
  4482dc:	eddf6a2b 	flds	s13, [pc, #172]
  4482e0:	eddd5a83 	flds	s11, [sp, #524]
  4482e4:	ed9d6a59 	flds	s12, [sp, #356]
  4482e8:	ee056aa6 	fmacs	s12, s11, s13
  4482ec:	eddd7a5a 	flds	s15, [sp, #360]
  4482f0:	ed9d7a5b 	flds	s14, [sp, #364]
  4482f4:	eddd5a85 	flds	s11, [sp, #532]
  4482f8:	e1a03009 	mov	r3, r9
  4482fc:	e1a01008 	mov	r1, r8
  448300:	e1a00005 	mov	r0, r5
  448304:	e28d2f56 	add	r2, sp, #344	; 0x158
  448308:	ee057aa6 	fmacs	s14, s11, s13
  44830c:	ed8d6a56 	fsts	s12, [sp, #344]
  448310:	ed9d6a84 	flds	s12, [sp, #528]
  448314:	ee467a26 	fmacs	s15, s12, s13
  448318:	ed8d7a58 	fsts	s14, [sp, #352]
  44831c:	edcd7a57 	fsts	s15, [sp, #348]
  448320:	eb0520be 	bl	590620 <_ZN9Character14debugWeaponAddEN6glitch4core8vector3dIfEES3_P11LevelObject>
  448324:	e59430c0 	ldr	r3, [r4, #192]
  448328:	e153000a 	cmp	r3, sl
  44832c:	cafffd3a 	bgt	44781c <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0xe4>
  448330:	eafffeeb 	b	447ee4 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x7ac>
  448334:	eef17ac7 	fsqrts	s15, s14
  448338:	eef47a67 	fcmps	s15, s15
  44833c:	eef1fa10 	fmstat
  448340:	0a000005 	beq	44835c <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0xc24>
  448344:	ee170a10 	fmrs	r0, s14
  448348:	ebfca136 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  44834c:	ed9d6a83 	flds	s12, [sp, #524]
  448350:	eddd6a84 	flds	s13, [sp, #528]
  448354:	eddd5a85 	flds	s11, [sp, #532]
  448358:	ee070a90 	fmsr	s15, r0
  44835c:	eeb77a00 	fconsts	s14, #112
  448360:	eec77a27 	fdivs	s15, s14, s15
  448364:	ee655aa7 	fmuls	s11, s11, s15
  448368:	ee267a27 	fmuls	s14, s12, s15
  44836c:	edcd5a85 	fsts	s11, [sp, #532]
  448370:	ee667aa7 	fmuls	s15, s13, s15
  448374:	ed8d7a83 	fsts	s14, [sp, #524]
  448378:	edcd7a84 	fsts	s15, [sp, #528]
  44837c:	eafffdc6 	b	447a9c <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x364>
  448380:	3c23d70a 	.word	0x3c23d70a
  448384:	3c8efa35 	.word	0x3c8efa35
  448388:	40490fdb 	.word	0x40490fdb
  44838c:	00000000 	.word	0x00000000
  448390:	459c4000 	.word	0x459c4000
  448394:	45ea6000 	.word	0x45ea6000
  448398:	eeb17ae7 	fsqrts	s14, s15
  44839c:	eeb47a47 	fcmps	s14, s14
  4483a0:	eef1fa10 	fmstat
  4483a4:	0a000002 	beq	4483b4 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0xc7c>
  4483a8:	ee170a90 	fmrs	r0, s15
  4483ac:	ebfca11d 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  4483b0:	ee070a10 	fmsr	s14, r0
  4483b4:	eef77a00 	fconsts	s15, #112
  4483b8:	edd65a00 	flds	s11, [r6]
  4483bc:	edd66a01 	flds	s13, [r6, #4]
  4483c0:	ed966a02 	flds	s12, [r6, #8]
  4483c4:	eec77a87 	fdivs	s15, s15, s14
  4483c8:	ee266a27 	fmuls	s12, s12, s15
  4483cc:	ee257aa7 	fmuls	s14, s11, s15
  4483d0:	ed866a02 	fsts	s12, [r6, #8]
  4483d4:	ee667aa7 	fmuls	s15, s13, s15
  4483d8:	ed867a00 	fsts	s14, [r6]
  4483dc:	edc67a01 	fsts	s15, [r6, #4]
  4483e0:	eafffd70 	b	4479a8 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x270>
  4483e4:	ed976a00 	flds	s12, [r7]
  4483e8:	ed5f6a17 	flds	s13, [pc, #-92]
  4483ec:	ed9d7a83 	flds	s14, [sp, #524]
  4483f0:	ee076a26 	fmacs	s12, s14, s13
  4483f4:	edd77a01 	flds	s15, [r7, #4]
  4483f8:	ed977a02 	flds	s14, [r7, #8]
  4483fc:	eddd5a85 	flds	s11, [sp, #532]
  448400:	ed8d6a83 	fsts	s12, [sp, #524]
  448404:	ee057aa6 	fmacs	s14, s11, s13
  448408:	ed9d6a84 	flds	s12, [sp, #528]
  44840c:	ee467a26 	fmacs	s15, s12, s13
  448410:	ed8d7a85 	fsts	s14, [sp, #532]
  448414:	edcd7a84 	fsts	s15, [sp, #528]
  448418:	eafffde3 	b	447bac <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x474>
  44841c:	e3530000 	cmp	r3, #0	; 0x0
  448420:	1afffd68 	bne	4479c8 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x290>
  448424:	e3a08502 	mov	r8, #8388608	; 0x800000
  448428:	e3a09000 	mov	r9, #0	; 0x0
  44842c:	e0002008 	and	r2, r0, r8
  448430:	e0013009 	and	r3, r1, r9
  448434:	e3520502 	cmp	r2, #8388608	; 0x800000
  448438:	1afffd62 	bne	4479c8 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x290>
  44843c:	e3530000 	cmp	r3, #0	; 0x0
  448440:	1afffd60 	bne	4479c8 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x290>
  448444:	e5953000 	ldr	r3, [r5]
  448448:	e1a00005 	mov	r0, r5
  44844c:	e1a0e00f 	mov	lr, pc
  448450:	e593f140 	ldr	pc, [r3, #320]
  448454:	e5908364 	ldr	r8, [r0, #868]
  448458:	e1a03000 	mov	r3, r0
  44845c:	e3580000 	cmp	r8, #0	; 0x0
  448460:	0afffd58 	beq	4479c8 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x290>
  448464:	e5982050 	ldr	r2, [r8, #80]
  448468:	e30011ed 	movw	r1, #493	; 0x1ed
  44846c:	e1520001 	cmp	r2, r1
  448470:	0a000002 	beq	448480 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0xd48>
  448474:	e30011ee 	movw	r1, #494	; 0x1ee
  448478:	e1520001 	cmp	r2, r1
  44847c:	1afffd51 	bne	4479c8 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x290>
  448480:	e1a01003 	mov	r1, r3
  448484:	e28d0f4d 	add	r0, sp, #308	; 0x134
  448488:	e5933000 	ldr	r3, [r3]
  44848c:	eeb7ca00 	fconsts	s24, #112
  448490:	e1a0e00f 	mov	lr, pc
  448494:	e593f078 	ldr	pc, [r3, #120]
  448498:	e5983024 	ldr	r3, [r8, #36]
  44849c:	e1a00003 	mov	r0, r3
  4484a0:	e5933000 	ldr	r3, [r3]
  4484a4:	e1a0e00f 	mov	lr, pc
  4484a8:	e593f09c 	ldr	pc, [r3, #156]
  4484ac:	edd0aa01 	flds	s21, [r0, #4]
  4484b0:	ee7acaaa 	fadds	s25, s21, s21
  4484b4:	edd0ba03 	flds	s23, [r0, #12]
  4484b8:	ed907a00 	flds	s14, [r0]
  4484bc:	ed908a02 	flds	s16, [r0, #8]
  4484c0:	ee6c7aab 	fmuls	s15, s25, s23
  4484c4:	ee37ba07 	fadds	s22, s14, s14
  4484c8:	ee5b7a08 	fmscs	s15, s22, s16
  4484cc:	ee786a08 	fadds	s13, s16, s16
  4484d0:	eef47acc 	fcmpes	s15, s24
  4484d4:	ee27aa0b 	fmuls	s20, s14, s22
  4484d8:	eef1fa10 	fmstat
  4484dc:	ce1c0a10 	fmrsgt	r0, s24
  4484e0:	ee668aab 	fmuls	s17, s13, s23
  4484e4:	ee689a26 	fmuls	s19, s16, s13
  4484e8:	ee2b9a2a 	fmuls	s18, s22, s21
  4484ec:	ca000004 	bgt	448504 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0xdcc>
  4484f0:	eebf7a00 	fconsts	s14, #240
  4484f4:	eef47ac7 	fcmpes	s15, s14
  4484f8:	eef1fa10 	fmstat
  4484fc:	4e170a10 	fmrsmi	r0, s14
  448500:	5a000229 	bpl	448dac <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x1674>
  448504:	ebfc9fe0 	bl	37048c <_ZN3glf11GlobalsBaseD1Ev-0x10bc>
  448508:	ee050a10 	fmsr	s10, r0
  44850c:	eef17a45 	fnegs	s15, s10
  448510:	eeb76ae7 	fcvtds	d6, s15
  448514:	ec510b16 	vmov	r0, r1, d6
  448518:	ebfca0cb 	bl	37084c <_ZN3glf11GlobalsBaseD1Ev-0xcfc>
  44851c:	ec410b17 	vmov	d7, r0, r1
  448520:	eeb76b00 	fconstd	d6, #112
  448524:	ee86db07 	fdivd	d13, d6, d7
  448528:	eeb7ca00 	fconsts	s24, #112
  44852c:	ee6c7a88 	fmuls	s15, s25, s16
  448530:	ee0acaec 	fnmacs	s24, s21, s25
  448534:	ee4b7a2b 	fmacs	s15, s22, s23
  448538:	ee3caa4a 	fsubs	s20, s24, s20
  44853c:	eeb77ae7 	fcvtds	d7, s15
  448540:	eeb7aaca 	fcvtds	d10, s20
  448544:	ee2d5b07 	fmuld	d5, d13, d7
  448548:	ee2d6b0a 	fmuld	d6, d13, d10
  44854c:	ec510b15 	vmov	r0, r1, d5
  448550:	ee3cca69 	fsubs	s24, s24, s19
  448554:	ec532b16 	vmov	r2, r3, d6
  448558:	ebfca031 	bl	370624 <_ZN3glf11GlobalsBaseD1Ev-0xf24>
  44855c:	ee399a28 	fadds	s18, s18, s17
  448560:	eeb7cacc 	fcvtds	d12, s24
  448564:	eeb79ac9 	fcvtds	d9, s18
  448568:	ee2d7b0c 	fmuld	d7, d13, d12
  44856c:	ee2d5b09 	fmuld	d5, d13, d9
  448570:	ec532b17 	vmov	r2, r3, d7
  448574:	ec510b15 	vmov	r0, r1, d5
  448578:	ebfca029 	bl	370624 <_ZN3glf11GlobalsBaseD1Ev-0xf24>
  44857c:	ed9f7beb 	vldr	d7, [pc, #940]	; 448930 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x11f8>
  448580:	ec410b16 	vmov	d6, r0, r1
  448584:	ee268b07 	fmuld	d8, d6, d7
  448588:	eeb58bc0 	fcmpezd	d8
  44858c:	eef1fa10 	fmstat
  448590:	4d9f7be8 	vldrmi	d7, [pc, #928]	; 448938 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x1200>
  448594:	4e388b07 	fadddmi	d8, d8, d7
  448598:	eddd7a4e 	flds	s15, [sp, #312]
  44859c:	eef17a67 	fnegs	s15, s15
  4485a0:	ed9d7a4d 	flds	s14, [sp, #308]
  4485a4:	eeb76ae7 	fcvtds	d6, s15
  4485a8:	eeb75ac7 	fcvtds	d5, s14
  4485ac:	ec532b16 	vmov	r2, r3, d6
  4485b0:	ec510b15 	vmov	r0, r1, d5
  4485b4:	eeb78bc8 	fcvtsd	s16, d8
  4485b8:	ebfca019 	bl	370624 <_ZN3glf11GlobalsBaseD1Ev-0xf24>
  4485bc:	edd67a01 	flds	s15, [r6, #4]
  4485c0:	ed967a00 	flds	s14, [r6]
  4485c4:	eef17a67 	fnegs	s15, s15
  4485c8:	eeb75ac7 	fcvtds	d5, s14
  4485cc:	eeb76ae7 	fcvtds	d6, s15
  4485d0:	ec532b16 	vmov	r2, r3, d6
  4485d4:	ec410b19 	vmov	d9, r0, r1
  4485d8:	ec510b15 	vmov	r0, r1, d5
  4485dc:	ebfca010 	bl	370624 <_ZN3glf11GlobalsBaseD1Ev-0xf24>
  4485e0:	eeb79bc9 	fcvtsd	s18, d9
  4485e4:	eddf7ad5 	flds	s15, [pc, #852]
  4485e8:	eddf6ad5 	flds	s13, [pc, #852]
  4485ec:	ee089a27 	fmacs	s18, s16, s15
  4485f0:	ec410b15 	vmov	d5, r0, r1
  4485f4:	eef77bc5 	fcvtsd	s15, d5
  4485f8:	ee797a67 	fsubs	s15, s18, s15
  4485fc:	eef47ae6 	fcmpes	s15, s13
  448600:	eef1fa10 	fmstat
  448604:	da000004 	ble	44861c <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0xee4>
  448608:	ed9f7ace 	flds	s14, [pc, #824]
  44860c:	ee777ac7 	fsubs	s15, s15, s14
  448610:	eef47ae6 	fcmpes	s15, s13
  448614:	eef1fa10 	fmstat
  448618:	cafffffb 	bgt	44860c <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0xed4>
  44861c:	eddf6aca 	flds	s13, [pc, #808]
  448620:	eef47ae6 	fcmpes	s15, s13
  448624:	eef1fa10 	fmstat
  448628:	5a000004 	bpl	448640 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0xf08>
  44862c:	ed9f7ac5 	flds	s14, [pc, #788]
  448630:	ee777a87 	fadds	s15, s15, s14
  448634:	eef47ae6 	fcmpes	s15, s13
  448638:	eef1fa10 	fmstat
  44863c:	4afffffb 	bmi	448630 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0xef8>
  448640:	eebd7ae7 	ftosizs	s14, s15
  448644:	eddf7ac1 	flds	s15, [pc, #772]
  448648:	ee170a10 	fmrs	r0, s14
  44864c:	e3500000 	cmp	r0, #0	; 0x0
  448650:	b2600000 	rsblt	r0, r0, #0	; 0x0
  448654:	ee070a10 	fmsr	s14, r0
  448658:	eeb87ac7 	fsitos	s14, s14
  44865c:	eeb47ae7 	fcmpes	s14, s15
  448660:	eef1fa10 	fmstat
  448664:	dafffcd7 	ble	4479c8 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x290>
  448668:	eeb79ac9 	fcvtds	d9, s18
  44866c:	ed968a02 	flds	s16, [r6, #8]
  448670:	ec510b19 	vmov	r0, r1, d9
  448674:	ebfca020 	bl	3706fc <_ZN3glf11GlobalsBaseD1Ev-0xe4c>
  448678:	ec410b1a 	vmov	d10, r0, r1
  44867c:	ec510b19 	vmov	r0, r1, d9
  448680:	eeb79a00 	fconsts	s18, #112
  448684:	ebfca070 	bl	37084c <_ZN3glf11GlobalsBaseD1Ev-0xcfc>
  448688:	ee399a48 	fsubs	s18, s18, s16
  44868c:	eeb79ac9 	fcvtds	d9, s18
  448690:	ee2a7b09 	fmuld	d7, d10, d9
  448694:	ec410b15 	vmov	d5, r0, r1
  448698:	e1a00006 	mov	r0, r6
  44869c:	eef77bc7 	fcvtsd	s15, d7
  4486a0:	edc67a00 	fsts	s15, [r6]
  4486a4:	ee257b49 	fnmuld	d7, d5, d9
  4486a8:	eef77bc7 	fcvtsd	s15, d7
  4486ac:	edc67a01 	fsts	s15, [r6, #4]
  4486b0:	ebfeb048 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  4486b4:	eafffcc3 	b	4479c8 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x290>
  4486b8:	e1a01003 	mov	r1, r3
  4486bc:	e28d0f6b 	add	r0, sp, #428	; 0x1ac
  4486c0:	e5933000 	ldr	r3, [r3]
  4486c4:	e1a0e00f 	mov	lr, pc
  4486c8:	e593f06c 	ldr	pc, [r3, #108]
  4486cc:	eddd7a6b 	flds	s15, [sp, #428]
  4486d0:	edc67a00 	fsts	s15, [r6]
  4486d4:	e28d0e1a 	add	r0, sp, #416	; 0x1a0
  4486d8:	eddd7a6c 	flds	s15, [sp, #432]
  4486dc:	edc67a01 	fsts	s15, [r6, #4]
  4486e0:	eddd7a6d 	flds	s15, [sp, #436]
  4486e4:	edc67a02 	fsts	s15, [r6, #8]
  4486e8:	e5953960 	ldr	r3, [r5, #2400]
  4486ec:	e1a01003 	mov	r1, r3
  4486f0:	e5933000 	ldr	r3, [r3]
  4486f4:	e1a0e00f 	mov	lr, pc
  4486f8:	e593f06c 	ldr	pc, [r3, #108]
  4486fc:	e5953960 	ldr	r3, [r5, #2400]
  448700:	ed9d4a6a 	flds	s8, [sp, #424]
  448704:	eddd3a68 	flds	s7, [sp, #416]
  448708:	eddd6a69 	flds	s13, [sp, #420]
  44870c:	e593304c 	ldr	r3, [r3, #76]
  448710:	e5d33020 	ldrb	r3, [r3, #32]
  448714:	e3530000 	cmp	r3, #0	; 0x0
  448718:	1d963a02 	fldsne	s6, [r6, #8]
  44871c:	1ddf7a8c 	fldsne	s15, [pc, #560]
  448720:	0d965a02 	fldseq	s10, [r6, #8]
  448724:	1e333a27 	faddsne	s6, s6, s15
  448728:	0eb03a45 	fcpyseq	s6, s10
  44872c:	1d863a02 	fstsne	s6, [r6, #8]
  448730:	1e344a27 	faddsne	s8, s8, s15
  448734:	1eb05a43 	fcpysne	s10, s6
  448738:	eafffc6e 	b	4478f8 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x1c0>
  44873c:	e3a08000 	mov	r8, #0	; 0x0
  448740:	eafffd10 	b	447b88 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x450>
  448744:	e5931444 	ldr	r1, [r3, #1092]
  448748:	e28d0f71 	add	r0, sp, #452	; 0x1c4
  44874c:	eb094063 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  448750:	eddd7a71 	flds	s15, [sp, #452]
  448754:	edc67a00 	fsts	s15, [r6]
  448758:	e28d0f6e 	add	r0, sp, #440	; 0x1b8
  44875c:	eddd7a72 	flds	s15, [sp, #456]
  448760:	edc67a01 	fsts	s15, [r6, #4]
  448764:	eddd7a73 	flds	s15, [sp, #460]
  448768:	edc67a02 	fsts	s15, [r6, #8]
  44876c:	e5953960 	ldr	r3, [r5, #2400]
  448770:	e5931444 	ldr	r1, [r3, #1092]
  448774:	eb094059 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  448778:	ed965a02 	flds	s10, [r6, #8]
  44877c:	eddd3a6e 	flds	s7, [sp, #440]
  448780:	eeb03a45 	fcpys	s6, s10
  448784:	eddd6a6f 	flds	s13, [sp, #444]
  448788:	ed9d4a70 	flds	s8, [sp, #448]
  44878c:	eafffc59 	b	4478f8 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x1c0>
  448790:	eebf6b00 	fconstd	d6, #240
  448794:	eafffc71 	b	447960 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x228>
  448798:	e59d003c 	ldr	r0, [sp, #60]
  44879c:	e3500000 	cmp	r0, #0	; 0x0
  4487a0:	1afffc88 	bne	4479c8 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x290>
  4487a4:	eb02e37e 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  4487a8:	e590301c 	ldr	r3, [r0, #28]
  4487ac:	e28d0f65 	add	r0, sp, #404	; 0x194
  4487b0:	e1a01003 	mov	r1, r3
  4487b4:	e5933000 	ldr	r3, [r3]
  4487b8:	e1a0e00f 	mov	lr, pc
  4487bc:	e593f024 	ldr	pc, [r3, #36]
  4487c0:	eddd7a65 	flds	s15, [sp, #404]
  4487c4:	edc67a00 	fsts	s15, [r6]
  4487c8:	eddd7a66 	flds	s15, [sp, #408]
  4487cc:	edc67a01 	fsts	s15, [r6, #4]
  4487d0:	eddd7a67 	flds	s15, [sp, #412]
  4487d4:	edc67a02 	fsts	s15, [r6, #8]
  4487d8:	eafffc7a 	b	4479c8 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x290>
  4487dc:	e3510000 	cmp	r1, #0	; 0x0
  4487e0:	1afffc2f 	bne	4478a4 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x16c>
  4487e4:	e1a00003 	mov	r0, r3
  4487e8:	e5933000 	ldr	r3, [r3]
  4487ec:	e1a0e00f 	mov	lr, pc
  4487f0:	e593f140 	ldr	pc, [r3, #320]
  4487f4:	e1a03000 	mov	r3, r0
  4487f8:	e1a01000 	mov	r1, r0
  4487fc:	e28d0f7d 	add	r0, sp, #500	; 0x1f4
  448800:	e5933000 	ldr	r3, [r3]
  448804:	e1a0e00f 	mov	lr, pc
  448808:	e593f06c 	ldr	pc, [r3, #108]
  44880c:	eddd7a7d 	flds	s15, [sp, #500]
  448810:	edc67a00 	fsts	s15, [r6]
  448814:	eddd7a7e 	flds	s15, [sp, #504]
  448818:	edc67a01 	fsts	s15, [r6, #4]
  44881c:	eddd7a7f 	flds	s15, [sp, #508]
  448820:	edc67a02 	fsts	s15, [r6, #8]
  448824:	e5953960 	ldr	r3, [r5, #2400]
  448828:	e1a00003 	mov	r0, r3
  44882c:	e5933000 	ldr	r3, [r3]
  448830:	e1a0e00f 	mov	lr, pc
  448834:	e593f140 	ldr	pc, [r3, #320]
  448838:	e1a03000 	mov	r3, r0
  44883c:	e1a01000 	mov	r1, r0
  448840:	e28d0f7a 	add	r0, sp, #488	; 0x1e8
  448844:	e5933000 	ldr	r3, [r3]
  448848:	e1a0e00f 	mov	lr, pc
  44884c:	e593f06c 	ldr	pc, [r3, #108]
  448850:	ed963a02 	flds	s6, [r6, #8]
  448854:	eddf7a3e 	flds	s15, [pc, #248]
  448858:	ee333a27 	fadds	s6, s6, s15
  44885c:	ed9d4a7c 	flds	s8, [sp, #496]
  448860:	eddd3a7a 	flds	s7, [sp, #488]
  448864:	eddd6a7b 	flds	s13, [sp, #492]
  448868:	ee344a27 	fadds	s8, s8, s15
  44886c:	ed863a02 	fsts	s6, [r6, #8]
  448870:	eeb05a43 	fcpys	s10, s6
  448874:	eafffc1f 	b	4478f8 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x1c0>
  448878:	e5942000 	ldr	r2, [r4]
  44887c:	e28d8f53 	add	r8, sp, #332	; 0x14c
  448880:	e1a00008 	mov	r0, r8
  448884:	e1a01005 	mov	r1, r5
  448888:	e28d9d05 	add	r9, sp, #320	; 0x140
  44888c:	e5953000 	ldr	r3, [r5]
  448890:	e592b104 	ldr	fp, [r2, #260]
  448894:	e1a0e00f 	mov	lr, pc
  448898:	e593f06c 	ldr	pc, [r3, #108]
  44889c:	e1a01005 	mov	r1, r5
  4488a0:	e1a00009 	mov	r0, r9
  4488a4:	e5953000 	ldr	r3, [r5]
  4488a8:	e28aa001 	add	sl, sl, #1	; 0x1
  4488ac:	e1a0e00f 	mov	lr, pc
  4488b0:	e593f078 	ldr	pc, [r3, #120]
  4488b4:	e5953000 	ldr	r3, [r5]
  4488b8:	e1a00005 	mov	r0, r5
  4488bc:	e1a0e00f 	mov	lr, pc
  4488c0:	e593f164 	ldr	pc, [r3, #356]
  4488c4:	eb000520 	bl	449d4c <_ZNK6Weapon8getRangeEv>
  4488c8:	e5953000 	ldr	r3, [r5]
  4488cc:	ee080a10 	fmsr	s16, r0
  4488d0:	e1a00005 	mov	r0, r5
  4488d4:	e1a0e00f 	mov	lr, pc
  4488d8:	e593f164 	ldr	pc, [r3, #356]
  4488dc:	eeb88ac8 	fsitos	s16, s16
  4488e0:	eb000517 	bl	449d44 <_ZNK6Weapon8getAngleEv>
  4488e4:	e5953000 	ldr	r3, [r5]
  4488e8:	ee080a90 	fmsr	s17, r0
  4488ec:	e1a00005 	mov	r0, r5
  4488f0:	e1a0e00f 	mov	lr, pc
  4488f4:	e593f164 	ldr	pc, [r3, #356]
  4488f8:	eef88ae8 	fsitos	s17, s17
  4488fc:	eb000525 	bl	449d98 <_ZNK6Weapon9getDamageEv>
  448900:	e1a03009 	mov	r3, r9
  448904:	e1a02008 	mov	r2, r8
  448908:	e1a01005 	mov	r1, r5
  44890c:	ed8d8a00 	fsts	s16, [sp]
  448910:	edcd8a01 	fsts	s17, [sp, #4]
  448914:	e58d0008 	str	r0, [sp, #8]
  448918:	e1a00004 	mov	r0, r4
  44891c:	e12fff3b 	blx	fp
  448920:	e59430c0 	ldr	r3, [r4, #192]
  448924:	e153000a 	cmp	r3, sl
  448928:	cafffbbb 	bgt	44781c <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0xe4>
  44892c:	eafffd6c 	b	447ee4 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x7ac>
  448930:	1a63c1f8 	.word	0x1a63c1f8
  448934:	404ca5dc 	.word	0x404ca5dc
  448938:	00000000 	.word	0x00000000
  44893c:	40768000 	.word	0x40768000
  448940:	3c8efa35 	.word	0x3c8efa35
  448944:	40490fdb 	.word	0x40490fdb
  448948:	40c90fdb 	.word	0x40c90fdb
  44894c:	c0490fdb 	.word	0xc0490fdb
  448950:	3dcccccd 	.word	0x3dcccccd
  448954:	42c80000 	.word	0x42c80000
  448958:	00004638 	.word	0x00004638
  44895c:	00002f90 	.word	0x00002f90
  448960:	00001ad4 	.word	0x00001ad4
  448964:	00002e28 	.word	0x00002e28
  448968:	00000000 	.word	0x00000000
  44896c:	47435000 	.word	0x47435000
  448970:	e1a00004 	mov	r0, r4
  448974:	eb000637 	bl	44a258 <_ZN6Weapon4hideEv>
  448978:	e5943008 	ldr	r3, [r4, #8]
  44897c:	e3c33002 	bic	r3, r3, #2	; 0x2
  448980:	e5843008 	str	r3, [r4, #8]
  448984:	eafffe2f 	b	448248 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0xb10>
  448988:	e1a00004 	mov	r0, r4
  44898c:	eb0007b1 	bl	44a858 <_ZNK6Weapon23getWeaponDeathAnimationEb>
  448990:	e1a0c000 	mov	ip, r0
  448994:	e51f3044 	ldr	r3, [pc, #-68]	; 448958 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x1220>
  448998:	e59d2030 	ldr	r2, [sp, #48]
  44899c:	e792b003 	ldr	fp, [r2, r3]
  4489a0:	e59b0000 	ldr	r0, [fp]
  4489a4:	e3500000 	cmp	r0, #0	; 0x0
  4489a8:	0a00013f 	beq	448eac <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x1774>
  4489ac:	e2881070 	add	r1, r8, #112	; 0x70
  4489b0:	e3a02040 	mov	r2, #64	; 0x40
  4489b4:	e1a03001 	mov	r3, r1
  4489b8:	e58dc000 	str	ip, [sp]
  4489bc:	eb067453 	bl	5e5b10 <_ZNK16AnimationManager15switchAnimationERN4Data12AnimationSetEiRKS1_i>
  4489c0:	e51f306c 	ldr	r3, [pc, #-108]	; 44895c <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x1224>
  4489c4:	e59dc030 	ldr	ip, [sp, #48]
  4489c8:	e79c3003 	ldr	r3, [ip, r3]
  4489cc:	e5d33000 	ldrb	r3, [r3]
  4489d0:	e3530000 	cmp	r3, #0	; 0x0
  4489d4:	1a000050 	bne	448b1c <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x13e4>
  4489d8:	e1a00008 	mov	r0, r8
  4489dc:	eb0488c8 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  4489e0:	e3500000 	cmp	r0, #0	; 0x0
  4489e4:	0a00001a 	beq	448a54 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x131c>
  4489e8:	e51f3090 	ldr	r3, [pc, #-144]	; 448960 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x1228>
  4489ec:	e59de030 	ldr	lr, [sp, #48]
  4489f0:	e79e9003 	ldr	r9, [lr, r3]
  4489f4:	e5998000 	ldr	r8, [r9]
  4489f8:	e3580000 	cmp	r8, #0	; 0x0
  4489fc:	0a00013a 	beq	448eec <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x17b4>
  448a00:	eb03e734 	bl	5426d8 <_ZN12SoundManager11isSuspendedEv>
  448a04:	e2509000 	subs	r9, r0, #0	; 0x0
  448a08:	1a0000c3 	bne	448d1c <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x15e4>
  448a0c:	eef77a00 	fconsts	s15, #112
  448a10:	e3a0c001 	mov	ip, #1	; 0x1
  448a14:	e28db078 	add	fp, sp, #120	; 0x78
  448a18:	e5c8c13c 	strb	ip, [r8, #316]
  448a1c:	e1a0000b 	mov	r0, fp
  448a20:	e1a01008 	mov	r1, r8
  448a24:	e59d2044 	ldr	r2, [sp, #68]
  448a28:	e1a03009 	mov	r3, r9
  448a2c:	ed1f7a33 	flds	s14, [pc, #-204]
  448a30:	e58dc00c 	str	ip, [sp, #12]
  448a34:	ed8d7a02 	fsts	s14, [sp, #8]
  448a38:	e58d9000 	str	r9, [sp]
  448a3c:	e58d9014 	str	r9, [sp, #20]
  448a40:	edcd7a04 	fsts	s15, [sp, #16]
  448a44:	edcd7a01 	fsts	s15, [sp, #4]
  448a48:	eb03e17b 	bl	54103c <_ZN12SoundManager6playExEPKcPKN6glitch4core8vector3dIfEEbffbfPFvRN3vox13EmitterHandleEPvNS8_18EmitterExternStateEE>
  448a4c:	e5c8913c 	strb	r9, [r8, #316]
  448a50:	ea000021 	b	448adc <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x13a4>
  448a54:	e51f30fc 	ldr	r3, [pc, #-252]	; 448960 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x1228>
  448a58:	e59d1030 	ldr	r1, [sp, #48]
  448a5c:	e791b003 	ldr	fp, [r1, r3]
  448a60:	e59b9000 	ldr	r9, [fp]
  448a64:	e3590000 	cmp	r9, #0	; 0x0
  448a68:	0a00012b 	beq	448f1c <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x17e4>
  448a6c:	e28d20ec 	add	r2, sp, #236	; 0xec
  448a70:	e5983000 	ldr	r3, [r8]
  448a74:	e1a01008 	mov	r1, r8
  448a78:	e1a00002 	mov	r0, r2
  448a7c:	e58d2024 	str	r2, [sp, #36]
  448a80:	e1a0e00f 	mov	lr, pc
  448a84:	e593f06c 	ldr	pc, [r3, #108]
  448a88:	eb03e712 	bl	5426d8 <_ZN12SoundManager11isSuspendedEv>
  448a8c:	e59d2024 	ldr	r2, [sp, #36]
  448a90:	e2508000 	subs	r8, r0, #0	; 0x0
  448a94:	1a0000b2 	bne	448d64 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x162c>
  448a98:	eef77a00 	fconsts	s15, #112
  448a9c:	e3a0c001 	mov	ip, #1	; 0x1
  448aa0:	e28db050 	add	fp, sp, #80	; 0x50
  448aa4:	e5c9c13c 	strb	ip, [r9, #316]
  448aa8:	e1a03002 	mov	r3, r2
  448aac:	e1a0000b 	mov	r0, fp
  448ab0:	e1a01009 	mov	r1, r9
  448ab4:	e59d2040 	ldr	r2, [sp, #64]
  448ab8:	ed1f7a56 	flds	s14, [pc, #-344]
  448abc:	e58dc00c 	str	ip, [sp, #12]
  448ac0:	ed8d7a02 	fsts	s14, [sp, #8]
  448ac4:	e58d8000 	str	r8, [sp]
  448ac8:	e58d8014 	str	r8, [sp, #20]
  448acc:	edcd7a04 	fsts	s15, [sp, #16]
  448ad0:	edcd7a01 	fsts	s15, [sp, #4]
  448ad4:	eb03e158 	bl	54103c <_ZN12SoundManager6playExEPKcPKN6glitch4core8vector3dIfEEbffbfPFvRN3vox13EmitterHandleEPvNS8_18EmitterExternStateEE>
  448ad8:	e5c9813c 	strb	r8, [r9, #316]
  448adc:	e1a0000b 	mov	r0, fp
  448ae0:	e28aa001 	add	sl, sl, #1	; 0x1
  448ae4:	eb133f43 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  448ae8:	e59430c0 	ldr	r3, [r4, #192]
  448aec:	e153000a 	cmp	r3, sl
  448af0:	cafffb49 	bgt	44781c <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0xe4>
  448af4:	eafffcfa 	b	447ee4 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x7ac>
  448af8:	eebf7a00 	fconsts	s14, #240
  448afc:	eef47ac7 	fcmpes	s15, s14
  448b00:	eef1fa10 	fmstat
  448b04:	5a00007c 	bpl	448cfc <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x15c4>
  448b08:	e1a00004 	mov	r0, r4
  448b0c:	e3a01001 	mov	r1, #1	; 0x1
  448b10:	eb000750 	bl	44a858 <_ZNK6Weapon23getWeaponDeathAnimationEb>
  448b14:	e1a0c000 	mov	ip, r0
  448b18:	eafffca0 	b	447da0 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x668>
  448b1c:	e59d1034 	ldr	r1, [sp, #52]
  448b20:	e1a02009 	mov	r2, r9
  448b24:	e1a00008 	mov	r0, r8
  448b28:	eb04b155 	bl	575084 <_ZN9Character18triggerBloodSplashERKN6glitch4core8vector3dIfEES5_>
  448b2c:	eaffffa9 	b	4489d8 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x12a0>
  448b30:	eeb17ae7 	fsqrts	s14, s15
  448b34:	eeb47a47 	fcmps	s14, s14
  448b38:	eef1fa10 	fmstat
  448b3c:	1a000063 	bne	448cd0 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x1598>
  448b40:	eef77a00 	fconsts	s15, #112
  448b44:	eec77a87 	fdivs	s15, s15, s14
  448b48:	ee288a27 	fmuls	s16, s16, s15
  448b4c:	ee688aa7 	fmuls	s17, s17, s15
  448b50:	ee2aaa27 	fmuls	s20, s20, s15
  448b54:	ee289a08 	fmuls	s18, s16, s16
  448b58:	ee689aa8 	fmuls	s19, s17, s17
  448b5c:	e59d3224 	ldr	r3, [sp, #548]
  448b60:	e5932020 	ldr	r2, [r3, #32]
  448b64:	edd2aa22 	flds	s21, [r2, #136]
  448b68:	eef5aac0 	fcmpezs	s21
  448b6c:	eef1fa10 	fmstat
  448b70:	dafffcad 	ble	447e2c <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x6f4>
  448b74:	e5983000 	ldr	r3, [r8]
  448b78:	e1a00004 	mov	r0, r4
  448b7c:	e59391ac 	ldr	r9, [r3, #428]
  448b80:	eb000465 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  448b84:	e3500013 	cmp	r0, #19	; 0x13
  448b88:	0a00009c 	beq	448e00 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x16c8>
  448b8c:	e1a00004 	mov	r0, r4
  448b90:	eb000461 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  448b94:	e3500014 	cmp	r0, #20	; 0x14
  448b98:	1ef76a00 	fconstsne	s13, #112
  448b9c:	0a000097 	beq	448e00 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x16c8>
  448ba0:	eef77a00 	fconsts	s15, #112
  448ba4:	ed1f7a90 	flds	s14, [pc, #-576]
  448ba8:	e3a0c000 	mov	ip, #0	; 0x0
  448bac:	e1a00008 	mov	r0, r8
  448bb0:	e28d10e0 	add	r1, sp, #224	; 0xe0
  448bb4:	e28d20d4 	add	r2, sp, #212	; 0xd4
  448bb8:	e3e03001 	mvn	r3, #1	; 0x1
  448bbc:	e58dc000 	str	ip, [sp]
  448bc0:	ed8daa37 	fsts	s20, [sp, #220]
  448bc4:	ed8d8a35 	fsts	s16, [sp, #212]
  448bc8:	edcd8a36 	fsts	s17, [sp, #216]
  448bcc:	eec77aaa 	fdivs	s15, s15, s21
  448bd0:	ee266a8a 	fmuls	s12, s13, s20
  448bd4:	ee665a88 	fmuls	s11, s13, s16
  448bd8:	ee666aa8 	fmuls	s13, s13, s17
  448bdc:	ee655a87 	fmuls	s11, s11, s14
  448be0:	ee666a87 	fmuls	s13, s13, s14
  448be4:	ee266a07 	fmuls	s12, s12, s14
  448be8:	ee257aa7 	fmuls	s14, s11, s15
  448bec:	ee266a27 	fmuls	s12, s12, s15
  448bf0:	ed8d7a38 	fsts	s14, [sp, #224]
  448bf4:	ee667aa7 	fmuls	s15, s13, s15
  448bf8:	ed8d6a3a 	fsts	s12, [sp, #232]
  448bfc:	edcd7a39 	fsts	s15, [sp, #228]
  448c00:	e12fff39 	blx	r9
  448c04:	e5983000 	ldr	r3, [r8]
  448c08:	e1a00008 	mov	r0, r8
  448c0c:	e3a01000 	mov	r1, #0	; 0x0
  448c10:	e1a0e00f 	mov	lr, pc
  448c14:	e593f1b4 	ldr	pc, [r3, #436]
  448c18:	e59d3224 	ldr	r3, [sp, #548]
  448c1c:	eafffc82 	b	447e2c <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x6f4>
  448c20:	eb02e25f 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  448c24:	e590301c 	ldr	r3, [r0, #28]
  448c28:	e1a00003 	mov	r0, r3
  448c2c:	e5933000 	ldr	r3, [r3]
  448c30:	e1a0e00f 	mov	lr, pc
  448c34:	e593f040 	ldr	pc, [r3, #64]
  448c38:	eafffcb0 	b	447f00 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x7c8>
  448c3c:	e3530000 	cmp	r3, #0	; 0x0
  448c40:	1afffad0 	bne	447788 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x50>
  448c44:	e5953000 	ldr	r3, [r5]
  448c48:	e1a00005 	mov	r0, r5
  448c4c:	e1a0e00f 	mov	lr, pc
  448c50:	e593f140 	ldr	pc, [r3, #320]
  448c54:	e5903364 	ldr	r3, [r0, #868]
  448c58:	e3530000 	cmp	r3, #0	; 0x0
  448c5c:	13a00001 	movne	r0, #1	; 0x1
  448c60:	158d003c 	strne	r0, [sp, #60]
  448c64:	1afffad9 	bne	4477d0 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x98>
  448c68:	e18880d5 	ldrd	r8, [r8, r5]
  448c6c:	e3a00b01 	mov	r0, #1024	; 0x400
  448c70:	e3a01000 	mov	r1, #0	; 0x0
  448c74:	e0082000 	and	r2, r8, r0
  448c78:	e0093001 	and	r3, r9, r1
  448c7c:	e3520b01 	cmp	r2, #1024	; 0x400
  448c80:	1afffac0 	bne	447788 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x50>
  448c84:	e3530000 	cmp	r3, #0	; 0x0
  448c88:	1afffabe 	bne	447788 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x50>
  448c8c:	e5953000 	ldr	r3, [r5]
  448c90:	e1a00005 	mov	r0, r5
  448c94:	e1a0e00f 	mov	lr, pc
  448c98:	e593f140 	ldr	pc, [r3, #320]
  448c9c:	e1a03000 	mov	r3, r0
  448ca0:	e1a01000 	mov	r1, r0
  448ca4:	e28d0f86 	add	r0, sp, #536	; 0x218
  448ca8:	e5933000 	ldr	r3, [r3]
  448cac:	e1a0e00f 	mov	lr, pc
  448cb0:	e593f06c 	ldr	pc, [r3, #108]
  448cb4:	eddd7a86 	flds	s15, [sp, #536]
  448cb8:	edc77a00 	fsts	s15, [r7]
  448cbc:	eddd7a87 	flds	s15, [sp, #540]
  448cc0:	edc77a01 	fsts	s15, [r7, #4]
  448cc4:	eddd7a88 	flds	s15, [sp, #544]
  448cc8:	edc77a02 	fsts	s15, [r7, #8]
  448ccc:	eafffaad 	b	447788 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x50>
  448cd0:	ee170a90 	fmrs	r0, s15
  448cd4:	ebfc9ed3 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  448cd8:	eef77a00 	fconsts	s15, #112
  448cdc:	ee070a10 	fmsr	s14, r0
  448ce0:	eec77a87 	fdivs	s15, s15, s14
  448ce4:	ee288a27 	fmuls	s16, s16, s15
  448ce8:	ee688aa7 	fmuls	s17, s17, s15
  448cec:	ee2aaa27 	fmuls	s20, s20, s15
  448cf0:	ee289a08 	fmuls	s18, s16, s16
  448cf4:	ee689aa8 	fmuls	s19, s17, s17
  448cf8:	eaffff97 	b	448b5c <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x1424>
  448cfc:	eef57ac0 	fcmpezs	s15
  448d00:	eef1fa10 	fmstat
  448d04:	5afffc06 	bpl	447d24 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x5ec>
  448d08:	e1a00004 	mov	r0, r4
  448d0c:	e3a01001 	mov	r1, #1	; 0x1
  448d10:	eb0006d0 	bl	44a858 <_ZNK6Weapon23getWeaponDeathAnimationEb>
  448d14:	e1a0c000 	mov	ip, r0
  448d18:	eafffc20 	b	447da0 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x668>
  448d1c:	e59d0030 	ldr	r0, [sp, #48]
  448d20:	e30f1e58 	movw	r1, #65112	; 0xfe58
  448d24:	e51f23c8 	ldr	r2, [pc, #-968]	; 448964 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x122c>
  448d28:	e28dbf8a 	add	fp, sp, #552	; 0x228
  448d2c:	e34f1fff 	movt	r1, #65535	; 0xffff
  448d30:	e3a03000 	mov	r3, #0	; 0x0
  448d34:	e3e08000 	mvn	r8, #0	; 0x0
  448d38:	e3e09000 	mvn	r9, #0	; 0x0
  448d3c:	e7902002 	ldr	r2, [r0, r2]
  448d40:	e18b80f1 	strd	r8, [fp, r1]
  448d44:	e2822008 	add	r2, r2, #8	; 0x8
  448d48:	e58d3098 	str	r3, [sp, #152]
  448d4c:	e52b21b0 	str	r2, [fp, #-432]!
  448d50:	e58d3088 	str	r3, [sp, #136]
  448d54:	e58d308c 	str	r3, [sp, #140]
  448d58:	e58d3090 	str	r3, [sp, #144]
  448d5c:	e58d3094 	str	r3, [sp, #148]
  448d60:	eaffff5d 	b	448adc <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x13a4>
  448d64:	e59dc030 	ldr	ip, [sp, #48]
  448d68:	e30f1e30 	movw	r1, #65072	; 0xfe30
  448d6c:	e51f2410 	ldr	r2, [pc, #-1040]	; 448964 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x122c>
  448d70:	e28dbf8a 	add	fp, sp, #552	; 0x228
  448d74:	e34f1fff 	movt	r1, #65535	; 0xffff
  448d78:	e3a03000 	mov	r3, #0	; 0x0
  448d7c:	e3e08000 	mvn	r8, #0	; 0x0
  448d80:	e3e09000 	mvn	r9, #0	; 0x0
  448d84:	e79c2002 	ldr	r2, [ip, r2]
  448d88:	e18b80f1 	strd	r8, [fp, r1]
  448d8c:	e2822008 	add	r2, r2, #8	; 0x8
  448d90:	e58d3070 	str	r3, [sp, #112]
  448d94:	e52b21d8 	str	r2, [fp, #-472]!
  448d98:	e58d3060 	str	r3, [sp, #96]
  448d9c:	e58d3064 	str	r3, [sp, #100]
  448da0:	e58d3068 	str	r3, [sp, #104]
  448da4:	e58d306c 	str	r3, [sp, #108]
  448da8:	eaffff4b 	b	448adc <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x13a4>
  448dac:	ee170a90 	fmrs	r0, s15
  448db0:	ebfc9db5 	bl	37048c <_ZN3glf11GlobalsBaseD1Ev-0x10bc>
  448db4:	ee050a10 	fmsr	s10, r0
  448db8:	eef17a45 	fnegs	s15, s10
  448dbc:	eeb76ae7 	fcvtds	d6, s15
  448dc0:	ec510b16 	vmov	r0, r1, d6
  448dc4:	ebfc9ea0 	bl	37084c <_ZN3glf11GlobalsBaseD1Ev-0xcfc>
  448dc8:	ed9f6b7a 	vldr	d6, [pc, #488]	; 448fb8 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x1880>
  448dcc:	ec410b17 	vmov	d7, r0, r1
  448dd0:	eeb05bc7 	fabsd	d5, d7
  448dd4:	eeb45bc6 	fcmped	d5, d6
  448dd8:	eef1fa10 	fmstat
  448ddc:	cafffdcf 	bgt	448520 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0xde8>
  448de0:	ee3caa4a 	fsubs	s20, s24, s20
  448de4:	ee7a9a69 	fsubs	s19, s20, s19
  448de8:	ee798a68 	fsubs	s17, s18, s17
  448dec:	eeb77ae9 	fcvtds	d7, s19
  448df0:	eef18a68 	fnegs	s17, s17
  448df4:	ec532b17 	vmov	r2, r3, d7
  448df8:	eeb75ae8 	fcvtds	d5, s17
  448dfc:	eafffddc 	b	448574 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0xe3c>
  448e00:	eef66a00 	fconsts	s13, #96
  448e04:	eaffff65 	b	448ba0 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x1468>
  448e08:	e594309c 	ldr	r3, [r4, #156]
  448e0c:	e3530000 	cmp	r3, #0	; 0x0
  448e10:	ba00005f 	blt	448f94 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x185c>
  448e14:	e1a00004 	mov	r0, r4
  448e18:	eb00043e 	bl	449f18 <_ZNK6Weapon9isGrenadeEv>
  448e1c:	e3500000 	cmp	r0, #0	; 0x0
  448e20:	0afffc47 	beq	447f44 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x80c>
  448e24:	e79b3006 	ldr	r3, [fp, r6]
  448e28:	e5933000 	ldr	r3, [r3]
  448e2c:	e1530005 	cmp	r3, r5
  448e30:	1afffc46 	bne	447f50 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x818>
  448e34:	e594309c 	ldr	r3, [r4, #156]
  448e38:	e3530000 	cmp	r3, #0	; 0x0
  448e3c:	cafffc43 	bgt	447f50 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x818>
  448e40:	e5953884 	ldr	r3, [r5, #2180]
  448e44:	e3530000 	cmp	r3, #0	; 0x0
  448e48:	0a000007 	beq	448e6c <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x1734>
  448e4c:	e30038b8 	movw	r3, #2232	; 0x8b8
  448e50:	e3a00c01 	mov	r0, #256	; 0x100
  448e54:	e3a01000 	mov	r1, #0	; 0x0
  448e58:	e18560d3 	ldrd	r6, [r5, r3]
  448e5c:	e0062000 	and	r2, r6, r0
  448e60:	e0073001 	and	r3, r7, r1
  448e64:	e3520c01 	cmp	r2, #256	; 0x100
  448e68:	0a000039 	beq	448f54 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x181c>
  448e6c:	e5943000 	ldr	r3, [r4]
  448e70:	e28d00bc 	add	r0, sp, #188	; 0xbc
  448e74:	e1a01004 	mov	r1, r4
  448e78:	e1a0e00f 	mov	lr, pc
  448e7c:	e593f06c 	ldr	pc, [r3, #108]
  448e80:	eddd6a2f 	flds	s13, [sp, #188]
  448e84:	ed9d7a30 	flds	s14, [sp, #192]
  448e88:	eddd7a31 	flds	s15, [sp, #196]
  448e8c:	e1a00004 	mov	r0, r4
  448e90:	e1a02005 	mov	r2, r5
  448e94:	e28d10b0 	add	r1, sp, #176	; 0xb0
  448e98:	edcd6a2c 	fsts	s13, [sp, #176]
  448e9c:	ed8d7a2d 	fsts	s14, [sp, #180]
  448ea0:	edcd7a2e 	fsts	s15, [sp, #184]
  448ea4:	ebfff79a 	bl	446d14 <_ZN6Weapon14stopShootSoundEN6glitch4core8vector3dIfEEP9Character>
  448ea8:	eafffc28 	b	447f50 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x818>
  448eac:	e59f110c 	ldr	r1, [pc, #268]	; 448fc0 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x1888>
  448eb0:	e3a020c0 	mov	r2, #192	; 0xc0
  448eb4:	e3a03001 	mov	r3, #1	; 0x1
  448eb8:	e3a0004c 	mov	r0, #76	; 0x4c
  448ebc:	e08f1001 	add	r1, pc, r1
  448ec0:	e58dc020 	str	ip, [sp, #32]
  448ec4:	ebfd0cf8 	bl	38c2ac <_Z11CustomAllocjPKcii>
  448ec8:	e58d0024 	str	r0, [sp, #36]
  448ecc:	eb067279 	bl	5e58b8 <_ZN16AnimationManagerC1Ev>
  448ed0:	e59d3024 	ldr	r3, [sp, #36]
  448ed4:	e1a00003 	mov	r0, r3
  448ed8:	e58b3000 	str	r3, [fp]
  448edc:	eb0672c6 	bl	5e59fc <_ZN16AnimationManager4initEv>
  448ee0:	e59b0000 	ldr	r0, [fp]
  448ee4:	e59dc020 	ldr	ip, [sp, #32]
  448ee8:	eafffeaf 	b	4489ac <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x1274>
  448eec:	eb131df9 	bl	9106d8 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  448ef0:	e30021df 	movw	r2, #479	; 0x1df
  448ef4:	e3a03001 	mov	r3, #1	; 0x1
  448ef8:	e59d104c 	ldr	r1, [sp, #76]
  448efc:	e1a0b000 	mov	fp, r0
  448f00:	e3a00f56 	mov	r0, #344	; 0x158
  448f04:	ebfd0ce8 	bl	38c2ac <_Z11CustomAllocjPKcii>
  448f08:	e1a0100b 	mov	r1, fp
  448f0c:	e1a08000 	mov	r8, r0
  448f10:	eb03ddbe 	bl	540610 <_ZN12SoundManagerC1ERN3vox9VoxEngineE>
  448f14:	e5898000 	str	r8, [r9]
  448f18:	eafffeb8 	b	448a00 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x12c8>
  448f1c:	eb131ded 	bl	9106d8 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  448f20:	e30021df 	movw	r2, #479	; 0x1df
  448f24:	e3a03001 	mov	r3, #1	; 0x1
  448f28:	e59d1048 	ldr	r1, [sp, #72]
  448f2c:	e1a0c000 	mov	ip, r0
  448f30:	e3a00f56 	mov	r0, #344	; 0x158
  448f34:	e58dc020 	str	ip, [sp, #32]
  448f38:	ebfd0cdb 	bl	38c2ac <_Z11CustomAllocjPKcii>
  448f3c:	e59dc020 	ldr	ip, [sp, #32]
  448f40:	e1a0100c 	mov	r1, ip
  448f44:	e1a09000 	mov	r9, r0
  448f48:	eb03ddb0 	bl	540610 <_ZN12SoundManagerC1ERN3vox9VoxEngineE>
  448f4c:	e58b9000 	str	r9, [fp]
  448f50:	eafffec5 	b	448a6c <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x1334>
  448f54:	e3530000 	cmp	r3, #0	; 0x0
  448f58:	1affffc3 	bne	448e6c <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x1734>
  448f5c:	e5953000 	ldr	r3, [r5]
  448f60:	e1a00005 	mov	r0, r5
  448f64:	e1a0e00f 	mov	lr, pc
  448f68:	e593f140 	ldr	pc, [r3, #320]
  448f6c:	e1a03000 	mov	r3, r0
  448f70:	e1a01000 	mov	r1, r0
  448f74:	e28d00c8 	add	r0, sp, #200	; 0xc8
  448f78:	e5933000 	ldr	r3, [r3]
  448f7c:	e1a0e00f 	mov	lr, pc
  448f80:	e593f06c 	ldr	pc, [r3, #108]
  448f84:	eddd6a32 	flds	s13, [sp, #200]
  448f88:	ed9d7a33 	flds	s14, [sp, #204]
  448f8c:	eddd7a34 	flds	s15, [sp, #208]
  448f90:	eaffffbd 	b	448e8c <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x1754>
  448f94:	e1a00004 	mov	r0, r4
  448f98:	eb00035f 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  448f9c:	e3500021 	cmp	r0, #33	; 0x21
  448fa0:	0affff9b 	beq	448e14 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x16dc>
  448fa4:	e1a00004 	mov	r0, r4
  448fa8:	eb00035b 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  448fac:	e3500022 	cmp	r0, #34	; 0x22
  448fb0:	1affff9b 	bne	448e24 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x16ec>
  448fb4:	eaffff96 	b	448e14 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_+0x16dc>
  448fb8:	e2308c3a 	.word	0xe2308c3a
  448fbc:	3e45798e 	.word	0x3e45798e
  448fc0:	008edb3c 	.word	0x008edb3c
