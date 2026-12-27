/* _Z21NativeGetCheatMissionRKN7gameswf12FunctionCallE
 * NativeGetCheatMission(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32065
 * Address: 0x005a3e70  Size: 0x6d8
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32065
 * Status: analysis listing
 */

005a3e70 <_Z21NativeGetCheatMissionRKN7gameswf12FunctionCallE>:
  5a3e70:	e59f26a8 	ldr	r2, [pc, #1704]	; 5a4520 <_Z21NativeGetCheatMissionRKN7gameswf12FunctionCallE+0x6b0>
  5a3e74:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5a3e78:	e24dd0fc 	sub	sp, sp, #252	; 0xfc
  5a3e7c:	e59f16a0 	ldr	r1, [pc, #1696]	; 5a4524 <_Z21NativeGetCheatMissionRKN7gameswf12FunctionCallE+0x6b4>
  5a3e80:	e58d202c 	str	r2, [sp, #44]
  5a3e84:	e59dc02c 	ldr	ip, [sp, #44]
  5a3e88:	e08f1001 	add	r1, pc, r1
  5a3e8c:	e58d1024 	str	r1, [sp, #36]
  5a3e90:	e58d000c 	str	r0, [sp, #12]
  5a3e94:	e791100c 	ldr	r1, [r1, ip]
  5a3e98:	e5903014 	ldr	r3, [r0, #20]
  5a3e9c:	e590200c 	ldr	r2, [r0, #12]
  5a3ea0:	e5911000 	ldr	r1, [r1]
  5a3ea4:	e0833083 	add	r3, r3, r3, lsl #1
  5a3ea8:	e58d10f4 	str	r1, [sp, #244]
  5a3eac:	e1a03103 	lsl	r3, r3, #2
  5a3eb0:	e5922000 	ldr	r2, [r2]
  5a3eb4:	e0821003 	add	r1, r2, r3
  5a3eb8:	e19230d3 	ldrsb	r3, [r2, r3]
  5a3ebc:	e3530005 	cmp	r3, #5	; 0x5
  5a3ec0:	13a00000 	movne	r0, #0	; 0x0
  5a3ec4:	158d0010 	strne	r0, [sp, #16]
  5a3ec8:	05911004 	ldreq	r1, [r1, #4]
  5a3ecc:	058d1010 	streq	r1, [sp, #16]
  5a3ed0:	ebfaf3f1 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  5a3ed4:	e28d107c 	add	r1, sp, #124	; 0x7c
  5a3ed8:	e58d1004 	str	r1, [sp, #4]
  5a3edc:	e2813004 	add	r3, r1, #4	; 0x4
  5a3ee0:	e59f1640 	ldr	r1, [pc, #1600]	; 5a4528 <_Z21NativeGetCheatMissionRKN7gameswf12FunctionCallE+0x6b8>
  5a3ee4:	e3a02000 	mov	r2, #0	; 0x0
  5a3ee8:	e08f1001 	add	r1, pc, r1
  5a3eec:	e58d1014 	str	r1, [sp, #20]
  5a3ef0:	e59f1634 	ldr	r1, [pc, #1588]	; 5a452c <_Z21NativeGetCheatMissionRKN7gameswf12FunctionCallE+0x6bc>
  5a3ef4:	e1a08002 	mov	r8, r2
  5a3ef8:	e08f1001 	add	r1, pc, r1
  5a3efc:	e58d1018 	str	r1, [sp, #24]
  5a3f00:	e59f1628 	ldr	r1, [pc, #1576]	; 5a4530 <_Z21NativeGetCheatMissionRKN7gameswf12FunctionCallE+0x6c0>
  5a3f04:	e08f1001 	add	r1, pc, r1
  5a3f08:	e58d101c 	str	r1, [sp, #28]
  5a3f0c:	e59f1620 	ldr	r1, [pc, #1568]	; 5a4534 <_Z21NativeGetCheatMissionRKN7gameswf12FunctionCallE+0x6c4>
  5a3f10:	e08f1001 	add	r1, pc, r1
  5a3f14:	e58d1028 	str	r1, [sp, #40]
  5a3f18:	e5905004 	ldr	r5, [r0, #4]
  5a3f1c:	e4832004 	str	r2, [r3], #4
  5a3f20:	e58d207c 	str	r2, [sp, #124]
  5a3f24:	e4832004 	str	r2, [r3], #4
  5a3f28:	e4832004 	str	r2, [r3], #4
  5a3f2c:	e4832004 	str	r2, [r3], #4
  5a3f30:	e4832004 	str	r2, [r3], #4
  5a3f34:	e4832004 	str	r2, [r3], #4
  5a3f38:	e5832000 	str	r2, [r3]
  5a3f3c:	e5953074 	ldr	r3, [r5, #116]
  5a3f40:	e1580003 	cmp	r8, r3
  5a3f44:	aa000124 	bge	5a43dc <_Z21NativeGetCheatMissionRKN7gameswf12FunctionCallE+0x56c>
  5a3f48:	e59f15e8 	ldr	r1, [pc, #1512]	; 5a4538 <_Z21NativeGetCheatMissionRKN7gameswf12FunctionCallE+0x6c8>
  5a3f4c:	e2888001 	add	r8, r8, #1	; 0x1
  5a3f50:	e1a02008 	mov	r2, r8
  5a3f54:	e59d0004 	ldr	r0, [sp, #4]
  5a3f58:	e08f1001 	add	r1, pc, r1
  5a3f5c:	ebf734aa 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  5a3f60:	e59d200c 	ldr	r2, [sp, #12]
  5a3f64:	e592600c 	ldr	r6, [r2, #12]
  5a3f68:	e5964068 	ldr	r4, [r6, #104]
  5a3f6c:	e3540000 	cmp	r4, #0	; 0x0
  5a3f70:	0a00000d 	beq	5a3fac <_Z21NativeGetCheatMissionRKN7gameswf12FunctionCallE+0x13c>
  5a3f74:	e5960064 	ldr	r0, [r6, #100]
  5a3f78:	e5d03004 	ldrb	r3, [r0, #4]
  5a3f7c:	e3530000 	cmp	r3, #0	; 0x0
  5a3f80:	1a000009 	bne	5a3fac <_Z21NativeGetCheatMissionRKN7gameswf12FunctionCallE+0x13c>
  5a3f84:	e5901000 	ldr	r1, [r0]
  5a3f88:	e2411001 	sub	r1, r1, #1	; 0x1
  5a3f8c:	e5801000 	str	r1, [r0]
  5a3f90:	e3510000 	cmp	r1, #0	; 0x0
  5a3f94:	1a000000 	bne	5a3f9c <_Z21NativeGetCheatMissionRKN7gameswf12FunctionCallE+0x12c>
  5a3f98:	eb0f8b09 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5a3f9c:	e3a03000 	mov	r3, #0	; 0x0
  5a3fa0:	e5863068 	str	r3, [r6, #104]
  5a3fa4:	e1a04003 	mov	r4, r3
  5a3fa8:	e5863064 	str	r3, [r6, #100]
  5a3fac:	e3a01000 	mov	r1, #0	; 0x0
  5a3fb0:	e3a00060 	mov	r0, #96	; 0x60
  5a3fb4:	eb0f8b29 	bl	986c60 <_ZnwjN7gameswf7MemHintE>
  5a3fb8:	e1a01004 	mov	r1, r4
  5a3fbc:	e58d0000 	str	r0, [sp]
  5a3fc0:	eb0f6aae 	bl	97ea80 <_ZN7gameswf7ASArrayC1EPNS_6PlayerE>
  5a3fc4:	e5953078 	ldr	r3, [r5, #120]
  5a3fc8:	e3530000 	cmp	r3, #0	; 0x0
  5a3fcc:	da0000cc 	ble	5a4304 <_Z21NativeGetCheatMissionRKN7gameswf12FunctionCallE+0x494>
  5a3fd0:	e59f3564 	ldr	r3, [pc, #1380]	; 5a453c <_Z21NativeGetCheatMissionRKN7gameswf12FunctionCallE+0x6cc>
  5a3fd4:	e3a04000 	mov	r4, #0	; 0x0
  5a3fd8:	e58d3020 	str	r3, [sp, #32]
  5a3fdc:	ea000003 	b	5a3ff0 <_Z21NativeGetCheatMissionRKN7gameswf12FunctionCallE+0x180>
  5a3fe0:	e5953078 	ldr	r3, [r5, #120]
  5a3fe4:	e2844001 	add	r4, r4, #1	; 0x1
  5a3fe8:	e1540003 	cmp	r4, r3
  5a3fec:	aa0000c4 	bge	5a4304 <_Z21NativeGetCheatMissionRKN7gameswf12FunctionCallE+0x494>
  5a3ff0:	e1a01004 	mov	r1, r4
  5a3ff4:	e1a00005 	mov	r0, r5
  5a3ff8:	eb009d22 	bl	5cb488 <_ZNK7Mission7missionEi>
  5a3ffc:	e1a01004 	mov	r1, r4
  5a4000:	e1a0a000 	mov	sl, r0
  5a4004:	e1a00005 	mov	r0, r5
  5a4008:	eb009d1e 	bl	5cb488 <_ZNK7Mission7missionEi>
  5a400c:	e5906004 	ldr	r6, [r0, #4]
  5a4010:	e1580006 	cmp	r8, r6
  5a4014:	1afffff1 	bne	5a3fe0 <_Z21NativeGetCheatMissionRKN7gameswf12FunctionCallE+0x170>
  5a4018:	e59dc00c 	ldr	ip, [sp, #12]
  5a401c:	e59c700c 	ldr	r7, [ip, #12]
  5a4020:	e5979068 	ldr	r9, [r7, #104]
  5a4024:	e3590000 	cmp	r9, #0	; 0x0
  5a4028:	0a00000d 	beq	5a4064 <_Z21NativeGetCheatMissionRKN7gameswf12FunctionCallE+0x1f4>
  5a402c:	e5970064 	ldr	r0, [r7, #100]
  5a4030:	e5d03004 	ldrb	r3, [r0, #4]
  5a4034:	e3530000 	cmp	r3, #0	; 0x0
  5a4038:	1a000009 	bne	5a4064 <_Z21NativeGetCheatMissionRKN7gameswf12FunctionCallE+0x1f4>
  5a403c:	e5901000 	ldr	r1, [r0]
  5a4040:	e2411001 	sub	r1, r1, #1	; 0x1
  5a4044:	e5801000 	str	r1, [r0]
  5a4048:	e3510000 	cmp	r1, #0	; 0x0
  5a404c:	1a000000 	bne	5a4054 <_Z21NativeGetCheatMissionRKN7gameswf12FunctionCallE+0x1e4>
  5a4050:	eb0f8adb 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5a4054:	e3a03000 	mov	r3, #0	; 0x0
  5a4058:	e5873068 	str	r3, [r7, #104]
  5a405c:	e1a09003 	mov	r9, r3
  5a4060:	e5873064 	str	r3, [r7, #100]
  5a4064:	e3a01000 	mov	r1, #0	; 0x0
  5a4068:	e3a0003c 	mov	r0, #60	; 0x3c
  5a406c:	eb0f8afb 	bl	986c60 <_ZnwjN7gameswf7MemHintE>
  5a4070:	e1a01009 	mov	r1, r9
  5a4074:	e28db0d8 	add	fp, sp, #216	; 0xd8
  5a4078:	e28d9064 	add	r9, sp, #100	; 0x64
  5a407c:	e1a07000 	mov	r7, r0
  5a4080:	eb109a88 	bl	9caaa8 <_ZN7gameswf8ASObjectC1EPNS_6PlayerE>
  5a4084:	e1a0000b 	mov	r0, fp
  5a4088:	e3a0100a 	mov	r1, #10	; 0xa
  5a408c:	e5973000 	ldr	r3, [r7]
  5a4090:	e593301c 	ldr	r3, [r3, #28]
  5a4094:	e58d3008 	str	r3, [sp, #8]
  5a4098:	e3a03001 	mov	r3, #1	; 0x1
  5a409c:	e5cd30d8 	strb	r3, [sp, #216]
  5a40a0:	e3a03000 	mov	r3, #0	; 0x0
  5a40a4:	e5cd30d9 	strb	r3, [sp, #217]
  5a40a8:	eb0f8b5e 	bl	986e28 <_ZN7gameswf6String6resizeEi>
  5a40ac:	e1dd3dd8 	ldrsb	r3, [sp, #216]
  5a40b0:	e3a0100b 	mov	r1, #11	; 0xb
  5a40b4:	e59d2014 	ldr	r2, [sp, #20]
  5a40b8:	e3730001 	cmn	r3, #1	; 0x1
  5a40bc:	128b0001 	addne	r0, fp, #1	; 0x1
  5a40c0:	059d00e4 	ldreq	r0, [sp, #228]
  5a40c4:	eb0f98b9 	bl	98a3b0 <_ZN7gameswf8Strcpy_sEPcjPKc>
  5a40c8:	ee064a90 	fmsr	s13, r4
  5a40cc:	eeb87be6 	fsitod	d7, s13
  5a40d0:	e59d10e8 	ldr	r1, [sp, #232]
  5a40d4:	e3e02000 	mvn	r2, #0	; 0x0
  5a40d8:	e28d3070 	add	r3, sp, #112	; 0x70
  5a40dc:	e7d71012 	bfi	r1, r2, #0, #24
  5a40e0:	e58d10e8 	str	r1, [sp, #232]
  5a40e4:	e3a00002 	mov	r0, #2	; 0x2
  5a40e8:	e5cd0064 	strb	r0, [sp, #100]
  5a40ec:	e1a01c21 	lsr	r1, r1, #24
  5a40f0:	e289c004 	add	ip, r9, #4	; 0x4
  5a40f4:	e7c0101f 	bfc	r1, #0, #1
  5a40f8:	e5cd10eb 	strb	r1, [sp, #235]
  5a40fc:	e1a02009 	mov	r2, r9
  5a4100:	ed8d7b1c 	vstr	d7, [sp, #112]
  5a4104:	e8930003 	ldm	r3, {r0, r1}
  5a4108:	e3a03000 	mov	r3, #0	; 0x0
  5a410c:	e5cd3065 	strb	r3, [sp, #101]
  5a4110:	e88c0003 	stm	ip, {r0, r1}
  5a4114:	e1a0100b 	mov	r1, fp
  5a4118:	e59d3008 	ldr	r3, [sp, #8]
  5a411c:	e1a00007 	mov	r0, r7
  5a4120:	e12fff33 	blx	r3
  5a4124:	e1a00009 	mov	r0, r9
  5a4128:	eb11d1e6 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a412c:	e1dd3dd8 	ldrsb	r3, [sp, #216]
  5a4130:	e3730001 	cmn	r3, #1	; 0x1
  5a4134:	0a0000da 	beq	5a44a4 <_Z21NativeGetCheatMissionRKN7gameswf12FunctionCallE+0x634>
  5a4138:	e3a03000 	mov	r3, #0	; 0x0
  5a413c:	e58d30f0 	str	r3, [sp, #240]
  5a4140:	e58d30ec 	str	r3, [sp, #236]
  5a4144:	e59a301c 	ldr	r3, [sl, #28]
  5a4148:	e3530003 	cmp	r3, #3	; 0x3
  5a414c:	128d90ec 	addne	r9, sp, #236	; 0xec
  5a4150:	0a0000dd 	beq	5a44cc <_Z21NativeGetCheatMissionRKN7gameswf12FunctionCallE+0x65c>
  5a4154:	e3530000 	cmp	r3, #0	; 0x0
  5a4158:	0a0000a8 	beq	5a4400 <_Z21NativeGetCheatMissionRKN7gameswf12FunctionCallE+0x590>
  5a415c:	e3530001 	cmp	r3, #1	; 0x1
  5a4160:	0a0000b2 	beq	5a4430 <_Z21NativeGetCheatMissionRKN7gameswf12FunctionCallE+0x5c0>
  5a4164:	e3530002 	cmp	r3, #2	; 0x2
  5a4168:	0a0000bc 	beq	5a4460 <_Z21NativeGetCheatMissionRKN7gameswf12FunctionCallE+0x5f0>
  5a416c:	e3530004 	cmp	r3, #4	; 0x4
  5a4170:	0a0000c4 	beq	5a4488 <_Z21NativeGetCheatMissionRKN7gameswf12FunctionCallE+0x618>
  5a4174:	e5973000 	ldr	r3, [r7]
  5a4178:	e28da0c4 	add	sl, sp, #196	; 0xc4
  5a417c:	e1a0000a 	mov	r0, sl
  5a4180:	e3a01005 	mov	r1, #5	; 0x5
  5a4184:	e28d6058 	add	r6, sp, #88	; 0x58
  5a4188:	e593b01c 	ldr	fp, [r3, #28]
  5a418c:	e3a03001 	mov	r3, #1	; 0x1
  5a4190:	e5cd30c4 	strb	r3, [sp, #196]
  5a4194:	e3a03000 	mov	r3, #0	; 0x0
  5a4198:	e5cd30c5 	strb	r3, [sp, #197]
  5a419c:	eb0f8b21 	bl	986e28 <_ZN7gameswf6String6resizeEi>
  5a41a0:	e1dd3cd4 	ldrsb	r3, [sp, #196]
  5a41a4:	e3a01006 	mov	r1, #6	; 0x6
  5a41a8:	e59d2018 	ldr	r2, [sp, #24]
  5a41ac:	e3730001 	cmn	r3, #1	; 0x1
  5a41b0:	128a0001 	addne	r0, sl, #1	; 0x1
  5a41b4:	059d00d0 	ldreq	r0, [sp, #208]
  5a41b8:	eb0f987c 	bl	98a3b0 <_ZN7gameswf8Strcpy_sEPcjPKc>
  5a41bc:	e59d30d4 	ldr	r3, [sp, #212]
  5a41c0:	e3e02000 	mvn	r2, #0	; 0x0
  5a41c4:	e1a01009 	mov	r1, r9
  5a41c8:	e7d73012 	bfi	r3, r2, #0, #24
  5a41cc:	e1a00006 	mov	r0, r6
  5a41d0:	e58d30d4 	str	r3, [sp, #212]
  5a41d4:	e3a02000 	mov	r2, #0	; 0x0
  5a41d8:	e1a03c23 	lsr	r3, r3, #24
  5a41dc:	e5cd2059 	strb	r2, [sp, #89]
  5a41e0:	e7c0301f 	bfc	r3, #0, #1
  5a41e4:	e5cd2058 	strb	r2, [sp, #88]
  5a41e8:	e5cd30d7 	strb	r3, [sp, #215]
  5a41ec:	eb11d42e 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5a41f0:	e1a0100a 	mov	r1, sl
  5a41f4:	e1a02006 	mov	r2, r6
  5a41f8:	e1a00007 	mov	r0, r7
  5a41fc:	e12fff3b 	blx	fp
  5a4200:	e1a00006 	mov	r0, r6
  5a4204:	eb11d1af 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a4208:	e1dd3cd4 	ldrsb	r3, [sp, #196]
  5a420c:	e3730001 	cmn	r3, #1	; 0x1
  5a4210:	0a0000bd 	beq	5a450c <_Z21NativeGetCheatMissionRKN7gameswf12FunctionCallE+0x69c>
  5a4214:	e5973000 	ldr	r3, [r7]
  5a4218:	e28d60b0 	add	r6, sp, #176	; 0xb0
  5a421c:	e1a00006 	mov	r0, r6
  5a4220:	e3a01006 	mov	r1, #6	; 0x6
  5a4224:	e28da04c 	add	sl, sp, #76	; 0x4c
  5a4228:	e593901c 	ldr	r9, [r3, #28]
  5a422c:	e3a03001 	mov	r3, #1	; 0x1
  5a4230:	e5cd30b0 	strb	r3, [sp, #176]
  5a4234:	e3a03000 	mov	r3, #0	; 0x0
  5a4238:	e5cd30b1 	strb	r3, [sp, #177]
  5a423c:	eb0f8af9 	bl	986e28 <_ZN7gameswf6String6resizeEi>
  5a4240:	e1dd3bd0 	ldrsb	r3, [sp, #176]
  5a4244:	e3a01007 	mov	r1, #7	; 0x7
  5a4248:	e59d201c 	ldr	r2, [sp, #28]
  5a424c:	e3730001 	cmn	r3, #1	; 0x1
  5a4250:	12860001 	addne	r0, r6, #1	; 0x1
  5a4254:	059d00bc 	ldreq	r0, [sp, #188]
  5a4258:	eb0f9854 	bl	98a3b0 <_ZN7gameswf8Strcpy_sEPcjPKc>
  5a425c:	e59d30c0 	ldr	r3, [sp, #192]
  5a4260:	e3e02000 	mvn	r2, #0	; 0x0
  5a4264:	e1a01006 	mov	r1, r6
  5a4268:	e7d73012 	bfi	r3, r2, #0, #24
  5a426c:	e58d30c0 	str	r3, [sp, #192]
  5a4270:	e1a0200a 	mov	r2, sl
  5a4274:	e3a0c001 	mov	ip, #1	; 0x1
  5a4278:	e1a03c23 	lsr	r3, r3, #24
  5a427c:	e1a00007 	mov	r0, r7
  5a4280:	e7c0301f 	bfc	r3, #0, #1
  5a4284:	e5cd30c3 	strb	r3, [sp, #195]
  5a4288:	e5953014 	ldr	r3, [r5, #20]
  5a428c:	e5cdc04c 	strb	ip, [sp, #76]
  5a4290:	e3a0c000 	mov	ip, #0	; 0x0
  5a4294:	e1540003 	cmp	r4, r3
  5a4298:	13a03000 	movne	r3, #0	; 0x0
  5a429c:	03a03001 	moveq	r3, #1	; 0x1
  5a42a0:	e5cdc04d 	strb	ip, [sp, #77]
  5a42a4:	e5cd3050 	strb	r3, [sp, #80]
  5a42a8:	e12fff39 	blx	r9
  5a42ac:	e1a0000a 	mov	r0, sl
  5a42b0:	eb11d184 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a42b4:	e1dd3bd0 	ldrsb	r3, [sp, #176]
  5a42b8:	e3730001 	cmn	r3, #1	; 0x1
  5a42bc:	0a00008e 	beq	5a44fc <_Z21NativeGetCheatMissionRKN7gameswf12FunctionCallE+0x68c>
  5a42c0:	e1a00007 	mov	r0, r7
  5a42c4:	e28d6040 	add	r6, sp, #64	; 0x40
  5a42c8:	e3a03005 	mov	r3, #5	; 0x5
  5a42cc:	e58d7044 	str	r7, [sp, #68]
  5a42d0:	e5cd3040 	strb	r3, [sp, #64]
  5a42d4:	e3a03000 	mov	r3, #0	; 0x0
  5a42d8:	e5cd3041 	strb	r3, [sp, #65]
  5a42dc:	eb0f966d 	bl	989c98 <_ZNK7gameswf10RefCounted6addRefEv>
  5a42e0:	e59d0000 	ldr	r0, [sp]
  5a42e4:	e1a01006 	mov	r1, r6
  5a42e8:	eb0f6ba0 	bl	97f170 <_ZN7gameswf7ASArray4pushERKNS_7ASValueE>
  5a42ec:	e1a00006 	mov	r0, r6
  5a42f0:	eb11d174 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a42f4:	e5953078 	ldr	r3, [r5, #120]
  5a42f8:	e2844001 	add	r4, r4, #1	; 0x1
  5a42fc:	e1540003 	cmp	r4, r3
  5a4300:	baffff3a 	blt	5a3ff0 <_Z21NativeGetCheatMissionRKN7gameswf12FunctionCallE+0x180>
  5a4304:	e59d0010 	ldr	r0, [sp, #16]
  5a4308:	e28d409c 	add	r4, sp, #156	; 0x9c
  5a430c:	e5903000 	ldr	r3, [r0]
  5a4310:	e59d0004 	ldr	r0, [sp, #4]
  5a4314:	e593601c 	ldr	r6, [r3, #28]
  5a4318:	e3a03001 	mov	r3, #1	; 0x1
  5a431c:	e5cd309c 	strb	r3, [sp, #156]
  5a4320:	e3a03000 	mov	r3, #0	; 0x0
  5a4324:	e5cd309d 	strb	r3, [sp, #157]
  5a4328:	ebf7308d 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  5a432c:	e1a07000 	mov	r7, r0
  5a4330:	e1a00004 	mov	r0, r4
  5a4334:	e1a01007 	mov	r1, r7
  5a4338:	eb0f8aba 	bl	986e28 <_ZN7gameswf6String6resizeEi>
  5a433c:	e1dd39dc 	ldrsb	r3, [sp, #156]
  5a4340:	e2871001 	add	r1, r7, #1	; 0x1
  5a4344:	e59d2004 	ldr	r2, [sp, #4]
  5a4348:	e3730001 	cmn	r3, #1	; 0x1
  5a434c:	12840001 	addne	r0, r4, #1	; 0x1
  5a4350:	059d00a8 	ldreq	r0, [sp, #168]
  5a4354:	eb0f9815 	bl	98a3b0 <_ZN7gameswf8Strcpy_sEPcjPKc>
  5a4358:	e59d30ac 	ldr	r3, [sp, #172]
  5a435c:	e59d1000 	ldr	r1, [sp]
  5a4360:	e3e02000 	mvn	r2, #0	; 0x0
  5a4364:	e7d73012 	bfi	r3, r2, #0, #24
  5a4368:	e58d30ac 	str	r3, [sp, #172]
  5a436c:	e3510000 	cmp	r1, #0	; 0x0
  5a4370:	e3a02005 	mov	r2, #5	; 0x5
  5a4374:	e1a03c23 	lsr	r3, r3, #24
  5a4378:	e58d1038 	str	r1, [sp, #56]
  5a437c:	e7c0301f 	bfc	r3, #0, #1
  5a4380:	e5cd2034 	strb	r2, [sp, #52]
  5a4384:	e5cd30af 	strb	r3, [sp, #175]
  5a4388:	e3a03000 	mov	r3, #0	; 0x0
  5a438c:	e5cd3035 	strb	r3, [sp, #53]
  5a4390:	0a000001 	beq	5a439c <_Z21NativeGetCheatMissionRKN7gameswf12FunctionCallE+0x52c>
  5a4394:	e1a00001 	mov	r0, r1
  5a4398:	eb0f963e 	bl	989c98 <_ZNK7gameswf10RefCounted6addRefEv>
  5a439c:	e28d7034 	add	r7, sp, #52	; 0x34
  5a43a0:	e1a01004 	mov	r1, r4
  5a43a4:	e1a02007 	mov	r2, r7
  5a43a8:	e59d0010 	ldr	r0, [sp, #16]
  5a43ac:	e12fff36 	blx	r6
  5a43b0:	e1a00007 	mov	r0, r7
  5a43b4:	eb11d143 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a43b8:	e1dd39dc 	ldrsb	r3, [sp, #156]
  5a43bc:	e3730001 	cmn	r3, #1	; 0x1
  5a43c0:	1afffedd 	bne	5a3f3c <_Z21NativeGetCheatMissionRKN7gameswf12FunctionCallE+0xcc>
  5a43c4:	e59d00a8 	ldr	r0, [sp, #168]
  5a43c8:	e59d10a4 	ldr	r1, [sp, #164]
  5a43cc:	eb0f89fc 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5a43d0:	e5953074 	ldr	r3, [r5, #116]
  5a43d4:	e1580003 	cmp	r8, r3
  5a43d8:	bafffeda 	blt	5a3f48 <_Z21NativeGetCheatMissionRKN7gameswf12FunctionCallE+0xd8>
  5a43dc:	e59d202c 	ldr	r2, [sp, #44]
  5a43e0:	e59dc024 	ldr	ip, [sp, #36]
  5a43e4:	e79c3002 	ldr	r3, [ip, r2]
  5a43e8:	e59d20f4 	ldr	r2, [sp, #244]
  5a43ec:	e5933000 	ldr	r3, [r3]
  5a43f0:	e1520003 	cmp	r2, r3
  5a43f4:	1a000048 	bne	5a451c <_Z21NativeGetCheatMissionRKN7gameswf12FunctionCallE+0x6ac>
  5a43f8:	e28dd0fc 	add	sp, sp, #252	; 0xfc
  5a43fc:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5a4400:	e1a01004 	mov	r1, r4
  5a4404:	e1a00005 	mov	r0, r5
  5a4408:	eb009c1e 	bl	5cb488 <_ZNK7Mission7missionEi>
  5a440c:	e59f112c 	ldr	r1, [pc, #300]	; 5a4540 <_Z21NativeGetCheatMissionRKN7gameswf12FunctionCallE+0x6d0>
  5a4410:	e1a02006 	mov	r2, r6
  5a4414:	e08f1001 	add	r1, pc, r1
  5a4418:	e5903018 	ldr	r3, [r0, #24]
  5a441c:	e1a00009 	mov	r0, r9
  5a4420:	ebf73379 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  5a4424:	e59a301c 	ldr	r3, [sl, #28]
  5a4428:	e3530001 	cmp	r3, #1	; 0x1
  5a442c:	1affff4c 	bne	5a4164 <_Z21NativeGetCheatMissionRKN7gameswf12FunctionCallE+0x2f4>
  5a4430:	e1a01004 	mov	r1, r4
  5a4434:	e1a00005 	mov	r0, r5
  5a4438:	eb009c12 	bl	5cb488 <_ZNK7Mission7missionEi>
  5a443c:	e59dc020 	ldr	ip, [sp, #32]
  5a4440:	e1a02006 	mov	r2, r6
  5a4444:	e08f100c 	add	r1, pc, ip
  5a4448:	e5903018 	ldr	r3, [r0, #24]
  5a444c:	e1a00009 	mov	r0, r9
  5a4450:	ebf7336d 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  5a4454:	e59a301c 	ldr	r3, [sl, #28]
  5a4458:	e3530002 	cmp	r3, #2	; 0x2
  5a445c:	1affff42 	bne	5a416c <_Z21NativeGetCheatMissionRKN7gameswf12FunctionCallE+0x2fc>
  5a4460:	e1a01004 	mov	r1, r4
  5a4464:	e1a00005 	mov	r0, r5
  5a4468:	eb009c06 	bl	5cb488 <_ZNK7Mission7missionEi>
  5a446c:	e59d1028 	ldr	r1, [sp, #40]
  5a4470:	e5902018 	ldr	r2, [r0, #24]
  5a4474:	e1a00009 	mov	r0, r9
  5a4478:	ebf73363 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  5a447c:	e59a301c 	ldr	r3, [sl, #28]
  5a4480:	e3530004 	cmp	r3, #4	; 0x4
  5a4484:	1affff3a 	bne	5a4174 <_Z21NativeGetCheatMissionRKN7gameswf12FunctionCallE+0x304>
  5a4488:	e1a01004 	mov	r1, r4
  5a448c:	e1a00005 	mov	r0, r5
  5a4490:	eb009bfc 	bl	5cb488 <_ZNK7Mission7missionEi>
  5a4494:	e5901020 	ldr	r1, [r0, #32]
  5a4498:	e1a00009 	mov	r0, r9
  5a449c:	ebf731e9 	bl	370c48 <_ZN3glf11GlobalsBaseD1Ev-0x900>
  5a44a0:	eaffff33 	b	5a4174 <_Z21NativeGetCheatMissionRKN7gameswf12FunctionCallE+0x304>
  5a44a4:	e59d00e4 	ldr	r0, [sp, #228]
  5a44a8:	e59d10e0 	ldr	r1, [sp, #224]
  5a44ac:	eb0f89c4 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5a44b0:	e3a03000 	mov	r3, #0	; 0x0
  5a44b4:	e58d30f0 	str	r3, [sp, #240]
  5a44b8:	e58d30ec 	str	r3, [sp, #236]
  5a44bc:	e59a301c 	ldr	r3, [sl, #28]
  5a44c0:	e3530003 	cmp	r3, #3	; 0x3
  5a44c4:	128d90ec 	addne	r9, sp, #236	; 0xec
  5a44c8:	1affff21 	bne	5a4154 <_Z21NativeGetCheatMissionRKN7gameswf12FunctionCallE+0x2e4>
  5a44cc:	e1a01004 	mov	r1, r4
  5a44d0:	e1a00005 	mov	r0, r5
  5a44d4:	eb009beb 	bl	5cb488 <_ZNK7Mission7missionEi>
  5a44d8:	e59f1064 	ldr	r1, [pc, #100]	; 5a4544 <_Z21NativeGetCheatMissionRKN7gameswf12FunctionCallE+0x6d4>
  5a44dc:	e28d90ec 	add	r9, sp, #236	; 0xec
  5a44e0:	e1a02006 	mov	r2, r6
  5a44e4:	e08f1001 	add	r1, pc, r1
  5a44e8:	e5903018 	ldr	r3, [r0, #24]
  5a44ec:	e1a00009 	mov	r0, r9
  5a44f0:	ebf73345 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  5a44f4:	e59a301c 	ldr	r3, [sl, #28]
  5a44f8:	eaffff15 	b	5a4154 <_Z21NativeGetCheatMissionRKN7gameswf12FunctionCallE+0x2e4>
  5a44fc:	e59d00bc 	ldr	r0, [sp, #188]
  5a4500:	e59d10b8 	ldr	r1, [sp, #184]
  5a4504:	eb0f89ae 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5a4508:	eaffff6c 	b	5a42c0 <_Z21NativeGetCheatMissionRKN7gameswf12FunctionCallE+0x450>
  5a450c:	e59d00d0 	ldr	r0, [sp, #208]
  5a4510:	e59d10cc 	ldr	r1, [sp, #204]
  5a4514:	eb0f89aa 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5a4518:	eaffff3d 	b	5a4214 <_Z21NativeGetCheatMissionRKN7gameswf12FunctionCallE+0x3a4>
  5a451c:	ebf73142 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  5a4520:	00004038 	.word	0x00004038
  5a4524:	008e161c 	.word	0x008e161c
  5a4528:	007abf10 	.word	0x007abf10
  5a452c:	007ac30c 	.word	0x007ac30c
  5a4530:	0080dbfc 	.word	0x0080dbfc
  5a4534:	007abf0c 	.word	0x007abf0c
  5a4538:	007abe8c 	.word	0x007abe8c
  5a453c:	007ab9d0 	.word	0x007ab9d0
  5a4540:	007ab9f8 	.word	0x007ab9f8
  5a4544:	007ab920 	.word	0x007ab920
