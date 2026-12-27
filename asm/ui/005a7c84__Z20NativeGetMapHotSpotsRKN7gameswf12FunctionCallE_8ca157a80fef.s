/* _Z20NativeGetMapHotSpotsRKN7gameswf12FunctionCallE
 * NativeGetMapHotSpots(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5578
 * Address: 0x005a7c84  Size: 0xc24
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 5578
 * Status: analysis listing
 */

005a7c84 <_Z20NativeGetMapHotSpotsRKN7gameswf12FunctionCallE>:
  5a7c84:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5a7c88:	ed2d8b02 	vstmdb	sp!, {d8}
  5a7c8c:	e59f5598 	ldr	r5, [pc, #1432]	; 5a822c <_Z20NativeGetMapHotSpotsRKN7gameswf12FunctionCallE+0x5a8>
  5a7c90:	e1a07000 	mov	r7, r0
  5a7c94:	e59f0594 	ldr	r0, [pc, #1428]	; 5a8230 <_Z20NativeGetMapHotSpotsRKN7gameswf12FunctionCallE+0x5ac>
  5a7c98:	e08f5005 	add	r5, pc, r5
  5a7c9c:	e24ddfa9 	sub	sp, sp, #676	; 0x2a4
  5a7ca0:	e7951000 	ldr	r1, [r5, r0]
  5a7ca4:	e58d000c 	str	r0, [sp, #12]
  5a7ca8:	e1a00007 	mov	r0, r7
  5a7cac:	e5973014 	ldr	r3, [r7, #20]
  5a7cb0:	e597200c 	ldr	r2, [r7, #12]
  5a7cb4:	e5911000 	ldr	r1, [r1]
  5a7cb8:	e0833083 	add	r3, r3, r3, lsl #1
  5a7cbc:	e58d129c 	str	r1, [sp, #668]
  5a7cc0:	e1a03103 	lsl	r3, r3, #2
  5a7cc4:	e5922000 	ldr	r2, [r2]
  5a7cc8:	e0821003 	add	r1, r2, r3
  5a7ccc:	e19230d3 	ldrsb	r3, [r2, r3]
  5a7cd0:	e3530005 	cmp	r3, #5	; 0x5
  5a7cd4:	13a04000 	movne	r4, #0	; 0x0
  5a7cd8:	05914004 	ldreq	r4, [r1, #4]
  5a7cdc:	ebffc52f 	bl	5991a0 <_ZNK7gameswf12FunctionCall9getPlayerEv>
  5a7ce0:	e3a01000 	mov	r1, #0	; 0x0
  5a7ce4:	e1a06000 	mov	r6, r0
  5a7ce8:	e3a00060 	mov	r0, #96	; 0x60
  5a7cec:	eb0f7bdb 	bl	986c60 <_ZnwjN7gameswf7MemHintE>
  5a7cf0:	e1a01006 	mov	r1, r6
  5a7cf4:	e1a0a000 	mov	sl, r0
  5a7cf8:	eb0f5b60 	bl	97ea80 <_ZN7gameswf7ASArrayC1EPNS_6PlayerE>
  5a7cfc:	e1a00007 	mov	r0, r7
  5a7d00:	ebffc526 	bl	5991a0 <_ZNK7gameswf12FunctionCall9getPlayerEv>
  5a7d04:	e3a01000 	mov	r1, #0	; 0x0
  5a7d08:	e1a08000 	mov	r8, r0
  5a7d0c:	e3a00060 	mov	r0, #96	; 0x60
  5a7d10:	eb0f7bd2 	bl	986c60 <_ZnwjN7gameswf7MemHintE>
  5a7d14:	e1a01008 	mov	r1, r8
  5a7d18:	e1a06000 	mov	r6, r0
  5a7d1c:	eb0f5b57 	bl	97ea80 <_ZN7gameswf7ASArrayC1EPNS_6PlayerE>
  5a7d20:	e3a03000 	mov	r3, #0	; 0x0
  5a7d24:	e58d3158 	str	r3, [sp, #344]
  5a7d28:	e58d3154 	str	r3, [sp, #340]
  5a7d2c:	ebf7a336 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5a7d30:	e5d030cd 	ldrb	r3, [r0, #205]
  5a7d34:	e3530000 	cmp	r3, #0	; 0x0
  5a7d38:	1a000208 	bne	5a8560 <_Z20NativeGetMapHotSpotsRKN7gameswf12FunctionCallE+0x8dc>
  5a7d3c:	e59f1528 	ldr	r1, [pc, #1320]	; 5a826c <_Z20NativeGetMapHotSpotsRKN7gameswf12FunctionCallE+0x5e8>
  5a7d40:	e28d0f4d 	add	r0, sp, #308	; 0x134
  5a7d44:	e7958001 	ldr	r8, [r5, r1]
  5a7d48:	e58d1008 	str	r1, [sp, #8]
  5a7d4c:	e5983000 	ldr	r3, [r8]
  5a7d50:	e1a01003 	mov	r1, r3
  5a7d54:	e5933000 	ldr	r3, [r3]
  5a7d58:	e1a0e00f 	mov	lr, pc
  5a7d5c:	e593f06c 	ldr	pc, [r3, #108]
  5a7d60:	e5983000 	ldr	r3, [r8]
  5a7d64:	e28d0f4a 	add	r0, sp, #296	; 0x128
  5a7d68:	ed9d8a4d 	flds	s16, [sp, #308]
  5a7d6c:	e1a01003 	mov	r1, r3
  5a7d70:	eebd8ac8 	ftosizs	s16, s16
  5a7d74:	e5933000 	ldr	r3, [r3]
  5a7d78:	e1a0e00f 	mov	lr, pc
  5a7d7c:	e593f06c 	ldr	pc, [r3, #108]
  5a7d80:	eddd7a4b 	flds	s15, [sp, #300]
  5a7d84:	eefd7ae7 	ftosizs	s15, s15
  5a7d88:	ed8d8a55 	fsts	s16, [sp, #340]
  5a7d8c:	edcd7a56 	fsts	s15, [sp, #344]
  5a7d90:	e59f349c 	ldr	r3, [pc, #1180]	; 5a8234 <_Z20NativeGetMapHotSpotsRKN7gameswf12FunctionCallE+0x5b0>
  5a7d94:	e28d2f55 	add	r2, sp, #340	; 0x154
  5a7d98:	e28d0f53 	add	r0, sp, #332	; 0x14c
  5a7d9c:	e28d9d05 	add	r9, sp, #320	; 0x140
  5a7da0:	e30f8ea0 	movw	r8, #65184	; 0xfea0
  5a7da4:	e28dbf47 	add	fp, sp, #284	; 0x11c
  5a7da8:	e7951003 	ldr	r1, [r5, r3]
  5a7dac:	e28d3e11 	add	r3, sp, #272	; 0x110
  5a7db0:	e34f8fff 	movt	r8, #65535	; 0xffff
  5a7db4:	e5911000 	ldr	r1, [r1]
  5a7db8:	e58d3000 	str	r3, [sp]
  5a7dbc:	ebfa2ff1 	bl	433d88 <_ZN3Map24getWorldPointInMapCoordsERKN6glitch4core8vector2dIiEE>
  5a7dc0:	ed9d7a53 	flds	s14, [sp, #332]
  5a7dc4:	eeb87bc7 	fsitod	d7, s14
  5a7dc8:	e3a0e000 	mov	lr, #0	; 0x0
  5a7dcc:	e3a0c002 	mov	ip, #2	; 0x2
  5a7dd0:	e5cde11d 	strb	lr, [sp, #285]
  5a7dd4:	e28b2004 	add	r2, fp, #4	; 0x4
  5a7dd8:	e5cdc11c 	strb	ip, [sp, #284]
  5a7ddc:	e28dce2a 	add	ip, sp, #672	; 0x2a0
  5a7de0:	ec510b17 	vmov	r0, r1, d7
  5a7de4:	e18c00f8 	strd	r0, [ip, r8]
  5a7de8:	e8990003 	ldm	r9, {r0, r1}
  5a7dec:	e8820003 	stm	r2, {r0, r1}
  5a7df0:	e1a0100b 	mov	r1, fp
  5a7df4:	e1a00006 	mov	r0, r6
  5a7df8:	eb0f5cdc 	bl	97f170 <_ZN7gameswf7ASArray4pushERKNS_7ASValueE>
  5a7dfc:	e1a0000b 	mov	r0, fp
  5a7e00:	eb11c2b0 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a7e04:	ed9d7a54 	flds	s14, [sp, #336]
  5a7e08:	eeb87bc7 	fsitod	d7, s14
  5a7e0c:	e59d3000 	ldr	r3, [sp]
  5a7e10:	e28dce2a 	add	ip, sp, #672	; 0x2a0
  5a7e14:	e3a0e002 	mov	lr, #2	; 0x2
  5a7e18:	e3a00000 	mov	r0, #0	; 0x0
  5a7e1c:	e5cde110 	strb	lr, [sp, #272]
  5a7e20:	e5cd0111 	strb	r0, [sp, #273]
  5a7e24:	e2832004 	add	r2, r3, #4	; 0x4
  5a7e28:	e3a0b000 	mov	fp, #0	; 0x0
  5a7e2c:	ec510b17 	vmov	r0, r1, d7
  5a7e30:	e18c00f8 	strd	r0, [ip, r8]
  5a7e34:	e8990003 	ldm	r9, {r0, r1}
  5a7e38:	e8820003 	stm	r2, {r0, r1}
  5a7e3c:	e1a01003 	mov	r1, r3
  5a7e40:	e1a00006 	mov	r0, r6
  5a7e44:	e58d3000 	str	r3, [sp]
  5a7e48:	eb0f5cc8 	bl	97f170 <_ZN7gameswf7ASArray4pushERKNS_7ASValueE>
  5a7e4c:	e59d3000 	ldr	r3, [sp]
  5a7e50:	e1a00003 	mov	r0, r3
  5a7e54:	eb11c29b 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a7e58:	e59de008 	ldr	lr, [sp, #8]
  5a7e5c:	eddf7af0 	flds	s15, [pc, #960]
  5a7e60:	edcd7a43 	fsts	s15, [sp, #268]
  5a7e64:	edcd7a41 	fsts	s15, [sp, #260]
  5a7e68:	edcd7a42 	fsts	s15, [sp, #264]
  5a7e6c:	e795800e 	ldr	r8, [r5, lr]
  5a7e70:	e5983000 	ldr	r3, [r8]
  5a7e74:	e1a00003 	mov	r0, r3
  5a7e78:	e5933000 	ldr	r3, [r3]
  5a7e7c:	e1a0e00f 	mov	lr, pc
  5a7e80:	e593f140 	ldr	pc, [r3, #320]
  5a7e84:	e2503000 	subs	r3, r0, #0	; 0x0
  5a7e88:	05983000 	ldreq	r3, [r8]
  5a7e8c:	e28d80f8 	add	r8, sp, #248	; 0xf8
  5a7e90:	01a00003 	moveq	r0, r3
  5a7e94:	e5933000 	ldr	r3, [r3]
  5a7e98:	e1a0e00f 	mov	lr, pc
  5a7e9c:	e593f070 	ldr	pc, [r3, #112]
  5a7ea0:	e28d1f41 	add	r1, sp, #260	; 0x104
  5a7ea4:	ebfbed8b 	bl	4a34d8 <_ZNK6glitch4core10quaternion13toEulerDegreeERNS0_8vector3dIfEE>
  5a7ea8:	eddd7a43 	flds	s15, [sp, #268]
  5a7eac:	ed9f7add 	flds	s14, [pc, #884]
  5a7eb0:	ee377a67 	fsubs	s14, s14, s15
  5a7eb4:	e30f2ea0 	movw	r2, #65184	; 0xfea0
  5a7eb8:	e5cdb0f9 	strb	fp, [sp, #249]
  5a7ebc:	e34f2fff 	movt	r2, #65535	; 0xffff
  5a7ec0:	e28dce2a 	add	ip, sp, #672	; 0x2a0
  5a7ec4:	e3a03002 	mov	r3, #2	; 0x2
  5a7ec8:	e5cd30f8 	strb	r3, [sp, #248]
  5a7ecc:	e2883004 	add	r3, r8, #4	; 0x4
  5a7ed0:	eeb77ac7 	fcvtds	d7, s14
  5a7ed4:	ec510b17 	vmov	r0, r1, d7
  5a7ed8:	e18c00f2 	strd	r0, [ip, r2]
  5a7edc:	e8990003 	ldm	r9, {r0, r1}
  5a7ee0:	e8830003 	stm	r3, {r0, r1}
  5a7ee4:	e1a01008 	mov	r1, r8
  5a7ee8:	e1a00006 	mov	r0, r6
  5a7eec:	eb0f5c9f 	bl	97f170 <_ZN7gameswf7ASArray4pushERKNS_7ASValueE>
  5a7ef0:	e1a00008 	mov	r0, r8
  5a7ef4:	eb11c273 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a7ef8:	e156000b 	cmp	r6, fp
  5a7efc:	e3a03005 	mov	r3, #5	; 0x5
  5a7f00:	e5cdb0ed 	strb	fp, [sp, #237]
  5a7f04:	e5cd30ec 	strb	r3, [sp, #236]
  5a7f08:	e58d60f0 	str	r6, [sp, #240]
  5a7f0c:	0a000001 	beq	5a7f18 <_Z20NativeGetMapHotSpotsRKN7gameswf12FunctionCallE+0x294>
  5a7f10:	e1a00006 	mov	r0, r6
  5a7f14:	eb0f875f 	bl	989c98 <_ZNK7gameswf10RefCounted6addRefEv>
  5a7f18:	e28d60ec 	add	r6, sp, #236	; 0xec
  5a7f1c:	e1a0000a 	mov	r0, sl
  5a7f20:	e1a01006 	mov	r1, r6
  5a7f24:	e28dbfa2 	add	fp, sp, #648	; 0x288
  5a7f28:	eb0f5c90 	bl	97f170 <_ZN7gameswf7ASArray4pushERKNS_7ASValueE>
  5a7f2c:	e1a00006 	mov	r0, r6
  5a7f30:	eb11c264 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a7f34:	e5943000 	ldr	r3, [r4]
  5a7f38:	e59f12f8 	ldr	r1, [pc, #760]	; 5a8238 <_Z20NativeGetMapHotSpotsRKN7gameswf12FunctionCallE+0x5b4>
  5a7f3c:	e1a0000b 	mov	r0, fp
  5a7f40:	e08f1001 	add	r1, pc, r1
  5a7f44:	e593601c 	ldr	r6, [r3, #28]
  5a7f48:	ebffc476 	bl	599128 <_ZN7gameswf7StringIC1EPKc>
  5a7f4c:	e35a0000 	cmp	sl, #0	; 0x0
  5a7f50:	e3a03005 	mov	r3, #5	; 0x5
  5a7f54:	e58da0e4 	str	sl, [sp, #228]
  5a7f58:	e5cd30e0 	strb	r3, [sp, #224]
  5a7f5c:	e3a03000 	mov	r3, #0	; 0x0
  5a7f60:	e5cd30e1 	strb	r3, [sp, #225]
  5a7f64:	0a000001 	beq	5a7f70 <_Z20NativeGetMapHotSpotsRKN7gameswf12FunctionCallE+0x2ec>
  5a7f68:	e1a0000a 	mov	r0, sl
  5a7f6c:	eb0f8749 	bl	989c98 <_ZNK7gameswf10RefCounted6addRefEv>
  5a7f70:	e28d80e0 	add	r8, sp, #224	; 0xe0
  5a7f74:	e1a0100b 	mov	r1, fp
  5a7f78:	e1a02008 	mov	r2, r8
  5a7f7c:	e1a00004 	mov	r0, r4
  5a7f80:	e12fff36 	blx	r6
  5a7f84:	e1a00008 	mov	r0, r8
  5a7f88:	eb11c24e 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a7f8c:	e5dde288 	ldrb	lr, [sp, #648]
  5a7f90:	e6af307e 	sxtb	r3, lr
  5a7f94:	e3730001 	cmn	r3, #1	; 0x1
  5a7f98:	0a000225 	beq	5a8834 <_Z20NativeGetMapHotSpotsRKN7gameswf12FunctionCallE+0xbb0>
  5a7f9c:	e5943000 	ldr	r3, [r4]
  5a7fa0:	e28daf9d 	add	sl, sp, #628	; 0x274
  5a7fa4:	e59f1290 	ldr	r1, [pc, #656]	; 5a823c <_Z20NativeGetMapHotSpotsRKN7gameswf12FunctionCallE+0x5b8>
  5a7fa8:	e1a0000a 	mov	r0, sl
  5a7fac:	e08f1001 	add	r1, pc, r1
  5a7fb0:	e593801c 	ldr	r8, [r3, #28]
  5a7fb4:	ebffc45b 	bl	599128 <_ZN7gameswf7StringIC1EPKc>
  5a7fb8:	e3a00024 	mov	r0, #36	; 0x24
  5a7fbc:	ebfffc83 	bl	5a71d0 <_Z15GetTrackingDataN8MapIcons4EnumE>
  5a7fc0:	e3a03005 	mov	r3, #5	; 0x5
  5a7fc4:	e5cd30d4 	strb	r3, [sp, #212]
  5a7fc8:	e3a03000 	mov	r3, #0	; 0x0
  5a7fcc:	e5cd30d5 	strb	r3, [sp, #213]
  5a7fd0:	e3500000 	cmp	r0, #0	; 0x0
  5a7fd4:	e58d00d8 	str	r0, [sp, #216]
  5a7fd8:	0a000000 	beq	5a7fe0 <_Z20NativeGetMapHotSpotsRKN7gameswf12FunctionCallE+0x35c>
  5a7fdc:	eb0f872d 	bl	989c98 <_ZNK7gameswf10RefCounted6addRefEv>
  5a7fe0:	e28d60d4 	add	r6, sp, #212	; 0xd4
  5a7fe4:	e1a0100a 	mov	r1, sl
  5a7fe8:	e1a02006 	mov	r2, r6
  5a7fec:	e1a00004 	mov	r0, r4
  5a7ff0:	e12fff38 	blx	r8
  5a7ff4:	e1a00006 	mov	r0, r6
  5a7ff8:	eb11c232 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a7ffc:	e5dd0274 	ldrb	r0, [sp, #628]
  5a8000:	e6af3070 	sxtb	r3, r0
  5a8004:	e3730001 	cmn	r3, #1	; 0x1
  5a8008:	0a00020d 	beq	5a8844 <_Z20NativeGetMapHotSpotsRKN7gameswf12FunctionCallE+0xbc0>
  5a800c:	e5943000 	ldr	r3, [r4]
  5a8010:	e28dae26 	add	sl, sp, #608	; 0x260
  5a8014:	e59f1224 	ldr	r1, [pc, #548]	; 5a8240 <_Z20NativeGetMapHotSpotsRKN7gameswf12FunctionCallE+0x5bc>
  5a8018:	e1a0000a 	mov	r0, sl
  5a801c:	e08f1001 	add	r1, pc, r1
  5a8020:	e593801c 	ldr	r8, [r3, #28]
  5a8024:	ebffc43f 	bl	599128 <_ZN7gameswf7StringIC1EPKc>
  5a8028:	e3a00029 	mov	r0, #41	; 0x29
  5a802c:	ebfffc67 	bl	5a71d0 <_Z15GetTrackingDataN8MapIcons4EnumE>
  5a8030:	e3a03005 	mov	r3, #5	; 0x5
  5a8034:	e5cd30c8 	strb	r3, [sp, #200]
  5a8038:	e3a03000 	mov	r3, #0	; 0x0
  5a803c:	e5cd30c9 	strb	r3, [sp, #201]
  5a8040:	e3500000 	cmp	r0, #0	; 0x0
  5a8044:	e58d00cc 	str	r0, [sp, #204]
  5a8048:	0a000000 	beq	5a8050 <_Z20NativeGetMapHotSpotsRKN7gameswf12FunctionCallE+0x3cc>
  5a804c:	eb0f8711 	bl	989c98 <_ZNK7gameswf10RefCounted6addRefEv>
  5a8050:	e28d60c8 	add	r6, sp, #200	; 0xc8
  5a8054:	e1a0100a 	mov	r1, sl
  5a8058:	e1a02006 	mov	r2, r6
  5a805c:	e1a00004 	mov	r0, r4
  5a8060:	e12fff38 	blx	r8
  5a8064:	e1a00006 	mov	r0, r6
  5a8068:	eb11c216 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a806c:	e5dd1260 	ldrb	r1, [sp, #608]
  5a8070:	e6af3071 	sxtb	r3, r1
  5a8074:	e3730001 	cmn	r3, #1	; 0x1
  5a8078:	0a0001f5 	beq	5a8854 <_Z20NativeGetMapHotSpotsRKN7gameswf12FunctionCallE+0xbd0>
  5a807c:	e5943000 	ldr	r3, [r4]
  5a8080:	e28daf93 	add	sl, sp, #588	; 0x24c
  5a8084:	e59f11b8 	ldr	r1, [pc, #440]	; 5a8244 <_Z20NativeGetMapHotSpotsRKN7gameswf12FunctionCallE+0x5c0>
  5a8088:	e1a0000a 	mov	r0, sl
  5a808c:	e08f1001 	add	r1, pc, r1
  5a8090:	e593801c 	ldr	r8, [r3, #28]
  5a8094:	ebffc423 	bl	599128 <_ZN7gameswf7StringIC1EPKc>
  5a8098:	e3a0003b 	mov	r0, #59	; 0x3b
  5a809c:	ebfffc4b 	bl	5a71d0 <_Z15GetTrackingDataN8MapIcons4EnumE>
  5a80a0:	e3a03005 	mov	r3, #5	; 0x5
  5a80a4:	e5cd30bc 	strb	r3, [sp, #188]
  5a80a8:	e3a03000 	mov	r3, #0	; 0x0
  5a80ac:	e5cd30bd 	strb	r3, [sp, #189]
  5a80b0:	e3500000 	cmp	r0, #0	; 0x0
  5a80b4:	e58d00c0 	str	r0, [sp, #192]
  5a80b8:	0a000000 	beq	5a80c0 <_Z20NativeGetMapHotSpotsRKN7gameswf12FunctionCallE+0x43c>
  5a80bc:	eb0f86f5 	bl	989c98 <_ZNK7gameswf10RefCounted6addRefEv>
  5a80c0:	e28d60bc 	add	r6, sp, #188	; 0xbc
  5a80c4:	e1a0100a 	mov	r1, sl
  5a80c8:	e1a02006 	mov	r2, r6
  5a80cc:	e1a00004 	mov	r0, r4
  5a80d0:	e12fff38 	blx	r8
  5a80d4:	e1a00006 	mov	r0, r6
  5a80d8:	eb11c1fa 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a80dc:	e5dd224c 	ldrb	r2, [sp, #588]
  5a80e0:	e6af3072 	sxtb	r3, r2
  5a80e4:	e3730001 	cmn	r3, #1	; 0x1
  5a80e8:	0a0001dd 	beq	5a8864 <_Z20NativeGetMapHotSpotsRKN7gameswf12FunctionCallE+0xbe0>
  5a80ec:	e5943000 	ldr	r3, [r4]
  5a80f0:	e28daf8e 	add	sl, sp, #568	; 0x238
  5a80f4:	e59f114c 	ldr	r1, [pc, #332]	; 5a8248 <_Z20NativeGetMapHotSpotsRKN7gameswf12FunctionCallE+0x5c4>
  5a80f8:	e1a0000a 	mov	r0, sl
  5a80fc:	e08f1001 	add	r1, pc, r1
  5a8100:	e593801c 	ldr	r8, [r3, #28]
  5a8104:	ebffc407 	bl	599128 <_ZN7gameswf7StringIC1EPKc>
  5a8108:	e3a00023 	mov	r0, #35	; 0x23
  5a810c:	ebfffc2f 	bl	5a71d0 <_Z15GetTrackingDataN8MapIcons4EnumE>
  5a8110:	e3a03005 	mov	r3, #5	; 0x5
  5a8114:	e5cd30b0 	strb	r3, [sp, #176]
  5a8118:	e3a03000 	mov	r3, #0	; 0x0
  5a811c:	e5cd30b1 	strb	r3, [sp, #177]
  5a8120:	e3500000 	cmp	r0, #0	; 0x0
  5a8124:	e58d00b4 	str	r0, [sp, #180]
  5a8128:	0a000000 	beq	5a8130 <_Z20NativeGetMapHotSpotsRKN7gameswf12FunctionCallE+0x4ac>
  5a812c:	eb0f86d9 	bl	989c98 <_ZNK7gameswf10RefCounted6addRefEv>
  5a8130:	e28d60b0 	add	r6, sp, #176	; 0xb0
  5a8134:	e1a0100a 	mov	r1, sl
  5a8138:	e1a02006 	mov	r2, r6
  5a813c:	e1a00004 	mov	r0, r4
  5a8140:	e12fff38 	blx	r8
  5a8144:	e1a00006 	mov	r0, r6
  5a8148:	eb11c1de 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a814c:	e5ddc238 	ldrb	ip, [sp, #568]
  5a8150:	e6af307c 	sxtb	r3, ip
  5a8154:	e3730001 	cmn	r3, #1	; 0x1
  5a8158:	0a0001c5 	beq	5a8874 <_Z20NativeGetMapHotSpotsRKN7gameswf12FunctionCallE+0xbf0>
  5a815c:	ebf7a22a 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5a8160:	e5d060dc 	ldrb	r6, [r0, #220]
  5a8164:	e3560000 	cmp	r6, #0	; 0x0
  5a8168:	0a000106 	beq	5a8588 <_Z20NativeGetMapHotSpotsRKN7gameswf12FunctionCallE+0x904>
  5a816c:	e5943000 	ldr	r3, [r4]
  5a8170:	e28d8f7a 	add	r8, sp, #488	; 0x1e8
  5a8174:	e59f10d0 	ldr	r1, [pc, #208]	; 5a824c <_Z20NativeGetMapHotSpotsRKN7gameswf12FunctionCallE+0x5c8>
  5a8178:	e1a00008 	mov	r0, r8
  5a817c:	e08f1001 	add	r1, pc, r1
  5a8180:	e593701c 	ldr	r7, [r3, #28]
  5a8184:	ebffc3e7 	bl	599128 <_ZN7gameswf7StringIC1EPKc>
  5a8188:	e3a0002c 	mov	r0, #44	; 0x2c
  5a818c:	ebfffc0f 	bl	5a71d0 <_Z15GetTrackingDataN8MapIcons4EnumE>
  5a8190:	e3a03005 	mov	r3, #5	; 0x5
  5a8194:	e5cd3068 	strb	r3, [sp, #104]
  5a8198:	e3a03000 	mov	r3, #0	; 0x0
  5a819c:	e5cd3069 	strb	r3, [sp, #105]
  5a81a0:	e3500000 	cmp	r0, #0	; 0x0
  5a81a4:	e58d006c 	str	r0, [sp, #108]
  5a81a8:	0a000000 	beq	5a81b0 <_Z20NativeGetMapHotSpotsRKN7gameswf12FunctionCallE+0x52c>
  5a81ac:	eb0f86b9 	bl	989c98 <_ZNK7gameswf10RefCounted6addRefEv>
  5a81b0:	e28d6068 	add	r6, sp, #104	; 0x68
  5a81b4:	e1a01008 	mov	r1, r8
  5a81b8:	e1a02006 	mov	r2, r6
  5a81bc:	e1a00004 	mov	r0, r4
  5a81c0:	e12fff37 	blx	r7
  5a81c4:	e1a00006 	mov	r0, r6
  5a81c8:	eb11c1be 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a81cc:	e5dd01e8 	ldrb	r0, [sp, #488]
  5a81d0:	e6af3070 	sxtb	r3, r0
  5a81d4:	e3730001 	cmn	r3, #1	; 0x1
  5a81d8:	0a000175 	beq	5a87b4 <_Z20NativeGetMapHotSpotsRKN7gameswf12FunctionCallE+0xb30>
  5a81dc:	e5943000 	ldr	r3, [r4]
  5a81e0:	e28d8f75 	add	r8, sp, #468	; 0x1d4
  5a81e4:	e59f1064 	ldr	r1, [pc, #100]	; 5a8250 <_Z20NativeGetMapHotSpotsRKN7gameswf12FunctionCallE+0x5cc>
  5a81e8:	e1a00008 	mov	r0, r8
  5a81ec:	e08f1001 	add	r1, pc, r1
  5a81f0:	e593701c 	ldr	r7, [r3, #28]
  5a81f4:	ebffc3cb 	bl	599128 <_ZN7gameswf7StringIC1EPKc>
  5a81f8:	e3a0001e 	mov	r0, #30	; 0x1e
  5a81fc:	ebfffbf3 	bl	5a71d0 <_Z15GetTrackingDataN8MapIcons4EnumE>
  5a8200:	e3a03005 	mov	r3, #5	; 0x5
  5a8204:	e5cd305c 	strb	r3, [sp, #92]
  5a8208:	e3a03000 	mov	r3, #0	; 0x0
  5a820c:	e5cd305d 	strb	r3, [sp, #93]
  5a8210:	e3500000 	cmp	r0, #0	; 0x0
  5a8214:	e58d0060 	str	r0, [sp, #96]
  5a8218:	0a000018 	beq	5a8280 <_Z20NativeGetMapHotSpotsRKN7gameswf12FunctionCallE+0x5fc>
  5a821c:	eb0f869d 	bl	989c98 <_ZNK7gameswf10RefCounted6addRefEv>
  5a8220:	ea000016 	b	5a8280 <_Z20NativeGetMapHotSpotsRKN7gameswf12FunctionCallE+0x5fc>
  5a8224:	00000000 	.word	0x00000000
  5a8228:	c3340000 	.word	0xc3340000
  5a822c:	008dd80c 	.word	0x008dd80c
  5a8230:	00004038 	.word	0x00004038
  5a8234:	00003544 	.word	0x00003544
  5a8238:	007a6b78 	.word	0x007a6b78
  5a823c:	007a7f2c 	.word	0x007a7f2c
  5a8240:	007a7ecc 	.word	0x007a7ecc
  5a8244:	007a7e6c 	.word	0x007a7e6c
  5a8248:	007a7e0c 	.word	0x007a7e0c
  5a824c:	0079057c 	.word	0x0079057c
  5a8250:	007a7d40 	.word	0x007a7d40
  5a8254:	007a7c78 	.word	0x007a7c78
  5a8258:	007a7c14 	.word	0x007a7c14
  5a825c:	007a7bb0 	.word	0x007a7bb0
  5a8260:	007a7b50 	.word	0x007a7b50
  5a8264:	007a7af4 	.word	0x007a7af4
  5a8268:	007a7a94 	.word	0x007a7a94
  5a826c:	00003748 	.word	0x00003748
  5a8270:	007a7978 	.word	0x007a7978
  5a8274:	007e8d88 	.word	0x007e8d88
  5a8278:	0000253c 	.word	0x0000253c
  5a827c:	007a77d4 	.word	0x007a77d4
  5a8280:	e28d605c 	add	r6, sp, #92	; 0x5c
  5a8284:	e1a01008 	mov	r1, r8
  5a8288:	e1a02006 	mov	r2, r6
  5a828c:	e1a00004 	mov	r0, r4
  5a8290:	e12fff37 	blx	r7
  5a8294:	e1a00006 	mov	r0, r6
  5a8298:	eb11c18a 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a829c:	e5dd11d4 	ldrb	r1, [sp, #468]
  5a82a0:	e6af3071 	sxtb	r3, r1
  5a82a4:	e3730001 	cmn	r3, #1	; 0x1
  5a82a8:	0a000145 	beq	5a87c4 <_Z20NativeGetMapHotSpotsRKN7gameswf12FunctionCallE+0xb40>
  5a82ac:	e5943000 	ldr	r3, [r4]
  5a82b0:	e28d8d07 	add	r8, sp, #448	; 0x1c0
  5a82b4:	e51f1068 	ldr	r1, [pc, #-104]	; 5a8254 <_Z20NativeGetMapHotSpotsRKN7gameswf12FunctionCallE+0x5d0>
  5a82b8:	e1a00008 	mov	r0, r8
  5a82bc:	e08f1001 	add	r1, pc, r1
  5a82c0:	e593701c 	ldr	r7, [r3, #28]
  5a82c4:	ebffc397 	bl	599128 <_ZN7gameswf7StringIC1EPKc>
  5a82c8:	e3a00025 	mov	r0, #37	; 0x25
  5a82cc:	ebfffbbf 	bl	5a71d0 <_Z15GetTrackingDataN8MapIcons4EnumE>
  5a82d0:	e3a03005 	mov	r3, #5	; 0x5
  5a82d4:	e5cd3050 	strb	r3, [sp, #80]
  5a82d8:	e3a03000 	mov	r3, #0	; 0x0
  5a82dc:	e5cd3051 	strb	r3, [sp, #81]
  5a82e0:	e3500000 	cmp	r0, #0	; 0x0
  5a82e4:	e58d0054 	str	r0, [sp, #84]
  5a82e8:	0a000000 	beq	5a82f0 <_Z20NativeGetMapHotSpotsRKN7gameswf12FunctionCallE+0x66c>
  5a82ec:	eb0f8669 	bl	989c98 <_ZNK7gameswf10RefCounted6addRefEv>
  5a82f0:	e28d6050 	add	r6, sp, #80	; 0x50
  5a82f4:	e1a01008 	mov	r1, r8
  5a82f8:	e1a02006 	mov	r2, r6
  5a82fc:	e1a00004 	mov	r0, r4
  5a8300:	e12fff37 	blx	r7
  5a8304:	e1a00006 	mov	r0, r6
  5a8308:	eb11c16e 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a830c:	e5dd21c0 	ldrb	r2, [sp, #448]
  5a8310:	e6af3072 	sxtb	r3, r2
  5a8314:	e3730001 	cmn	r3, #1	; 0x1
  5a8318:	0a00012d 	beq	5a87d4 <_Z20NativeGetMapHotSpotsRKN7gameswf12FunctionCallE+0xb50>
  5a831c:	e5943000 	ldr	r3, [r4]
  5a8320:	e28d8f6b 	add	r8, sp, #428	; 0x1ac
  5a8324:	e51f10d4 	ldr	r1, [pc, #-212]	; 5a8258 <_Z20NativeGetMapHotSpotsRKN7gameswf12FunctionCallE+0x5d4>
  5a8328:	e1a00008 	mov	r0, r8
  5a832c:	e08f1001 	add	r1, pc, r1
  5a8330:	e593701c 	ldr	r7, [r3, #28]
  5a8334:	ebffc37b 	bl	599128 <_ZN7gameswf7StringIC1EPKc>
  5a8338:	e3a0001f 	mov	r0, #31	; 0x1f
  5a833c:	ebfffba3 	bl	5a71d0 <_Z15GetTrackingDataN8MapIcons4EnumE>
  5a8340:	e3a03005 	mov	r3, #5	; 0x5
  5a8344:	e5cd3044 	strb	r3, [sp, #68]
  5a8348:	e3a03000 	mov	r3, #0	; 0x0
  5a834c:	e5cd3045 	strb	r3, [sp, #69]
  5a8350:	e3500000 	cmp	r0, #0	; 0x0
  5a8354:	e58d0048 	str	r0, [sp, #72]
  5a8358:	0a000000 	beq	5a8360 <_Z20NativeGetMapHotSpotsRKN7gameswf12FunctionCallE+0x6dc>
  5a835c:	eb0f864d 	bl	989c98 <_ZNK7gameswf10RefCounted6addRefEv>
  5a8360:	e28d6044 	add	r6, sp, #68	; 0x44
  5a8364:	e1a01008 	mov	r1, r8
  5a8368:	e1a02006 	mov	r2, r6
  5a836c:	e1a00004 	mov	r0, r4
  5a8370:	e12fff37 	blx	r7
  5a8374:	e1a00006 	mov	r0, r6
  5a8378:	eb11c152 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a837c:	e5ddc1ac 	ldrb	ip, [sp, #428]
  5a8380:	e6af307c 	sxtb	r3, ip
  5a8384:	e3730001 	cmn	r3, #1	; 0x1
  5a8388:	0a000115 	beq	5a87e4 <_Z20NativeGetMapHotSpotsRKN7gameswf12FunctionCallE+0xb60>
  5a838c:	e5943000 	ldr	r3, [r4]
  5a8390:	e28d8f66 	add	r8, sp, #408	; 0x198
  5a8394:	e51f1140 	ldr	r1, [pc, #-320]	; 5a825c <_Z20NativeGetMapHotSpotsRKN7gameswf12FunctionCallE+0x5d8>
  5a8398:	e1a00008 	mov	r0, r8
  5a839c:	e08f1001 	add	r1, pc, r1
  5a83a0:	e593701c 	ldr	r7, [r3, #28]
  5a83a4:	ebffc35f 	bl	599128 <_ZN7gameswf7StringIC1EPKc>
  5a83a8:	e3a00028 	mov	r0, #40	; 0x28
  5a83ac:	ebfffb87 	bl	5a71d0 <_Z15GetTrackingDataN8MapIcons4EnumE>
  5a83b0:	e3a03005 	mov	r3, #5	; 0x5
  5a83b4:	e5cd3038 	strb	r3, [sp, #56]
  5a83b8:	e3a03000 	mov	r3, #0	; 0x0
  5a83bc:	e5cd3039 	strb	r3, [sp, #57]
  5a83c0:	e3500000 	cmp	r0, #0	; 0x0
  5a83c4:	e58d003c 	str	r0, [sp, #60]
  5a83c8:	0a000000 	beq	5a83d0 <_Z20NativeGetMapHotSpotsRKN7gameswf12FunctionCallE+0x74c>
  5a83cc:	eb0f8631 	bl	989c98 <_ZNK7gameswf10RefCounted6addRefEv>
  5a83d0:	e28d6038 	add	r6, sp, #56	; 0x38
  5a83d4:	e1a01008 	mov	r1, r8
  5a83d8:	e1a02006 	mov	r2, r6
  5a83dc:	e1a00004 	mov	r0, r4
  5a83e0:	e12fff37 	blx	r7
  5a83e4:	e1a00006 	mov	r0, r6
  5a83e8:	eb11c136 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a83ec:	e5dd3198 	ldrb	r3, [sp, #408]
  5a83f0:	e35300ff 	cmp	r3, #255	; 0xff
  5a83f4:	0a0000fe 	beq	5a87f4 <_Z20NativeGetMapHotSpotsRKN7gameswf12FunctionCallE+0xb70>
  5a83f8:	e5943000 	ldr	r3, [r4]
  5a83fc:	e28d8f61 	add	r8, sp, #388	; 0x184
  5a8400:	e51f11a8 	ldr	r1, [pc, #-424]	; 5a8260 <_Z20NativeGetMapHotSpotsRKN7gameswf12FunctionCallE+0x5dc>
  5a8404:	e1a00008 	mov	r0, r8
  5a8408:	e08f1001 	add	r1, pc, r1
  5a840c:	e593701c 	ldr	r7, [r3, #28]
  5a8410:	ebffc344 	bl	599128 <_ZN7gameswf7StringIC1EPKc>
  5a8414:	e3a0002b 	mov	r0, #43	; 0x2b
  5a8418:	ebfffb6c 	bl	5a71d0 <_Z15GetTrackingDataN8MapIcons4EnumE>
  5a841c:	e3a03005 	mov	r3, #5	; 0x5
  5a8420:	e5cd302c 	strb	r3, [sp, #44]
  5a8424:	e3a03000 	mov	r3, #0	; 0x0
  5a8428:	e5cd302d 	strb	r3, [sp, #45]
  5a842c:	e3500000 	cmp	r0, #0	; 0x0
  5a8430:	e58d0030 	str	r0, [sp, #48]
  5a8434:	0a000000 	beq	5a843c <_Z20NativeGetMapHotSpotsRKN7gameswf12FunctionCallE+0x7b8>
  5a8438:	eb0f8616 	bl	989c98 <_ZNK7gameswf10RefCounted6addRefEv>
  5a843c:	e28d602c 	add	r6, sp, #44	; 0x2c
  5a8440:	e1a01008 	mov	r1, r8
  5a8444:	e1a02006 	mov	r2, r6
  5a8448:	e1a00004 	mov	r0, r4
  5a844c:	e12fff37 	blx	r7
  5a8450:	e1a00006 	mov	r0, r6
  5a8454:	eb11c11b 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a8458:	e5dd3184 	ldrb	r3, [sp, #388]
  5a845c:	e35300ff 	cmp	r3, #255	; 0xff
  5a8460:	0a0000e7 	beq	5a8804 <_Z20NativeGetMapHotSpotsRKN7gameswf12FunctionCallE+0xb80>
  5a8464:	e5943000 	ldr	r3, [r4]
  5a8468:	e28d8e17 	add	r8, sp, #368	; 0x170
  5a846c:	e51f1210 	ldr	r1, [pc, #-528]	; 5a8264 <_Z20NativeGetMapHotSpotsRKN7gameswf12FunctionCallE+0x5e0>
  5a8470:	e1a00008 	mov	r0, r8
  5a8474:	e08f1001 	add	r1, pc, r1
  5a8478:	e593701c 	ldr	r7, [r3, #28]
  5a847c:	ebffc329 	bl	599128 <_ZN7gameswf7StringIC1EPKc>
  5a8480:	e3a00022 	mov	r0, #34	; 0x22
  5a8484:	ebfffb51 	bl	5a71d0 <_Z15GetTrackingDataN8MapIcons4EnumE>
  5a8488:	e3a03005 	mov	r3, #5	; 0x5
  5a848c:	e5cd3020 	strb	r3, [sp, #32]
  5a8490:	e3a03000 	mov	r3, #0	; 0x0
  5a8494:	e5cd3021 	strb	r3, [sp, #33]
  5a8498:	e3500000 	cmp	r0, #0	; 0x0
  5a849c:	e58d0024 	str	r0, [sp, #36]
  5a84a0:	0a000000 	beq	5a84a8 <_Z20NativeGetMapHotSpotsRKN7gameswf12FunctionCallE+0x824>
  5a84a4:	eb0f85fb 	bl	989c98 <_ZNK7gameswf10RefCounted6addRefEv>
  5a84a8:	e28d6020 	add	r6, sp, #32	; 0x20
  5a84ac:	e1a01008 	mov	r1, r8
  5a84b0:	e1a02006 	mov	r2, r6
  5a84b4:	e1a00004 	mov	r0, r4
  5a84b8:	e12fff37 	blx	r7
  5a84bc:	e1a00006 	mov	r0, r6
  5a84c0:	eb11c100 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a84c4:	e5dd3170 	ldrb	r3, [sp, #368]
  5a84c8:	e35300ff 	cmp	r3, #255	; 0xff
  5a84cc:	0a0000d0 	beq	5a8814 <_Z20NativeGetMapHotSpotsRKN7gameswf12FunctionCallE+0xb90>
  5a84d0:	e5943000 	ldr	r3, [r4]
  5a84d4:	e28d8f57 	add	r8, sp, #348	; 0x15c
  5a84d8:	e51f1278 	ldr	r1, [pc, #-632]	; 5a8268 <_Z20NativeGetMapHotSpotsRKN7gameswf12FunctionCallE+0x5e4>
  5a84dc:	e1a00008 	mov	r0, r8
  5a84e0:	e08f1001 	add	r1, pc, r1
  5a84e4:	e593701c 	ldr	r7, [r3, #28]
  5a84e8:	ebffc30e 	bl	599128 <_ZN7gameswf7StringIC1EPKc>
  5a84ec:	e3a00020 	mov	r0, #32	; 0x20
  5a84f0:	ebfffb36 	bl	5a71d0 <_Z15GetTrackingDataN8MapIcons4EnumE>
  5a84f4:	e3a03005 	mov	r3, #5	; 0x5
  5a84f8:	e5cd3014 	strb	r3, [sp, #20]
  5a84fc:	e3a03000 	mov	r3, #0	; 0x0
  5a8500:	e5cd3015 	strb	r3, [sp, #21]
  5a8504:	e3500000 	cmp	r0, #0	; 0x0
  5a8508:	e58d0018 	str	r0, [sp, #24]
  5a850c:	0a000000 	beq	5a8514 <_Z20NativeGetMapHotSpotsRKN7gameswf12FunctionCallE+0x890>
  5a8510:	eb0f85e0 	bl	989c98 <_ZNK7gameswf10RefCounted6addRefEv>
  5a8514:	e28d6014 	add	r6, sp, #20	; 0x14
  5a8518:	e1a01008 	mov	r1, r8
  5a851c:	e1a02006 	mov	r2, r6
  5a8520:	e1a00004 	mov	r0, r4
  5a8524:	e12fff37 	blx	r7
  5a8528:	e1a00006 	mov	r0, r6
  5a852c:	eb11c0e5 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a8530:	e5dd315c 	ldrb	r3, [sp, #348]
  5a8534:	e35300ff 	cmp	r3, #255	; 0xff
  5a8538:	0a0000b9 	beq	5a8824 <_Z20NativeGetMapHotSpotsRKN7gameswf12FunctionCallE+0xba0>
  5a853c:	e59d000c 	ldr	r0, [sp, #12]
  5a8540:	e59d229c 	ldr	r2, [sp, #668]
  5a8544:	e7953000 	ldr	r3, [r5, r0]
  5a8548:	e5933000 	ldr	r3, [r3]
  5a854c:	e1520003 	cmp	r2, r3
  5a8550:	1a0000d3 	bne	5a88a4 <_Z20NativeGetMapHotSpotsRKN7gameswf12FunctionCallE+0xc20>
  5a8554:	e28ddfa9 	add	sp, sp, #676	; 0x2a4
  5a8558:	ecbd8b02 	vldmia	sp!, {d8}
  5a855c:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5a8560:	ebf7a129 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5a8564:	e51f2300 	ldr	r2, [pc, #-768]	; 5a826c <_Z20NativeGetMapHotSpotsRKN7gameswf12FunctionCallE+0x5e8>
  5a8568:	ed907a34 	flds	s14, [r0, #208]
  5a856c:	edd07a35 	flds	s15, [r0, #212]
  5a8570:	eebd7ac7 	ftosizs	s14, s14
  5a8574:	e58d2008 	str	r2, [sp, #8]
  5a8578:	eefd7ae7 	ftosizs	s15, s15
  5a857c:	ed8d7a55 	fsts	s14, [sp, #340]
  5a8580:	edcd7a56 	fsts	s15, [sp, #344]
  5a8584:	eafffe01 	b	5a7d90 <_Z20NativeGetMapHotSpotsRKN7gameswf12FunctionCallE+0x10c>
  5a8588:	e5943000 	ldr	r3, [r4]
  5a858c:	e28daf89 	add	sl, sp, #548	; 0x224
  5a8590:	e51f1328 	ldr	r1, [pc, #-808]	; 5a8270 <_Z20NativeGetMapHotSpotsRKN7gameswf12FunctionCallE+0x5ec>
  5a8594:	e1a0000a 	mov	r0, sl
  5a8598:	e08f1001 	add	r1, pc, r1
  5a859c:	e593801c 	ldr	r8, [r3, #28]
  5a85a0:	ebffc2e0 	bl	599128 <_ZN7gameswf7StringIC1EPKc>
  5a85a4:	e3a00021 	mov	r0, #33	; 0x21
  5a85a8:	ebfffb08 	bl	5a71d0 <_Z15GetTrackingDataN8MapIcons4EnumE>
  5a85ac:	e3a03005 	mov	r3, #5	; 0x5
  5a85b0:	e5cd60a5 	strb	r6, [sp, #165]
  5a85b4:	e5cd30a4 	strb	r3, [sp, #164]
  5a85b8:	e3500000 	cmp	r0, #0	; 0x0
  5a85bc:	e58d00a8 	str	r0, [sp, #168]
  5a85c0:	0a000000 	beq	5a85c8 <_Z20NativeGetMapHotSpotsRKN7gameswf12FunctionCallE+0x944>
  5a85c4:	eb0f85b3 	bl	989c98 <_ZNK7gameswf10RefCounted6addRefEv>
  5a85c8:	e28d60a4 	add	r6, sp, #164	; 0xa4
  5a85cc:	e1a0100a 	mov	r1, sl
  5a85d0:	e1a02006 	mov	r2, r6
  5a85d4:	e1a00004 	mov	r0, r4
  5a85d8:	e12fff38 	blx	r8
  5a85dc:	e1a00006 	mov	r0, r6
  5a85e0:	eb11c0b8 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a85e4:	e5dde224 	ldrb	lr, [sp, #548]
  5a85e8:	e6af307e 	sxtb	r3, lr
  5a85ec:	e3730001 	cmn	r3, #1	; 0x1
  5a85f0:	0a0000a7 	beq	5a8894 <_Z20NativeGetMapHotSpotsRKN7gameswf12FunctionCallE+0xc10>
  5a85f4:	e5943000 	ldr	r3, [r4]
  5a85f8:	e28dae21 	add	sl, sp, #528	; 0x210
  5a85fc:	e51f1390 	ldr	r1, [pc, #-912]	; 5a8274 <_Z20NativeGetMapHotSpotsRKN7gameswf12FunctionCallE+0x5f0>
  5a8600:	e1a0000a 	mov	r0, sl
  5a8604:	e08f1001 	add	r1, pc, r1
  5a8608:	e593801c 	ldr	r8, [r3, #28]
  5a860c:	ebffc2c5 	bl	599128 <_ZN7gameswf7StringIC1EPKc>
  5a8610:	e3a00026 	mov	r0, #38	; 0x26
  5a8614:	ebfffaed 	bl	5a71d0 <_Z15GetTrackingDataN8MapIcons4EnumE>
  5a8618:	e3a03005 	mov	r3, #5	; 0x5
  5a861c:	e5cd3098 	strb	r3, [sp, #152]
  5a8620:	e3a03000 	mov	r3, #0	; 0x0
  5a8624:	e5cd3099 	strb	r3, [sp, #153]
  5a8628:	e3500000 	cmp	r0, #0	; 0x0
  5a862c:	e58d009c 	str	r0, [sp, #156]
  5a8630:	0a000000 	beq	5a8638 <_Z20NativeGetMapHotSpotsRKN7gameswf12FunctionCallE+0x9b4>
  5a8634:	eb0f8597 	bl	989c98 <_ZNK7gameswf10RefCounted6addRefEv>
  5a8638:	e28d6098 	add	r6, sp, #152	; 0x98
  5a863c:	e1a0100a 	mov	r1, sl
  5a8640:	e1a02006 	mov	r2, r6
  5a8644:	e1a00004 	mov	r0, r4
  5a8648:	e12fff38 	blx	r8
  5a864c:	e1a00006 	mov	r0, r6
  5a8650:	eb11c09c 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a8654:	e5dd0210 	ldrb	r0, [sp, #528]
  5a8658:	e6af3070 	sxtb	r3, r0
  5a865c:	e3730001 	cmn	r3, #1	; 0x1
  5a8660:	0a000087 	beq	5a8884 <_Z20NativeGetMapHotSpotsRKN7gameswf12FunctionCallE+0xc00>
  5a8664:	e1a00007 	mov	r0, r7
  5a8668:	e30f7ea0 	movw	r7, #65184	; 0xfea0
  5a866c:	ebffc2cb 	bl	5991a0 <_ZNK7gameswf12FunctionCall9getPlayerEv>
  5a8670:	e3a01000 	mov	r1, #0	; 0x0
  5a8674:	e34f7fff 	movt	r7, #65535	; 0xffff
  5a8678:	e28da08c 	add	sl, sp, #140	; 0x8c
  5a867c:	e1a08000 	mov	r8, r0
  5a8680:	e3a00060 	mov	r0, #96	; 0x60
  5a8684:	eb0f7975 	bl	986c60 <_ZnwjN7gameswf7MemHintE>
  5a8688:	e1a01008 	mov	r1, r8
  5a868c:	e28d8080 	add	r8, sp, #128	; 0x80
  5a8690:	e1a06000 	mov	r6, r0
  5a8694:	eb0f58f9 	bl	97ea80 <_ZN7gameswf7ASArrayC1EPNS_6PlayerE>
  5a8698:	e51f1428 	ldr	r1, [pc, #-1064]	; 5a8278 <_Z20NativeGetMapHotSpotsRKN7gameswf12FunctionCallE+0x5f4>
  5a869c:	e28dee2a 	add	lr, sp, #672	; 0x2a0
  5a86a0:	e3a03000 	mov	r3, #0	; 0x0
  5a86a4:	e3a02002 	mov	r2, #2	; 0x2
  5a86a8:	e5cd308d 	strb	r3, [sp, #141]
  5a86ac:	e28ac004 	add	ip, sl, #4	; 0x4
  5a86b0:	e795b001 	ldr	fp, [r5, r1]
  5a86b4:	ed9b7a00 	flds	s14, [fp]
  5a86b8:	eeb87bc7 	fsitod	d7, s14
  5a86bc:	e5cd208c 	strb	r2, [sp, #140]
  5a86c0:	e28d1f7f 	add	r1, sp, #508	; 0x1fc
  5a86c4:	e58d1008 	str	r1, [sp, #8]
  5a86c8:	ec510b17 	vmov	r0, r1, d7
  5a86cc:	e18e00f7 	strd	r0, [lr, r7]
  5a86d0:	e8990003 	ldm	r9, {r0, r1}
  5a86d4:	e88c0003 	stm	ip, {r0, r1}
  5a86d8:	e1a0100a 	mov	r1, sl
  5a86dc:	e1a00006 	mov	r0, r6
  5a86e0:	e58d2004 	str	r2, [sp, #4]
  5a86e4:	e58d3000 	str	r3, [sp]
  5a86e8:	eb0f5aa0 	bl	97f170 <_ZN7gameswf7ASArray4pushERKNS_7ASValueE>
  5a86ec:	e1a0000a 	mov	r0, sl
  5a86f0:	eb11c074 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a86f4:	ed9b7a01 	flds	s14, [fp, #4]
  5a86f8:	eeb87bc7 	fsitod	d7, s14
  5a86fc:	e59d3000 	ldr	r3, [sp]
  5a8700:	e59d2004 	ldr	r2, [sp, #4]
  5a8704:	e28dce2a 	add	ip, sp, #672	; 0x2a0
  5a8708:	e5cd3081 	strb	r3, [sp, #129]
  5a870c:	e5cd2080 	strb	r2, [sp, #128]
  5a8710:	e2882004 	add	r2, r8, #4	; 0x4
  5a8714:	ec510b17 	vmov	r0, r1, d7
  5a8718:	e18c00f7 	strd	r0, [ip, r7]
  5a871c:	e8990003 	ldm	r9, {r0, r1}
  5a8720:	e8820003 	stm	r2, {r0, r1}
  5a8724:	e1a01008 	mov	r1, r8
  5a8728:	e1a00006 	mov	r0, r6
  5a872c:	e58d3000 	str	r3, [sp]
  5a8730:	eb0f5a8e 	bl	97f170 <_ZN7gameswf7ASArray4pushERKNS_7ASValueE>
  5a8734:	e1a00008 	mov	r0, r8
  5a8738:	eb11c062 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a873c:	e5942000 	ldr	r2, [r4]
  5a8740:	e51f14cc 	ldr	r1, [pc, #-1228]	; 5a827c <_Z20NativeGetMapHotSpotsRKN7gameswf12FunctionCallE+0x5f8>
  5a8744:	e59d0008 	ldr	r0, [sp, #8]
  5a8748:	e08f1001 	add	r1, pc, r1
  5a874c:	e592701c 	ldr	r7, [r2, #28]
  5a8750:	ebffc274 	bl	599128 <_ZN7gameswf7StringIC1EPKc>
  5a8754:	e59d3000 	ldr	r3, [sp]
  5a8758:	e3560000 	cmp	r6, #0	; 0x0
  5a875c:	e58d6078 	str	r6, [sp, #120]
  5a8760:	e5cd3075 	strb	r3, [sp, #117]
  5a8764:	e3a03005 	mov	r3, #5	; 0x5
  5a8768:	e5cd3074 	strb	r3, [sp, #116]
  5a876c:	0a000001 	beq	5a8778 <_Z20NativeGetMapHotSpotsRKN7gameswf12FunctionCallE+0xaf4>
  5a8770:	e1a00006 	mov	r0, r6
  5a8774:	eb0f8547 	bl	989c98 <_ZNK7gameswf10RefCounted6addRefEv>
  5a8778:	e28d6074 	add	r6, sp, #116	; 0x74
  5a877c:	e59d1008 	ldr	r1, [sp, #8]
  5a8780:	e1a02006 	mov	r2, r6
  5a8784:	e1a00004 	mov	r0, r4
  5a8788:	e12fff37 	blx	r7
  5a878c:	e1a00006 	mov	r0, r6
  5a8790:	eb11c04c 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a8794:	e5dde1fc 	ldrb	lr, [sp, #508]
  5a8798:	e6af307e 	sxtb	r3, lr
  5a879c:	e3730001 	cmn	r3, #1	; 0x1
  5a87a0:	1afffe71 	bne	5a816c <_Z20NativeGetMapHotSpotsRKN7gameswf12FunctionCallE+0x4e8>
  5a87a4:	e59d0208 	ldr	r0, [sp, #520]
  5a87a8:	e59d1204 	ldr	r1, [sp, #516]
  5a87ac:	eb0f7904 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5a87b0:	eafffe6d 	b	5a816c <_Z20NativeGetMapHotSpotsRKN7gameswf12FunctionCallE+0x4e8>
  5a87b4:	e59d01f4 	ldr	r0, [sp, #500]
  5a87b8:	e59d11f0 	ldr	r1, [sp, #496]
  5a87bc:	eb0f7900 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5a87c0:	eafffe85 	b	5a81dc <_Z20NativeGetMapHotSpotsRKN7gameswf12FunctionCallE+0x558>
  5a87c4:	e59d01e0 	ldr	r0, [sp, #480]
  5a87c8:	e59d11dc 	ldr	r1, [sp, #476]
  5a87cc:	eb0f78fc 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5a87d0:	eafffeb5 	b	5a82ac <_Z20NativeGetMapHotSpotsRKN7gameswf12FunctionCallE+0x628>
  5a87d4:	e59d01cc 	ldr	r0, [sp, #460]
  5a87d8:	e59d11c8 	ldr	r1, [sp, #456]
  5a87dc:	eb0f78f8 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5a87e0:	eafffecd 	b	5a831c <_Z20NativeGetMapHotSpotsRKN7gameswf12FunctionCallE+0x698>
  5a87e4:	e59d01b8 	ldr	r0, [sp, #440]
  5a87e8:	e59d11b4 	ldr	r1, [sp, #436]
  5a87ec:	eb0f78f4 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5a87f0:	eafffee5 	b	5a838c <_Z20NativeGetMapHotSpotsRKN7gameswf12FunctionCallE+0x708>
  5a87f4:	e59d01a4 	ldr	r0, [sp, #420]
  5a87f8:	e59d11a0 	ldr	r1, [sp, #416]
  5a87fc:	eb0f78f0 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5a8800:	eafffefc 	b	5a83f8 <_Z20NativeGetMapHotSpotsRKN7gameswf12FunctionCallE+0x774>
  5a8804:	e59d0190 	ldr	r0, [sp, #400]
  5a8808:	e59d118c 	ldr	r1, [sp, #396]
  5a880c:	eb0f78ec 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5a8810:	eaffff13 	b	5a8464 <_Z20NativeGetMapHotSpotsRKN7gameswf12FunctionCallE+0x7e0>
  5a8814:	e59d017c 	ldr	r0, [sp, #380]
  5a8818:	e59d1178 	ldr	r1, [sp, #376]
  5a881c:	eb0f78e8 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5a8820:	eaffff2a 	b	5a84d0 <_Z20NativeGetMapHotSpotsRKN7gameswf12FunctionCallE+0x84c>
  5a8824:	e59d0168 	ldr	r0, [sp, #360]
  5a8828:	e59d1164 	ldr	r1, [sp, #356]
  5a882c:	eb0f78e4 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5a8830:	eaffff41 	b	5a853c <_Z20NativeGetMapHotSpotsRKN7gameswf12FunctionCallE+0x8b8>
  5a8834:	e59d0294 	ldr	r0, [sp, #660]
  5a8838:	e59d1290 	ldr	r1, [sp, #656]
  5a883c:	eb0f78e0 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5a8840:	eafffdd5 	b	5a7f9c <_Z20NativeGetMapHotSpotsRKN7gameswf12FunctionCallE+0x318>
  5a8844:	e59d0280 	ldr	r0, [sp, #640]
  5a8848:	e59d127c 	ldr	r1, [sp, #636]
  5a884c:	eb0f78dc 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5a8850:	eafffded 	b	5a800c <_Z20NativeGetMapHotSpotsRKN7gameswf12FunctionCallE+0x388>
  5a8854:	e59d026c 	ldr	r0, [sp, #620]
  5a8858:	e59d1268 	ldr	r1, [sp, #616]
  5a885c:	eb0f78d8 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5a8860:	eafffe05 	b	5a807c <_Z20NativeGetMapHotSpotsRKN7gameswf12FunctionCallE+0x3f8>
  5a8864:	e59d0258 	ldr	r0, [sp, #600]
  5a8868:	e59d1254 	ldr	r1, [sp, #596]
  5a886c:	eb0f78d4 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5a8870:	eafffe1d 	b	5a80ec <_Z20NativeGetMapHotSpotsRKN7gameswf12FunctionCallE+0x468>
  5a8874:	e59d0244 	ldr	r0, [sp, #580]
  5a8878:	e59d1240 	ldr	r1, [sp, #576]
  5a887c:	eb0f78d0 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5a8880:	eafffe35 	b	5a815c <_Z20NativeGetMapHotSpotsRKN7gameswf12FunctionCallE+0x4d8>
  5a8884:	e59d021c 	ldr	r0, [sp, #540]
  5a8888:	e59d1218 	ldr	r1, [sp, #536]
  5a888c:	eb0f78cc 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5a8890:	eaffff73 	b	5a8664 <_Z20NativeGetMapHotSpotsRKN7gameswf12FunctionCallE+0x9e0>
  5a8894:	e59d0230 	ldr	r0, [sp, #560]
  5a8898:	e59d122c 	ldr	r1, [sp, #556]
  5a889c:	eb0f78c8 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5a88a0:	eaffff53 	b	5a85f4 <_Z20NativeGetMapHotSpotsRKN7gameswf12FunctionCallE+0x970>
  5a88a4:	ebf72060 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
