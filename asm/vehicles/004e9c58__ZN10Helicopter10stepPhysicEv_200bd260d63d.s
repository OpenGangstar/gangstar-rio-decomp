/* _ZN10Helicopter10stepPhysicEv
 * Helicopter::stepPhysic()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4574
 * Address: 0x004e9c58  Size: 0x67c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Helicopter; source candidate from embedded path
 * Source file candidate: Helicopter.cpp
 * Section: .text
 * Alias symbol indices: 4574
 * Status: analysis listing
 */

004e9c58 <_ZN10Helicopter10stepPhysicEv>:
  4e9c58:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  4e9c5c:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  4e9c60:	e5903024 	ldr	r3, [r0, #36]
  4e9c64:	e24dd074 	sub	sp, sp, #116	; 0x74
  4e9c68:	e1a04000 	mov	r4, r0
  4e9c6c:	e3530000 	cmp	r3, #0	; 0x0
  4e9c70:	0a000165 	beq	4ea20c <_ZN10Helicopter10stepPhysicEv+0x5b4>
  4e9c74:	e1a00003 	mov	r0, r3
  4e9c78:	e5933000 	ldr	r3, [r3]
  4e9c7c:	e1a0e00f 	mov	lr, pc
  4e9c80:	e593f050 	ldr	pc, [r3, #80]
  4e9c84:	ed946a5f 	flds	s12, [r4, #380]
  4e9c88:	edd46a5e 	flds	s13, [r4, #376]
  4e9c8c:	ed947a60 	flds	s14, [r4, #384]
  4e9c90:	e59432e0 	ldr	r3, [r4, #736]
  4e9c94:	edd44ab7 	flds	s9, [r4, #732]
  4e9c98:	e5942184 	ldr	r2, [r4, #388]
  4e9c9c:	eddf5ad5 	flds	s11, [pc, #852]
  4e9ca0:	e5d414f4 	ldrb	r1, [r4, #1268]
  4e9ca4:	e3510000 	cmp	r1, #0	; 0x0
  4e9ca8:	edd07a04 	flds	s15, [r0, #16]
  4e9cac:	ee667a27 	fmuls	s15, s12, s15
  4e9cb0:	ed904a00 	flds	s8, [r0]
  4e9cb4:	ed905a08 	flds	s10, [r0, #32]
  4e9cb8:	ee467a84 	fmacs	s15, s13, s8
  4e9cbc:	ee477a05 	fmacs	s15, s14, s10
  4e9cc0:	edc47a45 	fsts	s15, [r4, #276]
  4e9cc4:	edd07a05 	flds	s15, [r0, #20]
  4e9cc8:	ee667a27 	fmuls	s15, s12, s15
  4e9ccc:	ed904a01 	flds	s8, [r0, #4]
  4e9cd0:	ed905a09 	flds	s10, [r0, #36]
  4e9cd4:	ee467a84 	fmacs	s15, s13, s8
  4e9cd8:	ee477a05 	fmacs	s15, s14, s10
  4e9cdc:	edc47a46 	fsts	s15, [r4, #280]
  4e9ce0:	edd07a06 	flds	s15, [r0, #24]
  4e9ce4:	ee667a27 	fmuls	s15, s12, s15
  4e9ce8:	ed905a02 	flds	s10, [r0, #8]
  4e9cec:	ed906a0a 	flds	s12, [r0, #40]
  4e9cf0:	ee467a85 	fmacs	s15, s13, s10
  4e9cf4:	ee477a06 	fmacs	s15, s14, s12
  4e9cf8:	edc47a47 	fsts	s15, [r4, #284]
  4e9cfc:	ed937a19 	flds	s14, [r3, #100]
  4e9d00:	ed935a05 	flds	s10, [r3, #20]
  4e9d04:	ee355a07 	fadds	s10, s10, s14
  4e9d08:	ed934a2d 	flds	s8, [r3, #180]
  4e9d0c:	edd36a41 	flds	s13, [r3, #260]
  4e9d10:	ed926a03 	flds	s12, [r2, #12]
  4e9d14:	ed927a04 	flds	s14, [r2, #16]
  4e9d18:	ee355a04 	fadds	s10, s10, s8
  4e9d1c:	ee355a26 	fadds	s10, s10, s13
  4e9d20:	eef86ae4 	fsitos	s13, s9
  4e9d24:	eec56a26 	fdivs	s13, s10, s13
  4e9d28:	ee266a25 	fmuls	s12, s12, s11
  4e9d2c:	ee277a25 	fmuls	s14, s14, s11
  4e9d30:	ed8d6a19 	fsts	s12, [sp, #100]
  4e9d34:	ee767ae7 	fsubs	s15, s13, s15
  4e9d38:	ed8d7a1a 	fsts	s14, [sp, #104]
  4e9d3c:	edcd7a1b 	fsts	s15, [sp, #108]
  4e9d40:	0a0000c2 	beq	4ea050 <_ZN10Helicopter10stepPhysicEv+0x3f8>
  4e9d44:	eef67a00 	fconsts	s15, #96
  4e9d48:	edd32a05 	flds	s5, [r3, #20]
  4e9d4c:	edd31a03 	flds	s3, [r3, #12]
  4e9d50:	ed932a04 	flds	s4, [r3, #16]
  4e9d54:	e28320a0 	add	r2, r3, #160	; 0xa0
  4e9d58:	ed926a05 	flds	s12, [r2, #20]
  4e9d5c:	edd26a03 	flds	s13, [r2, #12]
  4e9d60:	ed927a04 	flds	s14, [r2, #16]
  4e9d64:	e2832050 	add	r2, r3, #80	; 0x50
  4e9d68:	e28330f0 	add	r3, r3, #240	; 0xf0
  4e9d6c:	ed924a05 	flds	s8, [r2, #20]
  4e9d70:	ed923a03 	flds	s6, [r2, #12]
  4e9d74:	edd23a04 	flds	s7, [r2, #16]
  4e9d78:	edd34a05 	flds	s9, [r3, #20]
  4e9d7c:	ed935a03 	flds	s10, [r3, #12]
  4e9d80:	edd35a04 	flds	s11, [r3, #16]
  4e9d84:	e28d0058 	add	r0, sp, #88	; 0x58
  4e9d88:	ee716aa6 	fadds	s13, s3, s13
  4e9d8c:	ee327a07 	fadds	s14, s4, s14
  4e9d90:	ee326a86 	fadds	s12, s5, s12
  4e9d94:	ee666aa7 	fmuls	s13, s13, s15
  4e9d98:	ee277a27 	fmuls	s14, s14, s15
  4e9d9c:	ee266a27 	fmuls	s12, s12, s15
  4e9da0:	ee335a05 	fadds	s10, s6, s10
  4e9da4:	ee735aa5 	fadds	s11, s7, s11
  4e9da8:	ee744a24 	fadds	s9, s8, s9
  4e9dac:	ee556a27 	fmscs	s13, s10, s15
  4e9db0:	ee146aa7 	fmscs	s12, s9, s15
  4e9db4:	edcd6a16 	fsts	s13, [sp, #88]
  4e9db8:	ee157aa7 	fmscs	s14, s11, s15
  4e9dbc:	ed8d6a18 	fsts	s12, [sp, #96]
  4e9dc0:	ed8d7a17 	fsts	s14, [sp, #92]
  4e9dc4:	ebfc2a83 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  4e9dc8:	e28d004c 	add	r0, sp, #76	; 0x4c
  4e9dcc:	eddf7a9d 	flds	s15, [pc, #628]
  4e9dd0:	edcd7a15 	fsts	s15, [sp, #84]
  4e9dd4:	eddd7a16 	flds	s15, [sp, #88]
  4e9dd8:	edcd7a13 	fsts	s15, [sp, #76]
  4e9ddc:	eddd7a17 	flds	s15, [sp, #92]
  4e9de0:	edcd7a14 	fsts	s15, [sp, #80]
  4e9de4:	ebfc2a7b 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  4e9de8:	eddd6a14 	flds	s13, [sp, #80]
  4e9dec:	eddd7a17 	flds	s15, [sp, #92]
  4e9df0:	ee667aa7 	fmuls	s15, s13, s15
  4e9df4:	ed9d6a13 	flds	s12, [sp, #76]
  4e9df8:	eddd6a16 	flds	s13, [sp, #88]
  4e9dfc:	ee467a26 	fmacs	s15, s12, s13
  4e9e00:	eddd6a18 	flds	s13, [sp, #96]
  4e9e04:	ed9d6a15 	flds	s12, [sp, #84]
  4e9e08:	ee467a26 	fmacs	s15, s12, s13
  4e9e0c:	eeb77a00 	fconsts	s14, #112
  4e9e10:	eef47ac7 	fcmpes	s15, s14
  4e9e14:	eef1fa10 	fmstat
  4e9e18:	cef07a47 	fcpysgt	s15, s14
  4e9e1c:	da0000c4 	ble	4ea134 <_ZN10Helicopter10stepPhysicEv+0x4dc>
  4e9e20:	ee170a90 	fmrs	r0, s15
  4e9e24:	ed9f8a87 	flds	s16, [pc, #540]
  4e9e28:	ebfa1b29 	bl	370ad4 <_ZN3glf11GlobalsBaseD1Ev-0xa74>
  4e9e2c:	eddd7a17 	flds	s15, [sp, #92]
  4e9e30:	ee677a88 	fmuls	s15, s15, s16
  4e9e34:	eddd6a16 	flds	s13, [sp, #88]
  4e9e38:	ee467a88 	fmacs	s15, s13, s16
  4e9e3c:	eddd6a18 	flds	s13, [sp, #96]
  4e9e40:	ee070a10 	fmsr	s14, r0
  4e9e44:	ee777aa6 	fadds	s15, s15, s13
  4e9e48:	eef47ac8 	fcmpes	s15, s16
  4e9e4c:	eef1fa10 	fmstat
  4e9e50:	4eb17a47 	fnegsmi	s14, s14
  4e9e54:	edd47ab6 	flds	s15, [r4, #728]
  4e9e58:	eeb66a08 	fconsts	s12, #104
  4e9e5c:	e2843e81 	add	r3, r4, #2064	; 0x810
  4e9e60:	e28d5024 	add	r5, sp, #36	; 0x24
  4e9e64:	e283300c 	add	r3, r3, #12	; 0xc
  4e9e68:	edd36a00 	flds	s13, [r3]
  4e9e6c:	eddf8a75 	flds	s17, [pc, #468]
  4e9e70:	e1a00005 	mov	r0, r5
  4e9e74:	ee183a90 	fmrs	r3, s17
  4e9e78:	ed9f9a5f 	flds	s18, [pc, #380]
  4e9e7c:	ee775a67 	fsubs	s11, s14, s15
  4e9e80:	ed947ab5 	flds	s14, [r4, #724]
  4e9e84:	ee388a47 	fsubs	s16, s16, s14
  4e9e88:	eec55a86 	fdivs	s11, s11, s12
  4e9e8c:	ee886a06 	fdivs	s12, s16, s12
  4e9e90:	ee457aa6 	fmacs	s15, s11, s13
  4e9e94:	ee067a26 	fmacs	s14, s12, s13
  4e9e98:	ee172a90 	fmrs	r2, s15
  4e9e9c:	edc47ab6 	fsts	s15, [r4, #728]
  4e9ea0:	ee171a10 	fmrs	r1, s14
  4e9ea4:	ed847ab5 	fsts	s14, [r4, #724]
  4e9ea8:	ebfee388 	bl	4a2cd0 <_ZN6glitch4core10quaternion3setEfff>
  4e9eac:	eef77a00 	fconsts	s15, #112
  4e9eb0:	edcd8a05 	fsts	s17, [sp, #20]
  4e9eb4:	edcd8a06 	fsts	s17, [sp, #24]
  4e9eb8:	edcd8a07 	fsts	s17, [sp, #28]
  4e9ebc:	e5943184 	ldr	r3, [r4, #388]
  4e9ec0:	e1a00004 	mov	r0, r4
  4e9ec4:	edcd7a08 	fsts	s15, [sp, #32]
  4e9ec8:	eddf7a4c 	flds	s15, [pc, #304]
  4e9ecc:	ed937a14 	flds	s14, [r3, #80]
  4e9ed0:	ee677a27 	fmuls	s15, s14, s15
  4e9ed4:	ee276a89 	fmuls	s12, s15, s18
  4e9ed8:	edc47ab4 	fsts	s15, [r4, #720]
  4e9edc:	ee161a10 	fmrs	r1, s12
  4e9ee0:	eb04e8f6 	bl	6242c0 <_ZN7Vehicle7_setYawEf>
  4e9ee4:	edd47ab4 	flds	s15, [r4, #720]
  4e9ee8:	ee277a89 	fmuls	s14, s15, s18
  4e9eec:	eef67a00 	fconsts	s15, #96
  4e9ef0:	ee278a27 	fmuls	s16, s14, s15
  4e9ef4:	ee180a10 	fmrs	r0, s16
  4e9ef8:	ebfa1cd2 	bl	371248 <_ZN3glf11GlobalsBaseD1Ev-0x300>
  4e9efc:	ee090a10 	fmsr	s18, r0
  4e9f00:	ee180a10 	fmrs	r0, s16
  4e9f04:	ebfa1be2 	bl	370e94 <_ZN3glf11GlobalsBaseD1Ev-0x6b4>
  4e9f08:	ee298a28 	fmuls	s16, s18, s17
  4e9f0c:	e2843d23 	add	r3, r4, #2240	; 0x8c0
  4e9f10:	e283300c 	add	r3, r3, #12	; 0xc
  4e9f14:	edd37a00 	flds	s15, [r3]
  4e9f18:	ed8d9a07 	fsts	s18, [sp, #28]
  4e9f1c:	eef47a68 	fcmps	s15, s17
  4e9f20:	ed8d8a06 	fsts	s16, [sp, #24]
  4e9f24:	ed8d8a05 	fsts	s16, [sp, #20]
  4e9f28:	eef1fa10 	fmstat
  4e9f2c:	e58d0020 	str	r0, [sp, #32]
  4e9f30:	0a000084 	beq	4ea148 <_ZN10Helicopter10stepPhysicEv+0x4f0>
  4e9f34:	e59437d0 	ldr	r3, [r4, #2000]
  4e9f38:	e3530000 	cmp	r3, #0	; 0x0
  4e9f3c:	da000006 	ble	4e9f5c <_ZN10Helicopter10stepPhysicEv+0x304>
  4e9f40:	e59437dc 	ldr	r3, [r4, #2012]
  4e9f44:	e5930000 	ldr	r0, [r3]
  4e9f48:	e59f30b4 	ldr	r3, [pc, #180]	; 4ea004 <_ZN10Helicopter10stepPhysicEv+0x3ac>
  4e9f4c:	e79f3003 	ldr	r3, [pc, r3]
  4e9f50:	e5933000 	ldr	r3, [r3]
  4e9f54:	e1500003 	cmp	r0, r3
  4e9f58:	0a000095 	beq	4ea1b4 <_ZN10Helicopter10stepPhysicEv+0x55c>
  4e9f5c:	ed9d7a1a 	flds	s14, [sp, #104]
  4e9f60:	eddd7a1b 	flds	s15, [sp, #108]
  4e9f64:	eddd6a19 	flds	s13, [sp, #100]
  4e9f68:	e28d0040 	add	r0, sp, #64	; 0x40
  4e9f6c:	ee163a90 	fmrs	r3, s13
  4e9f70:	e1a01004 	mov	r1, r4
  4e9f74:	e58435bc 	str	r3, [r4, #1468]
  4e9f78:	ee173a10 	fmrs	r3, s14
  4e9f7c:	e58435c0 	str	r3, [r4, #1472]
  4e9f80:	ee173a90 	fmrs	r3, s15
  4e9f84:	e58435c4 	str	r3, [r4, #1476]
  4e9f88:	e5943000 	ldr	r3, [r4]
  4e9f8c:	e5945184 	ldr	r5, [r4, #388]
  4e9f90:	e1a0e00f 	mov	lr, pc
  4e9f94:	e593f06c 	ldr	pc, [r3, #108]
  4e9f98:	e5943024 	ldr	r3, [r4, #36]
  4e9f9c:	eddf7a15 	flds	s15, [pc, #84]
  4e9fa0:	ed9d7a12 	flds	s14, [sp, #72]
  4e9fa4:	ee878a27 	fdivs	s16, s14, s15
  4e9fa8:	e3530000 	cmp	r3, #0	; 0x0
  4e9fac:	0a0000a0 	beq	4ea234 <_ZN10Helicopter10stepPhysicEv+0x5dc>
  4e9fb0:	e1a00003 	mov	r0, r3
  4e9fb4:	e5933000 	ldr	r3, [r3]
  4e9fb8:	e1a0e00f 	mov	lr, pc
  4e9fbc:	e593f050 	ldr	pc, [r3, #80]
  4e9fc0:	ee181a10 	fmrs	r1, s16
  4e9fc4:	e28d2034 	add	r2, sp, #52	; 0x34
  4e9fc8:	e1a03000 	mov	r3, r0
  4e9fcc:	e1a00005 	mov	r0, r5
  4e9fd0:	edd36a08 	flds	s13, [r3, #32]
  4e9fd4:	ed937a09 	flds	s14, [r3, #36]
  4e9fd8:	edd37a0a 	flds	s15, [r3, #40]
  4e9fdc:	edcd6a0d 	fsts	s13, [sp, #52]
  4e9fe0:	ed8d7a0e 	fsts	s14, [sp, #56]
  4e9fe4:	edcd7a0f 	fsts	s15, [sp, #60]
  4e9fe8:	eb11ffbe 	bl	969ee8 <_ZN6b2Body13SetTransformZEfPKf>
  4e9fec:	e28dd074 	add	sp, sp, #116	; 0x74
  4e9ff0:	ecbd8b04 	vldmia	sp!, {d8-d9}
  4e9ff4:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  4e9ff8:	42c80000 	.word	0x42c80000
  4e9ffc:	3c8efa35 	.word	0x3c8efa35
  4ea000:	42652ee0 	.word	0x42652ee0
  4ea004:	0099eca0 	.word	0x0099eca0
  4ea008:	0083fb78 	.word	0x0083fb78
  4ea00c:	0085a860 	.word	0x0085a860
  4ea010:	0083fbac 	.word	0x0083fbac
  4ea014:	0083fb50 	.word	0x0083fb50
  4ea018:	0085a838 	.word	0x0085a838
  4ea01c:	0083fb84 	.word	0x0083fb84
  4ea020:	0083fb28 	.word	0x0083fb28
  4ea024:	0085a810 	.word	0x0085a810
  4ea028:	0083fb5c 	.word	0x0083fb5c
  4ea02c:	0083fb00 	.word	0x0083fb00
  4ea030:	0085a7e8 	.word	0x0085a7e8
  4ea034:	0083fb34 	.word	0x0083fb34
  4ea038:	0083fad8 	.word	0x0083fad8
  4ea03c:	0085a7c0 	.word	0x0085a7c0
  4ea040:	0083fb0c 	.word	0x0083fb0c
  4ea044:	3f1c61aa 	.word	0x3f1c61aa
  4ea048:	00000000 	.word	0x00000000
  4ea04c:	3fc90fdb 	.word	0x3fc90fdb
  4ea050:	e28d504c 	add	r5, sp, #76	; 0x4c
  4ea054:	e2843e83 	add	r3, r4, #2096	; 0x830
  4ea058:	e1a00005 	mov	r0, r5
  4ea05c:	ed937a00 	flds	s14, [r3]
  4ea060:	e1a01004 	mov	r1, r4
  4ea064:	e5943000 	ldr	r3, [r4]
  4ea068:	ed5f7a0b 	flds	s15, [pc, #-44]
  4ea06c:	ee678a27 	fmuls	s17, s14, s15
  4ea070:	e1a0e00f 	mov	lr, pc
  4ea074:	e593f078 	ldr	pc, [r3, #120]
  4ea078:	e1a00005 	mov	r0, r5
  4ea07c:	ed1f8a0f 	flds	s16, [pc, #-60]
  4ea080:	ed8d8a15 	fsts	s16, [sp, #84]
  4ea084:	ebfc29d3 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  4ea088:	ed9d7a13 	flds	s14, [sp, #76]
  4ea08c:	eddd7a14 	flds	s15, [sp, #80]
  4ea090:	ee477a08 	fmacs	s15, s14, s16
  4ea094:	ed9d7a15 	flds	s14, [sp, #84]
  4ea098:	ee477a08 	fmacs	s15, s14, s16
  4ea09c:	eeb77a00 	fconsts	s14, #112
  4ea0a0:	eef47ac7 	fcmpes	s15, s14
  4ea0a4:	eef1fa10 	fmstat
  4ea0a8:	cef07a47 	fcpysgt	s15, s14
  4ea0ac:	ca000003 	bgt	4ea0c0 <_ZN10Helicopter10stepPhysicEv+0x468>
  4ea0b0:	eebf7a00 	fconsts	s14, #240
  4ea0b4:	eef47a47 	fcmps	s15, s14
  4ea0b8:	eef1fa10 	fmstat
  4ea0bc:	4ef07a47 	fcpysmi	s15, s14
  4ea0c0:	eeb76ae7 	fcvtds	d6, s15
  4ea0c4:	ec510b16 	vmov	r0, r1, d6
  4ea0c8:	ebfa1ba1 	bl	370f54 <_ZN3glf11GlobalsBaseD1Ev-0x5f4>
  4ea0cc:	ed1f7a23 	flds	s14, [pc, #-140]
  4ea0d0:	eddd6a14 	flds	s13, [sp, #80]
  4ea0d4:	eddd7a13 	flds	s15, [sp, #76]
  4ea0d8:	ee467a87 	fmacs	s15, s13, s14
  4ea0dc:	eddd6a15 	flds	s13, [sp, #84]
  4ea0e0:	e2843e82 	add	r3, r4, #2080	; 0x820
  4ea0e4:	e283300c 	add	r3, r3, #12	; 0xc
  4ea0e8:	ed939a00 	flds	s18, [r3]
  4ea0ec:	ee467a87 	fmacs	s15, s13, s14
  4ea0f0:	ec410b16 	vmov	d6, r0, r1
  4ea0f4:	eef47ac7 	fcmpes	s15, s14
  4ea0f8:	ed1f7a2d 	flds	s14, [pc, #-180]
  4ea0fc:	eef77bc6 	fcvtsd	s15, d6
  4ea100:	eef1fa10 	fmstat
  4ea104:	4ef17a67 	fnegsmi	s15, s15
  4ea108:	ee379ac9 	fsubs	s18, s15, s18
  4ea10c:	ee399a07 	fadds	s18, s18, s14
  4ea110:	ee190a10 	fmrs	r0, s18
  4ea114:	ebfa1c4b 	bl	371248 <_ZN3glf11GlobalsBaseD1Ev-0x300>
  4ea118:	ee060a10 	fmsr	s12, r0
  4ea11c:	ee190a10 	fmrs	r0, s18
  4ea120:	ee268a28 	fmuls	s16, s12, s17
  4ea124:	ebfa1b5a 	bl	370e94 <_ZN3glf11GlobalsBaseD1Ev-0x6b4>
  4ea128:	ee060a90 	fmsr	s13, r0
  4ea12c:	ee267aa8 	fmuls	s14, s13, s17
  4ea130:	eaffff47 	b	4e9e54 <_ZN10Helicopter10stepPhysicEv+0x1fc>
  4ea134:	eebf7a00 	fconsts	s14, #240
  4ea138:	eef47a47 	fcmps	s15, s14
  4ea13c:	eef1fa10 	fmstat
  4ea140:	4ef07a47 	fcpysmi	s15, s14
  4ea144:	eaffff35 	b	4e9e20 <_ZN10Helicopter10stepPhysicEv+0x1c8>
  4ea148:	e5946024 	ldr	r6, [r4, #36]
  4ea14c:	e3560000 	cmp	r6, #0	; 0x0
  4ea150:	0a00004b 	beq	4ea284 <_ZN10Helicopter10stepPhysicEv+0x62c>
  4ea154:	e5963000 	ldr	r3, [r6]
  4ea158:	e28d7004 	add	r7, sp, #4	; 0x4
  4ea15c:	e1a01005 	mov	r1, r5
  4ea160:	e28d2014 	add	r2, sp, #20	; 0x14
  4ea164:	e1a00007 	mov	r0, r7
  4ea168:	e59350a0 	ldr	r5, [r3, #160]
  4ea16c:	ebfee3e8 	bl	4a3114 <_ZNK6glitch4core10quaternionmlERKS1_>
  4ea170:	e1a00006 	mov	r0, r6
  4ea174:	e1a01007 	mov	r1, r7
  4ea178:	e12fff35 	blx	r5
  4ea17c:	e5943024 	ldr	r3, [r4, #36]
  4ea180:	e3530000 	cmp	r3, #0	; 0x0
  4ea184:	0a000048 	beq	4ea2ac <_ZN10Helicopter10stepPhysicEv+0x654>
  4ea188:	e1a00003 	mov	r0, r3
  4ea18c:	e28d1064 	add	r1, sp, #100	; 0x64
  4ea190:	e5933000 	ldr	r3, [r3]
  4ea194:	e1a0e00f 	mov	lr, pc
  4ea198:	e593f0a8 	ldr	pc, [r3, #168]
  4ea19c:	e5940024 	ldr	r0, [r4, #36]
  4ea1a0:	e3500000 	cmp	r0, #0	; 0x0
  4ea1a4:	0a00002c 	beq	4ea25c <_ZN10Helicopter10stepPhysicEv+0x604>
  4ea1a8:	e3a01000 	mov	r1, #0	; 0x0
  4ea1ac:	eb06bad3 	bl	698d00 <_ZN6glitch5scene10ISceneNode22updateAbsolutePositionEb>
  4ea1b0:	eaffff5f 	b	4e9f34 <_ZN10Helicopter10stepPhysicEv+0x2dc>
  4ea1b4:	e2843d17 	add	r3, r4, #1472	; 0x5c0
  4ea1b8:	ed9d7a1a 	flds	s14, [sp, #104]
  4ea1bc:	edd37a00 	flds	s15, [r3]
  4ea1c0:	ee777a67 	fsubs	s15, s14, s15
  4ea1c4:	e2843e5b 	add	r3, r4, #1456	; 0x5b0
  4ea1c8:	ed9d6a19 	flds	s12, [sp, #100]
  4ea1cc:	e283300c 	add	r3, r3, #12	; 0xc
  4ea1d0:	edd36a00 	flds	s13, [r3]
  4ea1d4:	e2843d17 	add	r3, r4, #1472	; 0x5c0
  4ea1d8:	e3a02002 	mov	r2, #2	; 0x2
  4ea1dc:	e2833004 	add	r3, r3, #4	; 0x4
  4ea1e0:	ed937a00 	flds	s14, [r3]
  4ea1e4:	ee677aa7 	fmuls	s15, s15, s15
  4ea1e8:	ee766a66 	fsubs	s13, s12, s13
  4ea1ec:	ee467aa6 	fmacs	s15, s13, s13
  4ea1f0:	eddd6a1b 	flds	s13, [sp, #108]
  4ea1f4:	ee367ac7 	fsubs	s14, s13, s14
  4ea1f8:	ee477a07 	fmacs	s15, s14, s14
  4ea1fc:	eef17ae7 	fsqrts	s15, s15
  4ea200:	ee171a90 	fmrs	r1, s15
  4ea204:	ebff2cc7 	bl	4b5528 <_ZN6Player20addDistanceTravelledEfi>
  4ea208:	eaffff53 	b	4e9f5c <_ZN10Helicopter10stepPhysicEv+0x304>
  4ea20c:	e51f020c 	ldr	r0, [pc, #-524]	; 4ea008 <_ZN10Helicopter10stepPhysicEv+0x3b0>
  4ea210:	e3a010a6 	mov	r1, #166	; 0xa6
  4ea214:	e51f2210 	ldr	r2, [pc, #-528]	; 4ea00c <_ZN10Helicopter10stepPhysicEv+0x3b4>
  4ea218:	e51f3210 	ldr	r3, [pc, #-528]	; 4ea010 <_ZN10Helicopter10stepPhysicEv+0x3b8>
  4ea21c:	e08f0000 	add	r0, pc, r0
  4ea220:	e08f2002 	add	r2, pc, r2
  4ea224:	e08f3003 	add	r3, pc, r3
  4ea228:	ebfa1c54 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4ea22c:	e5943024 	ldr	r3, [r4, #36]
  4ea230:	eafffe8f 	b	4e9c74 <_ZN10Helicopter10stepPhysicEv+0x1c>
  4ea234:	e51f0228 	ldr	r0, [pc, #-552]	; 4ea014 <_ZN10Helicopter10stepPhysicEv+0x3bc>
  4ea238:	e3a010a6 	mov	r1, #166	; 0xa6
  4ea23c:	e51f222c 	ldr	r2, [pc, #-556]	; 4ea018 <_ZN10Helicopter10stepPhysicEv+0x3c0>
  4ea240:	e51f322c 	ldr	r3, [pc, #-556]	; 4ea01c <_ZN10Helicopter10stepPhysicEv+0x3c4>
  4ea244:	e08f0000 	add	r0, pc, r0
  4ea248:	e08f2002 	add	r2, pc, r2
  4ea24c:	e08f3003 	add	r3, pc, r3
  4ea250:	ebfa1c4a 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4ea254:	e5943024 	ldr	r3, [r4, #36]
  4ea258:	eaffff54 	b	4e9fb0 <_ZN10Helicopter10stepPhysicEv+0x358>
  4ea25c:	e51f0244 	ldr	r0, [pc, #-580]	; 4ea020 <_ZN10Helicopter10stepPhysicEv+0x3c8>
  4ea260:	e3a010a6 	mov	r1, #166	; 0xa6
  4ea264:	e51f2248 	ldr	r2, [pc, #-584]	; 4ea024 <_ZN10Helicopter10stepPhysicEv+0x3cc>
  4ea268:	e51f3248 	ldr	r3, [pc, #-584]	; 4ea028 <_ZN10Helicopter10stepPhysicEv+0x3d0>
  4ea26c:	e08f0000 	add	r0, pc, r0
  4ea270:	e08f2002 	add	r2, pc, r2
  4ea274:	e08f3003 	add	r3, pc, r3
  4ea278:	ebfa1c40 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4ea27c:	e5940024 	ldr	r0, [r4, #36]
  4ea280:	eaffffc8 	b	4ea1a8 <_ZN10Helicopter10stepPhysicEv+0x550>
  4ea284:	e51f0260 	ldr	r0, [pc, #-608]	; 4ea02c <_ZN10Helicopter10stepPhysicEv+0x3d4>
  4ea288:	e3a010a6 	mov	r1, #166	; 0xa6
  4ea28c:	e51f2264 	ldr	r2, [pc, #-612]	; 4ea030 <_ZN10Helicopter10stepPhysicEv+0x3d8>
  4ea290:	e51f3264 	ldr	r3, [pc, #-612]	; 4ea034 <_ZN10Helicopter10stepPhysicEv+0x3dc>
  4ea294:	e08f0000 	add	r0, pc, r0
  4ea298:	e08f2002 	add	r2, pc, r2
  4ea29c:	e08f3003 	add	r3, pc, r3
  4ea2a0:	ebfa1c36 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4ea2a4:	e5946024 	ldr	r6, [r4, #36]
  4ea2a8:	eaffffa9 	b	4ea154 <_ZN10Helicopter10stepPhysicEv+0x4fc>
  4ea2ac:	e51f027c 	ldr	r0, [pc, #-636]	; 4ea038 <_ZN10Helicopter10stepPhysicEv+0x3e0>
  4ea2b0:	e3a010a6 	mov	r1, #166	; 0xa6
  4ea2b4:	e51f2280 	ldr	r2, [pc, #-640]	; 4ea03c <_ZN10Helicopter10stepPhysicEv+0x3e4>
  4ea2b8:	e51f3280 	ldr	r3, [pc, #-640]	; 4ea040 <_ZN10Helicopter10stepPhysicEv+0x3e8>
  4ea2bc:	e08f0000 	add	r0, pc, r0
  4ea2c0:	e08f2002 	add	r2, pc, r2
  4ea2c4:	e08f3003 	add	r3, pc, r3
  4ea2c8:	ebfa1c2c 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4ea2cc:	e5943024 	ldr	r3, [r4, #36]
  4ea2d0:	eaffffac 	b	4ea188 <_ZN10Helicopter10stepPhysicEv+0x530>
