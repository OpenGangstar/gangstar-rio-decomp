/* _ZN10SpawnPoint5spawnEi
 * SpawnPoint::spawn(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5630
 * Address: 0x004c0904  Size: 0x1f8
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnPoint; source candidate from embedded path
 * Source file candidate: SpawnPoint.cpp
 * Section: .text
 * Alias symbol indices: 5630
 * Status: analysis listing
 */

004c0904 <_ZN10SpawnPoint5spawnEi>:
  4c0904:	e59f31e4 	ldr	r3, [pc, #484]	; 4c0af0 <_ZN10SpawnPoint5spawnEi+0x1ec>
  4c0908:	e92d4070 	push	{r4, r5, r6, lr}
  4c090c:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  4c0910:	e79f3003 	ldr	r3, [pc, r3]
  4c0914:	e24dd040 	sub	sp, sp, #64	; 0x40
  4c0918:	e1a06000 	mov	r6, r0
  4c091c:	e5934000 	ldr	r4, [r3]
  4c0920:	e28d0034 	add	r0, sp, #52	; 0x34
  4c0924:	e1a0500d 	mov	r5, sp
  4c0928:	e1a01004 	mov	r1, r4
  4c092c:	e5943000 	ldr	r3, [r4]
  4c0930:	e1a0e00f 	mov	lr, pc
  4c0934:	e593f06c 	ldr	pc, [r3, #108]
  4c0938:	e1a01004 	mov	r1, r4
  4c093c:	e5943000 	ldr	r3, [r4]
  4c0940:	e28d0028 	add	r0, sp, #40	; 0x28
  4c0944:	e1a0e00f 	mov	lr, pc
  4c0948:	e593f078 	ldr	pc, [r3, #120]
  4c094c:	e5943000 	ldr	r3, [r4]
  4c0950:	e1a00004 	mov	r0, r4
  4c0954:	eddf7a64 	flds	s15, [pc, #400]
  4c0958:	ed9d7a0a 	flds	s14, [sp, #40]
  4c095c:	ed9d8a0d 	flds	s16, [sp, #52]
  4c0960:	eddd8a0e 	flds	s17, [sp, #56]
  4c0964:	ee078a27 	fmacs	s16, s14, s15
  4c0968:	ed9d9a0f 	flds	s18, [sp, #60]
  4c096c:	ed9d7a0c 	flds	s14, [sp, #48]
  4c0970:	ee079a27 	fmacs	s18, s14, s15
  4c0974:	ed9d7a0b 	flds	s14, [sp, #44]
  4c0978:	ee478a27 	fmacs	s17, s14, s15
  4c097c:	e1a0e00f 	mov	lr, pc
  4c0980:	e593f070 	ldr	pc, [r3, #112]
  4c0984:	e890000f 	ldm	r0, {r0, r1, r2, r3}
  4c0988:	e885000f 	stm	r5, {r0, r1, r2, r3}
  4c098c:	e1a00004 	mov	r0, r4
  4c0990:	e5943000 	ldr	r3, [r4]
  4c0994:	e1a0e00f 	mov	lr, pc
  4c0998:	e593f064 	ldr	pc, [r3, #100]
  4c099c:	e59f3150 	ldr	r3, [pc, #336]	; 4c0af4 <_ZN10SpawnPoint5spawnEi+0x1f0>
  4c09a0:	e1a01006 	mov	r1, r6
  4c09a4:	ed8d8a07 	fsts	s16, [sp, #28]
  4c09a8:	e79f0003 	ldr	r0, [pc, r3]
  4c09ac:	edcd8a08 	fsts	s17, [sp, #32]
  4c09b0:	ed8d9a09 	fsts	s18, [sp, #36]
  4c09b4:	eb0472f1 	bl	5dd580 <_ZN17GameObjectManager15SpawnGameObjectEi>
  4c09b8:	e2504000 	subs	r4, r0, #0	; 0x0
  4c09bc:	0a00003d 	beq	4c0ab8 <_ZN10SpawnPoint5spawnEi+0x1b4>
  4c09c0:	e594204c 	ldr	r2, [r4, #76]
  4c09c4:	e5941008 	ldr	r1, [r4, #8]
  4c09c8:	e5943000 	ldr	r3, [r4]
  4c09cc:	e3811c01 	orr	r1, r1, #256	; 0x100
  4c09d0:	e5841008 	str	r1, [r4, #8]
  4c09d4:	e5921010 	ldr	r1, [r2, #16]
  4c09d8:	e1a0e00f 	mov	lr, pc
  4c09dc:	e593f048 	ldr	pc, [r3, #72]
  4c09e0:	e1a00004 	mov	r0, r4
  4c09e4:	e5943000 	ldr	r3, [r4]
  4c09e8:	e1a0e00f 	mov	lr, pc
  4c09ec:	e593f040 	ldr	pc, [r3, #64]
  4c09f0:	e1a0100d 	mov	r1, sp
  4c09f4:	e1a00004 	mov	r0, r4
  4c09f8:	e5943000 	ldr	r3, [r4]
  4c09fc:	e1a0e00f 	mov	lr, pc
  4c0a00:	e593f084 	ldr	pc, [r3, #132]
  4c0a04:	e5943000 	ldr	r3, [r4]
  4c0a08:	e1a00004 	mov	r0, r4
  4c0a0c:	e28d101c 	add	r1, sp, #28	; 0x1c
  4c0a10:	e1a0e00f 	mov	lr, pc
  4c0a14:	e593f07c 	ldr	pc, [r3, #124]
  4c0a18:	e594502c 	ldr	r5, [r4, #44]
  4c0a1c:	e3550000 	cmp	r5, #0	; 0x0
  4c0a20:	0a000011 	beq	4c0a6c <_ZN10SpawnPoint5spawnEi+0x168>
  4c0a24:	e28d6010 	add	r6, sp, #16	; 0x10
  4c0a28:	e1a01004 	mov	r1, r4
  4c0a2c:	e1a00006 	mov	r0, r6
  4c0a30:	e5943000 	ldr	r3, [r4]
  4c0a34:	e1a0e00f 	mov	lr, pc
  4c0a38:	e593f06c 	ldr	pc, [r3, #108]
  4c0a3c:	e5943000 	ldr	r3, [r4]
  4c0a40:	e1a00004 	mov	r0, r4
  4c0a44:	e1a0e00f 	mov	lr, pc
  4c0a48:	e593f0bc 	ldr	pc, [r3, #188]
  4c0a4c:	e1a01006 	mov	r1, r6
  4c0a50:	e1a03000 	mov	r3, r0
  4c0a54:	edd07a02 	flds	s15, [r0, #8]
  4c0a58:	ed937a05 	flds	s14, [r3, #20]
  4c0a5c:	ee777a67 	fsubs	s15, s14, s15
  4c0a60:	e1a00005 	mov	r0, r5
  4c0a64:	ee172a90 	fmrs	r2, s15
  4c0a68:	ebfc5948 	bl	3d6f90 <_ZN16PhysicAttributes4InitERKN6glitch4core8vector3dIfEEf>
  4c0a6c:	e59f3084 	ldr	r3, [pc, #132]	; 4c0af8 <_ZN10SpawnPoint5spawnEi+0x1f4>
  4c0a70:	e79f3003 	ldr	r3, [pc, r3]
  4c0a74:	e283200c 	add	r2, r3, #12	; 0xc
  4c0a78:	e5931008 	ldr	r1, [r3, #8]
  4c0a7c:	e3510000 	cmp	r1, #0	; 0x0
  4c0a80:	b3a01000 	movlt	r1, #0	; 0x0
  4c0a84:	b5831008 	strlt	r1, [r3, #8]
  4c0a88:	e5945030 	ldr	r5, [r4, #48]
  4c0a8c:	e245500c 	sub	r5, r5, #12	; 0xc
  4c0a90:	e5953008 	ldr	r3, [r5, #8]
  4c0a94:	e3530000 	cmp	r3, #0	; 0x0
  4c0a98:	b3a03000 	movlt	r3, #0	; 0x0
  4c0a9c:	b5853008 	strlt	r3, [r5, #8]
  4c0aa0:	b5945030 	ldrlt	r5, [r4, #48]
  4c0aa4:	e242300c 	sub	r3, r2, #12	; 0xc
  4c0aa8:	e5842030 	str	r2, [r4, #48]
  4c0aac:	b245500c 	sublt	r5, r5, #12	; 0xc
  4c0ab0:	e1550003 	cmp	r5, r3
  4c0ab4:	1a000003 	bne	4c0ac8 <_ZN10SpawnPoint5spawnEi+0x1c4>
  4c0ab8:	e1a00004 	mov	r0, r4
  4c0abc:	e28dd040 	add	sp, sp, #64	; 0x40
  4c0ac0:	ecbd8b04 	vldmia	sp!, {d8-d9}
  4c0ac4:	e8bd8070 	pop	{r4, r5, r6, pc}
  4c0ac8:	e2850008 	add	r0, r5, #8	; 0x8
  4c0acc:	e3e01000 	mvn	r1, #0	; 0x0
  4c0ad0:	eb1f0d02 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4c0ad4:	e3500000 	cmp	r0, #0	; 0x0
  4c0ad8:	cafffff6 	bgt	4c0ab8 <_ZN10SpawnPoint5spawnEi+0x1b4>
  4c0adc:	e1a00005 	mov	r0, r5
  4c0ae0:	e3a01000 	mov	r1, #0	; 0x0
  4c0ae4:	ebfb2e25 	bl	38c380 <_Z10CustomFreePvi>
  4c0ae8:	eafffff2 	b	4c0ab8 <_ZN10SpawnPoint5spawnEi+0x1b4>
  4c0aec:	43fa0000 	.word	0x43fa0000
  4c0af0:	009c82dc 	.word	0x009c82dc
  4c0af4:	009c80fc 	.word	0x009c80fc
  4c0af8:	009c8bec 	.word	0x009c8bec
