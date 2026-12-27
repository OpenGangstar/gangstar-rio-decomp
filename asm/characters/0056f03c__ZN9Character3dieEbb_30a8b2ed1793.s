/* _ZN9Character3dieEbb
 * Character::die(bool, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10560
 * Address: 0x0056f03c  Size: 0x6a4
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 10560
 * Status: analysis listing
 */

0056f03c <_ZN9Character3dieEbb>:
  56f03c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  56f040:	e24dd024 	sub	sp, sp, #36	; 0x24
  56f044:	e5903000 	ldr	r3, [r0]
  56f048:	e1a04000 	mov	r4, r0
  56f04c:	e1a07001 	mov	r7, r1
  56f050:	e1a0e00f 	mov	lr, pc
  56f054:	e593f164 	ldr	pc, [r3, #356]
  56f058:	e59f5664 	ldr	r5, [pc, #1636]	; 56f6c4 <_ZN9Character3dieEbb+0x688>
  56f05c:	e08f5005 	add	r5, pc, r5
  56f060:	e3500000 	cmp	r0, #0	; 0x0
  56f064:	0a00000e 	beq	56f0a4 <_ZN9Character3dieEbb+0x68>
  56f068:	e5943000 	ldr	r3, [r4]
  56f06c:	e1a00004 	mov	r0, r4
  56f070:	e1a0e00f 	mov	lr, pc
  56f074:	e593f164 	ldr	pc, [r3, #356]
  56f078:	e28d6014 	add	r6, sp, #20	; 0x14
  56f07c:	e1a01004 	mov	r1, r4
  56f080:	e5943000 	ldr	r3, [r4]
  56f084:	e1a08000 	mov	r8, r0
  56f088:	e1a00006 	mov	r0, r6
  56f08c:	e1a0e00f 	mov	lr, pc
  56f090:	e593f06c 	ldr	pc, [r3, #108]
  56f094:	e1a00008 	mov	r0, r8
  56f098:	e1a01006 	mov	r1, r6
  56f09c:	e1a02004 	mov	r2, r4
  56f0a0:	ebfb5f1b 	bl	446d14 <_ZN6Weapon14stopShootSoundEN6glitch4core8vector3dIfEEP9Character>
  56f0a4:	e59f361c 	ldr	r3, [pc, #1564]	; 56f6c8 <_ZN9Character3dieEbb+0x68c>
  56f0a8:	e7956003 	ldr	r6, [r5, r3]
  56f0ac:	e596a000 	ldr	sl, [r6]
  56f0b0:	e35a0000 	cmp	sl, #0	; 0x0
  56f0b4:	0a00014b 	beq	56f5e8 <_ZN9Character3dieEbb+0x5ac>
  56f0b8:	e2841ea7 	add	r1, r4, #2672	; 0xa70
  56f0bc:	e1a0000a 	mov	r0, sl
  56f0c0:	e2811008 	add	r1, r1, #8	; 0x8
  56f0c4:	e3a02000 	mov	r2, #0	; 0x0
  56f0c8:	ebff48fd 	bl	5414c4 <_ZN12SoundManager4stopERN3vox13EmitterHandleEf>
  56f0cc:	e1a00004 	mov	r0, r4
  56f0d0:	ebffdd7f 	bl	5666d4 <_ZN9Character23resetAnimationToMonitorEv>
  56f0d4:	e5d43554 	ldrb	r3, [r4, #1364]
  56f0d8:	e3530000 	cmp	r3, #0	; 0x0
  56f0dc:	1a0000a3 	bne	56f370 <_ZN9Character3dieEbb+0x334>
  56f0e0:	e5941908 	ldr	r1, [r4, #2312]
  56f0e4:	e3a03000 	mov	r3, #0	; 0x0
  56f0e8:	e5c436b0 	strb	r3, [r4, #1712]
  56f0ec:	e1510003 	cmp	r1, r3
  56f0f0:	0a00009b 	beq	56f364 <_ZN9Character3dieEbb+0x328>
  56f0f4:	e284606c 	add	r6, r4, #108	; 0x6c
  56f0f8:	e3a0106d 	mov	r1, #109	; 0x6d
  56f0fc:	e1a00006 	mov	r0, r6
  56f100:	ebfd789e 	bl	4cd380 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  56f104:	e3500000 	cmp	r0, #0	; 0x0
  56f108:	1a000029 	bne	56f1b4 <_ZN9Character3dieEbb+0x178>
  56f10c:	e5943494 	ldr	r3, [r4, #1172]
  56f110:	e3530046 	cmp	r3, #70	; 0x46
  56f114:	13530041 	cmpne	r3, #65	; 0x41
  56f118:	1a000011 	bne	56f164 <_ZN9Character3dieEbb+0x128>
  56f11c:	e1a00004 	mov	r0, r4
  56f120:	e3a01041 	mov	r1, #65	; 0x41
  56f124:	e59fc5a0 	ldr	ip, [pc, #1440]	; 56f6cc <_ZN9Character3dieEbb+0x690>
  56f128:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  56f12c:	e3a0307d 	mov	r3, #125	; 0x7d
  56f130:	e3a0e000 	mov	lr, #0	; 0x0
  56f134:	e58de004 	str	lr, [sp, #4]
  56f138:	e795c00c 	ldr	ip, [r5, ip]
  56f13c:	e58dc000 	str	ip, [sp]
  56f140:	eb00204e 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  56f144:	e30018b8 	movw	r1, #2232	; 0x8b8
  56f148:	e3a06a01 	mov	r6, #4096	; 0x1000
  56f14c:	e3a07000 	mov	r7, #0	; 0x0
  56f150:	e18480d1 	ldrd	r8, [r4, r1]
  56f154:	e1882006 	orr	r2, r8, r6
  56f158:	e1893007 	orr	r3, r9, r7
  56f15c:	e18420f1 	strd	r2, [r4, r1]
  56f160:	ea00001a 	b	56f1d0 <_ZN9Character3dieEbb+0x194>
  56f164:	e3530043 	cmp	r3, #67	; 0x43
  56f168:	0affffeb 	beq	56f11c <_ZN9Character3dieEbb+0xe0>
  56f16c:	e3570000 	cmp	r7, #0	; 0x0
  56f170:	1a0000c8 	bne	56f498 <_ZN9Character3dieEbb+0x45c>
  56f174:	e3a01000 	mov	r1, #0	; 0x0
  56f178:	e1a00004 	mov	r0, r4
  56f17c:	eb000244 	bl	56fa94 <_ZN9Character16removeCollisionsEb>
  56f180:	e1a00004 	mov	r0, r4
  56f184:	ebffe9be 	bl	569884 <_ZNK9Character13isInDeepWaterEv>
  56f188:	e250c000 	subs	ip, r0, #0	; 0x0
  56f18c:	0a000129 	beq	56f638 <_ZN9Character3dieEbb+0x5fc>
  56f190:	e59fc534 	ldr	ip, [pc, #1332]	; 56f6cc <_ZN9Character3dieEbb+0x690>
  56f194:	e1a00004 	mov	r0, r4
  56f198:	e3a0103f 	mov	r1, #63	; 0x3f
  56f19c:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  56f1a0:	e3a0307d 	mov	r3, #125	; 0x7d
  56f1a4:	e3a0e000 	mov	lr, #0	; 0x0
  56f1a8:	e795c00c 	ldr	ip, [r5, ip]
  56f1ac:	e88d5000 	stm	sp, {ip, lr}
  56f1b0:	eb002032 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  56f1b4:	e30018b8 	movw	r1, #2232	; 0x8b8
  56f1b8:	e3a06a02 	mov	r6, #8192	; 0x2000
  56f1bc:	e3a07000 	mov	r7, #0	; 0x0
  56f1c0:	e18480d1 	ldrd	r8, [r4, r1]
  56f1c4:	e1882006 	orr	r2, r8, r6
  56f1c8:	e1893007 	orr	r3, r9, r7
  56f1cc:	e18420f1 	strd	r2, [r4, r1]
  56f1d0:	e5941884 	ldr	r1, [r4, #2180]
  56f1d4:	e3510000 	cmp	r1, #0	; 0x0
  56f1d8:	0a000005 	beq	56f1f4 <_ZN9Character3dieEbb+0x1b8>
  56f1dc:	e3a06c01 	mov	r6, #256	; 0x100
  56f1e0:	e3a07000 	mov	r7, #0	; 0x0
  56f1e4:	e0020006 	and	r0, r2, r6
  56f1e8:	e0031007 	and	r1, r3, r7
  56f1ec:	e3500c01 	cmp	r0, #256	; 0x100
  56f1f0:	0a000064 	beq	56f388 <_ZN9Character3dieEbb+0x34c>
  56f1f4:	e5943778 	ldr	r3, [r4, #1912]
  56f1f8:	e3530008 	cmp	r3, #8	; 0x8
  56f1fc:	0a000106 	beq	56f61c <_ZN9Character3dieEbb+0x5e0>
  56f200:	e3530009 	cmp	r3, #9	; 0x9
  56f204:	0a000004 	beq	56f21c <_ZN9Character3dieEbb+0x1e0>
  56f208:	e5943000 	ldr	r3, [r4]
  56f20c:	e1a00004 	mov	r0, r4
  56f210:	e3a01016 	mov	r1, #22	; 0x16
  56f214:	e1a0e00f 	mov	lr, pc
  56f218:	e593f0d8 	ldr	pc, [r3, #216]
  56f21c:	e1a00004 	mov	r0, r4
  56f220:	ebffeeb1 	bl	56acec <_ZNK9Character8isPlayerEv>
  56f224:	e3500000 	cmp	r0, #0	; 0x0
  56f228:	1a000044 	bne	56f340 <_ZN9Character3dieEbb+0x304>
  56f22c:	e59436f8 	ldr	r3, [r4, #1784]
  56f230:	e3530000 	cmp	r3, #0	; 0x0
  56f234:	0a000041 	beq	56f340 <_ZN9Character3dieEbb+0x304>
  56f238:	e593204c 	ldr	r2, [r3, #76]
  56f23c:	e3a07000 	mov	r7, #0	; 0x0
  56f240:	e3a06002 	mov	r6, #2	; 0x2
  56f244:	e1c281d8 	ldrd	r8, [r2, #24]
  56f248:	e0091007 	and	r1, r9, r7
  56f24c:	e0080006 	and	r0, r8, r6
  56f250:	e1902001 	orrs	r2, r0, r1
  56f254:	11a07003 	movne	r7, r3
  56f258:	1a000006 	bne	56f278 <_ZN9Character3dieEbb+0x23c>
  56f25c:	e3a0a008 	mov	sl, #8	; 0x8
  56f260:	e3a0b000 	mov	fp, #0	; 0x0
  56f264:	e008000a 	and	r0, r8, sl
  56f268:	e009100b 	and	r1, r9, fp
  56f26c:	e1902001 	orrs	r2, r0, r1
  56f270:	1a00006d 	bne	56f42c <_ZN9Character3dieEbb+0x3f0>
  56f274:	e3a07000 	mov	r7, #0	; 0x0
  56f278:	e59f3450 	ldr	r3, [pc, #1104]	; 56f6d0 <_ZN9Character3dieEbb+0x694>
  56f27c:	e7953003 	ldr	r3, [r5, r3]
  56f280:	e5936000 	ldr	r6, [r3]
  56f284:	e1570006 	cmp	r7, r6
  56f288:	0a00004d 	beq	56f3c4 <_ZN9Character3dieEbb+0x388>
  56f28c:	e5946884 	ldr	r6, [r4, #2180]
  56f290:	e3560000 	cmp	r6, #0	; 0x0
  56f294:	0a000006 	beq	56f2b4 <_ZN9Character3dieEbb+0x278>
  56f298:	e59637d0 	ldr	r3, [r6, #2000]
  56f29c:	e3530000 	cmp	r3, #0	; 0x0
  56f2a0:	d3a02000 	movle	r2, #0	; 0x0
  56f2a4:	c59627dc 	ldrgt	r2, [r6, #2012]
  56f2a8:	c5922000 	ldrgt	r2, [r2]
  56f2ac:	e1540002 	cmp	r4, r2
  56f2b0:	0a00006b 	beq	56f464 <_ZN9Character3dieEbb+0x428>
  56f2b4:	e3a01000 	mov	r1, #0	; 0x0
  56f2b8:	e1a00004 	mov	r0, r4
  56f2bc:	e1a02001 	mov	r2, r1
  56f2c0:	e1a06001 	mov	r6, r1
  56f2c4:	eb0031a7 	bl	57b968 <_ZN9Character11setAttackedEP11LevelObjectb>
  56f2c8:	e30038b8 	movw	r3, #2232	; 0x8b8
  56f2cc:	e5c4697d 	strb	r6, [r4, #2429]
  56f2d0:	e3e0a001 	mvn	sl, #1	; 0x1
  56f2d4:	e18480d3 	ldrd	r8, [r4, r3]
  56f2d8:	e3e0b000 	mvn	fp, #0	; 0x0
  56f2dc:	e1a00004 	mov	r0, r4
  56f2e0:	e008800a 	and	r8, r8, sl
  56f2e4:	e009900b 	and	r9, r9, fp
  56f2e8:	e18480f3 	strd	r8, [r4, r3]
  56f2ec:	eb002915 	bl	579748 <_ZN9Character12stopShootingEv>
  56f2f0:	eeff7a00 	fconsts	s15, #240
  56f2f4:	e59f03d8 	ldr	r0, [pc, #984]	; 56f6d4 <_ZN9Character3dieEbb+0x698>
  56f2f8:	e3e0c000 	mvn	ip, #0	; 0x0
  56f2fc:	e1a0300c 	mov	r3, ip
  56f300:	e1a0200c 	mov	r2, ip
  56f304:	e1a01004 	mov	r1, r4
  56f308:	e58dc000 	str	ip, [sp]
  56f30c:	e7950000 	ldr	r0, [r5, r0]
  56f310:	e58dc004 	str	ip, [sp, #4]
  56f314:	edcd7a02 	fsts	s15, [sp, #8]
  56f318:	eb01be50 	bl	5dec60 <_ZN17GameObjectManager14SetInteractionEP11LevelObjectiiiif>
  56f31c:	e1a00004 	mov	r0, r4
  56f320:	e1a01006 	mov	r1, r6
  56f324:	eb003b92 	bl	57e174 <_ZN9Character12aiSetVehicleEP11LevelObject>
  56f328:	e5943008 	ldr	r3, [r4, #8]
  56f32c:	e3130702 	tst	r3, #524288	; 0x80000
  56f330:	13833b02 	orrne	r3, r3, #2048	; 0x800
  56f334:	15843008 	strne	r3, [r4, #8]
  56f338:	e28dd024 	add	sp, sp, #36	; 0x24
  56f33c:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  56f340:	e1a00004 	mov	r0, r4
  56f344:	ebffee68 	bl	56acec <_ZNK9Character8isPlayerEv>
  56f348:	e3500000 	cmp	r0, #0	; 0x0
  56f34c:	0affffce 	beq	56f28c <_ZN9Character3dieEbb+0x250>
  56f350:	e59f3380 	ldr	r3, [pc, #896]	; 56f6d8 <_ZN9Character3dieEbb+0x69c>
  56f354:	e1a01004 	mov	r1, r4
  56f358:	e7950003 	ldr	r0, [r5, r3]
  56f35c:	ebfbbd56 	bl	45e8bc <_ZN18AchievementManager11recordDeathER9Character>
  56f360:	eaffffc9 	b	56f28c <_ZN9Character3dieEbb+0x250>
  56f364:	e1a00004 	mov	r0, r4
  56f368:	eb00212c 	bl	577820 <_ZN9Character18removeSubAnimationEi>
  56f36c:	eaffff60 	b	56f0f4 <_ZN9Character3dieEbb+0xb8>
  56f370:	e5943000 	ldr	r3, [r4]
  56f374:	e1a00004 	mov	r0, r4
  56f378:	e3a01001 	mov	r1, #1	; 0x1
  56f37c:	e1a0e00f 	mov	lr, pc
  56f380:	e593f150 	ldr	pc, [r3, #336]
  56f384:	eaffff55 	b	56f0e0 <_ZN9Character3dieEbb+0xa4>
  56f388:	e3510000 	cmp	r1, #0	; 0x0
  56f38c:	1affff98 	bne	56f1f4 <_ZN9Character3dieEbb+0x1b8>
  56f390:	e5943000 	ldr	r3, [r4]
  56f394:	e1a00004 	mov	r0, r4
  56f398:	e1a0e00f 	mov	lr, pc
  56f39c:	e593f140 	ldr	pc, [r3, #320]
  56f3a0:	e5d034f4 	ldrb	r3, [r0, #1268]
  56f3a4:	e3530000 	cmp	r3, #0	; 0x0
  56f3a8:	0affff91 	beq	56f1f4 <_ZN9Character3dieEbb+0x1b8>
  56f3ac:	e5943000 	ldr	r3, [r4]
  56f3b0:	e1a00004 	mov	r0, r4
  56f3b4:	e3a01035 	mov	r1, #53	; 0x35
  56f3b8:	e1a0e00f 	mov	lr, pc
  56f3bc:	e593f0d8 	ldr	pc, [r3, #216]
  56f3c0:	eaffff95 	b	56f21c <_ZN9Character3dieEbb+0x1e0>
  56f3c4:	e5d43a64 	ldrb	r3, [r4, #2660]
  56f3c8:	e3530000 	cmp	r3, #0	; 0x0
  56f3cc:	1a0000b2 	bne	56f69c <_ZN9Character3dieEbb+0x660>
  56f3d0:	e59f8300 	ldr	r8, [pc, #768]	; 56f6d8 <_ZN9Character3dieEbb+0x69c>
  56f3d4:	e1a01004 	mov	r1, r4
  56f3d8:	e7950008 	ldr	r0, [r5, r8]
  56f3dc:	ebfbbd36 	bl	45e8bc <_ZN18AchievementManager11recordDeathER9Character>
  56f3e0:	ebfbc6ad 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  56f3e4:	ebfbcf2d 	bl	4630a0 <_ZN12StoryManager10recordKillEv>
  56f3e8:	e1a00006 	mov	r0, r6
  56f3ec:	ebfd28d9 	bl	4b9758 <_ZN6Player15setLastKillTimeEv>
  56f3f0:	e5973000 	ldr	r3, [r7]
  56f3f4:	e1a00006 	mov	r0, r6
  56f3f8:	e1a0e00f 	mov	lr, pc
  56f3fc:	e593f164 	ldr	pc, [r3, #356]
  56f400:	ebfb6a45 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  56f404:	e3500007 	cmp	r0, #7	; 0x7
  56f408:	1affff9f 	bne	56f28c <_ZN9Character3dieEbb+0x250>
  56f40c:	e1a00006 	mov	r0, r6
  56f410:	e3a01001 	mov	r1, #1	; 0x1
  56f414:	ebfd28ed 	bl	4b97d0 <_ZN6Player23getTotalTimedKillStreakEb>
  56f418:	e3500002 	cmp	r0, #2	; 0x2
  56f41c:	daffff9a 	ble	56f28c <_ZN9Character3dieEbb+0x250>
  56f420:	e1a00006 	mov	r0, r6
  56f424:	ebfd280a 	bl	4b9454 <_ZN6Player19resetBloodlustTimerEv>
  56f428:	eaffff97 	b	56f28c <_ZN9Character3dieEbb+0x250>
  56f42c:	e1a00003 	mov	r0, r3
  56f430:	e5933000 	ldr	r3, [r3]
  56f434:	e1a0e00f 	mov	lr, pc
  56f438:	e593f124 	ldr	pc, [r3, #292]
  56f43c:	e3500000 	cmp	r0, #0	; 0x0
  56f440:	0affff8b 	beq	56f274 <_ZN9Character3dieEbb+0x238>
  56f444:	e590304c 	ldr	r3, [r0, #76]
  56f448:	e1c381d8 	ldrd	r8, [r3, #24]
  56f44c:	e0093007 	and	r3, r9, r7
  56f450:	e0082006 	and	r2, r8, r6
  56f454:	e1921003 	orrs	r1, r2, r3
  56f458:	11a07000 	movne	r7, r0
  56f45c:	1affff85 	bne	56f278 <_ZN9Character3dieEbb+0x23c>
  56f460:	eaffff83 	b	56f274 <_ZN9Character3dieEbb+0x238>
  56f464:	e3530000 	cmp	r3, #0	; 0x0
  56f468:	daffff91 	ble	56f2b4 <_ZN9Character3dieEbb+0x278>
  56f46c:	e59637dc 	ldr	r3, [r6, #2012]
  56f470:	e5932000 	ldr	r2, [r3]
  56f474:	e1d223db 	ldrsb	r2, [r2, #59]
  56f478:	e3720001 	cmn	r2, #1	; 0x1
  56f47c:	0a000002 	beq	56f48c <_ZN9Character3dieEbb+0x450>
  56f480:	e1d613db 	ldrsb	r1, [r6, #59]
  56f484:	e1510002 	cmp	r1, r2
  56f488:	0a00007e 	beq	56f688 <_ZN9Character3dieEbb+0x64c>
  56f48c:	e3a02000 	mov	r2, #0	; 0x0
  56f490:	e5832000 	str	r2, [r3]
  56f494:	eaffff86 	b	56f2b4 <_ZN9Character3dieEbb+0x278>
  56f498:	e1a00006 	mov	r0, r6
  56f49c:	e3a01042 	mov	r1, #66	; 0x42
  56f4a0:	ebfd77b6 	bl	4cd380 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  56f4a4:	e3500000 	cmp	r0, #0	; 0x0
  56f4a8:	1affff31 	bne	56f174 <_ZN9Character3dieEbb+0x138>
  56f4ac:	e1a00006 	mov	r0, r6
  56f4b0:	e3a01041 	mov	r1, #65	; 0x41
  56f4b4:	ebfd77b1 	bl	4cd380 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  56f4b8:	e3500000 	cmp	r0, #0	; 0x0
  56f4bc:	1affff2c 	bne	56f174 <_ZN9Character3dieEbb+0x138>
  56f4c0:	e1a00006 	mov	r0, r6
  56f4c4:	e3a0103e 	mov	r1, #62	; 0x3e
  56f4c8:	ebfd77ac 	bl	4cd380 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  56f4cc:	e3500000 	cmp	r0, #0	; 0x0
  56f4d0:	1affff27 	bne	56f174 <_ZN9Character3dieEbb+0x138>
  56f4d4:	e1a00006 	mov	r0, r6
  56f4d8:	e3a0103f 	mov	r1, #63	; 0x3f
  56f4dc:	ebfd77a7 	bl	4cd380 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  56f4e0:	e3500000 	cmp	r0, #0	; 0x0
  56f4e4:	1affff22 	bne	56f174 <_ZN9Character3dieEbb+0x138>
  56f4e8:	e1a00006 	mov	r0, r6
  56f4ec:	e3a01043 	mov	r1, #67	; 0x43
  56f4f0:	ebfd77a2 	bl	4cd380 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  56f4f4:	e3500000 	cmp	r0, #0	; 0x0
  56f4f8:	1affff1d 	bne	56f174 <_ZN9Character3dieEbb+0x138>
  56f4fc:	e1a00006 	mov	r0, r6
  56f500:	e3a01019 	mov	r1, #25	; 0x19
  56f504:	ebfd779d 	bl	4cd380 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  56f508:	e3500000 	cmp	r0, #0	; 0x0
  56f50c:	1affff18 	bne	56f174 <_ZN9Character3dieEbb+0x138>
  56f510:	e1a00006 	mov	r0, r6
  56f514:	e3a0101a 	mov	r1, #26	; 0x1a
  56f518:	ebfd7798 	bl	4cd380 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  56f51c:	e3500000 	cmp	r0, #0	; 0x0
  56f520:	1affff13 	bne	56f174 <_ZN9Character3dieEbb+0x138>
  56f524:	e1a00006 	mov	r0, r6
  56f528:	e3a0101f 	mov	r1, #31	; 0x1f
  56f52c:	ebfd7793 	bl	4cd380 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  56f530:	e3500000 	cmp	r0, #0	; 0x0
  56f534:	1affff0e 	bne	56f174 <_ZN9Character3dieEbb+0x138>
  56f538:	e1a00006 	mov	r0, r6
  56f53c:	e3a01022 	mov	r1, #34	; 0x22
  56f540:	ebfd778e 	bl	4cd380 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  56f544:	e3500000 	cmp	r0, #0	; 0x0
  56f548:	1affff09 	bne	56f174 <_ZN9Character3dieEbb+0x138>
  56f54c:	e1a00006 	mov	r0, r6
  56f550:	e3a01025 	mov	r1, #37	; 0x25
  56f554:	ebfd7789 	bl	4cd380 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  56f558:	e3500000 	cmp	r0, #0	; 0x0
  56f55c:	1affff04 	bne	56f174 <_ZN9Character3dieEbb+0x138>
  56f560:	e5943884 	ldr	r3, [r4, #2180]
  56f564:	e3530000 	cmp	r3, #0	; 0x0
  56f568:	0a000007 	beq	56f58c <_ZN9Character3dieEbb+0x550>
  56f56c:	e30038b8 	movw	r3, #2232	; 0x8b8
  56f570:	e3a00c01 	mov	r0, #256	; 0x100
  56f574:	e3a01000 	mov	r1, #0	; 0x0
  56f578:	e18460d3 	ldrd	r6, [r4, r3]
  56f57c:	e0062000 	and	r2, r6, r0
  56f580:	e0073001 	and	r3, r7, r1
  56f584:	e3520c01 	cmp	r2, #256	; 0x100
  56f588:	0a000047 	beq	56f6ac <_ZN9Character3dieEbb+0x670>
  56f58c:	e5943024 	ldr	r3, [r4, #36]
  56f590:	e59330f8 	ldr	r3, [r3, #248]
  56f594:	e2033018 	and	r3, r3, #24	; 0x18
  56f598:	e3530018 	cmp	r3, #24	; 0x18
  56f59c:	1afffef4 	bne	56f174 <_ZN9Character3dieEbb+0x138>
  56f5a0:	e5943908 	ldr	r3, [r4, #2312]
  56f5a4:	e3530000 	cmp	r3, #0	; 0x0
  56f5a8:	1afffef1 	bne	56f174 <_ZN9Character3dieEbb+0x138>
  56f5ac:	e30038b8 	movw	r3, #2232	; 0x8b8
  56f5b0:	e3a00b01 	mov	r0, #1024	; 0x400
  56f5b4:	e3a01000 	mov	r1, #0	; 0x0
  56f5b8:	e18460d3 	ldrd	r6, [r4, r3]
  56f5bc:	e0062000 	and	r2, r6, r0
  56f5c0:	e0073001 	and	r3, r7, r1
  56f5c4:	e3520b01 	cmp	r2, #1024	; 0x400
  56f5c8:	0a00003a 	beq	56f6b8 <_ZN9Character3dieEbb+0x67c>
  56f5cc:	e1a00004 	mov	r0, r4
  56f5d0:	ebffe8ab 	bl	569884 <_ZNK9Character13isInDeepWaterEv>
  56f5d4:	e250c000 	subs	ip, r0, #0	; 0x0
  56f5d8:	0a000020 	beq	56f660 <_ZN9Character3dieEbb+0x624>
  56f5dc:	e1a00004 	mov	r0, r4
  56f5e0:	e3a0103f 	mov	r1, #63	; 0x3f
  56f5e4:	eafffece 	b	56f124 <_ZN9Character3dieEbb+0xe8>
  56f5e8:	eb0e843a 	bl	9106d8 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  56f5ec:	e59f10e8 	ldr	r1, [pc, #232]	; 56f6dc <_ZN9Character3dieEbb+0x6a0>
  56f5f0:	e30021df 	movw	r2, #479	; 0x1df
  56f5f4:	e3a03001 	mov	r3, #1	; 0x1
  56f5f8:	e08f1001 	add	r1, pc, r1
  56f5fc:	e1a08000 	mov	r8, r0
  56f600:	e3a00f56 	mov	r0, #344	; 0x158
  56f604:	ebf87328 	bl	38c2ac <_Z11CustomAllocjPKcii>
  56f608:	e1a01008 	mov	r1, r8
  56f60c:	e1a0a000 	mov	sl, r0
  56f610:	ebff43fe 	bl	540610 <_ZN12SoundManagerC1ERN3vox9VoxEngineE>
  56f614:	e586a000 	str	sl, [r6]
  56f618:	eafffea6 	b	56f0b8 <_ZN9Character3dieEbb+0x7c>
  56f61c:	e5943000 	ldr	r3, [r4]
  56f620:	e1a00004 	mov	r0, r4
  56f624:	e3a01019 	mov	r1, #25	; 0x19
  56f628:	e1a0e00f 	mov	lr, pc
  56f62c:	e593f0d8 	ldr	pc, [r3, #216]
  56f630:	e5943778 	ldr	r3, [r4, #1912]
  56f634:	eafffef1 	b	56f200 <_ZN9Character3dieEbb+0x1c4>
  56f638:	e58dc004 	str	ip, [sp, #4]
  56f63c:	e1a00004 	mov	r0, r4
  56f640:	e59fc084 	ldr	ip, [pc, #132]	; 56f6cc <_ZN9Character3dieEbb+0x690>
  56f644:	e3a0103e 	mov	r1, #62	; 0x3e
  56f648:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  56f64c:	e3a0307d 	mov	r3, #125	; 0x7d
  56f650:	e795c00c 	ldr	ip, [r5, ip]
  56f654:	e58dc000 	str	ip, [sp]
  56f658:	eb001f08 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  56f65c:	eafffed4 	b	56f1b4 <_ZN9Character3dieEbb+0x178>
  56f660:	e58dc004 	str	ip, [sp, #4]
  56f664:	e1a00004 	mov	r0, r4
  56f668:	e59fc05c 	ldr	ip, [pc, #92]	; 56f6cc <_ZN9Character3dieEbb+0x690>
  56f66c:	e3a01040 	mov	r1, #64	; 0x40
  56f670:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  56f674:	e3a0307d 	mov	r3, #125	; 0x7d
  56f678:	e795c00c 	ldr	ip, [r5, ip]
  56f67c:	e58dc000 	str	ip, [sp]
  56f680:	eb001efe 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  56f684:	eafffeae 	b	56f144 <_ZN9Character3dieEbb+0x108>
  56f688:	e1a00006 	mov	r0, r6
  56f68c:	e3e01000 	mvn	r1, #0	; 0x0
  56f690:	ebf96fda 	bl	3cb600 <_ZN11LevelObject13showHighlightEi>
  56f694:	e59637dc 	ldr	r3, [r6, #2012]
  56f698:	eaffff7b 	b	56f48c <_ZN9Character3dieEbb+0x450>
  56f69c:	e59f8034 	ldr	r8, [pc, #52]	; 56f6d8 <_ZN9Character3dieEbb+0x69c>
  56f6a0:	e7950008 	ldr	r0, [r5, r8]
  56f6a4:	ebfbbd1a 	bl	45eb14 <_ZN18AchievementManager21recordNumPplBurntStatEv>
  56f6a8:	eaffff49 	b	56f3d4 <_ZN9Character3dieEbb+0x398>
  56f6ac:	e3530000 	cmp	r3, #0	; 0x0
  56f6b0:	1affffb5 	bne	56f58c <_ZN9Character3dieEbb+0x550>
  56f6b4:	eafffeae 	b	56f174 <_ZN9Character3dieEbb+0x138>
  56f6b8:	e3530000 	cmp	r3, #0	; 0x0
  56f6bc:	0afffeac 	beq	56f174 <_ZN9Character3dieEbb+0x138>
  56f6c0:	eaffffc1 	b	56f5cc <_ZN9Character3dieEbb+0x590>
  56f6c4:	00916448 	.word	0x00916448
  56f6c8:	00001ad4 	.word	0x00001ad4
  56f6cc:	00002340 	.word	0x00002340
  56f6d0:	00003748 	.word	0x00003748
  56f6d4:	00003600 	.word	0x00003600
  56f6d8:	00001670 	.word	0x00001670
  56f6dc:	007ba940 	.word	0x007ba940
