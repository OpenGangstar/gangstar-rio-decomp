/* _ZN10Helicopter12UpdatePhysicEf
 * Helicopter::UpdatePhysic(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18003
 * Address: 0x004e8b58  Size: 0x1100
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Helicopter; source candidate from embedded path
 * Source file candidate: Helicopter.cpp
 * Section: .text
 * Alias symbol indices: 18003
 * Status: analysis listing
 */

004e8b58 <_ZN10Helicopter12UpdatePhysicEf>:
  4e8b58:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4e8b5c:	ed2d8b10 	vstmdb	sp!, {d8-d15}
  4e8b60:	e1a04000 	mov	r4, r0
  4e8b64:	ee0a1a10 	fmsr	s20, r1
  4e8b68:	e24dd084 	sub	sp, sp, #132	; 0x84
  4e8b6c:	e580181c 	str	r1, [r0, #2076]
  4e8b70:	eb04ce74 	bl	61c548 <_ZN7Vehicle12HandleLightsEf>
  4e8b74:	e5940024 	ldr	r0, [r4, #36]
  4e8b78:	e3a01001 	mov	r1, #1	; 0x1
  4e8b7c:	eb06c05f 	bl	698d00 <_ZN6glitch5scene10ISceneNode22updateAbsolutePositionEb>
  4e8b80:	e594302c 	ldr	r3, [r4, #44]
  4e8b84:	e3a02000 	mov	r2, #0	; 0x0
  4e8b88:	e3a01006 	mov	r1, #6	; 0x6
  4e8b8c:	e5c424f4 	strb	r2, [r4, #1268]
  4e8b90:	ed94ca3d 	flds	s24, [r4, #244]
  4e8b94:	e5930094 	ldr	r0, [r3, #148]
  4e8b98:	ebfb9c3e 	bl	3cfc98 <_ZN10PhysicInfo19IsCurrentMaterialIDEi>
  4e8b9c:	e3500000 	cmp	r0, #0	; 0x0
  4e8ba0:	1a00039f 	bne	4e9a24 <_ZN10Helicopter12UpdatePhysicEf+0xecc>
  4e8ba4:	eeb7da00 	fconsts	s26, #112
  4e8ba8:	e3a07000 	mov	r7, #0	; 0x0
  4e8bac:	e5d43324 	ldrb	r3, [r4, #804]
  4e8bb0:	e3530000 	cmp	r3, #0	; 0x0
  4e8bb4:	1a000024 	bne	4e8c4c <_ZN10Helicopter12UpdatePhysicEf+0xf4>
  4e8bb8:	edd46a25 	flds	s13, [r4, #148]
  4e8bbc:	eef16a66 	fnegs	s13, s13
  4e8bc0:	edd47a24 	flds	s15, [r4, #144]
  4e8bc4:	ed9f6a90 	flds	s12, [pc, #576]
  4e8bc8:	edcd7a0b 	fsts	s15, [sp, #44]
  4e8bcc:	ed8d6a0d 	fsts	s12, [sp, #52]
  4e8bd0:	ee267aa6 	fmuls	s14, s13, s13
  4e8bd4:	edcd6a0c 	fsts	s13, [sp, #48]
  4e8bd8:	ee077aa7 	fmacs	s14, s15, s15
  4e8bdc:	ee377a06 	fadds	s14, s14, s12
  4e8be0:	eeb17ac7 	fsqrts	s14, s14
  4e8be4:	eef77a00 	fconsts	s15, #112
  4e8be8:	eeb47ae7 	fcmpes	s14, s15
  4e8bec:	eef1fa10 	fmstat
  4e8bf0:	ceb07a67 	fcpysgt	s14, s15
  4e8bf4:	ca000002 	bgt	4e8c04 <_ZN10Helicopter12UpdatePhysicEf+0xac>
  4e8bf8:	eeb57a40 	fcmpzs	s14
  4e8bfc:	eef1fa10 	fmstat
  4e8c00:	4eb07a46 	fcpysmi	s14, s12
  4e8c04:	eddd7a0c 	flds	s15, [sp, #48]
  4e8c08:	ee677aa7 	fmuls	s15, s15, s15
  4e8c0c:	eddd5a0b 	flds	s11, [sp, #44]
  4e8c10:	ed9f6a7e 	flds	s12, [pc, #504]
  4e8c14:	eddf6a7e 	flds	s13, [pc, #504]
  4e8c18:	ed9f8a7b 	flds	s16, [pc, #492]
  4e8c1c:	ee457aa5 	fmacs	s15, s11, s11
  4e8c20:	ee4d6a06 	fmacs	s13, s26, s12
  4e8c24:	ed9d6a0d 	flds	s12, [sp, #52]
  4e8c28:	ee467a06 	fmacs	s15, s12, s12
  4e8c2c:	ee267a87 	fmuls	s14, s13, s14
  4e8c30:	eef47a48 	fcmps	s15, s16
  4e8c34:	ee171a10 	fmrs	r1, s14
  4e8c38:	e5841830 	str	r1, [r4, #2096]
  4e8c3c:	eef1fa10 	fmstat
  4e8c40:	0e18ca10 	fmrseq	ip, s16
  4e8c44:	0584c82c 	streq	ip, [r4, #2092]
  4e8c48:	1a0003a3 	bne	4e9adc <_ZN10Helicopter12UpdatePhysicEf+0xf84>
  4e8c4c:	e5943838 	ldr	r3, [r4, #2104]
  4e8c50:	e3530001 	cmp	r3, #1	; 0x1
  4e8c54:	13530003 	cmpne	r3, #3	; 0x3
  4e8c58:	1a000018 	bne	4e8cc0 <_ZN10Helicopter12UpdatePhysicEf+0x168>
  4e8c5c:	e3530001 	cmp	r3, #1	; 0x1
  4e8c60:	e284ce51 	add	ip, r4, #1296	; 0x510
  4e8c64:	02841e83 	addeq	r1, r4, #2096	; 0x830
  4e8c68:	02843e8b 	addeq	r3, r4, #2224	; 0x8b0
  4e8c6c:	0281100c 	addeq	r1, r1, #12	; 0xc
  4e8c70:	02833008 	addeq	r3, r3, #8	; 0x8
  4e8c74:	0d917a00 	fldseq	s14, [r1]
  4e8c78:	0dd37a00 	fldseq	s15, [r3]
  4e8c7c:	0ec77a27 	fdivseq	s15, s14, s15
  4e8c80:	e2843e52 	add	r3, r4, #1312	; 0x520
  4e8c84:	ed9c6a00 	flds	s12, [ip]
  4e8c88:	1ddf7a5f 	fldsne	s15, [pc, #380]
  4e8c8c:	e2841e83 	add	r1, r4, #2096	; 0x830
  4e8c90:	e2833004 	add	r3, r3, #4	; 0x4
  4e8c94:	edd16a00 	flds	s13, [r1]
  4e8c98:	ed937a00 	flds	s14, [r3]
  4e8c9c:	ee266a27 	fmuls	s12, s12, s15
  4e8ca0:	ee277a27 	fmuls	s14, s14, s15
  4e8ca4:	ee16ca10 	fmrs	ip, s12
  4e8ca8:	e584c510 	str	ip, [r4, #1296]
  4e8cac:	ee667aa7 	fmuls	s15, s13, s15
  4e8cb0:	ee171a10 	fmrs	r1, s14
  4e8cb4:	e5841524 	str	r1, [r4, #1316]
  4e8cb8:	ee173a90 	fmrs	r3, s15
  4e8cbc:	e5843830 	str	r3, [r4, #2096]
  4e8cc0:	e1a00004 	mov	r0, r4
  4e8cc4:	eb050129 	bl	629170 <_ZNK7Vehicle10isAirborneEv>
  4e8cc8:	e3500000 	cmp	r0, #0	; 0x0
  4e8ccc:	0a000239 	beq	4e95b8 <_ZN10Helicopter12UpdatePhysicEf+0xa60>
  4e8cd0:	e284ce83 	add	ip, r4, #2096	; 0x830
  4e8cd4:	ed9c7a00 	flds	s14, [ip]
  4e8cd8:	e2841e6d 	add	r1, r4, #1744	; 0x6d0
  4e8cdc:	ee173a10 	fmrs	r3, s14
  4e8ce0:	e2811004 	add	r1, r1, #4	; 0x4
  4e8ce4:	ed9f7a4b 	flds	s14, [pc, #300]
  4e8ce8:	edd17a00 	flds	s15, [r1]
  4e8cec:	ee4a7a07 	fmacs	s15, s20, s14
  4e8cf0:	e5843834 	str	r3, [r4, #2100]
  4e8cf4:	e59432dc 	ldr	r3, [r4, #732]
  4e8cf8:	eef57ac0 	fcmpezs	s15
  4e8cfc:	ee17ca90 	fmrs	ip, s15
  4e8d00:	e584c6d4 	str	ip, [r4, #1748]
  4e8d04:	eef1fa10 	fmstat
  4e8d08:	4ddf7a3f 	fldsmi	s15, [pc, #252]
  4e8d0c:	4e171a90 	fmrsmi	r1, s15
  4e8d10:	458416d4 	strmi	r1, [r4, #1748]
  4e8d14:	e3530000 	cmp	r3, #0	; 0x0
  4e8d18:	da000043 	ble	4e8e2c <_ZN10Helicopter12UpdatePhysicEf+0x2d4>
  4e8d1c:	e59f80f8 	ldr	r8, [pc, #248]	; 4e8e1c <_ZN10Helicopter12UpdatePhysicEf+0x2c4>
  4e8d20:	e3a05000 	mov	r5, #0	; 0x0
  4e8d24:	e59fa0f4 	ldr	sl, [pc, #244]	; 4e8e20 <_ZN10Helicopter12UpdatePhysicEf+0x2c8>
  4e8d28:	e1a06005 	mov	r6, r5
  4e8d2c:	e59f90f0 	ldr	r9, [pc, #240]	; 4e8e24 <_ZN10Helicopter12UpdatePhysicEf+0x2cc>
  4e8d30:	e08f8008 	add	r8, pc, r8
  4e8d34:	e08fa00a 	add	sl, pc, sl
  4e8d38:	e08f9009 	add	r9, pc, r9
  4e8d3c:	ea000027 	b	4e8de0 <_ZN10Helicopter12UpdatePhysicEf+0x288>
  4e8d40:	e1a00003 	mov	r0, r3
  4e8d44:	e5933000 	ldr	r3, [r3]
  4e8d48:	e1a0e00f 	mov	lr, pc
  4e8d4c:	e593f050 	ldr	pc, [r3, #80]
  4e8d50:	e59432e0 	ldr	r3, [r4, #736]
  4e8d54:	e0833005 	add	r3, r3, r5
  4e8d58:	ed936a07 	flds	s12, [r3, #28]
  4e8d5c:	edd36a06 	flds	s13, [r3, #24]
  4e8d60:	ed937a08 	flds	s14, [r3, #32]
  4e8d64:	e2855050 	add	r5, r5, #80	; 0x50
  4e8d68:	edd07a04 	flds	s15, [r0, #16]
  4e8d6c:	ee667a27 	fmuls	s15, s12, s15
  4e8d70:	edd04a00 	flds	s9, [r0]
  4e8d74:	ed905a08 	flds	s10, [r0, #32]
  4e8d78:	edd05a0c 	flds	s11, [r0, #48]
  4e8d7c:	ee467aa4 	fmacs	s15, s13, s9
  4e8d80:	ee477a05 	fmacs	s15, s14, s10
  4e8d84:	ee777aa5 	fadds	s15, s15, s11
  4e8d88:	edc37a03 	fsts	s15, [r3, #12]
  4e8d8c:	edd07a05 	flds	s15, [r0, #20]
  4e8d90:	ee667a27 	fmuls	s15, s12, s15
  4e8d94:	edd04a01 	flds	s9, [r0, #4]
  4e8d98:	ed905a09 	flds	s10, [r0, #36]
  4e8d9c:	edd05a0d 	flds	s11, [r0, #52]
  4e8da0:	ee467aa4 	fmacs	s15, s13, s9
  4e8da4:	ee477a05 	fmacs	s15, s14, s10
  4e8da8:	ee777aa5 	fadds	s15, s15, s11
  4e8dac:	edc37a04 	fsts	s15, [r3, #16]
  4e8db0:	edd07a06 	flds	s15, [r0, #24]
  4e8db4:	ee667a27 	fmuls	s15, s12, s15
  4e8db8:	ed905a02 	flds	s10, [r0, #8]
  4e8dbc:	edd05a0a 	flds	s11, [r0, #40]
  4e8dc0:	ed906a0e 	flds	s12, [r0, #56]
  4e8dc4:	ee467a85 	fmacs	s15, s13, s10
  4e8dc8:	ee477a25 	fmacs	s15, s14, s11
  4e8dcc:	ee777a86 	fadds	s15, s15, s12
  4e8dd0:	edc37a05 	fsts	s15, [r3, #20]
  4e8dd4:	e59432dc 	ldr	r3, [r4, #732]
  4e8dd8:	e1530006 	cmp	r3, r6
  4e8ddc:	da000012 	ble	4e8e2c <_ZN10Helicopter12UpdatePhysicEf+0x2d4>
  4e8de0:	e5943024 	ldr	r3, [r4, #36]
  4e8de4:	e2866001 	add	r6, r6, #1	; 0x1
  4e8de8:	e3530000 	cmp	r3, #0	; 0x0
  4e8dec:	1affffd3 	bne	4e8d40 <_ZN10Helicopter12UpdatePhysicEf+0x1e8>
  4e8df0:	e1a03009 	mov	r3, r9
  4e8df4:	e1a00008 	mov	r0, r8
  4e8df8:	e3a010a6 	mov	r1, #166	; 0xa6
  4e8dfc:	e1a0200a 	mov	r2, sl
  4e8e00:	ebfa215e 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4e8e04:	e5943024 	ldr	r3, [r4, #36]
  4e8e08:	eaffffcc 	b	4e8d40 <_ZN10Helicopter12UpdatePhysicEf+0x1e8>
  4e8e0c:	00000000 	.word	0x00000000
  4e8e10:	3f733333 	.word	0x3f733333
  4e8e14:	3d4ccccd 	.word	0x3d4ccccd
  4e8e18:	c47a0000 	.word	0xc47a0000
  4e8e1c:	00841064 	.word	0x00841064
  4e8e20:	0085bd4c 	.word	0x0085bd4c
  4e8e24:	00841098 	.word	0x00841098
  4e8e28:	420c0000 	.word	0x420c0000
  4e8e2c:	e2843e83 	add	r3, r4, #2096	; 0x830
  4e8e30:	ed5f7a04 	flds	s15, [pc, #-16]
  4e8e34:	ed937a00 	flds	s14, [r3]
  4e8e38:	ee276a67 	fnmuls	s12, s14, s15
  4e8e3c:	ed9f7bf9 	vldr	d7, [pc, #996]	; 4e9228 <_ZN10Helicopter12UpdatePhysicEf+0x6d0>
  4e8e40:	ed9f8afa 	flds	s16, [pc, #1000]
  4e8e44:	ed8d8a1a 	fsts	s16, [sp, #104]
  4e8e48:	e28d6010 	add	r6, sp, #16	; 0x10
  4e8e4c:	e28d505c 	add	r5, sp, #92	; 0x5c
  4e8e50:	eeb76ac6 	fcvtds	d6, s12
  4e8e54:	ee269b07 	fmuld	d9, d6, d7
  4e8e58:	ec510b19 	vmov	r0, r1, d9
  4e8e5c:	eef7aa00 	fconsts	s21, #112
  4e8e60:	ebfa1e79 	bl	37084c <_ZN3glf11GlobalsBaseD1Ev-0xcfc>
  4e8e64:	ec410b14 	vmov	d4, r0, r1
  4e8e68:	ec510b19 	vmov	r0, r1, d9
  4e8e6c:	eef78bc4 	fcvtsd	s17, d4
  4e8e70:	ebfa1e21 	bl	3706fc <_ZN3glf11GlobalsBaseD1Ev-0xe4c>
  4e8e74:	e59422d8 	ldr	r2, [r4, #728]
  4e8e78:	ee183a10 	fmrs	r3, s16
  4e8e7c:	ec410b15 	vmov	d5, r0, r1
  4e8e80:	eef77bc5 	fcvtsd	s15, d5
  4e8e84:	e59412d4 	ldr	r1, [r4, #724]
  4e8e88:	e1a00006 	mov	r0, r6
  4e8e8c:	eeb07a67 	fcpys	s14, s15
  4e8e90:	ee187a88 	fmscs	s14, s17, s16
  4e8e94:	ee478a88 	fmacs	s17, s15, s16
  4e8e98:	ee377a08 	fadds	s14, s14, s16
  4e8e9c:	ee788a88 	fadds	s17, s17, s16
  4e8ea0:	ed8d7a1b 	fsts	s14, [sp, #108]
  4e8ea4:	edcd8a1c 	fsts	s17, [sp, #112]
  4e8ea8:	ebfee788 	bl	4a2cd0 <_ZN6glitch4core10quaternion3setEfff>
  4e8eac:	e1a01006 	mov	r1, r6
  4e8eb0:	e1a00005 	mov	r0, r5
  4e8eb4:	e28d2050 	add	r2, sp, #80	; 0x50
  4e8eb8:	ed8d8a14 	fsts	s16, [sp, #80]
  4e8ebc:	ed8d8a15 	fsts	s16, [sp, #84]
  4e8ec0:	edcdaa16 	fsts	s21, [sp, #88]
  4e8ec4:	ebfa80ff 	bl	3892c8 <_ZNK6glitch4core10quaternionmlERKNS0_8vector3dIfEE>
  4e8ec8:	e1a00005 	mov	r0, r5
  4e8ecc:	ed8d8a19 	fsts	s16, [sp, #100]
  4e8ed0:	ebfc2e40 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  4e8ed4:	ed9d6a18 	flds	s12, [sp, #96]
  4e8ed8:	ee667a06 	fmuls	s15, s12, s12
  4e8edc:	eddd6a17 	flds	s13, [sp, #92]
  4e8ee0:	ed9d7a19 	flds	s14, [sp, #100]
  4e8ee4:	ee467aa6 	fmacs	s15, s13, s13
  4e8ee8:	ee477a07 	fmacs	s15, s14, s14
  4e8eec:	eef47ac8 	fcmpes	s15, s16
  4e8ef0:	eef1fa10 	fmstat
  4e8ef4:	da00000d 	ble	4e8f30 <_ZN10Helicopter12UpdatePhysicEf+0x3d8>
  4e8ef8:	ee166a88 	fmscs	s12, s13, s16
  4e8efc:	ee076a08 	fmacs	s12, s14, s16
  4e8f00:	eeb46aea 	fcmpes	s12, s21
  4e8f04:	eef1fa10 	fmstat
  4e8f08:	ceb06a6a 	fcpysgt	s12, s21
  4e8f0c:	da0001ba 	ble	4e95fc <_ZN10Helicopter12UpdatePhysicEf+0xaa4>
  4e8f10:	eeb77ac6 	fcvtds	d7, s12
  4e8f14:	ec510b17 	vmov	r0, r1, d7
  4e8f18:	ebfa200d 	bl	370f54 <_ZN3glf11GlobalsBaseD1Ev-0x5f4>
  4e8f1c:	eddd6a17 	flds	s13, [sp, #92]
  4e8f20:	ed9d6a18 	flds	s12, [sp, #96]
  4e8f24:	ed9d7a19 	flds	s14, [sp, #100]
  4e8f28:	ec410b14 	vmov	d4, r0, r1
  4e8f2c:	eeb78bc4 	fcvtsd	s16, d4
  4e8f30:	eddf7abe 	flds	s15, [pc, #760]
  4e8f34:	ee466a27 	fmacs	s13, s12, s15
  4e8f38:	ee476a27 	fmacs	s13, s14, s15
  4e8f3c:	eef46ae7 	fcmpes	s13, s15
  4e8f40:	eddf7abb 	flds	s15, [pc, #748]
  4e8f44:	eef1fa10 	fmstat
  4e8f48:	ceb18a48 	fnegsgt	s16, s16
  4e8f4c:	ee286a27 	fmuls	s12, s16, s15
  4e8f50:	ed9f7bb4 	vldr	d7, [pc, #720]	; 4e9228 <_ZN10Helicopter12UpdatePhysicEf+0x6d0>
  4e8f54:	eeb76ac6 	fcvtds	d6, s12
  4e8f58:	ee268b07 	fmuld	d8, d6, d7
  4e8f5c:	ec510b18 	vmov	r0, r1, d8
  4e8f60:	ebfa1e39 	bl	37084c <_ZN3glf11GlobalsBaseD1Ev-0xcfc>
  4e8f64:	ec410b15 	vmov	d5, r0, r1
  4e8f68:	ec510b18 	vmov	r0, r1, d8
  4e8f6c:	eeb79bc5 	fcvtsd	s18, d5
  4e8f70:	ebfa1de1 	bl	3706fc <_ZN3glf11GlobalsBaseD1Ev-0xe4c>
  4e8f74:	eddd7a1b 	flds	s15, [sp, #108]
  4e8f78:	ed9d6a1a 	flds	s12, [sp, #104]
  4e8f7c:	eddf6aab 	flds	s13, [pc, #684]
  4e8f80:	ee297a27 	fmuls	s14, s18, s15
  4e8f84:	ec410b14 	vmov	d4, r0, r1
  4e8f88:	eef75bc4 	fcvtsd	s11, d4
  4e8f8c:	e28d0068 	add	r0, sp, #104	; 0x68
  4e8f90:	ee657aa7 	fmuls	s15, s11, s15
  4e8f94:	ee057a86 	fmacs	s14, s11, s12
  4e8f98:	ee597a06 	fmscs	s15, s18, s12
  4e8f9c:	ee377a26 	fadds	s14, s14, s13
  4e8fa0:	ee777aa6 	fadds	s15, s15, s13
  4e8fa4:	ed8d7a1b 	fsts	s14, [sp, #108]
  4e8fa8:	edcd7a1a 	fsts	s15, [sp, #104]
  4e8fac:	ebfc2e09 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  4e8fb0:	e59437d0 	ldr	r3, [r4, #2000]
  4e8fb4:	edddea17 	flds	s29, [sp, #92]
  4e8fb8:	ed9dea18 	flds	s28, [sp, #96]
  4e8fbc:	edddda19 	flds	s27, [sp, #100]
  4e8fc0:	e3530000 	cmp	r3, #0	; 0x0
  4e8fc4:	da000302 	ble	4e9bd4 <_ZN10Helicopter12UpdatePhysicEf+0x107c>
  4e8fc8:	e59437dc 	ldr	r3, [r4, #2012]
  4e8fcc:	e5933000 	ldr	r3, [r3]
  4e8fd0:	e3530000 	cmp	r3, #0	; 0x0
  4e8fd4:	0a0002fe 	beq	4e9bd4 <_ZN10Helicopter12UpdatePhysicEf+0x107c>
  4e8fd8:	e2841e52 	add	r1, r4, #1312	; 0x520
  4e8fdc:	e281100c 	add	r1, r1, #12	; 0xc
  4e8fe0:	ed917a00 	flds	s14, [r1]
  4e8fe4:	eeb57ac0 	fcmpezs	s14
  4e8fe8:	eef1fa10 	fmstat
  4e8fec:	ca00017c 	bgt	4e95e4 <_ZN10Helicopter12UpdatePhysicEf+0xa8c>
  4e8ff0:	e2843e52 	add	r3, r4, #1312	; 0x520
  4e8ff4:	e2833004 	add	r3, r3, #4	; 0x4
  4e8ff8:	edd37a00 	flds	s15, [r3]
  4e8ffc:	eef57ac0 	fcmpezs	s15
  4e9000:	eef1fa10 	fmstat
  4e9004:	cd9f7a93 	fldsgt	s14, [pc, #588]
  4e9008:	ce677a87 	fmulsgt	s15, s15, s14
  4e900c:	ce877a87 	fdivsgt	s14, s15, s14
  4e9010:	cef77a00 	fconstsgt	s15, #112
  4e9014:	def77a00 	fconstsle	s15, #112
  4e9018:	ce777a27 	faddsgt	s15, s14, s15
  4e901c:	ed9f7a85 	flds	s14, [pc, #532]
  4e9020:	ee277a87 	fmuls	s14, s15, s14
  4e9024:	edd47ac5 	flds	s15, [r4, #788]
  4e9028:	eddd6a1c 	flds	s13, [sp, #112]
  4e902c:	e594302c 	ldr	r3, [r4, #44]
  4e9030:	e3570000 	cmp	r7, #0	; 0x0
  4e9034:	e28d0044 	add	r0, sp, #68	; 0x44
  4e9038:	ed9f8a7c 	flds	s16, [pc, #496]
  4e903c:	e28d5038 	add	r5, sp, #56	; 0x38
  4e9040:	ee777a27 	fadds	s15, s14, s15
  4e9044:	ee678a26 	fmuls	s17, s14, s13
  4e9048:	ed9d7a1b 	flds	s14, [sp, #108]
  4e904c:	ee67ba87 	fmuls	s23, s15, s14
  4e9050:	ed9d7a1a 	flds	s14, [sp, #104]
  4e9054:	edcd8a1c 	fsts	s17, [sp, #112]
  4e9058:	ee27ba87 	fmuls	s22, s15, s14
  4e905c:	edcdba1b 	fsts	s23, [sp, #108]
  4e9060:	ed8dba1a 	fsts	s22, [sp, #104]
  4e9064:	e5933094 	ldr	r3, [r3, #148]
  4e9068:	eef67a00 	fconsts	s15, #96
  4e906c:	e2832f9a 	add	r2, r3, #616	; 0x268
  4e9070:	e283cc05 	add	ip, r3, #1280	; 0x500
  4e9074:	e2831e4f 	add	r1, r3, #1264	; 0x4f0
  4e9078:	e2833e4f 	add	r3, r3, #1264	; 0x4f0
  4e907c:	edd25a0c 	flds	s11, [r2, #48]
  4e9080:	edd24a0a 	flds	s9, [r2, #40]
  4e9084:	ed925a0b 	flds	s10, [r2, #44]
  4e9088:	ed9c6a00 	flds	s12, [ip]
  4e908c:	e2811008 	add	r1, r1, #8	; 0x8
  4e9090:	e283300c 	add	r3, r3, #12	; 0xc
  4e9094:	ed917a00 	flds	s14, [r1]
  4e9098:	edd36a00 	flds	s13, [r3]
  4e909c:	ee347a87 	fadds	s14, s9, s14
  4e90a0:	ee756a26 	fadds	s13, s10, s13
  4e90a4:	ee356a86 	fadds	s12, s11, s12
  4e90a8:	ee277a27 	fmuls	s14, s14, s15
  4e90ac:	ee266a27 	fmuls	s12, s12, s15
  4e90b0:	ed8d7a11 	fsts	s14, [sp, #68]
  4e90b4:	ee667aa7 	fmuls	s15, s13, s15
  4e90b8:	ed8d6a13 	fsts	s12, [sp, #76]
  4e90bc:	1ef08a48 	fcpysne	s17, s16
  4e90c0:	edcd7a12 	fsts	s15, [sp, #72]
  4e90c4:	ebfc2dc3 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  4e90c8:	ed9d7a12 	flds	s14, [sp, #72]
  4e90cc:	eddd6a11 	flds	s13, [sp, #68]
  4e90d0:	ed945abc 	flds	s10, [r4, #752]
  4e90d4:	eddf5a58 	flds	s11, [pc, #352]
  4e90d8:	ed9d6a13 	flds	s12, [sp, #76]
  4e90dc:	ee677a08 	fmuls	s15, s14, s16
  4e90e0:	e594602c 	ldr	r6, [r4, #44]
  4e90e4:	e5943000 	ldr	r3, [r4]
  4e90e8:	e1a01004 	mov	r1, r4
  4e90ec:	e1a00005 	mov	r0, r5
  4e90f0:	ee467a88 	fmacs	s15, s13, s16
  4e90f4:	eeb85a45 	fuitos	s10, s10
  4e90f8:	ee655a25 	fmuls	s11, s10, s11
  4e90fc:	ee457a86 	fmacs	s15, s11, s12
  4e9100:	ee266a27 	fmuls	s12, s12, s15
  4e9104:	ee666aa7 	fmuls	s13, s13, s15
  4e9108:	ed8d6a13 	fsts	s12, [sp, #76]
  4e910c:	ee677a27 	fmuls	s15, s14, s15
  4e9110:	edcd6a11 	fsts	s13, [sp, #68]
  4e9114:	edcd7a12 	fsts	s15, [sp, #72]
  4e9118:	e1a0e00f 	mov	lr, pc
  4e911c:	e593f06c 	ldr	pc, [r3, #108]
  4e9120:	e5943000 	ldr	r3, [r4]
  4e9124:	e1a00004 	mov	r0, r4
  4e9128:	e1a0e00f 	mov	lr, pc
  4e912c:	e593f0bc 	ldr	pc, [r3, #188]
  4e9130:	e1a01005 	mov	r1, r5
  4e9134:	edd07a02 	flds	s15, [r0, #8]
  4e9138:	e1a03000 	mov	r3, r0
  4e913c:	ed937a05 	flds	s14, [r3, #20]
  4e9140:	ee777a67 	fsubs	s15, s14, s15
  4e9144:	e1a00006 	mov	r0, r6
  4e9148:	e3a03000 	mov	r3, #0	; 0x0
  4e914c:	ed8d8a00 	fsts	s16, [sp]
  4e9150:	ee172a90 	fmrs	r2, s15
  4e9154:	ebfbb7b1 	bl	3d7020 <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfif>
  4e9158:	ed947a26 	flds	s14, [r4, #152]
  4e915c:	eddf7a37 	flds	s15, [pc, #220]
  4e9160:	eeb47ae7 	fcmpes	s14, s15
  4e9164:	eef1fa10 	fmstat
  4e9168:	e584019c 	str	r0, [r4, #412]
  4e916c:	ca0001db 	bgt	4e98e0 <_ZN10Helicopter12UpdatePhysicEf+0xd88>
  4e9170:	eef0aa48 	fcpys	s21, s16
  4e9174:	e5945184 	ldr	r5, [r4, #388]
  4e9178:	eeb09a48 	fcpys	s18, s16
  4e917c:	eef09a48 	fcpys	s19, s16
  4e9180:	e59402dc 	ldr	r0, [r4, #732]
  4e9184:	e3500000 	cmp	r0, #0	; 0x0
  4e9188:	da000296 	ble	4e9be8 <_ZN10Helicopter12UpdatePhysicEf+0x1090>
  4e918c:	e59422e0 	ldr	r2, [r4, #736]
  4e9190:	e3a03000 	mov	r3, #0	; 0x0
  4e9194:	ed9f8a25 	flds	s16, [pc, #148]
  4e9198:	eddf7a29 	flds	s15, [pc, #164]
  4e919c:	e5d21034 	ldrb	r1, [r2, #52]
  4e91a0:	e2833001 	add	r3, r3, #1	; 0x1
  4e91a4:	e2822050 	add	r2, r2, #80	; 0x50
  4e91a8:	e3510000 	cmp	r1, #0	; 0x0
  4e91ac:	1e388a27 	faddsne	s16, s16, s15
  4e91b0:	e1530000 	cmp	r3, r0
  4e91b4:	1afffff8 	bne	4e919c <_ZN10Helicopter12UpdatePhysicEf+0x644>
  4e91b8:	e2843e83 	add	r3, r4, #2096	; 0x830
  4e91bc:	edd37a00 	flds	s15, [r3]
  4e91c0:	eef57ac0 	fcmpezs	s15
  4e91c4:	e5952000 	ldr	r2, [r5]
  4e91c8:	ed94fac5 	flds	s30, [r4, #788]
  4e91cc:	e1a03005 	mov	r3, r5
  4e91d0:	eef1fa10 	fmstat
  4e91d4:	cd9f7a1b 	fldsgt	s14, [pc, #108]
  4e91d8:	ce277a87 	fmulsgt	s14, s15, s14
  4e91dc:	cddf7a1a 	fldsgt	s15, [pc, #104]
  4e91e0:	def7ca00 	fconstsle	s25, #112
  4e91e4:	cec7ca27 	fdivsgt	s25, s14, s15
  4e91e8:	e3520002 	cmp	r2, #2	; 0x2
  4e91ec:	0a0001d0 	beq	4e9934 <_ZN10Helicopter12UpdatePhysicEf+0xddc>
  4e91f0:	edd37a16 	flds	s15, [r3, #88]
  4e91f4:	ee677aa7 	fmuls	s15, s15, s15
  4e91f8:	ed937a15 	flds	s14, [r3, #84]
  4e91fc:	ee477a07 	fmacs	s15, s14, s14
  4e9200:	ee2c7a0c 	fmuls	s14, s24, s24
  4e9204:	eeb47ae7 	fcmpes	s14, s15
  4e9208:	eef1fa10 	fmstat
  4e920c:	4a0001f4 	bmi	4e99e4 <_ZN10Helicopter12UpdatePhysicEf+0xe8c>
  4e9210:	e284ce51 	add	ip, r4, #1296	; 0x510
  4e9214:	ed9f8a05 	flds	s16, [pc, #20]
  4e9218:	eddc7a00 	flds	s15, [ip]
  4e921c:	eef47ac8 	fcmpes	s15, s16
  4e9220:	eef1fa10 	fmstat
  4e9224:	ea000013 	b	4e9278 <_ZN10Helicopter12UpdatePhysicEf+0x720>
  4e9228:	a2529d39 	.word	0xa2529d39
  4e922c:	3f91df46 	.word	0x3f91df46
  4e9230:	00000000 	.word	0x00000000
  4e9234:	42652ee0 	.word	0x42652ee0
  4e9238:	44f52a8f 	.word	0x44f52a8f
  4e923c:	411ccccd 	.word	0x411ccccd
  4e9240:	3d4ccccd 	.word	0x3d4ccccd
  4e9244:	45bb8000 	.word	0x45bb8000
  4e9248:	420c0000 	.word	0x420c0000
  4e924c:	42b40000 	.word	0x42b40000
  4e9250:	43480000 	.word	0x43480000
  4e9254:	c4f52a8f 	.word	0xc4f52a8f
  4e9258:	42c80000 	.word	0x42c80000
  4e925c:	c47a0000 	.word	0xc47a0000
  4e9260:	469c4000 	.word	0x469c4000
  4e9264:	42480000 	.word	0x42480000
  4e9268:	00000000 	.word	0x00000000
  4e926c:	447a0000 	.word	0x447a0000
  4e9270:	3ecccccd 	.word	0x3ecccccd
  4e9274:	3f19999a 	.word	0x3f19999a
  4e9278:	da00014e 	ble	4e97b8 <_ZN10Helicopter12UpdatePhysicEf+0xc60>
  4e927c:	e3570000 	cmp	r7, #0	; 0x0
  4e9280:	1a00000a 	bne	4e92b0 <_ZN10Helicopter12UpdatePhysicEf+0x758>
  4e9284:	eeb77a00 	fconsts	s14, #112
  4e9288:	e5d4350c 	ldrb	r3, [r4, #1292]
  4e928c:	e3530000 	cmp	r3, #0	; 0x0
  4e9290:	eeff6a00 	fconsts	s13, #240
  4e9294:	1eb07a66 	fcpysne	s14, s13
  4e9298:	ee677a27 	fmuls	s15, s14, s15
  4e929c:	ee277a8d 	fmuls	s14, s15, s26
  4e92a0:	ed5f7a16 	flds	s15, [pc, #-88]
  4e92a4:	ee277a27 	fmuls	s14, s14, s15
  4e92a8:	ed5f7a16 	flds	s15, [pc, #-88]
  4e92ac:	ee878a27 	fdivs	s16, s14, s15
  4e92b0:	e5945184 	ldr	r5, [r4, #388]
  4e92b4:	e3003000 	movw	r3, #0	; 0x0
  4e92b8:	e1a00004 	mov	r0, r4
  4e92bc:	e3443040 	movt	r3, #16448	; 0x4040
  4e92c0:	ee182a10 	fmrs	r2, s16
  4e92c4:	e595105c 	ldr	r1, [r5, #92]
  4e92c8:	ed8daa00 	fsts	s20, [sp]
  4e92cc:	eb050547 	bl	62a7f0 <_ZNK7Vehicle19_accelerateVelocityEffff>
  4e92d0:	e5953000 	ldr	r3, [r5]
  4e92d4:	e3530000 	cmp	r3, #0	; 0x0
  4e92d8:	ee080a10 	fmsr	s16, r0
  4e92dc:	0a000004 	beq	4e92f4 <_ZN10Helicopter12UpdatePhysicEf+0x79c>
  4e92e0:	ee687a08 	fmuls	s15, s16, s16
  4e92e4:	eef57ac0 	fcmpezs	s15
  4e92e8:	eef1fa10 	fmstat
  4e92ec:	ca00021d 	bgt	4e9b68 <_ZN10Helicopter12UpdatePhysicEf+0x1010>
  4e92f0:	ed858a17 	fsts	s16, [r5, #92]
  4e92f4:	edd47a4e 	flds	s15, [r4, #312]
  4e92f8:	ed94fa51 	flds	s30, [r4, #324]
  4e92fc:	ed947a53 	flds	s14, [r4, #332]
  4e9300:	ee3ffa67 	fsubs	s30, s30, s15
  4e9304:	edd47a50 	flds	s15, [r4, #320]
  4e9308:	e59432dc 	ldr	r3, [r4, #732]
  4e930c:	edd4fa52 	flds	s31, [r4, #328]
  4e9310:	edd46a4f 	flds	s13, [r4, #316]
  4e9314:	e3530000 	cmp	r3, #0	; 0x0
  4e9318:	ee777a67 	fsubs	s15, s14, s15
  4e931c:	ee7ffae6 	fsubs	s31, s31, s13
  4e9320:	edcd7a03 	fsts	s15, [sp, #12]
  4e9324:	da00009c 	ble	4e959c <_ZN10Helicopter12UpdatePhysicEf+0xa44>
  4e9328:	ed5f7a37 	flds	s15, [pc, #-220]
  4e932c:	ee2aca27 	fmuls	s24, s20, s15
  4e9330:	ed5f9a34 	flds	s19, [pc, #-208]
  4e9334:	e3a07f9a 	mov	r7, #616	; 0x268
  4e9338:	e3a06001 	mov	r6, #1	; 0x1
  4e933c:	e3a08000 	mov	r8, #0	; 0x0
  4e9340:	ed5fca3c 	flds	s25, [pc, #-240]
  4e9344:	ed5fda38 	flds	s27, [pc, #-224]
  4e9348:	ed1fea3d 	flds	s28, [pc, #-244]
  4e934c:	ed1fba3d 	flds	s22, [pc, #-244]
  4e9350:	eef1ea04 	fconsts	s29, #20
  4e9354:	eeb08a69 	fcpys	s16, s19
  4e9358:	ee68ba8d 	fmuls	s23, s17, s26
  4e935c:	ed1fda40 	flds	s26, [pc, #-256]
  4e9360:	e594002c 	ldr	r0, [r4, #44]
  4e9364:	e2462001 	sub	r2, r6, #1	; 0x1
  4e9368:	e59452e0 	ldr	r5, [r4, #736]
  4e936c:	e3500000 	cmp	r0, #0	; 0x0
  4e9370:	e0855008 	add	r5, r5, r8
  4e9374:	01a0b006 	moveq	fp, r6
  4e9378:	0a00000b 	beq	4e93ac <_ZN10Helicopter12UpdatePhysicEf+0x854>
  4e937c:	e5903094 	ldr	r3, [r0, #148]
  4e9380:	eddd4a03 	flds	s9, [sp, #12]
  4e9384:	e1a0b006 	mov	fp, r6
  4e9388:	e0833007 	add	r3, r3, r7
  4e938c:	edd37a0b 	flds	s15, [r3, #44]
  4e9390:	ee677aef 	fnmuls	s15, s15, s31
  4e9394:	edd36a0a 	flds	s13, [r3, #40]
  4e9398:	ed937a0c 	flds	s14, [r3, #48]
  4e939c:	ee467acf 	fnmacs	s15, s13, s30
  4e93a0:	ee477a64 	fnmacs	s15, s14, s9
  4e93a4:	ee677aac 	fmuls	s15, s15, s25
  4e93a8:	ee278a8a 	fmuls	s16, s15, s20
  4e93ac:	e3520000 	cmp	r2, #0	; 0x0
  4e93b0:	ee7caa08 	fadds	s21, s24, s16
  4e93b4:	edd58a05 	flds	s17, [r5, #20]
  4e93b8:	0a0000a5 	beq	4e9654 <_ZN10Helicopter12UpdatePhysicEf+0xafc>
  4e93bc:	e3520002 	cmp	r2, #2	; 0x2
  4e93c0:	0a0000a3 	beq	4e9654 <_ZN10Helicopter12UpdatePhysicEf+0xafc>
  4e93c4:	e285900c 	add	r9, r5, #12	; 0xc
  4e93c8:	e1a01009 	mov	r1, r9
  4e93cc:	ebfbb840 	bl	3d74d4 <_ZN16PhysicAttributes14GetWaterHeightERKN6glitch4core8vector3dIfEE>
  4e93d0:	ee050a90 	fmsr	s11, r0
  4e93d4:	ee359acd 	fsubs	s18, s11, s26
  4e93d8:	eef48ac9 	fcmpes	s17, s18
  4e93dc:	eef1fa10 	fmstat
  4e93e0:	4a0000a3 	bmi	4e9674 <_ZN10Helicopter12UpdatePhysicEf+0xb1c>
  4e93e4:	edd57a0c 	flds	s15, [r5, #48]
  4e93e8:	ed1f7a62 	flds	s14, [pc, #-392]
  4e93ec:	ee7aaa87 	fadds	s21, s21, s14
  4e93f0:	ee4baa8a 	fmacs	s21, s23, s20
  4e93f4:	ee7aaaa7 	fadds	s21, s21, s15
  4e93f8:	eef4aaed 	fcmpes	s21, s27
  4e93fc:	eef1fa10 	fmstat
  4e9400:	da0000b9 	ble	4e96ec <_ZN10Helicopter12UpdatePhysicEf+0xb94>
  4e9404:	eef48ac9 	fcmpes	s17, s18
  4e9408:	ed5faa69 	flds	s21, [pc, #-420]
  4e940c:	edc5aa0c 	fsts	s21, [r5, #48]
  4e9410:	eef1fa10 	fmstat
  4e9414:	da0000bb 	ble	4e9708 <_ZN10Helicopter12UpdatePhysicEf+0xbb0>
  4e9418:	e3003000 	movw	r3, #0	; 0x0
  4e941c:	ee1a1a90 	fmrs	r1, s21
  4e9420:	e1a00004 	mov	r0, r4
  4e9424:	e3a02000 	mov	r2, #0	; 0x0
  4e9428:	e34432c8 	movt	r3, #17096	; 0x42c8
  4e942c:	ed8daa00 	fsts	s20, [sp]
  4e9430:	eb0504ee 	bl	62a7f0 <_ZNK7Vehicle19_accelerateVelocityEffff>
  4e9434:	e5850030 	str	r0, [r5, #48]
  4e9438:	e5d53034 	ldrb	r3, [r5, #52]
  4e943c:	e3530000 	cmp	r3, #0	; 0x0
  4e9440:	0a000072 	beq	4e9610 <_ZN10Helicopter12UpdatePhysicEf+0xab8>
  4e9444:	e594a02c 	ldr	sl, [r4, #44]
  4e9448:	e59a3094 	ldr	r3, [sl, #148]
  4e944c:	e7933007 	ldr	r3, [r3, r7]
  4e9450:	e3730001 	cmn	r3, #1	; 0x1
  4e9454:	0a00006e 	beq	4e9614 <_ZN10Helicopter12UpdatePhysicEf+0xabc>
  4e9458:	e5943000 	ldr	r3, [r4]
  4e945c:	e1a00004 	mov	r0, r4
  4e9460:	e1a0e00f 	mov	lr, pc
  4e9464:	e593f0bc 	ldr	pc, [r3, #188]
  4e9468:	e1a01009 	mov	r1, r9
  4e946c:	e3a0c000 	mov	ip, #0	; 0x0
  4e9470:	edd07a02 	flds	s15, [r0, #8]
  4e9474:	e1a03000 	mov	r3, r0
  4e9478:	ed937a05 	flds	s14, [r3, #20]
  4e947c:	ee777a67 	fsubs	s15, s14, s15
  4e9480:	e1a0000a 	mov	r0, sl
  4e9484:	e1a03006 	mov	r3, r6
  4e9488:	e58dc000 	str	ip, [sp]
  4e948c:	ee172a90 	fmrs	r2, s15
  4e9490:	ebfbb6e2 	bl	3d7020 <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfif>
  4e9494:	ee070a10 	fmsr	s14, r0
  4e9498:	edd58a05 	flds	s17, [r5, #20]
  4e949c:	ee776a68 	fsubs	s13, s14, s17
  4e94a0:	ed857a09 	fsts	s14, [r5, #36]
  4e94a4:	e594302c 	ldr	r3, [r4, #44]
  4e94a8:	e2841e47 	add	r1, r4, #1136	; 0x470
  4e94ac:	e2811008 	add	r1, r1, #8	; 0x8
  4e94b0:	e5933094 	ldr	r3, [r3, #148]
  4e94b4:	e0833007 	add	r3, r3, r7
  4e94b8:	edd37a0c 	flds	s15, [r3, #48]
  4e94bc:	e2843e47 	add	r3, r4, #1136	; 0x470
  4e94c0:	e283300c 	add	r3, r3, #12	; 0xc
  4e94c4:	ee666aa7 	fmuls	s13, s13, s15
  4e94c8:	edc56a0a 	fsts	s13, [r5, #40]
  4e94cc:	edd17a00 	flds	s15, [r1]
  4e94d0:	eef46ae7 	fcmpes	s13, s15
  4e94d4:	ed936a00 	flds	s12, [r3]
  4e94d8:	eef1fa10 	fmstat
  4e94dc:	ca000003 	bgt	4e94f0 <_ZN10Helicopter12UpdatePhysicEf+0x998>
  4e94e0:	eef17a46 	fnegs	s15, s12
  4e94e4:	eef46ae7 	fcmpes	s13, s15
  4e94e8:	eef1fa10 	fmstat
  4e94ec:	5ef07a66 	fcpyspl	s15, s13
  4e94f0:	eef48acb 	fcmpes	s17, s22
  4e94f4:	edc57a0a 	fsts	s15, [r5, #40]
  4e94f8:	eef1fa10 	fmstat
  4e94fc:	4dd57a0c 	fldsmi	s15, [r5, #48]
  4e9500:	5a000088 	bpl	4e9728 <_ZN10Helicopter12UpdatePhysicEf+0xbd0>
  4e9504:	ee4a8a27 	fmacs	s17, s20, s15
  4e9508:	eeb47ae8 	fcmpes	s14, s17
  4e950c:	edc58a05 	fsts	s17, [r5, #20]
  4e9510:	eef1fa10 	fmstat
  4e9514:	da00008e 	ble	4e9754 <_ZN10Helicopter12UpdatePhysicEf+0xbfc>
  4e9518:	ed857a05 	fsts	s14, [r5, #20]
  4e951c:	e594302c 	ldr	r3, [r4, #44]
  4e9520:	e3530000 	cmp	r3, #0	; 0x0
  4e9524:	0a00000a 	beq	4e9554 <_ZN10Helicopter12UpdatePhysicEf+0x9fc>
  4e9528:	e5933094 	ldr	r3, [r3, #148]
  4e952c:	edd47a52 	flds	s15, [r4, #328]
  4e9530:	ed937a0b 	flds	s14, [r3, #44]
  4e9534:	ee677a67 	fnmuls	s15, s14, s15
  4e9538:	edd35a0a 	flds	s11, [r3, #40]
  4e953c:	ed946a51 	flds	s12, [r4, #324]
  4e9540:	edd36a0c 	flds	s13, [r3, #48]
  4e9544:	ed947a53 	flds	s14, [r4, #332]
  4e9548:	ee457ac6 	fnmacs	s15, s11, s12
  4e954c:	ee467ac7 	fnmacs	s15, s13, s14
  4e9550:	ee679aac 	fmuls	s19, s15, s25
  4e9554:	edc59a0c 	fsts	s19, [r5, #48]
  4e9558:	edd57a09 	flds	s15, [r5, #36]
  4e955c:	ee777aae 	fadds	s15, s15, s29
  4e9560:	ed957a05 	flds	s14, [r5, #20]
  4e9564:	e3a03000 	mov	r3, #0	; 0x0
  4e9568:	e5c53034 	strb	r3, [r5, #52]
  4e956c:	e2888050 	add	r8, r8, #80	; 0x50
  4e9570:	e2866001 	add	r6, r6, #1	; 0x1
  4e9574:	e2877f9a 	add	r7, r7, #616	; 0x268
  4e9578:	eeb47ae7 	fcmpes	s14, s15
  4e957c:	edd57a0a 	flds	s15, [r5, #40]
  4e9580:	edc57a0b 	fsts	s15, [r5, #44]
  4e9584:	eef1fa10 	fmstat
  4e9588:	93a03001 	movls	r3, #1	; 0x1
  4e958c:	95c53034 	strbls	r3, [r5, #52]
  4e9590:	e59432dc 	ldr	r3, [r4, #732]
  4e9594:	e153000b 	cmp	r3, fp
  4e9598:	caffff70 	bgt	4e9360 <_ZN10Helicopter12UpdatePhysicEf+0x808>
  4e959c:	e5943184 	ldr	r3, [r4, #388]
  4e95a0:	edd37a14 	flds	s15, [r3, #80]
  4e95a4:	ee17ca90 	fmrs	ip, s15
  4e95a8:	e584c8c8 	str	ip, [r4, #2248]
  4e95ac:	e28dd084 	add	sp, sp, #132	; 0x84
  4e95b0:	ecbd8b10 	vldmia	sp!, {d8-d15}
  4e95b4:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4e95b8:	e2843e83 	add	r3, r4, #2096	; 0x830
  4e95bc:	e2841e83 	add	r1, r4, #2096	; 0x830
  4e95c0:	e2833004 	add	r3, r3, #4	; 0x4
  4e95c4:	edd17a00 	flds	s15, [r1]
  4e95c8:	ed937a00 	flds	s14, [r3]
  4e95cc:	eef47ac7 	fcmpes	s15, s14
  4e95d0:	eef1fa10 	fmstat
  4e95d4:	ce17ca10 	fmrsgt	ip, s14
  4e95d8:	deb07a67 	fcpysle	s14, s15
  4e95dc:	c584c830 	strgt	ip, [r4, #2096]
  4e95e0:	eafffdbc 	b	4e8cd8 <_ZN10Helicopter12UpdatePhysicEf+0x180>
  4e95e4:	eef76a00 	fconsts	s13, #112
  4e95e8:	ed5f7ae0 	flds	s15, [pc, #-896]
  4e95ec:	ee367ac7 	fsubs	s14, s13, s14
  4e95f0:	ed5f6ae1 	flds	s13, [pc, #-900]
  4e95f4:	ee477a26 	fmacs	s15, s14, s13
  4e95f8:	eafffe87 	b	4e901c <_ZN10Helicopter12UpdatePhysicEf+0x4c4>
  4e95fc:	eeff7a00 	fconsts	s15, #240
  4e9600:	eeb46a67 	fcmps	s12, s15
  4e9604:	eef1fa10 	fmstat
  4e9608:	4eb06a67 	fcpysmi	s12, s15
  4e960c:	eafffe3f 	b	4e8f10 <_ZN10Helicopter12UpdatePhysicEf+0x3b8>
  4e9610:	e594a02c 	ldr	sl, [r4, #44]
  4e9614:	e5943000 	ldr	r3, [r4]
  4e9618:	e1a00004 	mov	r0, r4
  4e961c:	e1a0e00f 	mov	lr, pc
  4e9620:	e593f0bc 	ldr	pc, [r3, #188]
  4e9624:	e1a03009 	mov	r3, r9
  4e9628:	e3a01000 	mov	r1, #0	; 0x0
  4e962c:	edd07a02 	flds	s15, [r0, #8]
  4e9630:	e1a02000 	mov	r2, r0
  4e9634:	ed927a05 	flds	s14, [r2, #20]
  4e9638:	ee777a67 	fsubs	s15, s14, s15
  4e963c:	e1a0000a 	mov	r0, sl
  4e9640:	e58d6000 	str	r6, [sp]
  4e9644:	ee172a90 	fmrs	r2, s15
  4e9648:	ebfbb772 	bl	3d7418 <_ZN16PhysicAttributes13GetHeightFromEifRKN6glitch4core8vector3dIfEEi>
  4e964c:	ee070a10 	fmsr	s14, r0
  4e9650:	eaffff90 	b	4e9498 <_ZN10Helicopter12UpdatePhysicEf+0x940>
  4e9654:	e285900c 	add	r9, r5, #12	; 0xc
  4e9658:	e1a01009 	mov	r1, r9
  4e965c:	ebfbb79c 	bl	3d74d4 <_ZN16PhysicAttributes14GetWaterHeightERKN6glitch4core8vector3dIfEE>
  4e9660:	ee050a10 	fmsr	s10, r0
  4e9664:	ee359a0d 	fadds	s18, s10, s26
  4e9668:	eef48ac9 	fcmpes	s17, s18
  4e966c:	eef1fa10 	fmstat
  4e9670:	5affff5b 	bpl	4e93e4 <_ZN10Helicopter12UpdatePhysicEf+0x88c>
  4e9674:	e594302c 	ldr	r3, [r4, #44]
  4e9678:	e3a01006 	mov	r1, #6	; 0x6
  4e967c:	e5930094 	ldr	r0, [r3, #148]
  4e9680:	ebfb9984 	bl	3cfc98 <_ZN10PhysicInfo19IsCurrentMaterialIDEi>
  4e9684:	e3500000 	cmp	r0, #0	; 0x0
  4e9688:	0affff55 	beq	4e93e4 <_ZN10Helicopter12UpdatePhysicEf+0x88c>
  4e968c:	ee786ac9 	fsubs	s13, s17, s18
  4e9690:	edd57a0c 	flds	s15, [r5, #48]
  4e9694:	ed947ac8 	flds	s14, [r4, #800]
  4e9698:	ee6a6ae6 	fnmuls	s13, s21, s13
  4e969c:	eeb06ae7 	fabss	s12, s15
  4e96a0:	eeb56ac0 	fcmpezs	s12
  4e96a4:	ee867a87 	fdivs	s14, s13, s14
  4e96a8:	eef1fa10 	fmstat
  4e96ac:	daffff4e 	ble	4e93ec <_ZN10Helicopter12UpdatePhysicEf+0x894>
  4e96b0:	ee7aaa87 	fadds	s21, s21, s14
  4e96b4:	e3001000 	movw	r1, #0	; 0x0
  4e96b8:	e3441416 	movt	r1, #17430	; 0x4416
  4e96bc:	ee061a10 	fmsr	s12, r1
  4e96c0:	ee6a6a06 	fmuls	s13, s20, s12
  4e96c4:	ee4baa8a 	fmacs	s21, s23, s20
  4e96c8:	eef57ac0 	fcmpezs	s15
  4e96cc:	eef1fa10 	fmstat
  4e96d0:	ce777ae6 	fsubsgt	s15, s15, s13
  4e96d4:	de777aa6 	faddsle	s15, s15, s13
  4e96d8:	ee7aaaa7 	fadds	s21, s21, s15
  4e96dc:	edc57a0c 	fsts	s15, [r5, #48]
  4e96e0:	eef4aaed 	fcmpes	s21, s27
  4e96e4:	eef1fa10 	fmstat
  4e96e8:	caffff45 	bgt	4e9404 <_ZN10Helicopter12UpdatePhysicEf+0x8ac>
  4e96ec:	eef4aa4e 	fcmps	s21, s28
  4e96f0:	eef1fa10 	fmstat
  4e96f4:	eef48ac9 	fcmpes	s17, s18
  4e96f8:	4ef0aa4e 	fcpysmi	s21, s28
  4e96fc:	eef1fa10 	fmstat
  4e9700:	edc5aa0c 	fsts	s21, [r5, #48]
  4e9704:	caffff43 	bgt	4e9418 <_ZN10Helicopter12UpdatePhysicEf+0x8c0>
  4e9708:	e594302c 	ldr	r3, [r4, #44]
  4e970c:	e3a01006 	mov	r1, #6	; 0x6
  4e9710:	e5930094 	ldr	r0, [r3, #148]
  4e9714:	ebfb995f 	bl	3cfc98 <_ZN10PhysicInfo19IsCurrentMaterialIDEi>
  4e9718:	e3500000 	cmp	r0, #0	; 0x0
  4e971c:	1affff45 	bne	4e9438 <_ZN10Helicopter12UpdatePhysicEf+0x8e0>
  4e9720:	edd5aa0c 	flds	s21, [r5, #48]
  4e9724:	eaffff3b 	b	4e9418 <_ZN10Helicopter12UpdatePhysicEf+0x8c0>
  4e9728:	edd57a0c 	flds	s15, [r5, #48]
  4e972c:	eef57ac0 	fcmpezs	s15
  4e9730:	eef1fa10 	fmstat
  4e9734:	4affff72 	bmi	4e9504 <_ZN10Helicopter12UpdatePhysicEf+0x9ac>
  4e9738:	eef08a4b 	fcpys	s17, s22
  4e973c:	e3a01000 	mov	r1, #0	; 0x0
  4e9740:	ed85ba05 	fsts	s22, [r5, #20]
  4e9744:	e5851030 	str	r1, [r5, #48]
  4e9748:	eeb47ae8 	fcmpes	s14, s17
  4e974c:	eef1fa10 	fmstat
  4e9750:	caffff70 	bgt	4e9518 <_ZN10Helicopter12UpdatePhysicEf+0x9c0>
  4e9754:	e5943000 	ldr	r3, [r4]
  4e9758:	e1a00004 	mov	r0, r4
  4e975c:	e1a0e00f 	mov	lr, pc
  4e9760:	e593f0bc 	ldr	pc, [r3, #188]
  4e9764:	e594302c 	ldr	r3, [r4, #44]
  4e9768:	e5933094 	ldr	r3, [r3, #148]
  4e976c:	e0833007 	add	r3, r3, r7
  4e9770:	ed939a95 	flds	s18, [r3, #596]
  4e9774:	edd07a02 	flds	s15, [r0, #8]
  4e9778:	ed907a05 	flds	s14, [r0, #20]
  4e977c:	ee777a67 	fsubs	s15, s14, s15
  4e9780:	ee778aa8 	fadds	s17, s15, s17
  4e9784:	eef48ac9 	fcmpes	s17, s18
  4e9788:	eef1fa10 	fmstat
  4e978c:	daffff71 	ble	4e9558 <_ZN10Helicopter12UpdatePhysicEf+0xa00>
  4e9790:	e5943000 	ldr	r3, [r4]
  4e9794:	e1a00004 	mov	r0, r4
  4e9798:	e1a0e00f 	mov	lr, pc
  4e979c:	e593f0bc 	ldr	pc, [r3, #188]
  4e97a0:	edd07a02 	flds	s15, [r0, #8]
  4e97a4:	ed907a05 	flds	s14, [r0, #20]
  4e97a8:	ee777a67 	fsubs	s15, s14, s15
  4e97ac:	ee399a67 	fsubs	s18, s18, s15
  4e97b0:	ed859a05 	fsts	s18, [r5, #20]
  4e97b4:	eaffff67 	b	4e9558 <_ZN10Helicopter12UpdatePhysicEf+0xa00>
  4e97b8:	e5d434f4 	ldrb	r3, [r4, #1268]
  4e97bc:	e3530000 	cmp	r3, #0	; 0x0
  4e97c0:	1a0000c0 	bne	4e9ac8 <_ZN10Helicopter12UpdatePhysicEf+0xf70>
  4e97c4:	e28d502c 	add	r5, sp, #44	; 0x2c
  4e97c8:	e1a01004 	mov	r1, r4
  4e97cc:	e1a00005 	mov	r0, r5
  4e97d0:	e5943000 	ldr	r3, [r4]
  4e97d4:	e1a0e00f 	mov	lr, pc
  4e97d8:	e593f078 	ldr	pc, [r3, #120]
  4e97dc:	e1a00005 	mov	r0, r5
  4e97e0:	e28d5020 	add	r5, sp, #32	; 0x20
  4e97e4:	ed8d8a0d 	fsts	s16, [sp, #52]
  4e97e8:	ebfc2bfa 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  4e97ec:	e1a00005 	mov	r0, r5
  4e97f0:	e1a01004 	mov	r1, r4
  4e97f4:	e5943000 	ldr	r3, [r4]
  4e97f8:	e1a0e00f 	mov	lr, pc
  4e97fc:	e593f074 	ldr	pc, [r3, #116]
  4e9800:	e1a00005 	mov	r0, r5
  4e9804:	ed8d8a0a 	fsts	s16, [sp, #40]
  4e9808:	ebfc2bf2 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  4e980c:	ee6e7a0e 	fmuls	s15, s28, s28
  4e9810:	ee4e7aae 	fmacs	s15, s29, s29
  4e9814:	ee4d7aad 	fmacs	s15, s27, s27
  4e9818:	eef57ac0 	fcmpezs	s15
  4e981c:	eef1fa10 	fmstat
  4e9820:	ca0000d3 	bgt	4e9b74 <_ZN10Helicopter12UpdatePhysicEf+0x101c>
  4e9824:	ed9f7af1 	flds	s14, [pc, #964]
  4e9828:	eddd7a09 	flds	s15, [sp, #36]
  4e982c:	ee6e7a27 	fmuls	s15, s28, s15
  4e9830:	eddd6a08 	flds	s13, [sp, #32]
  4e9834:	ee4e7aa6 	fmacs	s15, s29, s13
  4e9838:	eddd6a0a 	flds	s13, [sp, #40]
  4e983c:	ee4d7aa6 	fmacs	s15, s27, s13
  4e9840:	eef57ac0 	fcmpezs	s15
  4e9844:	eddf7aea 	flds	s15, [pc, #936]
  4e9848:	eef1fa10 	fmstat
  4e984c:	4eb17a47 	fnegsmi	s14, s14
  4e9850:	eeb47ae7 	fcmpes	s14, s15
  4e9854:	eef1fa10 	fmstat
  4e9858:	5a000004 	bpl	4e9870 <_ZN10Helicopter12UpdatePhysicEf+0xd18>
  4e985c:	eddf6ae5 	flds	s13, [pc, #916]
  4e9860:	eeb47ae6 	fcmpes	s14, s13
  4e9864:	eef1fa10 	fmstat
  4e9868:	cec76a27 	fdivsgt	s13, s14, s15
  4e986c:	ca00000c 	bgt	4e98a4 <_ZN10Helicopter12UpdatePhysicEf+0xd4c>
  4e9870:	eeb57ac0 	fcmpezs	s14
  4e9874:	eddf7ade 	flds	s15, [pc, #888]
  4e9878:	eef1fa10 	fmstat
  4e987c:	ce377a67 	fsubsgt	s14, s14, s15
  4e9880:	cddf7adc 	fldsgt	s15, [pc, #880]
  4e9884:	de377a27 	faddsle	s14, s14, s15
  4e9888:	cec76a27 	fdivsgt	s13, s14, s15
  4e988c:	dec76a27 	fdivsle	s13, s14, s15
  4e9890:	cef77a00 	fconstsgt	s15, #112
  4e9894:	def77a00 	fconstsle	s15, #112
  4e9898:	ce766aa7 	faddsgt	s13, s13, s15
  4e989c:	de766aa7 	faddsle	s13, s13, s15
  4e98a0:	cef16a66 	fnegsgt	s13, s13
  4e98a4:	e2841e83 	add	r1, r4, #2096	; 0x830
  4e98a8:	ed917a00 	flds	s14, [r1]
  4e98ac:	ee267ac7 	fnmuls	s14, s13, s14
  4e98b0:	eddf7ad1 	flds	s15, [pc, #836]
  4e98b4:	e5945184 	ldr	r5, [r4, #388]
  4e98b8:	e3003000 	movw	r3, #0	; 0x0
  4e98bc:	e1a00004 	mov	r0, r4
  4e98c0:	e3443040 	movt	r3, #16448	; 0x4040
  4e98c4:	e595105c 	ldr	r1, [r5, #92]
  4e98c8:	ed8daa00 	fsts	s20, [sp]
  4e98cc:	ee277a0d 	fmuls	s14, s14, s26
  4e98d0:	ee277a27 	fmuls	s14, s14, s15
  4e98d4:	ee874a27 	fdivs	s8, s14, s15
  4e98d8:	ee142a10 	fmrs	r2, s8
  4e98dc:	eafffe7a 	b	4e92cc <_ZN10Helicopter12UpdatePhysicEf+0x774>
  4e98e0:	e5945184 	ldr	r5, [r4, #388]
  4e98e4:	edd59a16 	flds	s19, [r5, #88]
  4e98e8:	ee69aaa9 	fmuls	s21, s19, s19
  4e98ec:	ed959a15 	flds	s18, [r5, #84]
  4e98f0:	ee49aa09 	fmacs	s21, s18, s18
  4e98f4:	eef17aea 	fsqrts	s15, s21
  4e98f8:	eef47a67 	fcmps	s15, s15
  4e98fc:	eef1fa10 	fmstat
  4e9900:	0a000003 	beq	4e9914 <_ZN10Helicopter12UpdatePhysicEf+0xdbc>
  4e9904:	ee1a0a90 	fmrs	r0, s21
  4e9908:	ebfa1bc6 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  4e990c:	e5945184 	ldr	r5, [r4, #388]
  4e9910:	ee070a90 	fmsr	s15, r0
  4e9914:	ed9f7ab9 	flds	s14, [pc, #740]
  4e9918:	eef47ac7 	fcmpes	s15, s14
  4e991c:	eef1fa10 	fmstat
  4e9920:	5eb77a00 	fconstspl	s14, #112
  4e9924:	5ec77a27 	fdivspl	s15, s14, s15
  4e9928:	5e699aa7 	fmulspl	s19, s19, s15
  4e992c:	5e299a27 	fmulspl	s18, s18, s15
  4e9930:	eafffe12 	b	4e9180 <_ZN10Helicopter12UpdatePhysicEf+0x628>
  4e9934:	e1d530b4 	ldrh	r3, [r5, #4]
  4e9938:	e3130b01 	tst	r3, #1024	; 0x400
  4e993c:	0a0000a6 	beq	4e9bdc <_ZN10Helicopter12UpdatePhysicEf+0x1084>
  4e9940:	eef17a08 	fconsts	s15, #24
  4e9944:	edd52a04 	flds	s5, [r5, #16]
  4e9948:	ed953a12 	flds	s6, [r5, #72]
  4e994c:	edd53a03 	flds	s7, [r5, #12]
  4e9950:	ed954a11 	flds	s8, [r5, #68]
  4e9954:	ed955a18 	flds	s10, [r5, #96]
  4e9958:	edd55a19 	flds	s11, [r5, #100]
  4e995c:	edd54a1a 	flds	s9, [r5, #104]
  4e9960:	ee6a7aa7 	fmuls	s15, s21, s15
  4e9964:	eef06a08 	fconsts	s13, #8
  4e9968:	ee0f8a2c 	fmacs	s16, s30, s25
  4e996c:	ee277aa6 	fmuls	s14, s15, s13
  4e9970:	eddf7aa3 	flds	s15, [pc, #652]
  4e9974:	ee276a27 	fmuls	s12, s14, s15
  4e9978:	ee287a09 	fmuls	s14, s16, s18
  4e997c:	ee687a29 	fmuls	s15, s16, s19
  4e9980:	ee067a09 	fmacs	s14, s12, s18
  4e9984:	ee467a29 	fmacs	s15, s12, s19
  4e9988:	ee1b7a26 	fmscs	s14, s22, s13
  4e998c:	ee5b7ae6 	fnmscs	s15, s23, s13
  4e9990:	ee6d6a07 	fmuls	s13, s26, s14
  4e9994:	ee327ac3 	fsubs	s14, s5, s6
  4e9998:	ee6d7a27 	fmuls	s15, s26, s15
  4e999c:	ee267a87 	fmuls	s14, s13, s14
  4e99a0:	ee336ac4 	fsubs	s12, s7, s8
  4e99a4:	ee177a86 	fmscs	s14, s15, s12
  4e99a8:	ee756a26 	fadds	s13, s10, s13
  4e99ac:	ee347a87 	fadds	s14, s9, s14
  4e99b0:	edc56a18 	fsts	s13, [r5, #96]
  4e99b4:	ee757aa7 	fadds	s15, s11, s15
  4e99b8:	ed857a1a 	fsts	s14, [r5, #104]
  4e99bc:	edc57a19 	fsts	s15, [r5, #100]
  4e99c0:	e5943184 	ldr	r3, [r4, #388]
  4e99c4:	edd37a16 	flds	s15, [r3, #88]
  4e99c8:	ee677aa7 	fmuls	s15, s15, s15
  4e99cc:	ed937a15 	flds	s14, [r3, #84]
  4e99d0:	ee477a07 	fmacs	s15, s14, s14
  4e99d4:	ee2c7a0c 	fmuls	s14, s24, s24
  4e99d8:	eeb47ae7 	fcmpes	s14, s15
  4e99dc:	eef1fa10 	fmstat
  4e99e0:	5afffe0a 	bpl	4e9210 <_ZN10Helicopter12UpdatePhysicEf+0x6b8>
  4e99e4:	e2833054 	add	r3, r3, #84	; 0x54
  4e99e8:	e28d502c 	add	r5, sp, #44	; 0x2c
  4e99ec:	e8930003 	ldm	r3, {r0, r1}
  4e99f0:	e8850003 	stm	r5, {r0, r1}
  4e99f4:	e1a00005 	mov	r0, r5
  4e99f8:	ebfa804b 	bl	389b2c <_ZN6b2Vec29NormalizeEv>
  4e99fc:	eddd7a0b 	flds	s15, [sp, #44]
  4e9a00:	ee277a8c 	fmuls	s14, s15, s24
  4e9a04:	eddd7a0c 	flds	s15, [sp, #48]
  4e9a08:	e5940184 	ldr	r0, [r4, #388]
  4e9a0c:	e1a01005 	mov	r1, r5
  4e9a10:	ee677a8c 	fmuls	s15, s15, s24
  4e9a14:	ed8d7a0b 	fsts	s14, [sp, #44]
  4e9a18:	edcd7a0c 	fsts	s15, [sp, #48]
  4e9a1c:	ebfcd556 	bl	41ef7c <_ZN6b2Body17SetLinearVelocityERK6b2Vec2>
  4e9a20:	eafffdfa 	b	4e9210 <_ZN10Helicopter12UpdatePhysicEf+0x6b8>
  4e9a24:	e28d502c 	add	r5, sp, #44	; 0x2c
  4e9a28:	e5943000 	ldr	r3, [r4]
  4e9a2c:	e1a01004 	mov	r1, r4
  4e9a30:	e1a00005 	mov	r0, r5
  4e9a34:	e1a0e00f 	mov	lr, pc
  4e9a38:	e593f06c 	ldr	pc, [r3, #108]
  4e9a3c:	e1a01005 	mov	r1, r5
  4e9a40:	e594002c 	ldr	r0, [r4, #44]
  4e9a44:	ebfbb6a2 	bl	3d74d4 <_ZN16PhysicAttributes14GetWaterHeightERKN6glitch4core8vector3dIfEE>
  4e9a48:	e5943000 	ldr	r3, [r4]
  4e9a4c:	e1a01004 	mov	r1, r4
  4e9a50:	ee080a10 	fmsr	s16, r0
  4e9a54:	e28d0074 	add	r0, sp, #116	; 0x74
  4e9a58:	e1a0e00f 	mov	lr, pc
  4e9a5c:	e593f06c 	ldr	pc, [r3, #108]
  4e9a60:	eddd7a0d 	flds	s15, [sp, #52]
  4e9a64:	eeb48ae7 	fcmpes	s16, s15
  4e9a68:	ed9d7a1f 	flds	s14, [sp, #124]
  4e9a6c:	eef1fa10 	fmstat
  4e9a70:	dafffc4b 	ble	4e8ba4 <_ZN10Helicopter12UpdatePhysicEf+0x4c>
  4e9a74:	ee378a48 	fsubs	s16, s14, s16
  4e9a78:	eddf7a62 	flds	s15, [pc, #392]
  4e9a7c:	e3a07001 	mov	r7, #1	; 0x1
  4e9a80:	e5c474f4 	strb	r7, [r4, #1268]
  4e9a84:	eeb48ae7 	fcmpes	s16, s15
  4e9a88:	eef1fa10 	fmstat
  4e9a8c:	5a00005f 	bpl	4e9c10 <_ZN10Helicopter12UpdatePhysicEf+0x10b8>
  4e9a90:	e5943838 	ldr	r3, [r4, #2104]
  4e9a94:	e2433001 	sub	r3, r3, #1	; 0x1
  4e9a98:	e1530007 	cmp	r3, r7
  4e9a9c:	93a03003 	movls	r3, #3	; 0x3
  4e9aa0:	95843838 	strls	r3, [r4, #2104]
  4e9aa4:	eddf7a58 	flds	s15, [pc, #352]
  4e9aa8:	eeb48ae7 	fcmpes	s16, s15
  4e9aac:	eef1fa10 	fmstat
  4e9ab0:	5e88da27 	fdivspl	s26, s16, s15
  4e9ab4:	4eb7da00 	fconstsmi	s26, #112
  4e9ab8:	eef77a00 	fconsts	s15, #112
  4e9abc:	ee37dacd 	fsubs	s26, s15, s26
  4e9ac0:	ee2cca0d 	fmuls	s24, s24, s26
  4e9ac4:	eafffc38 	b	4e8bac <_ZN10Helicopter12UpdatePhysicEf+0x54>
  4e9ac8:	e5943184 	ldr	r3, [r4, #388]
  4e9acc:	e5932000 	ldr	r2, [r3]
  4e9ad0:	e3520000 	cmp	r2, #0	; 0x0
  4e9ad4:	1d838a17 	fstsne	s16, [r3, #92]
  4e9ad8:	eafffe05 	b	4e92f4 <_ZN10Helicopter12UpdatePhysicEf+0x79c>
  4e9adc:	e28d002c 	add	r0, sp, #44	; 0x2c
  4e9ae0:	ebfc2b3c 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  4e9ae4:	eddd6a0b 	flds	s13, [sp, #44]
  4e9ae8:	eddd7a0c 	flds	s15, [sp, #48]
  4e9aec:	ee467a88 	fmacs	s15, s13, s16
  4e9af0:	eddd6a0d 	flds	s13, [sp, #52]
  4e9af4:	ee467a88 	fmacs	s15, s13, s16
  4e9af8:	eeb77a00 	fconsts	s14, #112
  4e9afc:	eef47ac7 	fcmpes	s15, s14
  4e9b00:	eef1fa10 	fmstat
  4e9b04:	cef07a47 	fcpysgt	s15, s14
  4e9b08:	ca000003 	bgt	4e9b1c <_ZN10Helicopter12UpdatePhysicEf+0xfc4>
  4e9b0c:	eebf7a00 	fconsts	s14, #240
  4e9b10:	eef47a47 	fcmps	s15, s14
  4e9b14:	eef1fa10 	fmstat
  4e9b18:	4ef07a47 	fcpysmi	s15, s14
  4e9b1c:	eeb74ae7 	fcvtds	d4, s15
  4e9b20:	ec510b14 	vmov	r0, r1, d4
  4e9b24:	ebfa1d0a 	bl	370f54 <_ZN3glf11GlobalsBaseD1Ev-0x5f4>
  4e9b28:	eddd6a0c 	flds	s13, [sp, #48]
  4e9b2c:	eddd7a0b 	flds	s15, [sp, #44]
  4e9b30:	ed9f7a2e 	flds	s14, [pc, #184]
  4e9b34:	ee467a87 	fmacs	s15, s13, s14
  4e9b38:	eddd6a0d 	flds	s13, [sp, #52]
  4e9b3c:	ee467a87 	fmacs	s15, s13, s14
  4e9b40:	ec410b15 	vmov	d5, r0, r1
  4e9b44:	eeb77bc5 	fcvtsd	s14, d5
  4e9b48:	eef57ac0 	fcmpezs	s15
  4e9b4c:	ee171a10 	fmrs	r1, s14
  4e9b50:	e584182c 	str	r1, [r4, #2092]
  4e9b54:	eef1fa10 	fmstat
  4e9b58:	4eb17a47 	fnegsmi	s14, s14
  4e9b5c:	4e173a10 	fmrsmi	r3, s14
  4e9b60:	4584382c 	strmi	r3, [r4, #2092]
  4e9b64:	eafffc38 	b	4e8c4c <_ZN10Helicopter12UpdatePhysicEf+0xf4>
  4e9b68:	e1a00005 	mov	r0, r5
  4e9b6c:	eb00ccb5 	bl	51ce48 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x1f8c>
  4e9b70:	eafffdde 	b	4e92f0 <_ZN10Helicopter12UpdatePhysicEf+0x798>
  4e9b74:	eeb77a00 	fconsts	s14, #112
  4e9b78:	eef4da47 	fcmps	s27, s14
  4e9b7c:	eef1fa10 	fmstat
  4e9b80:	0affff27 	beq	4e9824 <_ZN10Helicopter12UpdatePhysicEf+0xccc>
  4e9b84:	eddd7a0c 	flds	s15, [sp, #48]
  4e9b88:	ee6e7a27 	fmuls	s15, s28, s15
  4e9b8c:	eddd6a0b 	flds	s13, [sp, #44]
  4e9b90:	ee4e7aa6 	fmacs	s15, s29, s13
  4e9b94:	eddd6a0d 	flds	s13, [sp, #52]
  4e9b98:	ee4d7aa6 	fmacs	s15, s27, s13
  4e9b9c:	eef47ac7 	fcmpes	s15, s14
  4e9ba0:	eef1fa10 	fmstat
  4e9ba4:	cef07a47 	fcpysgt	s15, s14
  4e9ba8:	ca000003 	bgt	4e9bbc <_ZN10Helicopter12UpdatePhysicEf+0x1064>
  4e9bac:	eebf7a00 	fconsts	s14, #240
  4e9bb0:	eef47a47 	fcmps	s15, s14
  4e9bb4:	eef1fa10 	fmstat
  4e9bb8:	4ef07a47 	fcpysmi	s15, s14
  4e9bbc:	eeb74ae7 	fcvtds	d4, s15
  4e9bc0:	ec510b14 	vmov	r0, r1, d4
  4e9bc4:	ebfa1ce2 	bl	370f54 <_ZN3glf11GlobalsBaseD1Ev-0x5f4>
  4e9bc8:	ec410b15 	vmov	d5, r0, r1
  4e9bcc:	eeb77bc5 	fcvtsd	s14, d5
  4e9bd0:	eaffff14 	b	4e9828 <_ZN10Helicopter12UpdatePhysicEf+0xcd0>
  4e9bd4:	eef67a08 	fconsts	s15, #104
  4e9bd8:	eafffd0f 	b	4e901c <_ZN10Helicopter12UpdatePhysicEf+0x4c4>
  4e9bdc:	e1a00005 	mov	r0, r5
  4e9be0:	eb00cc98 	bl	51ce48 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x1f8c>
  4e9be4:	eaffff55 	b	4e9940 <_ZN10Helicopter12UpdatePhysicEf+0xde8>
  4e9be8:	ed9f8a00 	flds	s16, [pc]
  4e9bec:	eafffd71 	b	4e91b8 <_ZN10Helicopter12UpdatePhysicEf+0x660>
  4e9bf0:	00000000 	.word	0x00000000
  4e9bf4:	3fc90fdb 	.word	0x3fc90fdb
  4e9bf8:	bfc90fdb 	.word	0xbfc90fdb
  4e9bfc:	42c80000 	.word	0x42c80000
  4e9c00:	34000000 	.word	0x34000000
  4e9c04:	3ee66666 	.word	0x3ee66666
  4e9c08:	c2160000 	.word	0xc2160000
  4e9c0c:	c3160000 	.word	0xc3160000
  4e9c10:	e5943838 	ldr	r3, [r4, #2104]
  4e9c14:	e2433001 	sub	r3, r3, #1	; 0x1
  4e9c18:	e3530001 	cmp	r3, #1	; 0x1
  4e9c1c:	9a00000b 	bls	4e9c50 <_ZN10Helicopter12UpdatePhysicEf+0x10f8>
  4e9c20:	e59437d0 	ldr	r3, [r4, #2000]
  4e9c24:	e3530000 	cmp	r3, #0	; 0x0
  4e9c28:	da000008 	ble	4e9c50 <_ZN10Helicopter12UpdatePhysicEf+0x10f8>
  4e9c2c:	e59437dc 	ldr	r3, [r4, #2012]
  4e9c30:	e5933000 	ldr	r3, [r3]
  4e9c34:	e3530000 	cmp	r3, #0	; 0x0
  4e9c38:	0a000004 	beq	4e9c50 <_ZN10Helicopter12UpdatePhysicEf+0x10f8>
  4e9c3c:	e5d436d0 	ldrb	r3, [r4, #1744]
  4e9c40:	e3530000 	cmp	r3, #0	; 0x0
  4e9c44:	05847838 	streq	r7, [r4, #2104]
  4e9c48:	01a07003 	moveq	r7, r3
  4e9c4c:	0affff94 	beq	4e9aa4 <_ZN10Helicopter12UpdatePhysicEf+0xf4c>
  4e9c50:	e3a07000 	mov	r7, #0	; 0x0
  4e9c54:	eaffff92 	b	4e9aa4 <_ZN10Helicopter12UpdatePhysicEf+0xf4c>
