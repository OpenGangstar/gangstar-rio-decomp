/* _ZN18AchievementManager4initEv
 * AchievementManager::init()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6627
 * Address: 0x0045df70  Size: 0x2ec
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 6627
 * Status: analysis listing
 */

0045df70 <_ZN18AchievementManager4initEv>:
  45df70:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  45df74:	e59f92c0 	ldr	r9, [pc, #704]	; 45e23c <_ZN18AchievementManager4initEv+0x2cc>
  45df78:	e59f72c0 	ldr	r7, [pc, #704]	; 45e240 <_ZN18AchievementManager4initEv+0x2d0>
  45df7c:	e24dd02c 	sub	sp, sp, #44	; 0x2c
  45df80:	e08f9009 	add	r9, pc, r9
  45df84:	e7993007 	ldr	r3, [r9, r7]
  45df88:	e5932000 	ldr	r2, [r3]
  45df8c:	e3520000 	cmp	r2, #0	; 0x0
  45df90:	da00001f 	ble	45e014 <_ZN18AchievementManager4initEv+0xa4>
  45df94:	e59f32a8 	ldr	r3, [pc, #680]	; 45e244 <_ZN18AchievementManager4initEv+0x2d4>
  45df98:	e3a05000 	mov	r5, #0	; 0x0
  45df9c:	e59f82a4 	ldr	r8, [pc, #676]	; 45e248 <_ZN18AchievementManager4initEv+0x2d8>
  45dfa0:	e1a04005 	mov	r4, r5
  45dfa4:	e59fb2a0 	ldr	fp, [pc, #672]	; 45e24c <_ZN18AchievementManager4initEv+0x2dc>
  45dfa8:	e28da024 	add	sl, sp, #36	; 0x24
  45dfac:	e7996003 	ldr	r6, [r9, r3]
  45dfb0:	ea000005 	b	45dfcc <_ZN18AchievementManager4initEv+0x5c>
  45dfb4:	e7993007 	ldr	r3, [r9, r7]
  45dfb8:	e5932000 	ldr	r2, [r3]
  45dfbc:	e2844001 	add	r4, r4, #1	; 0x1
  45dfc0:	e285501c 	add	r5, r5, #28	; 0x1c
  45dfc4:	e1540002 	cmp	r4, r2
  45dfc8:	aa000011 	bge	45e014 <_ZN18AchievementManager4initEv+0xa4>
  45dfcc:	e5963000 	ldr	r3, [r6]
  45dfd0:	e0833005 	add	r3, r3, r5
  45dfd4:	e5933004 	ldr	r3, [r3, #4]
  45dfd8:	e3530000 	cmp	r3, #0	; 0x0
  45dfdc:	bafffff6 	blt	45dfbc <_ZN18AchievementManager4initEv+0x4c>
  45dfe0:	e7992008 	ldr	r2, [r9, r8]
  45dfe4:	e5922000 	ldr	r2, [r2]
  45dfe8:	e1530002 	cmp	r3, r2
  45dfec:	aafffff0 	bge	45dfb4 <_ZN18AchievementManager4initEv+0x44>
  45dff0:	e799200b 	ldr	r2, [r9, fp]
  45dff4:	e0833183 	add	r3, r3, r3, lsl #3
  45dff8:	e1a0100a 	mov	r1, sl
  45dffc:	e58d4024 	str	r4, [sp, #36]
  45e000:	e5922000 	ldr	r2, [r2]
  45e004:	e0820103 	add	r0, r2, r3, lsl #2
  45e008:	e2800018 	add	r0, r0, #24	; 0x18
  45e00c:	ebfe5efa 	bl	3f5bfc <_ZNSt6vectorIi13GameAllocatorIiEE9push_backERKi>
  45e010:	eaffffe7 	b	45dfb4 <_ZN18AchievementManager4initEv+0x44>
  45e014:	e59f0234 	ldr	r0, [pc, #564]	; 45e250 <_ZN18AchievementManager4initEv+0x2e0>
  45e018:	e7993000 	ldr	r3, [r9, r0]
  45e01c:	e58d0014 	str	r0, [sp, #20]
  45e020:	e5932000 	ldr	r2, [r3]
  45e024:	e3520000 	cmp	r2, #0	; 0x0
  45e028:	da00007a 	ble	45e218 <_ZN18AchievementManager4initEv+0x2a8>
  45e02c:	e59f3220 	ldr	r3, [pc, #544]	; 45e254 <_ZN18AchievementManager4initEv+0x2e4>
  45e030:	e3a0b000 	mov	fp, #0	; 0x0
  45e034:	e59f1208 	ldr	r1, [pc, #520]	; 45e244 <_ZN18AchievementManager4initEv+0x2d4>
  45e038:	e1a0a00b 	mov	sl, fp
  45e03c:	e58d9008 	str	r9, [sp, #8]
  45e040:	e7993003 	ldr	r3, [r9, r3]
  45e044:	e58d1018 	str	r1, [sp, #24]
  45e048:	e58d3010 	str	r3, [sp, #16]
  45e04c:	e59f3204 	ldr	r3, [pc, #516]	; 45e258 <_ZN18AchievementManager4initEv+0x2e8>
  45e050:	e08f3003 	add	r3, pc, r3
  45e054:	e58d300c 	str	r3, [sp, #12]
  45e058:	e59d3010 	ldr	r3, [sp, #16]
  45e05c:	e5937000 	ldr	r7, [r3]
  45e060:	e087700b 	add	r7, r7, fp
  45e064:	e5973008 	ldr	r3, [r7, #8]
  45e068:	e597100c 	ldr	r1, [r7, #12]
  45e06c:	e0631001 	rsb	r1, r3, r1
  45e070:	e1b01121 	lsrs	r1, r1, #2
  45e074:	0a000063 	beq	45e208 <_ZN18AchievementManager4initEv+0x298>
  45e078:	e59d1008 	ldr	r1, [sp, #8]
  45e07c:	e3a02000 	mov	r2, #0	; 0x0
  45e080:	e59d0018 	ldr	r0, [sp, #24]
  45e084:	e1a05002 	mov	r5, r2
  45e088:	e7918000 	ldr	r8, [r1, r0]
  45e08c:	ea00000b 	b	45e0c0 <_ZN18AchievementManager4initEv+0x150>
  45e090:	e3560000 	cmp	r6, #0	; 0x0
  45e094:	1586a000 	strne	sl, [r6]
  45e098:	e2855001 	add	r5, r5, #1	; 0x1
  45e09c:	15946014 	ldrne	r6, [r4, #20]
  45e0a0:	e1a02005 	mov	r2, r5
  45e0a4:	e2866004 	add	r6, r6, #4	; 0x4
  45e0a8:	e5846014 	str	r6, [r4, #20]
  45e0ac:	e5973008 	ldr	r3, [r7, #8]
  45e0b0:	e597100c 	ldr	r1, [r7, #12]
  45e0b4:	e0631001 	rsb	r1, r3, r1
  45e0b8:	e1550141 	cmp	r5, r1, asr #2
  45e0bc:	2a00004d 	bcs	45e1f8 <_ZN18AchievementManager4initEv+0x288>
  45e0c0:	e7933102 	ldr	r3, [r3, r2, lsl #2]
  45e0c4:	e5982000 	ldr	r2, [r8]
  45e0c8:	e1a04283 	lsl	r4, r3, #5
  45e0cc:	e0444103 	sub	r4, r4, r3, lsl #2
  45e0d0:	e0824004 	add	r4, r2, r4
  45e0d4:	e5946014 	ldr	r6, [r4, #20]
  45e0d8:	e5943018 	ldr	r3, [r4, #24]
  45e0dc:	e1560003 	cmp	r6, r3
  45e0e0:	1affffea 	bne	45e090 <_ZN18AchievementManager4initEv+0x120>
  45e0e4:	e2840010 	add	r0, r4, #16	; 0x10
  45e0e8:	e3a01001 	mov	r1, #1	; 0x1
  45e0ec:	e59d200c 	ldr	r2, [sp, #12]
  45e0f0:	ebfeb165 	bl	40a68c <_ZNKSt6vectorIi13GameAllocatorIiEE12_M_check_lenEjPKc>
  45e0f4:	e5943010 	ldr	r3, [r4, #16]
  45e0f8:	e0633006 	rsb	r3, r3, r6
  45e0fc:	e1a03143 	asr	r3, r3, #2
  45e100:	e3500000 	cmp	r0, #0	; 0x0
  45e104:	058d001c 	streq	r0, [sp, #28]
  45e108:	01a09000 	moveq	r9, r0
  45e10c:	1a000043 	bne	45e220 <_ZN18AchievementManager4initEv+0x2b0>
  45e110:	e0892103 	add	r2, r9, r3, lsl #2
  45e114:	e3520000 	cmp	r2, #0	; 0x0
  45e118:	1789a103 	strne	sl, [r9, r3, lsl #2]
  45e11c:	e5941010 	ldr	r1, [r4, #16]
  45e120:	e1560001 	cmp	r6, r1
  45e124:	01a03009 	moveq	r3, r9
  45e128:	0a00000d 	beq	45e164 <_ZN18AchievementManager4initEv+0x1f4>
  45e12c:	e2812004 	add	r2, r1, #4	; 0x4
  45e130:	e3a03000 	mov	r3, #0	; 0x0
  45e134:	e0622006 	rsb	r2, r2, r6
  45e138:	e3c20003 	bic	r0, r2, #3	; 0x3
  45e13c:	e2800004 	add	r0, r0, #4	; 0x4
  45e140:	e0892003 	add	r2, r9, r3
  45e144:	e3520000 	cmp	r2, #0	; 0x0
  45e148:	17912003 	ldrne	r2, [r1, r3]
  45e14c:	17892003 	strne	r2, [r9, r3]
  45e150:	e2833004 	add	r3, r3, #4	; 0x4
  45e154:	e1530000 	cmp	r3, r0
  45e158:	1afffff8 	bne	45e140 <_ZN18AchievementManager4initEv+0x1d0>
  45e15c:	e0816003 	add	r6, r1, r3
  45e160:	e0893003 	add	r3, r9, r3
  45e164:	e5940014 	ldr	r0, [r4, #20]
  45e168:	e283c004 	add	ip, r3, #4	; 0x4
  45e16c:	e1560000 	cmp	r6, r0
  45e170:	0a00000d 	beq	45e1ac <_ZN18AchievementManager4initEv+0x23c>
  45e174:	e1a02006 	mov	r2, r6
  45e178:	e1a0300c 	mov	r3, ip
  45e17c:	e3530000 	cmp	r3, #0	; 0x0
  45e180:	15921000 	ldrne	r1, [r2]
  45e184:	e2822004 	add	r2, r2, #4	; 0x4
  45e188:	15831000 	strne	r1, [r3]
  45e18c:	e1500002 	cmp	r0, r2
  45e190:	e2833004 	add	r3, r3, #4	; 0x4
  45e194:	1afffff8 	bne	45e17c <_ZN18AchievementManager4initEv+0x20c>
  45e198:	e2866004 	add	r6, r6, #4	; 0x4
  45e19c:	e0663000 	rsb	r3, r6, r0
  45e1a0:	e3c33003 	bic	r3, r3, #3	; 0x3
  45e1a4:	e2833004 	add	r3, r3, #4	; 0x4
  45e1a8:	e08cc003 	add	ip, ip, r3
  45e1ac:	e5940010 	ldr	r0, [r4, #16]
  45e1b0:	e3500000 	cmp	r0, #0	; 0x0
  45e1b4:	0a000003 	beq	45e1c8 <_ZN18AchievementManager4initEv+0x258>
  45e1b8:	e3a01000 	mov	r1, #0	; 0x0
  45e1bc:	e58dc004 	str	ip, [sp, #4]
  45e1c0:	ebfcb86e 	bl	38c380 <_Z10CustomFreePvi>
  45e1c4:	e59dc004 	ldr	ip, [sp, #4]
  45e1c8:	e59d201c 	ldr	r2, [sp, #28]
  45e1cc:	e2855001 	add	r5, r5, #1	; 0x1
  45e1d0:	e584c014 	str	ip, [r4, #20]
  45e1d4:	e0893002 	add	r3, r9, r2
  45e1d8:	e5849010 	str	r9, [r4, #16]
  45e1dc:	e5843018 	str	r3, [r4, #24]
  45e1e0:	e1a02005 	mov	r2, r5
  45e1e4:	e5973008 	ldr	r3, [r7, #8]
  45e1e8:	e597100c 	ldr	r1, [r7, #12]
  45e1ec:	e0631001 	rsb	r1, r3, r1
  45e1f0:	e1550141 	cmp	r5, r1, asr #2
  45e1f4:	3affffb1 	bcc	45e0c0 <_ZN18AchievementManager4initEv+0x150>
  45e1f8:	e59d1008 	ldr	r1, [sp, #8]
  45e1fc:	e59d0014 	ldr	r0, [sp, #20]
  45e200:	e7913000 	ldr	r3, [r1, r0]
  45e204:	e5932000 	ldr	r2, [r3]
  45e208:	e28aa001 	add	sl, sl, #1	; 0x1
  45e20c:	e28bb028 	add	fp, fp, #40	; 0x28
  45e210:	e15a0002 	cmp	sl, r2
  45e214:	baffff8f 	blt	45e058 <_ZN18AchievementManager4initEv+0xe8>
  45e218:	e28dd02c 	add	sp, sp, #44	; 0x2c
  45e21c:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  45e220:	e1a00100 	lsl	r0, r0, #2
  45e224:	e58d3004 	str	r3, [sp, #4]
  45e228:	e58d001c 	str	r0, [sp, #28]
  45e22c:	ebfcb84d 	bl	38c368 <_Z11CustomAllocj>
  45e230:	e59d3004 	ldr	r3, [sp, #4]
  45e234:	e1a09000 	mov	r9, r0
  45e238:	eaffffb4 	b	45e110 <_ZN18AchievementManager4initEv+0x1a0>
  45e23c:	00a27524 	.word	0x00a27524
  45e240:	00001a60 	.word	0x00001a60
  45e244:	00002620 	.word	0x00002620
  45e248:	000048f4 	.word	0x000048f4
  45e24c:	00002504 	.word	0x00002504
  45e250:	000024b8 	.word	0x000024b8
  45e254:	00003c14 	.word	0x00003c14
  45e258:	008cbe4c 	.word	0x008cbe4c
