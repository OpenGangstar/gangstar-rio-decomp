/* _ZN7Vehicle28resetWeaponDestinationVectorEf
 * Vehicle::resetWeaponDestinationVector(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8148
 * Address: 0x0061b7dc  Size: 0x450
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 8148
 * Status: analysis listing
 */

0061b7dc <_ZN7Vehicle28resetWeaponDestinationVectorEf>:
  61b7dc:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  61b7e0:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  61b7e4:	e5d03791 	ldrb	r3, [r0, #1937]
  61b7e8:	ee081a10 	fmsr	s16, r1
  61b7ec:	e24dd0dc 	sub	sp, sp, #220	; 0xdc
  61b7f0:	e1a04000 	mov	r4, r0
  61b7f4:	e3530000 	cmp	r3, #0	; 0x0
  61b7f8:	1a000012 	bne	61b848 <_ZN7Vehicle28resetWeaponDestinationVectorEf+0x6c>
  61b7fc:	e5903374 	ldr	r3, [r0, #884]
  61b800:	e3530000 	cmp	r3, #0	; 0x0
  61b804:	1a00000f 	bne	61b848 <_ZN7Vehicle28resetWeaponDestinationVectorEf+0x6c>
  61b808:	e5d03792 	ldrb	r3, [r0, #1938]
  61b80c:	e3530000 	cmp	r3, #0	; 0x0
  61b810:	1a00000c 	bne	61b848 <_ZN7Vehicle28resetWeaponDestinationVectorEf+0x6c>
  61b814:	e5903364 	ldr	r3, [r0, #868]
  61b818:	e3530000 	cmp	r3, #0	; 0x0
  61b81c:	0a000009 	beq	61b848 <_ZN7Vehicle28resetWeaponDestinationVectorEf+0x6c>
  61b820:	e59027d0 	ldr	r2, [r0, #2000]
  61b824:	e3520000 	cmp	r2, #0	; 0x0
  61b828:	da000009 	ble	61b854 <_ZN7Vehicle28resetWeaponDestinationVectorEf+0x78>
  61b82c:	e59027dc 	ldr	r2, [r0, #2012]
  61b830:	e5922000 	ldr	r2, [r2]
  61b834:	e3520000 	cmp	r2, #0	; 0x0
  61b838:	0a000005 	beq	61b854 <_ZN7Vehicle28resetWeaponDestinationVectorEf+0x78>
  61b83c:	e5922960 	ldr	r2, [r2, #2400]
  61b840:	e3520000 	cmp	r2, #0	; 0x0
  61b844:	0a000002 	beq	61b854 <_ZN7Vehicle28resetWeaponDestinationVectorEf+0x78>
  61b848:	e28dd0dc 	add	sp, sp, #220	; 0xdc
  61b84c:	ecbd8b04 	vldmia	sp!, {d8-d9}
  61b850:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  61b854:	e5935024 	ldr	r5, [r3, #36]
  61b858:	e28d808c 	add	r8, sp, #140	; 0x8c
  61b85c:	eddf8aef 	flds	s17, [pc, #956]
  61b860:	e1a00005 	mov	r0, r5
  61b864:	e5953000 	ldr	r3, [r5]
  61b868:	e1a0e00f 	mov	lr, pc
  61b86c:	e593f09c 	ldr	pc, [r3, #156]
  61b870:	e890000f 	ldm	r0, {r0, r1, r2, r3}
  61b874:	e888000f 	stm	r8, {r0, r1, r2, r3}
  61b878:	eddd7a25 	flds	s15, [sp, #148]
  61b87c:	eef47a68 	fcmps	s15, s17
  61b880:	eef1fa10 	fmstat
  61b884:	1a000061 	bne	61ba10 <_ZN7Vehicle28resetWeaponDestinationVectorEf+0x234>
  61b888:	e5943158 	ldr	r3, [r4, #344]
  61b88c:	e3530000 	cmp	r3, #0	; 0x0
  61b890:	0affffec 	beq	61b848 <_ZN7Vehicle28resetWeaponDestinationVectorEf+0x6c>
  61b894:	e1a00003 	mov	r0, r3
  61b898:	e5933000 	ldr	r3, [r3]
  61b89c:	e1a0e00f 	mov	lr, pc
  61b8a0:	e593f09c 	ldr	pc, [r3, #156]
  61b8a4:	e28d506c 	add	r5, sp, #108	; 0x6c
  61b8a8:	e890000f 	ldm	r0, {r0, r1, r2, r3}
  61b8ac:	e885000f 	stm	r5, {r0, r1, r2, r3}
  61b8b0:	eddd7a1b 	flds	s15, [sp, #108]
  61b8b4:	eef57a40 	fcmpzs	s15
  61b8b8:	eef1fa10 	fmstat
  61b8bc:	0affffe1 	beq	61b848 <_ZN7Vehicle28resetWeaponDestinationVectorEf+0x6c>
  61b8c0:	e5940158 	ldr	r0, [r4, #344]
  61b8c4:	eb01f0ff 	bl	697cc8 <_ZNK6glitch5scene10ISceneNode25getRelativeTransformationEv>
  61b8c8:	e1a01000 	mov	r1, r0
  61b8cc:	e28d0008 	add	r0, sp, #8	; 0x8
  61b8d0:	eb004eab 	bl	62f384 <_ZN10VehicleTabD0Ev+0xfb4>
  61b8d4:	e28d00a8 	add	r0, sp, #168	; 0xa8
  61b8d8:	ed9d9a06 	flds	s18, [sp, #24]
  61b8dc:	eddd8a07 	flds	s17, [sp, #28]
  61b8e0:	eddf7ace 	flds	s15, [pc, #824]
  61b8e4:	e3a03000 	mov	r3, #0	; 0x0
  61b8e8:	edcd7a2c 	fsts	s15, [sp, #176]
  61b8ec:	eddd9a08 	flds	s19, [sp, #32]
  61b8f0:	e5cd3048 	strb	r3, [sp, #72]
  61b8f4:	ed8d9a2a 	fsts	s18, [sp, #168]
  61b8f8:	edcd8a2b 	fsts	s17, [sp, #172]
  61b8fc:	ebf763b5 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  61b900:	eddd7a2b 	flds	s15, [sp, #172]
  61b904:	ee687aa7 	fmuls	s15, s17, s15
  61b908:	eddd6a2a 	flds	s13, [sp, #168]
  61b90c:	ee497a26 	fmacs	s15, s18, s13
  61b910:	eddd6a2c 	flds	s13, [sp, #176]
  61b914:	ee497aa6 	fmacs	s15, s19, s13
  61b918:	eeb77a00 	fconsts	s14, #112
  61b91c:	eef47ac7 	fcmpes	s15, s14
  61b920:	eef1fa10 	fmstat
  61b924:	cef07a47 	fcpysgt	s15, s14
  61b928:	ca000003 	bgt	61b93c <_ZN7Vehicle28resetWeaponDestinationVectorEf+0x160>
  61b92c:	eebf7a00 	fconsts	s14, #240
  61b930:	eef47a47 	fcmps	s15, s14
  61b934:	eef1fa10 	fmstat
  61b938:	4ef07a47 	fcpysmi	s15, s14
  61b93c:	eeb76ae7 	fcvtds	d6, s15
  61b940:	ec510b16 	vmov	r0, r1, d6
  61b944:	ebf55582 	bl	370f54 <_ZN3glf11GlobalsBaseD1Ev-0x5f4>
  61b948:	e5943364 	ldr	r3, [r4, #868]
  61b94c:	eddf7ab4 	flds	s15, [pc, #720]
  61b950:	ed937a67 	flds	s14, [r3, #412]
  61b954:	ee677a27 	fmuls	s15, s14, s15
  61b958:	ec410b16 	vmov	d6, r0, r1
  61b95c:	eeb77bc6 	fcvtsd	s14, d6
  61b960:	eef06a47 	fcpys	s13, s14
  61b964:	ee476a88 	fmacs	s13, s15, s16
  61b968:	eef56ac0 	fcmpezs	s13
  61b96c:	eeb08a66 	fcpys	s16, s13
  61b970:	eef1fa10 	fmstat
  61b974:	5a00009a 	bpl	61bbe4 <_ZN7Vehicle28resetWeaponDestinationVectorEf+0x408>
  61b978:	e3a03000 	mov	r3, #0	; 0x0
  61b97c:	ed9f8aa7 	flds	s16, [pc, #668]
  61b980:	eddf7aa6 	flds	s15, [pc, #664]
  61b984:	edcd7a19 	fsts	s15, [sp, #100]
  61b988:	edcd7a17 	fsts	s15, [sp, #92]
  61b98c:	edcd7a18 	fsts	s15, [sp, #96]
  61b990:	eef77a00 	fconsts	s15, #112
  61b994:	e3530000 	cmp	r3, #0	; 0x0
  61b998:	028d705c 	addeq	r7, sp, #92	; 0x5c
  61b99c:	edcd7a1a 	fsts	s15, [sp, #104]
  61b9a0:	0a00000e 	beq	61b9e0 <_ZN7Vehicle28resetWeaponDestinationVectorEf+0x204>
  61b9a4:	eef59ac0 	fcmpezs	s19
  61b9a8:	eddf7a9c 	flds	s15, [pc, #624]
  61b9ac:	edcd7a29 	fsts	s15, [sp, #164]
  61b9b0:	edcd7a28 	fsts	s15, [sp, #160]
  61b9b4:	e28d705c 	add	r7, sp, #92	; 0x5c
  61b9b8:	e28d209c 	add	r2, sp, #156	; 0x9c
  61b9bc:	e1a00007 	mov	r0, r7
  61b9c0:	eef1fa10 	fmstat
  61b9c4:	4eb17a47 	fnegsmi	s14, s14
  61b9c8:	4eb18a48 	fnegsmi	s16, s16
  61b9cc:	ee387a47 	fsubs	s14, s16, s14
  61b9d0:	eef77a00 	fconsts	s15, #112
  61b9d4:	ee171a10 	fmrs	r1, s14
  61b9d8:	edcd7a27 	fsts	s15, [sp, #156]
  61b9dc:	ebfa1ea4 	bl	4a3474 <_ZN6glitch4core10quaternion13fromAngleAxisEfRKNS0_8vector3dIfEE>
  61b9e0:	e5946158 	ldr	r6, [r4, #344]
  61b9e4:	e28d404c 	add	r4, sp, #76	; 0x4c
  61b9e8:	e1a01005 	mov	r1, r5
  61b9ec:	e1a00004 	mov	r0, r4
  61b9f0:	e1a02007 	mov	r2, r7
  61b9f4:	e5963000 	ldr	r3, [r6]
  61b9f8:	e59350a0 	ldr	r5, [r3, #160]
  61b9fc:	ebfa1dc4 	bl	4a3114 <_ZNK6glitch4core10quaternionmlERKS1_>
  61ba00:	e1a00006 	mov	r0, r6
  61ba04:	e1a01004 	mov	r1, r4
  61ba08:	e12fff35 	blx	r5
  61ba0c:	eaffff8d 	b	61b848 <_ZN7Vehicle28resetWeaponDestinationVectorEf+0x6c>
  61ba10:	e1a00005 	mov	r0, r5
  61ba14:	eeb79a00 	fconsts	s18, #112
  61ba18:	eb01f0aa 	bl	697cc8 <_ZNK6glitch5scene10ISceneNode25getRelativeTransformationEv>
  61ba1c:	e28d60cc 	add	r6, sp, #204	; 0xcc
  61ba20:	e1a01000 	mov	r1, r0
  61ba24:	e28d0008 	add	r0, sp, #8	; 0x8
  61ba28:	eb004e55 	bl	62f384 <_ZN10VehicleTabD0Ev+0xfb4>
  61ba2c:	e1a00006 	mov	r0, r6
  61ba30:	e3a03000 	mov	r3, #0	; 0x0
  61ba34:	eddd7a07 	flds	s15, [sp, #28]
  61ba38:	e5cd3048 	strb	r3, [sp, #72]
  61ba3c:	edcd8a35 	fsts	s17, [sp, #212]
  61ba40:	edcd7a34 	fsts	s15, [sp, #208]
  61ba44:	eddd7a06 	flds	s15, [sp, #24]
  61ba48:	edcd7a33 	fsts	s15, [sp, #204]
  61ba4c:	ebf76361 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  61ba50:	e28d005c 	add	r0, sp, #92	; 0x5c
  61ba54:	edcd8a19 	fsts	s17, [sp, #100]
  61ba58:	edcd8a17 	fsts	s17, [sp, #92]
  61ba5c:	ed8d9a18 	fsts	s18, [sp, #96]
  61ba60:	ebf7635c 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  61ba64:	eddd7a18 	flds	s15, [sp, #96]
  61ba68:	ed9d4a34 	flds	s8, [sp, #208]
  61ba6c:	ee277aa7 	fmuls	s14, s15, s15
  61ba70:	eddd5a17 	flds	s11, [sp, #92]
  61ba74:	eddd4a33 	flds	s9, [sp, #204]
  61ba78:	ed9d6a19 	flds	s12, [sp, #100]
  61ba7c:	ed9d5a35 	flds	s10, [sp, #212]
  61ba80:	edcd7a2b 	fsts	s15, [sp, #172]
  61ba84:	edcd5a2a 	fsts	s11, [sp, #168]
  61ba88:	ed8d6a2c 	fsts	s12, [sp, #176]
  61ba8c:	e5943364 	ldr	r3, [r4, #868]
  61ba90:	edd33a66 	flds	s7, [r3, #408]
  61ba94:	ee646a04 	fmuls	s13, s8, s8
  61ba98:	ee057aa5 	fmacs	s14, s11, s11
  61ba9c:	ee446aa4 	fmacs	s13, s9, s9
  61baa0:	ee067a06 	fmacs	s14, s12, s12
  61baa4:	ee456a05 	fmacs	s13, s10, s10
  61baa8:	ee677a84 	fmuls	s15, s15, s8
  61baac:	eef16ae6 	fsqrts	s13, s13
  61bab0:	eeb17ac7 	fsqrts	s14, s14
  61bab4:	ee457aa4 	fmacs	s15, s11, s9
  61bab8:	ee467a05 	fmacs	s15, s12, s10
  61babc:	ee267a87 	fmuls	s14, s13, s14
  61bac0:	eec77a87 	fdivs	s15, s15, s14
  61bac4:	eef47ac9 	fcmpes	s15, s18
  61bac8:	ee688a23 	fmuls	s17, s16, s7
  61bacc:	eef1fa10 	fmstat
  61bad0:	cef07a49 	fcpysgt	s15, s18
  61bad4:	ca000003 	bgt	61bae8 <_ZN7Vehicle28resetWeaponDestinationVectorEf+0x30c>
  61bad8:	eebf7a00 	fconsts	s14, #240
  61badc:	eef47a47 	fcmps	s15, s14
  61bae0:	eef1fa10 	fmstat
  61bae4:	4ef07a47 	fcpysmi	s15, s14
  61bae8:	eeb76ae7 	fcvtds	d6, s15
  61baec:	ec510b16 	vmov	r0, r1, d6
  61baf0:	ebf55517 	bl	370f54 <_ZN3glf11GlobalsBaseD1Ev-0x5f4>
  61baf4:	eddf7a4b 	flds	s15, [pc, #300]
  61baf8:	ee287aa7 	fmuls	s14, s17, s15
  61bafc:	eeb77ac7 	fcvtds	d7, s14
  61bb00:	ec410b16 	vmov	d6, r0, r1
  61bb04:	eeb46bc7 	fcmped	d6, d7
  61bb08:	eef1fa10 	fmstat
  61bb0c:	d28d70a8 	addle	r7, sp, #168	; 0xa8
  61bb10:	da00001d 	ble	61bb8c <_ZN7Vehicle28resetWeaponDestinationVectorEf+0x3b0>
  61bb14:	eddd6a03 	flds	s13, [sp, #12]
  61bb18:	eddd7a18 	flds	s15, [sp, #96]
  61bb1c:	ee667aa7 	fmuls	s15, s13, s15
  61bb20:	ed9d6a02 	flds	s12, [sp, #8]
  61bb24:	eddd6a33 	flds	s13, [sp, #204]
  61bb28:	edcd6a2a 	fsts	s13, [sp, #168]
  61bb2c:	eddd6a34 	flds	s13, [sp, #208]
  61bb30:	edcd6a2b 	fsts	s13, [sp, #172]
  61bb34:	eddd6a35 	flds	s13, [sp, #212]
  61bb38:	edcd6a2c 	fsts	s13, [sp, #176]
  61bb3c:	eddd6a17 	flds	s13, [sp, #92]
  61bb40:	ed9f7a36 	flds	s14, [pc, #216]
  61bb44:	e3a03000 	mov	r3, #0	; 0x0
  61bb48:	e5cd3048 	strb	r3, [sp, #72]
  61bb4c:	ee467a26 	fmacs	s15, s12, s13
  61bb50:	eddd6a19 	flds	s13, [sp, #100]
  61bb54:	ee467a87 	fmacs	s15, s13, s14
  61bb58:	eef47ac7 	fcmpes	s15, s14
  61bb5c:	eef1fa10 	fmstat
  61bb60:	5a000022 	bpl	61bbf0 <_ZN7Vehicle28resetWeaponDestinationVectorEf+0x414>
  61bb64:	eeb76ae8 	fcvtds	d6, s17
  61bb68:	e28d70a8 	add	r7, sp, #168	; 0xa8
  61bb6c:	e1a00007 	mov	r0, r7
  61bb70:	e28d10c0 	add	r1, sp, #192	; 0xc0
  61bb74:	ed8d7a32 	fsts	s14, [sp, #200]
  61bb78:	ed8d7a30 	fsts	s14, [sp, #192]
  61bb7c:	e58d1000 	str	r1, [sp]
  61bb80:	ed8d7a31 	fsts	s14, [sp, #196]
  61bb84:	ec532b16 	vmov	r2, r3, d6
  61bb88:	ebfbe434 	bl	514c60 <_ZN6glitch4core8vector3dIfE10rotateXYByEdRKS2_>
  61bb8c:	eddf7a23 	flds	s15, [pc, #140]
  61bb90:	edcd7a1d 	fsts	s15, [sp, #116]
  61bb94:	edcd7a1b 	fsts	s15, [sp, #108]
  61bb98:	edcd7a1c 	fsts	s15, [sp, #112]
  61bb9c:	eef77a00 	fconsts	s15, #112
  61bba0:	e28da06c 	add	sl, sp, #108	; 0x6c
  61bba4:	e1a01006 	mov	r1, r6
  61bba8:	e1a02007 	mov	r2, r7
  61bbac:	e1a0000a 	mov	r0, sl
  61bbb0:	e28d607c 	add	r6, sp, #124	; 0x7c
  61bbb4:	edcd7a1e 	fsts	s15, [sp, #120]
  61bbb8:	ebf5b5e3 	bl	38934c <_ZN6glitch4core10quaternion14rotationFromToERKNS0_8vector3dIfEES5_>
  61bbbc:	e5953000 	ldr	r3, [r5]
  61bbc0:	e1a01008 	mov	r1, r8
  61bbc4:	e1a00006 	mov	r0, r6
  61bbc8:	e1a0200a 	mov	r2, sl
  61bbcc:	e59370a0 	ldr	r7, [r3, #160]
  61bbd0:	ebfa1d4f 	bl	4a3114 <_ZNK6glitch4core10quaternionmlERKS1_>
  61bbd4:	e1a00005 	mov	r0, r5
  61bbd8:	e1a01006 	mov	r1, r6
  61bbdc:	e12fff37 	blx	r7
  61bbe0:	eaffff28 	b	61b888 <_ZN7Vehicle28resetWeaponDestinationVectorEf+0xac>
  61bbe4:	d3a03000 	movle	r3, #0	; 0x0
  61bbe8:	c3a03001 	movgt	r3, #1	; 0x1
  61bbec:	eaffff63 	b	61b980 <_ZN7Vehicle28resetWeaponDestinationVectorEf+0x1a4>
  61bbf0:	eef18a68 	fnegs	s17, s17
  61bbf4:	e28d70a8 	add	r7, sp, #168	; 0xa8
  61bbf8:	e28d30b4 	add	r3, sp, #180	; 0xb4
  61bbfc:	e1a00007 	mov	r0, r7
  61bc00:	e58d3000 	str	r3, [sp]
  61bc04:	ed8d7a2f 	fsts	s14, [sp, #188]
  61bc08:	ed8d7a2d 	fsts	s14, [sp, #180]
  61bc0c:	ed8d7a2e 	fsts	s14, [sp, #184]
  61bc10:	eeb76ae8 	fcvtds	d6, s17
  61bc14:	ec532b16 	vmov	r2, r3, d6
  61bc18:	ebfbe410 	bl	514c60 <_ZN6glitch4core8vector3dIfE10rotateXYByEdRKS2_>
  61bc1c:	eaffffda 	b	61bb8c <_ZN7Vehicle28resetWeaponDestinationVectorEf+0x3b0>
  61bc20:	00000000 	.word	0x00000000
  61bc24:	bc8efa35 	.word	0xbc8efa35
  61bc28:	3c8efa35 	.word	0x3c8efa35
