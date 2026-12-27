/* _ZN16AnimationManager14loadAnimationsEPKc
 * AnimationManager::loadAnimations(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18793
 * Address: 0x005e5e58  Size: 0x364
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimationManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 18793
 * Status: analysis listing
 */

005e5e58 <_ZN16AnimationManager14loadAnimationsEPKc>:
  5e5e58:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5e5e5c:	e59f4344 	ldr	r4, [pc, #836]	; 5e61a8 <_ZN16AnimationManager14loadAnimationsEPKc+0x350>
  5e5e60:	e59fa344 	ldr	sl, [pc, #836]	; 5e61ac <_ZN16AnimationManager14loadAnimationsEPKc+0x354>
  5e5e64:	e24dd034 	sub	sp, sp, #52	; 0x34
  5e5e68:	e08f4004 	add	r4, pc, r4
  5e5e6c:	e59f833c 	ldr	r8, [pc, #828]	; 5e61b0 <_ZN16AnimationManager14loadAnimationsEPKc+0x358>
  5e5e70:	e59f733c 	ldr	r7, [pc, #828]	; 5e61b4 <_ZN16AnimationManager14loadAnimationsEPKc+0x35c>
  5e5e74:	e28d6030 	add	r6, sp, #48	; 0x30
  5e5e78:	e794300a 	ldr	r3, [r4, sl]
  5e5e7c:	e5933000 	ldr	r3, [r3]
  5e5e80:	e1a00003 	mov	r0, r3
  5e5e84:	e5933000 	ldr	r3, [r3]
  5e5e88:	e1a0e00f 	mov	lr, pc
  5e5e8c:	e593f01c 	ldr	pc, [r3, #28]
  5e5e90:	e3a02004 	mov	r2, #4	; 0x4
  5e5e94:	e3a03000 	mov	r3, #0	; 0x0
  5e5e98:	e28d1028 	add	r1, sp, #40	; 0x28
  5e5e9c:	e58d002c 	str	r0, [sp, #44]
  5e5ea0:	e590c000 	ldr	ip, [r0]
  5e5ea4:	e1a0e00f 	mov	lr, pc
  5e5ea8:	e59cf014 	ldr	pc, [ip, #20]
  5e5eac:	e7940008 	ldr	r0, [r4, r8]
  5e5eb0:	e3061db7 	movw	r1, #28087	; 0x6db7
  5e5eb4:	e59d2028 	ldr	r2, [sp, #40]
  5e5eb8:	e34b16db 	movt	r1, #46811	; 0xb6db
  5e5ebc:	e7949007 	ldr	r9, [r4, r7]
  5e5ec0:	e5905004 	ldr	r5, [r0, #4]
  5e5ec4:	e1a0c002 	mov	ip, r2
  5e5ec8:	e590e000 	ldr	lr, [r0]
  5e5ecc:	e2899008 	add	r9, r9, #8	; 0x8
  5e5ed0:	e5269024 	str	r9, [r6, #-36]!
  5e5ed4:	e06e3005 	rsb	r3, lr, r5
  5e5ed8:	e1a03143 	asr	r3, r3, #2
  5e5edc:	e0030391 	mul	r3, r1, r3
  5e5ee0:	e1520003 	cmp	r2, r3
  5e5ee4:	2a000026 	bcs	5e5f84 <_ZN16AnimationManager14loadAnimationsEPKc+0x12c>
  5e5ee8:	e1a03282 	lsl	r3, r2, #5
  5e5eec:	e0433102 	sub	r3, r3, r2, lsl #2
  5e5ef0:	e08ee003 	add	lr, lr, r3
  5e5ef4:	e15e0005 	cmp	lr, r5
  5e5ef8:	0a000005 	beq	5e5f14 <_ZN16AnimationManager14loadAnimationsEPKc+0xbc>
  5e5efc:	e1a02009 	mov	r2, r9
  5e5f00:	e1a0300e 	mov	r3, lr
  5e5f04:	e483201c 	str	r2, [r3], #28
  5e5f08:	e1530005 	cmp	r3, r5
  5e5f0c:	1afffffc 	bne	5e5f04 <_ZN16AnimationManager14loadAnimationsEPKc+0xac>
  5e5f10:	e59d2028 	ldr	r2, [sp, #40]
  5e5f14:	e7943008 	ldr	r3, [r4, r8]
  5e5f18:	e1a0c002 	mov	ip, r2
  5e5f1c:	e583e004 	str	lr, [r3, #4]
  5e5f20:	e35c0000 	cmp	ip, #0	; 0x0
  5e5f24:	da00000d 	ble	5e5f60 <_ZN16AnimationManager14loadAnimationsEPKc+0x108>
  5e5f28:	e3a05000 	mov	r5, #0	; 0x0
  5e5f2c:	e7947008 	ldr	r7, [r4, r8]
  5e5f30:	e1a06005 	mov	r6, r5
  5e5f34:	e5973000 	ldr	r3, [r7]
  5e5f38:	e2866001 	add	r6, r6, #1	; 0x1
  5e5f3c:	e59d102c 	ldr	r1, [sp, #44]
  5e5f40:	e0830005 	add	r0, r3, r5
  5e5f44:	e7933005 	ldr	r3, [r3, r5]
  5e5f48:	e285501c 	add	r5, r5, #28	; 0x1c
  5e5f4c:	e1a0e00f 	mov	lr, pc
  5e5f50:	e593f004 	ldr	pc, [r3, #4]
  5e5f54:	e59d3028 	ldr	r3, [sp, #40]
  5e5f58:	e1530006 	cmp	r3, r6
  5e5f5c:	cafffff4 	bgt	5e5f34 <_ZN16AnimationManager14loadAnimationsEPKc+0xdc>
  5e5f60:	e794300a 	ldr	r3, [r4, sl]
  5e5f64:	e28d102c 	add	r1, sp, #44	; 0x2c
  5e5f68:	e5933000 	ldr	r3, [r3]
  5e5f6c:	e1a00003 	mov	r0, r3
  5e5f70:	e5933000 	ldr	r3, [r3]
  5e5f74:	e1a0e00f 	mov	lr, pc
  5e5f78:	e593f014 	ldr	pc, [r3, #20]
  5e5f7c:	e28dd034 	add	sp, sp, #52	; 0x34
  5e5f80:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5e5f84:	e0522003 	subs	r2, r2, r3
  5e5f88:	e58d2004 	str	r2, [sp, #4]
  5e5f8c:	0affffe3 	beq	5e5f20 <_ZN16AnimationManager14loadAnimationsEPKc+0xc8>
  5e5f90:	e5902008 	ldr	r2, [r0, #8]
  5e5f94:	e0652002 	rsb	r2, r5, r2
  5e5f98:	e1a02142 	asr	r2, r2, #2
  5e5f9c:	e0010291 	mul	r1, r1, r2
  5e5fa0:	e59d2004 	ldr	r2, [sp, #4]
  5e5fa4:	e1520001 	cmp	r2, r1
  5e5fa8:	8a000021 	bhi	5e6034 <_ZN16AnimationManager14loadAnimationsEPKc+0x1dc>
  5e5fac:	e59db010 	ldr	fp, [sp, #16]
  5e5fb0:	e1a03005 	mov	r3, r5
  5e5fb4:	e59d9014 	ldr	r9, [sp, #20]
  5e5fb8:	e5dd6018 	ldrb	r6, [sp, #24]
  5e5fbc:	e59de01c 	ldr	lr, [sp, #28]
  5e5fc0:	e59dc020 	ldr	ip, [sp, #32]
  5e5fc4:	e59d0024 	ldr	r0, [sp, #36]
  5e5fc8:	e3530000 	cmp	r3, #0	; 0x0
  5e5fcc:	0a000008 	beq	5e5ff4 <_ZN16AnimationManager14loadAnimationsEPKc+0x19c>
  5e5fd0:	e7941007 	ldr	r1, [r4, r7]
  5e5fd4:	e583b004 	str	fp, [r3, #4]
  5e5fd8:	e2811008 	add	r1, r1, #8	; 0x8
  5e5fdc:	e5839008 	str	r9, [r3, #8]
  5e5fe0:	e5831000 	str	r1, [r3]
  5e5fe4:	e5c3600c 	strb	r6, [r3, #12]
  5e5fe8:	e583e010 	str	lr, [r3, #16]
  5e5fec:	e583c014 	str	ip, [r3, #20]
  5e5ff0:	e5830018 	str	r0, [r3, #24]
  5e5ff4:	e2522001 	subs	r2, r2, #1	; 0x1
  5e5ff8:	e283301c 	add	r3, r3, #28	; 0x1c
  5e5ffc:	1afffff1 	bne	5e5fc8 <_ZN16AnimationManager14loadAnimationsEPKc+0x170>
  5e6000:	e59d3004 	ldr	r3, [sp, #4]
  5e6004:	e1a00005 	mov	r0, r5
  5e6008:	e794c008 	ldr	ip, [r4, r8]
  5e600c:	e1a01005 	mov	r1, r5
  5e6010:	e1a02283 	lsl	r2, r3, #5
  5e6014:	e59ce004 	ldr	lr, [ip, #4]
  5e6018:	e0422103 	sub	r2, r2, r3, lsl #2
  5e601c:	e1a0300c 	mov	r3, ip
  5e6020:	e08e2002 	add	r2, lr, r2
  5e6024:	e58c2004 	str	r2, [ip, #4]
  5e6028:	eb0003d6 	bl	5e6f88 <_ZSt22__uninitialized_move_aIPN4Data19AnimationDescriptorES2_13GameAllocatorIS1_EET0_T_S6_S5_RT1_>
  5e602c:	e59dc028 	ldr	ip, [sp, #40]
  5e6030:	eaffffba 	b	5e5f20 <_ZN16AnimationManager14loadAnimationsEPKc+0xc8>
  5e6034:	e58d3000 	str	r3, [sp]
  5e6038:	eb00045b 	bl	5e71ac <_ZNSt6vectorIN4Data12AnimationSetE13GameAllocatorIS1_EED1Ev+0x11c>
  5e603c:	e3092249 	movw	r2, #37449	; 0x9249
  5e6040:	e59dc004 	ldr	ip, [sp, #4]
  5e6044:	e3402924 	movt	r2, #2340	; 0x924
  5e6048:	e59d3000 	ldr	r3, [sp]
  5e604c:	e1a01002 	mov	r1, r2
  5e6050:	e0602002 	rsb	r2, r0, r2
  5e6054:	e15c0002 	cmp	ip, r2
  5e6058:	8a00004f 	bhi	5e619c <_ZN16AnimationManager14loadAnimationsEPKc+0x344>
  5e605c:	e150000c 	cmp	r0, ip
  5e6060:	20809000 	addcs	r9, r0, r0
  5e6064:	3080900c 	addcc	r9, r0, ip
  5e6068:	e1500009 	cmp	r0, r9
  5e606c:	83e0b003 	mvnhi	fp, #3	; 0x3
  5e6070:	8a000043 	bhi	5e6184 <_ZN16AnimationManager14loadAnimationsEPKc+0x32c>
  5e6074:	e1590001 	cmp	r9, r1
  5e6078:	21a09001 	movcs	r9, r1
  5e607c:	e3590000 	cmp	r9, #0	; 0x0
  5e6080:	e1a0b289 	lsl	fp, r9, #5
  5e6084:	e04bb109 	sub	fp, fp, r9, lsl #2
  5e6088:	1a00003d 	bne	5e6184 <_ZN16AnimationManager14loadAnimationsEPKc+0x32c>
  5e608c:	e1a01283 	lsl	r1, r3, #5
  5e6090:	e59d2004 	ldr	r2, [sp, #4]
  5e6094:	e0413103 	sub	r3, r1, r3, lsl #2
  5e6098:	e0893003 	add	r3, r9, r3
  5e609c:	ea000000 	b	5e60a4 <_ZN16AnimationManager14loadAnimationsEPKc+0x24c>
  5e60a0:	e283301c 	add	r3, r3, #28	; 0x1c
  5e60a4:	e3530000 	cmp	r3, #0	; 0x0
  5e60a8:	0a00000e 	beq	5e60e8 <_ZN16AnimationManager14loadAnimationsEPKc+0x290>
  5e60ac:	e7941007 	ldr	r1, [r4, r7]
  5e60b0:	e2811008 	add	r1, r1, #8	; 0x8
  5e60b4:	e5831000 	str	r1, [r3]
  5e60b8:	e5961004 	ldr	r1, [r6, #4]
  5e60bc:	e5831004 	str	r1, [r3, #4]
  5e60c0:	e5961008 	ldr	r1, [r6, #8]
  5e60c4:	e5831008 	str	r1, [r3, #8]
  5e60c8:	e5d6100c 	ldrb	r1, [r6, #12]
  5e60cc:	e5c3100c 	strb	r1, [r3, #12]
  5e60d0:	e5961010 	ldr	r1, [r6, #16]
  5e60d4:	e5831010 	str	r1, [r3, #16]
  5e60d8:	e5961014 	ldr	r1, [r6, #20]
  5e60dc:	e5831014 	str	r1, [r3, #20]
  5e60e0:	e5961018 	ldr	r1, [r6, #24]
  5e60e4:	e5831018 	str	r1, [r3, #24]
  5e60e8:	e2522001 	subs	r2, r2, #1	; 0x1
  5e60ec:	1affffeb 	bne	5e60a0 <_ZN16AnimationManager14loadAnimationsEPKc+0x248>
  5e60f0:	e7946008 	ldr	r6, [r4, r8]
  5e60f4:	e1a01005 	mov	r1, r5
  5e60f8:	e1a02009 	mov	r2, r9
  5e60fc:	e1a03006 	mov	r3, r6
  5e6100:	e5960000 	ldr	r0, [r6]
  5e6104:	eb00039f 	bl	5e6f88 <_ZSt22__uninitialized_move_aIPN4Data19AnimationDescriptorES2_13GameAllocatorIS1_EET0_T_S6_S5_RT1_>
  5e6108:	e59d3004 	ldr	r3, [sp, #4]
  5e610c:	e59dc004 	ldr	ip, [sp, #4]
  5e6110:	e5961004 	ldr	r1, [r6, #4]
  5e6114:	e1a02283 	lsl	r2, r3, #5
  5e6118:	e1a03006 	mov	r3, r6
  5e611c:	e042210c 	sub	r2, r2, ip, lsl #2
  5e6120:	e0802002 	add	r2, r0, r2
  5e6124:	e1a00005 	mov	r0, r5
  5e6128:	eb000396 	bl	5e6f88 <_ZSt22__uninitialized_move_aIPN4Data19AnimationDescriptorES2_13GameAllocatorIS1_EET0_T_S6_S5_RT1_>
  5e612c:	e5962004 	ldr	r2, [r6, #4]
  5e6130:	e5963000 	ldr	r3, [r6]
  5e6134:	e1530002 	cmp	r3, r2
  5e6138:	e1a05000 	mov	r5, r0
  5e613c:	0a000004 	beq	5e6154 <_ZN16AnimationManager14loadAnimationsEPKc+0x2fc>
  5e6140:	e7941007 	ldr	r1, [r4, r7]
  5e6144:	e2811008 	add	r1, r1, #8	; 0x8
  5e6148:	e483101c 	str	r1, [r3], #28
  5e614c:	e1520003 	cmp	r2, r3
  5e6150:	1afffffc 	bne	5e6148 <_ZN16AnimationManager14loadAnimationsEPKc+0x2f0>
  5e6154:	e7943008 	ldr	r3, [r4, r8]
  5e6158:	e5930000 	ldr	r0, [r3]
  5e615c:	e3500000 	cmp	r0, #0	; 0x0
  5e6160:	0a000002 	beq	5e6170 <_ZN16AnimationManager14loadAnimationsEPKc+0x318>
  5e6164:	e3a01000 	mov	r1, #0	; 0x0
  5e6168:	ebf69884 	bl	38c380 <_Z10CustomFreePvi>
  5e616c:	e7943008 	ldr	r3, [r4, r8]
  5e6170:	e089b00b 	add	fp, r9, fp
  5e6174:	e59dc028 	ldr	ip, [sp, #40]
  5e6178:	e9830820 	stmib	r3, {r5, fp}
  5e617c:	e5839000 	str	r9, [r3]
  5e6180:	eaffff66 	b	5e5f20 <_ZN16AnimationManager14loadAnimationsEPKc+0xc8>
  5e6184:	e1a0000b 	mov	r0, fp
  5e6188:	e58d3000 	str	r3, [sp]
  5e618c:	ebf69875 	bl	38c368 <_Z11CustomAllocj>
  5e6190:	e59d3000 	ldr	r3, [sp]
  5e6194:	e1a09000 	mov	r9, r0
  5e6198:	eaffffbb 	b	5e608c <_ZN16AnimationManager14loadAnimationsEPKc+0x234>
  5e619c:	e59f0014 	ldr	r0, [pc, #20]	; 5e61b8 <_ZN16AnimationManager14loadAnimationsEPKc+0x360>
  5e61a0:	e08f0000 	add	r0, pc, r0
  5e61a4:	eb194ce1 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  5e61a8:	0089f63c 	.word	0x0089f63c
  5e61ac:	00000dcc 	.word	0x00000dcc
  5e61b0:	00003f10 	.word	0x00003f10
  5e61b4:	0000232c 	.word	0x0000232c
  5e61b8:	006a9608 	.word	0x006a9608
