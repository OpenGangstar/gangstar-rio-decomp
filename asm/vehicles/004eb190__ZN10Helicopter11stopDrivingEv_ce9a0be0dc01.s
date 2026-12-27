/* _ZN10Helicopter11stopDrivingEv
 * Helicopter::stopDriving()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19156
 * Address: 0x004eb190  Size: 0x2a4
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Helicopter; source candidate from embedded path
 * Source file candidate: Helicopter.cpp
 * Section: .text
 * Alias symbol indices: 19156
 * Status: analysis listing
 */

004eb190 <_ZN10Helicopter11stopDrivingEv>:
  4eb190:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  4eb194:	e1a04000 	mov	r4, r0
  4eb198:	e5903000 	ldr	r3, [r0]
  4eb19c:	e24dd0d0 	sub	sp, sp, #208	; 0xd0
  4eb1a0:	e1a0e00f 	mov	lr, pc
  4eb1a4:	e593f0c4 	ldr	pc, [r3, #196]
  4eb1a8:	e1a00004 	mov	r0, r4
  4eb1ac:	eb04d3ed 	bl	620168 <_ZN7Vehicle11stopDrivingEv>
  4eb1b0:	e59f3264 	ldr	r3, [pc, #612]	; 4eb41c <_ZN10Helicopter11stopDrivingEv+0x28c>
  4eb1b4:	e79f6003 	ldr	r6, [pc, r3]
  4eb1b8:	e5965000 	ldr	r5, [r6]
  4eb1bc:	e3550000 	cmp	r5, #0	; 0x0
  4eb1c0:	0a00005d 	beq	4eb33c <_ZN10Helicopter11stopDrivingEv+0x1ac>
  4eb1c4:	e5d437e0 	ldrb	r3, [r4, #2016]
  4eb1c8:	e3530000 	cmp	r3, #0	; 0x0
  4eb1cc:	0a000010 	beq	4eb214 <_ZN10Helicopter11stopDrivingEv+0x84>
  4eb1d0:	e2847e89 	add	r7, r4, #2192	; 0x890
  4eb1d4:	e1a00005 	mov	r0, r5
  4eb1d8:	e1a01007 	mov	r1, r7
  4eb1dc:	eb015c7f 	bl	5423e0 <_ZN12SoundManager14isSoundPlayingERN3vox13EmitterHandleE>
  4eb1e0:	e2506000 	subs	r6, r0, #0	; 0x0
  4eb1e4:	0a000018 	beq	4eb24c <_ZN10Helicopter11stopDrivingEv+0xbc>
  4eb1e8:	e28d60c4 	add	r6, sp, #196	; 0xc4
  4eb1ec:	e1a01004 	mov	r1, r4
  4eb1f0:	e1a00006 	mov	r0, r6
  4eb1f4:	e5943000 	ldr	r3, [r4]
  4eb1f8:	e1a0e00f 	mov	lr, pc
  4eb1fc:	e593f06c 	ldr	pc, [r3, #108]
  4eb200:	e1a00005 	mov	r0, r5
  4eb204:	e1a01007 	mov	r1, r7
  4eb208:	e1a02006 	mov	r2, r6
  4eb20c:	eb015d7b 	bl	542800 <_ZN12SoundManager12setSourcePosERN3vox13EmitterHandleERKN6glitch4core8vector3dIfEE>
  4eb210:	ea00000b 	b	4eb244 <_ZN10Helicopter11stopDrivingEv+0xb4>
  4eb214:	e3a06000 	mov	r6, #0	; 0x0
  4eb218:	e1a00005 	mov	r0, r5
  4eb21c:	e5846094 	str	r6, [r4, #148]
  4eb220:	e2841e89 	add	r1, r4, #2192	; 0x890
  4eb224:	e5846090 	str	r6, [r4, #144]
  4eb228:	e1a02006 	mov	r2, r6
  4eb22c:	eb0158a4 	bl	5414c4 <_ZN12SoundManager4stopERN3vox13EmitterHandleEf>
  4eb230:	e5943838 	ldr	r3, [r4, #2104]
  4eb234:	e3530000 	cmp	r3, #0	; 0x0
  4eb238:	1a000017 	bne	4eb29c <_ZN10Helicopter11stopDrivingEv+0x10c>
  4eb23c:	e3a03003 	mov	r3, #3	; 0x3
  4eb240:	e5843838 	str	r3, [r4, #2104]
  4eb244:	e28dd0d0 	add	sp, sp, #208	; 0xd0
  4eb248:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  4eb24c:	e28d70b8 	add	r7, sp, #184	; 0xb8
  4eb250:	e1a01004 	mov	r1, r4
  4eb254:	e1a00007 	mov	r0, r7
  4eb258:	e5943000 	ldr	r3, [r4]
  4eb25c:	e1a0e00f 	mov	lr, pc
  4eb260:	e593f06c 	ldr	pc, [r3, #108]
  4eb264:	e59f21b4 	ldr	r2, [pc, #436]	; 4eb420 <_ZN10Helicopter11stopDrivingEv+0x290>
  4eb268:	e28d4060 	add	r4, sp, #96	; 0x60
  4eb26c:	e1a01005 	mov	r1, r5
  4eb270:	e1a00004 	mov	r0, r4
  4eb274:	e08f2002 	add	r2, pc, r2
  4eb278:	e1a03007 	mov	r3, r7
  4eb27c:	e3a0c001 	mov	ip, #1	; 0x1
  4eb280:	eddf7a64 	flds	s15, [pc, #400]
  4eb284:	e88d1040 	stm	sp, {r6, ip}
  4eb288:	edcd7a02 	fsts	s15, [sp, #8]
  4eb28c:	eb00c7f5 	bl	51d268 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x23ac>
  4eb290:	e1a00004 	mov	r0, r4
  4eb294:	eb10b557 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  4eb298:	eaffffe9 	b	4eb244 <_ZN10Helicopter11stopDrivingEv+0xb4>
  4eb29c:	e2847d21 	add	r7, r4, #2112	; 0x840
  4eb2a0:	e1a00005 	mov	r0, r5
  4eb2a4:	e1a01007 	mov	r1, r7
  4eb2a8:	eb015c4c 	bl	5423e0 <_ZN12SoundManager14isSoundPlayingERN3vox13EmitterHandleE>
  4eb2ac:	e3500000 	cmp	r0, #0	; 0x0
  4eb2b0:	0a00002e 	beq	4eb370 <_ZN10Helicopter11stopDrivingEv+0x1e0>
  4eb2b4:	e2846e86 	add	r6, r4, #2144	; 0x860
  4eb2b8:	e1a01007 	mov	r1, r7
  4eb2bc:	e1a00005 	mov	r0, r5
  4eb2c0:	e3a0243f 	mov	r2, #1056964608	; 0x3f000000
  4eb2c4:	e2866008 	add	r6, r6, #8	; 0x8
  4eb2c8:	eb01587d 	bl	5414c4 <_ZN12SoundManager4stopERN3vox13EmitterHandleEf>
  4eb2cc:	e1a00005 	mov	r0, r5
  4eb2d0:	e1a01006 	mov	r1, r6
  4eb2d4:	eb015c41 	bl	5423e0 <_ZN12SoundManager14isSoundPlayingERN3vox13EmitterHandleE>
  4eb2d8:	e2507000 	subs	r7, r0, #0	; 0x0
  4eb2dc:	1affffd6 	bne	4eb23c <_ZN10Helicopter11stopDrivingEv+0xac>
  4eb2e0:	e28da0ac 	add	sl, sp, #172	; 0xac
  4eb2e4:	e1a01004 	mov	r1, r4
  4eb2e8:	e1a0000a 	mov	r0, sl
  4eb2ec:	e5943000 	ldr	r3, [r4]
  4eb2f0:	e1a0e00f 	mov	lr, pc
  4eb2f4:	e593f06c 	ldr	pc, [r3, #108]
  4eb2f8:	eef67a00 	fconsts	s15, #96
  4eb2fc:	e59f2120 	ldr	r2, [pc, #288]	; 4eb424 <_ZN10Helicopter11stopDrivingEv+0x294>
  4eb300:	e28d8038 	add	r8, sp, #56	; 0x38
  4eb304:	e1a0300a 	mov	r3, sl
  4eb308:	e1a01005 	mov	r1, r5
  4eb30c:	e08f2002 	add	r2, pc, r2
  4eb310:	e1a00008 	mov	r0, r8
  4eb314:	e58d7004 	str	r7, [sp, #4]
  4eb318:	e58d7000 	str	r7, [sp]
  4eb31c:	edcd7a02 	fsts	s15, [sp, #8]
  4eb320:	eb00c7d0 	bl	51d268 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x23ac>
  4eb324:	e1a00006 	mov	r0, r6
  4eb328:	e1a01008 	mov	r1, r8
  4eb32c:	eb10b594 	bl	918984 <_ZN3vox13EmitterHandleaSERKS0_>
  4eb330:	e1a00008 	mov	r0, r8
  4eb334:	eb10b52f 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  4eb338:	eaffffbf 	b	4eb23c <_ZN10Helicopter11stopDrivingEv+0xac>
  4eb33c:	eb1094e5 	bl	9106d8 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  4eb340:	e59f10e0 	ldr	r1, [pc, #224]	; 4eb428 <_ZN10Helicopter11stopDrivingEv+0x298>
  4eb344:	e30021df 	movw	r2, #479	; 0x1df
  4eb348:	e3a03001 	mov	r3, #1	; 0x1
  4eb34c:	e08f1001 	add	r1, pc, r1
  4eb350:	e1a07000 	mov	r7, r0
  4eb354:	e3a00f56 	mov	r0, #344	; 0x158
  4eb358:	ebfa83d3 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4eb35c:	e1a01007 	mov	r1, r7
  4eb360:	e1a05000 	mov	r5, r0
  4eb364:	eb0154a9 	bl	540610 <_ZN12SoundManagerC1ERN3vox9VoxEngineE>
  4eb368:	e5865000 	str	r5, [r6]
  4eb36c:	eaffff94 	b	4eb1c4 <_ZN10Helicopter11stopDrivingEv+0x34>
  4eb370:	e2847e86 	add	r7, r4, #2144	; 0x860
  4eb374:	e1a00005 	mov	r0, r5
  4eb378:	e2877008 	add	r7, r7, #8	; 0x8
  4eb37c:	e1a01007 	mov	r1, r7
  4eb380:	eb015c16 	bl	5423e0 <_ZN12SoundManager14isSoundPlayingERN3vox13EmitterHandleE>
  4eb384:	e2508000 	subs	r8, r0, #0	; 0x0
  4eb388:	1affffab 	bne	4eb23c <_ZN10Helicopter11stopDrivingEv+0xac>
  4eb38c:	e59f3098 	ldr	r3, [pc, #152]	; 4eb42c <_ZN10Helicopter11stopDrivingEv+0x29c>
  4eb390:	e28d00a0 	add	r0, sp, #160	; 0xa0
  4eb394:	e28d9088 	add	r9, sp, #136	; 0x88
  4eb398:	e28da010 	add	sl, sp, #16	; 0x10
  4eb39c:	e79f3003 	ldr	r3, [pc, r3]
  4eb3a0:	e5933000 	ldr	r3, [r3]
  4eb3a4:	e1a01003 	mov	r1, r3
  4eb3a8:	e5933000 	ldr	r3, [r3]
  4eb3ac:	e1a0e00f 	mov	lr, pc
  4eb3b0:	e593f06c 	ldr	pc, [r3, #108]
  4eb3b4:	e28d0094 	add	r0, sp, #148	; 0x94
  4eb3b8:	e1a01004 	mov	r1, r4
  4eb3bc:	e5943000 	ldr	r3, [r4]
  4eb3c0:	e1a0e00f 	mov	lr, pc
  4eb3c4:	e593f06c 	ldr	pc, [r3, #108]
  4eb3c8:	e1a00009 	mov	r0, r9
  4eb3cc:	e1a01004 	mov	r1, r4
  4eb3d0:	e5943000 	ldr	r3, [r4]
  4eb3d4:	e1a0e00f 	mov	lr, pc
  4eb3d8:	e593f06c 	ldr	pc, [r3, #108]
  4eb3dc:	e59f204c 	ldr	r2, [pc, #76]	; 4eb430 <_ZN10Helicopter11stopDrivingEv+0x2a0>
  4eb3e0:	e1a03009 	mov	r3, r9
  4eb3e4:	e1a01005 	mov	r1, r5
  4eb3e8:	e08f2002 	add	r2, pc, r2
  4eb3ec:	e1a0000a 	mov	r0, sl
  4eb3f0:	e3a0c001 	mov	ip, #1	; 0x1
  4eb3f4:	e88d1100 	stm	sp, {r8, ip}
  4eb3f8:	e58d6008 	str	r6, [sp, #8]
  4eb3fc:	eb00c799 	bl	51d268 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x23ac>
  4eb400:	e1a00007 	mov	r0, r7
  4eb404:	e1a0100a 	mov	r1, sl
  4eb408:	eb10b55d 	bl	918984 <_ZN3vox13EmitterHandleaSERKS0_>
  4eb40c:	e1a0000a 	mov	r0, sl
  4eb410:	eb10b4f8 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  4eb414:	eaffff88 	b	4eb23c <_ZN10Helicopter11stopDrivingEv+0xac>
  4eb418:	00000000 	.word	0x00000000
  4eb41c:	0099bdc4 	.word	0x0099bdc4
  4eb420:	00858794 	.word	0x00858794
  4eb424:	00858720 	.word	0x00858720
  4eb428:	0083ebec 	.word	0x0083ebec
  4eb42c:	0099d850 	.word	0x0099d850
  4eb430:	00858644 	.word	0x00858644
