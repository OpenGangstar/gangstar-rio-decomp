/* _Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE
 * NativeGetProgressInfo(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11384
 * Address: 0x005a8d28  Size: 0x1cc8
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 11384
 * Status: analysis listing
 */

005a8d28 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE>:
  5a8d28:	e59f2fa4 	ldr	r2, [pc, #4004]	; 5a9cd4 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0xfac>
  5a8d2c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5a8d30:	ed2d8b02 	vstmdb	sp!, {d8}
  5a8d34:	e24ddfcd 	sub	sp, sp, #820	; 0x334
  5a8d38:	e59f1f98 	ldr	r1, [pc, #3992]	; 5a9cd8 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0xfb0>
  5a8d3c:	e28dbe19 	add	fp, sp, #400	; 0x190
  5a8d40:	e58d2038 	str	r2, [sp, #56]
  5a8d44:	e28d5fc6 	add	r5, sp, #792	; 0x318
  5a8d48:	e59d8038 	ldr	r8, [sp, #56]
  5a8d4c:	e08f1001 	add	r1, pc, r1
  5a8d50:	e58d1018 	str	r1, [sp, #24]
  5a8d54:	e28d4f61 	add	r4, sp, #388	; 0x184
  5a8d58:	e5903014 	ldr	r3, [r0, #20]
  5a8d5c:	e7911008 	ldr	r1, [r1, r8]
  5a8d60:	e590200c 	ldr	r2, [r0, #12]
  5a8d64:	e0833083 	add	r3, r3, r3, lsl #1
  5a8d68:	e59faf6c 	ldr	sl, [pc, #3948]	; 5a9cdc <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0xfb4>
  5a8d6c:	e5911000 	ldr	r1, [r1]
  5a8d70:	e1a03103 	lsl	r3, r3, #2
  5a8d74:	e58d132c 	str	r1, [sp, #812]
  5a8d78:	e5922000 	ldr	r2, [r2]
  5a8d7c:	e0821003 	add	r1, r2, r3
  5a8d80:	e19230d3 	ldrsb	r3, [r2, r3]
  5a8d84:	e3530005 	cmp	r3, #5	; 0x5
  5a8d88:	13a09000 	movne	r9, #0	; 0x0
  5a8d8c:	158d9010 	strne	r9, [sp, #16]
  5a8d90:	05911004 	ldreq	r1, [r1, #4]
  5a8d94:	058d1010 	streq	r1, [sp, #16]
  5a8d98:	ebfae03f 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  5a8d9c:	e58da024 	str	sl, [sp, #36]
  5a8da0:	e58db020 	str	fp, [sp, #32]
  5a8da4:	e5900004 	ldr	r0, [r0, #4]
  5a8da8:	e58d0014 	str	r0, [sp, #20]
  5a8dac:	eb1a1f9b 	bl	c30c20 <_ZN4glot15TrackingManager11GetInstanceEv>
  5a8db0:	e59dc018 	ldr	ip, [sp, #24]
  5a8db4:	e30213c8 	movw	r1, #9160	; 0x23c8
  5a8db8:	e79c300a 	ldr	r3, [ip, sl]
  5a8dbc:	e5933000 	ldr	r3, [r3]
  5a8dc0:	e593267c 	ldr	r2, [r3, #1660]
  5a8dc4:	e2822001 	add	r2, r2, #1	; 0x1
  5a8dc8:	eb002ffb 	bl	5b4dbc <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EE13_M_insert_auxEN9__gnu_cxx17__normal_iteratorIPS4_S6_EERKS4_+0x1e98>
  5a8dcc:	e59d2018 	ldr	r2, [sp, #24]
  5a8dd0:	e59f3f08 	ldr	r3, [pc, #3848]	; 5a9ce0 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0xfb8>
  5a8dd4:	e3a01000 	mov	r1, #0	; 0x0
  5a8dd8:	e7920003 	ldr	r0, [r2, r3]
  5a8ddc:	ebfad584 	bl	45e3f4 <_ZN18AchievementManager18getConstStatFromIDEi>
  5a8de0:	ebfad2fc 	bl	45d9d8 <_ZN18AchievementManager4Stat8getValueEv>
  5a8de4:	e59d8010 	ldr	r8, [sp, #16]
  5a8de8:	e59f1ef4 	ldr	r1, [pc, #3828]	; 5a9ce4 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0xfbc>
  5a8dec:	e5983000 	ldr	r3, [r8]
  5a8df0:	e08f1001 	add	r1, pc, r1
  5a8df4:	e593601c 	ldr	r6, [r3, #28]
  5a8df8:	ee080a10 	fmsr	s16, r0
  5a8dfc:	eeb88bc8 	fsitod	d8, s16
  5a8e00:	e1a00005 	mov	r0, r5
  5a8e04:	ebffc0c7 	bl	599128 <_ZN7gameswf7StringIC1EPKc>
  5a8e08:	e59d8020 	ldr	r8, [sp, #32]
  5a8e0c:	e30f1e60 	movw	r1, #65120	; 0xfe60
  5a8e10:	e28dce33 	add	ip, sp, #816	; 0x330
  5a8e14:	e3a03002 	mov	r3, #2	; 0x2
  5a8e18:	e34f1fff 	movt	r1, #65535	; 0xffff
  5a8e1c:	e5cd3184 	strb	r3, [sp, #388]
  5a8e20:	e3a03000 	mov	r3, #0	; 0x0
  5a8e24:	e5cd3185 	strb	r3, [sp, #389]
  5a8e28:	e2843004 	add	r3, r4, #4	; 0x4
  5a8e2c:	ec5bab18 	vmov	sl, fp, d8
  5a8e30:	e18ca0f1 	strd	sl, [ip, r1]
  5a8e34:	e8980003 	ldm	r8, {r0, r1}
  5a8e38:	e1a02004 	mov	r2, r4
  5a8e3c:	e8830003 	stm	r3, {r0, r1}
  5a8e40:	e1a01005 	mov	r1, r5
  5a8e44:	e59d0010 	ldr	r0, [sp, #16]
  5a8e48:	e12fff36 	blx	r6
  5a8e4c:	e1a00004 	mov	r0, r4
  5a8e50:	eb11be9c 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a8e54:	e5dd9318 	ldrb	r9, [sp, #792]
  5a8e58:	e6af3079 	sxtb	r3, r9
  5a8e5c:	e3730001 	cmn	r3, #1	; 0x1
  5a8e60:	0a000644 	beq	5aa778 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x1a50>
  5a8e64:	e59fae7c 	ldr	sl, [pc, #3708]	; 5a9ce8 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0xfc0>
  5a8e68:	e28d4044 	add	r4, sp, #68	; 0x44
  5a8e6c:	e1a00004 	mov	r0, r4
  5a8e70:	e28dbe1b 	add	fp, sp, #432	; 0x1b0
  5a8e74:	e58db008 	str	fp, [sp, #8]
  5a8e78:	e28d5f6a 	add	r5, sp, #424	; 0x1a8
  5a8e7c:	e58da030 	str	sl, [sp, #48]
  5a8e80:	eb003a13 	bl	5b76d4 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EE13_M_insert_auxEN9__gnu_cxx17__normal_iteratorIPS4_S6_EERKS4_+0x47b0>
  5a8e84:	e59d0014 	ldr	r0, [sp, #20]
  5a8e88:	ebf79ec7 	bl	3909ac <_ZN7Mission6decodeEv>
  5a8e8c:	e59dc014 	ldr	ip, [sp, #20]
  5a8e90:	e2840008 	add	r0, r4, #8	; 0x8
  5a8e94:	e59c102c 	ldr	r1, [ip, #44]
  5a8e98:	eb1af311 	bl	c65ae4 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2d9a8>
  5a8e9c:	e59f1e48 	ldr	r1, [pc, #3656]	; 5a9cec <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0xfc4>
  5a8ea0:	e08f1001 	add	r1, pc, r1
  5a8ea4:	eb1af6ef 	bl	c66a68 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2e92c>
  5a8ea8:	e59d2014 	ldr	r2, [sp, #20]
  5a8eac:	e592107c 	ldr	r1, [r2, #124]
  5a8eb0:	eb1af30b 	bl	c65ae4 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2d9a8>
  5a8eb4:	e59d8018 	ldr	r8, [sp, #24]
  5a8eb8:	e59f2e30 	ldr	r2, [pc, #3632]	; 5a9cf0 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0xfc8>
  5a8ebc:	e1a01004 	mov	r1, r4
  5a8ec0:	e59d0008 	ldr	r0, [sp, #8]
  5a8ec4:	e08f2002 	add	r2, pc, r2
  5a8ec8:	e58d201c 	str	r2, [sp, #28]
  5a8ecc:	e59f2e20 	ldr	r2, [pc, #3616]	; 5a9cf4 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0xfcc>
  5a8ed0:	e798300a 	ldr	r3, [r8, sl]
  5a8ed4:	e08f2002 	add	r2, pc, r2
  5a8ed8:	e58d2028 	str	r2, [sp, #40]
  5a8edc:	e59f2e14 	ldr	r2, [pc, #3604]	; 5a9cf8 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0xfd0>
  5a8ee0:	e283300c 	add	r3, r3, #12	; 0xc
  5a8ee4:	e58d31a8 	str	r3, [sp, #424]
  5a8ee8:	e58d31ac 	str	r3, [sp, #428]
  5a8eec:	e08f2002 	add	r2, pc, r2
  5a8ef0:	e59f3e04 	ldr	r3, [pc, #3588]	; 5a9cfc <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0xfd4>
  5a8ef4:	e58d2034 	str	r2, [sp, #52]
  5a8ef8:	e3a02000 	mov	r2, #0	; 0x0
  5a8efc:	e08f3003 	add	r3, pc, r3
  5a8f00:	e58d302c 	str	r3, [sp, #44]
  5a8f04:	eb1a8845 	bl	c4b020 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x12ee4>
  5a8f08:	e5dd31b0 	ldrb	r3, [sp, #432]
  5a8f0c:	e3530000 	cmp	r3, #0	; 0x0
  5a8f10:	03a03004 	moveq	r3, #4	; 0x4
  5a8f14:	1a000274 	bne	5a98ec <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0xbc4>
  5a8f18:	e59d2044 	ldr	r2, [sp, #68]
  5a8f1c:	e512200c 	ldr	r2, [r2, #-12]
  5a8f20:	e0842002 	add	r2, r4, r2
  5a8f24:	e1a00002 	mov	r0, r2
  5a8f28:	e5921014 	ldr	r1, [r2, #20]
  5a8f2c:	e1831001 	orr	r1, r3, r1
  5a8f30:	eb1a7e17 	bl	c48794 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x10658>
  5a8f34:	e59d3044 	ldr	r3, [sp, #68]
  5a8f38:	e513300c 	ldr	r3, [r3, #-12]
  5a8f3c:	e0843003 	add	r3, r4, r3
  5a8f40:	e5933014 	ldr	r3, [r3, #20]
  5a8f44:	e3130005 	tst	r3, #5	; 0x5
  5a8f48:	0a000202 	beq	5a9758 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0xa30>
  5a8f4c:	e59dc010 	ldr	ip, [sp, #16]
  5a8f50:	e28d7fc1 	add	r7, sp, #772	; 0x304
  5a8f54:	e59f1da4 	ldr	r1, [pc, #3492]	; 5a9d00 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0xfd8>
  5a8f58:	e28d5f5e 	add	r5, sp, #376	; 0x178
  5a8f5c:	e1a00007 	mov	r0, r7
  5a8f60:	e59c3000 	ldr	r3, [ip]
  5a8f64:	e08f1001 	add	r1, pc, r1
  5a8f68:	e593601c 	ldr	r6, [r3, #28]
  5a8f6c:	ebffc06d 	bl	599128 <_ZN7gameswf7StringIC1EPKc>
  5a8f70:	e1a00005 	mov	r0, r5
  5a8f74:	e59d11ac 	ldr	r1, [sp, #428]
  5a8f78:	e3a03000 	mov	r3, #0	; 0x0
  5a8f7c:	e5cd3179 	strb	r3, [sp, #377]
  5a8f80:	e5cd3178 	strb	r3, [sp, #376]
  5a8f84:	eb11c0c8 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5a8f88:	e1a01007 	mov	r1, r7
  5a8f8c:	e1a02005 	mov	r2, r5
  5a8f90:	e59d0010 	ldr	r0, [sp, #16]
  5a8f94:	e12fff36 	blx	r6
  5a8f98:	e1a00005 	mov	r0, r5
  5a8f9c:	eb11be49 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a8fa0:	e5dd0304 	ldrb	r0, [sp, #772]
  5a8fa4:	e6af3070 	sxtb	r3, r0
  5a8fa8:	e3730001 	cmn	r3, #1	; 0x1
  5a8fac:	0a0005ed 	beq	5aa768 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x1a40>
  5a8fb0:	e2840034 	add	r0, r4, #52	; 0x34
  5a8fb4:	e3a01000 	mov	r1, #0	; 0x0
  5a8fb8:	eb1a7df5 	bl	c48794 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x10658>
  5a8fbc:	e28d2f6b 	add	r2, sp, #428	; 0x1ac
  5a8fc0:	e1a00002 	mov	r0, r2
  5a8fc4:	e58d2028 	str	r2, [sp, #40]
  5a8fc8:	e59d21ac 	ldr	r2, [sp, #428]
  5a8fcc:	e3a01000 	mov	r1, #0	; 0x0
  5a8fd0:	e1a03001 	mov	r3, r1
  5a8fd4:	e28d5f6a 	add	r5, sp, #424	; 0x1a8
  5a8fd8:	e28d8e1a 	add	r8, sp, #416	; 0x1a0
  5a8fdc:	e512200c 	ldr	r2, [r2, #-12]
  5a8fe0:	ebfaabe6 	bl	453f80 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE9_M_mutateEjjj>
  5a8fe4:	e59d21a8 	ldr	r2, [sp, #424]
  5a8fe8:	e3a01000 	mov	r1, #0	; 0x0
  5a8fec:	e1a00005 	mov	r0, r5
  5a8ff0:	e1a03001 	mov	r3, r1
  5a8ff4:	e58d800c 	str	r8, [sp, #12]
  5a8ff8:	e512200c 	ldr	r2, [r2, #-12]
  5a8ffc:	ebfaabdf 	bl	453f80 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE9_M_mutateEjjj>
  5a9000:	e59d0014 	ldr	r0, [sp, #20]
  5a9004:	ebf79e68 	bl	3909ac <_ZN7Mission6decodeEv>
  5a9008:	e59d9014 	ldr	r9, [sp, #20]
  5a900c:	e2840008 	add	r0, r4, #8	; 0x8
  5a9010:	e5991034 	ldr	r1, [r9, #52]
  5a9014:	eb1af2b2 	bl	c65ae4 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2d9a8>
  5a9018:	e59f1ce4 	ldr	r1, [pc, #3300]	; 5a9d04 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0xfdc>
  5a901c:	e08f1001 	add	r1, pc, r1
  5a9020:	eb1af690 	bl	c66a68 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2e92c>
  5a9024:	e5991080 	ldr	r1, [r9, #128]
  5a9028:	eb1af2ad 	bl	c65ae4 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2d9a8>
  5a902c:	e59f3cd4 	ldr	r3, [pc, #3284]	; 5a9d08 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0xfe0>
  5a9030:	e59d0008 	ldr	r0, [sp, #8]
  5a9034:	e1a01004 	mov	r1, r4
  5a9038:	e08f3003 	add	r3, pc, r3
  5a903c:	e58d301c 	str	r3, [sp, #28]
  5a9040:	e59f3cc4 	ldr	r3, [pc, #3268]	; 5a9d0c <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0xfe4>
  5a9044:	e3a02000 	mov	r2, #0	; 0x0
  5a9048:	e08f3003 	add	r3, pc, r3
  5a904c:	e58d302c 	str	r3, [sp, #44]
  5a9050:	e59f3cb8 	ldr	r3, [pc, #3256]	; 5a9d10 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0xfe8>
  5a9054:	e08f3003 	add	r3, pc, r3
  5a9058:	e58d303c 	str	r3, [sp, #60]
  5a905c:	e59f3cb0 	ldr	r3, [pc, #3248]	; 5a9d14 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0xfec>
  5a9060:	e08f3003 	add	r3, pc, r3
  5a9064:	e58d3034 	str	r3, [sp, #52]
  5a9068:	eb1a87ec 	bl	c4b020 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x12ee4>
  5a906c:	e5dd31b0 	ldrb	r3, [sp, #432]
  5a9070:	e3530000 	cmp	r3, #0	; 0x0
  5a9074:	03a03004 	moveq	r3, #4	; 0x4
  5a9078:	1a0002cb 	bne	5a9bac <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0xe84>
  5a907c:	e59d2044 	ldr	r2, [sp, #68]
  5a9080:	e512200c 	ldr	r2, [r2, #-12]
  5a9084:	e0842002 	add	r2, r4, r2
  5a9088:	e1a00002 	mov	r0, r2
  5a908c:	e5921014 	ldr	r1, [r2, #20]
  5a9090:	e1831001 	orr	r1, r3, r1
  5a9094:	eb1a7dbe 	bl	c48794 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x10658>
  5a9098:	e59d3044 	ldr	r3, [sp, #68]
  5a909c:	e513300c 	ldr	r3, [r3, #-12]
  5a90a0:	e0843003 	add	r3, r4, r3
  5a90a4:	e5933014 	ldr	r3, [r3, #20]
  5a90a8:	e3130005 	tst	r3, #5	; 0x5
  5a90ac:	0a000259 	beq	5a9a18 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0xcf0>
  5a90b0:	e59d1010 	ldr	r1, [sp, #16]
  5a90b4:	e28d8e2f 	add	r8, sp, #752	; 0x2f0
  5a90b8:	e28d6f5b 	add	r6, sp, #364	; 0x16c
  5a90bc:	e1a00008 	mov	r0, r8
  5a90c0:	e5913000 	ldr	r3, [r1]
  5a90c4:	e59f1c4c 	ldr	r1, [pc, #3148]	; 5a9d18 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0xff0>
  5a90c8:	e08f1001 	add	r1, pc, r1
  5a90cc:	e593701c 	ldr	r7, [r3, #28]
  5a90d0:	ebffc014 	bl	599128 <_ZN7gameswf7StringIC1EPKc>
  5a90d4:	e1a00006 	mov	r0, r6
  5a90d8:	e59d11ac 	ldr	r1, [sp, #428]
  5a90dc:	e3a03000 	mov	r3, #0	; 0x0
  5a90e0:	e5cd316d 	strb	r3, [sp, #365]
  5a90e4:	e5cd316c 	strb	r3, [sp, #364]
  5a90e8:	eb11c06f 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5a90ec:	e1a02006 	mov	r2, r6
  5a90f0:	e1a01008 	mov	r1, r8
  5a90f4:	e59d0010 	ldr	r0, [sp, #16]
  5a90f8:	e12fff37 	blx	r7
  5a90fc:	e1a00006 	mov	r0, r6
  5a9100:	eb11bdf0 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a9104:	e5dd22f0 	ldrb	r2, [sp, #752]
  5a9108:	e6af3072 	sxtb	r3, r2
  5a910c:	e3730001 	cmn	r3, #1	; 0x1
  5a9110:	0a0005b8 	beq	5aa7f8 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x1ad0>
  5a9114:	e2840034 	add	r0, r4, #52	; 0x34
  5a9118:	e3a01000 	mov	r1, #0	; 0x0
  5a911c:	eb1a7d9c 	bl	c48794 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x10658>
  5a9120:	e59d21ac 	ldr	r2, [sp, #428]
  5a9124:	e3a01000 	mov	r1, #0	; 0x0
  5a9128:	e59d0028 	ldr	r0, [sp, #40]
  5a912c:	e1a03001 	mov	r3, r1
  5a9130:	e512200c 	ldr	r2, [r2, #-12]
  5a9134:	ebfaab91 	bl	453f80 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE9_M_mutateEjjj>
  5a9138:	e59d21a8 	ldr	r2, [sp, #424]
  5a913c:	e3a01000 	mov	r1, #0	; 0x0
  5a9140:	e1a00005 	mov	r0, r5
  5a9144:	e1a03001 	mov	r3, r1
  5a9148:	e512200c 	ldr	r2, [r2, #-12]
  5a914c:	ebfaab8b 	bl	453f80 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE9_M_mutateEjjj>
  5a9150:	ebfadf51 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  5a9154:	e5906008 	ldr	r6, [r0, #8]
  5a9158:	e596102c 	ldr	r1, [r6, #44]
  5a915c:	e5960030 	ldr	r0, [r6, #48]
  5a9160:	ebf760f2 	bl	381530 <__aeabi_idiv>
  5a9164:	e5963028 	ldr	r3, [r6, #40]
  5a9168:	e1a01000 	mov	r1, r0
  5a916c:	e1500003 	cmp	r0, r3
  5a9170:	15860028 	strne	r0, [r6, #40]
  5a9174:	e2840008 	add	r0, r4, #8	; 0x8
  5a9178:	eb1af259 	bl	c65ae4 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2d9a8>
  5a917c:	e59f1b98 	ldr	r1, [pc, #2968]	; 5a9d1c <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0xff4>
  5a9180:	e28d3f67 	add	r3, sp, #412	; 0x19c
  5a9184:	e58d300c 	str	r3, [sp, #12]
  5a9188:	e08f1001 	add	r1, pc, r1
  5a918c:	eb1af635 	bl	c66a68 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2e92c>
  5a9190:	e1a06000 	mov	r6, r0
  5a9194:	ebfadf40 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  5a9198:	e5903008 	ldr	r3, [r0, #8]
  5a919c:	e1a00006 	mov	r0, r6
  5a91a0:	e5931024 	ldr	r1, [r3, #36]
  5a91a4:	eb1af24e 	bl	c65ae4 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2d9a8>
  5a91a8:	e59f3b70 	ldr	r3, [pc, #2928]	; 5a9d20 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0xff8>
  5a91ac:	e59d0008 	ldr	r0, [sp, #8]
  5a91b0:	e1a01004 	mov	r1, r4
  5a91b4:	e08f3003 	add	r3, pc, r3
  5a91b8:	e58d301c 	str	r3, [sp, #28]
  5a91bc:	e59f3b60 	ldr	r3, [pc, #2912]	; 5a9d24 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0xffc>
  5a91c0:	e3a02000 	mov	r2, #0	; 0x0
  5a91c4:	e08f3003 	add	r3, pc, r3
  5a91c8:	e58d3028 	str	r3, [sp, #40]
  5a91cc:	e59f3b54 	ldr	r3, [pc, #2900]	; 5a9d28 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x1000>
  5a91d0:	e08f3003 	add	r3, pc, r3
  5a91d4:	e58d3034 	str	r3, [sp, #52]
  5a91d8:	e59f3b4c 	ldr	r3, [pc, #2892]	; 5a9d2c <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x1004>
  5a91dc:	e08f3003 	add	r3, pc, r3
  5a91e0:	e58d302c 	str	r3, [sp, #44]
  5a91e4:	eb1a878d 	bl	c4b020 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x12ee4>
  5a91e8:	e5dd31b0 	ldrb	r3, [sp, #432]
  5a91ec:	e3530000 	cmp	r3, #0	; 0x0
  5a91f0:	03a03004 	moveq	r3, #4	; 0x4
  5a91f4:	1a000341 	bne	5a9f00 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x11d8>
  5a91f8:	e59d2044 	ldr	r2, [sp, #68]
  5a91fc:	e512200c 	ldr	r2, [r2, #-12]
  5a9200:	e0842002 	add	r2, r4, r2
  5a9204:	e1a00002 	mov	r0, r2
  5a9208:	e5921014 	ldr	r1, [r2, #20]
  5a920c:	e1831001 	orr	r1, r3, r1
  5a9210:	eb1a7d5f 	bl	c48794 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x10658>
  5a9214:	e59d3044 	ldr	r3, [sp, #68]
  5a9218:	e513300c 	ldr	r3, [r3, #-12]
  5a921c:	e0843003 	add	r3, r4, r3
  5a9220:	e5933014 	ldr	r3, [r3, #20]
  5a9224:	e3130005 	tst	r3, #5	; 0x5
  5a9228:	0a0002cf 	beq	5a9d6c <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x1044>
  5a922c:	e59dc010 	ldr	ip, [sp, #16]
  5a9230:	e28d7fb7 	add	r7, sp, #732	; 0x2dc
  5a9234:	e59f1af4 	ldr	r1, [pc, #2804]	; 5a9d30 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x1008>
  5a9238:	e28d5e16 	add	r5, sp, #352	; 0x160
  5a923c:	e1a00007 	mov	r0, r7
  5a9240:	e59c3000 	ldr	r3, [ip]
  5a9244:	e08f1001 	add	r1, pc, r1
  5a9248:	e593601c 	ldr	r6, [r3, #28]
  5a924c:	ebffbfb5 	bl	599128 <_ZN7gameswf7StringIC1EPKc>
  5a9250:	e1a00005 	mov	r0, r5
  5a9254:	e59d11ac 	ldr	r1, [sp, #428]
  5a9258:	e3a03000 	mov	r3, #0	; 0x0
  5a925c:	e5cd3161 	strb	r3, [sp, #353]
  5a9260:	e5cd3160 	strb	r3, [sp, #352]
  5a9264:	eb11c010 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5a9268:	e1a01007 	mov	r1, r7
  5a926c:	e1a02005 	mov	r2, r5
  5a9270:	e59d0010 	ldr	r0, [sp, #16]
  5a9274:	e12fff36 	blx	r6
  5a9278:	e1a00005 	mov	r0, r5
  5a927c:	eb11bd91 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a9280:	e5dd02dc 	ldrb	r0, [sp, #732]
  5a9284:	e6af3070 	sxtb	r3, r0
  5a9288:	e3730001 	cmn	r3, #1	; 0x1
  5a928c:	0a00053d 	beq	5aa788 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x1a60>
  5a9290:	e59d1010 	ldr	r1, [sp, #16]
  5a9294:	e28d6fb2 	add	r6, sp, #712	; 0x2c8
  5a9298:	e1a00006 	mov	r0, r6
  5a929c:	e28d5f55 	add	r5, sp, #340	; 0x154
  5a92a0:	e5913000 	ldr	r3, [r1]
  5a92a4:	e59f1a88 	ldr	r1, [pc, #2696]	; 5a9d34 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x100c>
  5a92a8:	e08f1001 	add	r1, pc, r1
  5a92ac:	e593701c 	ldr	r7, [r3, #28]
  5a92b0:	ebffbf9c 	bl	599128 <_ZN7gameswf7StringIC1EPKc>
  5a92b4:	e59d8018 	ldr	r8, [sp, #24]
  5a92b8:	e59d2024 	ldr	r2, [sp, #36]
  5a92bc:	e30f1e60 	movw	r1, #65120	; 0xfe60
  5a92c0:	e34f1fff 	movt	r1, #65535	; 0xffff
  5a92c4:	e3a0c002 	mov	ip, #2	; 0x2
  5a92c8:	e7983002 	ldr	r3, [r8, r2]
  5a92cc:	e1a02005 	mov	r2, r5
  5a92d0:	e59d8020 	ldr	r8, [sp, #32]
  5a92d4:	e5930000 	ldr	r0, [r3]
  5a92d8:	e2853004 	add	r3, r5, #4	; 0x4
  5a92dc:	e590067c 	ldr	r0, [r0, #1660]
  5a92e0:	e5cdc154 	strb	ip, [sp, #340]
  5a92e4:	e28dce33 	add	ip, sp, #816	; 0x330
  5a92e8:	e2800001 	add	r0, r0, #1	; 0x1
  5a92ec:	ee070a10 	fmsr	s14, r0
  5a92f0:	eeb87bc7 	fsitod	d7, s14
  5a92f4:	e3a00000 	mov	r0, #0	; 0x0
  5a92f8:	e5cd0155 	strb	r0, [sp, #341]
  5a92fc:	ec5bab17 	vmov	sl, fp, d7
  5a9300:	e18ca0f1 	strd	sl, [ip, r1]
  5a9304:	e8980003 	ldm	r8, {r0, r1}
  5a9308:	e8830003 	stm	r3, {r0, r1}
  5a930c:	e1a01006 	mov	r1, r6
  5a9310:	e59d0010 	ldr	r0, [sp, #16]
  5a9314:	e12fff37 	blx	r7
  5a9318:	e1a00005 	mov	r0, r5
  5a931c:	eb11bd69 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a9320:	e5dd92c8 	ldrb	r9, [sp, #712]
  5a9324:	e6af3079 	sxtb	r3, r9
  5a9328:	e3730001 	cmn	r3, #1	; 0x1
  5a932c:	0a000519 	beq	5aa798 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x1a70>
  5a9330:	e59db018 	ldr	fp, [sp, #24]
  5a9334:	e59da024 	ldr	sl, [sp, #36]
  5a9338:	e79b800a 	ldr	r8, [fp, sl]
  5a933c:	e5983000 	ldr	r3, [r8]
  5a9340:	e593367c 	ldr	r3, [r3, #1660]
  5a9344:	e3730001 	cmn	r3, #1	; 0x1
  5a9348:	0a0004dd 	beq	5aa6c4 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x199c>
  5a934c:	e59d0010 	ldr	r0, [sp, #16]
  5a9350:	e28d6e2a 	add	r6, sp, #672	; 0x2a0
  5a9354:	e59f19dc 	ldr	r1, [pc, #2524]	; 5a9d38 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x1010>
  5a9358:	e28d5f4f 	add	r5, sp, #316	; 0x13c
  5a935c:	e28dae33 	add	sl, sp, #816	; 0x330
  5a9360:	e5903000 	ldr	r3, [r0]
  5a9364:	e08f1001 	add	r1, pc, r1
  5a9368:	e1a00006 	mov	r0, r6
  5a936c:	e593701c 	ldr	r7, [r3, #28]
  5a9370:	ebffbf6c 	bl	599128 <_ZN7gameswf7StringIC1EPKc>
  5a9374:	eebf7b00 	fconstd	d7, #240
  5a9378:	e59db020 	ldr	fp, [sp, #32]
  5a937c:	e30f1e60 	movw	r1, #65120	; 0xfe60
  5a9380:	e3a03002 	mov	r3, #2	; 0x2
  5a9384:	e34f1fff 	movt	r1, #65535	; 0xffff
  5a9388:	e5cd313c 	strb	r3, [sp, #316]
  5a938c:	e3a03000 	mov	r3, #0	; 0x0
  5a9390:	e5cd313d 	strb	r3, [sp, #317]
  5a9394:	e2853004 	add	r3, r5, #4	; 0x4
  5a9398:	e1a02005 	mov	r2, r5
  5a939c:	ec598b17 	vmov	r8, r9, d7
  5a93a0:	e18a80f1 	strd	r8, [sl, r1]
  5a93a4:	e89b0003 	ldm	fp, {r0, r1}
  5a93a8:	e8830003 	stm	r3, {r0, r1}
  5a93ac:	e1a01006 	mov	r1, r6
  5a93b0:	e59d0010 	ldr	r0, [sp, #16]
  5a93b4:	e12fff37 	blx	r7
  5a93b8:	e1a00005 	mov	r0, r5
  5a93bc:	eb11bd41 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a93c0:	e5ddc2a0 	ldrb	ip, [sp, #672]
  5a93c4:	e6af307c 	sxtb	r3, ip
  5a93c8:	e3730001 	cmn	r3, #1	; 0x1
  5a93cc:	0a000519 	beq	5aa838 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x1b10>
  5a93d0:	e59d0010 	ldr	r0, [sp, #16]
  5a93d4:	e28d6fa3 	add	r6, sp, #652	; 0x28c
  5a93d8:	e59f195c 	ldr	r1, [pc, #2396]	; 5a9d3c <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x1014>
  5a93dc:	e28d5e13 	add	r5, sp, #304	; 0x130
  5a93e0:	e28dae33 	add	sl, sp, #816	; 0x330
  5a93e4:	e5903000 	ldr	r3, [r0]
  5a93e8:	e08f1001 	add	r1, pc, r1
  5a93ec:	e1a00006 	mov	r0, r6
  5a93f0:	e593701c 	ldr	r7, [r3, #28]
  5a93f4:	ebffbf4b 	bl	599128 <_ZN7gameswf7StringIC1EPKc>
  5a93f8:	e59d2018 	ldr	r2, [sp, #24]
  5a93fc:	e3a0c002 	mov	ip, #2	; 0x2
  5a9400:	e59d1024 	ldr	r1, [sp, #36]
  5a9404:	e59db020 	ldr	fp, [sp, #32]
  5a9408:	e7923001 	ldr	r3, [r2, r1]
  5a940c:	e30f1e60 	movw	r1, #65120	; 0xfe60
  5a9410:	e34f1fff 	movt	r1, #65535	; 0xffff
  5a9414:	e1a02005 	mov	r2, r5
  5a9418:	e5930000 	ldr	r0, [r3]
  5a941c:	e2853004 	add	r3, r5, #4	; 0x4
  5a9420:	e5900680 	ldr	r0, [r0, #1664]
  5a9424:	e5cdc130 	strb	ip, [sp, #304]
  5a9428:	e2800001 	add	r0, r0, #1	; 0x1
  5a942c:	ee070a10 	fmsr	s14, r0
  5a9430:	eeb87bc7 	fsitod	d7, s14
  5a9434:	e3a00000 	mov	r0, #0	; 0x0
  5a9438:	e5cd0131 	strb	r0, [sp, #305]
  5a943c:	ec598b17 	vmov	r8, r9, d7
  5a9440:	e18a80f1 	strd	r8, [sl, r1]
  5a9444:	e89b0003 	ldm	fp, {r0, r1}
  5a9448:	e8830003 	stm	r3, {r0, r1}
  5a944c:	e1a01006 	mov	r1, r6
  5a9450:	e59d0010 	ldr	r0, [sp, #16]
  5a9454:	e12fff37 	blx	r7
  5a9458:	e1a00005 	mov	r0, r5
  5a945c:	eb11bd19 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a9460:	e5ddc28c 	ldrb	ip, [sp, #652]
  5a9464:	e6af307c 	sxtb	r3, ip
  5a9468:	e3730001 	cmn	r3, #1	; 0x1
  5a946c:	0a0004cd 	beq	5aa7a8 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x1a80>
  5a9470:	e59d1018 	ldr	r1, [sp, #24]
  5a9474:	e28d6f9e 	add	r6, sp, #632	; 0x278
  5a9478:	e59d0024 	ldr	r0, [sp, #36]
  5a947c:	e28d5f49 	add	r5, sp, #292	; 0x124
  5a9480:	e7913000 	ldr	r3, [r1, r0]
  5a9484:	e5930000 	ldr	r0, [r3]
  5a9488:	ebfc3973 	bl	4b7a5c <_ZN6Player19getNewLevelProgressEv>
  5a948c:	e59d2010 	ldr	r2, [sp, #16]
  5a9490:	e59f18a8 	ldr	r1, [pc, #2216]	; 5a9d40 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x1018>
  5a9494:	e5923000 	ldr	r3, [r2]
  5a9498:	e08f1001 	add	r1, pc, r1
  5a949c:	e593701c 	ldr	r7, [r3, #28]
  5a94a0:	e1a08000 	mov	r8, r0
  5a94a4:	e1a00006 	mov	r0, r6
  5a94a8:	ebffbf1e 	bl	599128 <_ZN7gameswf7StringIC1EPKc>
  5a94ac:	ee068a90 	fmsr	s13, r8
  5a94b0:	eeb87be6 	fsitod	d7, s13
  5a94b4:	e59d9020 	ldr	r9, [sp, #32]
  5a94b8:	e30f1e60 	movw	r1, #65120	; 0xfe60
  5a94bc:	e28dce33 	add	ip, sp, #816	; 0x330
  5a94c0:	e3a03002 	mov	r3, #2	; 0x2
  5a94c4:	e34f1fff 	movt	r1, #65535	; 0xffff
  5a94c8:	e5cd3124 	strb	r3, [sp, #292]
  5a94cc:	e3a03000 	mov	r3, #0	; 0x0
  5a94d0:	e5cd3125 	strb	r3, [sp, #293]
  5a94d4:	e2853004 	add	r3, r5, #4	; 0x4
  5a94d8:	e1a02005 	mov	r2, r5
  5a94dc:	ec5bab17 	vmov	sl, fp, d7
  5a94e0:	e18ca0f1 	strd	sl, [ip, r1]
  5a94e4:	e8990003 	ldm	r9, {r0, r1}
  5a94e8:	e8830003 	stm	r3, {r0, r1}
  5a94ec:	e1a01006 	mov	r1, r6
  5a94f0:	e59d0010 	ldr	r0, [sp, #16]
  5a94f4:	e12fff37 	blx	r7
  5a94f8:	e1a00005 	mov	r0, r5
  5a94fc:	eb11bcf1 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a9500:	e5dda278 	ldrb	sl, [sp, #632]
  5a9504:	e6af307a 	sxtb	r3, sl
  5a9508:	e3730001 	cmn	r3, #1	; 0x1
  5a950c:	0a0004a9 	beq	5aa7b8 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x1a90>
  5a9510:	e59dc018 	ldr	ip, [sp, #24]
  5a9514:	e28d6f99 	add	r6, sp, #612	; 0x264
  5a9518:	e59db024 	ldr	fp, [sp, #36]
  5a951c:	e28d5f46 	add	r5, sp, #280	; 0x118
  5a9520:	e79c300b 	ldr	r3, [ip, fp]
  5a9524:	e5930000 	ldr	r0, [r3]
  5a9528:	ebfc3982 	bl	4b7b38 <_ZNK6Player19getOldLevelProgressEv>
  5a952c:	e59f1810 	ldr	r1, [pc, #2064]	; 5a9d44 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x101c>
  5a9530:	e08f1001 	add	r1, pc, r1
  5a9534:	ee080a10 	fmsr	s16, r0
  5a9538:	e59d0010 	ldr	r0, [sp, #16]
  5a953c:	eeb88bc8 	fsitod	d8, s16
  5a9540:	e5903000 	ldr	r3, [r0]
  5a9544:	e1a00006 	mov	r0, r6
  5a9548:	e593701c 	ldr	r7, [r3, #28]
  5a954c:	ebffbef5 	bl	599128 <_ZN7gameswf7StringIC1EPKc>
  5a9550:	e59d9020 	ldr	r9, [sp, #32]
  5a9554:	e30f1e60 	movw	r1, #65120	; 0xfe60
  5a9558:	e28dce33 	add	ip, sp, #816	; 0x330
  5a955c:	e3a03002 	mov	r3, #2	; 0x2
  5a9560:	e34f1fff 	movt	r1, #65535	; 0xffff
  5a9564:	e5cd3118 	strb	r3, [sp, #280]
  5a9568:	ec5bab18 	vmov	sl, fp, d8
  5a956c:	e3a03000 	mov	r3, #0	; 0x0
  5a9570:	e5cd3119 	strb	r3, [sp, #281]
  5a9574:	e18ca0f1 	strd	sl, [ip, r1]
  5a9578:	e8990003 	ldm	r9, {r0, r1}
  5a957c:	e2853004 	add	r3, r5, #4	; 0x4
  5a9580:	e1a02005 	mov	r2, r5
  5a9584:	e8830003 	stm	r3, {r0, r1}
  5a9588:	e1a01006 	mov	r1, r6
  5a958c:	e59d0010 	ldr	r0, [sp, #16]
  5a9590:	e12fff37 	blx	r7
  5a9594:	e1a00005 	mov	r0, r5
  5a9598:	eb11bcca 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a959c:	e5dda264 	ldrb	sl, [sp, #612]
  5a95a0:	e6af307a 	sxtb	r3, sl
  5a95a4:	e3730001 	cmn	r3, #1	; 0x1
  5a95a8:	0a000486 	beq	5aa7c8 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x1aa0>
  5a95ac:	e59dc018 	ldr	ip, [sp, #24]
  5a95b0:	e1a01008 	mov	r1, r8
  5a95b4:	e59db024 	ldr	fp, [sp, #36]
  5a95b8:	e28d6e25 	add	r6, sp, #592	; 0x250
  5a95bc:	e28d5f43 	add	r5, sp, #268	; 0x10c
  5a95c0:	e79ca00b 	ldr	sl, [ip, fp]
  5a95c4:	e59a0000 	ldr	r0, [sl]
  5a95c8:	ebfc3958 	bl	4b7b30 <_ZN6Player19setOldLevelProgressEi>
  5a95cc:	e59a3000 	ldr	r3, [sl]
  5a95d0:	e59f1770 	ldr	r1, [pc, #1904]	; 5a9d48 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x1020>
  5a95d4:	e1a00006 	mov	r0, r6
  5a95d8:	e593267c 	ldr	r2, [r3, #1660]
  5a95dc:	e08f1001 	add	r1, pc, r1
  5a95e0:	e5832680 	str	r2, [r3, #1664]
  5a95e4:	e59d2010 	ldr	r2, [sp, #16]
  5a95e8:	e5923000 	ldr	r3, [r2]
  5a95ec:	e593701c 	ldr	r7, [r3, #28]
  5a95f0:	ebffbecc 	bl	599128 <_ZN7gameswf7StringIC1EPKc>
  5a95f4:	e59a0000 	ldr	r0, [sl]
  5a95f8:	e28dae33 	add	sl, sp, #816	; 0x330
  5a95fc:	ebfc3832 	bl	4b76cc <_ZN6Player13getReputationEv>
  5a9600:	e59db020 	ldr	fp, [sp, #32]
  5a9604:	e30f1e60 	movw	r1, #65120	; 0xfe60
  5a9608:	e3a03002 	mov	r3, #2	; 0x2
  5a960c:	e34f1fff 	movt	r1, #65535	; 0xffff
  5a9610:	e5cd310c 	strb	r3, [sp, #268]
  5a9614:	e3a03000 	mov	r3, #0	; 0x0
  5a9618:	e5cd310d 	strb	r3, [sp, #269]
  5a961c:	e2853004 	add	r3, r5, #4	; 0x4
  5a9620:	e1a02005 	mov	r2, r5
  5a9624:	ee060a90 	fmsr	s13, r0
  5a9628:	eeb87be6 	fsitod	d7, s13
  5a962c:	ec598b17 	vmov	r8, r9, d7
  5a9630:	e18a80f1 	strd	r8, [sl, r1]
  5a9634:	e89b0003 	ldm	fp, {r0, r1}
  5a9638:	e8830003 	stm	r3, {r0, r1}
  5a963c:	e1a01006 	mov	r1, r6
  5a9640:	e59d0010 	ldr	r0, [sp, #16]
  5a9644:	e12fff37 	blx	r7
  5a9648:	e1a00005 	mov	r0, r5
  5a964c:	eb11bc9d 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a9650:	e5ddc250 	ldrb	ip, [sp, #592]
  5a9654:	e6af307c 	sxtb	r3, ip
  5a9658:	e3730001 	cmn	r3, #1	; 0x1
  5a965c:	0a00045d 	beq	5aa7d8 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x1ab0>
  5a9660:	e59d0010 	ldr	r0, [sp, #16]
  5a9664:	e28d6f8f 	add	r6, sp, #572	; 0x23c
  5a9668:	e59f16dc 	ldr	r1, [pc, #1756]	; 5a9d4c <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x1024>
  5a966c:	e28d5c01 	add	r5, sp, #256	; 0x100
  5a9670:	e28dae33 	add	sl, sp, #816	; 0x330
  5a9674:	e5903000 	ldr	r3, [r0]
  5a9678:	e08f1001 	add	r1, pc, r1
  5a967c:	e1a00006 	mov	r0, r6
  5a9680:	e593701c 	ldr	r7, [r3, #28]
  5a9684:	ebffbea7 	bl	599128 <_ZN7gameswf7StringIC1EPKc>
  5a9688:	ebfade03 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  5a968c:	e59d2018 	ldr	r2, [sp, #24]
  5a9690:	e59d1024 	ldr	r1, [sp, #36]
  5a9694:	e7923001 	ldr	r3, [r2, r1]
  5a9698:	e5933000 	ldr	r3, [r3]
  5a969c:	e593167c 	ldr	r1, [r3, #1660]
  5a96a0:	e2811001 	add	r1, r1, #1	; 0x1
  5a96a4:	ebfae656 	bl	463004 <_ZNK12StoryManager13getReputationEi>
  5a96a8:	e59db020 	ldr	fp, [sp, #32]
  5a96ac:	e30f1e60 	movw	r1, #65120	; 0xfe60
  5a96b0:	e3a03002 	mov	r3, #2	; 0x2
  5a96b4:	e34f1fff 	movt	r1, #65535	; 0xffff
  5a96b8:	e5cd3100 	strb	r3, [sp, #256]
  5a96bc:	e3a03000 	mov	r3, #0	; 0x0
  5a96c0:	e5cd3101 	strb	r3, [sp, #257]
  5a96c4:	e2853004 	add	r3, r5, #4	; 0x4
  5a96c8:	e1a02005 	mov	r2, r5
  5a96cc:	ee060a90 	fmsr	s13, r0
  5a96d0:	eeb87be6 	fsitod	d7, s13
  5a96d4:	ec598b17 	vmov	r8, r9, d7
  5a96d8:	e18a80f1 	strd	r8, [sl, r1]
  5a96dc:	e89b0003 	ldm	fp, {r0, r1}
  5a96e0:	e8830003 	stm	r3, {r0, r1}
  5a96e4:	e1a01006 	mov	r1, r6
  5a96e8:	e59d0010 	ldr	r0, [sp, #16]
  5a96ec:	e12fff37 	blx	r7
  5a96f0:	e1a00005 	mov	r0, r5
  5a96f4:	eb11bc73 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a96f8:	e5ddc23c 	ldrb	ip, [sp, #572]
  5a96fc:	e6af307c 	sxtb	r3, ip
  5a9700:	e3730001 	cmn	r3, #1	; 0x1
  5a9704:	0a000437 	beq	5aa7e8 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x1ac0>
  5a9708:	e59d01a8 	ldr	r0, [sp, #424]
  5a970c:	e28d1f6e 	add	r1, sp, #440	; 0x1b8
  5a9710:	e240000c 	sub	r0, r0, #12	; 0xc
  5a9714:	ebf96e51 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  5a9718:	e59d01ac 	ldr	r0, [sp, #428]
  5a971c:	e28d1f6d 	add	r1, sp, #436	; 0x1b4
  5a9720:	e240000c 	sub	r0, r0, #12	; 0xc
  5a9724:	ebf96e4d 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  5a9728:	e1a00004 	mov	r0, r4
  5a972c:	eb1b004b 	bl	c69860 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x31724>
  5a9730:	e59d1018 	ldr	r1, [sp, #24]
  5a9734:	e59d0038 	ldr	r0, [sp, #56]
  5a9738:	e59d232c 	ldr	r2, [sp, #812]
  5a973c:	e7913000 	ldr	r3, [r1, r0]
  5a9740:	e5933000 	ldr	r3, [r3]
  5a9744:	e1520003 	cmp	r2, r3
  5a9748:	1a000483 	bne	5aa95c <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x1c34>
  5a974c:	e28ddfcd 	add	sp, sp, #820	; 0x334
  5a9750:	ecbd8b02 	vldmia	sp!, {d8}
  5a9754:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5a9758:	e59d11a8 	ldr	r1, [sp, #424]
  5a975c:	e511600c 	ldr	r6, [r1, #-12]
  5a9760:	e3560000 	cmp	r6, #0	; 0x0
  5a9764:	0a00002b 	beq	5a9818 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0xaf0>
  5a9768:	e59d71ac 	ldr	r7, [sp, #428]
  5a976c:	e247a00c 	sub	sl, r7, #12	; 0xc
  5a9770:	e517200c 	ldr	r2, [r7, #-12]
  5a9774:	e59a3004 	ldr	r3, [sl, #4]
  5a9778:	e0828006 	add	r8, r2, r6
  5a977c:	e1580003 	cmp	r8, r3
  5a9780:	9a00032d 	bls	5aa43c <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x1714>
  5a9784:	e1580002 	cmp	r8, r2
  5a9788:	21a00008 	movcs	r0, r8
  5a978c:	31a00002 	movcc	r0, r2
  5a9790:	e1a01003 	mov	r1, r3
  5a9794:	e59d2008 	ldr	r2, [sp, #8]
  5a9798:	ebf999b3 	bl	40fe6c <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep9_S_createEjjRKS2_>
  5a979c:	e59a2000 	ldr	r2, [sl]
  5a97a0:	e3520000 	cmp	r2, #0	; 0x0
  5a97a4:	e1a09000 	mov	r9, r0
  5a97a8:	0280700c 	addeq	r7, r0, #12	; 0xc
  5a97ac:	1a0003ac 	bne	5aa664 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x193c>
  5a97b0:	e5892000 	str	r2, [r9]
  5a97b4:	e3a0a000 	mov	sl, #0	; 0x0
  5a97b8:	e589a008 	str	sl, [r9, #8]
  5a97bc:	e7c7a002 	strb	sl, [r7, r2]
  5a97c0:	e59d9030 	ldr	r9, [sp, #48]
  5a97c4:	e59db018 	ldr	fp, [sp, #24]
  5a97c8:	e79b3009 	ldr	r3, [fp, r9]
  5a97cc:	e59d91ac 	ldr	r9, [sp, #428]
  5a97d0:	e249900c 	sub	r9, r9, #12	; 0xc
  5a97d4:	e1590003 	cmp	r9, r3
  5a97d8:	1a000469 	bne	5aa984 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x1c5c>
  5a97dc:	e58d71ac 	str	r7, [sp, #428]
  5a97e0:	e59d11a8 	ldr	r1, [sp, #424]
  5a97e4:	e517200c 	ldr	r2, [r7, #-12]
  5a97e8:	e3560001 	cmp	r6, #1	; 0x1
  5a97ec:	e0870002 	add	r0, r7, r2
  5a97f0:	0a00031d 	beq	5aa46c <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x1744>
  5a97f4:	e1a02006 	mov	r2, r6
  5a97f8:	ebf71ded 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  5a97fc:	e59d21ac 	ldr	r2, [sp, #428]
  5a9800:	e3a03000 	mov	r3, #0	; 0x0
  5a9804:	e242100c 	sub	r1, r2, #12	; 0xc
  5a9808:	e0810008 	add	r0, r1, r8
  5a980c:	e5813008 	str	r3, [r1, #8]
  5a9810:	e502800c 	str	r8, [r2, #-12]
  5a9814:	e5c0300c 	strb	r3, [r0, #12]
  5a9818:	e59d81ac 	ldr	r8, [sp, #428]
  5a981c:	e248000c 	sub	r0, r8, #12	; 0xc
  5a9820:	e518200c 	ldr	r2, [r8, #-12]
  5a9824:	e3720113 	cmn	r2, #-1073741820	; 0xc0000004
  5a9828:	0a000442 	beq	5aa938 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x1c10>
  5a982c:	e5903004 	ldr	r3, [r0, #4]
  5a9830:	e2826001 	add	r6, r2, #1	; 0x1
  5a9834:	e1560003 	cmp	r6, r3
  5a9838:	8a000002 	bhi	5a9848 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0xb20>
  5a983c:	e5901008 	ldr	r1, [r0, #8]
  5a9840:	e3510000 	cmp	r1, #0	; 0x0
  5a9844:	da000362 	ble	5aa5d4 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x18ac>
  5a9848:	e59dc01c 	ldr	ip, [sp, #28]
  5a984c:	e158000c 	cmp	r8, ip
  5a9850:	8a00030e 	bhi	5aa490 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x1768>
  5a9854:	e088a002 	add	sl, r8, r2
  5a9858:	e15a000c 	cmp	sl, ip
  5a985c:	3a00030b 	bcc	5aa490 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x1768>
  5a9860:	e1560003 	cmp	r6, r3
  5a9864:	e59d301c 	ldr	r3, [sp, #28]
  5a9868:	e0687003 	rsb	r7, r8, r3
  5a986c:	0a00035e 	beq	5aa5ec <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x18c4>
  5a9870:	e1560002 	cmp	r6, r2
  5a9874:	20622006 	rsbcs	r2, r2, r6
  5a9878:	30622002 	rsbcc	r2, r2, r2
  5a987c:	e59d1008 	ldr	r1, [sp, #8]
  5a9880:	ebf9834e 	bl	40a5c0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep8_M_cloneERKS2_j>
  5a9884:	e59d1008 	ldr	r1, [sp, #8]
  5a9888:	e1a08000 	mov	r8, r0
  5a988c:	e59d01ac 	ldr	r0, [sp, #428]
  5a9890:	e240000c 	sub	r0, r0, #12	; 0xc
  5a9894:	ebf96df1 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  5a9898:	e58d81ac 	str	r8, [sp, #428]
  5a989c:	e518a00c 	ldr	sl, [r8, #-12]
  5a98a0:	e088a00a 	add	sl, r8, sl
  5a98a4:	e0887007 	add	r7, r8, r7
  5a98a8:	e5d72000 	ldrb	r2, [r7]
  5a98ac:	e3a03000 	mov	r3, #0	; 0x0
  5a98b0:	e5ca2000 	strb	r2, [sl]
  5a98b4:	e59d21ac 	ldr	r2, [sp, #428]
  5a98b8:	e242100c 	sub	r1, r2, #12	; 0xc
  5a98bc:	e0810006 	add	r0, r1, r6
  5a98c0:	e5813008 	str	r3, [r1, #8]
  5a98c4:	e1a01004 	mov	r1, r4
  5a98c8:	e502600c 	str	r6, [r2, #-12]
  5a98cc:	e3a02000 	mov	r2, #0	; 0x0
  5a98d0:	e5c0300c 	strb	r3, [r0, #12]
  5a98d4:	e59d0008 	ldr	r0, [sp, #8]
  5a98d8:	eb1a85d0 	bl	c4b020 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x12ee4>
  5a98dc:	e5dd31b0 	ldrb	r3, [sp, #432]
  5a98e0:	e3530000 	cmp	r3, #0	; 0x0
  5a98e4:	03a03004 	moveq	r3, #4	; 0x4
  5a98e8:	0afffd8a 	beq	5a8f18 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x1f0>
  5a98ec:	e59d21a8 	ldr	r2, [sp, #424]
  5a98f0:	e3a01000 	mov	r1, #0	; 0x0
  5a98f4:	e1a03001 	mov	r3, r1
  5a98f8:	e1a00005 	mov	r0, r5
  5a98fc:	e28d6f69 	add	r6, sp, #420	; 0x1a4
  5a9900:	e512200c 	ldr	r2, [r2, #-12]
  5a9904:	ebfaa99d 	bl	453f80 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE9_M_mutateEjjj>
  5a9908:	e59d3044 	ldr	r3, [sp, #68]
  5a990c:	e1a00006 	mov	r0, r6
  5a9910:	e513300c 	ldr	r3, [r3, #-12]
  5a9914:	e0843003 	add	r3, r4, r3
  5a9918:	e283106c 	add	r1, r3, #108	; 0x6c
  5a991c:	e593a008 	ldr	sl, [r3, #8]
  5a9920:	e35a0000 	cmp	sl, #0	; 0x0
  5a9924:	d3e0a10f 	mvnle	sl, #-1073741821	; 0xc0000003
  5a9928:	eb1a490f 	bl	c3bd6c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3c30>
  5a992c:	e1a00006 	mov	r0, r6
  5a9930:	eb1aa7d2 	bl	c53880 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x1b744>
  5a9934:	e1a09000 	mov	r9, r0
  5a9938:	e1a00006 	mov	r0, r6
  5a993c:	eb1a49e5 	bl	c3c0d8 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3f9c>
  5a9940:	e59d3044 	ldr	r3, [sp, #68]
  5a9944:	e513300c 	ldr	r3, [r3, #-12]
  5a9948:	e0843003 	add	r3, r4, r3
  5a994c:	e5933078 	ldr	r3, [r3, #120]
  5a9950:	e5932008 	ldr	r2, [r3, #8]
  5a9954:	e593100c 	ldr	r1, [r3, #12]
  5a9958:	e1520001 	cmp	r2, r1
  5a995c:	35d27000 	ldrbcc	r7, [r2]
  5a9960:	2a0001f8 	bcs	5aa148 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x1420>
  5a9964:	e5992018 	ldr	r2, [r9, #24]
  5a9968:	e6ef3077 	uxtb	r3, r7
  5a996c:	e7d28003 	ldrb	r8, [r2, r3]
  5a9970:	e2088008 	and	r8, r8, #8	; 0x8
  5a9974:	e6af8078 	sxtb	r8, r8
  5a9978:	e3580000 	cmp	r8, #0	; 0x0
  5a997c:	13a08000 	movne	r8, #0	; 0x0
  5a9980:	11a06008 	movne	r6, r8
  5a9984:	1a0001df 	bne	5aa108 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x13e0>
  5a9988:	e1a06008 	mov	r6, r8
  5a998c:	e1a03008 	mov	r3, r8
  5a9990:	e28d0f6f 	add	r0, sp, #444	; 0x1bc
  5a9994:	e58d000c 	str	r0, [sp, #12]
  5a9998:	e28dbe33 	add	fp, sp, #816	; 0x330
  5a999c:	e2888001 	add	r8, r8, #1	; 0x1
  5a99a0:	e08b2006 	add	r2, fp, r6
  5a99a4:	e2866001 	add	r6, r6, #1	; 0x1
  5a99a8:	e5427174 	strb	r7, [r2, #-372]
  5a99ac:	e59d2044 	ldr	r2, [sp, #68]
  5a99b0:	e512200c 	ldr	r2, [r2, #-12]
  5a99b4:	e0842002 	add	r2, r4, r2
  5a99b8:	e592b078 	ldr	fp, [r2, #120]
  5a99bc:	e59b2008 	ldr	r2, [fp, #8]
  5a99c0:	e59b100c 	ldr	r1, [fp, #12]
  5a99c4:	e1520001 	cmp	r2, r1
  5a99c8:	32822001 	addcc	r2, r2, #1	; 0x1
  5a99cc:	358b2008 	strcc	r2, [fp, #8]
  5a99d0:	2a0003b8 	bcs	5aa8b8 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x1b90>
  5a99d4:	e1510002 	cmp	r1, r2
  5a99d8:	85d27000 	ldrbhi	r7, [r2]
  5a99dc:	9a0003ad 	bls	5aa898 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x1b70>
  5a99e0:	e158000a 	cmp	r8, sl
  5a99e4:	3a00018f 	bcc	5aa028 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x1300>
  5a99e8:	e1a02006 	mov	r2, r6
  5a99ec:	e1a00005 	mov	r0, r5
  5a99f0:	e28d1f6f 	add	r1, sp, #444	; 0x1bc
  5a99f4:	eb0024f3 	bl	5b2dc8 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6appendEPKcj>
  5a99f8:	e3770001 	cmn	r7, #1	; 0x1
  5a99fc:	0a0001de 	beq	5aa17c <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x1454>
  5a9a00:	e59d3044 	ldr	r3, [sp, #68]
  5a9a04:	e3a02000 	mov	r2, #0	; 0x0
  5a9a08:	e513300c 	ldr	r3, [r3, #-12]
  5a9a0c:	e0843003 	add	r3, r4, r3
  5a9a10:	e5832008 	str	r2, [r3, #8]
  5a9a14:	eafffd46 	b	5a8f34 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x20c>
  5a9a18:	e59d11a8 	ldr	r1, [sp, #424]
  5a9a1c:	e511600c 	ldr	r6, [r1, #-12]
  5a9a20:	e3560000 	cmp	r6, #0	; 0x0
  5a9a24:	0a00002b 	beq	5a9ad8 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0xdb0>
  5a9a28:	e59d71ac 	ldr	r7, [sp, #428]
  5a9a2c:	e247a00c 	sub	sl, r7, #12	; 0xc
  5a9a30:	e517200c 	ldr	r2, [r7, #-12]
  5a9a34:	e59a3004 	ldr	r3, [sl, #4]
  5a9a38:	e0828006 	add	r8, r2, r6
  5a9a3c:	e1580003 	cmp	r8, r3
  5a9a40:	9a000281 	bls	5aa44c <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x1724>
  5a9a44:	e1580002 	cmp	r8, r2
  5a9a48:	21a00008 	movcs	r0, r8
  5a9a4c:	31a00002 	movcc	r0, r2
  5a9a50:	e1a01003 	mov	r1, r3
  5a9a54:	e59d2008 	ldr	r2, [sp, #8]
  5a9a58:	ebf99903 	bl	40fe6c <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep9_S_createEjjRKS2_>
  5a9a5c:	e59a2000 	ldr	r2, [sl]
  5a9a60:	e3520000 	cmp	r2, #0	; 0x0
  5a9a64:	e1a09000 	mov	r9, r0
  5a9a68:	0280700c 	addeq	r7, r0, #12	; 0xc
  5a9a6c:	1a000304 	bne	5aa684 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x195c>
  5a9a70:	e5892000 	str	r2, [r9]
  5a9a74:	e3a0a000 	mov	sl, #0	; 0x0
  5a9a78:	e589a008 	str	sl, [r9, #8]
  5a9a7c:	e7c7a002 	strb	sl, [r7, r2]
  5a9a80:	e59dc018 	ldr	ip, [sp, #24]
  5a9a84:	e59db030 	ldr	fp, [sp, #48]
  5a9a88:	e59d91ac 	ldr	r9, [sp, #428]
  5a9a8c:	e79c300b 	ldr	r3, [ip, fp]
  5a9a90:	e249900c 	sub	r9, r9, #12	; 0xc
  5a9a94:	e1590003 	cmp	r9, r3
  5a9a98:	1a0003c2 	bne	5aa9a8 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x1c80>
  5a9a9c:	e58d71ac 	str	r7, [sp, #428]
  5a9aa0:	e59d11a8 	ldr	r1, [sp, #424]
  5a9aa4:	e517200c 	ldr	r2, [r7, #-12]
  5a9aa8:	e3560001 	cmp	r6, #1	; 0x1
  5a9aac:	e0870002 	add	r0, r7, r2
  5a9ab0:	0a000270 	beq	5aa478 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x1750>
  5a9ab4:	e1a02006 	mov	r2, r6
  5a9ab8:	ebf71d3d 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  5a9abc:	e59d21ac 	ldr	r2, [sp, #428]
  5a9ac0:	e3a03000 	mov	r3, #0	; 0x0
  5a9ac4:	e242100c 	sub	r1, r2, #12	; 0xc
  5a9ac8:	e0810008 	add	r0, r1, r8
  5a9acc:	e5813008 	str	r3, [r1, #8]
  5a9ad0:	e502800c 	str	r8, [r2, #-12]
  5a9ad4:	e5c0300c 	strb	r3, [r0, #12]
  5a9ad8:	e59d81ac 	ldr	r8, [sp, #428]
  5a9adc:	e248000c 	sub	r0, r8, #12	; 0xc
  5a9ae0:	e518200c 	ldr	r2, [r8, #-12]
  5a9ae4:	e3720113 	cmn	r2, #-1073741820	; 0xc0000004
  5a9ae8:	0a000398 	beq	5aa950 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x1c28>
  5a9aec:	e5903004 	ldr	r3, [r0, #4]
  5a9af0:	e2826001 	add	r6, r2, #1	; 0x1
  5a9af4:	e1560003 	cmp	r6, r3
  5a9af8:	8a000002 	bhi	5a9b08 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0xde0>
  5a9afc:	e5901008 	ldr	r1, [r0, #8]
  5a9b00:	e3510000 	cmp	r1, #0	; 0x0
  5a9b04:	da0002af 	ble	5aa5c8 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x18a0>
  5a9b08:	e59d101c 	ldr	r1, [sp, #28]
  5a9b0c:	e1580001 	cmp	r8, r1
  5a9b10:	8a00026f 	bhi	5aa4d4 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x17ac>
  5a9b14:	e088a002 	add	sl, r8, r2
  5a9b18:	e15a0001 	cmp	sl, r1
  5a9b1c:	3a00026c 	bcc	5aa4d4 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x17ac>
  5a9b20:	e59d101c 	ldr	r1, [sp, #28]
  5a9b24:	e1560003 	cmp	r6, r3
  5a9b28:	e0687001 	rsb	r7, r8, r1
  5a9b2c:	0a0002c8 	beq	5aa654 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x192c>
  5a9b30:	e1560002 	cmp	r6, r2
  5a9b34:	20622006 	rsbcs	r2, r2, r6
  5a9b38:	30622002 	rsbcc	r2, r2, r2
  5a9b3c:	e59d1008 	ldr	r1, [sp, #8]
  5a9b40:	ebf9829e 	bl	40a5c0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep8_M_cloneERKS2_j>
  5a9b44:	e59d1008 	ldr	r1, [sp, #8]
  5a9b48:	e1a08000 	mov	r8, r0
  5a9b4c:	e59d01ac 	ldr	r0, [sp, #428]
  5a9b50:	e240000c 	sub	r0, r0, #12	; 0xc
  5a9b54:	ebf96d41 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  5a9b58:	e58d81ac 	str	r8, [sp, #428]
  5a9b5c:	e518a00c 	ldr	sl, [r8, #-12]
  5a9b60:	e088a00a 	add	sl, r8, sl
  5a9b64:	e0887007 	add	r7, r8, r7
  5a9b68:	e5d72000 	ldrb	r2, [r7]
  5a9b6c:	e3a03000 	mov	r3, #0	; 0x0
  5a9b70:	e5ca2000 	strb	r2, [sl]
  5a9b74:	e59d21ac 	ldr	r2, [sp, #428]
  5a9b78:	e242100c 	sub	r1, r2, #12	; 0xc
  5a9b7c:	e0810006 	add	r0, r1, r6
  5a9b80:	e5813008 	str	r3, [r1, #8]
  5a9b84:	e1a01004 	mov	r1, r4
  5a9b88:	e502600c 	str	r6, [r2, #-12]
  5a9b8c:	e3a02000 	mov	r2, #0	; 0x0
  5a9b90:	e5c0300c 	strb	r3, [r0, #12]
  5a9b94:	e59d0008 	ldr	r0, [sp, #8]
  5a9b98:	eb1a8520 	bl	c4b020 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x12ee4>
  5a9b9c:	e5dd31b0 	ldrb	r3, [sp, #432]
  5a9ba0:	e3530000 	cmp	r3, #0	; 0x0
  5a9ba4:	03a03004 	moveq	r3, #4	; 0x4
  5a9ba8:	0afffd33 	beq	5a907c <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x354>
  5a9bac:	e59d21a8 	ldr	r2, [sp, #424]
  5a9bb0:	e3a01000 	mov	r1, #0	; 0x0
  5a9bb4:	e1a03001 	mov	r3, r1
  5a9bb8:	e1a00005 	mov	r0, r5
  5a9bbc:	e512200c 	ldr	r2, [r2, #-12]
  5a9bc0:	ebfaa8ee 	bl	453f80 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE9_M_mutateEjjj>
  5a9bc4:	e59d3044 	ldr	r3, [sp, #68]
  5a9bc8:	e59d000c 	ldr	r0, [sp, #12]
  5a9bcc:	e513300c 	ldr	r3, [r3, #-12]
  5a9bd0:	e0843003 	add	r3, r4, r3
  5a9bd4:	e283106c 	add	r1, r3, #108	; 0x6c
  5a9bd8:	e593a008 	ldr	sl, [r3, #8]
  5a9bdc:	e35a0000 	cmp	sl, #0	; 0x0
  5a9be0:	d3e0a10f 	mvnle	sl, #-1073741821	; 0xc0000003
  5a9be4:	eb1a4860 	bl	c3bd6c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3c30>
  5a9be8:	e59d000c 	ldr	r0, [sp, #12]
  5a9bec:	eb1aa723 	bl	c53880 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x1b744>
  5a9bf0:	e1a09000 	mov	r9, r0
  5a9bf4:	e59d000c 	ldr	r0, [sp, #12]
  5a9bf8:	eb1a4936 	bl	c3c0d8 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3f9c>
  5a9bfc:	e59d3044 	ldr	r3, [sp, #68]
  5a9c00:	e513300c 	ldr	r3, [r3, #-12]
  5a9c04:	e0843003 	add	r3, r4, r3
  5a9c08:	e5933078 	ldr	r3, [r3, #120]
  5a9c0c:	e5932008 	ldr	r2, [r3, #8]
  5a9c10:	e593100c 	ldr	r1, [r3, #12]
  5a9c14:	e1520001 	cmp	r2, r1
  5a9c18:	35d27000 	ldrbcc	r7, [r2]
  5a9c1c:	2a0001a0 	bcs	5aa2a4 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x157c>
  5a9c20:	e5992018 	ldr	r2, [r9, #24]
  5a9c24:	e6ef3077 	uxtb	r3, r7
  5a9c28:	e7d28003 	ldrb	r8, [r2, r3]
  5a9c2c:	e2088008 	and	r8, r8, #8	; 0x8
  5a9c30:	e6af8078 	sxtb	r8, r8
  5a9c34:	e3580000 	cmp	r8, #0	; 0x0
  5a9c38:	13a08000 	movne	r8, #0	; 0x0
  5a9c3c:	11a06008 	movne	r6, r8
  5a9c40:	1a000187 	bne	5aa264 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x153c>
  5a9c44:	e1a06008 	mov	r6, r8
  5a9c48:	e1a03008 	mov	r3, r8
  5a9c4c:	e28d2f6f 	add	r2, sp, #444	; 0x1bc
  5a9c50:	e58d2014 	str	r2, [sp, #20]
  5a9c54:	e28d0e33 	add	r0, sp, #816	; 0x330
  5a9c58:	e2888001 	add	r8, r8, #1	; 0x1
  5a9c5c:	e0802006 	add	r2, r0, r6
  5a9c60:	e2866001 	add	r6, r6, #1	; 0x1
  5a9c64:	e5427174 	strb	r7, [r2, #-372]
  5a9c68:	e59d2044 	ldr	r2, [sp, #68]
  5a9c6c:	e512200c 	ldr	r2, [r2, #-12]
  5a9c70:	e0842002 	add	r2, r4, r2
  5a9c74:	e592b078 	ldr	fp, [r2, #120]
  5a9c78:	e59b2008 	ldr	r2, [fp, #8]
  5a9c7c:	e59b100c 	ldr	r1, [fp, #12]
  5a9c80:	e1520001 	cmp	r2, r1
  5a9c84:	32822001 	addcc	r2, r2, #1	; 0x1
  5a9c88:	358b2008 	strcc	r2, [fp, #8]
  5a9c8c:	2a0002f5 	bcs	5aa868 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x1b40>
  5a9c90:	e1510002 	cmp	r1, r2
  5a9c94:	85d27000 	ldrbhi	r7, [r2]
  5a9c98:	9a0002ea 	bls	5aa848 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x1b20>
  5a9c9c:	e158000a 	cmp	r8, sl
  5a9ca0:	3a000137 	bcc	5aa184 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x145c>
  5a9ca4:	e1a02006 	mov	r2, r6
  5a9ca8:	e1a00005 	mov	r0, r5
  5a9cac:	e28d1f6f 	add	r1, sp, #444	; 0x1bc
  5a9cb0:	eb002444 	bl	5b2dc8 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6appendEPKcj>
  5a9cb4:	e3770001 	cmn	r7, #1	; 0x1
  5a9cb8:	0a000186 	beq	5aa2d8 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x15b0>
  5a9cbc:	e59d3044 	ldr	r3, [sp, #68]
  5a9cc0:	e3a02000 	mov	r2, #0	; 0x0
  5a9cc4:	e513300c 	ldr	r3, [r3, #-12]
  5a9cc8:	e0843003 	add	r3, r4, r3
  5a9ccc:	e5832008 	str	r2, [r3, #8]
  5a9cd0:	eafffcf0 	b	5a9098 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x370>
  5a9cd4:	00004038 	.word	0x00004038
  5a9cd8:	008dc758 	.word	0x008dc758
  5a9cdc:	00003748 	.word	0x00003748
  5a9ce0:	00001670 	.word	0x00001670
  5a9ce4:	007a71a0 	.word	0x007a71a0
  5a9ce8:	000041b8 	.word	0x000041b8
  5a9cec:	007ed93c 	.word	0x007ed93c
  5a9cf0:	007fd658 	.word	0x007fd658
  5a9cf4:	007fd648 	.word	0x007fd648
  5a9cf8:	007fd630 	.word	0x007fd630
  5a9cfc:	007fd620 	.word	0x007fd620
  5a9d00:	007a703c 	.word	0x007a703c
  5a9d04:	007ed7c0 	.word	0x007ed7c0
  5a9d08:	007fd4e4 	.word	0x007fd4e4
  5a9d0c:	007fd4d4 	.word	0x007fd4d4
  5a9d10:	007fd4c8 	.word	0x007fd4c8
  5a9d14:	007fd4bc 	.word	0x007fd4bc
  5a9d18:	007a6ee8 	.word	0x007a6ee8
  5a9d1c:	007ed654 	.word	0x007ed654
  5a9d20:	007fd368 	.word	0x007fd368
  5a9d24:	007fd358 	.word	0x007fd358
  5a9d28:	007fd34c 	.word	0x007fd34c
  5a9d2c:	007fd340 	.word	0x007fd340
  5a9d30:	007a6d7c 	.word	0x007a6d7c
  5a9d34:	007a6d28 	.word	0x007a6d28
  5a9d38:	007a6c80 	.word	0x007a6c80
  5a9d3c:	007a6c08 	.word	0x007a6c08
  5a9d40:	007a6b6c 	.word	0x007a6b6c
  5a9d44:	007a6aec 	.word	0x007a6aec
  5a9d48:	007a6a58 	.word	0x007a6a58
  5a9d4c:	007a69d0 	.word	0x007a69d0
  5a9d50:	007a5904 	.word	0x007a5904
  5a9d54:	00782474 	.word	0x00782474
  5a9d58:	00782468 	.word	0x00782468
  5a9d5c:	0078245c 	.word	0x0078245c
  5a9d60:	0078244c 	.word	0x0078244c
  5a9d64:	00782440 	.word	0x00782440
  5a9d68:	00782434 	.word	0x00782434
  5a9d6c:	e59d11a8 	ldr	r1, [sp, #424]
  5a9d70:	e511600c 	ldr	r6, [r1, #-12]
  5a9d74:	e3560000 	cmp	r6, #0	; 0x0
  5a9d78:	0a00002b 	beq	5a9e2c <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x1104>
  5a9d7c:	e59d71ac 	ldr	r7, [sp, #428]
  5a9d80:	e247a00c 	sub	sl, r7, #12	; 0xc
  5a9d84:	e517200c 	ldr	r2, [r7, #-12]
  5a9d88:	e59a3004 	ldr	r3, [sl, #4]
  5a9d8c:	e0828006 	add	r8, r2, r6
  5a9d90:	e1580003 	cmp	r8, r3
  5a9d94:	9a0001b0 	bls	5aa45c <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x1734>
  5a9d98:	e1580002 	cmp	r8, r2
  5a9d9c:	21a00008 	movcs	r0, r8
  5a9da0:	31a00002 	movcc	r0, r2
  5a9da4:	e1a01003 	mov	r1, r3
  5a9da8:	e59d2008 	ldr	r2, [sp, #8]
  5a9dac:	ebf9982e 	bl	40fe6c <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep9_S_createEjjRKS2_>
  5a9db0:	e59a2000 	ldr	r2, [sl]
  5a9db4:	e3520000 	cmp	r2, #0	; 0x0
  5a9db8:	e1a09000 	mov	r9, r0
  5a9dbc:	0280700c 	addeq	r7, r0, #12	; 0xc
  5a9dc0:	1a000237 	bne	5aa6a4 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x197c>
  5a9dc4:	e5892000 	str	r2, [r9]
  5a9dc8:	e3a0a000 	mov	sl, #0	; 0x0
  5a9dcc:	e589a008 	str	sl, [r9, #8]
  5a9dd0:	e7c7a002 	strb	sl, [r7, r2]
  5a9dd4:	e59d9030 	ldr	r9, [sp, #48]
  5a9dd8:	e59db018 	ldr	fp, [sp, #24]
  5a9ddc:	e79b3009 	ldr	r3, [fp, r9]
  5a9de0:	e59d91ac 	ldr	r9, [sp, #428]
  5a9de4:	e249900c 	sub	r9, r9, #12	; 0xc
  5a9de8:	e1590003 	cmp	r9, r3
  5a9dec:	1a0002f6 	bne	5aa9cc <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x1ca4>
  5a9df0:	e58d71ac 	str	r7, [sp, #428]
  5a9df4:	e59d11a8 	ldr	r1, [sp, #424]
  5a9df8:	e517200c 	ldr	r2, [r7, #-12]
  5a9dfc:	e3560001 	cmp	r6, #1	; 0x1
  5a9e00:	e0870002 	add	r0, r7, r2
  5a9e04:	0a00019e 	beq	5aa484 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x175c>
  5a9e08:	e1a02006 	mov	r2, r6
  5a9e0c:	ebf71c68 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  5a9e10:	e59d21ac 	ldr	r2, [sp, #428]
  5a9e14:	e3a03000 	mov	r3, #0	; 0x0
  5a9e18:	e242100c 	sub	r1, r2, #12	; 0xc
  5a9e1c:	e0810008 	add	r0, r1, r8
  5a9e20:	e5813008 	str	r3, [r1, #8]
  5a9e24:	e502800c 	str	r8, [r2, #-12]
  5a9e28:	e5c0300c 	strb	r3, [r0, #12]
  5a9e2c:	e59d81ac 	ldr	r8, [sp, #428]
  5a9e30:	e248000c 	sub	r0, r8, #12	; 0xc
  5a9e34:	e518200c 	ldr	r2, [r8, #-12]
  5a9e38:	e3720113 	cmn	r2, #-1073741820	; 0xc0000004
  5a9e3c:	0a0002c0 	beq	5aa944 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x1c1c>
  5a9e40:	e5903004 	ldr	r3, [r0, #4]
  5a9e44:	e2826001 	add	r6, r2, #1	; 0x1
  5a9e48:	e1560003 	cmp	r6, r3
  5a9e4c:	8a000002 	bhi	5a9e5c <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x1134>
  5a9e50:	e5901008 	ldr	r1, [r0, #8]
  5a9e54:	e3510000 	cmp	r1, #0	; 0x0
  5a9e58:	da0001e0 	ble	5aa5e0 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x18b8>
  5a9e5c:	e59dc01c 	ldr	ip, [sp, #28]
  5a9e60:	e158000c 	cmp	r8, ip
  5a9e64:	8a0001ab 	bhi	5aa518 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x17f0>
  5a9e68:	e088a002 	add	sl, r8, r2
  5a9e6c:	e15a000c 	cmp	sl, ip
  5a9e70:	3a0001a8 	bcc	5aa518 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x17f0>
  5a9e74:	e59d101c 	ldr	r1, [sp, #28]
  5a9e78:	e1560003 	cmp	r6, r3
  5a9e7c:	e0687001 	rsb	r7, r8, r1
  5a9e80:	0a0001ef 	beq	5aa644 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x191c>
  5a9e84:	e1560002 	cmp	r6, r2
  5a9e88:	20622006 	rsbcs	r2, r2, r6
  5a9e8c:	30622002 	rsbcc	r2, r2, r2
  5a9e90:	e59d1008 	ldr	r1, [sp, #8]
  5a9e94:	ebf981c9 	bl	40a5c0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep8_M_cloneERKS2_j>
  5a9e98:	e59d1008 	ldr	r1, [sp, #8]
  5a9e9c:	e1a08000 	mov	r8, r0
  5a9ea0:	e59d01ac 	ldr	r0, [sp, #428]
  5a9ea4:	e240000c 	sub	r0, r0, #12	; 0xc
  5a9ea8:	ebf96c6c 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  5a9eac:	e58d81ac 	str	r8, [sp, #428]
  5a9eb0:	e518a00c 	ldr	sl, [r8, #-12]
  5a9eb4:	e088a00a 	add	sl, r8, sl
  5a9eb8:	e0887007 	add	r7, r8, r7
  5a9ebc:	e5d72000 	ldrb	r2, [r7]
  5a9ec0:	e3a03000 	mov	r3, #0	; 0x0
  5a9ec4:	e5ca2000 	strb	r2, [sl]
  5a9ec8:	e59d21ac 	ldr	r2, [sp, #428]
  5a9ecc:	e242100c 	sub	r1, r2, #12	; 0xc
  5a9ed0:	e0810006 	add	r0, r1, r6
  5a9ed4:	e5813008 	str	r3, [r1, #8]
  5a9ed8:	e1a01004 	mov	r1, r4
  5a9edc:	e502600c 	str	r6, [r2, #-12]
  5a9ee0:	e3a02000 	mov	r2, #0	; 0x0
  5a9ee4:	e5c0300c 	strb	r3, [r0, #12]
  5a9ee8:	e59d0008 	ldr	r0, [sp, #8]
  5a9eec:	eb1a844b 	bl	c4b020 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x12ee4>
  5a9ef0:	e5dd31b0 	ldrb	r3, [sp, #432]
  5a9ef4:	e3530000 	cmp	r3, #0	; 0x0
  5a9ef8:	03a03004 	moveq	r3, #4	; 0x4
  5a9efc:	0afffcbd 	beq	5a91f8 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x4d0>
  5a9f00:	e59d21a8 	ldr	r2, [sp, #424]
  5a9f04:	e3a01000 	mov	r1, #0	; 0x0
  5a9f08:	e1a03001 	mov	r3, r1
  5a9f0c:	e1a00005 	mov	r0, r5
  5a9f10:	e512200c 	ldr	r2, [r2, #-12]
  5a9f14:	ebfaa819 	bl	453f80 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE9_M_mutateEjjj>
  5a9f18:	e59d3044 	ldr	r3, [sp, #68]
  5a9f1c:	e59d000c 	ldr	r0, [sp, #12]
  5a9f20:	e513300c 	ldr	r3, [r3, #-12]
  5a9f24:	e0843003 	add	r3, r4, r3
  5a9f28:	e283106c 	add	r1, r3, #108	; 0x6c
  5a9f2c:	e593a008 	ldr	sl, [r3, #8]
  5a9f30:	e35a0000 	cmp	sl, #0	; 0x0
  5a9f34:	d3e0a10f 	mvnle	sl, #-1073741821	; 0xc0000003
  5a9f38:	eb1a478b 	bl	c3bd6c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3c30>
  5a9f3c:	e59d000c 	ldr	r0, [sp, #12]
  5a9f40:	eb1aa64e 	bl	c53880 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x1b744>
  5a9f44:	e1a09000 	mov	r9, r0
  5a9f48:	e59d000c 	ldr	r0, [sp, #12]
  5a9f4c:	eb1a4861 	bl	c3c0d8 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3f9c>
  5a9f50:	e59d3044 	ldr	r3, [sp, #68]
  5a9f54:	e513300c 	ldr	r3, [r3, #-12]
  5a9f58:	e0843003 	add	r3, r4, r3
  5a9f5c:	e5933078 	ldr	r3, [r3, #120]
  5a9f60:	e5932008 	ldr	r2, [r3, #8]
  5a9f64:	e593100c 	ldr	r1, [r3, #12]
  5a9f68:	e1520001 	cmp	r2, r1
  5a9f6c:	35d27000 	ldrbcc	r7, [r2]
  5a9f70:	2a000122 	bcs	5aa400 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x16d8>
  5a9f74:	e5992018 	ldr	r2, [r9, #24]
  5a9f78:	e6ef3077 	uxtb	r3, r7
  5a9f7c:	e7d28003 	ldrb	r8, [r2, r3]
  5a9f80:	e2088008 	and	r8, r8, #8	; 0x8
  5a9f84:	e6af8078 	sxtb	r8, r8
  5a9f88:	e3580000 	cmp	r8, #0	; 0x0
  5a9f8c:	13a08000 	movne	r8, #0	; 0x0
  5a9f90:	11a06008 	movne	r6, r8
  5a9f94:	1a000109 	bne	5aa3c0 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x1698>
  5a9f98:	e1a06008 	mov	r6, r8
  5a9f9c:	e1a03008 	mov	r3, r8
  5a9fa0:	e28d0f6f 	add	r0, sp, #444	; 0x1bc
  5a9fa4:	e58d0014 	str	r0, [sp, #20]
  5a9fa8:	e28dbe33 	add	fp, sp, #816	; 0x330
  5a9fac:	e2888001 	add	r8, r8, #1	; 0x1
  5a9fb0:	e08b2006 	add	r2, fp, r6
  5a9fb4:	e2866001 	add	r6, r6, #1	; 0x1
  5a9fb8:	e5427174 	strb	r7, [r2, #-372]
  5a9fbc:	e59d2044 	ldr	r2, [sp, #68]
  5a9fc0:	e512200c 	ldr	r2, [r2, #-12]
  5a9fc4:	e0842002 	add	r2, r4, r2
  5a9fc8:	e592b078 	ldr	fp, [r2, #120]
  5a9fcc:	e59b2008 	ldr	r2, [fp, #8]
  5a9fd0:	e59b100c 	ldr	r1, [fp, #12]
  5a9fd4:	e1520001 	cmp	r2, r1
  5a9fd8:	32822001 	addcc	r2, r2, #1	; 0x1
  5a9fdc:	358b2008 	strcc	r2, [fp, #8]
  5a9fe0:	2a000248 	bcs	5aa908 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x1be0>
  5a9fe4:	e1510002 	cmp	r1, r2
  5a9fe8:	85d27000 	ldrbhi	r7, [r2]
  5a9fec:	9a00023d 	bls	5aa8e8 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x1bc0>
  5a9ff0:	e158000a 	cmp	r8, sl
  5a9ff4:	3a0000b9 	bcc	5aa2e0 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x15b8>
  5a9ff8:	e1a02006 	mov	r2, r6
  5a9ffc:	e1a00005 	mov	r0, r5
  5aa000:	e28d1f6f 	add	r1, sp, #444	; 0x1bc
  5aa004:	eb00236f 	bl	5b2dc8 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6appendEPKcj>
  5aa008:	e3770001 	cmn	r7, #1	; 0x1
  5aa00c:	0a000108 	beq	5aa434 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x170c>
  5aa010:	e59d3044 	ldr	r3, [sp, #68]
  5aa014:	e3a02000 	mov	r2, #0	; 0x0
  5aa018:	e513300c 	ldr	r3, [r3, #-12]
  5aa01c:	e0843003 	add	r3, r4, r3
  5aa020:	e5832008 	str	r2, [r3, #8]
  5aa024:	eafffc7a 	b	5a9214 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x4ec>
  5aa028:	e3770001 	cmn	r7, #1	; 0x1
  5aa02c:	0a00004e 	beq	5aa16c <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x1444>
  5aa030:	e5991018 	ldr	r1, [r9, #24]
  5aa034:	e6ef2077 	uxtb	r2, r7
  5aa038:	e7d12002 	ldrb	r2, [r1, r2]
  5aa03c:	e2022008 	and	r2, r2, #8	; 0x8
  5aa040:	e6af2072 	sxtb	r2, r2
  5aa044:	e3520000 	cmp	r2, #0	; 0x0
  5aa048:	1a00002e 	bne	5aa108 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x13e0>
  5aa04c:	e3560080 	cmp	r6, #128	; 0x80
  5aa050:	1afffe50 	bne	5a9998 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0xc70>
  5aa054:	e59d21a8 	ldr	r2, [sp, #424]
  5aa058:	e30fcffc 	movw	ip, #65532	; 0xfffc
  5aa05c:	e343cfff 	movt	ip, #16383	; 0x3fff
  5aa060:	e242100c 	sub	r1, r2, #12	; 0xc
  5aa064:	e512000c 	ldr	r0, [r2, #-12]
  5aa068:	e060c00c 	rsb	ip, r0, ip
  5aa06c:	e35c007f 	cmp	ip, #127	; 0x7f
  5aa070:	9a000240 	bls	5aa978 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x1c50>
  5aa074:	e591c004 	ldr	ip, [r1, #4]
  5aa078:	e280b080 	add	fp, r0, #128	; 0x80
  5aa07c:	e15b000c 	cmp	fp, ip
  5aa080:	8a000003 	bhi	5aa094 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x136c>
  5aa084:	e5911008 	ldr	r1, [r1, #8]
  5aa088:	e3510000 	cmp	r1, #0	; 0x0
  5aa08c:	d59d100c 	ldrle	r1, [sp, #12]
  5aa090:	da00000f 	ble	5aa0d4 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x13ac>
  5aa094:	e59d100c 	ldr	r1, [sp, #12]
  5aa098:	e1520001 	cmp	r2, r1
  5aa09c:	8a00012e 	bhi	5aa55c <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x1834>
  5aa0a0:	e0820000 	add	r0, r2, r0
  5aa0a4:	e1510000 	cmp	r1, r0
  5aa0a8:	8a00012b 	bhi	5aa55c <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x1834>
  5aa0ac:	e59dc00c 	ldr	ip, [sp, #12]
  5aa0b0:	e1a00005 	mov	r0, r5
  5aa0b4:	e1a0100b 	mov	r1, fp
  5aa0b8:	e58d3004 	str	r3, [sp, #4]
  5aa0bc:	e062600c 	rsb	r6, r2, ip
  5aa0c0:	ebf997ec 	bl	410078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE7reserveEj>
  5aa0c4:	e59d21a8 	ldr	r2, [sp, #424]
  5aa0c8:	e59d3004 	ldr	r3, [sp, #4]
  5aa0cc:	e0821006 	add	r1, r2, r6
  5aa0d0:	e512000c 	ldr	r0, [r2, #-12]
  5aa0d4:	e0820000 	add	r0, r2, r0
  5aa0d8:	e3a02080 	mov	r2, #128	; 0x80
  5aa0dc:	e1a06003 	mov	r6, r3
  5aa0e0:	e58d3004 	str	r3, [sp, #4]
  5aa0e4:	ebf71bb2 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  5aa0e8:	e59d21a8 	ldr	r2, [sp, #424]
  5aa0ec:	e59d3004 	ldr	r3, [sp, #4]
  5aa0f0:	e242100c 	sub	r1, r2, #12	; 0xc
  5aa0f4:	e081000b 	add	r0, r1, fp
  5aa0f8:	e5813008 	str	r3, [r1, #8]
  5aa0fc:	e502b00c 	str	fp, [r2, #-12]
  5aa100:	e5c0300c 	strb	r3, [r0, #12]
  5aa104:	eafffe23 	b	5a9998 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0xc70>
  5aa108:	e1a02006 	mov	r2, r6
  5aa10c:	e1a00005 	mov	r0, r5
  5aa110:	e28d1f6f 	add	r1, sp, #444	; 0x1bc
  5aa114:	eb00232b 	bl	5b2dc8 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6appendEPKcj>
  5aa118:	e3a03000 	mov	r3, #0	; 0x0
  5aa11c:	e59d2044 	ldr	r2, [sp, #68]
  5aa120:	e3580000 	cmp	r8, #0	; 0x0
  5aa124:	e3a01000 	mov	r1, #0	; 0x0
  5aa128:	03833004 	orreq	r3, r3, #4	; 0x4
  5aa12c:	e512200c 	ldr	r2, [r2, #-12]
  5aa130:	e0842002 	add	r2, r4, r2
  5aa134:	e5821008 	str	r1, [r2, #8]
  5aa138:	0afffb76 	beq	5a8f18 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x1f0>
  5aa13c:	e3530000 	cmp	r3, #0	; 0x0
  5aa140:	1afffb74 	bne	5a8f18 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x1f0>
  5aa144:	eafffb7a 	b	5a8f34 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x20c>
  5aa148:	e1a00003 	mov	r0, r3
  5aa14c:	e5933000 	ldr	r3, [r3]
  5aa150:	e1a0e00f 	mov	lr, pc
  5aa154:	e593f024 	ldr	pc, [r3, #36]
  5aa158:	e3700001 	cmn	r0, #1	; 0x1
  5aa15c:	e1a07000 	mov	r7, r0
  5aa160:	03a08000 	moveq	r8, #0	; 0x0
  5aa164:	01a06008 	moveq	r6, r8
  5aa168:	1afffdfd 	bne	5a9964 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0xc3c>
  5aa16c:	e1a02006 	mov	r2, r6
  5aa170:	e1a00005 	mov	r0, r5
  5aa174:	e28d1f6f 	add	r1, sp, #444	; 0x1bc
  5aa178:	eb002312 	bl	5b2dc8 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6appendEPKcj>
  5aa17c:	e3a03002 	mov	r3, #2	; 0x2
  5aa180:	eaffffe5 	b	5aa11c <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x13f4>
  5aa184:	e3770001 	cmn	r7, #1	; 0x1
  5aa188:	0a00004e 	beq	5aa2c8 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x15a0>
  5aa18c:	e5991018 	ldr	r1, [r9, #24]
  5aa190:	e6ef2077 	uxtb	r2, r7
  5aa194:	e7d12002 	ldrb	r2, [r1, r2]
  5aa198:	e2022008 	and	r2, r2, #8	; 0x8
  5aa19c:	e6af2072 	sxtb	r2, r2
  5aa1a0:	e3520000 	cmp	r2, #0	; 0x0
  5aa1a4:	1a00002e 	bne	5aa264 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x153c>
  5aa1a8:	e3560080 	cmp	r6, #128	; 0x80
  5aa1ac:	1afffea8 	bne	5a9c54 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0xf2c>
  5aa1b0:	e59d21a8 	ldr	r2, [sp, #424]
  5aa1b4:	e30fcffc 	movw	ip, #65532	; 0xfffc
  5aa1b8:	e343cfff 	movt	ip, #16383	; 0x3fff
  5aa1bc:	e242100c 	sub	r1, r2, #12	; 0xc
  5aa1c0:	e512000c 	ldr	r0, [r2, #-12]
  5aa1c4:	e060c00c 	rsb	ip, r0, ip
  5aa1c8:	e35c007f 	cmp	ip, #127	; 0x7f
  5aa1cc:	9a0001e6 	bls	5aa96c <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x1c44>
  5aa1d0:	e591c004 	ldr	ip, [r1, #4]
  5aa1d4:	e280b080 	add	fp, r0, #128	; 0x80
  5aa1d8:	e15b000c 	cmp	fp, ip
  5aa1dc:	8a000003 	bhi	5aa1f0 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x14c8>
  5aa1e0:	e5911008 	ldr	r1, [r1, #8]
  5aa1e4:	e3510000 	cmp	r1, #0	; 0x0
  5aa1e8:	d59d1014 	ldrle	r1, [sp, #20]
  5aa1ec:	da00000f 	ble	5aa230 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x1508>
  5aa1f0:	e59dc014 	ldr	ip, [sp, #20]
  5aa1f4:	e152000c 	cmp	r2, ip
  5aa1f8:	8a0000e0 	bhi	5aa580 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x1858>
  5aa1fc:	e0820000 	add	r0, r2, r0
  5aa200:	e15c0000 	cmp	ip, r0
  5aa204:	8a0000dd 	bhi	5aa580 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x1858>
  5aa208:	e59dc014 	ldr	ip, [sp, #20]
  5aa20c:	e1a00005 	mov	r0, r5
  5aa210:	e1a0100b 	mov	r1, fp
  5aa214:	e58d3004 	str	r3, [sp, #4]
  5aa218:	e062600c 	rsb	r6, r2, ip
  5aa21c:	ebf99795 	bl	410078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE7reserveEj>
  5aa220:	e59d21a8 	ldr	r2, [sp, #424]
  5aa224:	e59d3004 	ldr	r3, [sp, #4]
  5aa228:	e0821006 	add	r1, r2, r6
  5aa22c:	e512000c 	ldr	r0, [r2, #-12]
  5aa230:	e0820000 	add	r0, r2, r0
  5aa234:	e3a02080 	mov	r2, #128	; 0x80
  5aa238:	e1a06003 	mov	r6, r3
  5aa23c:	e58d3004 	str	r3, [sp, #4]
  5aa240:	ebf71b5b 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  5aa244:	e59d21a8 	ldr	r2, [sp, #424]
  5aa248:	e59d3004 	ldr	r3, [sp, #4]
  5aa24c:	e242100c 	sub	r1, r2, #12	; 0xc
  5aa250:	e081000b 	add	r0, r1, fp
  5aa254:	e5813008 	str	r3, [r1, #8]
  5aa258:	e502b00c 	str	fp, [r2, #-12]
  5aa25c:	e5c0300c 	strb	r3, [r0, #12]
  5aa260:	eafffe7b 	b	5a9c54 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0xf2c>
  5aa264:	e1a02006 	mov	r2, r6
  5aa268:	e1a00005 	mov	r0, r5
  5aa26c:	e28d1f6f 	add	r1, sp, #444	; 0x1bc
  5aa270:	eb0022d4 	bl	5b2dc8 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6appendEPKcj>
  5aa274:	e3a03000 	mov	r3, #0	; 0x0
  5aa278:	e59d2044 	ldr	r2, [sp, #68]
  5aa27c:	e3580000 	cmp	r8, #0	; 0x0
  5aa280:	e3a01000 	mov	r1, #0	; 0x0
  5aa284:	03833004 	orreq	r3, r3, #4	; 0x4
  5aa288:	e512200c 	ldr	r2, [r2, #-12]
  5aa28c:	e0842002 	add	r2, r4, r2
  5aa290:	e5821008 	str	r1, [r2, #8]
  5aa294:	0afffb78 	beq	5a907c <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x354>
  5aa298:	e3530000 	cmp	r3, #0	; 0x0
  5aa29c:	1afffb76 	bne	5a907c <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x354>
  5aa2a0:	eafffb7c 	b	5a9098 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x370>
  5aa2a4:	e1a00003 	mov	r0, r3
  5aa2a8:	e5933000 	ldr	r3, [r3]
  5aa2ac:	e1a0e00f 	mov	lr, pc
  5aa2b0:	e593f024 	ldr	pc, [r3, #36]
  5aa2b4:	e3700001 	cmn	r0, #1	; 0x1
  5aa2b8:	e1a07000 	mov	r7, r0
  5aa2bc:	03a08000 	moveq	r8, #0	; 0x0
  5aa2c0:	01a06008 	moveq	r6, r8
  5aa2c4:	1afffe55 	bne	5a9c20 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0xef8>
  5aa2c8:	e1a02006 	mov	r2, r6
  5aa2cc:	e1a00005 	mov	r0, r5
  5aa2d0:	e28d1f6f 	add	r1, sp, #444	; 0x1bc
  5aa2d4:	eb0022bb 	bl	5b2dc8 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6appendEPKcj>
  5aa2d8:	e3a03002 	mov	r3, #2	; 0x2
  5aa2dc:	eaffffe5 	b	5aa278 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x1550>
  5aa2e0:	e3770001 	cmn	r7, #1	; 0x1
  5aa2e4:	0a00004e 	beq	5aa424 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x16fc>
  5aa2e8:	e5991018 	ldr	r1, [r9, #24]
  5aa2ec:	e6ef2077 	uxtb	r2, r7
  5aa2f0:	e7d12002 	ldrb	r2, [r1, r2]
  5aa2f4:	e2022008 	and	r2, r2, #8	; 0x8
  5aa2f8:	e6af2072 	sxtb	r2, r2
  5aa2fc:	e3520000 	cmp	r2, #0	; 0x0
  5aa300:	1a00002e 	bne	5aa3c0 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x1698>
  5aa304:	e3560080 	cmp	r6, #128	; 0x80
  5aa308:	1affff26 	bne	5a9fa8 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x1280>
  5aa30c:	e59d21a8 	ldr	r2, [sp, #424]
  5aa310:	e30fcffc 	movw	ip, #65532	; 0xfffc
  5aa314:	e343cfff 	movt	ip, #16383	; 0x3fff
  5aa318:	e242100c 	sub	r1, r2, #12	; 0xc
  5aa31c:	e512000c 	ldr	r0, [r2, #-12]
  5aa320:	e060c00c 	rsb	ip, r0, ip
  5aa324:	e35c007f 	cmp	ip, #127	; 0x7f
  5aa328:	9a00018c 	bls	5aa960 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x1c38>
  5aa32c:	e591c004 	ldr	ip, [r1, #4]
  5aa330:	e280b080 	add	fp, r0, #128	; 0x80
  5aa334:	e15b000c 	cmp	fp, ip
  5aa338:	8a000003 	bhi	5aa34c <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x1624>
  5aa33c:	e5911008 	ldr	r1, [r1, #8]
  5aa340:	e3510000 	cmp	r1, #0	; 0x0
  5aa344:	d59d1014 	ldrle	r1, [sp, #20]
  5aa348:	da00000f 	ble	5aa38c <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x1664>
  5aa34c:	e59d1014 	ldr	r1, [sp, #20]
  5aa350:	e1520001 	cmp	r2, r1
  5aa354:	8a000092 	bhi	5aa5a4 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x187c>
  5aa358:	e0820000 	add	r0, r2, r0
  5aa35c:	e1510000 	cmp	r1, r0
  5aa360:	8a00008f 	bhi	5aa5a4 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x187c>
  5aa364:	e59dc014 	ldr	ip, [sp, #20]
  5aa368:	e1a00005 	mov	r0, r5
  5aa36c:	e1a0100b 	mov	r1, fp
  5aa370:	e58d3004 	str	r3, [sp, #4]
  5aa374:	e062600c 	rsb	r6, r2, ip
  5aa378:	ebf9973e 	bl	410078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE7reserveEj>
  5aa37c:	e59d21a8 	ldr	r2, [sp, #424]
  5aa380:	e59d3004 	ldr	r3, [sp, #4]
  5aa384:	e0821006 	add	r1, r2, r6
  5aa388:	e512000c 	ldr	r0, [r2, #-12]
  5aa38c:	e0820000 	add	r0, r2, r0
  5aa390:	e3a02080 	mov	r2, #128	; 0x80
  5aa394:	e1a06003 	mov	r6, r3
  5aa398:	e58d3004 	str	r3, [sp, #4]
  5aa39c:	ebf71b04 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  5aa3a0:	e59d21a8 	ldr	r2, [sp, #424]
  5aa3a4:	e59d3004 	ldr	r3, [sp, #4]
  5aa3a8:	e242100c 	sub	r1, r2, #12	; 0xc
  5aa3ac:	e081000b 	add	r0, r1, fp
  5aa3b0:	e5813008 	str	r3, [r1, #8]
  5aa3b4:	e502b00c 	str	fp, [r2, #-12]
  5aa3b8:	e5c0300c 	strb	r3, [r0, #12]
  5aa3bc:	eafffef9 	b	5a9fa8 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x1280>
  5aa3c0:	e1a02006 	mov	r2, r6
  5aa3c4:	e1a00005 	mov	r0, r5
  5aa3c8:	e28d1f6f 	add	r1, sp, #444	; 0x1bc
  5aa3cc:	eb00227d 	bl	5b2dc8 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6appendEPKcj>
  5aa3d0:	e3a03000 	mov	r3, #0	; 0x0
  5aa3d4:	e59d2044 	ldr	r2, [sp, #68]
  5aa3d8:	e3580000 	cmp	r8, #0	; 0x0
  5aa3dc:	e3a01000 	mov	r1, #0	; 0x0
  5aa3e0:	03833004 	orreq	r3, r3, #4	; 0x4
  5aa3e4:	e512200c 	ldr	r2, [r2, #-12]
  5aa3e8:	e0842002 	add	r2, r4, r2
  5aa3ec:	e5821008 	str	r1, [r2, #8]
  5aa3f0:	0afffb80 	beq	5a91f8 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x4d0>
  5aa3f4:	e3530000 	cmp	r3, #0	; 0x0
  5aa3f8:	1afffb7e 	bne	5a91f8 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x4d0>
  5aa3fc:	eafffb84 	b	5a9214 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x4ec>
  5aa400:	e1a00003 	mov	r0, r3
  5aa404:	e5933000 	ldr	r3, [r3]
  5aa408:	e1a0e00f 	mov	lr, pc
  5aa40c:	e593f024 	ldr	pc, [r3, #36]
  5aa410:	e3700001 	cmn	r0, #1	; 0x1
  5aa414:	e1a07000 	mov	r7, r0
  5aa418:	03a08000 	moveq	r8, #0	; 0x0
  5aa41c:	01a06008 	moveq	r6, r8
  5aa420:	1afffed3 	bne	5a9f74 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x124c>
  5aa424:	e1a02006 	mov	r2, r6
  5aa428:	e1a00005 	mov	r0, r5
  5aa42c:	e28d1f6f 	add	r1, sp, #444	; 0x1bc
  5aa430:	eb002264 	bl	5b2dc8 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6appendEPKcj>
  5aa434:	e3a03002 	mov	r3, #2	; 0x2
  5aa438:	eaffffe5 	b	5aa3d4 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x16ac>
  5aa43c:	e59a0008 	ldr	r0, [sl, #8]
  5aa440:	e3500000 	cmp	r0, #0	; 0x0
  5aa444:	cafffcce 	bgt	5a9784 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0xa5c>
  5aa448:	eafffce6 	b	5a97e8 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0xac0>
  5aa44c:	e59a0008 	ldr	r0, [sl, #8]
  5aa450:	e3500000 	cmp	r0, #0	; 0x0
  5aa454:	cafffd7a 	bgt	5a9a44 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0xd1c>
  5aa458:	eafffd92 	b	5a9aa8 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0xd80>
  5aa45c:	e59a0008 	ldr	r0, [sl, #8]
  5aa460:	e3500000 	cmp	r0, #0	; 0x0
  5aa464:	cafffe4b 	bgt	5a9d98 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x1070>
  5aa468:	eafffe63 	b	5a9dfc <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x10d4>
  5aa46c:	e5d13000 	ldrb	r3, [r1]
  5aa470:	e7c73002 	strb	r3, [r7, r2]
  5aa474:	eafffce0 	b	5a97fc <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0xad4>
  5aa478:	e5d13000 	ldrb	r3, [r1]
  5aa47c:	e7c73002 	strb	r3, [r7, r2]
  5aa480:	eafffd8d 	b	5a9abc <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0xd94>
  5aa484:	e5d13000 	ldrb	r3, [r1]
  5aa488:	e7c73002 	strb	r3, [r7, r2]
  5aa48c:	eafffe5f 	b	5a9e10 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x10e8>
  5aa490:	e1560003 	cmp	r6, r3
  5aa494:	0a000058 	beq	5aa5fc <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x18d4>
  5aa498:	e1560002 	cmp	r6, r2
  5aa49c:	20622006 	rsbcs	r2, r2, r6
  5aa4a0:	30622002 	rsbcc	r2, r2, r2
  5aa4a4:	e59d1008 	ldr	r1, [sp, #8]
  5aa4a8:	ebf98044 	bl	40a5c0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep8_M_cloneERKS2_j>
  5aa4ac:	e59d1008 	ldr	r1, [sp, #8]
  5aa4b0:	e1a0a000 	mov	sl, r0
  5aa4b4:	e59d01ac 	ldr	r0, [sp, #428]
  5aa4b8:	e240000c 	sub	r0, r0, #12	; 0xc
  5aa4bc:	ebf96ae7 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  5aa4c0:	e58da1ac 	str	sl, [sp, #428]
  5aa4c4:	e51a200c 	ldr	r2, [sl, #-12]
  5aa4c8:	e59d7028 	ldr	r7, [sp, #40]
  5aa4cc:	e08aa002 	add	sl, sl, r2
  5aa4d0:	eafffcf4 	b	5a98a8 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0xb80>
  5aa4d4:	e1560003 	cmp	r6, r3
  5aa4d8:	0a000053 	beq	5aa62c <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x1904>
  5aa4dc:	e1560002 	cmp	r6, r2
  5aa4e0:	20622006 	rsbcs	r2, r2, r6
  5aa4e4:	30622002 	rsbcc	r2, r2, r2
  5aa4e8:	e59d1008 	ldr	r1, [sp, #8]
  5aa4ec:	ebf98033 	bl	40a5c0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep8_M_cloneERKS2_j>
  5aa4f0:	e59d1008 	ldr	r1, [sp, #8]
  5aa4f4:	e1a0a000 	mov	sl, r0
  5aa4f8:	e59d01ac 	ldr	r0, [sp, #428]
  5aa4fc:	e240000c 	sub	r0, r0, #12	; 0xc
  5aa500:	ebf96ad6 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  5aa504:	e58da1ac 	str	sl, [sp, #428]
  5aa508:	e51a200c 	ldr	r2, [sl, #-12]
  5aa50c:	e59d702c 	ldr	r7, [sp, #44]
  5aa510:	e08aa002 	add	sl, sl, r2
  5aa514:	eafffd93 	b	5a9b68 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0xe40>
  5aa518:	e1560003 	cmp	r6, r3
  5aa51c:	0a00003c 	beq	5aa614 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x18ec>
  5aa520:	e1560002 	cmp	r6, r2
  5aa524:	20622006 	rsbcs	r2, r2, r6
  5aa528:	30622002 	rsbcc	r2, r2, r2
  5aa52c:	e59d1008 	ldr	r1, [sp, #8]
  5aa530:	ebf98022 	bl	40a5c0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep8_M_cloneERKS2_j>
  5aa534:	e59d1008 	ldr	r1, [sp, #8]
  5aa538:	e1a0a000 	mov	sl, r0
  5aa53c:	e59d01ac 	ldr	r0, [sp, #428]
  5aa540:	e240000c 	sub	r0, r0, #12	; 0xc
  5aa544:	ebf96ac5 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  5aa548:	e58da1ac 	str	sl, [sp, #428]
  5aa54c:	e51a200c 	ldr	r2, [sl, #-12]
  5aa550:	e59d7028 	ldr	r7, [sp, #40]
  5aa554:	e08aa002 	add	sl, sl, r2
  5aa558:	eafffe57 	b	5a9ebc <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x1194>
  5aa55c:	e1a00005 	mov	r0, r5
  5aa560:	e1a0100b 	mov	r1, fp
  5aa564:	e58d3004 	str	r3, [sp, #4]
  5aa568:	ebf996c2 	bl	410078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE7reserveEj>
  5aa56c:	e59d21a8 	ldr	r2, [sp, #424]
  5aa570:	e59d100c 	ldr	r1, [sp, #12]
  5aa574:	e59d3004 	ldr	r3, [sp, #4]
  5aa578:	e512000c 	ldr	r0, [r2, #-12]
  5aa57c:	eafffed4 	b	5aa0d4 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x13ac>
  5aa580:	e1a00005 	mov	r0, r5
  5aa584:	e1a0100b 	mov	r1, fp
  5aa588:	e58d3004 	str	r3, [sp, #4]
  5aa58c:	ebf996b9 	bl	410078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE7reserveEj>
  5aa590:	e59d21a8 	ldr	r2, [sp, #424]
  5aa594:	e59d1014 	ldr	r1, [sp, #20]
  5aa598:	e59d3004 	ldr	r3, [sp, #4]
  5aa59c:	e512000c 	ldr	r0, [r2, #-12]
  5aa5a0:	eaffff22 	b	5aa230 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x1508>
  5aa5a4:	e1a00005 	mov	r0, r5
  5aa5a8:	e1a0100b 	mov	r1, fp
  5aa5ac:	e58d3004 	str	r3, [sp, #4]
  5aa5b0:	ebf996b0 	bl	410078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE7reserveEj>
  5aa5b4:	e59d21a8 	ldr	r2, [sp, #424]
  5aa5b8:	e59d1014 	ldr	r1, [sp, #20]
  5aa5bc:	e59d3004 	ldr	r3, [sp, #4]
  5aa5c0:	e512000c 	ldr	r0, [r2, #-12]
  5aa5c4:	eaffff70 	b	5aa38c <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x1664>
  5aa5c8:	e088a002 	add	sl, r8, r2
  5aa5cc:	e59d7034 	ldr	r7, [sp, #52]
  5aa5d0:	eafffd64 	b	5a9b68 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0xe40>
  5aa5d4:	e088a002 	add	sl, r8, r2
  5aa5d8:	e59d702c 	ldr	r7, [sp, #44]
  5aa5dc:	eafffcb1 	b	5a98a8 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0xb80>
  5aa5e0:	e088a002 	add	sl, r8, r2
  5aa5e4:	e59d702c 	ldr	r7, [sp, #44]
  5aa5e8:	eafffe33 	b	5a9ebc <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x1194>
  5aa5ec:	e5903008 	ldr	r3, [r0, #8]
  5aa5f0:	e3530000 	cmp	r3, #0	; 0x0
  5aa5f4:	cafffc9d 	bgt	5a9870 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0xb48>
  5aa5f8:	eafffca9 	b	5a98a4 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0xb7c>
  5aa5fc:	e5903008 	ldr	r3, [r0, #8]
  5aa600:	e3530000 	cmp	r3, #0	; 0x0
  5aa604:	caffffa3 	bgt	5aa498 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x1770>
  5aa608:	e088a002 	add	sl, r8, r2
  5aa60c:	e59d7034 	ldr	r7, [sp, #52]
  5aa610:	eafffca4 	b	5a98a8 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0xb80>
  5aa614:	e5903008 	ldr	r3, [r0, #8]
  5aa618:	e3530000 	cmp	r3, #0	; 0x0
  5aa61c:	caffffbf 	bgt	5aa520 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x17f8>
  5aa620:	e088a002 	add	sl, r8, r2
  5aa624:	e59d7034 	ldr	r7, [sp, #52]
  5aa628:	eafffe23 	b	5a9ebc <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x1194>
  5aa62c:	e5903008 	ldr	r3, [r0, #8]
  5aa630:	e3530000 	cmp	r3, #0	; 0x0
  5aa634:	caffffa8 	bgt	5aa4dc <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x17b4>
  5aa638:	e088a002 	add	sl, r8, r2
  5aa63c:	e59d703c 	ldr	r7, [sp, #60]
  5aa640:	eafffd48 	b	5a9b68 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0xe40>
  5aa644:	e5903008 	ldr	r3, [r0, #8]
  5aa648:	e3530000 	cmp	r3, #0	; 0x0
  5aa64c:	cafffe0c 	bgt	5a9e84 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x115c>
  5aa650:	eafffe18 	b	5a9eb8 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x1190>
  5aa654:	e5903008 	ldr	r3, [r0, #8]
  5aa658:	e3530000 	cmp	r3, #0	; 0x0
  5aa65c:	cafffd33 	bgt	5a9b30 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0xe08>
  5aa660:	eafffd3f 	b	5a9b64 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0xe3c>
  5aa664:	e3520001 	cmp	r2, #1	; 0x1
  5aa668:	e280700c 	add	r7, r0, #12	; 0xc
  5aa66c:	e28a100c 	add	r1, sl, #12	; 0xc
  5aa670:	0a000068 	beq	5aa818 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x1af0>
  5aa674:	e1a00007 	mov	r0, r7
  5aa678:	ebf71a4d 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  5aa67c:	e59a2000 	ldr	r2, [sl]
  5aa680:	eafffc4a 	b	5a97b0 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0xa88>
  5aa684:	e3520001 	cmp	r2, #1	; 0x1
  5aa688:	e280700c 	add	r7, r0, #12	; 0xc
  5aa68c:	e28a100c 	add	r1, sl, #12	; 0xc
  5aa690:	0a00005c 	beq	5aa808 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x1ae0>
  5aa694:	e1a00007 	mov	r0, r7
  5aa698:	ebf71a45 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  5aa69c:	e59a2000 	ldr	r2, [sl]
  5aa6a0:	eafffcf2 	b	5a9a70 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0xd48>
  5aa6a4:	e3520001 	cmp	r2, #1	; 0x1
  5aa6a8:	e280700c 	add	r7, r0, #12	; 0xc
  5aa6ac:	e28a100c 	add	r1, sl, #12	; 0xc
  5aa6b0:	0a00005c 	beq	5aa828 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x1b00>
  5aa6b4:	e1a00007 	mov	r0, r7
  5aa6b8:	ebf71a3d 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  5aa6bc:	e59a2000 	ldr	r2, [sl]
  5aa6c0:	eafffdbf 	b	5a9dc4 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x109c>
  5aa6c4:	e59dc010 	ldr	ip, [sp, #16]
  5aa6c8:	e28d6fad 	add	r6, sp, #692	; 0x2b4
  5aa6cc:	e51f1984 	ldr	r1, [pc, #-2436]	; 5a9d50 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x1028>
  5aa6d0:	e1a00006 	mov	r0, r6
  5aa6d4:	e28d5f52 	add	r5, sp, #328	; 0x148
  5aa6d8:	e28dae33 	add	sl, sp, #816	; 0x330
  5aa6dc:	e59c3000 	ldr	r3, [ip]
  5aa6e0:	e08f1001 	add	r1, pc, r1
  5aa6e4:	e593701c 	ldr	r7, [r3, #28]
  5aa6e8:	ebffba8e 	bl	599128 <_ZN7gameswf7StringIC1EPKc>
  5aa6ec:	e5983000 	ldr	r3, [r8]
  5aa6f0:	e30f1e60 	movw	r1, #65120	; 0xfe60
  5aa6f4:	e59db020 	ldr	fp, [sp, #32]
  5aa6f8:	e34f1fff 	movt	r1, #65535	; 0xffff
  5aa6fc:	e3a02002 	mov	r2, #2	; 0x2
  5aa700:	e5930684 	ldr	r0, [r3, #1668]
  5aa704:	e2853004 	add	r3, r5, #4	; 0x4
  5aa708:	e5cd2148 	strb	r2, [sp, #328]
  5aa70c:	e1a02005 	mov	r2, r5
  5aa710:	e2800001 	add	r0, r0, #1	; 0x1
  5aa714:	ee070a10 	fmsr	s14, r0
  5aa718:	eeb87bc7 	fsitod	d7, s14
  5aa71c:	e3a00000 	mov	r0, #0	; 0x0
  5aa720:	e5cd0149 	strb	r0, [sp, #329]
  5aa724:	ec598b17 	vmov	r8, r9, d7
  5aa728:	e18a80f1 	strd	r8, [sl, r1]
  5aa72c:	e89b0003 	ldm	fp, {r0, r1}
  5aa730:	e8830003 	stm	r3, {r0, r1}
  5aa734:	e1a01006 	mov	r1, r6
  5aa738:	e59d0010 	ldr	r0, [sp, #16]
  5aa73c:	e12fff37 	blx	r7
  5aa740:	e1a00005 	mov	r0, r5
  5aa744:	eb11b85f 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5aa748:	e5ddc2b4 	ldrb	ip, [sp, #692]
  5aa74c:	e6af307c 	sxtb	r3, ip
  5aa750:	e3730001 	cmn	r3, #1	; 0x1
  5aa754:	1afffb1d 	bne	5a93d0 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x6a8>
  5aa758:	e59d02c0 	ldr	r0, [sp, #704]
  5aa75c:	e59d12bc 	ldr	r1, [sp, #700]
  5aa760:	eb0f7117 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5aa764:	eafffb19 	b	5a93d0 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x6a8>
  5aa768:	e59d0310 	ldr	r0, [sp, #784]
  5aa76c:	e59d130c 	ldr	r1, [sp, #780]
  5aa770:	eb0f7113 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5aa774:	eafffa0d 	b	5a8fb0 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x288>
  5aa778:	e59d0324 	ldr	r0, [sp, #804]
  5aa77c:	e59d1320 	ldr	r1, [sp, #800]
  5aa780:	eb0f710f 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5aa784:	eafff9b6 	b	5a8e64 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x13c>
  5aa788:	e59d02e8 	ldr	r0, [sp, #744]
  5aa78c:	e59d12e4 	ldr	r1, [sp, #740]
  5aa790:	eb0f710b 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5aa794:	eafffabd 	b	5a9290 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x568>
  5aa798:	e59d02d4 	ldr	r0, [sp, #724]
  5aa79c:	e59d12d0 	ldr	r1, [sp, #720]
  5aa7a0:	eb0f7107 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5aa7a4:	eafffae1 	b	5a9330 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x608>
  5aa7a8:	e59d0298 	ldr	r0, [sp, #664]
  5aa7ac:	e59d1294 	ldr	r1, [sp, #660]
  5aa7b0:	eb0f7103 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5aa7b4:	eafffb2d 	b	5a9470 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x748>
  5aa7b8:	e59d0284 	ldr	r0, [sp, #644]
  5aa7bc:	e59d1280 	ldr	r1, [sp, #640]
  5aa7c0:	eb0f70ff 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5aa7c4:	eafffb51 	b	5a9510 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x7e8>
  5aa7c8:	e59d0270 	ldr	r0, [sp, #624]
  5aa7cc:	e59d126c 	ldr	r1, [sp, #620]
  5aa7d0:	eb0f70fb 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5aa7d4:	eafffb74 	b	5a95ac <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x884>
  5aa7d8:	e59d025c 	ldr	r0, [sp, #604]
  5aa7dc:	e59d1258 	ldr	r1, [sp, #600]
  5aa7e0:	eb0f70f7 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5aa7e4:	eafffb9d 	b	5a9660 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x938>
  5aa7e8:	e59d0248 	ldr	r0, [sp, #584]
  5aa7ec:	e59d1244 	ldr	r1, [sp, #580]
  5aa7f0:	eb0f70f3 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5aa7f4:	eafffbc3 	b	5a9708 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x9e0>
  5aa7f8:	e59d02fc 	ldr	r0, [sp, #764]
  5aa7fc:	e59d12f8 	ldr	r1, [sp, #760]
  5aa800:	eb0f70ef 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5aa804:	eafffa42 	b	5a9114 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x3ec>
  5aa808:	e5da300c 	ldrb	r3, [sl, #12]
  5aa80c:	e5c0300c 	strb	r3, [r0, #12]
  5aa810:	e59a2000 	ldr	r2, [sl]
  5aa814:	eafffc95 	b	5a9a70 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0xd48>
  5aa818:	e5da300c 	ldrb	r3, [sl, #12]
  5aa81c:	e5c0300c 	strb	r3, [r0, #12]
  5aa820:	e59a2000 	ldr	r2, [sl]
  5aa824:	eafffbe1 	b	5a97b0 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0xa88>
  5aa828:	e5da300c 	ldrb	r3, [sl, #12]
  5aa82c:	e5c0300c 	strb	r3, [r0, #12]
  5aa830:	e59a2000 	ldr	r2, [sl]
  5aa834:	eafffd62 	b	5a9dc4 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x109c>
  5aa838:	e59d02ac 	ldr	r0, [sp, #684]
  5aa83c:	e59d12a8 	ldr	r1, [sp, #680]
  5aa840:	eb0f70df 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5aa844:	eafffae1 	b	5a93d0 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x6a8>
  5aa848:	e59b2000 	ldr	r2, [fp]
  5aa84c:	e1a0000b 	mov	r0, fp
  5aa850:	e58d3004 	str	r3, [sp, #4]
  5aa854:	e1a0e00f 	mov	lr, pc
  5aa858:	e592f024 	ldr	pc, [r2, #36]
  5aa85c:	e59d3004 	ldr	r3, [sp, #4]
  5aa860:	e1a07000 	mov	r7, r0
  5aa864:	eafffd0c 	b	5a9c9c <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0xf74>
  5aa868:	e59b2000 	ldr	r2, [fp]
  5aa86c:	e1a0000b 	mov	r0, fp
  5aa870:	e58d3004 	str	r3, [sp, #4]
  5aa874:	e1a0e00f 	mov	lr, pc
  5aa878:	e592f028 	ldr	pc, [r2, #40]
  5aa87c:	e59d3004 	ldr	r3, [sp, #4]
  5aa880:	e3700001 	cmn	r0, #1	; 0x1
  5aa884:	01a07000 	moveq	r7, r0
  5aa888:	0afffd03 	beq	5a9c9c <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0xf74>
  5aa88c:	e59b2008 	ldr	r2, [fp, #8]
  5aa890:	e59b100c 	ldr	r1, [fp, #12]
  5aa894:	eafffcfd 	b	5a9c90 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0xf68>
  5aa898:	e59b2000 	ldr	r2, [fp]
  5aa89c:	e1a0000b 	mov	r0, fp
  5aa8a0:	e58d3004 	str	r3, [sp, #4]
  5aa8a4:	e1a0e00f 	mov	lr, pc
  5aa8a8:	e592f024 	ldr	pc, [r2, #36]
  5aa8ac:	e59d3004 	ldr	r3, [sp, #4]
  5aa8b0:	e1a07000 	mov	r7, r0
  5aa8b4:	eafffc49 	b	5a99e0 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0xcb8>
  5aa8b8:	e59b2000 	ldr	r2, [fp]
  5aa8bc:	e1a0000b 	mov	r0, fp
  5aa8c0:	e58d3004 	str	r3, [sp, #4]
  5aa8c4:	e1a0e00f 	mov	lr, pc
  5aa8c8:	e592f028 	ldr	pc, [r2, #40]
  5aa8cc:	e59d3004 	ldr	r3, [sp, #4]
  5aa8d0:	e3700001 	cmn	r0, #1	; 0x1
  5aa8d4:	01a07000 	moveq	r7, r0
  5aa8d8:	0afffc40 	beq	5a99e0 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0xcb8>
  5aa8dc:	e59b2008 	ldr	r2, [fp, #8]
  5aa8e0:	e59b100c 	ldr	r1, [fp, #12]
  5aa8e4:	eafffc3a 	b	5a99d4 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0xcac>
  5aa8e8:	e59b2000 	ldr	r2, [fp]
  5aa8ec:	e1a0000b 	mov	r0, fp
  5aa8f0:	e58d3004 	str	r3, [sp, #4]
  5aa8f4:	e1a0e00f 	mov	lr, pc
  5aa8f8:	e592f024 	ldr	pc, [r2, #36]
  5aa8fc:	e59d3004 	ldr	r3, [sp, #4]
  5aa900:	e1a07000 	mov	r7, r0
  5aa904:	eafffdb9 	b	5a9ff0 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x12c8>
  5aa908:	e59b2000 	ldr	r2, [fp]
  5aa90c:	e1a0000b 	mov	r0, fp
  5aa910:	e58d3004 	str	r3, [sp, #4]
  5aa914:	e1a0e00f 	mov	lr, pc
  5aa918:	e592f028 	ldr	pc, [r2, #40]
  5aa91c:	e59d3004 	ldr	r3, [sp, #4]
  5aa920:	e3700001 	cmn	r0, #1	; 0x1
  5aa924:	01a07000 	moveq	r7, r0
  5aa928:	0afffdb0 	beq	5a9ff0 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x12c8>
  5aa92c:	e59b2008 	ldr	r2, [fp, #8]
  5aa930:	e59b100c 	ldr	r1, [fp, #12]
  5aa934:	eafffdaa 	b	5a9fe4 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x12bc>
  5aa938:	e51f0bec 	ldr	r0, [pc, #-3052]	; 5a9d54 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x102c>
  5aa93c:	e08f0000 	add	r0, pc, r0
  5aa940:	eb1a3afa 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  5aa944:	e51f0bf4 	ldr	r0, [pc, #-3060]	; 5a9d58 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x1030>
  5aa948:	e08f0000 	add	r0, pc, r0
  5aa94c:	eb1a3af7 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  5aa950:	e51f0bfc 	ldr	r0, [pc, #-3068]	; 5a9d5c <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x1034>
  5aa954:	e08f0000 	add	r0, pc, r0
  5aa958:	eb1a3af4 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  5aa95c:	ebf71832 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  5aa960:	e51f0c08 	ldr	r0, [pc, #-3080]	; 5a9d60 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x1038>
  5aa964:	e08f0000 	add	r0, pc, r0
  5aa968:	eb1a3af0 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  5aa96c:	e51f0c10 	ldr	r0, [pc, #-3088]	; 5a9d64 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x103c>
  5aa970:	e08f0000 	add	r0, pc, r0
  5aa974:	eb1a3aed 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  5aa978:	e51f0c18 	ldr	r0, [pc, #-3096]	; 5a9d68 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x1040>
  5aa97c:	e08f0000 	add	r0, pc, r0
  5aa980:	eb1a3aea 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  5aa984:	e2890008 	add	r0, r9, #8	; 0x8
  5aa988:	e3e01000 	mvn	r1, #0	; 0x0
  5aa98c:	eb1b6553 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5aa990:	e150000a 	cmp	r0, sl
  5aa994:	cafffb90 	bgt	5a97dc <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0xab4>
  5aa998:	e1a00009 	mov	r0, r9
  5aa99c:	e1a0100a 	mov	r1, sl
  5aa9a0:	ebf78676 	bl	38c380 <_Z10CustomFreePvi>
  5aa9a4:	eafffb8c 	b	5a97dc <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0xab4>
  5aa9a8:	e2890008 	add	r0, r9, #8	; 0x8
  5aa9ac:	e3e01000 	mvn	r1, #0	; 0x0
  5aa9b0:	eb1b654a 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5aa9b4:	e150000a 	cmp	r0, sl
  5aa9b8:	cafffc37 	bgt	5a9a9c <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0xd74>
  5aa9bc:	e1a00009 	mov	r0, r9
  5aa9c0:	e1a0100a 	mov	r1, sl
  5aa9c4:	ebf7866d 	bl	38c380 <_Z10CustomFreePvi>
  5aa9c8:	eafffc33 	b	5a9a9c <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0xd74>
  5aa9cc:	e2890008 	add	r0, r9, #8	; 0x8
  5aa9d0:	e3e01000 	mvn	r1, #0	; 0x0
  5aa9d4:	eb1b6541 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5aa9d8:	e150000a 	cmp	r0, sl
  5aa9dc:	cafffd03 	bgt	5a9df0 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x10c8>
  5aa9e0:	e1a00009 	mov	r0, r9
  5aa9e4:	e1a0100a 	mov	r1, sl
  5aa9e8:	ebf78664 	bl	38c380 <_Z10CustomFreePvi>
  5aa9ec:	eafffcff 	b	5a9df0 <_Z21NativeGetProgressInfoRKN7gameswf12FunctionCallE+0x10c8>
