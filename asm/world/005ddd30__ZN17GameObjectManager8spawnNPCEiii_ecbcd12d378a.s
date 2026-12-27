/* _ZN17GameObjectManager8spawnNPCEiii
 * GameObjectManager::spawnNPC(int, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29612
 * Address: 0x005ddd30  Size: 0x51c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager; source candidate from embedded path
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Alias symbol indices: 29612
 * Status: analysis listing
 */

005ddd30 <_ZN17GameObjectManager8spawnNPCEiii>:
  5ddd30:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5ddd34:	e59f84fc 	ldr	r8, [pc, #1276]	; 5de238 <_ZN17GameObjectManager8spawnNPCEiii+0x508>
  5ddd38:	e24dde57 	sub	sp, sp, #1392	; 0x570
  5ddd3c:	e59f94f8 	ldr	r9, [pc, #1272]	; 5de23c <_ZN17GameObjectManager8spawnNPCEiii+0x50c>
  5ddd40:	e24dd004 	sub	sp, sp, #4	; 0x4
  5ddd44:	e08f8008 	add	r8, pc, r8
  5ddd48:	e3710001 	cmn	r1, #1	; 0x1
  5ddd4c:	e1a07000 	mov	r7, r0
  5ddd50:	e58d2014 	str	r2, [sp, #20]
  5ddd54:	e7982009 	ldr	r2, [r8, r9]
  5ddd58:	e5922000 	ldr	r2, [r2]
  5ddd5c:	e58d256c 	str	r2, [sp, #1388]
  5ddd60:	0a000009 	beq	5ddd8c <_ZN17GameObjectManager8spawnNPCEiii+0x5c>
  5ddd64:	e3a04000 	mov	r4, #0	; 0x0
  5ddd68:	e7983009 	ldr	r3, [r8, r9]
  5ddd6c:	e1a00004 	mov	r0, r4
  5ddd70:	e59d256c 	ldr	r2, [sp, #1388]
  5ddd74:	e5933000 	ldr	r3, [r3]
  5ddd78:	e1520003 	cmp	r2, r3
  5ddd7c:	1a0000cd 	bne	5de0b8 <_ZN17GameObjectManager8spawnNPCEiii+0x388>
  5ddd80:	e28ddf5d 	add	sp, sp, #372	; 0x174
  5ddd84:	e28ddb01 	add	sp, sp, #1024	; 0x400
  5ddd88:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5ddd8c:	e59d0014 	ldr	r0, [sp, #20]
  5ddd90:	e3700001 	cmn	r0, #1	; 0x1
  5ddd94:	0a0000bf 	beq	5de098 <_ZN17GameObjectManager8spawnNPCEiii+0x368>
  5ddd98:	e3730001 	cmn	r3, #1	; 0x1
  5ddd9c:	0a0000bb 	beq	5de090 <_ZN17GameObjectManager8spawnNPCEiii+0x360>
  5ddda0:	e5970014 	ldr	r0, [r7, #20]
  5ddda4:	e3066db7 	movw	r6, #28087	; 0x6db7
  5ddda8:	e5973010 	ldr	r3, [r7, #16]
  5dddac:	e34b66db 	movt	r6, #46811	; 0xb6db
  5dddb0:	e3a04000 	mov	r4, #0	; 0x0
  5dddb4:	e58d413c 	str	r4, [sp, #316]
  5dddb8:	e0632000 	rsb	r2, r3, r0
  5dddbc:	e58d4140 	str	r4, [sp, #320]
  5dddc0:	e58d4144 	str	r4, [sp, #324]
  5dddc4:	e1a021c2 	asr	r2, r2, #3
  5dddc8:	e0020296 	mul	r2, r6, r2
  5dddcc:	e1520004 	cmp	r2, r4
  5dddd0:	01a06002 	moveq	r6, r2
  5dddd4:	01a0a006 	moveq	sl, r6
  5dddd8:	01a04006 	moveq	r4, r6
  5ddddc:	0a000067 	beq	5ddf80 <_ZN17GameObjectManager8spawnNPCEiii+0x250>
  5ddde0:	e59f2458 	ldr	r2, [pc, #1112]	; 5de240 <_ZN17GameObjectManager8spawnNPCEiii+0x510>
  5ddde4:	e28d1e15 	add	r1, sp, #336	; 0x150
  5ddde8:	e58d1010 	str	r1, [sp, #16]
  5dddec:	e1a05004 	mov	r5, r4
  5dddf0:	e58d9020 	str	r9, [sp, #32]
  5dddf4:	e58d2018 	str	r2, [sp, #24]
  5dddf8:	e28d2e13 	add	r2, sp, #304	; 0x130
  5dddfc:	e2421004 	sub	r1, r2, #4	; 0x4
  5dde00:	e59f243c 	ldr	r2, [pc, #1084]	; 5de244 <_ZN17GameObjectManager8spawnNPCEiii+0x514>
  5dde04:	e1a09001 	mov	r9, r1
  5dde08:	e58d201c 	str	r2, [sp, #28]
  5dde0c:	e28d2d05 	add	r2, sp, #320	; 0x140
  5dde10:	e2422004 	sub	r2, r2, #4	; 0x4
  5dde14:	e58d2024 	str	r2, [sp, #36]
  5dde18:	e59d2010 	ldr	r2, [sp, #16]
  5dde1c:	e242a004 	sub	sl, r2, #4	; 0x4
  5dde20:	ea000006 	b	5dde40 <_ZN17GameObjectManager8spawnNPCEiii+0x110>
  5dde24:	e0632000 	rsb	r2, r3, r0
  5dde28:	e2855001 	add	r5, r5, #1	; 0x1
  5dde2c:	e2844038 	add	r4, r4, #56	; 0x38
  5dde30:	e1a021c2 	asr	r2, r2, #3
  5dde34:	e0020296 	mul	r2, r6, r2
  5dde38:	e1550002 	cmp	r5, r2
  5dde3c:	2a00004b 	bcs	5ddf70 <_ZN17GameObjectManager8spawnNPCEiii+0x240>
  5dde40:	e0832004 	add	r2, r3, r4
  5dde44:	e5921010 	ldr	r1, [r2, #16]
  5dde48:	e351000a 	cmp	r1, #10	; 0xa
  5dde4c:	1afffff4 	bne	5dde24 <_ZN17GameObjectManager8spawnNPCEiii+0xf4>
  5dde50:	e5923008 	ldr	r3, [r2, #8]
  5dde54:	e3a01001 	mov	r1, #1	; 0x1
  5dde58:	e592200c 	ldr	r2, [r2, #12]
  5dde5c:	e1a0000a 	mov	r0, sl
  5dde60:	ebfd51d3 	bl	5325b4 <_ZN12BufferStreamC1EiiPv>
  5dde64:	e1a0100a 	mov	r1, sl
  5dde68:	e3a02000 	mov	r2, #0	; 0x0
  5dde6c:	e1a00009 	mov	r0, r9
  5dde70:	ebfd5cfd 	bl	53526c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  5dde74:	e59d3018 	ldr	r3, [sp, #24]
  5dde78:	e28db030 	add	fp, sp, #48	; 0x30
  5dde7c:	e1a01009 	mov	r1, r9
  5dde80:	e1a0000b 	mov	r0, fp
  5dde84:	e7982003 	ldr	r2, [r8, r3]
  5dde88:	e3a03000 	mov	r3, #0	; 0x0
  5dde8c:	e58d30b8 	str	r3, [sp, #184]
  5dde90:	e282200c 	add	r2, r2, #12	; 0xc
  5dde94:	e58d303c 	str	r3, [sp, #60]
  5dde98:	e58d3040 	str	r3, [sp, #64]
  5dde9c:	e58d3044 	str	r3, [sp, #68]
  5ddea0:	e58d30a4 	str	r3, [sp, #164]
  5ddea4:	e58d30a8 	str	r3, [sp, #168]
  5ddea8:	e58d30ac 	str	r3, [sp, #172]
  5ddeac:	e58d30b0 	str	r3, [sp, #176]
  5ddeb0:	e58d30b4 	str	r3, [sp, #180]
  5ddeb4:	e58d20c4 	str	r2, [sp, #196]
  5ddeb8:	e58d2034 	str	r2, [sp, #52]
  5ddebc:	e58d2058 	str	r2, [sp, #88]
  5ddec0:	e58d2060 	str	r2, [sp, #96]
  5ddec4:	e58d2064 	str	r2, [sp, #100]
  5ddec8:	ebfb23a6 	bl	4a6d68 <_ZN7Structs3NPC4ReadER10DataStream>
  5ddecc:	e59d3030 	ldr	r3, [sp, #48]
  5dded0:	e353000a 	cmp	r3, #10	; 0xa
  5dded4:	1a000005 	bne	5ddef0 <_ZN17GameObjectManager8spawnNPCEiii+0x1c0>
  5dded8:	e5dd3094 	ldrb	r3, [sp, #148]
  5ddedc:	e3530000 	cmp	r3, #0	; 0x0
  5ddee0:	1a000002 	bne	5ddef0 <_ZN17GameObjectManager8spawnNPCEiii+0x1c0>
  5ddee4:	e59d30d4 	ldr	r3, [sp, #212]
  5ddee8:	e3530001 	cmp	r3, #1	; 0x1
  5ddeec:	0a00004f 	beq	5de030 <_ZN17GameObjectManager8spawnNPCEiii+0x300>
  5ddef0:	e59d2010 	ldr	r2, [sp, #16]
  5ddef4:	e59d00c4 	ldr	r0, [sp, #196]
  5ddef8:	e2421008 	sub	r1, r2, #8	; 0x8
  5ddefc:	e240000c 	sub	r0, r0, #12	; 0xc
  5ddf00:	ebf89c56 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  5ddf04:	e59d00b0 	ldr	r0, [sp, #176]
  5ddf08:	e3500000 	cmp	r0, #0	; 0x0
  5ddf0c:	0a000001 	beq	5ddf18 <_ZN17GameObjectManager8spawnNPCEiii+0x1e8>
  5ddf10:	e3a01000 	mov	r1, #0	; 0x0
  5ddf14:	ebf6b919 	bl	38c380 <_Z10CustomFreePvi>
  5ddf18:	e59d00a4 	ldr	r0, [sp, #164]
  5ddf1c:	e3500000 	cmp	r0, #0	; 0x0
  5ddf20:	0a000001 	beq	5ddf2c <_ZN17GameObjectManager8spawnNPCEiii+0x1fc>
  5ddf24:	e3a01000 	mov	r1, #0	; 0x0
  5ddf28:	ebf6b914 	bl	38c380 <_Z10CustomFreePvi>
  5ddf2c:	e1a0000b 	mov	r0, fp
  5ddf30:	e2855001 	add	r5, r5, #1	; 0x1
  5ddf34:	ebfacc4a 	bl	491064 <_ZN7Structs15GameObjectBasicD2Ev>
  5ddf38:	e59d001c 	ldr	r0, [sp, #28]
  5ddf3c:	e2844038 	add	r4, r4, #56	; 0x38
  5ddf40:	e7983000 	ldr	r3, [r8, r0]
  5ddf44:	e1a0000a 	mov	r0, sl
  5ddf48:	e2833008 	add	r3, r3, #8	; 0x8
  5ddf4c:	e58d312c 	str	r3, [sp, #300]
  5ddf50:	ebfd51bf 	bl	532654 <_ZN12BufferStreamD1Ev>
  5ddf54:	e5970014 	ldr	r0, [r7, #20]
  5ddf58:	e5973010 	ldr	r3, [r7, #16]
  5ddf5c:	e0632000 	rsb	r2, r3, r0
  5ddf60:	e1a021c2 	asr	r2, r2, #3
  5ddf64:	e0020296 	mul	r2, r6, r2
  5ddf68:	e1550002 	cmp	r5, r2
  5ddf6c:	3affffb3 	bcc	5dde40 <_ZN17GameObjectManager8spawnNPCEiii+0x110>
  5ddf70:	e59d413c 	ldr	r4, [sp, #316]
  5ddf74:	e59d9020 	ldr	r9, [sp, #32]
  5ddf78:	e59da140 	ldr	sl, [sp, #320]
  5ddf7c:	e1a06004 	mov	r6, r4
  5ddf80:	e154000a 	cmp	r4, sl
  5ddf84:	0a00003f 	beq	5de088 <_ZN17GameObjectManager8spawnNPCEiii+0x358>
  5ddf88:	e2845004 	add	r5, r4, #4	; 0x4
  5ddf8c:	e155000a 	cmp	r5, sl
  5ddf90:	0a00000e 	beq	5ddfd0 <_ZN17GameObjectManager8spawnNPCEiii+0x2a0>
  5ddf94:	e0666005 	rsb	r6, r6, r5
  5ddf98:	ebf64d52 	bl	3714e8 <_ZN3glf11GlobalsBaseD1Ev-0x60>
  5ddf9c:	e1a01146 	asr	r1, r6, #2
  5ddfa0:	e2811001 	add	r1, r1, #1	; 0x1
  5ddfa4:	e2866004 	add	r6, r6, #4	; 0x4
  5ddfa8:	ebf68d97 	bl	38160c <__aeabi_idivmod>
  5ddfac:	e5953000 	ldr	r3, [r5]
  5ddfb0:	e7942101 	ldr	r2, [r4, r1, lsl #2]
  5ddfb4:	e4852004 	str	r2, [r5], #4
  5ddfb8:	e15a0005 	cmp	sl, r5
  5ddfbc:	e7843101 	str	r3, [r4, r1, lsl #2]
  5ddfc0:	1afffff4 	bne	5ddf98 <_ZN17GameObjectManager8spawnNPCEiii+0x268>
  5ddfc4:	e59d413c 	ldr	r4, [sp, #316]
  5ddfc8:	e59d5140 	ldr	r5, [sp, #320]
  5ddfcc:	e1a06004 	mov	r6, r4
  5ddfd0:	e0665005 	rsb	r5, r6, r5
  5ddfd4:	e1b05125 	lsrs	r5, r5, #2
  5ddfd8:	13a05000 	movne	r5, #0	; 0x0
  5ddfdc:	1a000006 	bne	5ddffc <_ZN17GameObjectManager8spawnNPCEiii+0x2cc>
  5ddfe0:	ea000021 	b	5de06c <_ZN17GameObjectManager8spawnNPCEiii+0x33c>
  5ddfe4:	e59d413c 	ldr	r4, [sp, #316]
  5ddfe8:	e2855001 	add	r5, r5, #1	; 0x1
  5ddfec:	e59d3140 	ldr	r3, [sp, #320]
  5ddff0:	e0643003 	rsb	r3, r4, r3
  5ddff4:	e1550143 	cmp	r5, r3, asr #2
  5ddff8:	2a00001b 	bcs	5de06c <_ZN17GameObjectManager8spawnNPCEiii+0x33c>
  5ddffc:	e7941105 	ldr	r1, [r4, r5, lsl #2]
  5de000:	e1a00007 	mov	r0, r7
  5de004:	ebfffd5d 	bl	5dd580 <_ZN17GameObjectManager15SpawnGameObjectEi>
  5de008:	e3500000 	cmp	r0, #0	; 0x0
  5de00c:	0afffff4 	beq	5ddfe4 <_ZN17GameObjectManager8spawnNPCEiii+0x2b4>
  5de010:	e59d313c 	ldr	r3, [sp, #316]
  5de014:	e1a04000 	mov	r4, r0
  5de018:	e3530000 	cmp	r3, #0	; 0x0
  5de01c:	0affff51 	beq	5ddd68 <_ZN17GameObjectManager8spawnNPCEiii+0x38>
  5de020:	e1a00003 	mov	r0, r3
  5de024:	e3a01000 	mov	r1, #0	; 0x0
  5de028:	ebf6b8d4 	bl	38c380 <_Z10CustomFreePvi>
  5de02c:	eaffff4d 	b	5ddd68 <_ZN17GameObjectManager8spawnNPCEiii+0x38>
  5de030:	e59d30dc 	ldr	r3, [sp, #220]
  5de034:	e59d0014 	ldr	r0, [sp, #20]
  5de038:	e1530000 	cmp	r3, r0
  5de03c:	1affffab 	bne	5ddef0 <_ZN17GameObjectManager8spawnNPCEiii+0x1c0>
  5de040:	e59d2140 	ldr	r2, [sp, #320]
  5de044:	e59d3144 	ldr	r3, [sp, #324]
  5de048:	e1520003 	cmp	r2, r3
  5de04c:	e58d2028 	str	r2, [sp, #40]
  5de050:	0a000019 	beq	5de0bc <_ZN17GameObjectManager8spawnNPCEiii+0x38c>
  5de054:	e3520000 	cmp	r2, #0	; 0x0
  5de058:	15825000 	strne	r5, [r2]
  5de05c:	159d2140 	ldrne	r2, [sp, #320]
  5de060:	e2822004 	add	r2, r2, #4	; 0x4
  5de064:	e58d2140 	str	r2, [sp, #320]
  5de068:	eaffffa0 	b	5ddef0 <_ZN17GameObjectManager8spawnNPCEiii+0x1c0>
  5de06c:	e3540000 	cmp	r4, #0	; 0x0
  5de070:	0affff3b 	beq	5ddd64 <_ZN17GameObjectManager8spawnNPCEiii+0x34>
  5de074:	e1a00004 	mov	r0, r4
  5de078:	e3a01000 	mov	r1, #0	; 0x0
  5de07c:	ebf6b8bf 	bl	38c380 <_Z10CustomFreePvi>
  5de080:	e3a04000 	mov	r4, #0	; 0x0
  5de084:	eaffff37 	b	5ddd68 <_ZN17GameObjectManager8spawnNPCEiii+0x38>
  5de088:	e1a05004 	mov	r5, r4
  5de08c:	eaffffcf 	b	5ddfd0 <_ZN17GameObjectManager8spawnNPCEiii+0x2a0>
  5de090:	ebf64d14 	bl	3714e8 <_ZN3glf11GlobalsBaseD1Ev-0x60>
  5de094:	eaffff41 	b	5ddda0 <_ZN17GameObjectManager8spawnNPCEiii+0x70>
  5de098:	e58d300c 	str	r3, [sp, #12]
  5de09c:	ebf64d11 	bl	3714e8 <_ZN3glf11GlobalsBaseD1Ev-0x60>
  5de0a0:	e59d300c 	ldr	r3, [sp, #12]
  5de0a4:	e0802fa0 	add	r2, r0, r0, lsr #31
  5de0a8:	e2022001 	and	r2, r2, #1	; 0x1
  5de0ac:	e0422fa0 	sub	r2, r2, r0, lsr #31
  5de0b0:	e58d2014 	str	r2, [sp, #20]
  5de0b4:	eaffff37 	b	5ddd98 <_ZN17GameObjectManager8spawnNPCEiii+0x68>
  5de0b8:	ebf64a5b 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  5de0bc:	e59d0024 	ldr	r0, [sp, #36]
  5de0c0:	e58d2008 	str	r2, [sp, #8]
  5de0c4:	eb0008bb 	bl	5e03b8 <_ZNKSt6vectorIN8Metatype4EnumE13GameAllocatorIS1_EE4sizeEv>
  5de0c8:	e59d2008 	ldr	r2, [sp, #8]
  5de0cc:	e3700107 	cmn	r0, #-1073741823	; 0xc0000001
  5de0d0:	0a000055 	beq	5de22c <_ZN17GameObjectManager8spawnNPCEiii+0x4fc>
  5de0d4:	e59d0024 	ldr	r0, [sp, #36]
  5de0d8:	e58d2008 	str	r2, [sp, #8]
  5de0dc:	eb0008b5 	bl	5e03b8 <_ZNKSt6vectorIN8Metatype4EnumE13GameAllocatorIS1_EE4sizeEv>
  5de0e0:	e1a03000 	mov	r3, r0
  5de0e4:	e59d0024 	ldr	r0, [sp, #36]
  5de0e8:	e58d300c 	str	r3, [sp, #12]
  5de0ec:	eb0008b1 	bl	5e03b8 <_ZNKSt6vectorIN8Metatype4EnumE13GameAllocatorIS1_EE4sizeEv>
  5de0f0:	e59d300c 	ldr	r3, [sp, #12]
  5de0f4:	e3500001 	cmp	r0, #1	; 0x1
  5de0f8:	2083c000 	addcs	ip, r3, r0
  5de0fc:	3283c001 	addcc	ip, r3, #1	; 0x1
  5de100:	e59d0024 	ldr	r0, [sp, #36]
  5de104:	e58dc00c 	str	ip, [sp, #12]
  5de108:	eb0008aa 	bl	5e03b8 <_ZNKSt6vectorIN8Metatype4EnumE13GameAllocatorIS1_EE4sizeEv>
  5de10c:	e59dc00c 	ldr	ip, [sp, #12]
  5de110:	e59d2008 	ldr	r2, [sp, #8]
  5de114:	e15c0000 	cmp	ip, r0
  5de118:	33e0c103 	mvncc	ip, #-1073741824	; 0xc0000000
  5de11c:	3a000002 	bcc	5de12c <_ZN17GameObjectManager8spawnNPCEiii+0x3fc>
  5de120:	e3e03103 	mvn	r3, #-1073741824	; 0xc0000000
  5de124:	e15c0003 	cmp	ip, r3
  5de128:	21a0c003 	movcs	ip, r3
  5de12c:	e59d313c 	ldr	r3, [sp, #316]
  5de130:	e35c0000 	cmp	ip, #0	; 0x0
  5de134:	058dc02c 	streq	ip, [sp, #44]
  5de138:	e0633002 	rsb	r3, r3, r2
  5de13c:	e1a01143 	asr	r1, r3, #2
  5de140:	0a000008 	beq	5de168 <_ZN17GameObjectManager8spawnNPCEiii+0x438>
  5de144:	e1a0c10c 	lsl	ip, ip, #2
  5de148:	e58d100c 	str	r1, [sp, #12]
  5de14c:	e1a0000c 	mov	r0, ip
  5de150:	e58dc02c 	str	ip, [sp, #44]
  5de154:	e58d2008 	str	r2, [sp, #8]
  5de158:	ebf6b882 	bl	38c368 <_Z11CustomAllocj>
  5de15c:	e59d2008 	ldr	r2, [sp, #8]
  5de160:	e59d100c 	ldr	r1, [sp, #12]
  5de164:	e1a0c000 	mov	ip, r0
  5de168:	e08c3101 	add	r3, ip, r1, lsl #2
  5de16c:	e3530000 	cmp	r3, #0	; 0x0
  5de170:	178c5101 	strne	r5, [ip, r1, lsl #2]
  5de174:	e59d013c 	ldr	r0, [sp, #316]
  5de178:	e3a01000 	mov	r1, #0	; 0x0
  5de17c:	e0603002 	rsb	r3, r0, r2
  5de180:	e3c3e003 	bic	lr, r3, #3	; 0x3
  5de184:	ea000004 	b	5de19c <_ZN17GameObjectManager8spawnNPCEiii+0x46c>
  5de188:	e08c3001 	add	r3, ip, r1
  5de18c:	e3530000 	cmp	r3, #0	; 0x0
  5de190:	17903001 	ldrne	r3, [r0, r1]
  5de194:	178c3001 	strne	r3, [ip, r1]
  5de198:	e2811004 	add	r1, r1, #4	; 0x4
  5de19c:	e151000e 	cmp	r1, lr
  5de1a0:	1afffff8 	bne	5de188 <_ZN17GameObjectManager8spawnNPCEiii+0x458>
  5de1a4:	e08ce001 	add	lr, ip, r1
  5de1a8:	e59d1140 	ldr	r1, [sp, #320]
  5de1ac:	e28ee004 	add	lr, lr, #4	; 0x4
  5de1b0:	e1a0300e 	mov	r3, lr
  5de1b4:	ea000007 	b	5de1d8 <_ZN17GameObjectManager8spawnNPCEiii+0x4a8>
  5de1b8:	e3530000 	cmp	r3, #0	; 0x0
  5de1bc:	159d0028 	ldrne	r0, [sp, #40]
  5de1c0:	15900000 	ldrne	r0, [r0]
  5de1c4:	15830000 	strne	r0, [r3]
  5de1c8:	e2833004 	add	r3, r3, #4	; 0x4
  5de1cc:	e59d0028 	ldr	r0, [sp, #40]
  5de1d0:	e2800004 	add	r0, r0, #4	; 0x4
  5de1d4:	e58d0028 	str	r0, [sp, #40]
  5de1d8:	e59d0028 	ldr	r0, [sp, #40]
  5de1dc:	e1510000 	cmp	r1, r0
  5de1e0:	1afffff4 	bne	5de1b8 <_ZN17GameObjectManager8spawnNPCEiii+0x488>
  5de1e4:	e59d013c 	ldr	r0, [sp, #316]
  5de1e8:	e0623001 	rsb	r3, r2, r1
  5de1ec:	e3c33003 	bic	r3, r3, #3	; 0x3
  5de1f0:	e3500000 	cmp	r0, #0	; 0x0
  5de1f4:	e08e2003 	add	r2, lr, r3
  5de1f8:	0a000005 	beq	5de214 <_ZN17GameObjectManager8spawnNPCEiii+0x4e4>
  5de1fc:	e3a01000 	mov	r1, #0	; 0x0
  5de200:	e58d2008 	str	r2, [sp, #8]
  5de204:	e58dc00c 	str	ip, [sp, #12]
  5de208:	ebf6b85c 	bl	38c380 <_Z10CustomFreePvi>
  5de20c:	e59dc00c 	ldr	ip, [sp, #12]
  5de210:	e59d2008 	ldr	r2, [sp, #8]
  5de214:	e59d102c 	ldr	r1, [sp, #44]
  5de218:	e58d2140 	str	r2, [sp, #320]
  5de21c:	e08c3001 	add	r3, ip, r1
  5de220:	e58dc13c 	str	ip, [sp, #316]
  5de224:	e58d3144 	str	r3, [sp, #324]
  5de228:	eaffff30 	b	5ddef0 <_ZN17GameObjectManager8spawnNPCEiii+0x1c0>
  5de22c:	e59f0014 	ldr	r0, [pc, #20]	; 5de248 <_ZN17GameObjectManager8spawnNPCEiii+0x518>
  5de230:	e08f0000 	add	r0, pc, r0
  5de234:	eb196cbd 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  5de238:	008a7760 	.word	0x008a7760
  5de23c:	00004038 	.word	0x00004038
  5de240:	000041b8 	.word	0x000041b8
  5de244:	00003058 	.word	0x00003058
  5de248:	0074bc6c 	.word	0x0074bc6c
