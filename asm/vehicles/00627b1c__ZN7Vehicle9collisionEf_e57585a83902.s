/* _ZN7Vehicle9collisionEf
 * Vehicle::collision(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26870
 * Address: 0x00627b1c  Size: 0x614
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 26870
 * Status: analysis listing
 */

00627b1c <_ZN7Vehicle9collisionEf>:
  627b1c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  627b20:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  627b24:	e59033a0 	ldr	r3, [r0, #928]
  627b28:	e59f501c 	ldr	r5, [pc, #28]	; 627b4c <_ZN7Vehicle9collisionEf+0x30>
  627b2c:	e24dd054 	sub	sp, sp, #84	; 0x54
  627b30:	e3530000 	cmp	r3, #0	; 0x0
  627b34:	e1a04000 	mov	r4, r0
  627b38:	e08f5005 	add	r5, pc, r5
  627b3c:	1a000008 	bne	627b64 <_ZN7Vehicle9collisionEf+0x48>
  627b40:	e28dd054 	add	sp, sp, #84	; 0x54
  627b44:	ecbd8b04 	vldmia	sp!, {d8-d9}
  627b48:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  627b4c:	0085d96c 	.word	0x0085d96c
  627b50:	00003748 	.word	0x00003748
  627b54:	00002c54 	.word	0x00002c54
  627b58:	40666666 	.word	0x40666666
  627b5c:	438c0000 	.word	0x438c0000
  627b60:	42480000 	.word	0x42480000
  627b64:	edd07ae0 	flds	s15, [r0, #896]
  627b68:	ee677aa7 	fmuls	s15, s15, s15
  627b6c:	edd06adf 	flds	s13, [r0, #892]
  627b70:	ed907ae1 	flds	s14, [r0, #900]
  627b74:	e5d01368 	ldrb	r1, [r0, #872]
  627b78:	e2433001 	sub	r3, r3, #1	; 0x1
  627b7c:	e58033a0 	str	r3, [r0, #928]
  627b80:	e3a03000 	mov	r3, #0	; 0x0
  627b84:	e3510000 	cmp	r1, #0	; 0x0
  627b88:	e5c030fc 	strb	r3, [r0, #252]
  627b8c:	11a02003 	movne	r2, r3
  627b90:	11a01000 	movne	r1, r0
  627b94:	ee467aa6 	fmacs	s15, s13, s13
  627b98:	ee477a07 	fmacs	s15, s14, s14
  627b9c:	ed1f7a13 	flds	s14, [pc, #-76]
  627ba0:	eef17ae7 	fsqrts	s15, s15
  627ba4:	ee678a87 	fmuls	s17, s15, s14
  627ba8:	edc08ab0 	fsts	s17, [r0, #704]
  627bac:	0a0000f0 	beq	627f74 <_ZN7Vehicle9collisionEf+0x458>
  627bb0:	e594339c 	ldr	r3, [r4, #924]
  627bb4:	e3530000 	cmp	r3, #0	; 0x0
  627bb8:	0a0000f7 	beq	627f9c <_ZN7Vehicle9collisionEf+0x480>
  627bbc:	e5d30368 	ldrb	r0, [r3, #872]
  627bc0:	e3500000 	cmp	r0, #0	; 0x0
  627bc4:	0a0000ef 	beq	627f88 <_ZN7Vehicle9collisionEf+0x46c>
  627bc8:	e3530000 	cmp	r3, #0	; 0x0
  627bcc:	13520000 	cmpne	r2, #0	; 0x0
  627bd0:	1affffda 	bne	627b40 <_ZN7Vehicle9collisionEf+0x24>
  627bd4:	eef27a0e 	fconsts	s15, #46
  627bd8:	e5943518 	ldr	r3, [r4, #1304]
  627bdc:	e3833802 	orr	r3, r3, #131072	; 0x20000
  627be0:	e5843518 	str	r3, [r4, #1304]
  627be4:	eef48ae7 	fcmpes	s17, s15
  627be8:	eef1fa10 	fmstat
  627bec:	daffffd3 	ble	627b40 <_ZN7Vehicle9collisionEf+0x24>
  627bf0:	ed5f7a27 	flds	s15, [pc, #-156]
  627bf4:	ee887aa7 	fdivs	s14, s17, s15
  627bf8:	e2843e5d 	add	r3, r4, #1488	; 0x5d0
  627bfc:	e28d0044 	add	r0, sp, #68	; 0x44
  627c00:	e2833004 	add	r3, r3, #4	; 0x4
  627c04:	e1a01004 	mov	r1, r4
  627c08:	edd37a00 	flds	s15, [r3]
  627c0c:	e5943000 	ldr	r3, [r4]
  627c10:	ee278a27 	fmuls	s16, s14, s15
  627c14:	e1a0e00f 	mov	lr, pc
  627c18:	e593f078 	ldr	pc, [r3, #120]
  627c1c:	e594339c 	ldr	r3, [r4, #924]
  627c20:	ed945adf 	flds	s10, [r4, #892]
  627c24:	e5942398 	ldr	r2, [r4, #920]
  627c28:	edd44ae0 	flds	s9, [r4, #896]
  627c2c:	e3530000 	cmp	r3, #0	; 0x0
  627c30:	1d939ad8 	fldsne	s18, [r3, #864]
  627c34:	ed946ae1 	flds	s12, [r4, #900]
  627c38:	eddd5a11 	flds	s11, [sp, #68]
  627c3c:	eddd7a12 	flds	s15, [sp, #72]
  627c40:	eddd6a13 	flds	s13, [sp, #76]
  627c44:	0eb79a00 	fconstseq	s18, #112
  627c48:	e352000a 	cmp	r2, #10	; 0xa
  627c4c:	1352000d 	cmpne	r2, #13	; 0xd
  627c50:	0a0000d3 	beq	627fa4 <_ZN7Vehicle9collisionEf+0x488>
  627c54:	e59405cc 	ldr	r0, [r4, #1484]
  627c58:	e3500000 	cmp	r0, #0	; 0x0
  627c5c:	0a000015 	beq	627cb8 <_ZN7Vehicle9collisionEf+0x19c>
  627c60:	e5901038 	ldr	r1, [r0, #56]
  627c64:	e5902034 	ldr	r2, [r0, #52]
  627c68:	e0622001 	rsb	r2, r2, r1
  627c6c:	e1a021c2 	asr	r2, r2, #3
  627c70:	e3520002 	cmp	r2, #2	; 0x2
  627c74:	0a000115 	beq	6280d0 <_ZN7Vehicle9collisionEf+0x5b4>
  627c78:	eeb77a00 	fconsts	s14, #112
  627c7c:	e3530000 	cmp	r3, #0	; 0x0
  627c80:	ee877a28 	fdivs	s14, s14, s17
  627c84:	ee644a87 	fmuls	s9, s9, s14
  627c88:	ee255a07 	fmuls	s10, s10, s14
  627c8c:	ee677aa4 	fmuls	s15, s15, s9
  627c90:	ee457a85 	fmacs	s15, s11, s10
  627c94:	ee267a07 	fmuls	s14, s12, s14
  627c98:	ee467a87 	fmacs	s15, s13, s14
  627c9c:	0a0000ee 	beq	62805c <_ZN7Vehicle9collisionEf+0x540>
  627ca0:	eef57ac0 	fcmpezs	s15
  627ca4:	eef1fa10 	fmstat
  627ca8:	ba0000ee 	blt	628068 <_ZN7Vehicle9collisionEf+0x54c>
  627cac:	ee181a10 	fmrs	r1, s16
  627cb0:	ebf9159d 	bl	46d32c <_ZN16CCarMorphingMesh13addBackWeightEf>
  627cb4:	e5942398 	ldr	r2, [r4, #920]
  627cb8:	ed5f7a58 	flds	s15, [pc, #-352]
  627cbc:	ee687a27 	fmuls	s15, s16, s15
  627cc0:	ee697a27 	fmuls	s15, s18, s15
  627cc4:	eefd7ae7 	ftosizs	s15, s15
  627cc8:	ee178a90 	fmrs	r8, s15
  627ccc:	e3720002 	cmn	r2, #2	; 0x2
  627cd0:	0a000007 	beq	627cf4 <_ZN7Vehicle9collisionEf+0x1d8>
  627cd4:	e3e03000 	mvn	r3, #0	; 0x0
  627cd8:	e1a00004 	mov	r0, r4
  627cdc:	e58d3000 	str	r3, [sp]
  627ce0:	e1a01008 	mov	r1, r8
  627ce4:	e594c000 	ldr	ip, [r4]
  627ce8:	e3a03000 	mov	r3, #0	; 0x0
  627cec:	e1a0e00f 	mov	lr, pc
  627cf0:	e59cf0d0 	ldr	pc, [ip, #208]
  627cf4:	e59437d0 	ldr	r3, [r4, #2000]
  627cf8:	e3530000 	cmp	r3, #0	; 0x0
  627cfc:	da0000c2 	ble	62800c <_ZN7Vehicle9collisionEf+0x4f0>
  627d00:	e59437dc 	ldr	r3, [r4, #2012]
  627d04:	e5937000 	ldr	r7, [r3]
  627d08:	e3570000 	cmp	r7, #0	; 0x0
  627d0c:	0a0000ff 	beq	628110 <_ZN7Vehicle9collisionEf+0x5f4>
  627d10:	e594339c 	ldr	r3, [r4, #924]
  627d14:	e3530000 	cmp	r3, #0	; 0x0
  627d18:	0a0000d6 	beq	628078 <_ZN7Vehicle9collisionEf+0x55c>
  627d1c:	e59327d0 	ldr	r2, [r3, #2000]
  627d20:	e51f61d8 	ldr	r6, [pc, #-472]	; 627b50 <_ZN7Vehicle9collisionEf+0x34>
  627d24:	e3520000 	cmp	r2, #0	; 0x0
  627d28:	d3a00000 	movle	r0, #0	; 0x0
  627d2c:	c59327dc 	ldrgt	r2, [r3, #2012]
  627d30:	c5920000 	ldrgt	r0, [r2]
  627d34:	e7952006 	ldr	r2, [r5, r6]
  627d38:	e5922000 	ldr	r2, [r2]
  627d3c:	e1520000 	cmp	r2, r0
  627d40:	0a0000d0 	beq	628088 <_ZN7Vehicle9collisionEf+0x56c>
  627d44:	e358001e 	cmp	r8, #30	; 0x1e
  627d48:	da0000be 	ble	628048 <_ZN7Vehicle9collisionEf+0x52c>
  627d4c:	e51f3200 	ldr	r3, [pc, #-512]	; 627b54 <_ZN7Vehicle9collisionEf+0x38>
  627d50:	e795a003 	ldr	sl, [r5, r3]
  627d54:	e59a9000 	ldr	r9, [sl]
  627d58:	e3590000 	cmp	r9, #0	; 0x0
  627d5c:	0a0000e1 	beq	6280e8 <_ZN7Vehicle9collisionEf+0x5cc>
  627d60:	e1a00009 	mov	r0, r9
  627d64:	e1a01007 	mov	r1, r7
  627d68:	ebf8a79b 	bl	451bdc <_ZNK18WantedLevelManager10isAffectedERK11LevelObject>
  627d6c:	e3500000 	cmp	r0, #0	; 0x0
  627d70:	0a0000aa 	beq	628020 <_ZN7Vehicle9collisionEf+0x504>
  627d74:	e5943000 	ldr	r3, [r4]
  627d78:	e1a00004 	mov	r0, r4
  627d7c:	e1a0e00f 	mov	lr, pc
  627d80:	e593f0a0 	ldr	pc, [r3, #160]
  627d84:	e594339c 	ldr	r3, [r4, #924]
  627d88:	ee080a10 	fmsr	s16, r0
  627d8c:	e1a00003 	mov	r0, r3
  627d90:	e5933000 	ldr	r3, [r3]
  627d94:	e1a0e00f 	mov	lr, pc
  627d98:	e593f0a0 	ldr	pc, [r3, #160]
  627d9c:	ee070a90 	fmsr	s15, r0
  627da0:	eeb48ae7 	fcmpes	s16, s15
  627da4:	eef1fa10 	fmstat
  627da8:	5a00000d 	bpl	627de4 <_ZN7Vehicle9collisionEf+0x2c8>
  627dac:	e594339c 	ldr	r3, [r4, #924]
  627db0:	e1a00007 	mov	r0, r7
  627db4:	e5971000 	ldr	r1, [r7]
  627db8:	e59327d0 	ldr	r2, [r3, #2000]
  627dbc:	e591c0d0 	ldr	ip, [r1, #208]
  627dc0:	e3a01000 	mov	r1, #0	; 0x0
  627dc4:	e3520000 	cmp	r2, #0	; 0x0
  627dc8:	e3e02000 	mvn	r2, #0	; 0x0
  627dcc:	d3a03000 	movle	r3, #0	; 0x0
  627dd0:	c59337dc 	ldrgt	r3, [r3, #2012]
  627dd4:	c5933000 	ldrgt	r3, [r3]
  627dd8:	e58d2000 	str	r2, [sp]
  627ddc:	e3a0200a 	mov	r2, #10	; 0xa
  627de0:	e12fff3c 	blx	ip
  627de4:	e7953006 	ldr	r3, [r5, r6]
  627de8:	e5933000 	ldr	r3, [r3]
  627dec:	e30018b8 	movw	r1, #2232	; 0x8b8
  627df0:	e3a02000 	mov	r2, #0	; 0x0
  627df4:	e187a0d1 	ldrd	sl, [r7, r1]
  627df8:	e1cda0f8 	strd	sl, [sp, #8]
  627dfc:	e3a0a004 	mov	sl, #4	; 0x4
  627e00:	e1cd00d8 	ldrd	r0, [sp, #8]
  627e04:	e3a0b000 	mov	fp, #0	; 0x0
  627e08:	e000000a 	and	r0, r0, sl
  627e0c:	e001100b 	and	r1, r1, fp
  627e10:	e3500004 	cmp	r0, #4	; 0x4
  627e14:	0a000066 	beq	627fb4 <_ZN7Vehicle9collisionEf+0x498>
  627e18:	e6ef7072 	uxtb	r7, r2
  627e1c:	e1a00003 	mov	r0, r3
  627e20:	e5933000 	ldr	r3, [r3]
  627e24:	e1a0e00f 	mov	lr, pc
  627e28:	e593f140 	ldr	pc, [r3, #320]
  627e2c:	e1540000 	cmp	r4, r0
  627e30:	0a000062 	beq	627fc0 <_ZN7Vehicle9collisionEf+0x4a4>
  627e34:	e5943518 	ldr	r3, [r4, #1304]
  627e38:	e3130a01 	tst	r3, #4096	; 0x1000
  627e3c:	1a00005f 	bne	627fc0 <_ZN7Vehicle9collisionEf+0x4a4>
  627e40:	e3570000 	cmp	r7, #0	; 0x0
  627e44:	1a00005d 	bne	627fc0 <_ZN7Vehicle9collisionEf+0x4a4>
  627e48:	e5d430fc 	ldrb	r3, [r4, #252]
  627e4c:	e5942398 	ldr	r2, [r4, #920]
  627e50:	e352000a 	cmp	r2, #10	; 0xa
  627e54:	1352000d 	cmpne	r2, #13	; 0xd
  627e58:	03833002 	orreq	r3, r3, #2	; 0x2
  627e5c:	13833001 	orrne	r3, r3, #1	; 0x1
  627e60:	e5c430fc 	strb	r3, [r4, #252]
  627e64:	e352000d 	cmp	r2, #13	; 0xd
  627e68:	1352000a 	cmpne	r2, #10	; 0xa
  627e6c:	1a00005b 	bne	627fe0 <_ZN7Vehicle9collisionEf+0x4c4>
  627e70:	e5943000 	ldr	r3, [r4]
  627e74:	e1a00004 	mov	r0, r4
  627e78:	e1a0e00f 	mov	lr, pc
  627e7c:	e593f0a0 	ldr	pc, [r3, #160]
  627e80:	eef27a0e 	fconsts	s15, #46
  627e84:	ee070a10 	fmsr	s14, r0
  627e88:	eeb47a67 	fcmps	s14, s15
  627e8c:	eef1fa10 	fmstat
  627e90:	daffff2a 	ble	627b40 <_ZN7Vehicle9collisionEf+0x24>
  627e94:	e5942398 	ldr	r2, [r4, #920]
  627e98:	ee181a90 	fmrs	r1, s17
  627e9c:	e594c000 	ldr	ip, [r4]
  627ea0:	e1a00004 	mov	r0, r4
  627ea4:	e352000a 	cmp	r2, #10	; 0xa
  627ea8:	1352000d 	cmpne	r2, #13	; 0xd
  627eac:	05d430fc 	ldrbeq	r3, [r4, #252]
  627eb0:	03833002 	orreq	r3, r3, #2	; 0x2
  627eb4:	05c430fc 	strbeq	r3, [r4, #252]
  627eb8:	e594339c 	ldr	r3, [r4, #924]
  627ebc:	e1a0e00f 	mov	lr, pc
  627ec0:	e59cf1b8 	ldr	pc, [ip, #440]
  627ec4:	e2507000 	subs	r7, r0, #0	; 0x0
  627ec8:	0affff1c 	beq	627b40 <_ZN7Vehicle9collisionEf+0x24>
  627ecc:	e7953006 	ldr	r3, [r5, r6]
  627ed0:	e30028b8 	movw	r2, #2232	; 0x8b8
  627ed4:	e3a08000 	mov	r8, #0	; 0x0
  627ed8:	e3a09002 	mov	r9, #2	; 0x2
  627edc:	e5933000 	ldr	r3, [r3]
  627ee0:	e183a0d2 	ldrd	sl, [r3, r2]
  627ee4:	e00a0008 	and	r0, sl, r8
  627ee8:	e00b1009 	and	r1, fp, r9
  627eec:	e3500000 	cmp	r0, #0	; 0x0
  627ef0:	1a000001 	bne	627efc <_ZN7Vehicle9collisionEf+0x3e0>
  627ef4:	e3510002 	cmp	r1, #2	; 0x2
  627ef8:	0affff10 	beq	627b40 <_ZN7Vehicle9collisionEf+0x24>
  627efc:	e1a00003 	mov	r0, r3
  627f00:	e5933000 	ldr	r3, [r3]
  627f04:	e1a0e00f 	mov	lr, pc
  627f08:	e593f140 	ldr	pc, [r3, #320]
  627f0c:	e1540000 	cmp	r4, r0
  627f10:	0a000002 	beq	627f20 <_ZN7Vehicle9collisionEf+0x404>
  627f14:	e5943398 	ldr	r3, [r4, #920]
  627f18:	e353000d 	cmp	r3, #13	; 0xd
  627f1c:	1affff07 	bne	627b40 <_ZN7Vehicle9collisionEf+0x24>
  627f20:	ebf5a382 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  627f24:	e28d6038 	add	r6, sp, #56	; 0x38
  627f28:	e28d5010 	add	r5, sp, #16	; 0x10
  627f2c:	e1a01004 	mov	r1, r4
  627f30:	e5943000 	ldr	r3, [r4]
  627f34:	e1a08000 	mov	r8, r0
  627f38:	e1a00006 	mov	r0, r6
  627f3c:	e1a0e00f 	mov	lr, pc
  627f40:	e593f06c 	ldr	pc, [r3, #108]
  627f44:	e1a00005 	mov	r0, r5
  627f48:	e1a01008 	mov	r1, r8
  627f4c:	e1a02007 	mov	r2, r7
  627f50:	e1a03006 	mov	r3, r6
  627f54:	e3a0c000 	mov	ip, #0	; 0x0
  627f58:	eddf7a70 	flds	s15, [pc, #448]
  627f5c:	e58dc000 	str	ip, [sp]
  627f60:	edcd7a01 	fsts	s15, [sp, #4]
  627f64:	eb001cbc 	bl	62f25c <_ZN10VehicleTabD0Ev+0xe8c>
  627f68:	e1a00005 	mov	r0, r5
  627f6c:	eb0bc221 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  627f70:	eafffef2 	b	627b40 <_ZN7Vehicle9collisionEf+0x24>
  627f74:	e5d02369 	ldrb	r2, [r0, #873]
  627f78:	e3520000 	cmp	r2, #0	; 0x0
  627f7c:	11a02000 	movne	r2, r0
  627f80:	01a01002 	moveq	r1, r2
  627f84:	eaffff09 	b	627bb0 <_ZN7Vehicle9collisionEf+0x94>
  627f88:	e5d30369 	ldrb	r0, [r3, #873]
  627f8c:	e3500000 	cmp	r0, #0	; 0x0
  627f90:	11a02003 	movne	r2, r3
  627f94:	11a03001 	movne	r3, r1
  627f98:	1affff0a 	bne	627bc8 <_ZN7Vehicle9collisionEf+0xac>
  627f9c:	e1a03001 	mov	r3, r1
  627fa0:	eaffff08 	b	627bc8 <_ZN7Vehicle9collisionEf+0xac>
  627fa4:	ee697a08 	fmuls	s15, s18, s16
  627fa8:	eefd7ae7 	ftosizs	s15, s15
  627fac:	ee178a90 	fmrs	r8, s15
  627fb0:	eaffff45 	b	627ccc <_ZN7Vehicle9collisionEf+0x1b0>
  627fb4:	e3510000 	cmp	r1, #0	; 0x0
  627fb8:	03a02001 	moveq	r2, #1	; 0x1
  627fbc:	eaffff95 	b	627e18 <_ZN7Vehicle9collisionEf+0x2fc>
  627fc0:	e1a00004 	mov	r0, r4
  627fc4:	eb0016e5 	bl	62db60 <_ZN7Vehicle14pokeHudLifeBarEv>
  627fc8:	e59f3154 	ldr	r3, [pc, #340]	; 628124 <_ZN7Vehicle9collisionEf+0x608>
  627fcc:	e1a01008 	mov	r1, r8
  627fd0:	e7950003 	ldr	r0, [r5, r3]
  627fd4:	ebf8e0d7 	bl	460338 <_ZN18AchievementManager12recordDamageEi>
  627fd8:	e5942398 	ldr	r2, [r4, #920]
  627fdc:	eaffffa0 	b	627e64 <_ZN7Vehicle9collisionEf+0x348>
  627fe0:	e1a00004 	mov	r0, r4
  627fe4:	eb000474 	bl	6291bc <_ZNK7Vehicle20isCompletelyGroundedEv>
  627fe8:	e3500000 	cmp	r0, #0	; 0x0
  627fec:	0affff9f 	beq	627e70 <_ZN7Vehicle9collisionEf+0x354>
  627ff0:	e1a01004 	mov	r1, r4
  627ff4:	e1a00004 	mov	r0, r4
  627ff8:	ee182a90 	fmrs	r2, s17
  627ffc:	e491337c 	ldr	r3, [r1], #892
  628000:	e1a0e00f 	mov	lr, pc
  628004:	e593f1bc 	ldr	pc, [r3, #444]
  628008:	eaffff98 	b	627e70 <_ZN7Vehicle9collisionEf+0x354>
  62800c:	e59f6114 	ldr	r6, [pc, #276]	; 628128 <_ZN7Vehicle9collisionEf+0x60c>
  628010:	e3a07000 	mov	r7, #0	; 0x0
  628014:	e7953006 	ldr	r3, [r5, r6]
  628018:	e5933000 	ldr	r3, [r3]
  62801c:	eaffff7e 	b	627e1c <_ZN7Vehicle9collisionEf+0x300>
  628020:	e594339c 	ldr	r3, [r4, #924]
  628024:	e59327d0 	ldr	r2, [r3, #2000]
  628028:	e3520000 	cmp	r2, #0	; 0x0
  62802c:	c59337dc 	ldrgt	r3, [r3, #2012]
  628030:	c5930000 	ldrgt	r0, [r3]
  628034:	e7953006 	ldr	r3, [r5, r6]
  628038:	e5933000 	ldr	r3, [r3]
  62803c:	e1530000 	cmp	r3, r0
  628040:	1affff69 	bne	627dec <_ZN7Vehicle9collisionEf+0x2d0>
  628044:	eaffff4a 	b	627d74 <_ZN7Vehicle9collisionEf+0x258>
  628048:	e1a00007 	mov	r0, r7
  62804c:	ebfd62e6 	bl	580bec <_ZN9Character15onVehicleBumpedEv>
  628050:	e7953006 	ldr	r3, [r5, r6]
  628054:	e5933000 	ldr	r3, [r3]
  628058:	eaffff63 	b	627dec <_ZN7Vehicle9collisionEf+0x2d0>
  62805c:	eef57ac0 	fcmpezs	s15
  628060:	eef1fa10 	fmstat
  628064:	baffff10 	blt	627cac <_ZN7Vehicle9collisionEf+0x190>
  628068:	ee181a10 	fmrs	r1, s16
  62806c:	ebf914a2 	bl	46d2fc <_ZN16CCarMorphingMesh14addFrontWeightEf>
  628070:	e5942398 	ldr	r2, [r4, #920]
  628074:	eaffff0f 	b	627cb8 <_ZN7Vehicle9collisionEf+0x19c>
  628078:	e59f60a8 	ldr	r6, [pc, #168]	; 628128 <_ZN7Vehicle9collisionEf+0x60c>
  62807c:	e7953006 	ldr	r3, [r5, r6]
  628080:	e5933000 	ldr	r3, [r3]
  628084:	eaffff58 	b	627dec <_ZN7Vehicle9collisionEf+0x2d0>
  628088:	edd47a52 	flds	s15, [r4, #328]
  62808c:	ee277aa7 	fmuls	s14, s15, s15
  628090:	edd37a52 	flds	s15, [r3, #328]
  628094:	ed945a51 	flds	s10, [r4, #324]
  628098:	edd35a51 	flds	s11, [r3, #324]
  62809c:	edd36a53 	flds	s13, [r3, #332]
  6280a0:	ed946a53 	flds	s12, [r4, #332]
  6280a4:	ee677aa7 	fmuls	s15, s15, s15
  6280a8:	ee057a05 	fmacs	s14, s10, s10
  6280ac:	ee457aa5 	fmacs	s15, s11, s11
  6280b0:	ee067a06 	fmacs	s14, s12, s12
  6280b4:	ee467aa6 	fmacs	s15, s13, s13
  6280b8:	eeb47ae7 	fcmpes	s14, s15
  6280bc:	eef1fa10 	fmstat
  6280c0:	5affff1f 	bpl	627d44 <_ZN7Vehicle9collisionEf+0x228>
  6280c4:	e1a01004 	mov	r1, r4
  6280c8:	ebfa2662 	bl	4b1a58 <_ZN6Player15onVehicleImpactEP11LevelObject>
  6280cc:	eaffff1c 	b	627d44 <_ZN7Vehicle9collisionEf+0x228>
  6280d0:	eef67a00 	fconsts	s15, #96
  6280d4:	ee287a27 	fmuls	s14, s16, s15
  6280d8:	ee171a10 	fmrs	r1, s14
  6280dc:	ebf91486 	bl	46d2fc <_ZN16CCarMorphingMesh14addFrontWeightEf>
  6280e0:	e5942398 	ldr	r2, [r4, #920]
  6280e4:	eafffef3 	b	627cb8 <_ZN7Vehicle9collisionEf+0x19c>
  6280e8:	e59f103c 	ldr	r1, [pc, #60]	; 62812c <_ZN7Vehicle9collisionEf+0x610>
  6280ec:	e3a02085 	mov	r2, #133	; 0x85
  6280f0:	e3a03001 	mov	r3, #1	; 0x1
  6280f4:	e3a00080 	mov	r0, #128	; 0x80
  6280f8:	e08f1001 	add	r1, pc, r1
  6280fc:	ebf5906a 	bl	38c2ac <_Z11CustomAllocjPKcii>
  628100:	e1a09000 	mov	r9, r0
  628104:	ebf8a361 	bl	450e90 <_ZN18WantedLevelManagerC1Ev>
  628108:	e58a9000 	str	r9, [sl]
  62810c:	eaffff13 	b	627d60 <_ZN7Vehicle9collisionEf+0x244>
  628110:	e59f6010 	ldr	r6, [pc, #16]	; 628128 <_ZN7Vehicle9collisionEf+0x60c>
  628114:	e7953006 	ldr	r3, [r5, r6]
  628118:	e5933000 	ldr	r3, [r3]
  62811c:	eaffff3e 	b	627e1c <_ZN7Vehicle9collisionEf+0x300>
  628120:	00000000 	.word	0x00000000
  628124:	00001670 	.word	0x00001670
  628128:	00003748 	.word	0x00003748
  62812c:	00701e6c 	.word	0x00701e6c
