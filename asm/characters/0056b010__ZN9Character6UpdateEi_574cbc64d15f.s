/* _ZN9Character6UpdateEi
 * Character::Update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6225
 * Address: 0x0056b010  Size: 0x11c0
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 6225
 * Status: analysis listing
 */

0056b010 <_ZN9Character6UpdateEi>:
  56b010:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  56b014:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  56b018:	e5903b08 	ldr	r3, [r0, #2824]
  56b01c:	e59f6520 	ldr	r6, [pc, #1312]	; 56b544 <_ZN9Character6UpdateEi+0x534>
  56b020:	e24dd0ec 	sub	sp, sp, #236	; 0xec
  56b024:	e3530000 	cmp	r3, #0	; 0x0
  56b028:	e1a04000 	mov	r4, r0
  56b02c:	e08f6006 	add	r6, pc, r6
  56b030:	e1a05001 	mov	r5, r1
  56b034:	da000004 	ble	56b04c <_ZN9Character6UpdateEi+0x3c>
  56b038:	e0613003 	rsb	r3, r1, r3
  56b03c:	e5803b08 	str	r3, [r0, #2824]
  56b040:	e3530000 	cmp	r3, #0	; 0x0
  56b044:	d3e03000 	mvnle	r3, #0	; 0x0
  56b048:	d580389c 	strle	r3, [r0, #2204]
  56b04c:	e1a00004 	mov	r0, r4
  56b050:	ebf98e3f 	bl	3ce954 <_ZN11LevelObject15updateParticlesEv>
  56b054:	e594389c 	ldr	r3, [r4, #2204]
  56b058:	e3530000 	cmp	r3, #0	; 0x0
  56b05c:	da000268 	ble	56ba04 <_ZN9Character6UpdateEi+0x9f4>
  56b060:	e5d47554 	ldrb	r7, [r4, #1364]
  56b064:	e3570000 	cmp	r7, #0	; 0x0
  56b068:	0a0001e1 	beq	56b7f4 <_ZN9Character6UpdateEi+0x7e4>
  56b06c:	e1a00004 	mov	r0, r4
  56b070:	ebfffa03 	bl	569884 <_ZNK9Character13isInDeepWaterEv>
  56b074:	e3500000 	cmp	r0, #0	; 0x0
  56b078:	0a00000d 	beq	56b0b4 <_ZN9Character6UpdateEi+0xa4>
  56b07c:	e5d4377c 	ldrb	r3, [r4, #1916]
  56b080:	e3530000 	cmp	r3, #0	; 0x0
  56b084:	1a000002 	bne	56b094 <_ZN9Character6UpdateEi+0x84>
  56b088:	e5d4377d 	ldrb	r3, [r4, #1917]
  56b08c:	e3530000 	cmp	r3, #0	; 0x0
  56b090:	0a0002d5 	beq	56bbec <_ZN9Character6UpdateEi+0xbdc>
  56b094:	e3a03000 	mov	r3, #0	; 0x0
  56b098:	e3a02008 	mov	r2, #8	; 0x8
  56b09c:	e5c4377e 	strb	r3, [r4, #1918]
  56b0a0:	e1a00004 	mov	r0, r4
  56b0a4:	e5c4377c 	strb	r3, [r4, #1916]
  56b0a8:	e5842778 	str	r2, [r4, #1912]
  56b0ac:	e5c4377d 	strb	r3, [r4, #1917]
  56b0b0:	ebffed87 	bl	5666d4 <_ZN9Character23resetAnimationToMonitorEv>
  56b0b4:	e5d4377e 	ldrb	r3, [r4, #1918]
  56b0b8:	e3530000 	cmp	r3, #0	; 0x0
  56b0bc:	0a000002 	beq	56b0cc <_ZN9Character6UpdateEi+0xbc>
  56b0c0:	e5d4377f 	ldrb	r3, [r4, #1919]
  56b0c4:	e3530000 	cmp	r3, #0	; 0x0
  56b0c8:	0a000108 	beq	56b4f0 <_ZN9Character6UpdateEi+0x4e0>
  56b0cc:	e1a00004 	mov	r0, r4
  56b0d0:	ebffffa6 	bl	56af70 <_ZN9Character10fireUpdateEv>
  56b0d4:	e5943884 	ldr	r3, [r4, #2180]
  56b0d8:	e3530000 	cmp	r3, #0	; 0x0
  56b0dc:	0a000007 	beq	56b100 <_ZN9Character6UpdateEi+0xf0>
  56b0e0:	e30028b8 	movw	r2, #2232	; 0x8b8
  56b0e4:	e3a08c01 	mov	r8, #256	; 0x100
  56b0e8:	e3a09000 	mov	r9, #0	; 0x0
  56b0ec:	e184a0d2 	ldrd	sl, [r4, r2]
  56b0f0:	e00a0008 	and	r0, sl, r8
  56b0f4:	e00b1009 	and	r1, fp, r9
  56b0f8:	e3500c01 	cmp	r0, #256	; 0x100
  56b0fc:	0a00028d 	beq	56bb38 <_ZN9Character6UpdateEi+0xb28>
  56b100:	e5943000 	ldr	r3, [r4]
  56b104:	e1a00004 	mov	r0, r4
  56b108:	e1a0e00f 	mov	lr, pc
  56b10c:	e593f164 	ldr	pc, [r3, #356]
  56b110:	e2507000 	subs	r7, r0, #0	; 0x0
  56b114:	0a000005 	beq	56b130 <_ZN9Character6UpdateEi+0x120>
  56b118:	e1a01005 	mov	r1, r5
  56b11c:	ebfb6964 	bl	4456b4 <_ZN6Weapon6updateEi>
  56b120:	e1a00007 	mov	r0, r7
  56b124:	ebfb7afc 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  56b128:	e3500020 	cmp	r0, #32	; 0x20
  56b12c:	0a00030b 	beq	56bd60 <_ZN9Character6UpdateEi+0xd50>
  56b130:	e594392c 	ldr	r3, [r4, #2348]
  56b134:	e3530000 	cmp	r3, #0	; 0x0
  56b138:	c0653003 	rsbgt	r3, r5, r3
  56b13c:	c584392c 	strgt	r3, [r4, #2348]
  56b140:	e5943884 	ldr	r3, [r4, #2180]
  56b144:	e3530000 	cmp	r3, #0	; 0x0
  56b148:	0a000007 	beq	56b16c <_ZN9Character6UpdateEi+0x15c>
  56b14c:	e30038b8 	movw	r3, #2232	; 0x8b8
  56b150:	e3a00c01 	mov	r0, #256	; 0x100
  56b154:	e3a01000 	mov	r1, #0	; 0x0
  56b158:	e18480d3 	ldrd	r8, [r4, r3]
  56b15c:	e0082000 	and	r2, r8, r0
  56b160:	e0093001 	and	r3, r9, r1
  56b164:	e3520c01 	cmp	r2, #256	; 0x100
  56b168:	0a00023d 	beq	56ba64 <_ZN9Character6UpdateEi+0xa54>
  56b16c:	e1a00004 	mov	r0, r4
  56b170:	e1a01005 	mov	r1, r5
  56b174:	ebffff4e 	bl	56aeb4 <_ZN9Character11filterSpeedEi>
  56b178:	e5d43a07 	ldrb	r3, [r4, #2567]
  56b17c:	e3530000 	cmp	r3, #0	; 0x0
  56b180:	1a000166 	bne	56b720 <_ZN9Character6UpdateEi+0x710>
  56b184:	e1a00004 	mov	r0, r4
  56b188:	e1a01005 	mov	r1, r5
  56b18c:	ebf9831f 	bl	3cbe10 <_ZN11LevelObject6UpdateEi>
  56b190:	e30038b8 	movw	r3, #2232	; 0x8b8
  56b194:	e3a08c01 	mov	r8, #256	; 0x100
  56b198:	e3a09000 	mov	r9, #0	; 0x0
  56b19c:	e18400d3 	ldrd	r0, [r4, r3]
  56b1a0:	e0002008 	and	r2, r0, r8
  56b1a4:	e0013009 	and	r3, r1, r9
  56b1a8:	e3520c01 	cmp	r2, #256	; 0x100
  56b1ac:	0a00017f 	beq	56b7b0 <_ZN9Character6UpdateEi+0x7a0>
  56b1b0:	e5943000 	ldr	r3, [r4]
  56b1b4:	e1a00004 	mov	r0, r4
  56b1b8:	e594702c 	ldr	r7, [r4, #44]
  56b1bc:	e1a0e00f 	mov	lr, pc
  56b1c0:	e593f0bc 	ldr	pc, [r3, #188]
  56b1c4:	e1a01005 	mov	r1, r5
  56b1c8:	e28d2008 	add	r2, sp, #8	; 0x8
  56b1cc:	e1a03000 	mov	r3, r0
  56b1d0:	e1a00007 	mov	r0, r7
  56b1d4:	edd37a00 	flds	s15, [r3]
  56b1d8:	edcd7a02 	fsts	s15, [sp, #8]
  56b1dc:	edd37a01 	flds	s15, [r3, #4]
  56b1e0:	edcd7a03 	fsts	s15, [sp, #12]
  56b1e4:	edd37a02 	flds	s15, [r3, #8]
  56b1e8:	edcd7a04 	fsts	s15, [sp, #16]
  56b1ec:	edd37a03 	flds	s15, [r3, #12]
  56b1f0:	edcd7a05 	fsts	s15, [sp, #20]
  56b1f4:	edd37a04 	flds	s15, [r3, #16]
  56b1f8:	edcd7a06 	fsts	s15, [sp, #24]
  56b1fc:	edd37a05 	flds	s15, [r3, #20]
  56b200:	edcd7a07 	fsts	s15, [sp, #28]
  56b204:	ebf9d55d 	bl	3e0780 <_ZN16PhysicAttributes6UpdateEiN6glitch4core8aabbox3dIfEE>
  56b208:	eeb07a00 	fconsts	s14, #0
  56b20c:	e2843e61 	add	r3, r4, #1552	; 0x610
  56b210:	edd37a00 	flds	s15, [r3]
  56b214:	eef47a47 	fcmps	s15, s14
  56b218:	eef1fa10 	fmstat
  56b21c:	0a000009 	beq	56b248 <_ZN9Character6UpdateEi+0x238>
  56b220:	e30038b8 	movw	r3, #2232	; 0x8b8
  56b224:	e3a00000 	mov	r0, #0	; 0x0
  56b228:	e3a01001 	mov	r1, #1	; 0x1
  56b22c:	e18480d3 	ldrd	r8, [r4, r3]
  56b230:	e0082000 	and	r2, r8, r0
  56b234:	e0093001 	and	r3, r9, r1
  56b238:	e3520000 	cmp	r2, #0	; 0x0
  56b23c:	0a0000a7 	beq	56b4e0 <_ZN9Character6UpdateEi+0x4d0>
  56b240:	ee173a90 	fmrs	r3, s15
  56b244:	e58436ac 	str	r3, [r4, #1708]
  56b248:	e59f32f8 	ldr	r3, [pc, #760]	; 56b548 <_ZN9Character6UpdateEi+0x538>
  56b24c:	e7963003 	ldr	r3, [r6, r3]
  56b250:	e5d33000 	ldrb	r3, [r3]
  56b254:	e3530000 	cmp	r3, #0	; 0x0
  56b258:	1a00015f 	bne	56b7dc <_ZN9Character6UpdateEi+0x7cc>
  56b25c:	e30038b8 	movw	r3, #2232	; 0x8b8
  56b260:	e3a08c01 	mov	r8, #256	; 0x100
  56b264:	e3a09000 	mov	r9, #0	; 0x0
  56b268:	e18400d3 	ldrd	r0, [r4, r3]
  56b26c:	e0002008 	and	r2, r0, r8
  56b270:	e0013009 	and	r3, r1, r9
  56b274:	e3520c01 	cmp	r2, #256	; 0x100
  56b278:	0a000167 	beq	56b81c <_ZN9Character6UpdateEi+0x80c>
  56b27c:	e5d4347e 	ldrb	r3, [r4, #1150]
  56b280:	e3530000 	cmp	r3, #0	; 0x0
  56b284:	0a00000b 	beq	56b2b8 <_ZN9Character6UpdateEi+0x2a8>
  56b288:	e59434d4 	ldr	r3, [r4, #1236]
  56b28c:	e3530000 	cmp	r3, #0	; 0x0
  56b290:	ba000008 	blt	56b2b8 <_ZN9Character6UpdateEi+0x2a8>
  56b294:	e59f22b0 	ldr	r2, [pc, #688]	; 56b54c <_ZN9Character6UpdateEi+0x53c>
  56b298:	e1a00004 	mov	r0, r4
  56b29c:	e59414e4 	ldr	r1, [r4, #1252]
  56b2a0:	e3a0e000 	mov	lr, #0	; 0x0
  56b2a4:	e59434dc 	ldr	r3, [r4, #1244]
  56b2a8:	e796c002 	ldr	ip, [r6, r2]
  56b2ac:	e59424e0 	ldr	r2, [r4, #1248]
  56b2b0:	e88d5000 	stm	sp, {ip, lr}
  56b2b4:	eb002ff1 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  56b2b8:	e5d434a6 	ldrb	r3, [r4, #1190]
  56b2bc:	e3530000 	cmp	r3, #0	; 0x0
  56b2c0:	0a00000e 	beq	56b300 <_ZN9Character6UpdateEi+0x2f0>
  56b2c4:	e59434fc 	ldr	r3, [r4, #1276]
  56b2c8:	e3530000 	cmp	r3, #0	; 0x0
  56b2cc:	ba00000b 	blt	56b300 <_ZN9Character6UpdateEi+0x2f0>
  56b2d0:	e59f2274 	ldr	r2, [pc, #628]	; 56b54c <_ZN9Character6UpdateEi+0x53c>
  56b2d4:	e1a00004 	mov	r0, r4
  56b2d8:	e5943504 	ldr	r3, [r4, #1284]
  56b2dc:	e3a0e000 	mov	lr, #0	; 0x0
  56b2e0:	e594150c 	ldr	r1, [r4, #1292]
  56b2e4:	e796c002 	ldr	ip, [r6, r2]
  56b2e8:	e5942508 	ldr	r2, [r4, #1288]
  56b2ec:	e88d5000 	stm	sp, {ip, lr}
  56b2f0:	eb002fe2 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  56b2f4:	e594350c 	ldr	r3, [r4, #1292]
  56b2f8:	e3530059 	cmp	r3, #89	; 0x59
  56b2fc:	0a0002d8 	beq	56be64 <_ZN9Character6UpdateEi+0xe54>
  56b300:	e5d4397c 	ldrb	r3, [r4, #2428]
  56b304:	e3530000 	cmp	r3, #0	; 0x0
  56b308:	1a000185 	bne	56b924 <_ZN9Character6UpdateEi+0x914>
  56b30c:	e5d4366a 	ldrb	r3, [r4, #1642]
  56b310:	e3530000 	cmp	r3, #0	; 0x0
  56b314:	1a000008 	bne	56b33c <_ZN9Character6UpdateEi+0x32c>
  56b318:	e2843d1b 	add	r3, r4, #1728	; 0x6c0
  56b31c:	eddf7a8d 	flds	s15, [pc, #564]
  56b320:	e2833008 	add	r3, r3, #8	; 0x8
  56b324:	ed937a00 	flds	s14, [r3]
  56b328:	eeb47ae7 	fcmpes	s14, s15
  56b32c:	eef1fa10 	fmstat
  56b330:	9e173a90 	fmrsls	r3, s15
  56b334:	958436c4 	strls	r3, [r4, #1732]
  56b338:	958436c0 	strls	r3, [r4, #1728]
  56b33c:	e5943778 	ldr	r3, [r4, #1912]
  56b340:	e3530000 	cmp	r3, #0	; 0x0
  56b344:	1a00013f 	bne	56b848 <_ZN9Character6UpdateEi+0x838>
  56b348:	e5d43555 	ldrb	r3, [r4, #1365]
  56b34c:	e3530000 	cmp	r3, #0	; 0x0
  56b350:	0a000002 	beq	56b360 <_ZN9Character6UpdateEi+0x350>
  56b354:	e5d43554 	ldrb	r3, [r4, #1364]
  56b358:	e3530000 	cmp	r3, #0	; 0x0
  56b35c:	1a000226 	bne	56bbfc <_ZN9Character6UpdateEi+0xbec>
  56b360:	e5943000 	ldr	r3, [r4]
  56b364:	e1a00004 	mov	r0, r4
  56b368:	e1a0e00f 	mov	lr, pc
  56b36c:	e593f130 	ldr	pc, [r3, #304]
  56b370:	e5943aa0 	ldr	r3, [r4, #2720]
  56b374:	e3730001 	cmn	r3, #1	; 0x1
  56b378:	0a000001 	beq	56b384 <_ZN9Character6UpdateEi+0x374>
  56b37c:	e1a00004 	mov	r0, r4
  56b380:	eb006329 	bl	58402c <_ZN9Character22updateRandomAnimationsEv>
  56b384:	e1a00004 	mov	r0, r4
  56b388:	ebfffe5d 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  56b38c:	e3500000 	cmp	r0, #0	; 0x0
  56b390:	0a000047 	beq	56b4b4 <_ZN9Character6UpdateEi+0x4a4>
  56b394:	e284006c 	add	r0, r4, #108	; 0x6c
  56b398:	e1a01005 	mov	r1, r5
  56b39c:	ebfd8b4a 	bl	4ce0cc <_ZN17CharacterAnimator15updateAnimationEi>
  56b3a0:	e5943000 	ldr	r3, [r4]
  56b3a4:	e1a01005 	mov	r1, r5
  56b3a8:	e1a00004 	mov	r0, r4
  56b3ac:	e1a0e00f 	mov	lr, pc
  56b3b0:	e593f128 	ldr	pc, [r3, #296]
  56b3b4:	e5d43623 	ldrb	r3, [r4, #1571]
  56b3b8:	e3530000 	cmp	r3, #0	; 0x0
  56b3bc:	1a000002 	bne	56b3cc <_ZN9Character6UpdateEi+0x3bc>
  56b3c0:	e5d43624 	ldrb	r3, [r4, #1572]
  56b3c4:	e3530000 	cmp	r3, #0	; 0x0
  56b3c8:	0a000063 	beq	56b55c <_ZN9Character6UpdateEi+0x54c>
  56b3cc:	e5d43738 	ldrb	r3, [r4, #1848]
  56b3d0:	e3530000 	cmp	r3, #0	; 0x0
  56b3d4:	1a0000b8 	bne	56b6bc <_ZN9Character6UpdateEi+0x6ac>
  56b3d8:	e2841e97 	add	r1, r4, #2416	; 0x970
  56b3dc:	e2840e5d 	add	r0, r4, #1488	; 0x5d0
  56b3e0:	e281100e 	add	r1, r1, #14	; 0xe
  56b3e4:	e1a02004 	mov	r2, r4
  56b3e8:	eb005496 	bl	580648 <_ZN9Character16SprintManagement6UpdateERbPS_>
  56b3ec:	e5d43630 	ldrb	r3, [r4, #1584]
  56b3f0:	e3530000 	cmp	r3, #0	; 0x0
  56b3f4:	1a0000c4 	bne	56b70c <_ZN9Character6UpdateEi+0x6fc>
  56b3f8:	e5943024 	ldr	r3, [r4, #36]
  56b3fc:	e1a00003 	mov	r0, r3
  56b400:	e5933000 	ldr	r3, [r3]
  56b404:	e1a0e00f 	mov	lr, pc
  56b408:	e593f094 	ldr	pc, [r3, #148]
  56b40c:	edd07a01 	flds	s15, [r0, #4]
  56b410:	ee677aa7 	fmuls	s15, s15, s15
  56b414:	edd06a00 	flds	s13, [r0]
  56b418:	ed907a02 	flds	s14, [r0, #8]
  56b41c:	ee467aa6 	fmacs	s15, s13, s13
  56b420:	ee477a07 	fmacs	s15, s14, s14
  56b424:	ed9f7a44 	flds	s14, [pc, #272]
  56b428:	eef47ac7 	fcmpes	s15, s14
  56b42c:	eef1fa10 	fmstat
  56b430:	4a000003 	bmi	56b444 <_ZN9Character6UpdateEi+0x434>
  56b434:	ed9f7a41 	flds	s14, [pc, #260]
  56b438:	eef47ac7 	fcmpes	s15, s14
  56b43c:	eef1fa10 	fmstat
  56b440:	da000014 	ble	56b498 <_ZN9Character6UpdateEi+0x488>
  56b444:	eeb78a00 	fconsts	s16, #112
  56b448:	e5943024 	ldr	r3, [r4, #36]
  56b44c:	e28d1040 	add	r1, sp, #64	; 0x40
  56b450:	e1a00003 	mov	r0, r3
  56b454:	e5933000 	ldr	r3, [r3]
  56b458:	e5933098 	ldr	r3, [r3, #152]
  56b45c:	ed8d8a10 	fsts	s16, [sp, #64]
  56b460:	ed8d8a11 	fsts	s16, [sp, #68]
  56b464:	ed8d8a12 	fsts	s16, [sp, #72]
  56b468:	e12fff33 	blx	r3
  56b46c:	e5943024 	ldr	r3, [r4, #36]
  56b470:	eddf7a38 	flds	s15, [pc, #224]
  56b474:	e28d1020 	add	r1, sp, #32	; 0x20
  56b478:	e1a00003 	mov	r0, r3
  56b47c:	e5933000 	ldr	r3, [r3]
  56b480:	e59330a0 	ldr	r3, [r3, #160]
  56b484:	edcd7a0a 	fsts	s15, [sp, #40]
  56b488:	ed8d8a0b 	fsts	s16, [sp, #44]
  56b48c:	edcd7a08 	fsts	s15, [sp, #32]
  56b490:	edcd7a09 	fsts	s15, [sp, #36]
  56b494:	e12fff33 	blx	r3
  56b498:	e1a00004 	mov	r0, r4
  56b49c:	e5943000 	ldr	r3, [r4]
  56b4a0:	e1a0e00f 	mov	lr, pc
  56b4a4:	e593f168 	ldr	pc, [r3, #360]
  56b4a8:	e28dd0ec 	add	sp, sp, #236	; 0xec
  56b4ac:	ecbd8b04 	vldmia	sp!, {d8-d9}
  56b4b0:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  56b4b4:	e30038b8 	movw	r3, #2232	; 0x8b8
  56b4b8:	e3a00b01 	mov	r0, #1024	; 0x400
  56b4bc:	e3a01000 	mov	r1, #0	; 0x0
  56b4c0:	e18460d3 	ldrd	r6, [r4, r3]
  56b4c4:	e0062000 	and	r2, r6, r0
  56b4c8:	e0073001 	and	r3, r7, r1
  56b4cc:	e3520b01 	cmp	r2, #1024	; 0x400
  56b4d0:	1affffaf 	bne	56b394 <_ZN9Character6UpdateEi+0x384>
  56b4d4:	e3530000 	cmp	r3, #0	; 0x0
  56b4d8:	0affffb0 	beq	56b3a0 <_ZN9Character6UpdateEi+0x390>
  56b4dc:	eaffffac 	b	56b394 <_ZN9Character6UpdateEi+0x384>
  56b4e0:	e3530001 	cmp	r3, #1	; 0x1
  56b4e4:	1e173a90 	fmrsne	r3, s15
  56b4e8:	158436ac 	strne	r3, [r4, #1708]
  56b4ec:	eaffff55 	b	56b248 <_ZN9Character6UpdateEi+0x238>
  56b4f0:	e594390c 	ldr	r3, [r4, #2316]
  56b4f4:	e1a00004 	mov	r0, r4
  56b4f8:	e5942908 	ldr	r2, [r4, #2312]
  56b4fc:	e0853003 	add	r3, r5, r3
  56b500:	e584390c 	str	r3, [r4, #2316]
  56b504:	e3530e7d 	cmp	r3, #2000	; 0x7d0
  56b508:	e0823005 	add	r3, r2, r5
  56b50c:	e5843908 	str	r3, [r4, #2312]
  56b510:	23a03001 	movcs	r3, #1	; 0x1
  56b514:	25c43af1 	strbcs	r3, [r4, #2801]
  56b518:	ebfffdf9 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  56b51c:	e5943908 	ldr	r3, [r4, #2312]
  56b520:	e3530e7d 	cmp	r3, #2000	; 0x7d0
  56b524:	23a03000 	movcs	r3, #0	; 0x0
  56b528:	2584390c 	strcs	r3, [r4, #2316]
  56b52c:	25843908 	strcs	r3, [r4, #2312]
  56b530:	23a03001 	movcs	r3, #1	; 0x1
  56b534:	25c4377f 	strbcs	r3, [r4, #1919]
  56b538:	eafffee3 	b	56b0cc <_ZN9Character6UpdateEi+0xbc>
  56b53c:	4039999a 	.word	0x4039999a
  56b540:	40466666 	.word	0x40466666
  56b544:	0091a478 	.word	0x0091a478
  56b548:	000028f8 	.word	0x000028f8
  56b54c:	00002340 	.word	0x00002340
  56b550:	00000d30 	.word	0x00000d30
  56b554:	00003600 	.word	0x00003600
  56b558:	00000000 	.word	0x00000000
  56b55c:	e5d4377c 	ldrb	r3, [r4, #1916]
  56b560:	e3530000 	cmp	r3, #0	; 0x0
  56b564:	1affff98 	bne	56b3cc <_ZN9Character6UpdateEi+0x3bc>
  56b568:	e5d4377e 	ldrb	r3, [r4, #1918]
  56b56c:	e3530000 	cmp	r3, #0	; 0x0
  56b570:	1affff95 	bne	56b3cc <_ZN9Character6UpdateEi+0x3bc>
  56b574:	e5d4377d 	ldrb	r3, [r4, #1917]
  56b578:	e3530000 	cmp	r3, #0	; 0x0
  56b57c:	1affff92 	bne	56b3cc <_ZN9Character6UpdateEi+0x3bc>
  56b580:	e5943884 	ldr	r3, [r4, #2180]
  56b584:	e3530000 	cmp	r3, #0	; 0x0
  56b588:	0a000007 	beq	56b5ac <_ZN9Character6UpdateEi+0x59c>
  56b58c:	e30038b8 	movw	r3, #2232	; 0x8b8
  56b590:	e3a00c01 	mov	r0, #256	; 0x100
  56b594:	e3a01000 	mov	r1, #0	; 0x0
  56b598:	e18460d3 	ldrd	r6, [r4, r3]
  56b59c:	e0062000 	and	r2, r6, r0
  56b5a0:	e0073001 	and	r3, r7, r1
  56b5a4:	e3520c01 	cmp	r2, #256	; 0x100
  56b5a8:	0a0002ea 	beq	56c158 <_ZN9Character6UpdateEi+0x1148>
  56b5ac:	e5d439b0 	ldrb	r3, [r4, #2480]
  56b5b0:	e3530000 	cmp	r3, #0	; 0x0
  56b5b4:	0a000037 	beq	56b698 <_ZN9Character6UpdateEi+0x688>
  56b5b8:	e5d439b2 	ldrb	r3, [r4, #2482]
  56b5bc:	e3530000 	cmp	r3, #0	; 0x0
  56b5c0:	0a000254 	beq	56bf18 <_ZN9Character6UpdateEi+0xf08>
  56b5c4:	e5943000 	ldr	r3, [r4]
  56b5c8:	e28d0064 	add	r0, sp, #100	; 0x64
  56b5cc:	e1a01004 	mov	r1, r4
  56b5d0:	e1a0e00f 	mov	lr, pc
  56b5d4:	e593f06c 	ldr	pc, [r3, #108]
  56b5d8:	e2843e9a 	add	r3, r4, #2464	; 0x9a0
  56b5dc:	e2833004 	add	r3, r3, #4	; 0x4
  56b5e0:	ed937a00 	flds	s14, [r3]
  56b5e4:	e2843e9a 	add	r3, r4, #2464	; 0x9a0
  56b5e8:	eddd7a19 	flds	s15, [sp, #100]
  56b5ec:	e2833008 	add	r3, r3, #8	; 0x8
  56b5f0:	ee377a67 	fsubs	s14, s14, s15
  56b5f4:	edd36a00 	flds	s13, [r3]
  56b5f8:	eddd7a1a 	flds	s15, [sp, #104]
  56b5fc:	ee767ae7 	fsubs	s15, s13, s15
  56b600:	ed8d7a1c 	fsts	s14, [sp, #112]
  56b604:	edcd7a1d 	fsts	s15, [sp, #116]
  56b608:	ed5f7a2e 	flds	s15, [pc, #-184]
  56b60c:	edcd7a15 	fsts	s15, [sp, #84]
  56b610:	edcd7a1e 	fsts	s15, [sp, #120]
  56b614:	edcd7a0c 	fsts	s15, [sp, #48]
  56b618:	edcd7a0d 	fsts	s15, [sp, #52]
  56b61c:	edcd7a0e 	fsts	s15, [sp, #56]
  56b620:	edcd7a13 	fsts	s15, [sp, #76]
  56b624:	eef77a00 	fconsts	s15, #112
  56b628:	e28d5030 	add	r5, sp, #48	; 0x30
  56b62c:	e28d104c 	add	r1, sp, #76	; 0x4c
  56b630:	e1a00005 	mov	r0, r5
  56b634:	e28d2070 	add	r2, sp, #112	; 0x70
  56b638:	edcd7a0f 	fsts	s15, [sp, #60]
  56b63c:	eeff7a00 	fconsts	s15, #240
  56b640:	edcd7a14 	fsts	s15, [sp, #80]
  56b644:	ebf87740 	bl	38934c <_ZN6glitch4core10quaternion14rotationFromToERKNS0_8vector3dIfEES5_>
  56b648:	eddd6a0d 	flds	s13, [sp, #52]
  56b64c:	ee667aa6 	fmuls	s15, s13, s13
  56b650:	ed9d6a0c 	flds	s12, [sp, #48]
  56b654:	ed9d7a0e 	flds	s14, [sp, #56]
  56b658:	eddd5a0f 	flds	s11, [sp, #60]
  56b65c:	ee467a06 	fmacs	s15, s12, s12
  56b660:	ee477a07 	fmacs	s15, s14, s14
  56b664:	ee457aa5 	fmacs	s15, s11, s11
  56b668:	eef57a40 	fcmpzs	s15
  56b66c:	eef1fa10 	fmstat
  56b670:	1a00023a 	bne	56bf60 <_ZN9Character6UpdateEi+0xf50>
  56b674:	e5943024 	ldr	r3, [r4, #36]
  56b678:	e1a01005 	mov	r1, r5
  56b67c:	e1a00003 	mov	r0, r3
  56b680:	e5933000 	ldr	r3, [r3]
  56b684:	e1a0e00f 	mov	lr, pc
  56b688:	e593f0a0 	ldr	pc, [r3, #160]
  56b68c:	e5940024 	ldr	r0, [r4, #36]
  56b690:	e3a01000 	mov	r1, #0	; 0x0
  56b694:	eb04b599 	bl	698d00 <_ZN6glitch5scene10ISceneNode22updateAbsolutePositionEb>
  56b698:	e1a00004 	mov	r0, r4
  56b69c:	eb003211 	bl	577ee8 <_ZN9Character9updateAimEv>
  56b6a0:	e5d439b0 	ldrb	r3, [r4, #2480]
  56b6a4:	e3530000 	cmp	r3, #0	; 0x0
  56b6a8:	13a03000 	movne	r3, #0	; 0x0
  56b6ac:	15c439b0 	strbne	r3, [r4, #2480]
  56b6b0:	e5d43738 	ldrb	r3, [r4, #1848]
  56b6b4:	e3530000 	cmp	r3, #0	; 0x0
  56b6b8:	0affff46 	beq	56b3d8 <_ZN9Character6UpdateEi+0x3c8>
  56b6bc:	e5943000 	ldr	r3, [r4]
  56b6c0:	e1a00004 	mov	r0, r4
  56b6c4:	e1a0e00f 	mov	lr, pc
  56b6c8:	e593f144 	ldr	pc, [r3, #324]
  56b6cc:	e3500000 	cmp	r0, #0	; 0x0
  56b6d0:	0affff40 	beq	56b3d8 <_ZN9Character6UpdateEi+0x3c8>
  56b6d4:	e3a01001 	mov	r1, #1	; 0x1
  56b6d8:	e1a00004 	mov	r0, r4
  56b6dc:	eb0004f6 	bl	56cabc <_ZNK9Character14canMoveInCoverEb>
  56b6e0:	e3a01000 	mov	r1, #0	; 0x0
  56b6e4:	e1a00004 	mov	r0, r4
  56b6e8:	eb0004f3 	bl	56cabc <_ZNK9Character14canMoveInCoverEb>
  56b6ec:	e2841e97 	add	r1, r4, #2416	; 0x970
  56b6f0:	e2840e5d 	add	r0, r4, #1488	; 0x5d0
  56b6f4:	e281100e 	add	r1, r1, #14	; 0xe
  56b6f8:	e1a02004 	mov	r2, r4
  56b6fc:	eb0053d1 	bl	580648 <_ZN9Character16SprintManagement6UpdateERbPS_>
  56b700:	e5d43630 	ldrb	r3, [r4, #1584]
  56b704:	e3530000 	cmp	r3, #0	; 0x0
  56b708:	0affff3a 	beq	56b3f8 <_ZN9Character6UpdateEi+0x3e8>
  56b70c:	e1a00004 	mov	r0, r4
  56b710:	eb000dbd 	bl	56ee0c <_ZN9Character10updateMassEv>
  56b714:	e3a03000 	mov	r3, #0	; 0x0
  56b718:	e5c43630 	strb	r3, [r4, #1584]
  56b71c:	eaffff35 	b	56b3f8 <_ZN9Character6UpdateEi+0x3e8>
  56b720:	e1a00004 	mov	r0, r4
  56b724:	ebfffd76 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  56b728:	e3500000 	cmp	r0, #0	; 0x0
  56b72c:	0a000002 	beq	56b73c <_ZN9Character6UpdateEi+0x72c>
  56b730:	e5d43ab8 	ldrb	r3, [r4, #2744]
  56b734:	e3530000 	cmp	r3, #0	; 0x0
  56b738:	1a0001d1 	bne	56be84 <_ZN9Character6UpdateEi+0xe74>
  56b73c:	e1a00004 	mov	r0, r4
  56b740:	eb00394f 	bl	579c84 <_ZNK9Character14isReadyToShootEv>
  56b744:	e3500000 	cmp	r0, #0	; 0x0
  56b748:	0a00000c 	beq	56b780 <_ZN9Character6UpdateEi+0x770>
  56b74c:	e5d43623 	ldrb	r3, [r4, #1571]
  56b750:	e3530000 	cmp	r3, #0	; 0x0
  56b754:	1a000009 	bne	56b780 <_ZN9Character6UpdateEi+0x770>
  56b758:	e5d43554 	ldrb	r3, [r4, #1364]
  56b75c:	e3530000 	cmp	r3, #0	; 0x0
  56b760:	1a000271 	bne	56c12c <_ZN9Character6UpdateEi+0x111c>
  56b764:	e5943000 	ldr	r3, [r4]
  56b768:	e1a00004 	mov	r0, r4
  56b76c:	e1a0e00f 	mov	lr, pc
  56b770:	e593f164 	ldr	pc, [r3, #356]
  56b774:	e1a01000 	mov	r1, r0
  56b778:	e1a00004 	mov	r0, r4
  56b77c:	eb003942 	bl	579c8c <_ZN9Character5shootEP6Weapon>
  56b780:	e5d43a07 	ldrb	r3, [r4, #2567]
  56b784:	e3530000 	cmp	r3, #0	; 0x0
  56b788:	1afffe7d 	bne	56b184 <_ZN9Character6UpdateEi+0x174>
  56b78c:	e5d43aac 	ldrb	r3, [r4, #2732]
  56b790:	e3530000 	cmp	r3, #0	; 0x0
  56b794:	1afffe7a 	bne	56b184 <_ZN9Character6UpdateEi+0x174>
  56b798:	e5d43aad 	ldrb	r3, [r4, #2733]
  56b79c:	e3530000 	cmp	r3, #0	; 0x0
  56b7a0:	1afffe77 	bne	56b184 <_ZN9Character6UpdateEi+0x174>
  56b7a4:	e1a00004 	mov	r0, r4
  56b7a8:	eb0037e6 	bl	579748 <_ZN9Character12stopShootingEv>
  56b7ac:	eafffe74 	b	56b184 <_ZN9Character6UpdateEi+0x174>
  56b7b0:	e3530000 	cmp	r3, #0	; 0x0
  56b7b4:	1afffe7d 	bne	56b1b0 <_ZN9Character6UpdateEi+0x1a0>
  56b7b8:	e3a08502 	mov	r8, #8388608	; 0x800000
  56b7bc:	e3a09000 	mov	r9, #0	; 0x0
  56b7c0:	e0002008 	and	r2, r0, r8
  56b7c4:	e0013009 	and	r3, r1, r9
  56b7c8:	e3520502 	cmp	r2, #8388608	; 0x800000
  56b7cc:	1afffe77 	bne	56b1b0 <_ZN9Character6UpdateEi+0x1a0>
  56b7d0:	e3530000 	cmp	r3, #0	; 0x0
  56b7d4:	1afffe75 	bne	56b1b0 <_ZN9Character6UpdateEi+0x1a0>
  56b7d8:	eafffe8a 	b	56b208 <_ZN9Character6UpdateEi+0x1f8>
  56b7dc:	e5940848 	ldr	r0, [r4, #2120]
  56b7e0:	e1a01005 	mov	r1, r5
  56b7e4:	ebfb8a9f 	bl	44e268 <_ZN12AIController6updateEi>
  56b7e8:	e3a03000 	mov	r3, #0	; 0x0
  56b7ec:	e5c43900 	strb	r3, [r4, #2304]
  56b7f0:	eafffe99 	b	56b25c <_ZN9Character6UpdateEi+0x24c>
  56b7f4:	e5943000 	ldr	r3, [r4]
  56b7f8:	e1a00004 	mov	r0, r4
  56b7fc:	e1a0e00f 	mov	lr, pc
  56b800:	e593f144 	ldr	pc, [r3, #324]
  56b804:	e3500000 	cmp	r0, #0	; 0x0
  56b808:	0afffe17 	beq	56b06c <_ZN9Character6UpdateEi+0x5c>
  56b80c:	e1a01007 	mov	r1, r7
  56b810:	e1a00004 	mov	r0, r4
  56b814:	eb009fc0 	bl	59371c <_ZN9Character13setCoverStateEb>
  56b818:	eafffe13 	b	56b06c <_ZN9Character6UpdateEi+0x5c>
  56b81c:	e3530000 	cmp	r3, #0	; 0x0
  56b820:	1afffe95 	bne	56b27c <_ZN9Character6UpdateEi+0x26c>
  56b824:	e3a08502 	mov	r8, #8388608	; 0x800000
  56b828:	e3a09000 	mov	r9, #0	; 0x0
  56b82c:	e0002008 	and	r2, r0, r8
  56b830:	e0013009 	and	r3, r1, r9
  56b834:	e3520502 	cmp	r2, #8388608	; 0x800000
  56b838:	1afffe8f 	bne	56b27c <_ZN9Character6UpdateEi+0x26c>
  56b83c:	e3530000 	cmp	r3, #0	; 0x0
  56b840:	0584376c 	streq	r3, [r4, #1900]
  56b844:	eafffe8c 	b	56b27c <_ZN9Character6UpdateEi+0x26c>
  56b848:	e284606c 	add	r6, r4, #108	; 0x6c
  56b84c:	e3a01045 	mov	r1, #69	; 0x45
  56b850:	e1a00006 	mov	r0, r6
  56b854:	ebfd86c9 	bl	4cd380 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  56b858:	e3500000 	cmp	r0, #0	; 0x0
  56b85c:	1afffeb9 	bne	56b348 <_ZN9Character6UpdateEi+0x338>
  56b860:	e1a00006 	mov	r0, r6
  56b864:	e3a0106d 	mov	r1, #109	; 0x6d
  56b868:	ebfd86c4 	bl	4cd380 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  56b86c:	e3500000 	cmp	r0, #0	; 0x0
  56b870:	1afffeb4 	bne	56b348 <_ZN9Character6UpdateEi+0x338>
  56b874:	e1a00006 	mov	r0, r6
  56b878:	e3a0106e 	mov	r1, #110	; 0x6e
  56b87c:	ebfd86bf 	bl	4cd380 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  56b880:	e3500000 	cmp	r0, #0	; 0x0
  56b884:	1afffeaf 	bne	56b348 <_ZN9Character6UpdateEi+0x338>
  56b888:	e1a00006 	mov	r0, r6
  56b88c:	e3a01064 	mov	r1, #100	; 0x64
  56b890:	ebfd86ba 	bl	4cd380 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  56b894:	e3500000 	cmp	r0, #0	; 0x0
  56b898:	1afffeaa 	bne	56b348 <_ZN9Character6UpdateEi+0x338>
  56b89c:	e1a00006 	mov	r0, r6
  56b8a0:	e3a01069 	mov	r1, #105	; 0x69
  56b8a4:	ebfd86b5 	bl	4cd380 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  56b8a8:	e3500000 	cmp	r0, #0	; 0x0
  56b8ac:	1afffea5 	bne	56b348 <_ZN9Character6UpdateEi+0x338>
  56b8b0:	e1a00006 	mov	r0, r6
  56b8b4:	e3a01068 	mov	r1, #104	; 0x68
  56b8b8:	ebfd86b0 	bl	4cd380 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  56b8bc:	e3500000 	cmp	r0, #0	; 0x0
  56b8c0:	1afffea0 	bne	56b348 <_ZN9Character6UpdateEi+0x338>
  56b8c4:	e1a00006 	mov	r0, r6
  56b8c8:	e3a01066 	mov	r1, #102	; 0x66
  56b8cc:	ebfd86ab 	bl	4cd380 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  56b8d0:	e3500000 	cmp	r0, #0	; 0x0
  56b8d4:	1afffe9b 	bne	56b348 <_ZN9Character6UpdateEi+0x338>
  56b8d8:	e1a00006 	mov	r0, r6
  56b8dc:	e3a01067 	mov	r1, #103	; 0x67
  56b8e0:	ebfd86a6 	bl	4cd380 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  56b8e4:	e3500000 	cmp	r0, #0	; 0x0
  56b8e8:	1afffe96 	bne	56b348 <_ZN9Character6UpdateEi+0x338>
  56b8ec:	e1a00006 	mov	r0, r6
  56b8f0:	e3a01065 	mov	r1, #101	; 0x65
  56b8f4:	ebfd86a1 	bl	4cd380 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  56b8f8:	e3500000 	cmp	r0, #0	; 0x0
  56b8fc:	1afffe91 	bne	56b348 <_ZN9Character6UpdateEi+0x338>
  56b900:	e1a00006 	mov	r0, r6
  56b904:	e3a010b5 	mov	r1, #181	; 0xb5
  56b908:	ebfd869c 	bl	4cd380 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  56b90c:	e3500000 	cmp	r0, #0	; 0x0
  56b910:	0d5f7af0 	fldseq	s15, [pc, #-960]
  56b914:	05840778 	streq	r0, [r4, #1912]
  56b918:	0e173a90 	fmrseq	r3, s15
  56b91c:	058436bc 	streq	r3, [r4, #1724]
  56b920:	eafffe88 	b	56b348 <_ZN9Character6UpdateEi+0x338>
  56b924:	e5943000 	ldr	r3, [r4]
  56b928:	e1a00004 	mov	r0, r4
  56b92c:	e1a0e00f 	mov	lr, pc
  56b930:	e593f098 	ldr	pc, [r3, #152]
  56b934:	e3500000 	cmp	r0, #0	; 0x0
  56b938:	1afffe73 	bne	56b30c <_ZN9Character6UpdateEi+0x2fc>
  56b93c:	e30038b8 	movw	r3, #2232	; 0x8b8
  56b940:	e3a08a02 	mov	r8, #8192	; 0x2000
  56b944:	e3a09000 	mov	r9, #0	; 0x0
  56b948:	e18400d3 	ldrd	r0, [r4, r3]
  56b94c:	e0002008 	and	r2, r0, r8
  56b950:	e0013009 	and	r3, r1, r9
  56b954:	e3520a02 	cmp	r2, #8192	; 0x2000
  56b958:	0a0001d9 	beq	56c0c4 <_ZN9Character6UpdateEi+0x10b4>
  56b95c:	e5943884 	ldr	r3, [r4, #2180]
  56b960:	e3530000 	cmp	r3, #0	; 0x0
  56b964:	0a000007 	beq	56b988 <_ZN9Character6UpdateEi+0x978>
  56b968:	e30038b8 	movw	r3, #2232	; 0x8b8
  56b96c:	e3a02c01 	mov	r2, #256	; 0x100
  56b970:	e18480d3 	ldrd	r8, [r4, r3]
  56b974:	e3a03000 	mov	r3, #0	; 0x0
  56b978:	e0080002 	and	r0, r8, r2
  56b97c:	e0091003 	and	r1, r9, r3
  56b980:	e3500c01 	cmp	r0, #256	; 0x100
  56b984:	0a00012e 	beq	56be44 <_ZN9Character6UpdateEi+0xe34>
  56b988:	e2843e96 	add	r3, r4, #2400	; 0x960
  56b98c:	e5942978 	ldr	r2, [r4, #2424]
  56b990:	e283300c 	add	r3, r3, #12	; 0xc
  56b994:	e1a00004 	mov	r0, r4
  56b998:	edd36a00 	flds	s13, [r3]
  56b99c:	e28d107c 	add	r1, sp, #124	; 0x7c
  56b9a0:	e2843e97 	add	r3, r4, #2416	; 0x970
  56b9a4:	ed937a00 	flds	s14, [r3]
  56b9a8:	e2843e97 	add	r3, r4, #2416	; 0x970
  56b9ac:	e2833004 	add	r3, r3, #4	; 0x4
  56b9b0:	edd37a00 	flds	s15, [r3]
  56b9b4:	edcd6a1f 	fsts	s13, [sp, #124]
  56b9b8:	ed8d7a20 	fsts	s14, [sp, #128]
  56b9bc:	edcd7a21 	fsts	s15, [sp, #132]
  56b9c0:	eb0013ec 	bl	570978 <_ZN9Character10turnTowardEN6glitch4core8vector3dIfEEf>
  56b9c4:	e3500000 	cmp	r0, #0	; 0x0
  56b9c8:	0afffe4f 	beq	56b30c <_ZN9Character6UpdateEi+0x2fc>
  56b9cc:	e51fc488 	ldr	ip, [pc, #-1160]	; 56b54c <_ZN9Character6UpdateEi+0x53c>
  56b9d0:	e3a07000 	mov	r7, #0	; 0x0
  56b9d4:	e1a00004 	mov	r0, r4
  56b9d8:	e3a0104f 	mov	r1, #79	; 0x4f
  56b9dc:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  56b9e0:	e3a0307d 	mov	r3, #125	; 0x7d
  56b9e4:	e796c00c 	ldr	ip, [r6, ip]
  56b9e8:	e58d7004 	str	r7, [sp, #4]
  56b9ec:	e58dc000 	str	ip, [sp]
  56b9f0:	eb002e22 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  56b9f4:	e1a00004 	mov	r0, r4
  56b9f8:	e1a01007 	mov	r1, r7
  56b9fc:	eb001449 	bl	570b28 <_ZN9Character12resetTurningEb>
  56ba00:	eafffe41 	b	56b30c <_ZN9Character6UpdateEi+0x2fc>
  56ba04:	e30038b8 	movw	r3, #2232	; 0x8b8
  56ba08:	e3a08a02 	mov	r8, #8192	; 0x2000
  56ba0c:	e3a09000 	mov	r9, #0	; 0x0
  56ba10:	e18320d4 	ldrd	r2, [r3, r4]
  56ba14:	e0020008 	and	r0, r2, r8
  56ba18:	e0031009 	and	r1, r3, r9
  56ba1c:	e3500a02 	cmp	r0, #8192	; 0x2000
  56ba20:	0a000080 	beq	56bc28 <_ZN9Character6UpdateEi+0xc18>
  56ba24:	e3a08a01 	mov	r8, #4096	; 0x1000
  56ba28:	e3a09000 	mov	r9, #0	; 0x0
  56ba2c:	e0020008 	and	r0, r2, r8
  56ba30:	e0031009 	and	r1, r3, r9
  56ba34:	e3500a01 	cmp	r0, #4096	; 0x1000
  56ba38:	0a000106 	beq	56be58 <_ZN9Character6UpdateEi+0xe48>
  56ba3c:	e5943494 	ldr	r3, [r4, #1172]
  56ba40:	e2433046 	sub	r3, r3, #70	; 0x46
  56ba44:	e3530001 	cmp	r3, #1	; 0x1
  56ba48:	9a00016b 	bls	56bffc <_ZN9Character6UpdateEi+0xfec>
  56ba4c:	e51f3504 	ldr	r3, [pc, #-1284]	; 56b550 <_ZN9Character6UpdateEi+0x540>
  56ba50:	e5940848 	ldr	r0, [r4, #2120]
  56ba54:	e7963003 	ldr	r3, [r6, r3]
  56ba58:	e5931000 	ldr	r1, [r3]
  56ba5c:	ebfb8b0e 	bl	44e69c <_ZN12AIController11setBehaviorEPK8Behavior>
  56ba60:	eafffd7e 	b	56b060 <_ZN9Character6UpdateEi+0x50>
  56ba64:	e3530000 	cmp	r3, #0	; 0x0
  56ba68:	1afffdbf 	bne	56b16c <_ZN9Character6UpdateEi+0x15c>
  56ba6c:	e5943000 	ldr	r3, [r4]
  56ba70:	e1a00004 	mov	r0, r4
  56ba74:	e1a0e00f 	mov	lr, pc
  56ba78:	e593f164 	ldr	pc, [r3, #356]
  56ba7c:	e3500000 	cmp	r0, #0	; 0x0
  56ba80:	0a00000b 	beq	56bab4 <_ZN9Character6UpdateEi+0xaa4>
  56ba84:	ebf894e6 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  56ba88:	e5943000 	ldr	r3, [r4]
  56ba8c:	e1a07000 	mov	r7, r0
  56ba90:	e1a00004 	mov	r0, r4
  56ba94:	e1a0e00f 	mov	lr, pc
  56ba98:	e593f164 	ldr	pc, [r3, #356]
  56ba9c:	e1a01004 	mov	r1, r4
  56baa0:	e1a02000 	mov	r2, r0
  56baa4:	e1a00007 	mov	r0, r7
  56baa8:	ebfb8388 	bl	44c8d0 <_ZN13WeaponManager14isWeaponUsableER9CharacterP6Weapon>
  56baac:	e3500000 	cmp	r0, #0	; 0x0
  56bab0:	1a00005f 	bne	56bc34 <_ZN9Character6UpdateEi+0xc24>
  56bab4:	e5940884 	ldr	r0, [r4, #2180]
  56bab8:	e51f256c 	ldr	r2, [pc, #-1388]	; 56b554 <_ZN9Character6UpdateEi+0x544>
  56babc:	e5903050 	ldr	r3, [r0, #80]
  56bac0:	e7962002 	ldr	r2, [r6, r2]
  56bac4:	e1a01303 	lsl	r1, r3, #6
  56bac8:	e5922010 	ldr	r2, [r2, #16]
  56bacc:	e0413183 	sub	r3, r1, r3, lsl #3
  56bad0:	e0823003 	add	r3, r2, r3
  56bad4:	e5933010 	ldr	r3, [r3, #16]
  56bad8:	e3530006 	cmp	r3, #6	; 0x6
  56badc:	1afffda2 	bne	56b16c <_ZN9Character6UpdateEi+0x15c>
  56bae0:	e3a01000 	mov	r1, #0	; 0x0
  56bae4:	eb02f5db 	bl	629258 <_ZN7Vehicle8getWheelEi>
  56bae8:	e3a01001 	mov	r1, #1	; 0x1
  56baec:	ed908a09 	flds	s16, [r0, #36]
  56baf0:	e5940884 	ldr	r0, [r4, #2180]
  56baf4:	eb02f5d7 	bl	629258 <_ZN7Vehicle8getWheelEi>
  56baf8:	eddf7adc 	flds	s15, [pc, #880]
  56bafc:	eeb48ae7 	fcmpes	s16, s15
  56bb00:	eef1fa10 	fmstat
  56bb04:	ed907a09 	flds	s14, [r0, #36]
  56bb08:	ca000165 	bgt	56c0a4 <_ZN9Character6UpdateEi+0x1094>
  56bb0c:	eeb47ae7 	fcmpes	s14, s15
  56bb10:	eef1fa10 	fmstat
  56bb14:	ca000162 	bgt	56c0a4 <_ZN9Character6UpdateEi+0x1094>
  56bb18:	e30038b8 	movw	r3, #2232	; 0x8b8
  56bb1c:	e3e08040 	mvn	r8, #64	; 0x40
  56bb20:	e3e09000 	mvn	r9, #0	; 0x0
  56bb24:	e184a0d3 	ldrd	sl, [r4, r3]
  56bb28:	e00a0008 	and	r0, sl, r8
  56bb2c:	e00b1009 	and	r1, fp, r9
  56bb30:	e18400f3 	strd	r0, [r4, r3]
  56bb34:	eafffd8c 	b	56b16c <_ZN9Character6UpdateEi+0x15c>
  56bb38:	e3510000 	cmp	r1, #0	; 0x0
  56bb3c:	1afffd6f 	bne	56b100 <_ZN9Character6UpdateEi+0xf0>
  56bb40:	e5932364 	ldr	r2, [r3, #868]
  56bb44:	e3520000 	cmp	r2, #0	; 0x0
  56bb48:	0a000135 	beq	56c024 <_ZN9Character6UpdateEi+0x1014>
  56bb4c:	e5d324f4 	ldrb	r2, [r3, #1268]
  56bb50:	e3520000 	cmp	r2, #0	; 0x0
  56bb54:	1a000088 	bne	56bd7c <_ZN9Character6UpdateEi+0xd6c>
  56bb58:	e1a00004 	mov	r0, r4
  56bb5c:	eb0099da 	bl	5922cc <_ZNK9Character10isInTurretEv>
  56bb60:	e3500000 	cmp	r0, #0	; 0x0
  56bb64:	1afffd65 	bne	56b100 <_ZN9Character6UpdateEi+0xf0>
  56bb68:	e5d439b4 	ldrb	r3, [r4, #2484]
  56bb6c:	e3530000 	cmp	r3, #0	; 0x0
  56bb70:	1afffd62 	bne	56b100 <_ZN9Character6UpdateEi+0xf0>
  56bb74:	e5d439b3 	ldrb	r3, [r4, #2483]
  56bb78:	e3530000 	cmp	r3, #0	; 0x0
  56bb7c:	1afffd5f 	bne	56b100 <_ZN9Character6UpdateEi+0xf0>
  56bb80:	e59439c0 	ldr	r3, [r4, #2496]
  56bb84:	e3530000 	cmp	r3, #0	; 0x0
  56bb88:	0afffd5c 	beq	56b100 <_ZN9Character6UpdateEi+0xf0>
  56bb8c:	e1a00004 	mov	r0, r4
  56bb90:	eb0099b8 	bl	592278 <_ZNK9Character20isCombatTimerExpiredEv>
  56bb94:	e3500000 	cmp	r0, #0	; 0x0
  56bb98:	0afffd58 	beq	56b100 <_ZN9Character6UpdateEi+0xf0>
  56bb9c:	e30038b8 	movw	r3, #2232	; 0x8b8
  56bba0:	e3a00c01 	mov	r0, #256	; 0x100
  56bba4:	e3a01000 	mov	r1, #0	; 0x0
  56bba8:	e18480d3 	ldrd	r8, [r4, r3]
  56bbac:	e0082000 	and	r2, r8, r0
  56bbb0:	e0093001 	and	r3, r9, r1
  56bbb4:	e3520c01 	cmp	r2, #256	; 0x100
  56bbb8:	0a000175 	beq	56c194 <_ZN9Character6UpdateEi+0x1184>
  56bbbc:	e59fc2b8 	ldr	ip, [pc, #696]	; 56be7c <_ZN9Character6UpdateEi+0xe6c>
  56bbc0:	e1a00004 	mov	r0, r4
  56bbc4:	e3a010c7 	mov	r1, #199	; 0xc7
  56bbc8:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  56bbcc:	e3a0307d 	mov	r3, #125	; 0x7d
  56bbd0:	e3a0e000 	mov	lr, #0	; 0x0
  56bbd4:	e796c00c 	ldr	ip, [r6, ip]
  56bbd8:	e88d5000 	stm	sp, {ip, lr}
  56bbdc:	eb002da7 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  56bbe0:	e3a03000 	mov	r3, #0	; 0x0
  56bbe4:	e58439c0 	str	r3, [r4, #2496]
  56bbe8:	eafffd44 	b	56b100 <_ZN9Character6UpdateEi+0xf0>
  56bbec:	e5d4377e 	ldrb	r3, [r4, #1918]
  56bbf0:	e3530000 	cmp	r3, #0	; 0x0
  56bbf4:	0afffd34 	beq	56b0cc <_ZN9Character6UpdateEi+0xbc>
  56bbf8:	eafffd25 	b	56b094 <_ZN9Character6UpdateEi+0x84>
  56bbfc:	e5943000 	ldr	r3, [r4]
  56bc00:	e1a00004 	mov	r0, r4
  56bc04:	e1a0e00f 	mov	lr, pc
  56bc08:	e593f144 	ldr	pc, [r3, #324]
  56bc0c:	e3500000 	cmp	r0, #0	; 0x0
  56bc10:	0afffdd2 	beq	56b360 <_ZN9Character6UpdateEi+0x350>
  56bc14:	e1a00004 	mov	r0, r4
  56bc18:	eb00029a 	bl	56c688 <_ZN9Character17updateCoverFacingEv>
  56bc1c:	e3a03000 	mov	r3, #0	; 0x0
  56bc20:	e5c43555 	strb	r3, [r4, #1365]
  56bc24:	eafffdcd 	b	56b360 <_ZN9Character6UpdateEi+0x350>
  56bc28:	e3510000 	cmp	r1, #0	; 0x0
  56bc2c:	0afffd0b 	beq	56b060 <_ZN9Character6UpdateEi+0x50>
  56bc30:	eaffff7b 	b	56ba24 <_ZN9Character6UpdateEi+0xa14>
  56bc34:	e2847070 	add	r7, r4, #112	; 0x70
  56bc38:	e5948488 	ldr	r8, [r4, #1160]
  56bc3c:	ebfcdf86 	bl	4a3a5c <_ZN16AnimationManager11getInstanceEv>
  56bc40:	e1a01007 	mov	r1, r7
  56bc44:	e3a020b2 	mov	r2, #178	; 0xb2
  56bc48:	eb01ec81 	bl	5e6e54 <_ZNK16AnimationManager12getAnimationERKN4Data12AnimationSetEi>
  56bc4c:	e1580000 	cmp	r8, r0
  56bc50:	0a000006 	beq	56bc70 <_ZN9Character6UpdateEi+0xc60>
  56bc54:	e5948488 	ldr	r8, [r4, #1160]
  56bc58:	ebfcdf7f 	bl	4a3a5c <_ZN16AnimationManager11getInstanceEv>
  56bc5c:	e1a01007 	mov	r1, r7
  56bc60:	e3a020cd 	mov	r2, #205	; 0xcd
  56bc64:	eb01ec7a 	bl	5e6e54 <_ZNK16AnimationManager12getAnimationERKN4Data12AnimationSetEi>
  56bc68:	e1580000 	cmp	r8, r0
  56bc6c:	1affff90 	bne	56bab4 <_ZN9Character6UpdateEi+0xaa4>
  56bc70:	e5943960 	ldr	r3, [r4, #2400]
  56bc74:	e3530000 	cmp	r3, #0	; 0x0
  56bc78:	0a000120 	beq	56c100 <_ZN9Character6UpdateEi+0x10f0>
  56bc7c:	e1a01003 	mov	r1, r3
  56bc80:	e28d00d0 	add	r0, sp, #208	; 0xd0
  56bc84:	e5933000 	ldr	r3, [r3]
  56bc88:	e1a0e00f 	mov	lr, pc
  56bc8c:	e593f06c 	ldr	pc, [r3, #108]
  56bc90:	e28d00c4 	add	r0, sp, #196	; 0xc4
  56bc94:	e1a01004 	mov	r1, r4
  56bc98:	e5943000 	ldr	r3, [r4]
  56bc9c:	e1a0e00f 	mov	lr, pc
  56bca0:	e593f06c 	ldr	pc, [r3, #108]
  56bca4:	ed9d7a34 	flds	s14, [sp, #208]
  56bca8:	eddd7a31 	flds	s15, [sp, #196]
  56bcac:	ee777a67 	fsubs	s15, s14, s15
  56bcb0:	eddd6a35 	flds	s13, [sp, #212]
  56bcb4:	ed9d7a32 	flds	s14, [sp, #200]
  56bcb8:	e28d00b8 	add	r0, sp, #184	; 0xb8
  56bcbc:	ee367ac7 	fsubs	s14, s13, s14
  56bcc0:	edcd7a2e 	fsts	s15, [sp, #184]
  56bcc4:	eddd6a36 	flds	s13, [sp, #216]
  56bcc8:	eddd7a33 	flds	s15, [sp, #204]
  56bccc:	ee767ae7 	fsubs	s15, s13, s15
  56bcd0:	ed8d7a2f 	fsts	s14, [sp, #188]
  56bcd4:	edcd7a30 	fsts	s15, [sp, #192]
  56bcd8:	ebfa22be 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  56bcdc:	ed909a02 	flds	s18, [r0, #8]
  56bce0:	ed908a00 	flds	s16, [r0]
  56bce4:	edd08a01 	flds	s17, [r0, #4]
  56bce8:	e1a01004 	mov	r1, r4
  56bcec:	e5943000 	ldr	r3, [r4]
  56bcf0:	e28d00a0 	add	r0, sp, #160	; 0xa0
  56bcf4:	e1a0e00f 	mov	lr, pc
  56bcf8:	e593f078 	ldr	pc, [r3, #120]
  56bcfc:	eddd7a29 	flds	s15, [sp, #164]
  56bd00:	ee687aa7 	fmuls	s15, s17, s15
  56bd04:	ed9d7a28 	flds	s14, [sp, #160]
  56bd08:	ee487a07 	fmacs	s15, s16, s14
  56bd0c:	ed9d7a2a 	flds	s14, [sp, #168]
  56bd10:	ee497a07 	fmacs	s15, s18, s14
  56bd14:	ee170a90 	fmrs	r0, s15
  56bd18:	ebf8136d 	bl	370ad4 <_ZN3glf11GlobalsBaseD1Ev-0xa74>
  56bd1c:	e1a01004 	mov	r1, r4
  56bd20:	e5943000 	ldr	r3, [r4]
  56bd24:	ee090a10 	fmsr	s18, r0
  56bd28:	e28d0094 	add	r0, sp, #148	; 0x94
  56bd2c:	e1a0e00f 	mov	lr, pc
  56bd30:	e593f078 	ldr	pc, [r3, #120]
  56bd34:	eddd7a26 	flds	s15, [sp, #152]
  56bd38:	ee687a27 	fmuls	s15, s16, s15
  56bd3c:	ed9d7a25 	flds	s14, [sp, #148]
  56bd40:	e1a00004 	mov	r0, r4
  56bd44:	ee587a87 	fmscs	s15, s17, s14
  56bd48:	ee172a90 	fmrs	r2, s15
  56bd4c:	eddf7a48 	flds	s15, [pc, #288]
  56bd50:	ee297a27 	fmuls	s14, s18, s15
  56bd54:	ee171a10 	fmrs	r1, s14
  56bd58:	eb0030d9 	bl	5780c4 <_ZN9Character3aimEff>
  56bd5c:	eaffff54 	b	56bab4 <_ZN9Character6UpdateEi+0xaa4>
  56bd60:	e597309c 	ldr	r3, [r7, #156]
  56bd64:	e3530001 	cmp	r3, #1	; 0x1
  56bd68:	1afffcf0 	bne	56b130 <_ZN9Character6UpdateEi+0x120>
  56bd6c:	e1a01007 	mov	r1, r7
  56bd70:	e1a00004 	mov	r0, r4
  56bd74:	eb0037c4 	bl	579c8c <_ZN9Character5shootEP6Weapon>
  56bd78:	eafffcec 	b	56b130 <_ZN9Character6UpdateEi+0x120>
  56bd7c:	e1a01003 	mov	r1, r3
  56bd80:	e28d00dc 	add	r0, sp, #220	; 0xdc
  56bd84:	e5933000 	ldr	r3, [r3]
  56bd88:	e1a0e00f 	mov	lr, pc
  56bd8c:	e593f06c 	ldr	pc, [r3, #108]
  56bd90:	e5943884 	ldr	r3, [r4, #2180]
  56bd94:	eddd7a39 	flds	s15, [sp, #228]
  56bd98:	e593204c 	ldr	r2, [r3, #76]
  56bd9c:	e5922010 	ldr	r2, [r2, #16]
  56bda0:	e3520005 	cmp	r2, #5	; 0x5
  56bda4:	0a00008e 	beq	56bfe4 <_ZN9Character6UpdateEi+0xfd4>
  56bda8:	ed9f7a34 	flds	s14, [pc, #208]
  56bdac:	eef47ac7 	fcmpes	s15, s14
  56bdb0:	eef1fa10 	fmstat
  56bdb4:	53a02000 	movpl	r2, #0	; 0x0
  56bdb8:	43a02001 	movmi	r2, #1	; 0x1
  56bdbc:	e3520000 	cmp	r2, #0	; 0x0
  56bdc0:	0affff64 	beq	56bb58 <_ZN9Character6UpdateEi+0xb48>
  56bdc4:	e594c000 	ldr	ip, [r4]
  56bdc8:	e3a01001 	mov	r1, #1	; 0x1
  56bdcc:	e3a02007 	mov	r2, #7	; 0x7
  56bdd0:	e3a03000 	mov	r3, #0	; 0x0
  56bdd4:	e3e00000 	mvn	r0, #0	; 0x0
  56bdd8:	e58d0000 	str	r0, [sp]
  56bddc:	e1a00004 	mov	r0, r4
  56bde0:	e1a0e00f 	mov	lr, pc
  56bde4:	e59cf0d0 	ldr	pc, [ip, #208]
  56bde8:	e5943884 	ldr	r3, [r4, #2180]
  56bdec:	e1a00003 	mov	r0, r3
  56bdf0:	e5933000 	ldr	r3, [r3]
  56bdf4:	e1a0e00f 	mov	lr, pc
  56bdf8:	e593f0a0 	ldr	pc, [r3, #160]
  56bdfc:	eef77a00 	fconsts	s15, #112
  56be00:	ee070a10 	fmsr	s14, r0
  56be04:	eeb47a67 	fcmps	s14, s15
  56be08:	eef1fa10 	fmstat
  56be0c:	8affff51 	bhi	56bb58 <_ZN9Character6UpdateEi+0xb48>
  56be10:	e5943884 	ldr	r3, [r4, #2180]
  56be14:	e5d331a8 	ldrb	r3, [r3, #424]
  56be18:	e3530000 	cmp	r3, #0	; 0x0
  56be1c:	0a0000d7 	beq	56c180 <_ZN9Character6UpdateEi+0x1170>
  56be20:	e3a01000 	mov	r1, #0	; 0x0
  56be24:	e5943000 	ldr	r3, [r4]
  56be28:	e1a00004 	mov	r0, r4
  56be2c:	e1a02001 	mov	r2, r1
  56be30:	e1a0e00f 	mov	lr, pc
  56be34:	e593f1e8 	ldr	pc, [r3, #488]
  56be38:	e3a03001 	mov	r3, #1	; 0x1
  56be3c:	e5c43620 	strb	r3, [r4, #1568]
  56be40:	eaffff44 	b	56bb58 <_ZN9Character6UpdateEi+0xb48>
  56be44:	e3510000 	cmp	r1, #0	; 0x0
  56be48:	1afffece 	bne	56b988 <_ZN9Character6UpdateEi+0x978>
  56be4c:	e1a00004 	mov	r0, r4
  56be50:	eb001334 	bl	570b28 <_ZN9Character12resetTurningEb>
  56be54:	eafffd2c 	b	56b30c <_ZN9Character6UpdateEi+0x2fc>
  56be58:	e3510000 	cmp	r1, #0	; 0x0
  56be5c:	0afffc7f 	beq	56b060 <_ZN9Character6UpdateEi+0x50>
  56be60:	eafffef5 	b	56ba3c <_ZN9Character6UpdateEi+0xa2c>
  56be64:	e1a00004 	mov	r0, r4
  56be68:	eb003c83 	bl	57b07c <_ZN9Character18updateSubAnimationEv>
  56be6c:	eafffd23 	b	56b300 <_ZN9Character6UpdateEi+0x2f0>
  56be70:	c37a0000 	.word	0xc37a0000
  56be74:	42652ee0 	.word	0x42652ee0
  56be78:	000047e0 	.word	0x000047e0
  56be7c:	00002340 	.word	0x00002340
  56be80:	43480000 	.word	0x43480000
  56be84:	e5943000 	ldr	r3, [r4]
  56be88:	e1a00004 	mov	r0, r4
  56be8c:	e1a0e00f 	mov	lr, pc
  56be90:	e593f164 	ldr	pc, [r3, #356]
  56be94:	ebfb7837 	bl	449f78 <_ZNK6Weapon13hasSpecialHUDEv>
  56be98:	e3500000 	cmp	r0, #0	; 0x0
  56be9c:	0afffe26 	beq	56b73c <_ZN9Character6UpdateEi+0x72c>
  56bea0:	e5d43554 	ldrb	r3, [r4, #1364]
  56bea4:	e3530000 	cmp	r3, #0	; 0x0
  56bea8:	1a000042 	bne	56bfb8 <_ZN9Character6UpdateEi+0xfa8>
  56beac:	e5943960 	ldr	r3, [r4, #2400]
  56beb0:	e3530000 	cmp	r3, #0	; 0x0
  56beb4:	0a000075 	beq	56c090 <_ZN9Character6UpdateEi+0x1080>
  56beb8:	e28d7088 	add	r7, sp, #136	; 0x88
  56bebc:	e1a01003 	mov	r1, r3
  56bec0:	e1a00007 	mov	r0, r7
  56bec4:	e5933000 	ldr	r3, [r3]
  56bec8:	e1a0e00f 	mov	lr, pc
  56becc:	e593f06c 	ldr	pc, [r3, #108]
  56bed0:	e1a00004 	mov	r0, r4
  56bed4:	e1a01007 	mov	r1, r7
  56bed8:	eb001229 	bl	570784 <_ZN9Character18setTurnTowardPointERKN6glitch4core8vector3dIfEE>
  56bedc:	e3a01000 	mov	r1, #0	; 0x0
  56bee0:	e1a00004 	mov	r0, r4
  56bee4:	e1a02001 	mov	r2, r1
  56bee8:	eb003075 	bl	5780c4 <_ZN9Character3aimEff>
  56beec:	e51f207c 	ldr	r2, [pc, #-124]	; 56be78 <_ZN9Character6UpdateEi+0xe68>
  56bef0:	e3073af4 	movw	r3, #31476	; 0x7af4
  56bef4:	e3403001 	movt	r3, #1	; 0x1
  56bef8:	e3a01001 	mov	r1, #1	; 0x1
  56befc:	e7962002 	ldr	r2, [r6, r2]
  56bf00:	e5922000 	ldr	r2, [r2]
  56bf04:	e7920003 	ldr	r0, [r2, r3]
  56bf08:	ebfb48c4 	bl	43e220 <_ZN15CControlManager12enterSnipingEb>
  56bf0c:	e3a03000 	mov	r3, #0	; 0x0
  56bf10:	e5c43a07 	strb	r3, [r4, #2567]
  56bf14:	eafffe1c 	b	56b78c <_ZN9Character6UpdateEi+0x77c>
  56bf18:	e5943000 	ldr	r3, [r4]
  56bf1c:	e28d0058 	add	r0, sp, #88	; 0x58
  56bf20:	e1a01004 	mov	r1, r4
  56bf24:	e1a0e00f 	mov	lr, pc
  56bf28:	e593f06c 	ldr	pc, [r3, #108]
  56bf2c:	e2843e9a 	add	r3, r4, #2464	; 0x9a0
  56bf30:	e2833004 	add	r3, r3, #4	; 0x4
  56bf34:	ed937a00 	flds	s14, [r3]
  56bf38:	e2843e9a 	add	r3, r4, #2464	; 0x9a0
  56bf3c:	eddd6a16 	flds	s13, [sp, #88]
  56bf40:	e2833008 	add	r3, r3, #8	; 0x8
  56bf44:	ee367ac7 	fsubs	s14, s13, s14
  56bf48:	edd37a00 	flds	s15, [r3]
  56bf4c:	eddd6a17 	flds	s13, [sp, #92]
  56bf50:	ee767ae7 	fsubs	s15, s13, s15
  56bf54:	ed8d7a1c 	fsts	s14, [sp, #112]
  56bf58:	edcd7a1d 	fsts	s15, [sp, #116]
  56bf5c:	eafffda9 	b	56b608 <_ZN9Character6UpdateEi+0x5f8>
  56bf60:	eeb15ae7 	fsqrts	s10, s15
  56bf64:	eeb45a45 	fcmps	s10, s10
  56bf68:	eef1fa10 	fmstat
  56bf6c:	0a000006 	beq	56bf8c <_ZN9Character6UpdateEi+0xf7c>
  56bf70:	ee170a90 	fmrs	r0, s15
  56bf74:	ebf8122b 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  56bf78:	ed9d6a0c 	flds	s12, [sp, #48]
  56bf7c:	eddd6a0d 	flds	s13, [sp, #52]
  56bf80:	ed9d7a0e 	flds	s14, [sp, #56]
  56bf84:	eddd5a0f 	flds	s11, [sp, #60]
  56bf88:	ee050a10 	fmsr	s10, r0
  56bf8c:	eef77a00 	fconsts	s15, #112
  56bf90:	eec77a85 	fdivs	s15, s15, s10
  56bf94:	ee655aa7 	fmuls	s11, s11, s15
  56bf98:	ee266a27 	fmuls	s12, s12, s15
  56bf9c:	edcd5a0f 	fsts	s11, [sp, #60]
  56bfa0:	ee666aa7 	fmuls	s13, s13, s15
  56bfa4:	ed8d6a0c 	fsts	s12, [sp, #48]
  56bfa8:	ee677a27 	fmuls	s15, s14, s15
  56bfac:	edcd6a0d 	fsts	s13, [sp, #52]
  56bfb0:	edcd7a0e 	fsts	s15, [sp, #56]
  56bfb4:	eafffdae 	b	56b674 <_ZN9Character6UpdateEi+0x664>
  56bfb8:	e5943000 	ldr	r3, [r4]
  56bfbc:	e1a00004 	mov	r0, r4
  56bfc0:	e3a0100d 	mov	r1, #13	; 0xd
  56bfc4:	e1a0e00f 	mov	lr, pc
  56bfc8:	e593f024 	ldr	pc, [r3, #36]
  56bfcc:	e3500000 	cmp	r0, #0	; 0x0
  56bfd0:	1affffb5 	bne	56beac <_ZN9Character6UpdateEi+0xe9c>
  56bfd4:	ebf87ae9 	bl	38ab80 <_ZN11Application7getTimeEv>
  56bfd8:	e2800f4b 	add	r0, r0, #300	; 0x12c
  56bfdc:	e58409cc 	str	r0, [r4, #2508]
  56bfe0:	eaffffb1 	b	56beac <_ZN9Character6UpdateEi+0xe9c>
  56bfe4:	ed1f7a5b 	flds	s14, [pc, #-364]
  56bfe8:	eef47ac7 	fcmpes	s15, s14
  56bfec:	eef1fa10 	fmstat
  56bff0:	4affff73 	bmi	56bdc4 <_ZN9Character6UpdateEi+0xdb4>
  56bff4:	e3a02000 	mov	r2, #0	; 0x0
  56bff8:	eaffff6f 	b	56bdbc <_ZN9Character6UpdateEi+0xdac>
  56bffc:	e5d4347e 	ldrb	r3, [r4, #1150]
  56c000:	e3530000 	cmp	r3, #0	; 0x0
  56c004:	1afffe90 	bne	56ba4c <_ZN9Character6UpdateEi+0xa3c>
  56c008:	e59437d4 	ldr	r3, [r4, #2004]
  56c00c:	e3530000 	cmp	r3, #0	; 0x0
  56c010:	1afffe8d 	bne	56ba4c <_ZN9Character6UpdateEi+0xa3c>
  56c014:	e59437e4 	ldr	r3, [r4, #2020]
  56c018:	e3530000 	cmp	r3, #0	; 0x0
  56c01c:	1afffe8a 	bne	56ba4c <_ZN9Character6UpdateEi+0xa3c>
  56c020:	eafffc0e 	b	56b060 <_ZN9Character6UpdateEi+0x50>
  56c024:	e5943000 	ldr	r3, [r4]
  56c028:	e1a00004 	mov	r0, r4
  56c02c:	e1a0e00f 	mov	lr, pc
  56c030:	e593f164 	ldr	pc, [r3, #356]
  56c034:	e3500000 	cmp	r0, #0	; 0x0
  56c038:	0a000007 	beq	56c05c <_ZN9Character6UpdateEi+0x104c>
  56c03c:	e59439c0 	ldr	r3, [r4, #2496]
  56c040:	e3530000 	cmp	r3, #0	; 0x0
  56c044:	0a000006 	beq	56c064 <_ZN9Character6UpdateEi+0x1054>
  56c048:	e5943000 	ldr	r3, [r4]
  56c04c:	e1a00004 	mov	r0, r4
  56c050:	e1a0e00f 	mov	lr, pc
  56c054:	e593f164 	ldr	pc, [r3, #356]
  56c058:	ebfb77f5 	bl	44a034 <_ZN6Weapon4showEv>
  56c05c:	e5943884 	ldr	r3, [r4, #2180]
  56c060:	eafffeb9 	b	56bb4c <_ZN9Character6UpdateEi+0xb3c>
  56c064:	e1a00004 	mov	r0, r4
  56c068:	eb009897 	bl	5922cc <_ZNK9Character10isInTurretEv>
  56c06c:	e3500000 	cmp	r0, #0	; 0x0
  56c070:	1afffff4 	bne	56c048 <_ZN9Character6UpdateEi+0x1038>
  56c074:	e5943000 	ldr	r3, [r4]
  56c078:	e1a00004 	mov	r0, r4
  56c07c:	e1a0e00f 	mov	lr, pc
  56c080:	e593f164 	ldr	pc, [r3, #356]
  56c084:	ebfb7873 	bl	44a258 <_ZN6Weapon4hideEv>
  56c088:	e5943884 	ldr	r3, [r4, #2180]
  56c08c:	eafffeae 	b	56bb4c <_ZN9Character6UpdateEi+0xb3c>
  56c090:	e2841e9f 	add	r1, r4, #2544	; 0x9f0
  56c094:	e1a00004 	mov	r0, r4
  56c098:	e2811004 	add	r1, r1, #4	; 0x4
  56c09c:	eb0011b8 	bl	570784 <_ZN9Character18setTurnTowardPointERKN6glitch4core8vector3dIfEE>
  56c0a0:	eaffff91 	b	56beec <_ZN9Character6UpdateEi+0xedc>
  56c0a4:	e30038b8 	movw	r3, #2232	; 0x8b8
  56c0a8:	e3a08040 	mov	r8, #64	; 0x40
  56c0ac:	e3a09000 	mov	r9, #0	; 0x0
  56c0b0:	e184a0d3 	ldrd	sl, [r4, r3]
  56c0b4:	e18a0008 	orr	r0, sl, r8
  56c0b8:	e18b1009 	orr	r1, fp, r9
  56c0bc:	e18400f3 	strd	r0, [r4, r3]
  56c0c0:	eafffc29 	b	56b16c <_ZN9Character6UpdateEi+0x15c>
  56c0c4:	e3530000 	cmp	r3, #0	; 0x0
  56c0c8:	1afffe23 	bne	56b95c <_ZN9Character6UpdateEi+0x94c>
  56c0cc:	e3a08a01 	mov	r8, #4096	; 0x1000
  56c0d0:	e3a09000 	mov	r9, #0	; 0x0
  56c0d4:	e0002008 	and	r2, r0, r8
  56c0d8:	e0013009 	and	r3, r1, r9
  56c0dc:	e3520a01 	cmp	r2, #4096	; 0x1000
  56c0e0:	0a000023 	beq	56c174 <_ZN9Character6UpdateEi+0x1164>
  56c0e4:	e5943000 	ldr	r3, [r4]
  56c0e8:	e1a00004 	mov	r0, r4
  56c0ec:	e1a0e00f 	mov	lr, pc
  56c0f0:	e593f184 	ldr	pc, [r3, #388]
  56c0f4:	e3500000 	cmp	r0, #0	; 0x0
  56c0f8:	1afffe17 	bne	56b95c <_ZN9Character6UpdateEi+0x94c>
  56c0fc:	eafffc82 	b	56b30c <_ZN9Character6UpdateEi+0x2fc>
  56c100:	ebfe5527 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  56c104:	e590301c 	ldr	r3, [r0, #28]
  56c108:	e28d00ac 	add	r0, sp, #172	; 0xac
  56c10c:	e1a01003 	mov	r1, r3
  56c110:	e5933000 	ldr	r3, [r3]
  56c114:	e1a0e00f 	mov	lr, pc
  56c118:	e593f024 	ldr	pc, [r3, #36]
  56c11c:	ed9d8a2b 	flds	s16, [sp, #172]
  56c120:	eddd8a2c 	flds	s17, [sp, #176]
  56c124:	ed9d9a2d 	flds	s18, [sp, #180]
  56c128:	eafffeee 	b	56bce8 <_ZN9Character6UpdateEi+0xcd8>
  56c12c:	e5943000 	ldr	r3, [r4]
  56c130:	e1a00004 	mov	r0, r4
  56c134:	e3a0100d 	mov	r1, #13	; 0xd
  56c138:	e1a0e00f 	mov	lr, pc
  56c13c:	e593f024 	ldr	pc, [r3, #36]
  56c140:	e3500000 	cmp	r0, #0	; 0x0
  56c144:	1afffd86 	bne	56b764 <_ZN9Character6UpdateEi+0x754>
  56c148:	ebf87a8c 	bl	38ab80 <_ZN11Application7getTimeEv>
  56c14c:	e2800f4b 	add	r0, r0, #300	; 0x12c
  56c150:	e58409cc 	str	r0, [r4, #2508]
  56c154:	eafffd82 	b	56b764 <_ZN9Character6UpdateEi+0x754>
  56c158:	e3530000 	cmp	r3, #0	; 0x0
  56c15c:	1afffd12 	bne	56b5ac <_ZN9Character6UpdateEi+0x59c>
  56c160:	e1a00004 	mov	r0, r4
  56c164:	eb009858 	bl	5922cc <_ZNK9Character10isInTurretEv>
  56c168:	e3500000 	cmp	r0, #0	; 0x0
  56c16c:	0afffc96 	beq	56b3cc <_ZN9Character6UpdateEi+0x3bc>
  56c170:	eafffd0d 	b	56b5ac <_ZN9Character6UpdateEi+0x59c>
  56c174:	e3530000 	cmp	r3, #0	; 0x0
  56c178:	0afffdf7 	beq	56b95c <_ZN9Character6UpdateEi+0x94c>
  56c17c:	eaffffd8 	b	56c0e4 <_ZN9Character6UpdateEi+0x10d4>
  56c180:	e1a00004 	mov	r0, r4
  56c184:	ebfffade 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  56c188:	e3500000 	cmp	r0, #0	; 0x0
  56c18c:	1afffe71 	bne	56bb58 <_ZN9Character6UpdateEi+0xb48>
  56c190:	eaffff22 	b	56be20 <_ZN9Character6UpdateEi+0xe10>
  56c194:	e3530000 	cmp	r3, #0	; 0x0
  56c198:	1afffe87 	bne	56bbbc <_ZN9Character6UpdateEi+0xbac>
  56c19c:	e594c708 	ldr	ip, [r4, #1800]
  56c1a0:	e35c0000 	cmp	ip, #0	; 0x0
  56c1a4:	1afffe84 	bne	56bbbc <_ZN9Character6UpdateEi+0xbac>
  56c1a8:	e58dc004 	str	ip, [sp, #4]
  56c1ac:	e1a00004 	mov	r0, r4
  56c1b0:	e51fc33c 	ldr	ip, [pc, #-828]	; 56be7c <_ZN9Character6UpdateEi+0xe6c>
  56c1b4:	e3a010b1 	mov	r1, #177	; 0xb1
  56c1b8:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  56c1bc:	e3a0307d 	mov	r3, #125	; 0x7d
  56c1c0:	e796c00c 	ldr	ip, [r6, ip]
  56c1c4:	e58dc000 	str	ip, [sp]
  56c1c8:	eb002c2c 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  56c1cc:	eafffe83 	b	56bbe0 <_ZN9Character6UpdateEi+0xbd0>
