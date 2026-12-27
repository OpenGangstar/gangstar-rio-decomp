/* _ZN9GS3DStuff22checkPickableProximityEv
 * GS3DStuff::checkPickableProximity()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3103
 * Address: 0x003b1914  Size: 0x29c
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff; source candidate from embedded path
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Alias symbol indices: 3103
 * Status: analysis listing
 */

003b1914 <_ZN9GS3DStuff22checkPickableProximityEv>:
  3b1914:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3b1918:	ed2d8b08 	vstmdb	sp!, {d8-d11}
  3b191c:	e59f4270 	ldr	r4, [pc, #624]	; 3b1b94 <_ZN9GS3DStuff22checkPickableProximityEv+0x280>
  3b1920:	e59f6270 	ldr	r6, [pc, #624]	; 3b1b98 <_ZN9GS3DStuff22checkPickableProximityEv+0x284>
  3b1924:	e24dd024 	sub	sp, sp, #36	; 0x24
  3b1928:	e08f4004 	add	r4, pc, r4
  3b192c:	e08f6006 	add	r6, pc, r6
  3b1930:	e5943000 	ldr	r3, [r4]
  3b1934:	e3130001 	tst	r3, #1	; 0x1
  3b1938:	0a00007a 	beq	3b1b28 <_ZN9GS3DStuff22checkPickableProximityEv+0x214>
  3b193c:	e59f3258 	ldr	r3, [pc, #600]	; 3b1b9c <_ZN9GS3DStuff22checkPickableProximityEv+0x288>
  3b1940:	e3075abc 	movw	r5, #31420	; 0x7abc
  3b1944:	e3405001 	movt	r5, #1	; 0x1
  3b1948:	e59f4250 	ldr	r4, [pc, #592]	; 3b1ba0 <_ZN9GS3DStuff22checkPickableProximityEv+0x28c>
  3b194c:	e7967003 	ldr	r7, [r6, r3]
  3b1950:	e08f4004 	add	r4, pc, r4
  3b1954:	e5973000 	ldr	r3, [r7]
  3b1958:	e7933005 	ldr	r3, [r3, r5]
  3b195c:	e593301c 	ldr	r3, [r3, #28]
  3b1960:	e1a00003 	mov	r0, r3
  3b1964:	e5933000 	ldr	r3, [r3]
  3b1968:	e1a0e00f 	mov	lr, pc
  3b196c:	e593f010 	ldr	pc, [r3, #16]
  3b1970:	e5943000 	ldr	r3, [r4]
  3b1974:	e28330fa 	add	r3, r3, #250	; 0xfa
  3b1978:	e1530000 	cmp	r3, r0
  3b197c:	9a000002 	bls	3b198c <_ZN9GS3DStuff22checkPickableProximityEv+0x78>
  3b1980:	e28dd024 	add	sp, sp, #36	; 0x24
  3b1984:	ecbd8b08 	vldmia	sp!, {d8-d11}
  3b1988:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3b198c:	e5973000 	ldr	r3, [r7]
  3b1990:	e7933005 	ldr	r3, [r3, r5]
  3b1994:	e593301c 	ldr	r3, [r3, #28]
  3b1998:	e1a00003 	mov	r0, r3
  3b199c:	e5933000 	ldr	r3, [r3]
  3b19a0:	e1a0e00f 	mov	lr, pc
  3b19a4:	e593f010 	ldr	pc, [r3, #16]
  3b19a8:	e59f31f4 	ldr	r3, [pc, #500]	; 3b1ba4 <_ZN9GS3DStuff22checkPickableProximityEv+0x290>
  3b19ac:	e3a01000 	mov	r1, #0	; 0x0
  3b19b0:	e5840000 	str	r0, [r4]
  3b19b4:	e7960003 	ldr	r0, [r6, r3]
  3b19b8:	eb08b0c8 	bl	5ddce0 <_ZNK17GameObjectManager8GetFirstEi>
  3b19bc:	e2504000 	subs	r4, r0, #0	; 0x0
  3b19c0:	0a000067 	beq	3b1b64 <_ZN9GS3DStuff22checkPickableProximityEv+0x250>
  3b19c4:	e3a00000 	mov	r0, #0	; 0x0
  3b19c8:	e28d1014 	add	r1, sp, #20	; 0x14
  3b19cc:	eeffaa00 	fconsts	s21, #240
  3b19d0:	e59fb1d0 	ldr	fp, [pc, #464]	; 3b1ba8 <_ZN9GS3DStuff22checkPickableProximityEv+0x294>
  3b19d4:	e58d0004 	str	r0, [sp, #4]
  3b19d8:	e28d7008 	add	r7, sp, #8	; 0x8
  3b19dc:	e58d1000 	str	r1, [sp]
  3b19e0:	e300a8b8 	movw	sl, #2232	; 0x8b8
  3b19e4:	ed9fba65 	flds	s22, [pc, #404]
  3b19e8:	eddfba65 	flds	s23, [pc, #404]
  3b19ec:	eddf9a65 	flds	s19, [pc, #404]
  3b19f0:	ed9faa65 	flds	s20, [pc, #404]
  3b19f4:	ea000002 	b	3b1a04 <_ZN9GS3DStuff22checkPickableProximityEv+0xf0>
  3b19f8:	e3550000 	cmp	r5, #0	; 0x0
  3b19fc:	e1a04005 	mov	r4, r5
  3b1a00:	0a000041 	beq	3b1b0c <_ZN9GS3DStuff22checkPickableProximityEv+0x1f8>
  3b1a04:	e594304c 	ldr	r3, [r4, #76]
  3b1a08:	e5945014 	ldr	r5, [r4, #20]
  3b1a0c:	e5933010 	ldr	r3, [r3, #16]
  3b1a10:	e3530018 	cmp	r3, #24	; 0x18
  3b1a14:	1afffff7 	bne	3b19f8 <_ZN9GS3DStuff22checkPickableProximityEv+0xe4>
  3b1a18:	e5942008 	ldr	r2, [r4, #8]
  3b1a1c:	e3120008 	tst	r2, #8	; 0x8
  3b1a20:	0afffff4 	beq	3b19f8 <_ZN9GS3DStuff22checkPickableProximityEv+0xe4>
  3b1a24:	e796300b 	ldr	r3, [r6, fp]
  3b1a28:	e2122c02 	ands	r2, r2, #512	; 0x200
  3b1a2c:	1eb09a6b 	fcpysne	s18, s23
  3b1a30:	0eb09a4b 	fcpyseq	s18, s22
  3b1a34:	e5933000 	ldr	r3, [r3]
  3b1a38:	e5931884 	ldr	r1, [r3, #2180]
  3b1a3c:	e3510000 	cmp	r1, #0	; 0x0
  3b1a40:	0a000006 	beq	3b1a60 <_ZN9GS3DStuff22checkPickableProximityEv+0x14c>
  3b1a44:	e18300da 	ldrd	r0, [r3, sl]
  3b1a48:	e3a08c01 	mov	r8, #256	; 0x100
  3b1a4c:	e3a09000 	mov	r9, #0	; 0x0
  3b1a50:	e0000008 	and	r0, r0, r8
  3b1a54:	e0011009 	and	r1, r1, r9
  3b1a58:	e3500c01 	cmp	r0, #256	; 0x100
  3b1a5c:	0a000026 	beq	3b1afc <_ZN9GS3DStuff22checkPickableProximityEv+0x1e8>
  3b1a60:	e3520000 	cmp	r2, #0	; 0x0
  3b1a64:	0ef08a4a 	fcpyseq	s17, s20
  3b1a68:	1ef08a69 	fcpysne	s17, s19
  3b1a6c:	e1a01003 	mov	r1, r3
  3b1a70:	e59d0000 	ldr	r0, [sp]
  3b1a74:	e5933000 	ldr	r3, [r3]
  3b1a78:	e1a0e00f 	mov	lr, pc
  3b1a7c:	e593f06c 	ldr	pc, [r3, #108]
  3b1a80:	e5943000 	ldr	r3, [r4]
  3b1a84:	e1a00007 	mov	r0, r7
  3b1a88:	e1a01004 	mov	r1, r4
  3b1a8c:	e1a0e00f 	mov	lr, pc
  3b1a90:	e593f06c 	ldr	pc, [r3, #108]
  3b1a94:	ed9d7a06 	flds	s14, [sp, #24]
  3b1a98:	eddd7a03 	flds	s15, [sp, #12]
  3b1a9c:	ee777a67 	fsubs	s15, s14, s15
  3b1aa0:	ed9d7a05 	flds	s14, [sp, #20]
  3b1aa4:	ee278aa7 	fmuls	s16, s15, s15
  3b1aa8:	eddd7a02 	flds	s15, [sp, #8]
  3b1aac:	ee777a67 	fsubs	s15, s14, s15
  3b1ab0:	ee078aa7 	fmacs	s16, s15, s15
  3b1ab4:	eddd7a04 	flds	s15, [sp, #16]
  3b1ab8:	ee379ac9 	fsubs	s18, s15, s18
  3b1abc:	eddd7a07 	flds	s15, [sp, #28]
  3b1ac0:	ee379ac9 	fsubs	s18, s15, s18
  3b1ac4:	ee098a09 	fmacs	s16, s18, s18
  3b1ac8:	eeb48ae8 	fcmpes	s16, s17
  3b1acc:	eef1fa10 	fmstat
  3b1ad0:	5affffc8 	bpl	3b19f8 <_ZN9GS3DStuff22checkPickableProximityEv+0xe4>
  3b1ad4:	e1a00004 	mov	r0, r4
  3b1ad8:	eb0368d5 	bl	48be34 <_ZNK4Item13getWeaponTypeEv>
  3b1adc:	e3500000 	cmp	r0, #0	; 0x0
  3b1ae0:	ba000022 	blt	3b1b70 <_ZN9GS3DStuff22checkPickableProximityEv+0x25c>
  3b1ae4:	eef4aac8 	fcmpes	s21, s16
  3b1ae8:	eef1fa10 	fmstat
  3b1aec:	da000018 	ble	3b1b54 <_ZN9GS3DStuff22checkPickableProximityEv+0x240>
  3b1af0:	e58d4004 	str	r4, [sp, #4]
  3b1af4:	eef0aa48 	fcpys	s21, s16
  3b1af8:	eaffffbe 	b	3b19f8 <_ZN9GS3DStuff22checkPickableProximityEv+0xe4>
  3b1afc:	e3510000 	cmp	r1, #0	; 0x0
  3b1b00:	1affffd6 	bne	3b1a60 <_ZN9GS3DStuff22checkPickableProximityEv+0x14c>
  3b1b04:	eddf8a21 	flds	s17, [pc, #132]
  3b1b08:	eaffffd7 	b	3b1a6c <_ZN9GS3DStuff22checkPickableProximityEv+0x158>
  3b1b0c:	e59d9004 	ldr	r9, [sp, #4]
  3b1b10:	e3590000 	cmp	r9, #0	; 0x0
  3b1b14:	0a000012 	beq	3b1b64 <_ZN9GS3DStuff22checkPickableProximityEv+0x250>
  3b1b18:	ebff7cc1 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  3b1b1c:	e59d1004 	ldr	r1, [sp, #4]
  3b1b20:	eb026d04 	bl	44cf38 <_ZN13WeaponManager10nearWeaponEP4Item>
  3b1b24:	eaffff95 	b	3b1980 <_ZN9GS3DStuff22checkPickableProximityEv+0x6c>
  3b1b28:	e1a00004 	mov	r0, r4
  3b1b2c:	ebfefce1 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  3b1b30:	e3500000 	cmp	r0, #0	; 0x0
  3b1b34:	0affff80 	beq	3b193c <_ZN9GS3DStuff22checkPickableProximityEv+0x28>
  3b1b38:	ebff6410 	bl	38ab80 <_ZN11Application7getTimeEv>
  3b1b3c:	e59f3068 	ldr	r3, [pc, #104]	; 3b1bac <_ZN9GS3DStuff22checkPickableProximityEv+0x298>
  3b1b40:	e08f3003 	add	r3, pc, r3
  3b1b44:	e5830000 	str	r0, [r3]
  3b1b48:	e1a00004 	mov	r0, r4
  3b1b4c:	ebfefd87 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  3b1b50:	eaffff79 	b	3b193c <_ZN9GS3DStuff22checkPickableProximityEv+0x28>
  3b1b54:	eef5aac0 	fcmpezs	s21
  3b1b58:	eef1fa10 	fmstat
  3b1b5c:	5affffa5 	bpl	3b19f8 <_ZN9GS3DStuff22checkPickableProximityEv+0xe4>
  3b1b60:	eaffffe2 	b	3b1af0 <_ZN9GS3DStuff22checkPickableProximityEv+0x1dc>
  3b1b64:	ebff7cae 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  3b1b68:	eb026d2b 	bl	44d01c <_ZN13WeaponManager13notNearWeaponEv>
  3b1b6c:	eaffff83 	b	3b1980 <_ZN9GS3DStuff22checkPickableProximityEv+0x6c>
  3b1b70:	e1a00004 	mov	r0, r4
  3b1b74:	e3a01000 	mov	r1, #0	; 0x0
  3b1b78:	eb036712 	bl	48b7c8 <_ZN4Item6pickupEb>
  3b1b7c:	eaffff9d 	b	3b19f8 <_ZN9GS3DStuff22checkPickableProximityEv+0xe4>
  3b1b80:	00000000 	.word	0x00000000
  3b1b84:	42960000 	.word	0x42960000
  3b1b88:	461c4000 	.word	0x461c4000
  3b1b8c:	471c4000 	.word	0x471c4000
  3b1b90:	47afc800 	.word	0x47afc800
  3b1b94:	00aec8cc 	.word	0x00aec8cc
  3b1b98:	00ad3b78 	.word	0x00ad3b78
  3b1b9c:	000047e0 	.word	0x000047e0
  3b1ba0:	00aecd34 	.word	0x00aecd34
  3b1ba4:	00003600 	.word	0x00003600
  3b1ba8:	00003748 	.word	0x00003748
  3b1bac:	00aecb44 	.word	0x00aecb44
