/* _ZN11SSegmentExt17MakeWallCollisionERN6glitch4core8vector3dIfEES4_S4_S4_PNS0_5scene10ISceneNodeE
 * SSegmentExt::MakeWallCollision(glitch::core::vector3d<float>&, glitch::core::vector3d<float>&, glitch::core::vector3d<float>&, glitch::core::vector3d<float>&, glitch::scene::ISceneNode*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31466
 * Address: 0x0052d8fc  Size: 0x250
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SSegmentExt
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31466
 * Status: analysis listing
 */

0052d8fc <_ZN11SSegmentExt17MakeWallCollisionERN6glitch4core8vector3dIfEES4_S4_S4_PNS0_5scene10ISceneNodeE>:
  52d8fc:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  52d900:	eddf7a87 	flds	s15, [pc, #540]
  52d904:	ed2d8b0c 	vstmdb	sp!, {d8-d13}
  52d908:	ed91aa01 	flds	s20, [r1, #4]
  52d90c:	ed92da01 	flds	s26, [r2, #4]
  52d910:	eeca4a27 	fdivs	s9, s20, s15
  52d914:	ed919a00 	flds	s18, [r1]
  52d918:	ed92ca00 	flds	s24, [r2]
  52d91c:	e1a07000 	mov	r7, r0
  52d920:	e590001c 	ldr	r0, [r0, #28]
  52d924:	ed905a02 	flds	s10, [r0, #8]
  52d928:	edd05a01 	flds	s11, [r0, #4]
  52d92c:	e24dd064 	sub	sp, sp, #100	; 0x64
  52d930:	e59f4200 	ldr	r4, [pc, #512]	; 52db38 <_ZN11SSegmentExt17MakeWallCollisionERN6glitch4core8vector3dIfEES4_S4_S4_PNS0_5scene10ISceneNodeE+0x23c>
  52d934:	e59dc0b4 	ldr	ip, [sp, #180]
  52d938:	e08f4004 	add	r4, pc, r4
  52d93c:	ee8d7a27 	fdivs	s14, s26, s15
  52d940:	eec96a27 	fdivs	s13, s18, s15
  52d944:	ee8c6a27 	fdivs	s12, s24, s15
  52d948:	ee377a45 	fsubs	s14, s14, s10
  52d94c:	ee345ac5 	fsubs	s10, s9, s10
  52d950:	ed8d7a16 	fsts	s14, [sp, #88]
  52d954:	ee377a45 	fsubs	s14, s14, s10
  52d958:	ed8d5a14 	fsts	s10, [sp, #80]
  52d95c:	ee366a65 	fsubs	s12, s12, s11
  52d960:	ee766ae5 	fsubs	s13, s13, s11
  52d964:	ed8d6a15 	fsts	s12, [sp, #84]
  52d968:	ee277a07 	fmuls	s14, s14, s14
  52d96c:	edcd6a13 	fsts	s13, [sp, #76]
  52d970:	ee766a66 	fsubs	s13, s12, s13
  52d974:	ee067aa6 	fmacs	s14, s13, s13
  52d978:	eddf6a6a 	flds	s13, [pc, #424]
  52d97c:	eeb47ae6 	fcmpes	s14, s13
  52d980:	eef1fa10 	fmstat
  52d984:	9a00004d 	bls	52dac0 <_ZN11SSegmentExt17MakeWallCollisionERN6glitch4core8vector3dIfEES4_S4_S4_PNS0_5scene10ISceneNodeE+0x1c4>
  52d988:	ed937a02 	flds	s14, [r3, #8]
  52d98c:	ed926a02 	flds	s12, [r2, #8]
  52d990:	ee877a27 	fdivs	s14, s14, s15
  52d994:	e59d00b0 	ldr	r0, [sp, #176]
  52d998:	edd06a02 	flds	s13, [r0, #8]
  52d99c:	e59f5198 	ldr	r5, [pc, #408]	; 52db3c <_ZN11SSegmentExt17MakeWallCollisionERN6glitch4core8vector3dIfEES4_S4_S4_PNS0_5scene10ISceneNodeE+0x240>
  52d9a0:	e3a03001 	mov	r3, #1	; 0x1
  52d9a4:	e3002176 	movw	r2, #374	; 0x176
  52d9a8:	e08f5005 	add	r5, pc, r5
  52d9ac:	e3a00020 	mov	r0, #32	; 0x20
  52d9b0:	e1a08003 	mov	r8, r3
  52d9b4:	e3a06000 	mov	r6, #0	; 0x0
  52d9b8:	ed9f8a5b 	flds	s16, [pc, #364]
  52d9bc:	e3e0a000 	mvn	sl, #0	; 0x0
  52d9c0:	eec65aa7 	fdivs	s11, s13, s15
  52d9c4:	edd16a02 	flds	s13, [r1, #8]
  52d9c8:	e1a01005 	mov	r1, r5
  52d9cc:	ed8d7a10 	fsts	s14, [sp, #64]
  52d9d0:	ee866a27 	fdivs	s12, s12, s15
  52d9d4:	edcd5a0f 	fsts	s11, [sp, #60]
  52d9d8:	eec67aa7 	fdivs	s15, s13, s15
  52d9dc:	ed8d6a12 	fsts	s12, [sp, #72]
  52d9e0:	edcd7a11 	fsts	s15, [sp, #68]
  52d9e4:	ebf97a30 	bl	38c2ac <_Z11CustomAllocjPKcii>
  52d9e8:	e1a01005 	mov	r1, r5
  52d9ec:	eddf7a4f 	flds	s15, [pc, #316]
  52d9f0:	e3002177 	movw	r2, #375	; 0x177
  52d9f4:	e1a03008 	mov	r3, r8
  52d9f8:	e1a0c000 	mov	ip, r0
  52d9fc:	e59f013c 	ldr	r0, [pc, #316]	; 52db40 <_ZN11SSegmentExt17MakeWallCollisionERN6glitch4core8vector3dIfEES4_S4_S4_PNS0_5scene10ISceneNodeE+0x244>
  52da00:	edcc7a03 	fsts	s15, [ip, #12]
  52da04:	ed8c8a04 	fsts	s16, [ip, #16]
  52da08:	ed8c8a05 	fsts	s16, [ip, #20]
  52da0c:	e58c6004 	str	r6, [ip, #4]
  52da10:	e7940000 	ldr	r0, [r4, r0]
  52da14:	e58c6008 	str	r6, [ip, #8]
  52da18:	e1cc81ba 	strh	r8, [ip, #26]
  52da1c:	e2800008 	add	r0, r0, #8	; 0x8
  52da20:	e1cca1bc 	strh	sl, [ip, #28]
  52da24:	e58c0000 	str	r0, [ip]
  52da28:	e3a00078 	mov	r0, #120	; 0x78
  52da2c:	e1cc61be 	strh	r6, [ip, #30]
  52da30:	e5cc6018 	strb	r6, [ip, #24]
  52da34:	e58dc05c 	str	ip, [sp, #92]
  52da38:	ebf97a1b 	bl	38c2ac <_Z11CustomAllocjPKcii>
  52da3c:	e59f3100 	ldr	r3, [pc, #256]	; 52db44 <_ZN11SSegmentExt17MakeWallCollisionERN6glitch4core8vector3dIfEES4_S4_S4_PNS0_5scene10ISceneNodeE+0x248>
  52da40:	eddf7a3b 	flds	s15, [pc, #236]
  52da44:	e28d104c 	add	r1, sp, #76	; 0x4c
  52da48:	e3a02002 	mov	r2, #2	; 0x2
  52da4c:	e7943003 	ldr	r3, [r4, r3]
  52da50:	e2833008 	add	r3, r3, #8	; 0x8
  52da54:	edc07a02 	fsts	s15, [r0, #8]
  52da58:	e5803000 	str	r3, [r0]
  52da5c:	ed808a03 	fsts	s16, [r0, #12]
  52da60:	ed808a04 	fsts	s16, [r0, #16]
  52da64:	e5806074 	str	r6, [r0, #116]
  52da68:	e28d303c 	add	r3, sp, #60	; 0x3c
  52da6c:	e5808004 	str	r8, [r0, #4]
  52da70:	e1a05000 	mov	r5, r0
  52da74:	eb10ea59 	bl	9683e0 <_ZN14b2PolygonShape3SetEPK6b2Vec2iPKf>
  52da78:	eef77a00 	fconsts	s15, #112
  52da7c:	e59d305c 	ldr	r3, [sp, #92]
  52da80:	e28d1060 	add	r1, sp, #96	; 0x60
  52da84:	edc37a05 	fsts	s15, [r3, #20]
  52da88:	e59d305c 	ldr	r3, [sp, #92]
  52da8c:	ed838a04 	fsts	s16, [r3, #16]
  52da90:	e59d305c 	ldr	r3, [sp, #92]
  52da94:	e1c381ba 	strh	r8, [r3, #26]
  52da98:	e59d305c 	ldr	r3, [sp, #92]
  52da9c:	e1c3a1bc 	strh	sl, [r3, #28]
  52daa0:	e5313004 	ldr	r3, [r1, #-4]!
  52daa4:	e5835004 	str	r5, [r3, #4]
  52daa8:	e597001c 	ldr	r0, [r7, #28]
  52daac:	e280003c 	add	r0, r0, #60	; 0x3c
  52dab0:	eb006a6b 	bl	548464 <_ZNSt6vectorIP12b2FixtureDef13GameAllocatorIS1_EE9push_backERKS1_>
  52dab4:	e28dd064 	add	sp, sp, #100	; 0x64
  52dab8:	ecbd8b0c 	vldmia	sp!, {d8-d13}
  52dabc:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  52dac0:	e59c3000 	ldr	r3, [ip]
  52dac4:	e1a0000c 	mov	r0, ip
  52dac8:	ed91ba02 	flds	s22, [r1, #8]
  52dacc:	ed928a02 	flds	s16, [r2, #8]
  52dad0:	e1a0e00f 	mov	lr, pc
  52dad4:	e593f068 	ldr	pc, [r3, #104]
  52dad8:	eeb79ac9 	fcvtds	d9, s18
  52dadc:	e3a02000 	mov	r2, #0	; 0x0
  52dae0:	e3a035fa 	mov	r3, #1048576000	; 0x3e800000
  52dae4:	eeb7aaca 	fcvtds	d10, s20
  52dae8:	ed8d9b00 	vstr	d9, [sp]
  52daec:	eeb7bacb 	fcvtds	d11, s22
  52daf0:	ed8dab02 	vstr	d10, [sp, #8]
  52daf4:	eeb7cacc 	fcvtds	d12, s24
  52daf8:	ed8dbb04 	vstr	d11, [sp, #16]
  52dafc:	eeb7dacd 	fcvtds	d13, s26
  52db00:	ed8dcb06 	vstr	d12, [sp, #24]
  52db04:	e58d0030 	str	r0, [sp, #48]
  52db08:	e59f0038 	ldr	r0, [pc, #56]	; 52db48 <_ZN11SSegmentExt17MakeWallCollisionERN6glitch4core8vector3dIfEES4_S4_S4_PNS0_5scene10ISceneNodeE+0x24c>
  52db0c:	eeb78ac8 	fcvtds	d8, s16
  52db10:	e08f0000 	add	r0, pc, r0
  52db14:	ed8ddb08 	vstr	d13, [sp, #32]
  52db18:	ed8d8b0a 	vstr	d8, [sp, #40]
  52db1c:	eb0f5cf9 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  52db20:	eaffffe3 	b	52dab4 <_ZN11SSegmentExt17MakeWallCollisionERN6glitch4core8vector3dIfEES4_S4_S4_PNS0_5scene10ISceneNodeE+0x1b8>
  52db24:	42c80000 	.word	0x42c80000
  52db28:	28800000 	.word	0x28800000
  52db2c:	00000000 	.word	0x00000000
  52db30:	3e4ccccd 	.word	0x3e4ccccd
  52db34:	3c23d70a 	.word	0x3c23d70a
  52db38:	00957b6c 	.word	0x00957b6c
  52db3c:	00818568 	.word	0x00818568
  52db40:	000026a0 	.word	0x000026a0
  52db44:	00001828 	.word	0x00001828
  52db48:	0081852c 	.word	0x0081852c
