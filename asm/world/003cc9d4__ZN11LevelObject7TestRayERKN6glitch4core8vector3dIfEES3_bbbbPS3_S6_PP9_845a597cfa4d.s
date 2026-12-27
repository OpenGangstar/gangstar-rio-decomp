/* _ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi
 * LevelObject::TestRay(glitch::core::vector3d<float> const&, glitch::core::vector3d<float>, bool, bool, bool, bool, glitch::core::vector3d<float>*, glitch::core::vector3d<float>*, b2Fixture**, int*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17993
 * Address: 0x003cc9d4  Size: 0xb20
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject; source candidate from embedded path
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Alias symbol indices: 17993
 * Status: analysis listing
 */

003cc9d4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi>:
  3cc9d4:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3cc9d8:	ed2d8b0a 	vstmdb	sp!, {d8-d12}
  3cc9dc:	e59fa148 	ldr	sl, [pc, #328]	; 3ccb2c <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi+0x158>
  3cc9e0:	e59fb148 	ldr	fp, [pc, #328]	; 3ccb30 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi+0x15c>
  3cc9e4:	e1a08003 	mov	r8, r3
  3cc9e8:	e08fa00a 	add	sl, pc, sl
  3cc9ec:	e24ddf4d 	sub	sp, sp, #308	; 0x134
  3cc9f0:	e1a06000 	mov	r6, r0
  3cc9f4:	e1a07002 	mov	r7, r2
  3cc9f8:	e79a300b 	ldr	r3, [sl, fp]
  3cc9fc:	e5ddc180 	ldrb	ip, [sp, #384]
  3cca00:	e5dd0184 	ldrb	r0, [sp, #388]
  3cca04:	e5d33000 	ldrb	r3, [r3]
  3cca08:	e58da024 	str	sl, [sp, #36]
  3cca0c:	e3530000 	cmp	r3, #0	; 0x0
  3cca10:	e58db028 	str	fp, [sp, #40]
  3cca14:	e58d1020 	str	r1, [sp, #32]
  3cca18:	e58dc02c 	str	ip, [sp, #44]
  3cca1c:	e58d001c 	str	r0, [sp, #28]
  3cca20:	e5dd9188 	ldrb	r9, [sp, #392]
  3cca24:	1a0001ef 	bne	3cd1e8 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi+0x814>
  3cca28:	ed916a00 	flds	s12, [r1]
  3cca2c:	edd15a01 	flds	s11, [r1, #4]
  3cca30:	edd76a00 	flds	s13, [r7]
  3cca34:	ed975a01 	flds	s10, [r7, #4]
  3cca38:	ee364a26 	fadds	s8, s12, s13
  3cca3c:	edd18a02 	flds	s17, [r1, #8]
  3cca40:	ed977a02 	flds	s14, [r7, #8]
  3cca44:	eddf7a3d 	flds	s15, [pc, #244]
  3cca48:	ed8d6a19 	fsts	s12, [sp, #100]
  3cca4c:	edcd5a1a 	fsts	s11, [sp, #104]
  3cca50:	edcd8a1b 	fsts	s17, [sp, #108]
  3cca54:	ee754a85 	fadds	s9, s11, s10
  3cca58:	ed8d4a1c 	fsts	s8, [sp, #112]
  3cca5c:	eec43a27 	fdivs	s7, s8, s15
  3cca60:	edcd4a1d 	fsts	s9, [sp, #116]
  3cca64:	ee854aa7 	fdivs	s8, s11, s15
  3cca68:	edcd3a47 	fsts	s7, [sp, #284]
  3cca6c:	eec65a27 	fdivs	s11, s12, s15
  3cca70:	ed8d4a4a 	fsts	s8, [sp, #296]
  3cca74:	ee846aa7 	fdivs	s12, s9, s15
  3cca78:	edcd5a49 	fsts	s11, [sp, #292]
  3cca7c:	ee787a87 	fadds	s15, s17, s14
  3cca80:	ed8d6a48 	fsts	s12, [sp, #288]
  3cca84:	eeb57ac0 	fcmpezs	s14
  3cca88:	edcd7a1e 	fsts	s15, [sp, #120]
  3cca8c:	eef1fa10 	fmstat
  3cca90:	def09a68 	fcpysle	s19, s17
  3cca94:	cef09a67 	fcpysgt	s19, s15
  3cca98:	def08a67 	fcpysle	s17, s15
  3cca9c:	e3590000 	cmp	r9, #0	; 0x0
  3ccaa0:	1a00010b 	bne	3cced4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi+0x500>
  3ccaa4:	eeb79a00 	fconsts	s18, #112
  3ccaa8:	eddf7a24 	flds	s15, [pc, #144]
  3ccaac:	ee866aa7 	fdivs	s12, s13, s15
  3ccab0:	eeb56a40 	fcmpzs	s12
  3ccab4:	eef1fa10 	fmstat
  3ccab8:	1a000022 	bne	3ccb48 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi+0x174>
  3ccabc:	eec57a27 	fdivs	s15, s10, s15
  3ccac0:	eef57a40 	fcmpzs	s15
  3ccac4:	eef1fa10 	fmstat
  3ccac8:	1a00001e 	bne	3ccb48 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi+0x174>
  3ccacc:	ee697a26 	fmuls	s15, s18, s13
  3ccad0:	e596002c 	ldr	r0, [r6, #44]
  3ccad4:	e59da190 	ldr	sl, [sp, #400]
  3ccad8:	e28d20dc 	add	r2, sp, #220	; 0xdc
  3ccadc:	e59d1020 	ldr	r1, [sp, #32]
  3ccae0:	e3a0c001 	mov	ip, #1	; 0x1
  3ccae4:	e59d318c 	ldr	r3, [sp, #396]
  3ccae8:	e88d1400 	stm	sp, {sl, ip}
  3ccaec:	ee696a05 	fmuls	s13, s18, s10
  3ccaf0:	edcd7a37 	fsts	s15, [sp, #220]
  3ccaf4:	ee697a07 	fmuls	s15, s18, s14
  3ccaf8:	edcd6a38 	fsts	s13, [sp, #224]
  3ccafc:	edcd7a39 	fsts	s15, [sp, #228]
  3ccb00:	eb00532d 	bl	3e17bc <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapERKN6glitch4core8vector3dIfEES5_PS3_S6_b>
  3ccb04:	e3500000 	cmp	r0, #0	; 0x0
  3ccb08:	0a000004 	beq	3ccb20 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi+0x14c>
  3ccb0c:	eef77a00 	fconsts	s15, #112
  3ccb10:	eeb49a67 	fcmps	s18, s15
  3ccb14:	eef1fa10 	fmstat
  3ccb18:	13a00000 	movne	r0, #0	; 0x0
  3ccb1c:	03a00001 	moveq	r0, #1	; 0x1
  3ccb20:	e28ddf4d 	add	sp, sp, #308	; 0x134
  3ccb24:	ecbd8b0a 	vldmia	sp!, {d8-d12}
  3ccb28:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3ccb2c:	00ab8abc 	.word	0x00ab8abc
  3ccb30:	00002ffc 	.word	0x00002ffc
  3ccb34:	0000192c 	.word	0x0000192c
  3ccb38:	44fa0000 	.word	0x44fa0000
  3ccb3c:	00000000 	.word	0x00000000
  3ccb40:	42c80000 	.word	0x42c80000
  3ccb44:	c2c80000 	.word	0xc2c80000
  3ccb48:	e3590000 	cmp	r9, #0	; 0x0
  3ccb4c:	0affffde 	beq	3ccacc <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi+0xf8>
  3ccb50:	ee296a05 	fmuls	s12, s18, s10
  3ccb54:	ee696a26 	fmuls	s13, s18, s13
  3ccb58:	ed876a01 	fsts	s12, [r7, #4]
  3ccb5c:	ed8d6a35 	fsts	s12, [sp, #212]
  3ccb60:	ee26ba06 	fmuls	s22, s12, s12
  3ccb64:	edc76a00 	fsts	s13, [r7]
  3ccb68:	edcd6a34 	fsts	s13, [sp, #208]
  3ccb6c:	ee06baa6 	fmacs	s22, s13, s13
  3ccb70:	ee697a07 	fmuls	s15, s18, s14
  3ccb74:	ee07baa7 	fmacs	s22, s15, s15
  3ccb78:	edc77a02 	fsts	s15, [r7, #8]
  3ccb7c:	edcd7a36 	fsts	s15, [sp, #216]
  3ccb80:	eeb1bacb 	fsqrts	s22, s22
  3ccb84:	eeb5bac0 	fcmpezs	s22
  3ccb88:	eef1fa10 	fmstat
  3ccb8c:	da00000f 	ble	3ccbd0 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi+0x1fc>
  3ccb90:	e28d40c4 	add	r4, sp, #196	; 0xc4
  3ccb94:	e1a01007 	mov	r1, r7
  3ccb98:	e1a00004 	mov	r0, r4
  3ccb9c:	ee1b2a10 	fmrs	r2, s22
  3ccba0:	eb00a6c0 	bl	3f66a8 <_ZNK6glitch4core8vector3dIfEdvEf>
  3ccba4:	e3002000 	movw	r2, #0	; 0x0
  3ccba8:	e1a01004 	mov	r1, r4
  3ccbac:	e28d00b8 	add	r0, sp, #184	; 0xb8
  3ccbb0:	e34424fa 	movt	r2, #17658	; 0x44fa
  3ccbb4:	eb009f20 	bl	3f483c <_ZNK6glitch4core8vector3dIfEmlEf>
  3ccbb8:	eddd6a2e 	flds	s13, [sp, #184]
  3ccbbc:	ed9d6a2f 	flds	s12, [sp, #188]
  3ccbc0:	eddd7a30 	flds	s15, [sp, #192]
  3ccbc4:	edcd6a34 	fsts	s13, [sp, #208]
  3ccbc8:	ed8d6a35 	fsts	s12, [sp, #212]
  3ccbcc:	edcd7a36 	fsts	s15, [sp, #216]
  3ccbd0:	e59db020 	ldr	fp, [sp, #32]
  3ccbd4:	ed9b7a00 	flds	s14, [fp]
  3ccbd8:	eddb5a01 	flds	s11, [fp, #4]
  3ccbdc:	ee776a66 	fsubs	s13, s14, s13
  3ccbe0:	ed9b7a02 	flds	s14, [fp, #8]
  3ccbe4:	e28d503c 	add	r5, sp, #60	; 0x3c
  3ccbe8:	e1a00005 	mov	r0, r5
  3ccbec:	e28daf45 	add	sl, sp, #276	; 0x114
  3ccbf0:	e28d9f43 	add	r9, sp, #268	; 0x10c
  3ccbf4:	ed5f8a30 	flds	s17, [pc, #-192]
  3ccbf8:	ed5faa32 	flds	s21, [pc, #-200]
  3ccbfc:	ed1f8a31 	flds	s16, [pc, #-196]
  3ccc00:	ee777a67 	fsubs	s15, s14, s15
  3ccc04:	edcd6a2b 	fsts	s13, [sp, #172]
  3ccc08:	ee356ac6 	fsubs	s12, s11, s12
  3ccc0c:	edcd7a2d 	fsts	s15, [sp, #180]
  3ccc10:	ed8d6a2c 	fsts	s12, [sp, #176]
  3ccc14:	eb002087 	bl	3d4e38 <_ZN15RayCastCallbackC1Ev>
  3ccc18:	eef77a00 	fconsts	s15, #112
  3ccc1c:	e3a03000 	mov	r3, #0	; 0x0
  3ccc20:	e1a04003 	mov	r4, r3
  3ccc24:	e58d3044 	str	r3, [sp, #68]
  3ccc28:	e59dc024 	ldr	ip, [sp, #36]
  3ccc2c:	e51f3100 	ldr	r3, [pc, #-256]	; 3ccb34 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi+0x160>
  3ccc30:	e59d001c 	ldr	r0, [sp, #28]
  3ccc34:	e58d6040 	str	r6, [sp, #64]
  3ccc38:	e79c3003 	ldr	r3, [ip, r3]
  3ccc3c:	e5cd8050 	strb	r8, [sp, #80]
  3ccc40:	e5cd0051 	strb	r0, [sp, #81]
  3ccc44:	e593b000 	ldr	fp, [r3]
  3ccc48:	ee3baa67 	fsubs	s20, s22, s15
  3ccc4c:	edcd7a17 	fsts	s15, [sp, #92]
  3ccc50:	eef09a67 	fcpys	s19, s15
  3ccc54:	eeb4aae8 	fcmpes	s20, s17
  3ccc58:	e1a0000b 	mov	r0, fp
  3ccc5c:	e1a01005 	mov	r1, r5
  3ccc60:	e1a0200a 	mov	r2, sl
  3ccc64:	e1a03009 	mov	r3, r9
  3ccc68:	eef1fa10 	fmstat
  3ccc6c:	da000055 	ble	3ccdc8 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi+0x3f4>
  3ccc70:	ee788aaa 	fadds	s17, s17, s21
  3ccc74:	ed9d7a2b 	flds	s14, [sp, #172]
  3ccc78:	eddd7a2c 	flds	s15, [sp, #176]
  3ccc7c:	eddd6a2d 	flds	s13, [sp, #180]
  3ccc80:	eddd5a34 	flds	s11, [sp, #208]
  3ccc84:	ed9d6a35 	flds	s12, [sp, #212]
  3ccc88:	ed9d5a36 	flds	s10, [sp, #216]
  3ccc8c:	e2844001 	add	r4, r4, #1	; 0x1
  3ccc90:	ee377a25 	fadds	s14, s14, s11
  3ccc94:	ee777a86 	fadds	s15, s15, s12
  3ccc98:	ed8d7a2b 	fsts	s14, [sp, #172]
  3ccc9c:	ee766a85 	fadds	s13, s13, s10
  3ccca0:	edcd7a2c 	fsts	s15, [sp, #176]
  3ccca4:	eeb4aae8 	fcmpes	s20, s17
  3ccca8:	edcd6a2d 	fsts	s13, [sp, #180]
  3cccac:	eec73a08 	fdivs	s7, s14, s16
  3cccb0:	eef1fa10 	fmstat
  3cccb4:	ee874a88 	fdivs	s8, s15, s16
  3cccb8:	eec64a88 	fdivs	s9, s13, s16
  3cccbc:	9a0000fa 	bls	3cd0ac <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi+0x6d8>
  3cccc0:	ee756a26 	fadds	s13, s10, s13
  3cccc4:	e3a0c000 	mov	ip, #0	; 0x0
  3cccc8:	e58dc044 	str	ip, [sp, #68]
  3ccccc:	edcd3a45 	fsts	s7, [sp, #276]
  3cccd0:	e59dc01c 	ldr	ip, [sp, #28]
  3cccd4:	ed8d4a46 	fsts	s8, [sp, #280]
  3cccd8:	edcd4a15 	fsts	s9, [sp, #84]
  3cccdc:	e58d6040 	str	r6, [sp, #64]
  3ccce0:	edcd9a17 	fsts	s19, [sp, #92]
  3ccce4:	e5cd8050 	strb	r8, [sp, #80]
  3ccce8:	e5cdc051 	strb	ip, [sp, #81]
  3cccec:	edcd4a00 	fsts	s9, [sp]
  3cccf0:	ee377a25 	fadds	s14, s14, s11
  3cccf4:	ee767a27 	fadds	s15, s12, s15
  3cccf8:	eec66a88 	fdivs	s13, s13, s16
  3cccfc:	eec77a88 	fdivs	s15, s15, s16
  3ccd00:	edcd6a16 	fsts	s13, [sp, #88]
  3ccd04:	edcd6a01 	fsts	s13, [sp, #4]
  3ccd08:	ee877a08 	fdivs	s14, s14, s16
  3ccd0c:	edcd7a44 	fsts	s15, [sp, #272]
  3ccd10:	ed8d7a43 	fsts	s14, [sp, #268]
  3ccd14:	eb1680bd 	bl	96d010 <_ZNK7b2World7RayCastEP17b2RayCastCallbackRK6b2Vec2S4_ff>
  3ccd18:	eddd7a17 	flds	s15, [sp, #92]
  3ccd1c:	eef47ae9 	fcmpes	s15, s19
  3ccd20:	eef1fa10 	fmstat
  3ccd24:	5affffca 	bpl	3ccc54 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi+0x280>
  3ccd28:	eef57ac0 	fcmpezs	s15
  3ccd2c:	eef1fa10 	fmstat
  3ccd30:	baffffc7 	blt	3ccc54 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi+0x280>
  3ccd34:	e59d018c 	ldr	r0, [sp, #396]
  3ccd38:	e3500000 	cmp	r0, #0	; 0x0
  3ccd3c:	0a00000f 	beq	3ccd80 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi+0x3ac>
  3ccd40:	e28d50a0 	add	r5, sp, #160	; 0xa0
  3ccd44:	ee172a90 	fmrs	r2, s15
  3ccd48:	e1a00005 	mov	r0, r5
  3ccd4c:	e28d10d0 	add	r1, sp, #208	; 0xd0
  3ccd50:	eb009eb9 	bl	3f483c <_ZNK6glitch4core8vector3dIfEmlEf>
  3ccd54:	e28d10ac 	add	r1, sp, #172	; 0xac
  3ccd58:	e1a02005 	mov	r2, r5
  3ccd5c:	e28d0094 	add	r0, sp, #148	; 0x94
  3ccd60:	eb009e8c 	bl	3f4798 <_ZNK6glitch4core8vector3dIfEplERKS2_>
  3ccd64:	eddd7a25 	flds	s15, [sp, #148]
  3ccd68:	e59d118c 	ldr	r1, [sp, #396]
  3ccd6c:	edc17a00 	fsts	s15, [r1]
  3ccd70:	eddd7a26 	flds	s15, [sp, #152]
  3ccd74:	edc17a01 	fsts	s15, [r1, #4]
  3ccd78:	eddd7a27 	flds	s15, [sp, #156]
  3ccd7c:	edc17a02 	fsts	s15, [r1, #8]
  3ccd80:	e59d2190 	ldr	r2, [sp, #400]
  3ccd84:	e3520000 	cmp	r2, #0	; 0x0
  3ccd88:	0a000005 	beq	3ccda4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi+0x3d0>
  3ccd8c:	eddd7a12 	flds	s15, [sp, #72]
  3ccd90:	edc27a00 	fsts	s15, [r2]
  3ccd94:	eddd7a13 	flds	s15, [sp, #76]
  3ccd98:	edc27a01 	fsts	s15, [r2, #4]
  3ccd9c:	ed5f7a9a 	flds	s15, [pc, #-616]
  3ccda0:	edc27a02 	fsts	s15, [r2, #8]
  3ccda4:	e59d3194 	ldr	r3, [sp, #404]
  3ccda8:	e3530000 	cmp	r3, #0	; 0x0
  3ccdac:	11a0a003 	movne	sl, r3
  3ccdb0:	159d3044 	ldrne	r3, [sp, #68]
  3ccdb4:	158a3000 	strne	r3, [sl]
  3ccdb8:	e59db198 	ldr	fp, [sp, #408]
  3ccdbc:	e35b0000 	cmp	fp, #0	; 0x0
  3ccdc0:	159d3060 	ldrne	r3, [sp, #96]
  3ccdc4:	158b3000 	strne	r3, [fp]
  3ccdc8:	e59d0024 	ldr	r0, [sp, #36]
  3ccdcc:	e59dc028 	ldr	ip, [sp, #40]
  3ccdd0:	e790300c 	ldr	r3, [r0, ip]
  3ccdd4:	e5d33000 	ldrb	r3, [r3]
  3ccdd8:	e3530000 	cmp	r3, #0	; 0x0
  3ccddc:	0a00000b 	beq	3cce10 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi+0x43c>
  3ccde0:	e59d1194 	ldr	r1, [sp, #404]
  3ccde4:	e3510000 	cmp	r1, #0	; 0x0
  3ccde8:	0a000008 	beq	3cce10 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi+0x43c>
  3ccdec:	e5910000 	ldr	r0, [r1]
  3ccdf0:	e3500000 	cmp	r0, #0	; 0x0
  3ccdf4:	0a000005 	beq	3cce10 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi+0x43c>
  3ccdf8:	e3a01000 	mov	r1, #0	; 0x0
  3ccdfc:	e7c7101f 	bfc	r1, #0, #8
  3cce00:	e7cf141f 	bfc	r1, #8, #8
  3cce04:	e38118ff 	orr	r1, r1, #16711680	; 0xff0000
  3cce08:	e38114ff 	orr	r1, r1, #-16777216	; 0xff000000
  3cce0c:	ebff9530 	bl	3b22d4 <_ZN9GS3DStuff9drawShapeEP9b2FixtureN6glitch5video6SColorE>
  3cce10:	eeb78a00 	fconsts	s16, #112
  3cce14:	eddd7a17 	flds	s15, [sp, #92]
  3cce18:	eef47ac8 	fcmpes	s15, s16
  3cce1c:	eef1fa10 	fmstat
  3cce20:	5a0000e3 	bpl	3cd1b4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi+0x7e0>
  3cce24:	e1a01007 	mov	r1, r7
  3cce28:	ee1b2a10 	fmrs	r2, s22
  3cce2c:	e28d0088 	add	r0, sp, #136	; 0x88
  3cce30:	e596502c 	ldr	r5, [r6, #44]
  3cce34:	eb00a61b 	bl	3f66a8 <_ZNK6glitch4core8vector3dIfEdvEf>
  3cce38:	eddd7a17 	flds	s15, [sp, #92]
  3cce3c:	ed1f7ac3 	flds	s14, [pc, #-780]
  3cce40:	ed9d6a22 	flds	s12, [sp, #136]
  3cce44:	eddd5a23 	flds	s11, [sp, #140]
  3cce48:	ee265a07 	fmuls	s10, s12, s14
  3cce4c:	ed9d4a35 	flds	s8, [sp, #212]
  3cce50:	ed9d6a24 	flds	s12, [sp, #144]
  3cce54:	e2444001 	sub	r4, r4, #1	; 0x1
  3cce58:	ee064a90 	fmsr	s13, r4
  3cce5c:	e59da190 	ldr	sl, [sp, #400]
  3cce60:	e1a00005 	mov	r0, r5
  3cce64:	e59db02c 	ldr	fp, [sp, #44]
  3cce68:	e28d207c 	add	r2, sp, #124	; 0x7c
  3cce6c:	e59d1020 	ldr	r1, [sp, #32]
  3cce70:	e59d318c 	ldr	r3, [sp, #396]
  3cce74:	e88d0c00 	stm	sp, {sl, fp}
  3cce78:	ee664a07 	fmuls	s9, s12, s14
  3cce7c:	ed9d6a36 	flds	s12, [sp, #216]
  3cce80:	ee655a87 	fmuls	s11, s11, s14
  3cce84:	ed9d7a34 	flds	s14, [sp, #208]
  3cce88:	ee276a86 	fmuls	s12, s15, s12
  3cce8c:	ee277a87 	fmuls	s14, s15, s14
  3cce90:	ee677a84 	fmuls	s15, s15, s8
  3cce94:	eef86ae6 	fsitos	s13, s13
  3cce98:	ee066aa4 	fmacs	s12, s13, s9
  3cce9c:	ee067a85 	fmacs	s14, s13, s10
  3ccea0:	ed8d6a21 	fsts	s12, [sp, #132]
  3ccea4:	ee467aa5 	fmacs	s15, s13, s11
  3ccea8:	ed8d7a1f 	fsts	s14, [sp, #124]
  3cceac:	edcd7a20 	fsts	s15, [sp, #128]
  3cceb0:	eb005241 	bl	3e17bc <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapERKN6glitch4core8vector3dIfEES5_PS3_S6_b>
  3cceb4:	e3500000 	cmp	r0, #0	; 0x0
  3cceb8:	0a0000c8 	beq	3cd1e0 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi+0x80c>
  3ccebc:	eddd7a17 	flds	s15, [sp, #92]
  3ccec0:	eef47a48 	fcmps	s15, s16
  3ccec4:	eef1fa10 	fmstat
  3ccec8:	13a00000 	movne	r0, #0	; 0x0
  3ccecc:	03a00001 	moveq	r0, #1	; 0x1
  3cced0:	eaffff12 	b	3ccb20 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi+0x14c>
  3cced4:	e596000c 	ldr	r0, [r6, #12]
  3cced8:	e3a01000 	mov	r1, #0	; 0x0
  3ccedc:	eb08437f 	bl	5ddce0 <_ZNK17GameObjectManager8GetFirstEi>
  3ccee0:	e2505000 	subs	r5, r0, #0	; 0x0
  3ccee4:	0a000135 	beq	3cd3c0 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi+0x9ec>
  3ccee8:	eeb78a00 	fconsts	s16, #112
  3cceec:	ed5fbaee 	flds	s23, [pc, #-952]
  3ccef0:	e59da190 	ldr	sl, [sp, #400]
  3ccef4:	e28d2f49 	add	r2, sp, #292	; 0x124
  3ccef8:	e28d3f47 	add	r3, sp, #284	; 0x11c
  3ccefc:	e58d2030 	str	r2, [sp, #48]
  3ccf00:	e58d3034 	str	r3, [sp, #52]
  3ccf04:	ed1fcaf3 	flds	s24, [pc, #-972]
  3ccf08:	ed5fcaf3 	flds	s25, [pc, #-972]
  3ccf0c:	e58da00c 	str	sl, [sp, #12]
  3ccf10:	eeb0aa6b 	fcpys	s20, s23
  3ccf14:	e595104c 	ldr	r1, [r5, #76]
  3ccf18:	e3a0b000 	mov	fp, #0	; 0x0
  3ccf1c:	e3a0a002 	mov	sl, #2	; 0x2
  3ccf20:	e1c121d8 	ldrd	r2, [r1, #24]
  3ccf24:	e1cd21f0 	strd	r2, [sp, #16]
  3ccf28:	e002200a 	and	r2, r2, sl
  3ccf2c:	e003300b 	and	r3, r3, fp
  3ccf30:	e192b003 	orrs	fp, r2, r3
  3ccf34:	13a04000 	movne	r4, #0	; 0x0
  3ccf38:	1a00000c 	bne	3ccf70 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi+0x59c>
  3ccf3c:	e5d14020 	ldrb	r4, [r1, #32]
  3ccf40:	e3540000 	cmp	r4, #0	; 0x0
  3ccf44:	11a04005 	movne	r4, r5
  3ccf48:	1a000008 	bne	3ccf70 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi+0x59c>
  3ccf4c:	e1cd21d0 	ldrd	r2, [sp, #16]
  3ccf50:	e3a00008 	mov	r0, #8	; 0x8
  3ccf54:	e3a01000 	mov	r1, #0	; 0x0
  3ccf58:	e0022000 	and	r2, r2, r0
  3ccf5c:	e0033001 	and	r3, r3, r1
  3ccf60:	e192c003 	orrs	ip, r2, r3
  3ccf64:	0a000023 	beq	3ccff8 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi+0x624>
  3ccf68:	e3550000 	cmp	r5, #0	; 0x0
  3ccf6c:	0a000021 	beq	3ccff8 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi+0x624>
  3ccf70:	e1550006 	cmp	r5, r6
  3ccf74:	0a00001f 	beq	3ccff8 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi+0x624>
  3ccf78:	e3580000 	cmp	r8, #0	; 0x0
  3ccf7c:	0a00005a 	beq	3cd0ec <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi+0x718>
  3ccf80:	e3540000 	cmp	r4, #0	; 0x0
  3ccf84:	0a000058 	beq	3cd0ec <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi+0x718>
  3ccf88:	e594309c 	ldr	r3, [r4, #156]
  3ccf8c:	e3530000 	cmp	r3, #0	; 0x0
  3ccf90:	0a000018 	beq	3ccff8 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi+0x624>
  3ccf94:	e596304c 	ldr	r3, [r6, #76]
  3ccf98:	e3a00002 	mov	r0, #2	; 0x2
  3ccf9c:	e3a01000 	mov	r1, #0	; 0x0
  3ccfa0:	e1c3a1d8 	ldrd	sl, [r3, #24]
  3ccfa4:	e00a2000 	and	r2, sl, r0
  3ccfa8:	e00b3001 	and	r3, fp, r1
  3ccfac:	e1920003 	orrs	r0, r2, r3
  3ccfb0:	1a0000fb 	bne	3cd3a4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi+0x9d0>
  3ccfb4:	eef77a00 	fconsts	s15, #112
  3ccfb8:	e28400a0 	add	r0, r4, #160	; 0xa0
  3ccfbc:	e28d1064 	add	r1, sp, #100	; 0x64
  3ccfc0:	e28d2f4b 	add	r2, sp, #300	; 0x12c
  3ccfc4:	e28d30f4 	add	r3, sp, #244	; 0xf4
  3ccfc8:	e28dc0e8 	add	ip, sp, #232	; 0xe8
  3ccfcc:	ed8daa3d 	fsts	s20, [sp, #244]
  3ccfd0:	ed8daa3e 	fsts	s20, [sp, #248]
  3ccfd4:	e58dc000 	str	ip, [sp]
  3ccfd8:	ed8daa3f 	fsts	s20, [sp, #252]
  3ccfdc:	ed8daa3a 	fsts	s20, [sp, #232]
  3ccfe0:	ed8daa3b 	fsts	s20, [sp, #236]
  3ccfe4:	ed8daa3c 	fsts	s20, [sp, #240]
  3ccfe8:	edcd7a4b 	fsts	s15, [sp, #300]
  3ccfec:	eb005cd3 	bl	3e4340 <_ZNK13CollisionMesh13intersectLineERKN6glitch4core6line3dIfEERfRNS1_8vector3dIfEEPS8_>
  3ccff0:	e3500000 	cmp	r0, #0	; 0x0
  3ccff4:	1a000005 	bne	3cd010 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi+0x63c>
  3ccff8:	eeb09a48 	fcpys	s18, s16
  3ccffc:	e5955014 	ldr	r5, [r5, #20]
  3cd000:	e3550000 	cmp	r5, #0	; 0x0
  3cd004:	0a000024 	beq	3cd09c <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi+0x6c8>
  3cd008:	eeb08a49 	fcpys	s16, s18
  3cd00c:	eaffffc0 	b	3ccf14 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi+0x540>
  3cd010:	ed9d9a4b 	flds	s18, [sp, #300]
  3cd014:	eeb49ac8 	fcmpes	s18, s16
  3cd018:	eef1fa10 	fmstat
  3cd01c:	5afffff5 	bpl	3ccff8 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi+0x624>
  3cd020:	e59d118c 	ldr	r1, [sp, #396]
  3cd024:	e3510000 	cmp	r1, #0	; 0x0
  3cd028:	0a000005 	beq	3cd044 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi+0x670>
  3cd02c:	eddd7a3d 	flds	s15, [sp, #244]
  3cd030:	edc17a00 	fsts	s15, [r1]
  3cd034:	eddd7a3e 	flds	s15, [sp, #248]
  3cd038:	edc17a01 	fsts	s15, [r1, #4]
  3cd03c:	eddd7a3f 	flds	s15, [sp, #252]
  3cd040:	edc17a02 	fsts	s15, [r1, #8]
  3cd044:	e59d200c 	ldr	r2, [sp, #12]
  3cd048:	e3520000 	cmp	r2, #0	; 0x0
  3cd04c:	0a000005 	beq	3cd068 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi+0x694>
  3cd050:	eddd7a3a 	flds	s15, [sp, #232]
  3cd054:	edc27a00 	fsts	s15, [r2]
  3cd058:	eddd7a3b 	flds	s15, [sp, #236]
  3cd05c:	edc27a01 	fsts	s15, [r2, #4]
  3cd060:	eddd7a3c 	flds	s15, [sp, #240]
  3cd064:	edc27a02 	fsts	s15, [r2, #8]
  3cd068:	e59d3194 	ldr	r3, [sp, #404]
  3cd06c:	e3530000 	cmp	r3, #0	; 0x0
  3cd070:	0affffe1 	beq	3ccffc <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi+0x628>
  3cd074:	e5943000 	ldr	r3, [r4]
  3cd078:	e1a00004 	mov	r0, r4
  3cd07c:	e1a0e00f 	mov	lr, pc
  3cd080:	e593f08c 	ldr	pc, [r3, #140]
  3cd084:	e59da194 	ldr	sl, [sp, #404]
  3cd088:	e5903078 	ldr	r3, [r0, #120]
  3cd08c:	e58a3000 	str	r3, [sl]
  3cd090:	e5955014 	ldr	r5, [r5, #20]
  3cd094:	e3550000 	cmp	r5, #0	; 0x0
  3cd098:	1affffda 	bne	3cd008 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi+0x634>
  3cd09c:	edd76a00 	flds	s13, [r7]
  3cd0a0:	ed975a01 	flds	s10, [r7, #4]
  3cd0a4:	ed977a02 	flds	s14, [r7, #8]
  3cd0a8:	eafffe7e 	b	3ccaa8 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi+0xd4>
  3cd0ac:	eec95a8b 	fdivs	s11, s19, s22
  3cd0b0:	edd72a00 	flds	s5, [r7]
  3cd0b4:	ed973a01 	flds	s6, [r7, #4]
  3cd0b8:	ed975a02 	flds	s10, [r7, #8]
  3cd0bc:	ee386aea 	fsubs	s12, s17, s21
  3cd0c0:	ee255a25 	fmuls	s10, s10, s11
  3cd0c4:	ee233a25 	fmuls	s6, s6, s11
  3cd0c8:	ee622aa5 	fmuls	s5, s5, s11
  3cd0cc:	ee3b6a46 	fsubs	s12, s22, s12
  3cd0d0:	ee265a05 	fmuls	s10, s12, s10
  3cd0d4:	ee665a22 	fmuls	s11, s12, s5
  3cd0d8:	ed8d5a36 	fsts	s10, [sp, #216]
  3cd0dc:	ee266a03 	fmuls	s12, s12, s6
  3cd0e0:	edcd5a34 	fsts	s11, [sp, #208]
  3cd0e4:	ed8d6a35 	fsts	s12, [sp, #212]
  3cd0e8:	eafffef4 	b	3cccc0 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi+0x2ec>
  3cd0ec:	e5953000 	ldr	r3, [r5]
  3cd0f0:	e1a00005 	mov	r0, r5
  3cd0f4:	e1a0e00f 	mov	lr, pc
  3cd0f8:	e593f08c 	ldr	pc, [r3, #140]
  3cd0fc:	e3500000 	cmp	r0, #0	; 0x0
  3cd100:	0affffbc 	beq	3ccff8 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi+0x624>
  3cd104:	e5953000 	ldr	r3, [r5]
  3cd108:	e1a00005 	mov	r0, r5
  3cd10c:	e1a0e00f 	mov	lr, pc
  3cd110:	e593f08c 	ldr	pc, [r3, #140]
  3cd114:	e5904078 	ldr	r4, [r0, #120]
  3cd118:	e3540000 	cmp	r4, #0	; 0x0
  3cd11c:	0affffb5 	beq	3ccff8 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi+0x624>
  3cd120:	eef7aa00 	fconsts	s21, #112
  3cd124:	e59db00c 	ldr	fp, [sp, #12]
  3cd128:	e28da0f4 	add	sl, sp, #244	; 0xf4
  3cd12c:	eebfba00 	fconsts	s22, #240
  3cd130:	e5d4303a 	ldrb	r3, [r4, #58]
  3cd134:	e3530000 	cmp	r3, #0	; 0x0
  3cd138:	1a000016 	bne	3cd198 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi+0x7c4>
  3cd13c:	eddd7a49 	flds	s15, [sp, #292]
  3cd140:	ed947a00 	flds	s14, [r4]
  3cd144:	eeb47ae7 	fcmpes	s14, s15
  3cd148:	eef1fa10 	fmstat
  3cd14c:	5a000011 	bpl	3cd198 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi+0x7c4>
  3cd150:	edd46a02 	flds	s13, [r4, #8]
  3cd154:	eef47ae6 	fcmpes	s15, s13
  3cd158:	eef1fa10 	fmstat
  3cd15c:	5a00000d 	bpl	3cd198 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi+0x7c4>
  3cd160:	eddd7a4a 	flds	s15, [sp, #296]
  3cd164:	ed946a01 	flds	s12, [r4, #4]
  3cd168:	eeb46ae7 	fcmpes	s12, s15
  3cd16c:	eef1fa10 	fmstat
  3cd170:	5a000008 	bpl	3cd198 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi+0x7c4>
  3cd174:	edd45a03 	flds	s11, [r4, #12]
  3cd178:	eef47ae5 	fcmpes	s15, s11
  3cd17c:	eef1fa10 	fmstat
  3cd180:	5a000004 	bpl	3cd198 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi+0x7c4>
  3cd184:	edd47a04 	flds	s15, [r4, #16]
  3cd188:	ee677a8c 	fmuls	s15, s15, s24
  3cd18c:	eef48ae7 	fcmpes	s17, s15
  3cd190:	eef1fa10 	fmstat
  3cd194:	ca00002e 	bgt	3cd254 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi+0x880>
  3cd198:	eeb09a48 	fcpys	s18, s16
  3cd19c:	e594401c 	ldr	r4, [r4, #28]
  3cd1a0:	e3540000 	cmp	r4, #0	; 0x0
  3cd1a4:	1eb08a49 	fcpysne	s16, s18
  3cd1a8:	1affffe0 	bne	3cd130 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi+0x75c>
  3cd1ac:	e58db00c 	str	fp, [sp, #12]
  3cd1b0:	eaffff91 	b	3ccffc <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi+0x628>
  3cd1b4:	e59dc190 	ldr	ip, [sp, #400]
  3cd1b8:	e1a02007 	mov	r2, r7
  3cd1bc:	e59da02c 	ldr	sl, [sp, #44]
  3cd1c0:	e596002c 	ldr	r0, [r6, #44]
  3cd1c4:	e59d1020 	ldr	r1, [sp, #32]
  3cd1c8:	e59d318c 	ldr	r3, [sp, #396]
  3cd1cc:	e58dc000 	str	ip, [sp]
  3cd1d0:	e58da004 	str	sl, [sp, #4]
  3cd1d4:	eb005178 	bl	3e17bc <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapERKN6glitch4core8vector3dIfEES5_PS3_S6_b>
  3cd1d8:	e3500000 	cmp	r0, #0	; 0x0
  3cd1dc:	1a000017 	bne	3cd240 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi+0x86c>
  3cd1e0:	e3a00000 	mov	r0, #0	; 0x0
  3cd1e4:	eafffe4d 	b	3ccb20 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi+0x14c>
  3cd1e8:	edd27a00 	flds	s15, [r2]
  3cd1ec:	ed916a00 	flds	s12, [r1]
  3cd1f0:	edd15a01 	flds	s11, [r1, #4]
  3cd1f4:	edd16a02 	flds	s13, [r1, #8]
  3cd1f8:	ed927a01 	flds	s14, [r2, #4]
  3cd1fc:	ee366a27 	fadds	s12, s12, s15
  3cd200:	edd27a02 	flds	s15, [r2, #8]
  3cd204:	e3a02000 	mov	r2, #0	; 0x0
  3cd208:	e7c7201f 	bfc	r2, #0, #8
  3cd20c:	e1a00001 	mov	r0, r1
  3cd210:	e7cf241f 	bfc	r2, #8, #8
  3cd214:	e28d1c01 	add	r1, sp, #256	; 0x100
  3cd218:	e38228ff 	orr	r2, r2, #16711680	; 0xff0000
  3cd21c:	e38224ff 	orr	r2, r2, #-16777216	; 0xff000000
  3cd220:	ee357a87 	fadds	s14, s11, s14
  3cd224:	ed8d6a40 	fsts	s12, [sp, #256]
  3cd228:	ee767aa7 	fadds	s15, s13, s15
  3cd22c:	ed8d7a41 	fsts	s14, [sp, #260]
  3cd230:	edcd7a42 	fsts	s15, [sp, #264]
  3cd234:	ebff9872 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3cd238:	e59d1020 	ldr	r1, [sp, #32]
  3cd23c:	eafffdf9 	b	3cca28 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi+0x54>
  3cd240:	eeb49a48 	fcmps	s18, s16
  3cd244:	eef1fa10 	fmstat
  3cd248:	13a00000 	movne	r0, #0	; 0x0
  3cd24c:	03a00001 	moveq	r0, #1	; 0x1
  3cd250:	eafffe32 	b	3ccb20 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi+0x14c>
  3cd254:	edd47a05 	flds	s15, [r4, #20]
  3cd258:	ee677a8c 	fmuls	s15, s15, s24
  3cd25c:	eef49ae7 	fcmpes	s19, s15
  3cd260:	eef1fa10 	fmstat
  3cd264:	5affffcb 	bpl	3cd198 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi+0x7c4>
  3cd268:	eddd7a47 	flds	s15, [sp, #284]
  3cd26c:	eeb47ae7 	fcmpes	s14, s15
  3cd270:	eef1fa10 	fmstat
  3cd274:	5affffc7 	bpl	3cd198 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi+0x7c4>
  3cd278:	eef46ae7 	fcmpes	s13, s15
  3cd27c:	eef1fa10 	fmstat
  3cd280:	daffffc4 	ble	3cd198 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi+0x7c4>
  3cd284:	eddd7a48 	flds	s15, [sp, #288]
  3cd288:	eeb46ae7 	fcmpes	s12, s15
  3cd28c:	eef1fa10 	fmstat
  3cd290:	5affffc0 	bpl	3cd198 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi+0x7c4>
  3cd294:	eef45ae7 	fcmpes	s11, s15
  3cd298:	eef1fa10 	fmstat
  3cd29c:	daffffbd 	ble	3cd198 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi+0x7c4>
  3cd2a0:	e5943024 	ldr	r3, [r4, #36]
  3cd2a4:	e5941020 	ldr	r1, [r4, #32]
  3cd2a8:	e1a00003 	mov	r0, r3
  3cd2ac:	e59d2030 	ldr	r2, [sp, #48]
  3cd2b0:	e281100c 	add	r1, r1, #12	; 0xc
  3cd2b4:	e5933000 	ldr	r3, [r3]
  3cd2b8:	e1a0e00f 	mov	lr, pc
  3cd2bc:	e593f00c 	ldr	pc, [r3, #12]
  3cd2c0:	e3500000 	cmp	r0, #0	; 0x0
  3cd2c4:	0affffb3 	beq	3cd198 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi+0x7c4>
  3cd2c8:	e5943024 	ldr	r3, [r4, #36]
  3cd2cc:	e5941020 	ldr	r1, [r4, #32]
  3cd2d0:	e1a00003 	mov	r0, r3
  3cd2d4:	e59d2034 	ldr	r2, [sp, #52]
  3cd2d8:	e281100c 	add	r1, r1, #12	; 0xc
  3cd2dc:	e5933000 	ldr	r3, [r3]
  3cd2e0:	e1a0e00f 	mov	lr, pc
  3cd2e4:	e593f00c 	ldr	pc, [r3, #12]
  3cd2e8:	e3500000 	cmp	r0, #0	; 0x0
  3cd2ec:	0affffa9 	beq	3cd198 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi+0x7c4>
  3cd2f0:	e1a0000a 	mov	r0, sl
  3cd2f4:	e5941020 	ldr	r1, [r4, #32]
  3cd2f8:	e5942024 	ldr	r2, [r4, #36]
  3cd2fc:	e59d3030 	ldr	r3, [sp, #48]
  3cd300:	eb1673eb 	bl	96a2b4 <_ZNK6b2Body17GetZSpanFromPointEP7b2ShapeRK6b2Vec2>
  3cd304:	eddd7a3d 	flds	s15, [sp, #244]
  3cd308:	ee677a8c 	fmuls	s15, s15, s24
  3cd30c:	ed9d6a3e 	flds	s12, [sp, #248]
  3cd310:	eef49ae7 	fcmpes	s19, s15
  3cd314:	eef1fa10 	fmstat
  3cd318:	daffff9e 	ble	3cd198 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi+0x7c4>
  3cd31c:	ee267a0c 	fmuls	s14, s12, s24
  3cd320:	eef48ac7 	fcmpes	s17, s14
  3cd324:	eef1fa10 	fmstat
  3cd328:	5affff9a 	bpl	3cd198 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi+0x7c4>
  3cd32c:	edd76a02 	flds	s13, [r7, #8]
  3cd330:	eef56ac0 	fcmpezs	s13
  3cd334:	eef1fa10 	fmstat
  3cd338:	da00003a 	ble	3cd428 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi+0xa54>
  3cd33c:	eef48ae7 	fcmpes	s17, s15
  3cd340:	eef1fa10 	fmstat
  3cd344:	5a000021 	bpl	3cd3d0 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi+0x9fc>
  3cd348:	ee377ae8 	fsubs	s14, s15, s17
  3cd34c:	ee879a26 	fdivs	s18, s14, s13
  3cd350:	eeb49ac8 	fcmpes	s18, s16
  3cd354:	eef1fa10 	fmstat
  3cd358:	5affff8e 	bpl	3cd198 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi+0x7c4>
  3cd35c:	e59dc18c 	ldr	ip, [sp, #396]
  3cd360:	e35c0000 	cmp	ip, #0	; 0x0
  3cd364:	0a000005 	beq	3cd380 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi+0x9ac>
  3cd368:	e59d0020 	ldr	r0, [sp, #32]
  3cd36c:	edd06a00 	flds	s13, [r0]
  3cd370:	ed907a01 	flds	s14, [r0, #4]
  3cd374:	edcc6a00 	fsts	s13, [ip]
  3cd378:	ed8c7a01 	fsts	s14, [ip, #4]
  3cd37c:	edcc7a02 	fsts	s15, [ip, #8]
  3cd380:	e35b0000 	cmp	fp, #0	; 0x0
  3cd384:	1dcbba00 	fstsne	s23, [fp]
  3cd388:	1dcbba01 	fstsne	s23, [fp, #4]
  3cd38c:	1d8bba02 	fstsne	s22, [fp, #8]
  3cd390:	e59d1194 	ldr	r1, [sp, #404]
  3cd394:	e3510000 	cmp	r1, #0	; 0x0
  3cd398:	11a02001 	movne	r2, r1
  3cd39c:	15824000 	strne	r4, [r2]
  3cd3a0:	eaffff7d 	b	3cd19c <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi+0x7c8>
  3cd3a4:	e5963000 	ldr	r3, [r6]
  3cd3a8:	e1a00006 	mov	r0, r6
  3cd3ac:	e1a0e00f 	mov	lr, pc
  3cd3b0:	e593f140 	ldr	pc, [r3, #320]
  3cd3b4:	e1540000 	cmp	r4, r0
  3cd3b8:	1afffefd 	bne	3ccfb4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi+0x5e0>
  3cd3bc:	eaffff0d 	b	3ccff8 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi+0x624>
  3cd3c0:	edd76a00 	flds	s13, [r7]
  3cd3c4:	ed975a01 	flds	s10, [r7, #4]
  3cd3c8:	ed977a02 	flds	s14, [r7, #8]
  3cd3cc:	eafffdb4 	b	3ccaa4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi+0xd0>
  3cd3d0:	eeb58ac0 	fcmpezs	s16
  3cd3d4:	eef1fa10 	fmstat
  3cd3d8:	daffff6e 	ble	3cd198 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi+0x7c4>
  3cd3dc:	e59d318c 	ldr	r3, [sp, #396]
  3cd3e0:	e3530000 	cmp	r3, #0	; 0x0
  3cd3e4:	0a000005 	beq	3cd400 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi+0xa2c>
  3cd3e8:	e59dc020 	ldr	ip, [sp, #32]
  3cd3ec:	ed9c7a00 	flds	s14, [ip]
  3cd3f0:	eddc7a01 	flds	s15, [ip, #4]
  3cd3f4:	ed837a00 	fsts	s14, [r3]
  3cd3f8:	edc37a01 	fsts	s15, [r3, #4]
  3cd3fc:	edc38a02 	fsts	s17, [r3, #8]
  3cd400:	e35b0000 	cmp	fp, #0	; 0x0
  3cd404:	1dcbba00 	fstsne	s23, [fp]
  3cd408:	1dcbba01 	fstsne	s23, [fp, #4]
  3cd40c:	1dcbaa02 	fstsne	s21, [fp, #8]
  3cd410:	e59d0194 	ldr	r0, [sp, #404]
  3cd414:	e3500000 	cmp	r0, #0	; 0x0
  3cd418:	159d1194 	ldrne	r1, [sp, #404]
  3cd41c:	15814000 	strne	r4, [r1]
  3cd420:	ed9f9a32 	flds	s18, [pc, #200]
  3cd424:	eaffff5c 	b	3cd19c <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi+0x7c8>
  3cd428:	eef49ac7 	fcmpes	s19, s14
  3cd42c:	eef1fa10 	fmstat
  3cd430:	da000017 	ble	3cd494 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi+0xac0>
  3cd434:	eef07a69 	fcpys	s15, s19
  3cd438:	ee467a2c 	fmacs	s15, s12, s25
  3cd43c:	ee879aa6 	fdivs	s18, s15, s13
  3cd440:	eeb49ac8 	fcmpes	s18, s16
  3cd444:	eef1fa10 	fmstat
  3cd448:	5affff52 	bpl	3cd198 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi+0x7c4>
  3cd44c:	e59d018c 	ldr	r0, [sp, #396]
  3cd450:	e3500000 	cmp	r0, #0	; 0x0
  3cd454:	0a000005 	beq	3cd470 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi+0xa9c>
  3cd458:	e59d1020 	ldr	r1, [sp, #32]
  3cd45c:	edd16a00 	flds	s13, [r1]
  3cd460:	edd17a01 	flds	s15, [r1, #4]
  3cd464:	edc06a00 	fsts	s13, [r0]
  3cd468:	edc07a01 	fsts	s15, [r0, #4]
  3cd46c:	ed807a02 	fsts	s14, [r0, #8]
  3cd470:	e35b0000 	cmp	fp, #0	; 0x0
  3cd474:	1dcbba00 	fstsne	s23, [fp]
  3cd478:	1dcbba01 	fstsne	s23, [fp, #4]
  3cd47c:	1dcbaa02 	fstsne	s21, [fp, #8]
  3cd480:	e59d2194 	ldr	r2, [sp, #404]
  3cd484:	e3520000 	cmp	r2, #0	; 0x0
  3cd488:	11a03002 	movne	r3, r2
  3cd48c:	15834000 	strne	r4, [r3]
  3cd490:	eaffff41 	b	3cd19c <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi+0x7c8>
  3cd494:	eeb58ac0 	fcmpezs	s16
  3cd498:	eef1fa10 	fmstat
  3cd49c:	daffff3d 	ble	3cd198 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi+0x7c4>
  3cd4a0:	e59dc18c 	ldr	ip, [sp, #396]
  3cd4a4:	e35c0000 	cmp	ip, #0	; 0x0
  3cd4a8:	0a000005 	beq	3cd4c4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi+0xaf0>
  3cd4ac:	e59d0020 	ldr	r0, [sp, #32]
  3cd4b0:	ed907a00 	flds	s14, [r0]
  3cd4b4:	edd07a01 	flds	s15, [r0, #4]
  3cd4b8:	ed8c7a00 	fsts	s14, [ip]
  3cd4bc:	edcc7a01 	fsts	s15, [ip, #4]
  3cd4c0:	edcc9a02 	fsts	s19, [ip, #8]
  3cd4c4:	e35b0000 	cmp	fp, #0	; 0x0
  3cd4c8:	1dcbba00 	fstsne	s23, [fp]
  3cd4cc:	1dcbba01 	fstsne	s23, [fp, #4]
  3cd4d0:	1dcbaa02 	fstsne	s21, [fp, #8]
  3cd4d4:	e59d1194 	ldr	r1, [sp, #404]
  3cd4d8:	e3510000 	cmp	r1, #0	; 0x0
  3cd4dc:	0affffcf 	beq	3cd420 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi+0xa4c>
  3cd4e0:	e59d2194 	ldr	r2, [sp, #404]
  3cd4e4:	ed9f9a01 	flds	s18, [pc, #4]
  3cd4e8:	e5824000 	str	r4, [r2]
  3cd4ec:	eaffff2a 	b	3cd19c <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi+0x7c8>
  3cd4f0:	00000000 	.word	0x00000000
