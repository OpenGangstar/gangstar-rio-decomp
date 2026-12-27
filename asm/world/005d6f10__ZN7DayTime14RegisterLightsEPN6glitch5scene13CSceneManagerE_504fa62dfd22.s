/* _ZN7DayTime14RegisterLightsEPN6glitch5scene13CSceneManagerE
 * DayTime::RegisterLights(glitch::scene::CSceneManager*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3146
 * Address: 0x005d6f10  Size: 0x700
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:DayTime; source candidate from embedded path
 * Source file candidate: DayTime.cpp
 * Section: .text
 * Alias symbol indices: 3146
 * Status: analysis listing
 */

005d6f10 <_ZN7DayTime14RegisterLightsEPN6glitch5scene13CSceneManagerE>:
  5d6f10:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5d6f14:	e24dd02c 	sub	sp, sp, #44	; 0x2c
  5d6f18:	e3a03000 	mov	r3, #0	; 0x0
  5d6f1c:	e1a07000 	mov	r7, r0
  5d6f20:	e58d3020 	str	r3, [sp, #32]
  5d6f24:	e1a06001 	mov	r6, r1
  5d6f28:	e590a16c 	ldr	sl, [r0, #364]
  5d6f2c:	e58d3018 	str	r3, [sp, #24]
  5d6f30:	e15a0003 	cmp	sl, r3
  5d6f34:	e58d301c 	str	r3, [sp, #28]
  5d6f38:	01a0400a 	moveq	r4, sl
  5d6f3c:	0a00004c 	beq	5d7074 <_ZN7DayTime14RegisterLightsEPN6glitch5scene13CSceneManagerE+0x164>
  5d6f40:	e28d4018 	add	r4, sp, #24	; 0x18
  5d6f44:	e590a100 	ldr	sl, [r0, #256]
  5d6f48:	e1a00004 	mov	r0, r4
  5d6f4c:	eb0005c7 	bl	5d8670 <_ZNKSt6vectorIPN6glitch5scene15CLightSceneNodeE13GameAllocatorIS3_EE4sizeEv>
  5d6f50:	e3700107 	cmn	r0, #-1073741823	; 0xc0000001
  5d6f54:	0a0001a8 	beq	5d75fc <_ZN7DayTime14RegisterLightsEPN6glitch5scene13CSceneManagerE+0x6ec>
  5d6f58:	e1a00004 	mov	r0, r4
  5d6f5c:	eb0005c3 	bl	5d8670 <_ZNKSt6vectorIPN6glitch5scene15CLightSceneNodeE13GameAllocatorIS3_EE4sizeEv>
  5d6f60:	e1a05000 	mov	r5, r0
  5d6f64:	e1a00004 	mov	r0, r4
  5d6f68:	eb0005c0 	bl	5d8670 <_ZNKSt6vectorIPN6glitch5scene15CLightSceneNodeE13GameAllocatorIS3_EE4sizeEv>
  5d6f6c:	e3500001 	cmp	r0, #1	; 0x1
  5d6f70:	20855000 	addcs	r5, r5, r0
  5d6f74:	32855001 	addcc	r5, r5, #1	; 0x1
  5d6f78:	e1a00004 	mov	r0, r4
  5d6f7c:	eb0005bb 	bl	5d8670 <_ZNKSt6vectorIPN6glitch5scene15CLightSceneNodeE13GameAllocatorIS3_EE4sizeEv>
  5d6f80:	e1550000 	cmp	r5, r0
  5d6f84:	33e05103 	mvncc	r5, #-1073741824	; 0xc0000000
  5d6f88:	2a000143 	bcs	5d749c <_ZN7DayTime14RegisterLightsEPN6glitch5scene13CSceneManagerE+0x58c>
  5d6f8c:	e59d4018 	ldr	r4, [sp, #24]
  5d6f90:	e3550000 	cmp	r5, #0	; 0x0
  5d6f94:	01a08005 	moveq	r8, r5
  5d6f98:	e2644000 	rsb	r4, r4, #0	; 0x0
  5d6f9c:	e1a04144 	asr	r4, r4, #2
  5d6fa0:	0a000003 	beq	5d6fb4 <_ZN7DayTime14RegisterLightsEPN6glitch5scene13CSceneManagerE+0xa4>
  5d6fa4:	e1a08105 	lsl	r8, r5, #2
  5d6fa8:	e1a00008 	mov	r0, r8
  5d6fac:	ebf6d4ed 	bl	38c368 <_Z11CustomAllocj>
  5d6fb0:	e1a05000 	mov	r5, r0
  5d6fb4:	e0853104 	add	r3, r5, r4, lsl #2
  5d6fb8:	e3530000 	cmp	r3, #0	; 0x0
  5d6fbc:	1785a104 	strne	sl, [r5, r4, lsl #2]
  5d6fc0:	e59d1018 	ldr	r1, [sp, #24]
  5d6fc4:	e3510000 	cmp	r1, #0	; 0x0
  5d6fc8:	01a03005 	moveq	r3, r5
  5d6fcc:	0a00000d 	beq	5d7008 <_ZN7DayTime14RegisterLightsEPN6glitch5scene13CSceneManagerE+0xf8>
  5d6fd0:	e30f2ffc 	movw	r2, #65532	; 0xfffc
  5d6fd4:	e3a03000 	mov	r3, #0	; 0x0
  5d6fd8:	e34f2fff 	movt	r2, #65535	; 0xffff
  5d6fdc:	e0612002 	rsb	r2, r1, r2
  5d6fe0:	e3c22003 	bic	r2, r2, #3	; 0x3
  5d6fe4:	e2820004 	add	r0, r2, #4	; 0x4
  5d6fe8:	e0852003 	add	r2, r5, r3
  5d6fec:	e3520000 	cmp	r2, #0	; 0x0
  5d6ff0:	17912003 	ldrne	r2, [r1, r3]
  5d6ff4:	17852003 	strne	r2, [r5, r3]
  5d6ff8:	e2833004 	add	r3, r3, #4	; 0x4
  5d6ffc:	e1530000 	cmp	r3, r0
  5d7000:	1afffff8 	bne	5d6fe8 <_ZN7DayTime14RegisterLightsEPN6glitch5scene13CSceneManagerE+0xd8>
  5d7004:	e0853003 	add	r3, r5, r3
  5d7008:	e59d201c 	ldr	r2, [sp, #28]
  5d700c:	e2834004 	add	r4, r3, #4	; 0x4
  5d7010:	e3520000 	cmp	r2, #0	; 0x0
  5d7014:	0a00000d 	beq	5d7050 <_ZN7DayTime14RegisterLightsEPN6glitch5scene13CSceneManagerE+0x140>
  5d7018:	e242c004 	sub	ip, r2, #4	; 0x4
  5d701c:	e3a02004 	mov	r2, #4	; 0x4
  5d7020:	e1a0c12c 	lsr	ip, ip, #2
  5d7024:	e28c0002 	add	r0, ip, #2	; 0x2
  5d7028:	e1a00100 	lsl	r0, r0, #2
  5d702c:	e0831002 	add	r1, r3, r2
  5d7030:	e3510000 	cmp	r1, #0	; 0x0
  5d7034:	15121004 	ldrne	r1, [r2, #-4]
  5d7038:	17831002 	strne	r1, [r3, r2]
  5d703c:	e2822004 	add	r2, r2, #4	; 0x4
  5d7040:	e1520000 	cmp	r2, r0
  5d7044:	1afffff8 	bne	5d702c <_ZN7DayTime14RegisterLightsEPN6glitch5scene13CSceneManagerE+0x11c>
  5d7048:	e28cc001 	add	ip, ip, #1	; 0x1
  5d704c:	e084410c 	add	r4, r4, ip, lsl #2
  5d7050:	e59d0018 	ldr	r0, [sp, #24]
  5d7054:	e3500000 	cmp	r0, #0	; 0x0
  5d7058:	0a000001 	beq	5d7064 <_ZN7DayTime14RegisterLightsEPN6glitch5scene13CSceneManagerE+0x154>
  5d705c:	e3a01000 	mov	r1, #0	; 0x0
  5d7060:	ebf6d4c6 	bl	38c380 <_Z10CustomFreePvi>
  5d7064:	e085a008 	add	sl, r5, r8
  5d7068:	e58d5018 	str	r5, [sp, #24]
  5d706c:	e58d401c 	str	r4, [sp, #28]
  5d7070:	e58da020 	str	sl, [sp, #32]
  5d7074:	e5973170 	ldr	r3, [r7, #368]
  5d7078:	e3530000 	cmp	r3, #0	; 0x0
  5d707c:	0a000007 	beq	5d70a0 <_ZN7DayTime14RegisterLightsEPN6glitch5scene13CSceneManagerE+0x190>
  5d7080:	e15a0004 	cmp	sl, r4
  5d7084:	e5979104 	ldr	r9, [r7, #260]
  5d7088:	0a000107 	beq	5d74ac <_ZN7DayTime14RegisterLightsEPN6glitch5scene13CSceneManagerE+0x59c>
  5d708c:	e3540000 	cmp	r4, #0	; 0x0
  5d7090:	15849000 	strne	r9, [r4]
  5d7094:	159d401c 	ldrne	r4, [sp, #28]
  5d7098:	e2844004 	add	r4, r4, #4	; 0x4
  5d709c:	e58d401c 	str	r4, [sp, #28]
  5d70a0:	e5972188 	ldr	r2, [r7, #392]
  5d70a4:	e597118c 	ldr	r1, [r7, #396]
  5d70a8:	e0623001 	rsb	r3, r2, r1
  5d70ac:	e1b03123 	lsrs	r3, r3, #2
  5d70b0:	13a05000 	movne	r5, #0	; 0x0
  5d70b4:	13e0a103 	mvnne	sl, #-1073741824	; 0xc0000000
  5d70b8:	1a00000d 	bne	5d70f4 <_ZN7DayTime14RegisterLightsEPN6glitch5scene13CSceneManagerE+0x1e4>
  5d70bc:	ea000057 	b	5d7220 <_ZN7DayTime14RegisterLightsEPN6glitch5scene13CSceneManagerE+0x310>
  5d70c0:	e3540000 	cmp	r4, #0	; 0x0
  5d70c4:	e2855001 	add	r5, r5, #1	; 0x1
  5d70c8:	15933000 	ldrne	r3, [r3]
  5d70cc:	15843000 	strne	r3, [r4]
  5d70d0:	15972188 	ldrne	r2, [r7, #392]
  5d70d4:	1597118c 	ldrne	r1, [r7, #396]
  5d70d8:	159d401c 	ldrne	r4, [sp, #28]
  5d70dc:	e0623001 	rsb	r3, r2, r1
  5d70e0:	e2844004 	add	r4, r4, #4	; 0x4
  5d70e4:	e58d401c 	str	r4, [sp, #28]
  5d70e8:	e1550143 	cmp	r5, r3, asr #2
  5d70ec:	2a00004b 	bcs	5d7220 <_ZN7DayTime14RegisterLightsEPN6glitch5scene13CSceneManagerE+0x310>
  5d70f0:	e59d401c 	ldr	r4, [sp, #28]
  5d70f4:	e59db020 	ldr	fp, [sp, #32]
  5d70f8:	e0823105 	add	r3, r2, r5, lsl #2
  5d70fc:	e15b0004 	cmp	fp, r4
  5d7100:	1affffee 	bne	5d70c0 <_ZN7DayTime14RegisterLightsEPN6glitch5scene13CSceneManagerE+0x1b0>
  5d7104:	e59d2018 	ldr	r2, [sp, #24]
  5d7108:	e0622004 	rsb	r2, r2, r4
  5d710c:	e1b02142 	asrs	r2, r2, #2
  5d7110:	03a08001 	moveq	r8, #1	; 0x1
  5d7114:	0a0000d6 	beq	5d7474 <_ZN7DayTime14RegisterLightsEPN6glitch5scene13CSceneManagerE+0x564>
  5d7118:	e1a08082 	lsl	r8, r2, #1
  5d711c:	e1580002 	cmp	r8, r2
  5d7120:	33e09003 	mvncc	r9, #3	; 0x3
  5d7124:	2a0000d0 	bcs	5d746c <_ZN7DayTime14RegisterLightsEPN6glitch5scene13CSceneManagerE+0x55c>
  5d7128:	e1a00009 	mov	r0, r9
  5d712c:	e58d2014 	str	r2, [sp, #20]
  5d7130:	e58d3010 	str	r3, [sp, #16]
  5d7134:	ebf6d48b 	bl	38c368 <_Z11CustomAllocj>
  5d7138:	e59d3010 	ldr	r3, [sp, #16]
  5d713c:	e59d2014 	ldr	r2, [sp, #20]
  5d7140:	e1a08000 	mov	r8, r0
  5d7144:	e0881102 	add	r1, r8, r2, lsl #2
  5d7148:	e3510000 	cmp	r1, #0	; 0x0
  5d714c:	15933000 	ldrne	r3, [r3]
  5d7150:	17883102 	strne	r3, [r8, r2, lsl #2]
  5d7154:	e59d1018 	ldr	r1, [sp, #24]
  5d7158:	e151000b 	cmp	r1, fp
  5d715c:	01a03008 	moveq	r3, r8
  5d7160:	0a00000d 	beq	5d719c <_ZN7DayTime14RegisterLightsEPN6glitch5scene13CSceneManagerE+0x28c>
  5d7164:	e2810004 	add	r0, r1, #4	; 0x4
  5d7168:	e3a03000 	mov	r3, #0	; 0x0
  5d716c:	e0600004 	rsb	r0, r0, r4
  5d7170:	e3c00003 	bic	r0, r0, #3	; 0x3
  5d7174:	e2800004 	add	r0, r0, #4	; 0x4
  5d7178:	e0882003 	add	r2, r8, r3
  5d717c:	e3520000 	cmp	r2, #0	; 0x0
  5d7180:	17912003 	ldrne	r2, [r1, r3]
  5d7184:	17882003 	strne	r2, [r8, r3]
  5d7188:	e2833004 	add	r3, r3, #4	; 0x4
  5d718c:	e1530000 	cmp	r3, r0
  5d7190:	1afffff8 	bne	5d7178 <_ZN7DayTime14RegisterLightsEPN6glitch5scene13CSceneManagerE+0x268>
  5d7194:	e0811003 	add	r1, r1, r3
  5d7198:	e0883003 	add	r3, r8, r3
  5d719c:	e59dc01c 	ldr	ip, [sp, #28]
  5d71a0:	e2834004 	add	r4, r3, #4	; 0x4
  5d71a4:	e15c0001 	cmp	ip, r1
  5d71a8:	0a00000d 	beq	5d71e4 <_ZN7DayTime14RegisterLightsEPN6glitch5scene13CSceneManagerE+0x2d4>
  5d71ac:	e1a02001 	mov	r2, r1
  5d71b0:	e1a03004 	mov	r3, r4
  5d71b4:	e3530000 	cmp	r3, #0	; 0x0
  5d71b8:	15920000 	ldrne	r0, [r2]
  5d71bc:	e2822004 	add	r2, r2, #4	; 0x4
  5d71c0:	15830000 	strne	r0, [r3]
  5d71c4:	e15c0002 	cmp	ip, r2
  5d71c8:	e2833004 	add	r3, r3, #4	; 0x4
  5d71cc:	1afffff8 	bne	5d71b4 <_ZN7DayTime14RegisterLightsEPN6glitch5scene13CSceneManagerE+0x2a4>
  5d71d0:	e2813004 	add	r3, r1, #4	; 0x4
  5d71d4:	e063300c 	rsb	r3, r3, ip
  5d71d8:	e3c33003 	bic	r3, r3, #3	; 0x3
  5d71dc:	e2833004 	add	r3, r3, #4	; 0x4
  5d71e0:	e0844003 	add	r4, r4, r3
  5d71e4:	e59d0018 	ldr	r0, [sp, #24]
  5d71e8:	e3500000 	cmp	r0, #0	; 0x0
  5d71ec:	0a000001 	beq	5d71f8 <_ZN7DayTime14RegisterLightsEPN6glitch5scene13CSceneManagerE+0x2e8>
  5d71f0:	e3a01000 	mov	r1, #0	; 0x0
  5d71f4:	ebf6d461 	bl	38c380 <_Z10CustomFreePvi>
  5d71f8:	e5972188 	ldr	r2, [r7, #392]
  5d71fc:	e2855001 	add	r5, r5, #1	; 0x1
  5d7200:	e597118c 	ldr	r1, [r7, #396]
  5d7204:	e0889009 	add	r9, r8, r9
  5d7208:	e58d8018 	str	r8, [sp, #24]
  5d720c:	e0623001 	rsb	r3, r2, r1
  5d7210:	e58d9020 	str	r9, [sp, #32]
  5d7214:	e58d401c 	str	r4, [sp, #28]
  5d7218:	e1550143 	cmp	r5, r3, asr #2
  5d721c:	3affffb3 	bcc	5d70f0 <_ZN7DayTime14RegisterLightsEPN6glitch5scene13CSceneManagerE+0x1e0>
  5d7220:	e5972194 	ldr	r2, [r7, #404]
  5d7224:	e5971198 	ldr	r1, [r7, #408]
  5d7228:	e0623001 	rsb	r3, r2, r1
  5d722c:	e1b03123 	lsrs	r3, r3, #2
  5d7230:	0a00005a 	beq	5d73a0 <_ZN7DayTime14RegisterLightsEPN6glitch5scene13CSceneManagerE+0x490>
  5d7234:	e3a05000 	mov	r5, #0	; 0x0
  5d7238:	e3e0a103 	mvn	sl, #-1073741824	; 0xc0000000
  5d723c:	ea00000c 	b	5d7274 <_ZN7DayTime14RegisterLightsEPN6glitch5scene13CSceneManagerE+0x364>
  5d7240:	e3540000 	cmp	r4, #0	; 0x0
  5d7244:	e2855001 	add	r5, r5, #1	; 0x1
  5d7248:	15933000 	ldrne	r3, [r3]
  5d724c:	15843000 	strne	r3, [r4]
  5d7250:	15972194 	ldrne	r2, [r7, #404]
  5d7254:	15971198 	ldrne	r1, [r7, #408]
  5d7258:	159d401c 	ldrne	r4, [sp, #28]
  5d725c:	e0623001 	rsb	r3, r2, r1
  5d7260:	e2844004 	add	r4, r4, #4	; 0x4
  5d7264:	e58d401c 	str	r4, [sp, #28]
  5d7268:	e1550143 	cmp	r5, r3, asr #2
  5d726c:	2a00004b 	bcs	5d73a0 <_ZN7DayTime14RegisterLightsEPN6glitch5scene13CSceneManagerE+0x490>
  5d7270:	e59d401c 	ldr	r4, [sp, #28]
  5d7274:	e59db020 	ldr	fp, [sp, #32]
  5d7278:	e0823105 	add	r3, r2, r5, lsl #2
  5d727c:	e15b0004 	cmp	fp, r4
  5d7280:	1affffee 	bne	5d7240 <_ZN7DayTime14RegisterLightsEPN6glitch5scene13CSceneManagerE+0x330>
  5d7284:	e59d2018 	ldr	r2, [sp, #24]
  5d7288:	e0622004 	rsb	r2, r2, r4
  5d728c:	e1b02142 	asrs	r2, r2, #2
  5d7290:	03a08001 	moveq	r8, #1	; 0x1
  5d7294:	0a00007c 	beq	5d748c <_ZN7DayTime14RegisterLightsEPN6glitch5scene13CSceneManagerE+0x57c>
  5d7298:	e1a08082 	lsl	r8, r2, #1
  5d729c:	e1580002 	cmp	r8, r2
  5d72a0:	33e09003 	mvncc	r9, #3	; 0x3
  5d72a4:	2a000076 	bcs	5d7484 <_ZN7DayTime14RegisterLightsEPN6glitch5scene13CSceneManagerE+0x574>
  5d72a8:	e1a00009 	mov	r0, r9
  5d72ac:	e58d2014 	str	r2, [sp, #20]
  5d72b0:	e58d3010 	str	r3, [sp, #16]
  5d72b4:	ebf6d42b 	bl	38c368 <_Z11CustomAllocj>
  5d72b8:	e59d3010 	ldr	r3, [sp, #16]
  5d72bc:	e59d2014 	ldr	r2, [sp, #20]
  5d72c0:	e1a08000 	mov	r8, r0
  5d72c4:	e0881102 	add	r1, r8, r2, lsl #2
  5d72c8:	e3510000 	cmp	r1, #0	; 0x0
  5d72cc:	15933000 	ldrne	r3, [r3]
  5d72d0:	17883102 	strne	r3, [r8, r2, lsl #2]
  5d72d4:	e59d1018 	ldr	r1, [sp, #24]
  5d72d8:	e151000b 	cmp	r1, fp
  5d72dc:	01a03008 	moveq	r3, r8
  5d72e0:	0a00000d 	beq	5d731c <_ZN7DayTime14RegisterLightsEPN6glitch5scene13CSceneManagerE+0x40c>
  5d72e4:	e2810004 	add	r0, r1, #4	; 0x4
  5d72e8:	e3a03000 	mov	r3, #0	; 0x0
  5d72ec:	e0600004 	rsb	r0, r0, r4
  5d72f0:	e3c00003 	bic	r0, r0, #3	; 0x3
  5d72f4:	e2800004 	add	r0, r0, #4	; 0x4
  5d72f8:	e0882003 	add	r2, r8, r3
  5d72fc:	e3520000 	cmp	r2, #0	; 0x0
  5d7300:	17912003 	ldrne	r2, [r1, r3]
  5d7304:	17882003 	strne	r2, [r8, r3]
  5d7308:	e2833004 	add	r3, r3, #4	; 0x4
  5d730c:	e1530000 	cmp	r3, r0
  5d7310:	1afffff8 	bne	5d72f8 <_ZN7DayTime14RegisterLightsEPN6glitch5scene13CSceneManagerE+0x3e8>
  5d7314:	e0811003 	add	r1, r1, r3
  5d7318:	e0883003 	add	r3, r8, r3
  5d731c:	e59dc01c 	ldr	ip, [sp, #28]
  5d7320:	e2834004 	add	r4, r3, #4	; 0x4
  5d7324:	e15c0001 	cmp	ip, r1
  5d7328:	0a00000d 	beq	5d7364 <_ZN7DayTime14RegisterLightsEPN6glitch5scene13CSceneManagerE+0x454>
  5d732c:	e1a02001 	mov	r2, r1
  5d7330:	e1a03004 	mov	r3, r4
  5d7334:	e3530000 	cmp	r3, #0	; 0x0
  5d7338:	15920000 	ldrne	r0, [r2]
  5d733c:	e2822004 	add	r2, r2, #4	; 0x4
  5d7340:	15830000 	strne	r0, [r3]
  5d7344:	e15c0002 	cmp	ip, r2
  5d7348:	e2833004 	add	r3, r3, #4	; 0x4
  5d734c:	1afffff8 	bne	5d7334 <_ZN7DayTime14RegisterLightsEPN6glitch5scene13CSceneManagerE+0x424>
  5d7350:	e2813004 	add	r3, r1, #4	; 0x4
  5d7354:	e063300c 	rsb	r3, r3, ip
  5d7358:	e3c33003 	bic	r3, r3, #3	; 0x3
  5d735c:	e2833004 	add	r3, r3, #4	; 0x4
  5d7360:	e0844003 	add	r4, r4, r3
  5d7364:	e59d0018 	ldr	r0, [sp, #24]
  5d7368:	e3500000 	cmp	r0, #0	; 0x0
  5d736c:	0a000001 	beq	5d7378 <_ZN7DayTime14RegisterLightsEPN6glitch5scene13CSceneManagerE+0x468>
  5d7370:	e3a01000 	mov	r1, #0	; 0x0
  5d7374:	ebf6d401 	bl	38c380 <_Z10CustomFreePvi>
  5d7378:	e5972194 	ldr	r2, [r7, #404]
  5d737c:	e2855001 	add	r5, r5, #1	; 0x1
  5d7380:	e5971198 	ldr	r1, [r7, #408]
  5d7384:	e0889009 	add	r9, r8, r9
  5d7388:	e58d8018 	str	r8, [sp, #24]
  5d738c:	e0623001 	rsb	r3, r2, r1
  5d7390:	e58d9020 	str	r9, [sp, #32]
  5d7394:	e58d401c 	str	r4, [sp, #28]
  5d7398:	e1550143 	cmp	r5, r3, asr #2
  5d739c:	3affffb3 	bcc	5d7270 <_ZN7DayTime14RegisterLightsEPN6glitch5scene13CSceneManagerE+0x360>
  5d73a0:	e59d0018 	ldr	r0, [sp, #24]
  5d73a4:	e0604004 	rsb	r4, r0, r4
  5d73a8:	e1b04124 	lsrs	r4, r4, #2
  5d73ac:	0a000028 	beq	5d7454 <_ZN7DayTime14RegisterLightsEPN6glitch5scene13CSceneManagerE+0x544>
  5d73b0:	e3a05000 	mov	r5, #0	; 0x0
  5d73b4:	e28d7024 	add	r7, sp, #36	; 0x24
  5d73b8:	e1a04005 	mov	r4, r5
  5d73bc:	e3a08001 	mov	r8, #1	; 0x1
  5d73c0:	ea00000e 	b	5d7400 <_ZN7DayTime14RegisterLightsEPN6glitch5scene13CSceneManagerE+0x4f0>
  5d73c4:	e1a0000a 	mov	r0, sl
  5d73c8:	e3a01001 	mov	r1, #1	; 0x1
  5d73cc:	ebf6be29 	bl	386c78 <__aeabi_uwrite8+0x648>
  5d73d0:	e3500000 	cmp	r0, #0	; 0x0
  5d73d4:	1a000003 	bne	5d73e8 <_ZN7DayTime14RegisterLightsEPN6glitch5scene13CSceneManagerE+0x4d8>
  5d73d8:	e1a0000a 	mov	r0, sl
  5d73dc:	eb05cff8 	bl	74b3c4 <_ZN6glitch5video9CMaterialD1Ev>
  5d73e0:	e1a0000a 	mov	r0, sl
  5d73e4:	ebf6d49e 	bl	38c664 <_ZdlPv>
  5d73e8:	e59d0018 	ldr	r0, [sp, #24]
  5d73ec:	e2855001 	add	r5, r5, #1	; 0x1
  5d73f0:	e59d301c 	ldr	r3, [sp, #28]
  5d73f4:	e0603003 	rsb	r3, r0, r3
  5d73f8:	e1550143 	cmp	r5, r3, asr #2
  5d73fc:	2a000014 	bcs	5d7454 <_ZN7DayTime14RegisterLightsEPN6glitch5scene13CSceneManagerE+0x544>
  5d7400:	e596c02c 	ldr	ip, [r6, #44]
  5d7404:	e1a02004 	mov	r2, r4
  5d7408:	e7901105 	ldr	r1, [r0, r5, lsl #2]
  5d740c:	e1a03007 	mov	r3, r7
  5d7410:	e58d4024 	str	r4, [sp, #36]
  5d7414:	e1a0000c 	mov	r0, ip
  5d7418:	e59cc000 	ldr	ip, [ip]
  5d741c:	e88d0110 	stm	sp, {r4, r8}
  5d7420:	e58d4008 	str	r4, [sp, #8]
  5d7424:	e58d400c 	str	r4, [sp, #12]
  5d7428:	e1a0e00f 	mov	lr, pc
  5d742c:	e59cf008 	ldr	pc, [ip, #8]
  5d7430:	e59da024 	ldr	sl, [sp, #36]
  5d7434:	e35a0000 	cmp	sl, #0	; 0x0
  5d7438:	0affffea 	beq	5d73e8 <_ZN7DayTime14RegisterLightsEPN6glitch5scene13CSceneManagerE+0x4d8>
  5d743c:	e59a3000 	ldr	r3, [sl]
  5d7440:	e3530002 	cmp	r3, #2	; 0x2
  5d7444:	1affffde 	bne	5d73c4 <_ZN7DayTime14RegisterLightsEPN6glitch5scene13CSceneManagerE+0x4b4>
  5d7448:	e1a0000a 	mov	r0, sl
  5d744c:	eb05d667 	bl	74cdf0 <_ZNK6glitch5video9CMaterial23removeFromRootSceneNodeEv>
  5d7450:	eaffffdb 	b	5d73c4 <_ZN7DayTime14RegisterLightsEPN6glitch5scene13CSceneManagerE+0x4b4>
  5d7454:	e3500000 	cmp	r0, #0	; 0x0
  5d7458:	0a000001 	beq	5d7464 <_ZN7DayTime14RegisterLightsEPN6glitch5scene13CSceneManagerE+0x554>
  5d745c:	e3a01000 	mov	r1, #0	; 0x0
  5d7460:	ebf6d3c6 	bl	38c380 <_Z10CustomFreePvi>
  5d7464:	e28dd02c 	add	sp, sp, #44	; 0x2c
  5d7468:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5d746c:	e158000a 	cmp	r8, sl
  5d7470:	21a0800a 	movcs	r8, sl
  5d7474:	e3580000 	cmp	r8, #0	; 0x0
  5d7478:	e1a09108 	lsl	r9, r8, #2
  5d747c:	0affff30 	beq	5d7144 <_ZN7DayTime14RegisterLightsEPN6glitch5scene13CSceneManagerE+0x234>
  5d7480:	eaffff28 	b	5d7128 <_ZN7DayTime14RegisterLightsEPN6glitch5scene13CSceneManagerE+0x218>
  5d7484:	e158000a 	cmp	r8, sl
  5d7488:	21a0800a 	movcs	r8, sl
  5d748c:	e3580000 	cmp	r8, #0	; 0x0
  5d7490:	e1a09108 	lsl	r9, r8, #2
  5d7494:	0affff8a 	beq	5d72c4 <_ZN7DayTime14RegisterLightsEPN6glitch5scene13CSceneManagerE+0x3b4>
  5d7498:	eaffff82 	b	5d72a8 <_ZN7DayTime14RegisterLightsEPN6glitch5scene13CSceneManagerE+0x398>
  5d749c:	e3e03103 	mvn	r3, #-1073741824	; 0xc0000000
  5d74a0:	e1550003 	cmp	r5, r3
  5d74a4:	21a05003 	movcs	r5, r3
  5d74a8:	eafffeb7 	b	5d6f8c <_ZN7DayTime14RegisterLightsEPN6glitch5scene13CSceneManagerE+0x7c>
  5d74ac:	e28d5018 	add	r5, sp, #24	; 0x18
  5d74b0:	e1a00005 	mov	r0, r5
  5d74b4:	eb00046d 	bl	5d8670 <_ZNKSt6vectorIPN6glitch5scene15CLightSceneNodeE13GameAllocatorIS3_EE4sizeEv>
  5d74b8:	e3700107 	cmn	r0, #-1073741823	; 0xc0000001
  5d74bc:	0a00004b 	beq	5d75f0 <_ZN7DayTime14RegisterLightsEPN6glitch5scene13CSceneManagerE+0x6e0>
  5d74c0:	e1a00005 	mov	r0, r5
  5d74c4:	eb000469 	bl	5d8670 <_ZNKSt6vectorIPN6glitch5scene15CLightSceneNodeE13GameAllocatorIS3_EE4sizeEv>
  5d74c8:	e1a08000 	mov	r8, r0
  5d74cc:	e1a00005 	mov	r0, r5
  5d74d0:	eb000466 	bl	5d8670 <_ZNKSt6vectorIPN6glitch5scene15CLightSceneNodeE13GameAllocatorIS3_EE4sizeEv>
  5d74d4:	e3500001 	cmp	r0, #1	; 0x1
  5d74d8:	20888000 	addcs	r8, r8, r0
  5d74dc:	32888001 	addcc	r8, r8, #1	; 0x1
  5d74e0:	e1a00005 	mov	r0, r5
  5d74e4:	eb000461 	bl	5d8670 <_ZNKSt6vectorIPN6glitch5scene15CLightSceneNodeE13GameAllocatorIS3_EE4sizeEv>
  5d74e8:	e1580000 	cmp	r8, r0
  5d74ec:	33e08103 	mvncc	r8, #-1073741824	; 0xc0000000
  5d74f0:	3a000002 	bcc	5d7500 <_ZN7DayTime14RegisterLightsEPN6glitch5scene13CSceneManagerE+0x5f0>
  5d74f4:	e3e03103 	mvn	r3, #-1073741824	; 0xc0000000
  5d74f8:	e1580003 	cmp	r8, r3
  5d74fc:	21a08003 	movcs	r8, r3
  5d7500:	e59db018 	ldr	fp, [sp, #24]
  5d7504:	e3580000 	cmp	r8, #0	; 0x0
  5d7508:	01a05008 	moveq	r5, r8
  5d750c:	e06bb00a 	rsb	fp, fp, sl
  5d7510:	01a08005 	moveq	r8, r5
  5d7514:	e1a0b14b 	asr	fp, fp, #2
  5d7518:	0a000003 	beq	5d752c <_ZN7DayTime14RegisterLightsEPN6glitch5scene13CSceneManagerE+0x61c>
  5d751c:	e1a08108 	lsl	r8, r8, #2
  5d7520:	e1a00008 	mov	r0, r8
  5d7524:	ebf6d38f 	bl	38c368 <_Z11CustomAllocj>
  5d7528:	e1a05000 	mov	r5, r0
  5d752c:	e085310b 	add	r3, r5, fp, lsl #2
  5d7530:	e3530000 	cmp	r3, #0	; 0x0
  5d7534:	1785910b 	strne	r9, [r5, fp, lsl #2]
  5d7538:	e59d1018 	ldr	r1, [sp, #24]
  5d753c:	e151000a 	cmp	r1, sl
  5d7540:	01a03005 	moveq	r3, r5
  5d7544:	0a00000d 	beq	5d7580 <_ZN7DayTime14RegisterLightsEPN6glitch5scene13CSceneManagerE+0x670>
  5d7548:	e2810004 	add	r0, r1, #4	; 0x4
  5d754c:	e3a03000 	mov	r3, #0	; 0x0
  5d7550:	e0600004 	rsb	r0, r0, r4
  5d7554:	e3c00003 	bic	r0, r0, #3	; 0x3
  5d7558:	e2800004 	add	r0, r0, #4	; 0x4
  5d755c:	e0852003 	add	r2, r5, r3
  5d7560:	e3520000 	cmp	r2, #0	; 0x0
  5d7564:	17912003 	ldrne	r2, [r1, r3]
  5d7568:	17852003 	strne	r2, [r5, r3]
  5d756c:	e2833004 	add	r3, r3, #4	; 0x4
  5d7570:	e1530000 	cmp	r3, r0
  5d7574:	1afffff8 	bne	5d755c <_ZN7DayTime14RegisterLightsEPN6glitch5scene13CSceneManagerE+0x64c>
  5d7578:	e0811003 	add	r1, r1, r3
  5d757c:	e0853003 	add	r3, r5, r3
  5d7580:	e59dc01c 	ldr	ip, [sp, #28]
  5d7584:	e2834004 	add	r4, r3, #4	; 0x4
  5d7588:	e15c0001 	cmp	ip, r1
  5d758c:	0a00000d 	beq	5d75c8 <_ZN7DayTime14RegisterLightsEPN6glitch5scene13CSceneManagerE+0x6b8>
  5d7590:	e1a02001 	mov	r2, r1
  5d7594:	e1a03004 	mov	r3, r4
  5d7598:	e3530000 	cmp	r3, #0	; 0x0
  5d759c:	15920000 	ldrne	r0, [r2]
  5d75a0:	e2822004 	add	r2, r2, #4	; 0x4
  5d75a4:	15830000 	strne	r0, [r3]
  5d75a8:	e15c0002 	cmp	ip, r2
  5d75ac:	e2833004 	add	r3, r3, #4	; 0x4
  5d75b0:	1afffff8 	bne	5d7598 <_ZN7DayTime14RegisterLightsEPN6glitch5scene13CSceneManagerE+0x688>
  5d75b4:	e2813004 	add	r3, r1, #4	; 0x4
  5d75b8:	e063300c 	rsb	r3, r3, ip
  5d75bc:	e3c33003 	bic	r3, r3, #3	; 0x3
  5d75c0:	e2833004 	add	r3, r3, #4	; 0x4
  5d75c4:	e0844003 	add	r4, r4, r3
  5d75c8:	e59d0018 	ldr	r0, [sp, #24]
  5d75cc:	e3500000 	cmp	r0, #0	; 0x0
  5d75d0:	0a000001 	beq	5d75dc <_ZN7DayTime14RegisterLightsEPN6glitch5scene13CSceneManagerE+0x6cc>
  5d75d4:	e3a01000 	mov	r1, #0	; 0x0
  5d75d8:	ebf6d368 	bl	38c380 <_Z10CustomFreePvi>
  5d75dc:	e0858008 	add	r8, r5, r8
  5d75e0:	e58d5018 	str	r5, [sp, #24]
  5d75e4:	e58d8020 	str	r8, [sp, #32]
  5d75e8:	e58d401c 	str	r4, [sp, #28]
  5d75ec:	eafffeab 	b	5d70a0 <_ZN7DayTime14RegisterLightsEPN6glitch5scene13CSceneManagerE+0x190>
  5d75f0:	e59f0010 	ldr	r0, [pc, #16]	; 5d7608 <_ZN7DayTime14RegisterLightsEPN6glitch5scene13CSceneManagerE+0x6f8>
  5d75f4:	e08f0000 	add	r0, pc, r0
  5d75f8:	eb1987cc 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  5d75fc:	e59f0008 	ldr	r0, [pc, #8]	; 5d760c <_ZN7DayTime14RegisterLightsEPN6glitch5scene13CSceneManagerE+0x6fc>
  5d7600:	e08f0000 	add	r0, pc, r0
  5d7604:	eb1987c9 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  5d7608:	007528a8 	.word	0x007528a8
  5d760c:	0075289c 	.word	0x0075289c
