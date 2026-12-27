/* _ZN7DayTimeC1Ev
 * DayTime::DayTime()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11717
 * Address: 0x005d0c54  Size: 0xd64
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:DayTime; source candidate from embedded path
 * Source file candidate: DayTime.cpp
 * Section: .text
 * Alias symbol indices: 11717
 * Status: analysis listing
 */

005d0c54 <_ZN7DayTimeC1Ev>:
  5d0c54:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5d0c58:	ed2d8b02 	vstmdb	sp!, {d8}
  5d0c5c:	eef78a00 	fconsts	s17, #112
  5d0c60:	ed9f8af1 	flds	s16, [pc, #964]
  5d0c64:	e59f53fc 	ldr	r5, [pc, #1020]	; 5d1068 <_ZN7DayTimeC1Ev+0x414>
  5d0c68:	e1a04000 	mov	r4, r0
  5d0c6c:	e59f23f8 	ldr	r2, [pc, #1016]	; 5d106c <_ZN7DayTimeC1Ev+0x418>
  5d0c70:	e2803c01 	add	r3, r0, #256	; 0x100
  5d0c74:	e08f5005 	add	r5, pc, r5
  5d0c78:	e3a07000 	mov	r7, #0	; 0x0
  5d0c7c:	e2806f49 	add	r6, r0, #292	; 0x124
  5d0c80:	e5c07040 	strb	r7, [r0, #64]
  5d0c84:	e7952002 	ldr	r2, [r5, r2]
  5d0c88:	ed808a33 	fsts	s16, [r0, #204]
  5d0c8c:	e5c070c0 	strb	r7, [r0, #192]
  5d0c90:	ed808a34 	fsts	s16, [r0, #208]
  5d0c94:	ed808a35 	fsts	s16, [r0, #212]
  5d0c98:	ed808a37 	fsts	s16, [r0, #220]
  5d0c9c:	ed808a38 	fsts	s16, [r0, #224]
  5d0ca0:	ed808a39 	fsts	s16, [r0, #228]
  5d0ca4:	e58070ec 	str	r7, [r0, #236]
  5d0ca8:	e24dd03c 	sub	sp, sp, #60	; 0x3c
  5d0cac:	edc08a36 	fsts	s17, [r0, #216]
  5d0cb0:	edc08a3a 	fsts	s17, [r0, #232]
  5d0cb4:	e58070f0 	str	r7, [r0, #240]
  5d0cb8:	e2822008 	add	r2, r2, #8	; 0x8
  5d0cbc:	e58070f4 	str	r7, [r0, #244]
  5d0cc0:	e1a01007 	mov	r1, r7
  5d0cc4:	e5802000 	str	r2, [r0]
  5d0cc8:	e3a02040 	mov	r2, #64	; 0x40
  5d0ccc:	e58470f8 	str	r7, [r4, #248]
  5d0cd0:	e1a00006 	mov	r0, r6
  5d0cd4:	e58470fc 	str	r7, [r4, #252]
  5d0cd8:	e3a0b001 	mov	fp, #1	; 0x1
  5d0cdc:	e5847100 	str	r7, [r4, #256]
  5d0ce0:	e30d8d00 	movw	r8, #56576	; 0xdd00
  5d0ce4:	e5837004 	str	r7, [r3, #4]
  5d0ce8:	e30cab80 	movw	sl, #52096	; 0xcb80
  5d0cec:	e5c47164 	strb	r7, [r4, #356]
  5d0cf0:	e30c9500 	movw	r9, #50432	; 0xc500
  5d0cf4:	ebf67f9d 	bl	370b70 <_ZN3glf11GlobalsBaseD1Ev-0x9d8>
  5d0cf8:	eef26a0c 	fconsts	s13, #44
  5d0cfc:	e30f2cc0 	movw	r2, #64704	; 0xfcc0
  5d0d00:	e3a03000 	mov	r3, #0	; 0x0
  5d0d04:	e340219b 	movt	r2, #411	; 0x19b
  5d0d08:	e1c421f0 	strd	r2, [r4, #16]
  5d0d0c:	e30f2cbf 	movw	r2, #64703	; 0xfcbf
  5d0d10:	e3a03000 	mov	r3, #0	; 0x0
  5d0d14:	e340219b 	movt	r2, #411	; 0x19b
  5d0d18:	edc48a2a 	fsts	s17, [r4, #168]
  5d0d1c:	e1c421f8 	strd	r2, [r4, #24]
  5d0d20:	edc48a49 	fsts	s17, [r4, #292]
  5d0d24:	e3a0308c 	mov	r3, #140	; 0x8c
  5d0d28:	edc48a4e 	fsts	s17, [r4, #312]
  5d0d2c:	e5843070 	str	r3, [r4, #112]
  5d0d30:	edc48a53 	fsts	s17, [r4, #332]
  5d0d34:	e584306c 	str	r3, [r4, #108]
  5d0d38:	edc48a58 	fsts	s17, [r4, #352]
  5d0d3c:	e5c4b164 	strb	fp, [r4, #356]
  5d0d40:	edc48a0c 	fsts	s17, [r4, #48]
  5d0d44:	edc46a17 	fsts	s13, [r4, #92]
  5d0d48:	eef36a03 	fconsts	s13, #51
  5d0d4c:	e5847180 	str	r7, [r4, #384]
  5d0d50:	edc48a14 	fsts	s17, [r4, #80]
  5d0d54:	e5847188 	str	r7, [r4, #392]
  5d0d58:	e30ece80 	movw	ip, #61056	; 0xee80
  5d0d5c:	e584718c 	str	r7, [r4, #396]
  5d0d60:	e340c036 	movt	ip, #54	; 0x36
  5d0d64:	e5847190 	str	r7, [r4, #400]
  5d0d68:	ed9f7ab0 	flds	s14, [pc, #704]
  5d0d6c:	e5847194 	str	r7, [r4, #404]
  5d0d70:	e340806d 	movt	r8, #109	; 0x6d
  5d0d74:	e5847198 	str	r7, [r4, #408]
  5d0d78:	e300214e 	movw	r2, #334	; 0x14e
  5d0d7c:	e584719c 	str	r7, [r4, #412]
  5d0d80:	e1a0300b 	mov	r3, fp
  5d0d84:	e58471a0 	str	r7, [r4, #416]
  5d0d88:	e340a0a4 	movt	sl, #164	; 0xa4
  5d0d8c:	e5c471a4 	strb	r7, [r4, #420]
  5d0d90:	e34093dc 	movt	r9, #988	; 0x3dc
  5d0d94:	eef17a02 	fconsts	s15, #18
  5d0d98:	edc46a18 	fsts	s13, [r4, #96]
  5d0d9c:	e5c47034 	strb	r7, [r4, #52]
  5d0da0:	e3a00f4a 	mov	r0, #296	; 0x128
  5d0da4:	e584704c 	str	r7, [r4, #76]
  5d0da8:	e5c47064 	strb	r7, [r4, #100]
  5d0dac:	e5847068 	str	r7, [r4, #104]
  5d0db0:	e59fe2b8 	ldr	lr, [pc, #696]	; 5d1070 <_ZN7DayTimeC1Ev+0x41c>
  5d0db4:	e59f12b8 	ldr	r1, [pc, #696]	; 5d1074 <_ZN7DayTimeC1Ev+0x420>
  5d0db8:	e08f1001 	add	r1, pc, r1
  5d0dbc:	eef26a04 	fconsts	s13, #36
  5d0dc0:	edc47a15 	fsts	s15, [r4, #84]
  5d0dc4:	eddf7a9a 	flds	s15, [pc, #616]
  5d0dc8:	edc47a27 	fsts	s15, [r4, #156]
  5d0dcc:	eddf7a99 	flds	s15, [pc, #612]
  5d0dd0:	edc47a29 	fsts	s15, [r4, #164]
  5d0dd4:	edc46a26 	fsts	s13, [r4, #152]
  5d0dd8:	eef27a03 	fconsts	s15, #35
  5d0ddc:	eef16a04 	fconsts	s13, #20
  5d0de0:	edc47a16 	fsts	s15, [r4, #88]
  5d0de4:	eddf7a94 	flds	s15, [pc, #592]
  5d0de8:	edc46a28 	fsts	s13, [r4, #160]
  5d0dec:	ed848a2b 	fsts	s16, [r4, #172]
  5d0df0:	eddf6a92 	flds	s13, [pc, #584]
  5d0df4:	edc47a25 	fsts	s15, [r4, #148]
  5d0df8:	edc46a2c 	fsts	s13, [r4, #176]
  5d0dfc:	edc47a24 	fsts	s15, [r4, #144]
  5d0e00:	eddf6a8f 	flds	s13, [pc, #572]
  5d0e04:	eef07a08 	fconsts	s15, #8
  5d0e08:	edc46a2d 	fsts	s13, [r4, #180]
  5d0e0c:	eddf6a8d 	flds	s13, [pc, #564]
  5d0e10:	edc46a2e 	fsts	s13, [r4, #184]
  5d0e14:	eddf6a8c 	flds	s13, [pc, #560]
  5d0e18:	edc46a32 	fsts	s13, [r4, #200]
  5d0e1c:	eddf6a8b 	flds	s13, [pc, #556]
  5d0e20:	edc46a35 	fsts	s13, [r4, #212]
  5d0e24:	eddf6a8a 	flds	s13, [pc, #552]
  5d0e28:	edc46a34 	fsts	s13, [r4, #208]
  5d0e2c:	eddf6a89 	flds	s13, [pc, #548]
  5d0e30:	edc46a33 	fsts	s13, [r4, #204]
  5d0e34:	eddf6a88 	flds	s13, [pc, #544]
  5d0e38:	edc46a22 	fsts	s13, [r4, #136]
  5d0e3c:	eddf6a87 	flds	s13, [pc, #540]
  5d0e40:	edc46a23 	fsts	s13, [r4, #140]
  5d0e44:	e584c084 	str	ip, [r4, #132]
  5d0e48:	e584c07c 	str	ip, [r4, #124]
  5d0e4c:	ed847a38 	fsts	s14, [r4, #224]
  5d0e50:	eef36a04 	fconsts	s13, #52
  5d0e54:	e795e00e 	ldr	lr, [r5, lr]
  5d0e58:	e59fc218 	ldr	ip, [pc, #536]	; 5d1078 <_ZN7DayTimeC1Ev+0x424>
  5d0e5c:	ed847a39 	fsts	s14, [r4, #228]
  5d0e60:	e5848074 	str	r8, [r4, #116]
  5d0e64:	ed848a11 	fsts	s16, [r4, #68]
  5d0e68:	e584a078 	str	sl, [r4, #120]
  5d0e6c:	ed848a36 	fsts	s16, [r4, #216]
  5d0e70:	e5849080 	str	r9, [r4, #128]
  5d0e74:	ed848a3a 	fsts	s16, [r4, #232]
  5d0e78:	ed848a37 	fsts	s16, [r4, #220]
  5d0e7c:	ed848a2f 	fsts	s16, [r4, #188]
  5d0e80:	e5c47041 	strb	r7, [r4, #65]
  5d0e84:	e795c00c 	ldr	ip, [r5, ip]
  5d0e88:	edc46a31 	fsts	s13, [r4, #196]
  5d0e8c:	edcc7a00 	fsts	s15, [ip]
  5d0e90:	e58e7000 	str	r7, [lr]
  5d0e94:	eddf7a72 	flds	s15, [pc, #456]
  5d0e98:	edc47a12 	fsts	s15, [r4, #72]
  5d0e9c:	ebf6ed02 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5d0ea0:	e1a01007 	mov	r1, r7
  5d0ea4:	e1a08000 	mov	r8, r0
  5d0ea8:	eb02c4ba 	bl	682198 <_ZN6glitch5scene15CEmptySceneNodeC1Ei>
  5d0eac:	e1580007 	cmp	r8, r7
  5d0eb0:	0a000005 	beq	5d0ecc <_ZN7DayTimeC1Ev+0x278>
  5d0eb4:	e5983000 	ldr	r3, [r8]
  5d0eb8:	e1a0100b 	mov	r1, fp
  5d0ebc:	e513000c 	ldr	r0, [r3, #-12]
  5d0ec0:	e2800004 	add	r0, r0, #4	; 0x4
  5d0ec4:	e0880000 	add	r0, r8, r0
  5d0ec8:	ebf6d75c 	bl	386c40 <__aeabi_uwrite8+0x610>
  5d0ecc:	e59470f8 	ldr	r7, [r4, #248]
  5d0ed0:	e58480f8 	str	r8, [r4, #248]
  5d0ed4:	e3570000 	cmp	r7, #0	; 0x0
  5d0ed8:	0a000007 	beq	5d0efc <_ZN7DayTimeC1Ev+0x2a8>
  5d0edc:	e5973000 	ldr	r3, [r7]
  5d0ee0:	e3a01001 	mov	r1, #1	; 0x1
  5d0ee4:	e513a00c 	ldr	sl, [r3, #-12]
  5d0ee8:	e087800a 	add	r8, r7, sl
  5d0eec:	e2880004 	add	r0, r8, #4	; 0x4
  5d0ef0:	ebf6d760 	bl	386c78 <__aeabi_uwrite8+0x648>
  5d0ef4:	e3500000 	cmp	r0, #0	; 0x0
  5d0ef8:	0a000217 	beq	5d175c <_ZN7DayTimeC1Ev+0xb08>
  5d0efc:	e59f1178 	ldr	r1, [pc, #376]	; 5d107c <_ZN7DayTimeC1Ev+0x428>
  5d0f00:	e300214f 	movw	r2, #335	; 0x14f
  5d0f04:	e3a03001 	mov	r3, #1	; 0x1
  5d0f08:	e3a00f4a 	mov	r0, #296	; 0x128
  5d0f0c:	e08f1001 	add	r1, pc, r1
  5d0f10:	ebf6ece5 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5d0f14:	e3a01000 	mov	r1, #0	; 0x0
  5d0f18:	e1a07000 	mov	r7, r0
  5d0f1c:	eb02c49d 	bl	682198 <_ZN6glitch5scene15CEmptySceneNodeC1Ei>
  5d0f20:	e3570000 	cmp	r7, #0	; 0x0
  5d0f24:	0a000005 	beq	5d0f40 <_ZN7DayTimeC1Ev+0x2ec>
  5d0f28:	e5973000 	ldr	r3, [r7]
  5d0f2c:	e3a01001 	mov	r1, #1	; 0x1
  5d0f30:	e513000c 	ldr	r0, [r3, #-12]
  5d0f34:	e2800004 	add	r0, r0, #4	; 0x4
  5d0f38:	e0870000 	add	r0, r7, r0
  5d0f3c:	ebf6d73f 	bl	386c40 <__aeabi_uwrite8+0x610>
  5d0f40:	e59480fc 	ldr	r8, [r4, #252]
  5d0f44:	e58470fc 	str	r7, [r4, #252]
  5d0f48:	e3580000 	cmp	r8, #0	; 0x0
  5d0f4c:	0a000007 	beq	5d0f70 <_ZN7DayTimeC1Ev+0x31c>
  5d0f50:	e5983000 	ldr	r3, [r8]
  5d0f54:	e3a01001 	mov	r1, #1	; 0x1
  5d0f58:	e513a00c 	ldr	sl, [r3, #-12]
  5d0f5c:	e088700a 	add	r7, r8, sl
  5d0f60:	e2870004 	add	r0, r7, #4	; 0x4
  5d0f64:	ebf6d743 	bl	386c78 <__aeabi_uwrite8+0x648>
  5d0f68:	e3500000 	cmp	r0, #0	; 0x0
  5d0f6c:	0a0001f1 	beq	5d1738 <_ZN7DayTimeC1Ev+0xae4>
  5d0f70:	e59f1108 	ldr	r1, [pc, #264]	; 5d1080 <_ZN7DayTimeC1Ev+0x42c>
  5d0f74:	e3a02e15 	mov	r2, #336	; 0x150
  5d0f78:	e3a03001 	mov	r3, #1	; 0x1
  5d0f7c:	e3a00f4e 	mov	r0, #312	; 0x138
  5d0f80:	e08f1001 	add	r1, pc, r1
  5d0f84:	ebf6ecc8 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5d0f88:	e3a01001 	mov	r1, #1	; 0x1
  5d0f8c:	e1a07000 	mov	r7, r0
  5d0f90:	eb02c6b1 	bl	682a5c <_ZN6glitch5scene15CLightSceneNodeC1Eb>
  5d0f94:	e3570000 	cmp	r7, #0	; 0x0
  5d0f98:	0a000005 	beq	5d0fb4 <_ZN7DayTimeC1Ev+0x360>
  5d0f9c:	e5973000 	ldr	r3, [r7]
  5d0fa0:	e3a01001 	mov	r1, #1	; 0x1
  5d0fa4:	e513000c 	ldr	r0, [r3, #-12]
  5d0fa8:	e2800004 	add	r0, r0, #4	; 0x4
  5d0fac:	e0870000 	add	r0, r7, r0
  5d0fb0:	ebf6d722 	bl	386c40 <__aeabi_uwrite8+0x610>
  5d0fb4:	e5948100 	ldr	r8, [r4, #256]
  5d0fb8:	e5847100 	str	r7, [r4, #256]
  5d0fbc:	e3580000 	cmp	r8, #0	; 0x0
  5d0fc0:	0a000007 	beq	5d0fe4 <_ZN7DayTimeC1Ev+0x390>
  5d0fc4:	e5983000 	ldr	r3, [r8]
  5d0fc8:	e3a01001 	mov	r1, #1	; 0x1
  5d0fcc:	e513a00c 	ldr	sl, [r3, #-12]
  5d0fd0:	e088700a 	add	r7, r8, sl
  5d0fd4:	e2870004 	add	r0, r7, #4	; 0x4
  5d0fd8:	ebf6d726 	bl	386c78 <__aeabi_uwrite8+0x648>
  5d0fdc:	e3500000 	cmp	r0, #0	; 0x0
  5d0fe0:	0a0001cb 	beq	5d1714 <_ZN7DayTimeC1Ev+0xac0>
  5d0fe4:	e59f1098 	ldr	r1, [pc, #152]	; 5d1084 <_ZN7DayTimeC1Ev+0x430>
  5d0fe8:	e3002151 	movw	r2, #337	; 0x151
  5d0fec:	e3a03001 	mov	r3, #1	; 0x1
  5d0ff0:	e3a00f4e 	mov	r0, #312	; 0x138
  5d0ff4:	e08f1001 	add	r1, pc, r1
  5d0ff8:	ebf6ecab 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5d0ffc:	e3a01001 	mov	r1, #1	; 0x1
  5d1000:	e1a07000 	mov	r7, r0
  5d1004:	eb02c694 	bl	682a5c <_ZN6glitch5scene15CLightSceneNodeC1Eb>
  5d1008:	e3570000 	cmp	r7, #0	; 0x0
  5d100c:	0a000027 	beq	5d10b0 <_ZN7DayTimeC1Ev+0x45c>
  5d1010:	e5973000 	ldr	r3, [r7]
  5d1014:	e3a01001 	mov	r1, #1	; 0x1
  5d1018:	e513000c 	ldr	r0, [r3, #-12]
  5d101c:	e2800004 	add	r0, r0, #4	; 0x4
  5d1020:	e0870000 	add	r0, r7, r0
  5d1024:	ebf6d705 	bl	386c40 <__aeabi_uwrite8+0x610>
  5d1028:	ea000020 	b	5d10b0 <_ZN7DayTimeC1Ev+0x45c>
  5d102c:	00000000 	.word	0x00000000
  5d1030:	3d9fbe77 	.word	0x3d9fbe77
  5d1034:	42b40000 	.word	0x42b40000
  5d1038:	42200000 	.word	0x42200000
  5d103c:	3f19999a 	.word	0x3f19999a
  5d1040:	42c80000 	.word	0x42c80000
  5d1044:	43480000 	.word	0x43480000
  5d1048:	43af0000 	.word	0x43af0000
  5d104c:	42480000 	.word	0x42480000
  5d1050:	3d99999a 	.word	0x3d99999a
  5d1054:	3da7ef9e 	.word	0x3da7ef9e
  5d1058:	3dd91687 	.word	0x3dd91687
  5d105c:	3fa66666 	.word	0x3fa66666
  5d1060:	3ecccccd 	.word	0x3ecccccd
  5d1064:	c2dc0000 	.word	0xc2dc0000
  5d1068:	008b4830 	.word	0x008b4830
  5d106c:	00000de4 	.word	0x00000de4
  5d1070:	00003548 	.word	0x00003548
  5d1074:	00781aac 	.word	0x00781aac
  5d1078:	000006f4 	.word	0x000006f4
  5d107c:	00781958 	.word	0x00781958
  5d1080:	007818e4 	.word	0x007818e4
  5d1084:	00781870 	.word	0x00781870
  5d1088:	000025b4 	.word	0x000025b4
  5d108c:	00000f54 	.word	0x00000f54
  5d1090:	00004470 	.word	0x00004470
  5d1094:	007816cc 	.word	0x007816cc
  5d1098:	007816c4 	.word	0x007816c4
  5d109c:	007815c4 	.word	0x007815c4
  5d10a0:	00781534 	.word	0x00781534
  5d10a4:	007813f0 	.word	0x007813f0
  5d10a8:	00781480 	.word	0x00781480
  5d10ac:	00000000 	.word	0x00000000
  5d10b0:	e5948104 	ldr	r8, [r4, #260]
  5d10b4:	e5847104 	str	r7, [r4, #260]
  5d10b8:	e3580000 	cmp	r8, #0	; 0x0
  5d10bc:	0a000007 	beq	5d10e0 <_ZN7DayTimeC1Ev+0x48c>
  5d10c0:	e5983000 	ldr	r3, [r8]
  5d10c4:	e3a01001 	mov	r1, #1	; 0x1
  5d10c8:	e513a00c 	ldr	sl, [r3, #-12]
  5d10cc:	e088700a 	add	r7, r8, sl
  5d10d0:	e2870004 	add	r0, r7, #4	; 0x4
  5d10d4:	ebf6d6e7 	bl	386c78 <__aeabi_uwrite8+0x648>
  5d10d8:	e3500000 	cmp	r0, #0	; 0x0
  5d10dc:	0a000183 	beq	5d16f0 <_ZN7DayTimeC1Ev+0xa9c>
  5d10e0:	ebf70130 	bl	3915a8 <_Z9GetDevicev>
  5d10e4:	e51f8064 	ldr	r8, [pc, #-100]	; 5d1088 <_ZN7DayTimeC1Ev+0x434>
  5d10e8:	e5907018 	ldr	r7, [r0, #24]
  5d10ec:	e7950008 	ldr	r0, [r5, r8]
  5d10f0:	ebf87440 	bl	3ee1f8 <_ZN5World13GetObjectRootEv>
  5d10f4:	e5943100 	ldr	r3, [r4, #256]
  5d10f8:	e3530000 	cmp	r3, #0	; 0x0
  5d10fc:	e5902000 	ldr	r2, [r0]
  5d1100:	e1a0a000 	mov	sl, r0
  5d1104:	e5929070 	ldr	r9, [r2, #112]
  5d1108:	e58d3034 	str	r3, [sp, #52]
  5d110c:	0a000005 	beq	5d1128 <_ZN7DayTimeC1Ev+0x4d4>
  5d1110:	e5932000 	ldr	r2, [r3]
  5d1114:	e3a01001 	mov	r1, #1	; 0x1
  5d1118:	e512000c 	ldr	r0, [r2, #-12]
  5d111c:	e2800004 	add	r0, r0, #4	; 0x4
  5d1120:	e0830000 	add	r0, r3, r0
  5d1124:	ebf6d6c5 	bl	386c40 <__aeabi_uwrite8+0x610>
  5d1128:	e1a0000a 	mov	r0, sl
  5d112c:	e28d1034 	add	r1, sp, #52	; 0x34
  5d1130:	e12fff39 	blx	r9
  5d1134:	e59da034 	ldr	sl, [sp, #52]
  5d1138:	e35a0000 	cmp	sl, #0	; 0x0
  5d113c:	0a000007 	beq	5d1160 <_ZN7DayTimeC1Ev+0x50c>
  5d1140:	e59a3000 	ldr	r3, [sl]
  5d1144:	e3a01001 	mov	r1, #1	; 0x1
  5d1148:	e513b00c 	ldr	fp, [r3, #-12]
  5d114c:	e08a900b 	add	r9, sl, fp
  5d1150:	e2890004 	add	r0, r9, #4	; 0x4
  5d1154:	ebf6d6c7 	bl	386c78 <__aeabi_uwrite8+0x648>
  5d1158:	e3500000 	cmp	r0, #0	; 0x0
  5d115c:	0a00015a 	beq	5d16cc <_ZN7DayTimeC1Ev+0xa78>
  5d1160:	e7950008 	ldr	r0, [r5, r8]
  5d1164:	ebf87423 	bl	3ee1f8 <_ZN5World13GetObjectRootEv>
  5d1168:	e5943104 	ldr	r3, [r4, #260]
  5d116c:	e3530000 	cmp	r3, #0	; 0x0
  5d1170:	e5902000 	ldr	r2, [r0]
  5d1174:	e1a0a000 	mov	sl, r0
  5d1178:	e5929070 	ldr	r9, [r2, #112]
  5d117c:	e58d3030 	str	r3, [sp, #48]
  5d1180:	0a000005 	beq	5d119c <_ZN7DayTimeC1Ev+0x548>
  5d1184:	e5932000 	ldr	r2, [r3]
  5d1188:	e3a01001 	mov	r1, #1	; 0x1
  5d118c:	e512000c 	ldr	r0, [r2, #-12]
  5d1190:	e2800004 	add	r0, r0, #4	; 0x4
  5d1194:	e0830000 	add	r0, r3, r0
  5d1198:	ebf6d6a8 	bl	386c40 <__aeabi_uwrite8+0x610>
  5d119c:	e1a0000a 	mov	r0, sl
  5d11a0:	e28d1030 	add	r1, sp, #48	; 0x30
  5d11a4:	e12fff39 	blx	r9
  5d11a8:	e59da030 	ldr	sl, [sp, #48]
  5d11ac:	e35a0000 	cmp	sl, #0	; 0x0
  5d11b0:	0a000007 	beq	5d11d4 <_ZN7DayTimeC1Ev+0x580>
  5d11b4:	e59a3000 	ldr	r3, [sl]
  5d11b8:	e3a01001 	mov	r1, #1	; 0x1
  5d11bc:	e513b00c 	ldr	fp, [r3, #-12]
  5d11c0:	e08a900b 	add	r9, sl, fp
  5d11c4:	e2890004 	add	r0, r9, #4	; 0x4
  5d11c8:	ebf6d6aa 	bl	386c78 <__aeabi_uwrite8+0x648>
  5d11cc:	e3500000 	cmp	r0, #0	; 0x0
  5d11d0:	0a00012f 	beq	5d1694 <_ZN7DayTimeC1Ev+0xa40>
  5d11d4:	e51f3150 	ldr	r3, [pc, #-336]	; 5d108c <_ZN7DayTimeC1Ev+0x438>
  5d11d8:	e7959003 	ldr	r9, [r5, r3]
  5d11dc:	e599b000 	ldr	fp, [r9]
  5d11e0:	e21bb001 	ands	fp, fp, #1	; 0x1
  5d11e4:	0a000118 	beq	5d164c <_ZN7DayTimeC1Ev+0x9f8>
  5d11e8:	e51fa160 	ldr	sl, [pc, #-352]	; 5d1090 <_ZN7DayTimeC1Ev+0x43c>
  5d11ec:	e51f1160 	ldr	r1, [pc, #-352]	; 5d1094 <_ZN7DayTimeC1Ev+0x440>
  5d11f0:	e28d002c 	add	r0, sp, #44	; 0x2c
  5d11f4:	e795200a 	ldr	r2, [r5, sl]
  5d11f8:	e08f1001 	add	r1, pc, r1
  5d11fc:	ebf70039 	bl	3912e8 <_Z14ConstructScenePKcPN6glitch7collada15CColladaFactoryE>
  5d1200:	e59d102c 	ldr	r1, [sp, #44]
  5d1204:	e3510000 	cmp	r1, #0	; 0x0
  5d1208:	0a0001e0 	beq	5d1990 <_ZN7DayTimeC1Ev+0xd3c>
  5d120c:	e51f217c 	ldr	r2, [pc, #-380]	; 5d1098 <_ZN7DayTimeC1Ev+0x444>
  5d1210:	e28d0028 	add	r0, sp, #40	; 0x28
  5d1214:	e08f2002 	add	r2, pc, r2
  5d1218:	eb031dcc 	bl	698950 <_ZN6glitch5scene10ISceneNode20getSceneNodeFromNameEPKc>
  5d121c:	e59da028 	ldr	sl, [sp, #40]
  5d1220:	e35a0000 	cmp	sl, #0	; 0x0
  5d1224:	0a000005 	beq	5d1240 <_ZN7DayTimeC1Ev+0x5ec>
  5d1228:	e59a3000 	ldr	r3, [sl]
  5d122c:	e3a01001 	mov	r1, #1	; 0x1
  5d1230:	e513000c 	ldr	r0, [r3, #-12]
  5d1234:	e2800004 	add	r0, r0, #4	; 0x4
  5d1238:	e08a0000 	add	r0, sl, r0
  5d123c:	ebf6d67f 	bl	386c40 <__aeabi_uwrite8+0x610>
  5d1240:	e59490f4 	ldr	r9, [r4, #244]
  5d1244:	e584a0f4 	str	sl, [r4, #244]
  5d1248:	e3590000 	cmp	r9, #0	; 0x0
  5d124c:	0a000007 	beq	5d1270 <_ZN7DayTimeC1Ev+0x61c>
  5d1250:	e5993000 	ldr	r3, [r9]
  5d1254:	e3a01001 	mov	r1, #1	; 0x1
  5d1258:	e513b00c 	ldr	fp, [r3, #-12]
  5d125c:	e089a00b 	add	sl, r9, fp
  5d1260:	e28a0004 	add	r0, sl, #4	; 0x4
  5d1264:	ebf6d683 	bl	386c78 <__aeabi_uwrite8+0x648>
  5d1268:	e3500000 	cmp	r0, #0	; 0x0
  5d126c:	0a000197 	beq	5d18d0 <_ZN7DayTimeC1Ev+0xc7c>
  5d1270:	e59da028 	ldr	sl, [sp, #40]
  5d1274:	e35a0000 	cmp	sl, #0	; 0x0
  5d1278:	0a000007 	beq	5d129c <_ZN7DayTimeC1Ev+0x648>
  5d127c:	e59a3000 	ldr	r3, [sl]
  5d1280:	e3a01001 	mov	r1, #1	; 0x1
  5d1284:	e513b00c 	ldr	fp, [r3, #-12]
  5d1288:	e08a900b 	add	r9, sl, fp
  5d128c:	e2890004 	add	r0, r9, #4	; 0x4
  5d1290:	ebf6d678 	bl	386c78 <__aeabi_uwrite8+0x648>
  5d1294:	e3500000 	cmp	r0, #0	; 0x0
  5d1298:	0a000177 	beq	5d187c <_ZN7DayTimeC1Ev+0xc28>
  5d129c:	e59400f4 	ldr	r0, [r4, #244]
  5d12a0:	e3500000 	cmp	r0, #0	; 0x0
  5d12a4:	0a00017f 	beq	5d18a8 <_ZN7DayTimeC1Ev+0xc54>
  5d12a8:	e5903000 	ldr	r3, [r0]
  5d12ac:	ed5f7a82 	flds	s15, [pc, #-520]
  5d12b0:	e28d100c 	add	r1, sp, #12	; 0xc
  5d12b4:	e59330a0 	ldr	r3, [r3, #160]
  5d12b8:	edcd7a05 	fsts	s15, [sp, #20]
  5d12bc:	edcd7a03 	fsts	s15, [sp, #12]
  5d12c0:	edcd7a04 	fsts	s15, [sp, #16]
  5d12c4:	eef77a00 	fconsts	s15, #112
  5d12c8:	edcd7a06 	fsts	s15, [sp, #24]
  5d12cc:	e12fff33 	blx	r3
  5d12d0:	e59730d8 	ldr	r3, [r7, #216]
  5d12d4:	e3530000 	cmp	r3, #0	; 0x0
  5d12d8:	0a000185 	beq	5d18f4 <_ZN7DayTimeC1Ev+0xca0>
  5d12dc:	e1a00003 	mov	r0, r3
  5d12e0:	e28410f4 	add	r1, r4, #244	; 0xf4
  5d12e4:	e5933000 	ldr	r3, [r3]
  5d12e8:	e1a0e00f 	mov	lr, pc
  5d12ec:	e593f070 	ldr	pc, [r3, #112]
  5d12f0:	e59430f4 	ldr	r3, [r4, #244]
  5d12f4:	e3530000 	cmp	r3, #0	; 0x0
  5d12f8:	0a000187 	beq	5d191c <_ZN7DayTimeC1Ev+0xcc8>
  5d12fc:	e1a00003 	mov	r0, r3
  5d1300:	e3e01001 	mvn	r1, #1	; 0x1
  5d1304:	e5933000 	ldr	r3, [r3]
  5d1308:	e1a0e00f 	mov	lr, pc
  5d130c:	e593f0d4 	ldr	pc, [r3, #212]
  5d1310:	e51f327c 	ldr	r3, [pc, #-636]	; 5d109c <_ZN7DayTimeC1Ev+0x448>
  5d1314:	e59420f8 	ldr	r2, [r4, #248]
  5d1318:	e28d0024 	add	r0, sp, #36	; 0x24
  5d131c:	e1a01007 	mov	r1, r7
  5d1320:	e08f3003 	add	r3, pc, r3
  5d1324:	e3a0c000 	mov	ip, #0	; 0x0
  5d1328:	e58dc000 	str	ip, [sp]
  5d132c:	ebfff91a 	bl	5cf79c <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKcS4_>
  5d1330:	e59da024 	ldr	sl, [sp, #36]
  5d1334:	e35a0000 	cmp	sl, #0	; 0x0
  5d1338:	0a000005 	beq	5d1354 <_ZN7DayTimeC1Ev+0x700>
  5d133c:	e59a3000 	ldr	r3, [sl]
  5d1340:	e3a01001 	mov	r1, #1	; 0x1
  5d1344:	e5130010 	ldr	r0, [r3, #-16]
  5d1348:	e2800004 	add	r0, r0, #4	; 0x4
  5d134c:	e08a0000 	add	r0, sl, r0
  5d1350:	ebf6d63a 	bl	386c40 <__aeabi_uwrite8+0x610>
  5d1354:	e59490ec 	ldr	r9, [r4, #236]
  5d1358:	e584a0ec 	str	sl, [r4, #236]
  5d135c:	e3590000 	cmp	r9, #0	; 0x0
  5d1360:	0a000007 	beq	5d1384 <_ZN7DayTimeC1Ev+0x730>
  5d1364:	e5993000 	ldr	r3, [r9]
  5d1368:	e3a01001 	mov	r1, #1	; 0x1
  5d136c:	e513b010 	ldr	fp, [r3, #-16]
  5d1370:	e089a00b 	add	sl, r9, fp
  5d1374:	e28a0004 	add	r0, sl, #4	; 0x4
  5d1378:	ebf6d63e 	bl	386c78 <__aeabi_uwrite8+0x648>
  5d137c:	e3500000 	cmp	r0, #0	; 0x0
  5d1380:	0a000134 	beq	5d1858 <_ZN7DayTimeC1Ev+0xc04>
  5d1384:	e59da024 	ldr	sl, [sp, #36]
  5d1388:	e35a0000 	cmp	sl, #0	; 0x0
  5d138c:	0a000007 	beq	5d13b0 <_ZN7DayTimeC1Ev+0x75c>
  5d1390:	e59a3000 	ldr	r3, [sl]
  5d1394:	e3a01001 	mov	r1, #1	; 0x1
  5d1398:	e513b010 	ldr	fp, [r3, #-16]
  5d139c:	e08a900b 	add	r9, sl, fp
  5d13a0:	e2890004 	add	r0, r9, #4	; 0x4
  5d13a4:	ebf6d633 	bl	386c78 <__aeabi_uwrite8+0x648>
  5d13a8:	e3500000 	cmp	r0, #0	; 0x0
  5d13ac:	0a000120 	beq	5d1834 <_ZN7DayTimeC1Ev+0xbe0>
  5d13b0:	e51f3318 	ldr	r3, [pc, #-792]	; 5d10a0 <_ZN7DayTimeC1Ev+0x44c>
  5d13b4:	e1a01007 	mov	r1, r7
  5d13b8:	e59420fc 	ldr	r2, [r4, #252]
  5d13bc:	e28d0020 	add	r0, sp, #32	; 0x20
  5d13c0:	e08f3003 	add	r3, pc, r3
  5d13c4:	e3a0c000 	mov	ip, #0	; 0x0
  5d13c8:	e58dc000 	str	ip, [sp]
  5d13cc:	ebfff8f2 	bl	5cf79c <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKcS4_>
  5d13d0:	e59d7020 	ldr	r7, [sp, #32]
  5d13d4:	e3570000 	cmp	r7, #0	; 0x0
  5d13d8:	0a000005 	beq	5d13f4 <_ZN7DayTimeC1Ev+0x7a0>
  5d13dc:	e5973000 	ldr	r3, [r7]
  5d13e0:	e3a01001 	mov	r1, #1	; 0x1
  5d13e4:	e5130010 	ldr	r0, [r3, #-16]
  5d13e8:	e2800004 	add	r0, r0, #4	; 0x4
  5d13ec:	e0870000 	add	r0, r7, r0
  5d13f0:	ebf6d612 	bl	386c40 <__aeabi_uwrite8+0x610>
  5d13f4:	e594a0f0 	ldr	sl, [r4, #240]
  5d13f8:	e58470f0 	str	r7, [r4, #240]
  5d13fc:	e35a0000 	cmp	sl, #0	; 0x0
  5d1400:	0a000007 	beq	5d1424 <_ZN7DayTimeC1Ev+0x7d0>
  5d1404:	e59a3000 	ldr	r3, [sl]
  5d1408:	e3a01001 	mov	r1, #1	; 0x1
  5d140c:	e5139010 	ldr	r9, [r3, #-16]
  5d1410:	e08a7009 	add	r7, sl, r9
  5d1414:	e2870004 	add	r0, r7, #4	; 0x4
  5d1418:	ebf6d616 	bl	386c78 <__aeabi_uwrite8+0x648>
  5d141c:	e3500000 	cmp	r0, #0	; 0x0
  5d1420:	0a0000fa 	beq	5d1810 <_ZN7DayTimeC1Ev+0xbbc>
  5d1424:	e59d7020 	ldr	r7, [sp, #32]
  5d1428:	e3570000 	cmp	r7, #0	; 0x0
  5d142c:	0a000007 	beq	5d1450 <_ZN7DayTimeC1Ev+0x7fc>
  5d1430:	e5973000 	ldr	r3, [r7]
  5d1434:	e3a01001 	mov	r1, #1	; 0x1
  5d1438:	e5139010 	ldr	r9, [r3, #-16]
  5d143c:	e087a009 	add	sl, r7, r9
  5d1440:	e28a0004 	add	r0, sl, #4	; 0x4
  5d1444:	ebf6d60b 	bl	386c78 <__aeabi_uwrite8+0x648>
  5d1448:	e3500000 	cmp	r0, #0	; 0x0
  5d144c:	0a0000e6 	beq	5d17ec <_ZN7DayTimeC1Ev+0xb98>
  5d1450:	ebf7005c 	bl	3915c8 <_Z14GetVideoDriverv>
  5d1454:	e3a01001 	mov	r1, #1	; 0x1
  5d1458:	e3a02000 	mov	r2, #0	; 0x0
  5d145c:	e5903000 	ldr	r3, [r0]
  5d1460:	e1a0e00f 	mov	lr, pc
  5d1464:	e593f084 	ldr	pc, [r3, #132]
  5d1468:	e51f13cc 	ldr	r1, [pc, #-972]	; 5d10a4 <_ZN7DayTimeC1Ev+0x450>
  5d146c:	e3002163 	movw	r2, #355	; 0x163
  5d1470:	e3a03001 	mov	r3, #1	; 0x1
  5d1474:	e08f1001 	add	r1, pc, r1
  5d1478:	e3a00f69 	mov	r0, #420	; 0x1a4
  5d147c:	ebf6eb8a 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5d1480:	e51f13e0 	ldr	r1, [pc, #-992]	; 5d10a8 <_ZN7DayTimeC1Ev+0x454>
  5d1484:	e3a02000 	mov	r2, #0	; 0x0
  5d1488:	e08f1001 	add	r1, pc, r1
  5d148c:	e1a07000 	mov	r7, r0
  5d1490:	ebfa7da6 	bl	470b30 <_ZN21CustomSkyBoxSceneNodeC1EPKci>
  5d1494:	e3570000 	cmp	r7, #0	; 0x0
  5d1498:	0a000005 	beq	5d14b4 <_ZN7DayTimeC1Ev+0x860>
  5d149c:	e5973000 	ldr	r3, [r7]
  5d14a0:	e3a01001 	mov	r1, #1	; 0x1
  5d14a4:	e513000c 	ldr	r0, [r3, #-12]
  5d14a8:	e2800004 	add	r0, r0, #4	; 0x4
  5d14ac:	e0870000 	add	r0, r7, r0
  5d14b0:	ebf6d5e2 	bl	386c40 <__aeabi_uwrite8+0x610>
  5d14b4:	e594a180 	ldr	sl, [r4, #384]
  5d14b8:	e5847180 	str	r7, [r4, #384]
  5d14bc:	e35a0000 	cmp	sl, #0	; 0x0
  5d14c0:	0a000007 	beq	5d14e4 <_ZN7DayTimeC1Ev+0x890>
  5d14c4:	e59a3000 	ldr	r3, [sl]
  5d14c8:	e3a01001 	mov	r1, #1	; 0x1
  5d14cc:	e513900c 	ldr	r9, [r3, #-12]
  5d14d0:	e08a7009 	add	r7, sl, r9
  5d14d4:	e2870004 	add	r0, r7, #4	; 0x4
  5d14d8:	ebf6d5e6 	bl	386c78 <__aeabi_uwrite8+0x648>
  5d14dc:	e3500000 	cmp	r0, #0	; 0x0
  5d14e0:	0a0000b8 	beq	5d17c8 <_ZN7DayTimeC1Ev+0xb74>
  5d14e4:	e7950008 	ldr	r0, [r5, r8]
  5d14e8:	ebf87342 	bl	3ee1f8 <_ZN5World13GetObjectRootEv>
  5d14ec:	e5943180 	ldr	r3, [r4, #384]
  5d14f0:	e3530000 	cmp	r3, #0	; 0x0
  5d14f4:	e5902000 	ldr	r2, [r0]
  5d14f8:	e1a05000 	mov	r5, r0
  5d14fc:	e5927070 	ldr	r7, [r2, #112]
  5d1500:	e58d301c 	str	r3, [sp, #28]
  5d1504:	0a000005 	beq	5d1520 <_ZN7DayTimeC1Ev+0x8cc>
  5d1508:	e5932000 	ldr	r2, [r3]
  5d150c:	e3a01001 	mov	r1, #1	; 0x1
  5d1510:	e512000c 	ldr	r0, [r2, #-12]
  5d1514:	e2800004 	add	r0, r0, #4	; 0x4
  5d1518:	e0830000 	add	r0, r3, r0
  5d151c:	ebf6d5c7 	bl	386c40 <__aeabi_uwrite8+0x610>
  5d1520:	e1a00005 	mov	r0, r5
  5d1524:	e28d101c 	add	r1, sp, #28	; 0x1c
  5d1528:	e12fff37 	blx	r7
  5d152c:	e59d501c 	ldr	r5, [sp, #28]
  5d1530:	e3550000 	cmp	r5, #0	; 0x0
  5d1534:	0a000007 	beq	5d1558 <_ZN7DayTimeC1Ev+0x904>
  5d1538:	e5953000 	ldr	r3, [r5]
  5d153c:	e3a01001 	mov	r1, #1	; 0x1
  5d1540:	e513800c 	ldr	r8, [r3, #-12]
  5d1544:	e0857008 	add	r7, r5, r8
  5d1548:	e2870004 	add	r0, r7, #4	; 0x4
  5d154c:	ebf6d5c9 	bl	386c78 <__aeabi_uwrite8+0x648>
  5d1550:	e3500000 	cmp	r0, #0	; 0x0
  5d1554:	0a000092 	beq	5d17a4 <_ZN7DayTimeC1Ev+0xb50>
  5d1558:	ebf7001a 	bl	3915c8 <_Z14GetVideoDriverv>
  5d155c:	e3a01001 	mov	r1, #1	; 0x1
  5d1560:	e1a02001 	mov	r2, r1
  5d1564:	e3a05000 	mov	r5, #0	; 0x0
  5d1568:	e5903000 	ldr	r3, [r0]
  5d156c:	e1a0e00f 	mov	lr, pc
  5d1570:	e593f084 	ldr	pc, [r3, #132]
  5d1574:	e5d400c0 	ldrb	r0, [r4, #192]
  5d1578:	eb0165f0 	bl	62ad40 <_ZN7Vehicle15changeEnvMapTexEb>
  5d157c:	e3e03000 	mvn	r3, #0	; 0x0
  5d1580:	e3e0c033 	mvn	ip, #51	; 0x33
  5d1584:	e3a0e019 	mov	lr, #25	; 0x19
  5d1588:	e5c43122 	strb	r3, [r4, #290]
  5d158c:	e1a00006 	mov	r0, r6
  5d1590:	e5c4311b 	strb	r3, [r4, #283]
  5d1594:	e1a01005 	mov	r1, r5
  5d1598:	e5c43117 	strb	r3, [r4, #279]
  5d159c:	e3a02040 	mov	r2, #64	; 0x40
  5d15a0:	e5c4311f 	strb	r3, [r4, #287]
  5d15a4:	e5c43123 	strb	r3, [r4, #291]
  5d15a8:	e5c43120 	strb	r3, [r4, #288]
  5d15ac:	e5c43121 	strb	r3, [r4, #289]
  5d15b0:	e5c45164 	strb	r5, [r4, #356]
  5d15b4:	e5c4c11e 	strb	ip, [r4, #286]
  5d15b8:	e5c4e116 	strb	lr, [r4, #278]
  5d15bc:	e5c4c118 	strb	ip, [r4, #280]
  5d15c0:	e5c4c119 	strb	ip, [r4, #281]
  5d15c4:	e5c4c11a 	strb	ip, [r4, #282]
  5d15c8:	e5c4e114 	strb	lr, [r4, #276]
  5d15cc:	e5c4e115 	strb	lr, [r4, #277]
  5d15d0:	e5c4c11c 	strb	ip, [r4, #284]
  5d15d4:	e5c4c11d 	strb	ip, [r4, #285]
  5d15d8:	ebf67d64 	bl	370b70 <_ZN3glf11GlobalsBaseD1Ev-0x9d8>
  5d15dc:	eef77a00 	fconsts	s15, #112
  5d15e0:	e59d702c 	ldr	r7, [sp, #44]
  5d15e4:	e2863020 	add	r3, r6, #32	; 0x20
  5d15e8:	e5c45164 	strb	r5, [r4, #356]
  5d15ec:	e1570005 	cmp	r7, r5
  5d15f0:	edc47a58 	fsts	s15, [r4, #352]
  5d15f4:	edc47a49 	fsts	s15, [r4, #292]
  5d15f8:	edc47a4e 	fsts	s15, [r4, #312]
  5d15fc:	edc47a53 	fsts	s15, [r4, #332]
  5d1600:	eddf7acf 	flds	s15, [pc, #828]
  5d1604:	edc67a08 	fsts	s15, [r6, #32]
  5d1608:	eddf7ace 	flds	s15, [pc, #824]
  5d160c:	edc37a02 	fsts	s15, [r3, #8]
  5d1610:	eddf7acd 	flds	s15, [pc, #820]
  5d1614:	edc37a01 	fsts	s15, [r3, #4]
  5d1618:	0a000007 	beq	5d163c <_ZN7DayTimeC1Ev+0x9e8>
  5d161c:	e5973000 	ldr	r3, [r7]
  5d1620:	e3a01001 	mov	r1, #1	; 0x1
  5d1624:	e513600c 	ldr	r6, [r3, #-12]
  5d1628:	e0875006 	add	r5, r7, r6
  5d162c:	e2850004 	add	r0, r5, #4	; 0x4
  5d1630:	ebf6d590 	bl	386c78 <__aeabi_uwrite8+0x648>
  5d1634:	e3500000 	cmp	r0, #0	; 0x0
  5d1638:	0a000050 	beq	5d1780 <_ZN7DayTimeC1Ev+0xb2c>
  5d163c:	e1a00004 	mov	r0, r4
  5d1640:	e28dd03c 	add	sp, sp, #60	; 0x3c
  5d1644:	ecbd8b02 	vldmia	sp!, {d8}
  5d1648:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5d164c:	e1a00009 	mov	r0, r9
  5d1650:	ebf67e18 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  5d1654:	e3500000 	cmp	r0, #0	; 0x0
  5d1658:	0afffee2 	beq	5d11e8 <_ZN7DayTimeC1Ev+0x594>
  5d165c:	e59fa2ec 	ldr	sl, [pc, #748]	; 5d1950 <_ZN7DayTimeC1Ev+0xcfc>
  5d1660:	e1a0100b 	mov	r1, fp
  5d1664:	e795b00a 	ldr	fp, [r5, sl]
  5d1668:	e1a0000b 	mov	r0, fp
  5d166c:	ebfa6c60 	bl	46c7f4 <_ZN13CLightFactoryC1Eb>
  5d1670:	e1a00009 	mov	r0, r9
  5d1674:	ebf67ebd 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  5d1678:	e59f32d4 	ldr	r3, [pc, #724]	; 5d1954 <_ZN7DayTimeC1Ev+0xd00>
  5d167c:	e1a0000b 	mov	r0, fp
  5d1680:	e7951003 	ldr	r1, [r5, r3]
  5d1684:	e59f32cc 	ldr	r3, [pc, #716]	; 5d1958 <_ZN7DayTimeC1Ev+0xd04>
  5d1688:	e7952003 	ldr	r2, [r5, r3]
  5d168c:	ebf67ce3 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  5d1690:	eafffed5 	b	5d11ec <_ZN7DayTimeC1Ev+0x598>
  5d1694:	e1a00009 	mov	r0, r9
  5d1698:	e79a300b 	ldr	r3, [sl, fp]
  5d169c:	e1a0e00f 	mov	lr, pc
  5d16a0:	e593f008 	ldr	pc, [r3, #8]
  5d16a4:	e79a300b 	ldr	r3, [sl, fp]
  5d16a8:	e1a00009 	mov	r0, r9
  5d16ac:	e1a0e00f 	mov	lr, pc
  5d16b0:	e593f004 	ldr	pc, [r3, #4]
  5d16b4:	e59f32a0 	ldr	r3, [pc, #672]	; 5d195c <_ZN7DayTimeC1Ev+0xd08>
  5d16b8:	e7959003 	ldr	r9, [r5, r3]
  5d16bc:	e599b000 	ldr	fp, [r9]
  5d16c0:	e21bb001 	ands	fp, fp, #1	; 0x1
  5d16c4:	1afffec7 	bne	5d11e8 <_ZN7DayTimeC1Ev+0x594>
  5d16c8:	eaffffdf 	b	5d164c <_ZN7DayTimeC1Ev+0x9f8>
  5d16cc:	e1a00009 	mov	r0, r9
  5d16d0:	e79a300b 	ldr	r3, [sl, fp]
  5d16d4:	e1a0e00f 	mov	lr, pc
  5d16d8:	e593f008 	ldr	pc, [r3, #8]
  5d16dc:	e79a300b 	ldr	r3, [sl, fp]
  5d16e0:	e1a00009 	mov	r0, r9
  5d16e4:	e1a0e00f 	mov	lr, pc
  5d16e8:	e593f004 	ldr	pc, [r3, #4]
  5d16ec:	eafffe9b 	b	5d1160 <_ZN7DayTimeC1Ev+0x50c>
  5d16f0:	e1a00007 	mov	r0, r7
  5d16f4:	e798300a 	ldr	r3, [r8, sl]
  5d16f8:	e1a0e00f 	mov	lr, pc
  5d16fc:	e593f008 	ldr	pc, [r3, #8]
  5d1700:	e798300a 	ldr	r3, [r8, sl]
  5d1704:	e1a00007 	mov	r0, r7
  5d1708:	e1a0e00f 	mov	lr, pc
  5d170c:	e593f004 	ldr	pc, [r3, #4]
  5d1710:	eafffe72 	b	5d10e0 <_ZN7DayTimeC1Ev+0x48c>
  5d1714:	e1a00007 	mov	r0, r7
  5d1718:	e798300a 	ldr	r3, [r8, sl]
  5d171c:	e1a0e00f 	mov	lr, pc
  5d1720:	e593f008 	ldr	pc, [r3, #8]
  5d1724:	e798300a 	ldr	r3, [r8, sl]
  5d1728:	e1a00007 	mov	r0, r7
  5d172c:	e1a0e00f 	mov	lr, pc
  5d1730:	e593f004 	ldr	pc, [r3, #4]
  5d1734:	eafffe2a 	b	5d0fe4 <_ZN7DayTimeC1Ev+0x390>
  5d1738:	e1a00007 	mov	r0, r7
  5d173c:	e798300a 	ldr	r3, [r8, sl]
  5d1740:	e1a0e00f 	mov	lr, pc
  5d1744:	e593f008 	ldr	pc, [r3, #8]
  5d1748:	e798300a 	ldr	r3, [r8, sl]
  5d174c:	e1a00007 	mov	r0, r7
  5d1750:	e1a0e00f 	mov	lr, pc
  5d1754:	e593f004 	ldr	pc, [r3, #4]
  5d1758:	eafffe04 	b	5d0f70 <_ZN7DayTimeC1Ev+0x31c>
  5d175c:	e1a00008 	mov	r0, r8
  5d1760:	e797300a 	ldr	r3, [r7, sl]
  5d1764:	e1a0e00f 	mov	lr, pc
  5d1768:	e593f008 	ldr	pc, [r3, #8]
  5d176c:	e797300a 	ldr	r3, [r7, sl]
  5d1770:	e1a00008 	mov	r0, r8
  5d1774:	e1a0e00f 	mov	lr, pc
  5d1778:	e593f004 	ldr	pc, [r3, #4]
  5d177c:	eafffdde 	b	5d0efc <_ZN7DayTimeC1Ev+0x2a8>
  5d1780:	e1a00005 	mov	r0, r5
  5d1784:	e7973006 	ldr	r3, [r7, r6]
  5d1788:	e1a0e00f 	mov	lr, pc
  5d178c:	e593f008 	ldr	pc, [r3, #8]
  5d1790:	e7973006 	ldr	r3, [r7, r6]
  5d1794:	e1a00005 	mov	r0, r5
  5d1798:	e1a0e00f 	mov	lr, pc
  5d179c:	e593f004 	ldr	pc, [r3, #4]
  5d17a0:	eaffffa5 	b	5d163c <_ZN7DayTimeC1Ev+0x9e8>
  5d17a4:	e1a00007 	mov	r0, r7
  5d17a8:	e7953008 	ldr	r3, [r5, r8]
  5d17ac:	e1a0e00f 	mov	lr, pc
  5d17b0:	e593f008 	ldr	pc, [r3, #8]
  5d17b4:	e7953008 	ldr	r3, [r5, r8]
  5d17b8:	e1a00007 	mov	r0, r7
  5d17bc:	e1a0e00f 	mov	lr, pc
  5d17c0:	e593f004 	ldr	pc, [r3, #4]
  5d17c4:	eaffff63 	b	5d1558 <_ZN7DayTimeC1Ev+0x904>
  5d17c8:	e1a00007 	mov	r0, r7
  5d17cc:	e79a3009 	ldr	r3, [sl, r9]
  5d17d0:	e1a0e00f 	mov	lr, pc
  5d17d4:	e593f008 	ldr	pc, [r3, #8]
  5d17d8:	e79a3009 	ldr	r3, [sl, r9]
  5d17dc:	e1a00007 	mov	r0, r7
  5d17e0:	e1a0e00f 	mov	lr, pc
  5d17e4:	e593f004 	ldr	pc, [r3, #4]
  5d17e8:	eaffff3d 	b	5d14e4 <_ZN7DayTimeC1Ev+0x890>
  5d17ec:	e1a0000a 	mov	r0, sl
  5d17f0:	e7973009 	ldr	r3, [r7, r9]
  5d17f4:	e1a0e00f 	mov	lr, pc
  5d17f8:	e593f008 	ldr	pc, [r3, #8]
  5d17fc:	e7973009 	ldr	r3, [r7, r9]
  5d1800:	e1a0000a 	mov	r0, sl
  5d1804:	e1a0e00f 	mov	lr, pc
  5d1808:	e593f004 	ldr	pc, [r3, #4]
  5d180c:	eaffff0f 	b	5d1450 <_ZN7DayTimeC1Ev+0x7fc>
  5d1810:	e1a00007 	mov	r0, r7
  5d1814:	e79a3009 	ldr	r3, [sl, r9]
  5d1818:	e1a0e00f 	mov	lr, pc
  5d181c:	e593f008 	ldr	pc, [r3, #8]
  5d1820:	e79a3009 	ldr	r3, [sl, r9]
  5d1824:	e1a00007 	mov	r0, r7
  5d1828:	e1a0e00f 	mov	lr, pc
  5d182c:	e593f004 	ldr	pc, [r3, #4]
  5d1830:	eafffefb 	b	5d1424 <_ZN7DayTimeC1Ev+0x7d0>
  5d1834:	e1a00009 	mov	r0, r9
  5d1838:	e79a300b 	ldr	r3, [sl, fp]
  5d183c:	e1a0e00f 	mov	lr, pc
  5d1840:	e593f008 	ldr	pc, [r3, #8]
  5d1844:	e79a300b 	ldr	r3, [sl, fp]
  5d1848:	e1a00009 	mov	r0, r9
  5d184c:	e1a0e00f 	mov	lr, pc
  5d1850:	e593f004 	ldr	pc, [r3, #4]
  5d1854:	eafffed5 	b	5d13b0 <_ZN7DayTimeC1Ev+0x75c>
  5d1858:	e1a0000a 	mov	r0, sl
  5d185c:	e799300b 	ldr	r3, [r9, fp]
  5d1860:	e1a0e00f 	mov	lr, pc
  5d1864:	e593f008 	ldr	pc, [r3, #8]
  5d1868:	e799300b 	ldr	r3, [r9, fp]
  5d186c:	e1a0000a 	mov	r0, sl
  5d1870:	e1a0e00f 	mov	lr, pc
  5d1874:	e593f004 	ldr	pc, [r3, #4]
  5d1878:	eafffec1 	b	5d1384 <_ZN7DayTimeC1Ev+0x730>
  5d187c:	e1a00009 	mov	r0, r9
  5d1880:	e79a300b 	ldr	r3, [sl, fp]
  5d1884:	e1a0e00f 	mov	lr, pc
  5d1888:	e593f008 	ldr	pc, [r3, #8]
  5d188c:	e79a300b 	ldr	r3, [sl, fp]
  5d1890:	e1a00009 	mov	r0, r9
  5d1894:	e1a0e00f 	mov	lr, pc
  5d1898:	e593f004 	ldr	pc, [r3, #4]
  5d189c:	e59400f4 	ldr	r0, [r4, #244]
  5d18a0:	e3500000 	cmp	r0, #0	; 0x0
  5d18a4:	1afffe7f 	bne	5d12a8 <_ZN7DayTimeC1Ev+0x654>
  5d18a8:	e59f00b0 	ldr	r0, [pc, #176]	; 5d1960 <_ZN7DayTimeC1Ev+0xd0c>
  5d18ac:	e3a010a6 	mov	r1, #166	; 0xa6
  5d18b0:	e59f20ac 	ldr	r2, [pc, #172]	; 5d1964 <_ZN7DayTimeC1Ev+0xd10>
  5d18b4:	e59f30ac 	ldr	r3, [pc, #172]	; 5d1968 <_ZN7DayTimeC1Ev+0xd14>
  5d18b8:	e08f0000 	add	r0, pc, r0
  5d18bc:	e08f2002 	add	r2, pc, r2
  5d18c0:	e08f3003 	add	r3, pc, r3
  5d18c4:	ebf67ead 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5d18c8:	e59400f4 	ldr	r0, [r4, #244]
  5d18cc:	eafffe75 	b	5d12a8 <_ZN7DayTimeC1Ev+0x654>
  5d18d0:	e1a0000a 	mov	r0, sl
  5d18d4:	e799300b 	ldr	r3, [r9, fp]
  5d18d8:	e1a0e00f 	mov	lr, pc
  5d18dc:	e593f008 	ldr	pc, [r3, #8]
  5d18e0:	e799300b 	ldr	r3, [r9, fp]
  5d18e4:	e1a0000a 	mov	r0, sl
  5d18e8:	e1a0e00f 	mov	lr, pc
  5d18ec:	e593f004 	ldr	pc, [r3, #4]
  5d18f0:	eafffe5e 	b	5d1270 <_ZN7DayTimeC1Ev+0x61c>
  5d18f4:	e59f0070 	ldr	r0, [pc, #112]	; 5d196c <_ZN7DayTimeC1Ev+0xd18>
  5d18f8:	e3a010a6 	mov	r1, #166	; 0xa6
  5d18fc:	e59f206c 	ldr	r2, [pc, #108]	; 5d1970 <_ZN7DayTimeC1Ev+0xd1c>
  5d1900:	e59f306c 	ldr	r3, [pc, #108]	; 5d1974 <_ZN7DayTimeC1Ev+0xd20>
  5d1904:	e08f0000 	add	r0, pc, r0
  5d1908:	e08f2002 	add	r2, pc, r2
  5d190c:	e08f3003 	add	r3, pc, r3
  5d1910:	ebf67e9a 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5d1914:	e59730d8 	ldr	r3, [r7, #216]
  5d1918:	eafffe6f 	b	5d12dc <_ZN7DayTimeC1Ev+0x688>
  5d191c:	e59f0054 	ldr	r0, [pc, #84]	; 5d1978 <_ZN7DayTimeC1Ev+0xd24>
  5d1920:	e3a010a6 	mov	r1, #166	; 0xa6
  5d1924:	e59f2050 	ldr	r2, [pc, #80]	; 5d197c <_ZN7DayTimeC1Ev+0xd28>
  5d1928:	e59f3050 	ldr	r3, [pc, #80]	; 5d1980 <_ZN7DayTimeC1Ev+0xd2c>
  5d192c:	e08f0000 	add	r0, pc, r0
  5d1930:	e08f2002 	add	r2, pc, r2
  5d1934:	e08f3003 	add	r3, pc, r3
  5d1938:	ebf67e90 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5d193c:	e59430f4 	ldr	r3, [r4, #244]
  5d1940:	eafffe6d 	b	5d12fc <_ZN7DayTimeC1Ev+0x6a8>
  5d1944:	bed67c67 	.word	0xbed67c67
  5d1948:	3f41c6e3 	.word	0x3f41c6e3
  5d194c:	bf00654e 	.word	0xbf00654e
  5d1950:	00004470 	.word	0x00004470
  5d1954:	000045e4 	.word	0x000045e4
  5d1958:	00001838 	.word	0x00001838
  5d195c:	00000f54 	.word	0x00000f54
  5d1960:	007584dc 	.word	0x007584dc
  5d1964:	00780b80 	.word	0x00780b80
  5d1968:	00758510 	.word	0x00758510
  5d196c:	00758490 	.word	0x00758490
  5d1970:	00780e80 	.word	0x00780e80
  5d1974:	007584c4 	.word	0x007584c4
  5d1978:	00758468 	.word	0x00758468
  5d197c:	00780b0c 	.word	0x00780b0c
  5d1980:	0075849c 	.word	0x0075849c
  5d1984:	007583f4 	.word	0x007583f4
  5d1988:	00780a98 	.word	0x00780a98
  5d198c:	00758428 	.word	0x00758428
  5d1990:	e51f0014 	ldr	r0, [pc, #-20]	; 5d1984 <_ZN7DayTimeC1Ev+0xd30>
  5d1994:	e3a010a6 	mov	r1, #166	; 0xa6
  5d1998:	e51f2018 	ldr	r2, [pc, #-24]	; 5d1988 <_ZN7DayTimeC1Ev+0xd34>
  5d199c:	e51f3018 	ldr	r3, [pc, #-24]	; 5d198c <_ZN7DayTimeC1Ev+0xd38>
  5d19a0:	e08f0000 	add	r0, pc, r0
  5d19a4:	e08f2002 	add	r2, pc, r2
  5d19a8:	e08f3003 	add	r3, pc, r3
  5d19ac:	ebf67e73 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5d19b0:	e59d102c 	ldr	r1, [sp, #44]
  5d19b4:	eafffe14 	b	5d120c <_ZN7DayTimeC1Ev+0x5b8>
