/* _ZN9SpawnZone19UpdateVisiblePointsEv
 * SpawnZone::UpdateVisiblePoints()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32004
 * Address: 0x004c3a04  Size: 0x584
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnZone
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32004
 * Status: analysis listing
 */

004c3a04 <_ZN9SpawnZone19UpdateVisiblePointsEv>:
  4c3a04:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4c3a08:	ed2d8b02 	vstmdb	sp!, {d8}
  4c3a0c:	e5903088 	ldr	r3, [r0, #136]
  4c3a10:	e24dd054 	sub	sp, sp, #84	; 0x54
  4c3a14:	e59f245c 	ldr	r2, [pc, #1116]	; 4c3e78 <_ZN9SpawnZone19UpdateVisiblePointsEv+0x474>
  4c3a18:	e2433001 	sub	r3, r3, #1	; 0x1
  4c3a1c:	e1a04000 	mov	r4, r0
  4c3a20:	e08f2002 	add	r2, pc, r2
  4c3a24:	e58d2008 	str	r2, [sp, #8]
  4c3a28:	e3530004 	cmp	r3, #4	; 0x4
  4c3a2c:	908ff103 	addls	pc, pc, r3, lsl #2
  4c3a30:	ea000004 	b	4c3a48 <_ZN9SpawnZone19UpdateVisiblePointsEv+0x44>
  4c3a34:	ea000138 	b	4c3f1c <_ZN9SpawnZone19UpdateVisiblePointsEv+0x518>
  4c3a38:	ea00013b 	b	4c3f2c <_ZN9SpawnZone19UpdateVisiblePointsEv+0x528>
  4c3a3c:	ea00013e 	b	4c3f3c <_ZN9SpawnZone19UpdateVisiblePointsEv+0x538>
  4c3a40:	ea000141 	b	4c3f4c <_ZN9SpawnZone19UpdateVisiblePointsEv+0x548>
  4c3a44:	ea000130 	b	4c3f0c <_ZN9SpawnZone19UpdateVisiblePointsEv+0x508>
  4c3a48:	e59f3430 	ldr	r3, [pc, #1072]	; 4c3e80 <_ZN9SpawnZone19UpdateVisiblePointsEv+0x47c>
  4c3a4c:	e7923003 	ldr	r3, [r2, r3]
  4c3a50:	ed937a08 	flds	s14, [r3, #32]
  4c3a54:	edd47a37 	flds	s15, [r4, #220]
  4c3a58:	ee777a67 	fsubs	s15, s14, s15
  4c3a5c:	ed936a07 	flds	s12, [r3, #28]
  4c3a60:	edd46a36 	flds	s13, [r4, #216]
  4c3a64:	edd35a09 	flds	s11, [r3, #36]
  4c3a68:	ed947a38 	flds	s14, [r4, #224]
  4c3a6c:	ee677aa7 	fmuls	s15, s15, s15
  4c3a70:	ee766a66 	fsubs	s13, s12, s13
  4c3a74:	ee467aa6 	fmacs	s15, s13, s13
  4c3a78:	ee357ac7 	fsubs	s14, s11, s14
  4c3a7c:	ee477a07 	fmacs	s15, s14, s14
  4c3a80:	ed9f7afa 	flds	s14, [pc, #1000]
  4c3a84:	eef17ae7 	fsqrts	s15, s15
  4c3a88:	eef47ac7 	fcmpes	s15, s14
  4c3a8c:	eef1fa10 	fmstat
  4c3a90:	4a00010f 	bmi	4c3ed4 <_ZN9SpawnZone19UpdateVisiblePointsEv+0x4d0>
  4c3a94:	e59410c4 	ldr	r1, [r4, #196]
  4c3a98:	e308aba3 	movw	sl, #35747	; 0x8ba3
  4c3a9c:	e59450c0 	ldr	r5, [r4, #192]
  4c3aa0:	ed846a36 	fsts	s12, [r4, #216]
  4c3aa4:	e34baa2e 	movt	sl, #47662	; 0xba2e
  4c3aa8:	edd37a08 	flds	s15, [r3, #32]
  4c3aac:	e0652001 	rsb	r2, r5, r1
  4c3ab0:	edc47a37 	fsts	s15, [r4, #220]
  4c3ab4:	edd37a09 	flds	s15, [r3, #36]
  4c3ab8:	e59460b0 	ldr	r6, [r4, #176]
  4c3abc:	e1a03142 	asr	r3, r2, #2
  4c3ac0:	ed9f8aeb 	flds	s16, [pc, #940]
  4c3ac4:	edc47a38 	fsts	s15, [r4, #224]
  4c3ac8:	ed848a35 	fsts	s16, [r4, #212]
  4c3acc:	e003039a 	mul	r3, sl, r3
  4c3ad0:	e58460b4 	str	r6, [r4, #180]
  4c3ad4:	e1a07006 	mov	r7, r6
  4c3ad8:	e3530000 	cmp	r3, #0	; 0x0
  4c3adc:	0a0000eb 	beq	4c3e90 <_ZN9SpawnZone19UpdateVisiblePointsEv+0x48c>
  4c3ae0:	e59f3394 	ldr	r3, [pc, #916]	; 4c3e7c <_ZN9SpawnZone19UpdateVisiblePointsEv+0x478>
  4c3ae4:	e3a06000 	mov	r6, #0	; 0x0
  4c3ae8:	e28420b0 	add	r2, r4, #176	; 0xb0
  4c3aec:	e1a07006 	mov	r7, r6
  4c3af0:	e58d201c 	str	r2, [sp, #28]
  4c3af4:	e28d8044 	add	r8, sp, #68	; 0x44
  4c3af8:	e58d300c 	str	r3, [sp, #12]
  4c3afc:	e1a02005 	mov	r2, r5
  4c3b00:	e28d3038 	add	r3, sp, #56	; 0x38
  4c3b04:	e58d3010 	str	r3, [sp, #16]
  4c3b08:	e28d302c 	add	r3, sp, #44	; 0x2c
  4c3b0c:	e58d3014 	str	r3, [sp, #20]
  4c3b10:	e28d3020 	add	r3, sp, #32	; 0x20
  4c3b14:	e58d3018 	str	r3, [sp, #24]
  4c3b18:	ea00001c 	b	4c3b90 <_ZN9SpawnZone19UpdateVisiblePointsEv+0x18c>
  4c3b1c:	e1a01003 	mov	r1, r3
  4c3b20:	e1a00008 	mov	r0, r8
  4c3b24:	e5933000 	ldr	r3, [r3]
  4c3b28:	e1a0e00f 	mov	lr, pc
  4c3b2c:	e593f06c 	ldr	pc, [r3, #108]
  4c3b30:	e1a00004 	mov	r0, r4
  4c3b34:	e1a01008 	mov	r1, r8
  4c3b38:	ebfffe92 	bl	4c3588 <_ZNK9SpawnZone14IsPointVisibleERKN6glitch4core8vector3dIfEE>
  4c3b3c:	e3500000 	cmp	r0, #0	; 0x0
  4c3b40:	0a000008 	beq	4c3b68 <_ZN9SpawnZone19UpdateVisiblePointsEv+0x164>
  4c3b44:	e594b0b4 	ldr	fp, [r4, #180]
  4c3b48:	e59430b8 	ldr	r3, [r4, #184]
  4c3b4c:	e15b0003 	cmp	fp, r3
  4c3b50:	0a000076 	beq	4c3d30 <_ZN9SpawnZone19UpdateVisiblePointsEv+0x32c>
  4c3b54:	e35b0000 	cmp	fp, #0	; 0x0
  4c3b58:	158b5000 	strne	r5, [fp]
  4c3b5c:	1594b0b4 	ldrne	fp, [r4, #180]
  4c3b60:	e28bb004 	add	fp, fp, #4	; 0x4
  4c3b64:	e584b0b4 	str	fp, [r4, #180]
  4c3b68:	e59410c4 	ldr	r1, [r4, #196]
  4c3b6c:	e59420c0 	ldr	r2, [r4, #192]
  4c3b70:	e0623001 	rsb	r3, r2, r1
  4c3b74:	e2877001 	add	r7, r7, #1	; 0x1
  4c3b78:	e286602c 	add	r6, r6, #44	; 0x2c
  4c3b7c:	e1a03143 	asr	r3, r3, #2
  4c3b80:	e003039a 	mul	r3, sl, r3
  4c3b84:	e1570003 	cmp	r7, r3
  4c3b88:	2a0000be 	bcs	4c3e88 <_ZN9SpawnZone19UpdateVisiblePointsEv+0x484>
  4c3b8c:	e1a05002 	mov	r5, r2
  4c3b90:	e0855006 	add	r5, r5, r6
  4c3b94:	e5953020 	ldr	r3, [r5, #32]
  4c3b98:	e3530000 	cmp	r3, #0	; 0x0
  4c3b9c:	1affffde 	bne	4c3b1c <_ZN9SpawnZone19UpdateVisiblePointsEv+0x118>
  4c3ba0:	e5953024 	ldr	r3, [r5, #36]
  4c3ba4:	e3730001 	cmn	r3, #1	; 0x1
  4c3ba8:	0afffff0 	beq	4c3b70 <_ZN9SpawnZone19UpdateVisiblePointsEv+0x16c>
  4c3bac:	e59d2008 	ldr	r2, [sp, #8]
  4c3bb0:	ed8d8a0e 	fsts	s16, [sp, #56]
  4c3bb4:	e59de00c 	ldr	lr, [sp, #12]
  4c3bb8:	ed8d8a0f 	fsts	s16, [sp, #60]
  4c3bbc:	ed8d8a10 	fsts	s16, [sp, #64]
  4c3bc0:	ed8d8a0d 	fsts	s16, [sp, #52]
  4c3bc4:	ed8d8a0b 	fsts	s16, [sp, #44]
  4c3bc8:	ed8d8a0c 	fsts	s16, [sp, #48]
  4c3bcc:	ed8d8a08 	fsts	s16, [sp, #32]
  4c3bd0:	ed8d8a09 	fsts	s16, [sp, #36]
  4c3bd4:	ed8d8a0a 	fsts	s16, [sp, #40]
  4c3bd8:	e1d532b6 	ldrh	r3, [r5, #38]
  4c3bdc:	e792c00e 	ldr	ip, [r2, lr]
  4c3be0:	e1a00004 	mov	r0, r4
  4c3be4:	e5d52026 	ldrb	r2, [r5, #38]
  4c3be8:	e1a031a3 	lsr	r3, r3, #3
  4c3bec:	e1d5e2b4 	ldrh	lr, [r5, #36]
  4c3bf0:	e59cc00c 	ldr	ip, [ip, #12]
  4c3bf4:	e2022007 	and	r2, r2, #7	; 0x7
  4c3bf8:	e0833183 	add	r3, r3, r3, lsl #3
  4c3bfc:	e59d1010 	ldr	r1, [sp, #16]
  4c3c00:	e1a09282 	lsl	r9, r2, #5
  4c3c04:	e1a0b0ae 	lsr	fp, lr, #1
  4c3c08:	e08c3103 	add	r3, ip, r3, lsl #2
  4c3c0c:	e0492102 	sub	r2, r9, r2, lsl #2
  4c3c10:	e593c008 	ldr	ip, [r3, #8]
  4c3c14:	e593e014 	ldr	lr, [r3, #20]
  4c3c18:	e79c2002 	ldr	r2, [ip, r2]
  4c3c1c:	e082b28b 	add	fp, r2, fp, lsl #5
  4c3c20:	e28b900c 	add	r9, fp, #12	; 0xc
  4c3c24:	e1dbc0bc 	ldrh	ip, [fp, #12]
  4c3c28:	e08cc08c 	add	ip, ip, ip, lsl #1
  4c3c2c:	e1a0c08c 	lsl	ip, ip, #1
  4c3c30:	e08e200c 	add	r2, lr, ip
  4c3c34:	e19ee0fc 	ldrsh	lr, [lr, ip]
  4c3c38:	e1d2c0f2 	ldrsh	ip, [r2, #2]
  4c3c3c:	e1d220f4 	ldrsh	r2, [r2, #4]
  4c3c40:	ee062a90 	fmsr	s13, r2
  4c3c44:	e1a0e10e 	lsl	lr, lr, #2
  4c3c48:	eef86ae6 	fsitos	s13, s13
  4c3c4c:	ee07ea90 	fmsr	s15, lr
  4c3c50:	e1a0c10c 	lsl	ip, ip, #2
  4c3c54:	ee07ca10 	fmsr	s14, ip
  4c3c58:	eef87ae7 	fsitos	s15, s15
  4c3c5c:	edcd6a10 	fsts	s13, [sp, #64]
  4c3c60:	eeb87ac7 	fsitos	s14, s14
  4c3c64:	edcd7a0e 	fsts	s15, [sp, #56]
  4c3c68:	ed8d7a0f 	fsts	s14, [sp, #60]
  4c3c6c:	e1d9c0b2 	ldrh	ip, [r9, #2]
  4c3c70:	e593e014 	ldr	lr, [r3, #20]
  4c3c74:	e08cc08c 	add	ip, ip, ip, lsl #1
  4c3c78:	e1a0c08c 	lsl	ip, ip, #1
  4c3c7c:	e08e200c 	add	r2, lr, ip
  4c3c80:	e19ee0fc 	ldrsh	lr, [lr, ip]
  4c3c84:	e1d2c0f2 	ldrsh	ip, [r2, #2]
  4c3c88:	e1d220f4 	ldrsh	r2, [r2, #4]
  4c3c8c:	ee062a90 	fmsr	s13, r2
  4c3c90:	e1a0e10e 	lsl	lr, lr, #2
  4c3c94:	eef86ae6 	fsitos	s13, s13
  4c3c98:	ee07ea90 	fmsr	s15, lr
  4c3c9c:	e1a0c10c 	lsl	ip, ip, #2
  4c3ca0:	ee07ca10 	fmsr	s14, ip
  4c3ca4:	eef87ae7 	fsitos	s15, s15
  4c3ca8:	edcd6a0d 	fsts	s13, [sp, #52]
  4c3cac:	eeb87ac7 	fsitos	s14, s14
  4c3cb0:	ed8d7a0c 	fsts	s14, [sp, #48]
  4c3cb4:	edcd7a0b 	fsts	s15, [sp, #44]
  4c3cb8:	e1d920b4 	ldrh	r2, [r9, #4]
  4c3cbc:	e593c014 	ldr	ip, [r3, #20]
  4c3cc0:	e0822082 	add	r2, r2, r2, lsl #1
  4c3cc4:	e1a02082 	lsl	r2, r2, #1
  4c3cc8:	e08c3002 	add	r3, ip, r2
  4c3ccc:	e19cc0f2 	ldrsh	ip, [ip, r2]
  4c3cd0:	e1d320f2 	ldrsh	r2, [r3, #2]
  4c3cd4:	e1d330f4 	ldrsh	r3, [r3, #4]
  4c3cd8:	ee073a90 	fmsr	s15, r3
  4c3cdc:	e1a0c10c 	lsl	ip, ip, #2
  4c3ce0:	eef87ae7 	fsitos	s15, s15
  4c3ce4:	ee06ca90 	fmsr	s13, ip
  4c3ce8:	e1a02102 	lsl	r2, r2, #2
  4c3cec:	ee072a10 	fmsr	s14, r2
  4c3cf0:	eef86ae6 	fsitos	s13, s13
  4c3cf4:	edcd7a0a 	fsts	s15, [sp, #40]
  4c3cf8:	eeb87ac7 	fsitos	s14, s14
  4c3cfc:	edcd6a08 	fsts	s13, [sp, #32]
  4c3d00:	ed8d7a09 	fsts	s14, [sp, #36]
  4c3d04:	ebfffe1f 	bl	4c3588 <_ZNK9SpawnZone14IsPointVisibleERKN6glitch4core8vector3dIfEE>
  4c3d08:	e3500000 	cmp	r0, #0	; 0x0
  4c3d0c:	0a000073 	beq	4c3ee0 <_ZN9SpawnZone19UpdateVisiblePointsEv+0x4dc>
  4c3d10:	ed947a35 	flds	s14, [r4, #212]
  4c3d14:	edd57a0a 	flds	s15, [r5, #40]
  4c3d18:	ee777a27 	fadds	s15, s14, s15
  4c3d1c:	e594b0b4 	ldr	fp, [r4, #180]
  4c3d20:	e59430b8 	ldr	r3, [r4, #184]
  4c3d24:	e15b0003 	cmp	fp, r3
  4c3d28:	edc47a35 	fsts	s15, [r4, #212]
  4c3d2c:	1affff88 	bne	4c3b54 <_ZN9SpawnZone19UpdateVisiblePointsEv+0x150>
  4c3d30:	e59d001c 	ldr	r0, [sp, #28]
  4c3d34:	eb014251 	bl	514680 <_ZNKSt6vectorIPK14SpawnPointInfo13GameAllocatorIS2_EE4sizeEv>
  4c3d38:	e3700107 	cmn	r0, #-1073741823	; 0xc0000001
  4c3d3c:	0a00008e 	beq	4c3f7c <_ZN9SpawnZone19UpdateVisiblePointsEv+0x578>
  4c3d40:	e59d001c 	ldr	r0, [sp, #28]
  4c3d44:	eb01424d 	bl	514680 <_ZNKSt6vectorIPK14SpawnPointInfo13GameAllocatorIS2_EE4sizeEv>
  4c3d48:	e1a09000 	mov	r9, r0
  4c3d4c:	e59d001c 	ldr	r0, [sp, #28]
  4c3d50:	eb01424a 	bl	514680 <_ZNKSt6vectorIPK14SpawnPointInfo13GameAllocatorIS2_EE4sizeEv>
  4c3d54:	e3500001 	cmp	r0, #1	; 0x1
  4c3d58:	20899000 	addcs	r9, r9, r0
  4c3d5c:	32899001 	addcc	r9, r9, #1	; 0x1
  4c3d60:	e59d001c 	ldr	r0, [sp, #28]
  4c3d64:	eb014245 	bl	514680 <_ZNKSt6vectorIPK14SpawnPointInfo13GameAllocatorIS2_EE4sizeEv>
  4c3d68:	e1590000 	cmp	r9, r0
  4c3d6c:	33e0c003 	mvncc	ip, #3	; 0x3
  4c3d70:	33e09103 	mvncc	r9, #-1073741824	; 0xc0000000
  4c3d74:	3a000003 	bcc	4c3d88 <_ZN9SpawnZone19UpdateVisiblePointsEv+0x384>
  4c3d78:	e3e03103 	mvn	r3, #-1073741824	; 0xc0000000
  4c3d7c:	e1590003 	cmp	r9, r3
  4c3d80:	21a09003 	movcs	r9, r3
  4c3d84:	e1a0c109 	lsl	ip, r9, #2
  4c3d88:	e59420b0 	ldr	r2, [r4, #176]
  4c3d8c:	e3590000 	cmp	r9, #0	; 0x0
  4c3d90:	e062200b 	rsb	r2, r2, fp
  4c3d94:	e1a02142 	asr	r2, r2, #2
  4c3d98:	1a00006f 	bne	4c3f5c <_ZN9SpawnZone19UpdateVisiblePointsEv+0x558>
  4c3d9c:	e0893102 	add	r3, r9, r2, lsl #2
  4c3da0:	e3530000 	cmp	r3, #0	; 0x0
  4c3da4:	17895102 	strne	r5, [r9, r2, lsl #2]
  4c3da8:	e59410b0 	ldr	r1, [r4, #176]
  4c3dac:	e15b0001 	cmp	fp, r1
  4c3db0:	01a03009 	moveq	r3, r9
  4c3db4:	0a00000d 	beq	4c3df0 <_ZN9SpawnZone19UpdateVisiblePointsEv+0x3ec>
  4c3db8:	e2812004 	add	r2, r1, #4	; 0x4
  4c3dbc:	e3a03000 	mov	r3, #0	; 0x0
  4c3dc0:	e062200b 	rsb	r2, r2, fp
  4c3dc4:	e3c20003 	bic	r0, r2, #3	; 0x3
  4c3dc8:	e2800004 	add	r0, r0, #4	; 0x4
  4c3dcc:	e0892003 	add	r2, r9, r3
  4c3dd0:	e3520000 	cmp	r2, #0	; 0x0
  4c3dd4:	17912003 	ldrne	r2, [r1, r3]
  4c3dd8:	17892003 	strne	r2, [r9, r3]
  4c3ddc:	e2833004 	add	r3, r3, #4	; 0x4
  4c3de0:	e1530000 	cmp	r3, r0
  4c3de4:	1afffff8 	bne	4c3dcc <_ZN9SpawnZone19UpdateVisiblePointsEv+0x3c8>
  4c3de8:	e081b003 	add	fp, r1, r3
  4c3dec:	e0893003 	add	r3, r9, r3
  4c3df0:	e59400b4 	ldr	r0, [r4, #180]
  4c3df4:	e2835004 	add	r5, r3, #4	; 0x4
  4c3df8:	e150000b 	cmp	r0, fp
  4c3dfc:	0a00000d 	beq	4c3e38 <_ZN9SpawnZone19UpdateVisiblePointsEv+0x434>
  4c3e00:	e1a0200b 	mov	r2, fp
  4c3e04:	e1a03005 	mov	r3, r5
  4c3e08:	e3530000 	cmp	r3, #0	; 0x0
  4c3e0c:	15921000 	ldrne	r1, [r2]
  4c3e10:	e2822004 	add	r2, r2, #4	; 0x4
  4c3e14:	15831000 	strne	r1, [r3]
  4c3e18:	e1500002 	cmp	r0, r2
  4c3e1c:	e2833004 	add	r3, r3, #4	; 0x4
  4c3e20:	1afffff8 	bne	4c3e08 <_ZN9SpawnZone19UpdateVisiblePointsEv+0x404>
  4c3e24:	e28bb004 	add	fp, fp, #4	; 0x4
  4c3e28:	e06b3000 	rsb	r3, fp, r0
  4c3e2c:	e3c33003 	bic	r3, r3, #3	; 0x3
  4c3e30:	e2833004 	add	r3, r3, #4	; 0x4
  4c3e34:	e0855003 	add	r5, r5, r3
  4c3e38:	e59400b0 	ldr	r0, [r4, #176]
  4c3e3c:	e3500000 	cmp	r0, #0	; 0x0
  4c3e40:	0a000003 	beq	4c3e54 <_ZN9SpawnZone19UpdateVisiblePointsEv+0x450>
  4c3e44:	e3a01000 	mov	r1, #0	; 0x0
  4c3e48:	e58dc000 	str	ip, [sp]
  4c3e4c:	ebfb214b 	bl	38c380 <_Z10CustomFreePvi>
  4c3e50:	e59dc000 	ldr	ip, [sp]
  4c3e54:	e089300c 	add	r3, r9, ip
  4c3e58:	e59410c4 	ldr	r1, [r4, #196]
  4c3e5c:	e59420c0 	ldr	r2, [r4, #192]
  4c3e60:	e58450b4 	str	r5, [r4, #180]
  4c3e64:	e58430b8 	str	r3, [r4, #184]
  4c3e68:	e58490b0 	str	r9, [r4, #176]
  4c3e6c:	eaffff3f 	b	4c3b70 <_ZN9SpawnZone19UpdateVisiblePointsEv+0x16c>
  4c3e70:	447a0000 	.word	0x447a0000
  4c3e74:	00000000 	.word	0x00000000
  4c3e78:	009c1a84 	.word	0x009c1a84
  4c3e7c:	00004680 	.word	0x00004680
  4c3e80:	000049e8 	.word	0x000049e8
  4c3e84:	00865f1c 	.word	0x00865f1c
  4c3e88:	e59460b0 	ldr	r6, [r4, #176]
  4c3e8c:	e59470b4 	ldr	r7, [r4, #180]
  4c3e90:	e1560007 	cmp	r6, r7
  4c3e94:	0a00000e 	beq	4c3ed4 <_ZN9SpawnZone19UpdateVisiblePointsEv+0x4d0>
  4c3e98:	e2864004 	add	r4, r6, #4	; 0x4
  4c3e9c:	e1540007 	cmp	r4, r7
  4c3ea0:	0a00000b 	beq	4c3ed4 <_ZN9SpawnZone19UpdateVisiblePointsEv+0x4d0>
  4c3ea4:	e3a05004 	mov	r5, #4	; 0x4
  4c3ea8:	ebfab58e 	bl	3714e8 <_ZN3glf11GlobalsBaseD1Ev-0x60>
  4c3eac:	e1a01145 	asr	r1, r5, #2
  4c3eb0:	e2811001 	add	r1, r1, #1	; 0x1
  4c3eb4:	e2855004 	add	r5, r5, #4	; 0x4
  4c3eb8:	ebfaf5d3 	bl	38160c <__aeabi_idivmod>
  4c3ebc:	e5943000 	ldr	r3, [r4]
  4c3ec0:	e7962101 	ldr	r2, [r6, r1, lsl #2]
  4c3ec4:	e4842004 	str	r2, [r4], #4
  4c3ec8:	e1570004 	cmp	r7, r4
  4c3ecc:	e7863101 	str	r3, [r6, r1, lsl #2]
  4c3ed0:	1afffff4 	bne	4c3ea8 <_ZN9SpawnZone19UpdateVisiblePointsEv+0x4a4>
  4c3ed4:	e28dd054 	add	sp, sp, #84	; 0x54
  4c3ed8:	ecbd8b02 	vldmia	sp!, {d8}
  4c3edc:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4c3ee0:	e1a00004 	mov	r0, r4
  4c3ee4:	e59d1014 	ldr	r1, [sp, #20]
  4c3ee8:	ebfffda6 	bl	4c3588 <_ZNK9SpawnZone14IsPointVisibleERKN6glitch4core8vector3dIfEE>
  4c3eec:	e3500000 	cmp	r0, #0	; 0x0
  4c3ef0:	1affff86 	bne	4c3d10 <_ZN9SpawnZone19UpdateVisiblePointsEv+0x30c>
  4c3ef4:	e1a00004 	mov	r0, r4
  4c3ef8:	e59d1018 	ldr	r1, [sp, #24]
  4c3efc:	ebfffda1 	bl	4c3588 <_ZNK9SpawnZone14IsPointVisibleERKN6glitch4core8vector3dIfEE>
  4c3f00:	e3500000 	cmp	r0, #0	; 0x0
  4c3f04:	1affff81 	bne	4c3d10 <_ZN9SpawnZone19UpdateVisiblePointsEv+0x30c>
  4c3f08:	eaffff16 	b	4c3b68 <_ZN9SpawnZone19UpdateVisiblePointsEv+0x164>
  4c3f0c:	e51f3094 	ldr	r3, [pc, #-148]	; 4c3e80 <_ZN9SpawnZone19UpdateVisiblePointsEv+0x47c>
  4c3f10:	e7923003 	ldr	r3, [r2, r3]
  4c3f14:	e2833f41 	add	r3, r3, #260	; 0x104
  4c3f18:	eafffecc 	b	4c3a50 <_ZN9SpawnZone19UpdateVisiblePointsEv+0x4c>
  4c3f1c:	e51f30a4 	ldr	r3, [pc, #-164]	; 4c3e80 <_ZN9SpawnZone19UpdateVisiblePointsEv+0x47c>
  4c3f20:	e7923003 	ldr	r3, [r2, r3]
  4c3f24:	e2833034 	add	r3, r3, #52	; 0x34
  4c3f28:	eafffec8 	b	4c3a50 <_ZN9SpawnZone19UpdateVisiblePointsEv+0x4c>
  4c3f2c:	e51f30b4 	ldr	r3, [pc, #-180]	; 4c3e80 <_ZN9SpawnZone19UpdateVisiblePointsEv+0x47c>
  4c3f30:	e7923003 	ldr	r3, [r2, r3]
  4c3f34:	e2833068 	add	r3, r3, #104	; 0x68
  4c3f38:	eafffec4 	b	4c3a50 <_ZN9SpawnZone19UpdateVisiblePointsEv+0x4c>
  4c3f3c:	e51f30c4 	ldr	r3, [pc, #-196]	; 4c3e80 <_ZN9SpawnZone19UpdateVisiblePointsEv+0x47c>
  4c3f40:	e7923003 	ldr	r3, [r2, r3]
  4c3f44:	e283309c 	add	r3, r3, #156	; 0x9c
  4c3f48:	eafffec0 	b	4c3a50 <_ZN9SpawnZone19UpdateVisiblePointsEv+0x4c>
  4c3f4c:	e51f30d4 	ldr	r3, [pc, #-212]	; 4c3e80 <_ZN9SpawnZone19UpdateVisiblePointsEv+0x47c>
  4c3f50:	e7923003 	ldr	r3, [r2, r3]
  4c3f54:	e28330d0 	add	r3, r3, #208	; 0xd0
  4c3f58:	eafffebc 	b	4c3a50 <_ZN9SpawnZone19UpdateVisiblePointsEv+0x4c>
  4c3f5c:	e1a0000c 	mov	r0, ip
  4c3f60:	e58d2004 	str	r2, [sp, #4]
  4c3f64:	e58dc000 	str	ip, [sp]
  4c3f68:	ebfb20fe 	bl	38c368 <_Z11CustomAllocj>
  4c3f6c:	e59dc000 	ldr	ip, [sp]
  4c3f70:	e59d2004 	ldr	r2, [sp, #4]
  4c3f74:	e1a09000 	mov	r9, r0
  4c3f78:	eaffff87 	b	4c3d9c <_ZN9SpawnZone19UpdateVisiblePointsEv+0x398>
  4c3f7c:	e51f0100 	ldr	r0, [pc, #-256]	; 4c3e84 <_ZN9SpawnZone19UpdateVisiblePointsEv+0x480>
  4c3f80:	e08f0000 	add	r0, pc, r0
  4c3f84:	eb1dd569 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
