/* _ZN11CHudManager15setSteeringModeENS_12SteeringModeE
 * CHudManager::setSteeringMode(CHudManager::SteeringMode)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12631
 * Address: 0x0041f310  Size: 0x24c
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 12631
 * Status: analysis listing
 */

0041f310 <_ZN11CHudManager15setSteeringModeENS_12SteeringModeE>:
  41f310:	e3510702 	cmp	r1, #524288	; 0x80000
  41f314:	e92d43d0 	push	{r4, r6, r7, r8, r9, lr}
  41f318:	e1a04000 	mov	r4, r0
  41f31c:	e5801020 	str	r1, [r0, #32]
  41f320:	0a000070 	beq	41f4e8 <_ZN11CHudManager15setSteeringModeENS_12SteeringModeE+0x1d8>
  41f324:	e3510502 	cmp	r1, #8388608	; 0x800000
  41f328:	0a000047 	beq	41f44c <_ZN11CHudManager15setSteeringModeENS_12SteeringModeE+0x13c>
  41f32c:	e3510002 	cmp	r1, #2	; 0x2
  41f330:	0a000035 	beq	41f40c <_ZN11CHudManager15setSteeringModeENS_12SteeringModeE+0xfc>
  41f334:	e590300c 	ldr	r3, [r0, #12]
  41f338:	e3a06001 	mov	r6, #1	; 0x1
  41f33c:	e3a07000 	mov	r7, #0	; 0x0
  41f340:	e3510502 	cmp	r1, #8388608	; 0x800000
  41f344:	e1c380d8 	ldrd	r8, [r3, #8]
  41f348:	e1880006 	orr	r0, r8, r6
  41f34c:	e1891007 	orr	r1, r9, r7
  41f350:	e1c300f8 	strd	r0, [r3, #8]
  41f354:	e30f6ffd 	movw	r6, #65533	; 0xfffd
  41f358:	e594300c 	ldr	r3, [r4, #12]
  41f35c:	e34f6f77 	movt	r6, #65399	; 0xff77
  41f360:	e3e07000 	mvn	r7, #0	; 0x0
  41f364:	e1c380d8 	ldrd	r8, [r3, #8]
  41f368:	e0080006 	and	r0, r8, r6
  41f36c:	e0091007 	and	r1, r9, r7
  41f370:	e1c300f8 	strd	r0, [r3, #8]
  41f374:	0a000043 	beq	41f488 <_ZN11CHudManager15setSteeringModeENS_12SteeringModeE+0x178>
  41f378:	e594300c 	ldr	r3, [r4, #12]
  41f37c:	e3008008 	movw	r8, #8	; 0x8
  41f380:	e3002008 	movw	r2, #8	; 0x8
  41f384:	e3408030 	movt	r8, #48	; 0x30
  41f388:	e3402030 	movt	r2, #48	; 0x30
  41f38c:	e3a09000 	mov	r9, #0	; 0x0
  41f390:	e1c300d8 	ldrd	r0, [r3, #8]
  41f394:	e0006008 	and	r6, r0, r8
  41f398:	e0017009 	and	r7, r1, r9
  41f39c:	e1560002 	cmp	r6, r2
  41f3a0:	0a000063 	beq	41f534 <_ZN11CHudManager15setSteeringModeENS_12SteeringModeE+0x224>
  41f3a4:	e3008008 	movw	r8, #8	; 0x8
  41f3a8:	e3002008 	movw	r2, #8	; 0x8
  41f3ac:	e3408020 	movt	r8, #32	; 0x20
  41f3b0:	e3402020 	movt	r2, #32	; 0x20
  41f3b4:	e0006008 	and	r6, r0, r8
  41f3b8:	e3a09000 	mov	r9, #0	; 0x0
  41f3bc:	e1560002 	cmp	r6, r2
  41f3c0:	e0017009 	and	r7, r1, r9
  41f3c4:	0a000061 	beq	41f550 <_ZN11CHudManager15setSteeringModeENS_12SteeringModeE+0x240>
  41f3c8:	e1a00003 	mov	r0, r3
  41f3cc:	e5933000 	ldr	r3, [r3]
  41f3d0:	e1a0e00f 	mov	lr, pc
  41f3d4:	e593f008 	ldr	pc, [r3, #8]
  41f3d8:	e3500000 	cmp	r0, #0	; 0x0
  41f3dc:	08bd83d0 	popeq	{r4, r6, r7, r8, r9, pc}
  41f3e0:	e594300c 	ldr	r3, [r4, #12]
  41f3e4:	e1a00003 	mov	r0, r3
  41f3e8:	e5933000 	ldr	r3, [r3]
  41f3ec:	e1a0e00f 	mov	lr, pc
  41f3f0:	e593f004 	ldr	pc, [r3, #4]
  41f3f4:	e594300c 	ldr	r3, [r4, #12]
  41f3f8:	e1a00003 	mov	r0, r3
  41f3fc:	e5933000 	ldr	r3, [r3]
  41f400:	e1a0e00f 	mov	lr, pc
  41f404:	e593f000 	ldr	pc, [r3]
  41f408:	e8bd83d0 	pop	{r4, r6, r7, r8, r9, pc}
  41f40c:	e590300c 	ldr	r3, [r0, #12]
  41f410:	e3a06002 	mov	r6, #2	; 0x2
  41f414:	e3a07000 	mov	r7, #0	; 0x0
  41f418:	e1c380d8 	ldrd	r8, [r3, #8]
  41f41c:	e1880006 	orr	r0, r8, r6
  41f420:	e1891007 	orr	r1, r9, r7
  41f424:	e1c300f8 	strd	r0, [r3, #8]
  41f428:	e30f6ffe 	movw	r6, #65534	; 0xfffe
  41f42c:	e594300c 	ldr	r3, [r4, #12]
  41f430:	e34f6f77 	movt	r6, #65399	; 0xff77
  41f434:	e3e07000 	mvn	r7, #0	; 0x0
  41f438:	e1c380d8 	ldrd	r8, [r3, #8]
  41f43c:	e0080006 	and	r0, r8, r6
  41f440:	e0091007 	and	r1, r9, r7
  41f444:	e1c300f8 	strd	r0, [r3, #8]
  41f448:	eaffffca 	b	41f378 <_ZN11CHudManager15setSteeringModeENS_12SteeringModeE+0x68>
  41f44c:	e590300c 	ldr	r3, [r0, #12]
  41f450:	e3a06502 	mov	r6, #8388608	; 0x800000
  41f454:	e3a07000 	mov	r7, #0	; 0x0
  41f458:	e1c380d8 	ldrd	r8, [r3, #8]
  41f45c:	e1880006 	orr	r0, r8, r6
  41f460:	e1891007 	orr	r1, r9, r7
  41f464:	e1c300f8 	strd	r0, [r3, #8]
  41f468:	e30f6ffc 	movw	r6, #65532	; 0xfffc
  41f46c:	e594300c 	ldr	r3, [r4, #12]
  41f470:	e34f6ff7 	movt	r6, #65527	; 0xfff7
  41f474:	e3e07000 	mvn	r7, #0	; 0x0
  41f478:	e1c380d8 	ldrd	r8, [r3, #8]
  41f47c:	e0080006 	and	r0, r8, r6
  41f480:	e0091007 	and	r1, r9, r7
  41f484:	e1c300f8 	strd	r0, [r3, #8]
  41f488:	e594300c 	ldr	r3, [r4, #12]
  41f48c:	e30c8004 	movw	r8, #49156	; 0xc004
  41f490:	e30c2004 	movw	r2, #49156	; 0xc004
  41f494:	e3a09000 	mov	r9, #0	; 0x0
  41f498:	e1c300d8 	ldrd	r0, [r3, #8]
  41f49c:	e0006008 	and	r6, r0, r8
  41f4a0:	e0017009 	and	r7, r1, r9
  41f4a4:	e1560002 	cmp	r6, r2
  41f4a8:	0a00001e 	beq	41f528 <_ZN11CHudManager15setSteeringModeENS_12SteeringModeE+0x218>
  41f4ac:	e3088004 	movw	r8, #32772	; 0x8004
  41f4b0:	e3082004 	movw	r2, #32772	; 0x8004
  41f4b4:	e0006008 	and	r6, r0, r8
  41f4b8:	e3a09000 	mov	r9, #0	; 0x0
  41f4bc:	e1560002 	cmp	r6, r2
  41f4c0:	e0017009 	and	r7, r1, r9
  41f4c4:	1affffbf 	bne	41f3c8 <_ZN11CHudManager15setSteeringModeENS_12SteeringModeE+0xb8>
  41f4c8:	e3570000 	cmp	r7, #0	; 0x0
  41f4cc:	1affffbd 	bne	41f3c8 <_ZN11CHudManager15setSteeringModeENS_12SteeringModeE+0xb8>
  41f4d0:	e3001008 	movw	r1, #8	; 0x8
  41f4d4:	e1a00004 	mov	r0, r4
  41f4d8:	e3401030 	movt	r1, #48	; 0x30
  41f4dc:	eb00001e 	bl	41f55c <_ZN11CHudManager15setThrottleModeENS_12ThrottleModeE>
  41f4e0:	e594300c 	ldr	r3, [r4, #12]
  41f4e4:	eaffffb7 	b	41f3c8 <_ZN11CHudManager15setSteeringModeENS_12SteeringModeE+0xb8>
  41f4e8:	e590300c 	ldr	r3, [r0, #12]
  41f4ec:	e3a06702 	mov	r6, #524288	; 0x80000
  41f4f0:	e3a07000 	mov	r7, #0	; 0x0
  41f4f4:	e1c380d8 	ldrd	r8, [r3, #8]
  41f4f8:	e1880006 	orr	r0, r8, r6
  41f4fc:	e1891007 	orr	r1, r9, r7
  41f500:	e1c300f8 	strd	r0, [r3, #8]
  41f504:	e30f6ffc 	movw	r6, #65532	; 0xfffc
  41f508:	e594300c 	ldr	r3, [r4, #12]
  41f50c:	e34f6f7f 	movt	r6, #65407	; 0xff7f
  41f510:	e3e07000 	mvn	r7, #0	; 0x0
  41f514:	e1c380d8 	ldrd	r8, [r3, #8]
  41f518:	e0080006 	and	r0, r8, r6
  41f51c:	e0091007 	and	r1, r9, r7
  41f520:	e1c300f8 	strd	r0, [r3, #8]
  41f524:	eaffff93 	b	41f378 <_ZN11CHudManager15setSteeringModeENS_12SteeringModeE+0x68>
  41f528:	e3570000 	cmp	r7, #0	; 0x0
  41f52c:	0affffe7 	beq	41f4d0 <_ZN11CHudManager15setSteeringModeENS_12SteeringModeE+0x1c0>
  41f530:	eaffffdd 	b	41f4ac <_ZN11CHudManager15setSteeringModeENS_12SteeringModeE+0x19c>
  41f534:	e3570000 	cmp	r7, #0	; 0x0
  41f538:	1affff99 	bne	41f3a4 <_ZN11CHudManager15setSteeringModeENS_12SteeringModeE+0x94>
  41f53c:	e1a00004 	mov	r0, r4
  41f540:	e30c1004 	movw	r1, #49156	; 0xc004
  41f544:	eb000004 	bl	41f55c <_ZN11CHudManager15setThrottleModeENS_12ThrottleModeE>
  41f548:	e594300c 	ldr	r3, [r4, #12]
  41f54c:	eaffff9d 	b	41f3c8 <_ZN11CHudManager15setSteeringModeENS_12SteeringModeE+0xb8>
  41f550:	e3570000 	cmp	r7, #0	; 0x0
  41f554:	1affff9b 	bne	41f3c8 <_ZN11CHudManager15setSteeringModeENS_12SteeringModeE+0xb8>
  41f558:	eafffff7 	b	41f53c <_ZN11CHudManager15setSteeringModeENS_12SteeringModeE+0x22c>
