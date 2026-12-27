/* _ZN16SpawnZoneTweakerC1EP8SpawnMgr
 * SpawnZoneTweaker::SpawnZoneTweaker(SpawnMgr*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22324
 * Address: 0x004c6f34  Size: 0x368
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnZoneTweaker
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22324
 * Status: analysis listing
 */

004c6f34 <_ZN16SpawnZoneTweakerC1EP8SpawnMgr>:
  4c6f34:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4c6f38:	e59f8304 	ldr	r8, [pc, #772]	; 4c7244 <_ZN16SpawnZoneTweakerC1EP8SpawnMgr+0x310>
  4c6f3c:	e59f2304 	ldr	r2, [pc, #772]	; 4c7248 <_ZN16SpawnZoneTweakerC1EP8SpawnMgr+0x314>
  4c6f40:	e24ddf4b 	sub	sp, sp, #300	; 0x12c
  4c6f44:	e08f8008 	add	r8, pc, r8
  4c6f48:	e1a05001 	mov	r5, r1
  4c6f4c:	e28dc024 	add	ip, sp, #36	; 0x24
  4c6f50:	e58dc008 	str	ip, [sp, #8]
  4c6f54:	e58d2010 	str	r2, [sp, #16]
  4c6f58:	e3073abc 	movw	r3, #31420	; 0x7abc
  4c6f5c:	e7981002 	ldr	r1, [r8, r2]
  4c6f60:	e3403001 	movt	r3, #1	; 0x1
  4c6f64:	e59f22e0 	ldr	r2, [pc, #736]	; 4c724c <_ZN16SpawnZoneTweakerC1EP8SpawnMgr+0x318>
  4c6f68:	e1a06000 	mov	r6, r0
  4c6f6c:	e59fc2dc 	ldr	ip, [pc, #732]	; 4c7250 <_ZN16SpawnZoneTweakerC1EP8SpawnMgr+0x31c>
  4c6f70:	e280b05c 	add	fp, r0, #92	; 0x5c
  4c6f74:	e5911000 	ldr	r1, [r1]
  4c6f78:	e7982002 	ldr	r2, [r8, r2]
  4c6f7c:	e58dc00c 	str	ip, [sp, #12]
  4c6f80:	e280c008 	add	ip, r0, #8	; 0x8
  4c6f84:	e58d1124 	str	r1, [sp, #292]
  4c6f88:	e1a0900c 	mov	r9, ip
  4c6f8c:	e5922000 	ldr	r2, [r2]
  4c6f90:	e58dc004 	str	ip, [sp, #4]
  4c6f94:	e7924003 	ldr	r4, [r2, r3]
  4c6f98:	eb111e85 	bl	90e9b4 <_ZN3glf8debugger9TweakableC2Ev>
  4c6f9c:	e59d100c 	ldr	r1, [sp, #12]
  4c6fa0:	e3a0200b 	mov	r2, #11	; 0xb
  4c6fa4:	e59f32a8 	ldr	r3, [pc, #680]	; 4c7254 <_ZN16SpawnZoneTweakerC1EP8SpawnMgr+0x320>
  4c6fa8:	e2860040 	add	r0, r6, #64	; 0x40
  4c6fac:	e5864054 	str	r4, [r6, #84]
  4c6fb0:	e798c001 	ldr	ip, [r8, r1]
  4c6fb4:	e7983003 	ldr	r3, [r8, r3]
  4c6fb8:	e59f1298 	ldr	r1, [pc, #664]	; 4c7258 <_ZN16SpawnZoneTweakerC1EP8SpawnMgr+0x324>
  4c6fbc:	e28cc00c 	add	ip, ip, #12	; 0xc
  4c6fc0:	e2833008 	add	r3, r3, #8	; 0x8
  4c6fc4:	e586c05c 	str	ip, [r6, #92]
  4c6fc8:	e5863000 	str	r3, [r6]
  4c6fcc:	e08f1001 	add	r1, pc, r1
  4c6fd0:	e5865058 	str	r5, [r6, #88]
  4c6fd4:	eb1ea36b 	bl	c6fd88 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37c4c>
  4c6fd8:	e59f127c 	ldr	r1, [pc, #636]	; 4c725c <_ZN16SpawnZoneTweakerC1EP8SpawnMgr+0x328>
  4c6fdc:	e3a02008 	mov	r2, #8	; 0x8
  4c6fe0:	e1a0000b 	mov	r0, fp
  4c6fe4:	e08f1001 	add	r1, pc, r1
  4c6fe8:	eb1ea366 	bl	c6fd88 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37c4c>
  4c6fec:	e1a00006 	mov	r0, r6
  4c6ff0:	eb01579c 	bl	51ce68 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x1fac>
  4c6ff4:	e5962058 	ldr	r2, [r6, #88]
  4c6ff8:	e30e10a4 	movw	r1, #57508	; 0xe0a4
  4c6ffc:	e30e30a0 	movw	r3, #57504	; 0xe0a0
  4c7000:	e59d0008 	ldr	r0, [sp, #8]
  4c7004:	e7923003 	ldr	r3, [r2, r3]
  4c7008:	e7922001 	ldr	r2, [r2, r1]
  4c700c:	e59f124c 	ldr	r1, [pc, #588]	; 4c7260 <_ZN16SpawnZoneTweakerC1EP8SpawnMgr+0x32c>
  4c7010:	e0632002 	rsb	r2, r3, r2
  4c7014:	e08f1001 	add	r1, pc, r1
  4c7018:	e1a02142 	asr	r2, r2, #2
  4c701c:	e2422001 	sub	r2, r2, #1	; 0x1
  4c7020:	ebfaa879 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  4c7024:	e59f1238 	ldr	r1, [pc, #568]	; 4c7264 <_ZN16SpawnZoneTweakerC1EP8SpawnMgr+0x330>
  4c7028:	e28d0018 	add	r0, sp, #24	; 0x18
  4c702c:	e28d2020 	add	r2, sp, #32	; 0x20
  4c7030:	e08f1001 	add	r1, pc, r1
  4c7034:	eb1e9e38 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  4c7038:	e596400c 	ldr	r4, [r6, #12]
  4c703c:	e3540000 	cmp	r4, #0	; 0x0
  4c7040:	0a000072 	beq	4c7210 <_ZN16SpawnZoneTweakerC1EP8SpawnMgr+0x2dc>
  4c7044:	e59da018 	ldr	sl, [sp, #24]
  4c7048:	e24a200c 	sub	r2, sl, #12	; 0xc
  4c704c:	e58d2014 	str	r2, [sp, #20]
  4c7050:	e51a700c 	ldr	r7, [sl, #-12]
  4c7054:	e5943010 	ldr	r3, [r4, #16]
  4c7058:	e1a0100a 	mov	r1, sl
  4c705c:	e1a00003 	mov	r0, r3
  4c7060:	e513500c 	ldr	r5, [r3, #-12]
  4c7064:	e1570005 	cmp	r7, r5
  4c7068:	31a02007 	movcc	r2, r7
  4c706c:	21a02005 	movcs	r2, r5
  4c7070:	ebfaa727 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  4c7074:	e3500000 	cmp	r0, #0	; 0x0
  4c7078:	00670005 	rsbeq	r0, r7, r5
  4c707c:	e3500000 	cmp	r0, #0	; 0x0
  4c7080:	a1a09004 	movge	r9, r4
  4c7084:	b594400c 	ldrlt	r4, [r4, #12]
  4c7088:	a5944008 	ldrge	r4, [r4, #8]
  4c708c:	e3540000 	cmp	r4, #0	; 0x0
  4c7090:	1affffef 	bne	4c7054 <_ZN16SpawnZoneTweakerC1EP8SpawnMgr+0x120>
  4c7094:	e59d4014 	ldr	r4, [sp, #20]
  4c7098:	e59d3004 	ldr	r3, [sp, #4]
  4c709c:	e1530009 	cmp	r3, r9
  4c70a0:	0a000058 	beq	4c7208 <_ZN16SpawnZoneTweakerC1EP8SpawnMgr+0x2d4>
  4c70a4:	e5993010 	ldr	r3, [r9, #16]
  4c70a8:	e1a0000a 	mov	r0, sl
  4c70ac:	e5945000 	ldr	r5, [r4]
  4c70b0:	e1a01003 	mov	r1, r3
  4c70b4:	e513700c 	ldr	r7, [r3, #-12]
  4c70b8:	e1570005 	cmp	r7, r5
  4c70bc:	31a02007 	movcc	r2, r7
  4c70c0:	21a02005 	movcs	r2, r5
  4c70c4:	ebfaa712 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  4c70c8:	e3500000 	cmp	r0, #0	; 0x0
  4c70cc:	00670005 	rsbeq	r0, r7, r5
  4c70d0:	e3500000 	cmp	r0, #0	; 0x0
  4c70d4:	ba00004b 	blt	4c7208 <_ZN16SpawnZoneTweakerC1EP8SpawnMgr+0x2d4>
  4c70d8:	e59dc00c 	ldr	ip, [sp, #12]
  4c70dc:	e798300c 	ldr	r3, [r8, ip]
  4c70e0:	e1540003 	cmp	r4, r3
  4c70e4:	1a00004d 	bne	4c7220 <_ZN16SpawnZoneTweakerC1EP8SpawnMgr+0x2ec>
  4c70e8:	e59d1004 	ldr	r1, [sp, #4]
  4c70ec:	e1510009 	cmp	r1, r9
  4c70f0:	0a00000a 	beq	4c7120 <_ZN16SpawnZoneTweakerC1EP8SpawnMgr+0x1ec>
  4c70f4:	e59d0008 	ldr	r0, [sp, #8]
  4c70f8:	ebfaa519 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  4c70fc:	e59d1008 	ldr	r1, [sp, #8]
  4c7100:	e1a02000 	mov	r2, r0
  4c7104:	e289001c 	add	r0, r9, #28	; 0x1c
  4c7108:	eb1ea31e 	bl	c6fd88 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37c4c>
  4c710c:	e59f1154 	ldr	r1, [pc, #340]	; 4c7268 <_ZN16SpawnZoneTweakerC1EP8SpawnMgr+0x334>
  4c7110:	e2890020 	add	r0, r9, #32	; 0x20
  4c7114:	e3a02000 	mov	r2, #0	; 0x0
  4c7118:	e08f1001 	add	r1, pc, r1
  4c711c:	eb1ea319 	bl	c6fd88 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37c4c>
  4c7120:	e59f1144 	ldr	r1, [pc, #324]	; 4c726c <_ZN16SpawnZoneTweakerC1EP8SpawnMgr+0x338>
  4c7124:	e1a00006 	mov	r0, r6
  4c7128:	e1a0200b 	mov	r2, fp
  4c712c:	e08f1001 	add	r1, pc, r1
  4c7130:	ebfb11e4 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  4c7134:	e59f1134 	ldr	r1, [pc, #308]	; 4c7270 <_ZN16SpawnZoneTweakerC1EP8SpawnMgr+0x33c>
  4c7138:	e1a00006 	mov	r0, r6
  4c713c:	e1a0200b 	mov	r2, fp
  4c7140:	e08f1001 	add	r1, pc, r1
  4c7144:	ebfb11df 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  4c7148:	e59f3124 	ldr	r3, [pc, #292]	; 4c7274 <_ZN16SpawnZoneTweakerC1EP8SpawnMgr+0x340>
  4c714c:	e59f1124 	ldr	r1, [pc, #292]	; 4c7278 <_ZN16SpawnZoneTweakerC1EP8SpawnMgr+0x344>
  4c7150:	e1a00006 	mov	r0, r6
  4c7154:	e7982003 	ldr	r2, [r8, r3]
  4c7158:	e08f1001 	add	r1, pc, r1
  4c715c:	ebfb120c 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  4c7160:	e1a00006 	mov	r0, r6
  4c7164:	eb015792 	bl	51cfb4 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x20f8>
  4c7168:	e59f310c 	ldr	r3, [pc, #268]	; 4c727c <_ZN16SpawnZoneTweakerC1EP8SpawnMgr+0x348>
  4c716c:	e59f110c 	ldr	r1, [pc, #268]	; 4c7280 <_ZN16SpawnZoneTweakerC1EP8SpawnMgr+0x34c>
  4c7170:	e1a00006 	mov	r0, r6
  4c7174:	e7982003 	ldr	r2, [r8, r3]
  4c7178:	e08f1001 	add	r1, pc, r1
  4c717c:	ebfb1204 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  4c7180:	e59f30fc 	ldr	r3, [pc, #252]	; 4c7284 <_ZN16SpawnZoneTweakerC1EP8SpawnMgr+0x350>
  4c7184:	e59f10fc 	ldr	r1, [pc, #252]	; 4c7288 <_ZN16SpawnZoneTweakerC1EP8SpawnMgr+0x354>
  4c7188:	e1a00006 	mov	r0, r6
  4c718c:	e7982003 	ldr	r2, [r8, r3]
  4c7190:	e08f1001 	add	r1, pc, r1
  4c7194:	ebfb11fe 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  4c7198:	e59f30ec 	ldr	r3, [pc, #236]	; 4c728c <_ZN16SpawnZoneTweakerC1EP8SpawnMgr+0x358>
  4c719c:	e59f10ec 	ldr	r1, [pc, #236]	; 4c7290 <_ZN16SpawnZoneTweakerC1EP8SpawnMgr+0x35c>
  4c71a0:	e1a00006 	mov	r0, r6
  4c71a4:	e7982003 	ldr	r2, [r8, r3]
  4c71a8:	e08f1001 	add	r1, pc, r1
  4c71ac:	ebfb11f8 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  4c71b0:	e596303c 	ldr	r3, [r6, #60]
  4c71b4:	e59f10d8 	ldr	r1, [pc, #216]	; 4c7294 <_ZN16SpawnZoneTweakerC1EP8SpawnMgr+0x360>
  4c71b8:	e1a00006 	mov	r0, r6
  4c71bc:	e1a0200b 	mov	r2, fp
  4c71c0:	e593301c 	ldr	r3, [r3, #28]
  4c71c4:	e08f1001 	add	r1, pc, r1
  4c71c8:	e586303c 	str	r3, [r6, #60]
  4c71cc:	ebfb11bd 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  4c71d0:	e59f10c0 	ldr	r1, [pc, #192]	; 4c7298 <_ZN16SpawnZoneTweakerC1EP8SpawnMgr+0x364>
  4c71d4:	e1a0200b 	mov	r2, fp
  4c71d8:	e1a00006 	mov	r0, r6
  4c71dc:	e08f1001 	add	r1, pc, r1
  4c71e0:	ebfb11b8 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  4c71e4:	e59d2010 	ldr	r2, [sp, #16]
  4c71e8:	e1a00006 	mov	r0, r6
  4c71ec:	e7983002 	ldr	r3, [r8, r2]
  4c71f0:	e59d2124 	ldr	r2, [sp, #292]
  4c71f4:	e5933000 	ldr	r3, [r3]
  4c71f8:	e1520003 	cmp	r2, r3
  4c71fc:	1a000006 	bne	4c721c <_ZN16SpawnZoneTweakerC1EP8SpawnMgr+0x2e8>
  4c7200:	e28ddf4b 	add	sp, sp, #300	; 0x12c
  4c7204:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4c7208:	e59d9004 	ldr	r9, [sp, #4]
  4c720c:	eaffffb1 	b	4c70d8 <_ZN16SpawnZoneTweakerC1EP8SpawnMgr+0x1a4>
  4c7210:	e59da018 	ldr	sl, [sp, #24]
  4c7214:	e24a400c 	sub	r4, sl, #12	; 0xc
  4c7218:	eaffff9e 	b	4c7098 <_ZN16SpawnZoneTweakerC1EP8SpawnMgr+0x164>
  4c721c:	ebfaa602 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  4c7220:	e2840008 	add	r0, r4, #8	; 0x8
  4c7224:	e3e01000 	mvn	r1, #0	; 0x0
  4c7228:	eb1ef32c 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4c722c:	e3500000 	cmp	r0, #0	; 0x0
  4c7230:	caffffac 	bgt	4c70e8 <_ZN16SpawnZoneTweakerC1EP8SpawnMgr+0x1b4>
  4c7234:	e1a00004 	mov	r0, r4
  4c7238:	e28d101c 	add	r1, sp, #28	; 0x1c
  4c723c:	eb1e9b4c 	bl	c6df74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e38>
  4c7240:	eaffffa8 	b	4c70e8 <_ZN16SpawnZoneTweakerC1EP8SpawnMgr+0x1b4>
  4c7244:	009be560 	.word	0x009be560
  4c7248:	00004038 	.word	0x00004038
  4c724c:	000047e0 	.word	0x000047e0
  4c7250:	00004b4c 	.word	0x00004b4c
  4c7254:	00002394 	.word	0x00002394
  4c7258:	008741d8 	.word	0x008741d8
  4c725c:	00867854 	.word	0x00867854
  4c7260:	0087419c 	.word	0x0087419c
  4c7264:	00874188 	.word	0x00874188
  4c7268:	008ad3cc 	.word	0x008ad3cc
  4c726c:	00874094 	.word	0x00874094
  4c7270:	00874098 	.word	0x00874098
  4c7274:	00002a90 	.word	0x00002a90
  4c7278:	00874094 	.word	0x00874094
  4c727c:	0000475c 	.word	0x0000475c
  4c7280:	00874084 	.word	0x00874084
  4c7284:	00002758 	.word	0x00002758
  4c7288:	00874080 	.word	0x00874080
  4c728c:	00003038 	.word	0x00003038
  4c7290:	0087407c 	.word	0x0087407c
  4c7294:	00874074 	.word	0x00874074
  4c7298:	00874074 	.word	0x00874074
