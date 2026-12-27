/* _ZN7Structs11PerfProfileC1ERKS0_
 * Structs::PerfProfile::PerfProfile(Structs::PerfProfile const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34512
 * Address: 0x003b6bd0  Size: 0x534
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Structs
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34512
 * Status: analysis listing
 */

003b6bd0 <_ZN7Structs11PerfProfileC1ERKS0_>:
  3b6bd0:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3b6bd4:	e1a06000 	mov	r6, r0
  3b6bd8:	e1a08001 	mov	r8, r1
  3b6bdc:	e24dd02c 	sub	sp, sp, #44	; 0x2c
  3b6be0:	eb0100ce 	bl	3f6f20 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EEC1ERKS6_>
  3b6be4:	e288100c 	add	r1, r8, #12	; 0xc
  3b6be8:	e286000c 	add	r0, r6, #12	; 0xc
  3b6bec:	e59fa508 	ldr	sl, [pc, #1288]	; 3b70fc <_ZN7Structs11PerfProfileC1ERKS0_+0x52c>
  3b6bf0:	eb0100ca 	bl	3f6f20 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EEC1ERKS6_>
  3b6bf4:	e2881018 	add	r1, r8, #24	; 0x18
  3b6bf8:	e2860018 	add	r0, r6, #24	; 0x18
  3b6bfc:	e08fa00a 	add	sl, pc, sl
  3b6c00:	eb00fab8 	bl	3f56e8 <_ZNSt6vectorIi13GameAllocatorIiEEC1ERKS2_>
  3b6c04:	e2881024 	add	r1, r8, #36	; 0x24
  3b6c08:	e2860024 	add	r0, r6, #36	; 0x24
  3b6c0c:	eb0100c3 	bl	3f6f20 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EEC1ERKS6_>
  3b6c10:	e5980030 	ldr	r0, [r8, #48]
  3b6c14:	e28d2024 	add	r2, sp, #36	; 0x24
  3b6c18:	e28d1020 	add	r1, sp, #32	; 0x20
  3b6c1c:	e240000c 	sub	r0, r0, #12	; 0xc
  3b6c20:	eb01391e 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3b6c24:	e2881034 	add	r1, r8, #52	; 0x34
  3b6c28:	e5860030 	str	r0, [r6, #48]
  3b6c2c:	e2860034 	add	r0, r6, #52	; 0x34
  3b6c30:	eb00faac 	bl	3f56e8 <_ZNSt6vectorIi13GameAllocatorIiEEC1ERKS2_>
  3b6c34:	e2881040 	add	r1, r8, #64	; 0x40
  3b6c38:	e2860040 	add	r0, r6, #64	; 0x40
  3b6c3c:	eb00faa9 	bl	3f56e8 <_ZNSt6vectorIi13GameAllocatorIiEEC1ERKS2_>
  3b6c40:	e598304c 	ldr	r3, [r8, #76]
  3b6c44:	e28d1018 	add	r1, sp, #24	; 0x18
  3b6c48:	e28d201c 	add	r2, sp, #28	; 0x1c
  3b6c4c:	e586304c 	str	r3, [r6, #76]
  3b6c50:	e5980050 	ldr	r0, [r8, #80]
  3b6c54:	e240000c 	sub	r0, r0, #12	; 0xc
  3b6c58:	eb013910 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3b6c5c:	e3063db7 	movw	r3, #28087	; 0x6db7
  3b6c60:	e34b36db 	movt	r3, #46811	; 0xb6db
  3b6c64:	e3a02000 	mov	r2, #0	; 0x0
  3b6c68:	e5860050 	str	r0, [r6, #80]
  3b6c6c:	e5d81054 	ldrb	r1, [r8, #84]
  3b6c70:	e5c61054 	strb	r1, [r6, #84]
  3b6c74:	e5981058 	ldr	r1, [r8, #88]
  3b6c78:	e5861058 	str	r1, [r6, #88]
  3b6c7c:	e598105c 	ldr	r1, [r8, #92]
  3b6c80:	e586105c 	str	r1, [r6, #92]
  3b6c84:	e5981060 	ldr	r1, [r8, #96]
  3b6c88:	e5861060 	str	r1, [r6, #96]
  3b6c8c:	edd87a19 	flds	s15, [r8, #100]
  3b6c90:	edc67a19 	fsts	s15, [r6, #100]
  3b6c94:	e5981068 	ldr	r1, [r8, #104]
  3b6c98:	e5861068 	str	r1, [r6, #104]
  3b6c9c:	e598106c 	ldr	r1, [r8, #108]
  3b6ca0:	e586106c 	str	r1, [r6, #108]
  3b6ca4:	edd87a1c 	flds	s15, [r8, #112]
  3b6ca8:	edc67a1c 	fsts	s15, [r6, #112]
  3b6cac:	e5981074 	ldr	r1, [r8, #116]
  3b6cb0:	e5861074 	str	r1, [r6, #116]
  3b6cb4:	e598507c 	ldr	r5, [r8, #124]
  3b6cb8:	e5981078 	ldr	r1, [r8, #120]
  3b6cbc:	e5862080 	str	r2, [r6, #128]
  3b6cc0:	e0615005 	rsb	r5, r1, r5
  3b6cc4:	e5862078 	str	r2, [r6, #120]
  3b6cc8:	e586207c 	str	r2, [r6, #124]
  3b6ccc:	e1a05145 	asr	r5, r5, #2
  3b6cd0:	e0050593 	mul	r5, r3, r5
  3b6cd4:	e1550002 	cmp	r5, r2
  3b6cd8:	01a04005 	moveq	r4, r5
  3b6cdc:	1a0000f3 	bne	3b70b0 <_ZN7Structs11PerfProfileC1ERKS0_+0x4e0>
  3b6ce0:	e5864078 	str	r4, [r6, #120]
  3b6ce4:	e0845005 	add	r5, r4, r5
  3b6ce8:	e586407c 	str	r4, [r6, #124]
  3b6cec:	e5865080 	str	r5, [r6, #128]
  3b6cf0:	e5985078 	ldr	r5, [r8, #120]
  3b6cf4:	e598907c 	ldr	r9, [r8, #124]
  3b6cf8:	e1550009 	cmp	r5, r9
  3b6cfc:	0a000056 	beq	3b6e5c <_ZN7Structs11PerfProfileC1ERKS0_+0x28c>
  3b6d00:	e59f23f8 	ldr	r2, [pc, #1016]	; 3b7100 <_ZN7Structs11PerfProfileC1ERKS0_+0x530>
  3b6d04:	e3a07000 	mov	r7, #0	; 0x0
  3b6d08:	e28d3014 	add	r3, sp, #20	; 0x14
  3b6d0c:	e88d000c 	stm	sp, {r2, r3}
  3b6d10:	e3540000 	cmp	r4, #0	; 0x0
  3b6d14:	0a00004c 	beq	3b6e4c <_ZN7Structs11PerfProfileC1ERKS0_+0x27c>
  3b6d18:	e595b000 	ldr	fp, [r5]
  3b6d1c:	e24bb00c 	sub	fp, fp, #12	; 0xc
  3b6d20:	e59b3008 	ldr	r3, [fp, #8]
  3b6d24:	e3530000 	cmp	r3, #0	; 0x0
  3b6d28:	ba0000d6 	blt	3b7088 <_ZN7Structs11PerfProfileC1ERKS0_+0x4b8>
  3b6d2c:	e59d2000 	ldr	r2, [sp]
  3b6d30:	e79a3002 	ldr	r3, [sl, r2]
  3b6d34:	e15b0003 	cmp	fp, r3
  3b6d38:	1a0000eb 	bne	3b70ec <_ZN7Structs11PerfProfileC1ERKS0_+0x51c>
  3b6d3c:	e28b000c 	add	r0, fp, #12	; 0xc
  3b6d40:	e5840000 	str	r0, [r4]
  3b6d44:	e9950808 	ldmib	r5, {r3, fp}
  3b6d48:	e5847004 	str	r7, [r4, #4]
  3b6d4c:	e063b00b 	rsb	fp, r3, fp
  3b6d50:	e5847008 	str	r7, [r4, #8]
  3b6d54:	e584700c 	str	r7, [r4, #12]
  3b6d58:	e1b0b14b 	asrs	fp, fp, #2
  3b6d5c:	01a0b007 	moveq	fp, r7
  3b6d60:	01a00007 	moveq	r0, r7
  3b6d64:	1a0000c3 	bne	3b7078 <_ZN7Structs11PerfProfileC1ERKS0_+0x4a8>
  3b6d68:	e5840004 	str	r0, [r4, #4]
  3b6d6c:	e080b00b 	add	fp, r0, fp
  3b6d70:	e5840008 	str	r0, [r4, #8]
  3b6d74:	e584b00c 	str	fp, [r4, #12]
  3b6d78:	e9950006 	ldmib	r5, {r1, r2}
  3b6d7c:	e1510002 	cmp	r1, r2
  3b6d80:	0a00000e 	beq	3b6dc0 <_ZN7Structs11PerfProfileC1ERKS0_+0x1f0>
  3b6d84:	e281c004 	add	ip, r1, #4	; 0x4
  3b6d88:	e3a03000 	mov	r3, #0	; 0x0
  3b6d8c:	e06cc002 	rsb	ip, ip, r2
  3b6d90:	e3ccc003 	bic	ip, ip, #3	; 0x3
  3b6d94:	e28cc004 	add	ip, ip, #4	; 0x4
  3b6d98:	e0802003 	add	r2, r0, r3
  3b6d9c:	e3520000 	cmp	r2, #0	; 0x0
  3b6da0:	10812003 	addne	r2, r1, r3
  3b6da4:	1dd27a00 	fldsne	s15, [r2]
  3b6da8:	1e172a90 	fmrsne	r2, s15
  3b6dac:	17802003 	strne	r2, [r0, r3]
  3b6db0:	e2833004 	add	r3, r3, #4	; 0x4
  3b6db4:	e153000c 	cmp	r3, ip
  3b6db8:	1afffff6 	bne	3b6d98 <_ZN7Structs11PerfProfileC1ERKS0_+0x1c8>
  3b6dbc:	e0800003 	add	r0, r0, r3
  3b6dc0:	e5840008 	str	r0, [r4, #8]
  3b6dc4:	e595b014 	ldr	fp, [r5, #20]
  3b6dc8:	e5953010 	ldr	r3, [r5, #16]
  3b6dcc:	e5847010 	str	r7, [r4, #16]
  3b6dd0:	e063b00b 	rsb	fp, r3, fp
  3b6dd4:	e5847014 	str	r7, [r4, #20]
  3b6dd8:	e5847018 	str	r7, [r4, #24]
  3b6ddc:	e1b0b14b 	asrs	fp, fp, #2
  3b6de0:	01a0b007 	moveq	fp, r7
  3b6de4:	01a00007 	moveq	r0, r7
  3b6de8:	1a00009e 	bne	3b7068 <_ZN7Structs11PerfProfileC1ERKS0_+0x498>
  3b6dec:	e5840010 	str	r0, [r4, #16]
  3b6df0:	e080b00b 	add	fp, r0, fp
  3b6df4:	e5840014 	str	r0, [r4, #20]
  3b6df8:	e584b018 	str	fp, [r4, #24]
  3b6dfc:	e5951010 	ldr	r1, [r5, #16]
  3b6e00:	e5952014 	ldr	r2, [r5, #20]
  3b6e04:	e1510002 	cmp	r1, r2
  3b6e08:	0a00000e 	beq	3b6e48 <_ZN7Structs11PerfProfileC1ERKS0_+0x278>
  3b6e0c:	e281c004 	add	ip, r1, #4	; 0x4
  3b6e10:	e3a03000 	mov	r3, #0	; 0x0
  3b6e14:	e06cc002 	rsb	ip, ip, r2
  3b6e18:	e3ccc003 	bic	ip, ip, #3	; 0x3
  3b6e1c:	e28cc004 	add	ip, ip, #4	; 0x4
  3b6e20:	e0802003 	add	r2, r0, r3
  3b6e24:	e3520000 	cmp	r2, #0	; 0x0
  3b6e28:	10812003 	addne	r2, r1, r3
  3b6e2c:	1dd27a00 	fldsne	s15, [r2]
  3b6e30:	1e172a90 	fmrsne	r2, s15
  3b6e34:	17802003 	strne	r2, [r0, r3]
  3b6e38:	e2833004 	add	r3, r3, #4	; 0x4
  3b6e3c:	e153000c 	cmp	r3, ip
  3b6e40:	1afffff6 	bne	3b6e20 <_ZN7Structs11PerfProfileC1ERKS0_+0x250>
  3b6e44:	e0800003 	add	r0, r0, r3
  3b6e48:	e5840014 	str	r0, [r4, #20]
  3b6e4c:	e285501c 	add	r5, r5, #28	; 0x1c
  3b6e50:	e284401c 	add	r4, r4, #28	; 0x1c
  3b6e54:	e1590005 	cmp	r9, r5
  3b6e58:	1affffac 	bne	3b6d10 <_ZN7Structs11PerfProfileC1ERKS0_+0x140>
  3b6e5c:	e586407c 	str	r4, [r6, #124]
  3b6e60:	e28810ac 	add	r1, r8, #172	; 0xac
  3b6e64:	e5983084 	ldr	r3, [r8, #132]
  3b6e68:	e28600ac 	add	r0, r6, #172	; 0xac
  3b6e6c:	e5863084 	str	r3, [r6, #132]
  3b6e70:	e5983088 	ldr	r3, [r8, #136]
  3b6e74:	e5863088 	str	r3, [r6, #136]
  3b6e78:	e598308c 	ldr	r3, [r8, #140]
  3b6e7c:	e586308c 	str	r3, [r6, #140]
  3b6e80:	e5983090 	ldr	r3, [r8, #144]
  3b6e84:	e5863090 	str	r3, [r6, #144]
  3b6e88:	e5983094 	ldr	r3, [r8, #148]
  3b6e8c:	e5863094 	str	r3, [r6, #148]
  3b6e90:	e5983098 	ldr	r3, [r8, #152]
  3b6e94:	e5863098 	str	r3, [r6, #152]
  3b6e98:	e598309c 	ldr	r3, [r8, #156]
  3b6e9c:	e586309c 	str	r3, [r6, #156]
  3b6ea0:	e59830a0 	ldr	r3, [r8, #160]
  3b6ea4:	e58630a0 	str	r3, [r6, #160]
  3b6ea8:	e59830a4 	ldr	r3, [r8, #164]
  3b6eac:	e58630a4 	str	r3, [r6, #164]
  3b6eb0:	e59830a8 	ldr	r3, [r8, #168]
  3b6eb4:	e58630a8 	str	r3, [r6, #168]
  3b6eb8:	eb010018 	bl	3f6f20 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EEC1ERKS6_>
  3b6ebc:	e59830b8 	ldr	r3, [r8, #184]
  3b6ec0:	e28d100c 	add	r1, sp, #12	; 0xc
  3b6ec4:	e28d2010 	add	r2, sp, #16	; 0x10
  3b6ec8:	e58630b8 	str	r3, [r6, #184]
  3b6ecc:	e59830bc 	ldr	r3, [r8, #188]
  3b6ed0:	e58630bc 	str	r3, [r6, #188]
  3b6ed4:	e59830c0 	ldr	r3, [r8, #192]
  3b6ed8:	e58630c0 	str	r3, [r6, #192]
  3b6edc:	e59800c4 	ldr	r0, [r8, #196]
  3b6ee0:	e240000c 	sub	r0, r0, #12	; 0xc
  3b6ee4:	eb01386d 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3b6ee8:	e3a03000 	mov	r3, #0	; 0x0
  3b6eec:	e58600c4 	str	r0, [r6, #196]
  3b6ef0:	e59820c8 	ldr	r2, [r8, #200]
  3b6ef4:	e58620c8 	str	r2, [r6, #200]
  3b6ef8:	e59820cc 	ldr	r2, [r8, #204]
  3b6efc:	e58620cc 	str	r2, [r6, #204]
  3b6f00:	edd87a34 	flds	s15, [r8, #208]
  3b6f04:	edc67a34 	fsts	s15, [r6, #208]
  3b6f08:	e59820d4 	ldr	r2, [r8, #212]
  3b6f0c:	e58620d4 	str	r2, [r6, #212]
  3b6f10:	edd87a36 	flds	s15, [r8, #216]
  3b6f14:	edc67a36 	fsts	s15, [r6, #216]
  3b6f18:	e59820dc 	ldr	r2, [r8, #220]
  3b6f1c:	e58620dc 	str	r2, [r6, #220]
  3b6f20:	e59820e0 	ldr	r2, [r8, #224]
  3b6f24:	e58620e0 	str	r2, [r6, #224]
  3b6f28:	e59820e4 	ldr	r2, [r8, #228]
  3b6f2c:	e58620e4 	str	r2, [r6, #228]
  3b6f30:	e59820e8 	ldr	r2, [r8, #232]
  3b6f34:	e58620e8 	str	r2, [r6, #232]
  3b6f38:	e59820ec 	ldr	r2, [r8, #236]
  3b6f3c:	e58620ec 	str	r2, [r6, #236]
  3b6f40:	e59810f4 	ldr	r1, [r8, #244]
  3b6f44:	e59820f0 	ldr	r2, [r8, #240]
  3b6f48:	e58630f8 	str	r3, [r6, #248]
  3b6f4c:	e0622001 	rsb	r2, r2, r1
  3b6f50:	e58630f0 	str	r3, [r6, #240]
  3b6f54:	e58630f4 	str	r3, [r6, #244]
  3b6f58:	e1b051c2 	asrs	r5, r2, #3
  3b6f5c:	01a04005 	moveq	r4, r5
  3b6f60:	1a000058 	bne	3b70c8 <_ZN7Structs11PerfProfileC1ERKS0_+0x4f8>
  3b6f64:	e58640f0 	str	r4, [r6, #240]
  3b6f68:	e0845005 	add	r5, r4, r5
  3b6f6c:	e58640f4 	str	r4, [r6, #244]
  3b6f70:	e58650f8 	str	r5, [r6, #248]
  3b6f74:	e59850f0 	ldr	r5, [r8, #240]
  3b6f78:	e59870f4 	ldr	r7, [r8, #244]
  3b6f7c:	e1550007 	cmp	r5, r7
  3b6f80:	0a000014 	beq	3b6fd8 <_ZN7Structs11PerfProfileC1ERKS0_+0x408>
  3b6f84:	e59f9174 	ldr	r9, [pc, #372]	; 3b7100 <_ZN7Structs11PerfProfileC1ERKS0_+0x530>
  3b6f88:	e28d3008 	add	r3, sp, #8	; 0x8
  3b6f8c:	e58d3000 	str	r3, [sp]
  3b6f90:	e3540000 	cmp	r4, #0	; 0x0
  3b6f94:	0a00000b 	beq	3b6fc8 <_ZN7Structs11PerfProfileC1ERKS0_+0x3f8>
  3b6f98:	e595b000 	ldr	fp, [r5]
  3b6f9c:	e24bb00c 	sub	fp, fp, #12	; 0xc
  3b6fa0:	e59b3008 	ldr	r3, [fp, #8]
  3b6fa4:	e3530000 	cmp	r3, #0	; 0x0
  3b6fa8:	ba00003b 	blt	3b709c <_ZN7Structs11PerfProfileC1ERKS0_+0x4cc>
  3b6fac:	e79a3009 	ldr	r3, [sl, r9]
  3b6fb0:	e15b0003 	cmp	fp, r3
  3b6fb4:	1a000048 	bne	3b70dc <_ZN7Structs11PerfProfileC1ERKS0_+0x50c>
  3b6fb8:	e28b000c 	add	r0, fp, #12	; 0xc
  3b6fbc:	e5840000 	str	r0, [r4]
  3b6fc0:	e5953004 	ldr	r3, [r5, #4]
  3b6fc4:	e5843004 	str	r3, [r4, #4]
  3b6fc8:	e2855008 	add	r5, r5, #8	; 0x8
  3b6fcc:	e2844008 	add	r4, r4, #8	; 0x8
  3b6fd0:	e1570005 	cmp	r7, r5
  3b6fd4:	1affffed 	bne	3b6f90 <_ZN7Structs11PerfProfileC1ERKS0_+0x3c0>
  3b6fd8:	e58640f4 	str	r4, [r6, #244]
  3b6fdc:	e1a00006 	mov	r0, r6
  3b6fe0:	e59830fc 	ldr	r3, [r8, #252]
  3b6fe4:	e58630fc 	str	r3, [r6, #252]
  3b6fe8:	edd87a40 	flds	s15, [r8, #256]
  3b6fec:	edc67a40 	fsts	s15, [r6, #256]
  3b6ff0:	edd87a41 	flds	s15, [r8, #260]
  3b6ff4:	edc67a41 	fsts	s15, [r6, #260]
  3b6ff8:	e5d83108 	ldrb	r3, [r8, #264]
  3b6ffc:	e5c63108 	strb	r3, [r6, #264]
  3b7000:	e5d83109 	ldrb	r3, [r8, #265]
  3b7004:	e5c63109 	strb	r3, [r6, #265]
  3b7008:	e5d8310a 	ldrb	r3, [r8, #266]
  3b700c:	e5c6310a 	strb	r3, [r6, #266]
  3b7010:	e5d8310b 	ldrb	r3, [r8, #267]
  3b7014:	e5c6310b 	strb	r3, [r6, #267]
  3b7018:	e5d8310c 	ldrb	r3, [r8, #268]
  3b701c:	e5c6310c 	strb	r3, [r6, #268]
  3b7020:	e5d8310d 	ldrb	r3, [r8, #269]
  3b7024:	e5c6310d 	strb	r3, [r6, #269]
  3b7028:	e5d8310e 	ldrb	r3, [r8, #270]
  3b702c:	e5c6310e 	strb	r3, [r6, #270]
  3b7030:	e5d8310f 	ldrb	r3, [r8, #271]
  3b7034:	e5c6310f 	strb	r3, [r6, #271]
  3b7038:	e5d83110 	ldrb	r3, [r8, #272]
  3b703c:	e5c63110 	strb	r3, [r6, #272]
  3b7040:	e5983114 	ldr	r3, [r8, #276]
  3b7044:	e5863114 	str	r3, [r6, #276]
  3b7048:	edd87a46 	flds	s15, [r8, #280]
  3b704c:	edc67a46 	fsts	s15, [r6, #280]
  3b7050:	edd87a47 	flds	s15, [r8, #284]
  3b7054:	edc67a47 	fsts	s15, [r6, #284]
  3b7058:	edd87a48 	flds	s15, [r8, #288]
  3b705c:	edc67a48 	fsts	s15, [r6, #288]
  3b7060:	e28dd02c 	add	sp, sp, #44	; 0x2c
  3b7064:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3b7068:	e1a0b10b 	lsl	fp, fp, #2
  3b706c:	e1a0000b 	mov	r0, fp
  3b7070:	ebff54bc 	bl	38c368 <_Z11CustomAllocj>
  3b7074:	eaffff5c 	b	3b6dec <_ZN7Structs11PerfProfileC1ERKS0_+0x21c>
  3b7078:	e1a0b10b 	lsl	fp, fp, #2
  3b707c:	e1a0000b 	mov	r0, fp
  3b7080:	ebff54b8 	bl	38c368 <_Z11CustomAllocj>
  3b7084:	eaffff37 	b	3b6d68 <_ZN7Structs11PerfProfileC1ERKS0_+0x198>
  3b7088:	e1a0000b 	mov	r0, fp
  3b708c:	e59d1004 	ldr	r1, [sp, #4]
  3b7090:	e3a02000 	mov	r2, #0	; 0x0
  3b7094:	eb014d49 	bl	40a5c0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep8_M_cloneERKS2_j>
  3b7098:	eaffff28 	b	3b6d40 <_ZN7Structs11PerfProfileC1ERKS0_+0x170>
  3b709c:	e1a0000b 	mov	r0, fp
  3b70a0:	e59d1000 	ldr	r1, [sp]
  3b70a4:	e3a02000 	mov	r2, #0	; 0x0
  3b70a8:	eb014d44 	bl	40a5c0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep8_M_cloneERKS2_j>
  3b70ac:	eaffffc2 	b	3b6fbc <_ZN7Structs11PerfProfileC1ERKS0_+0x3ec>
  3b70b0:	e1a03285 	lsl	r3, r5, #5
  3b70b4:	e0435105 	sub	r5, r3, r5, lsl #2
  3b70b8:	e1a00005 	mov	r0, r5
  3b70bc:	ebff54a9 	bl	38c368 <_Z11CustomAllocj>
  3b70c0:	e1a04000 	mov	r4, r0
  3b70c4:	eaffff05 	b	3b6ce0 <_ZN7Structs11PerfProfileC1ERKS0_+0x110>
  3b70c8:	e1a05185 	lsl	r5, r5, #3
  3b70cc:	e1a00005 	mov	r0, r5
  3b70d0:	ebff54a4 	bl	38c368 <_Z11CustomAllocj>
  3b70d4:	e1a04000 	mov	r4, r0
  3b70d8:	eaffffa1 	b	3b6f64 <_ZN7Structs11PerfProfileC1ERKS0_+0x394>
  3b70dc:	e28b0008 	add	r0, fp, #8	; 0x8
  3b70e0:	e3a01001 	mov	r1, #1	; 0x1
  3b70e4:	eb2333c6 	bl	c84004 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bec8>
  3b70e8:	eaffffb2 	b	3b6fb8 <_ZN7Structs11PerfProfileC1ERKS0_+0x3e8>
  3b70ec:	e28b0008 	add	r0, fp, #8	; 0x8
  3b70f0:	e3a01001 	mov	r1, #1	; 0x1
  3b70f4:	eb2333c2 	bl	c84004 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bec8>
  3b70f8:	eaffff0f 	b	3b6d3c <_ZN7Structs11PerfProfileC1ERKS0_+0x16c>
  3b70fc:	00ace8a8 	.word	0x00ace8a8
  3b7100:	000041b8 	.word	0x000041b8
