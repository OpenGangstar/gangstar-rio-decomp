/* _ZN26MissionConditionStayWithinD2Ev
 * MissionConditionStayWithin::~MissionConditionStayWithin()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22528
 * Address: 0x0047f4c4  Size: 0x150
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:MissionConditionStayWithin
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22528
 * Status: analysis listing
 */

0047f4c4 <_ZN26MissionConditionStayWithinD2Ev>:
  47f4c4:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  47f4c8:	e59f5138 	ldr	r5, [pc, #312]	; 47f608 <_ZN26MissionConditionStayWithinD2Ev+0x144>
  47f4cc:	e59f3138 	ldr	r3, [pc, #312]	; 47f60c <_ZN26MissionConditionStayWithinD2Ev+0x148>
  47f4d0:	e1a04000 	mov	r4, r0
  47f4d4:	e08f5005 	add	r5, pc, r5
  47f4d8:	e5900004 	ldr	r0, [r0, #4]
  47f4dc:	e24dd008 	sub	sp, sp, #8	; 0x8
  47f4e0:	e3a01000 	mov	r1, #0	; 0x0
  47f4e4:	e7953003 	ldr	r3, [r5, r3]
  47f4e8:	e3a02001 	mov	r2, #1	; 0x1
  47f4ec:	e2833008 	add	r3, r3, #8	; 0x8
  47f4f0:	e5843000 	str	r3, [r4]
  47f4f4:	ebfe8403 	bl	420508 <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  47f4f8:	ebfc4543 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  47f4fc:	e5948004 	ldr	r8, [r4, #4]
  47f500:	e1a07000 	mov	r7, r0
  47f504:	e5b7a0fc 	ldr	sl, [r7, #252]!
  47f508:	e15a0007 	cmp	sl, r7
  47f50c:	0a000007 	beq	47f530 <_ZN26MissionConditionStayWithinD2Ev+0x6c>
  47f510:	e59a3008 	ldr	r3, [sl, #8]
  47f514:	e59a6000 	ldr	r6, [sl]
  47f518:	e1580003 	cmp	r8, r3
  47f51c:	0a000026 	beq	47f5bc <_ZN26MissionConditionStayWithinD2Ev+0xf8>
  47f520:	e1570006 	cmp	r7, r6
  47f524:	e1a0a006 	mov	sl, r6
  47f528:	1afffff8 	bne	47f510 <_ZN26MissionConditionStayWithinD2Ev+0x4c>
  47f52c:	e5948004 	ldr	r8, [r4, #4]
  47f530:	e1a00008 	mov	r0, r8
  47f534:	e3e01000 	mvn	r1, #0	; 0x0
  47f538:	ebfd3030 	bl	3cb600 <_ZN11LevelObject13showHighlightEi>
  47f53c:	e5946004 	ldr	r6, [r4, #4]
  47f540:	e3a01000 	mov	r1, #0	; 0x0
  47f544:	e3a00002 	mov	r0, #2	; 0x2
  47f548:	e596304c 	ldr	r3, [r6, #76]
  47f54c:	e1c381d8 	ldrd	r8, [r3, #24]
  47f550:	e0082000 	and	r2, r8, r0
  47f554:	e0093001 	and	r3, r9, r1
  47f558:	e1921003 	orrs	r1, r2, r3
  47f55c:	1a00001c 	bne	47f5d4 <_ZN26MissionConditionStayWithinD2Ev+0x110>
  47f560:	ebfc4529 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  47f564:	e5903004 	ldr	r3, [r0, #4]
  47f568:	e3530000 	cmp	r3, #0	; 0x0
  47f56c:	0a00000b 	beq	47f5a0 <_ZN26MissionConditionStayWithinD2Ev+0xdc>
  47f570:	ebfc4525 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  47f574:	e3a0c000 	mov	ip, #0	; 0x0
  47f578:	e1a0100c 	mov	r1, ip
  47f57c:	e1a0200c 	mov	r2, ip
  47f580:	e1a0300c 	mov	r3, ip
  47f584:	e5900004 	ldr	r0, [r0, #4]
  47f588:	e58dc000 	str	ip, [sp]
  47f58c:	eb04f78f 	bl	5bd3d0 <_ZN16InGameTextLayout8setTimerEbiii>
  47f590:	ebfc451d 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  47f594:	e3e01000 	mvn	r1, #0	; 0x0
  47f598:	e5900004 	ldr	r0, [r0, #4]
  47f59c:	eb04f7cb 	bl	5bd4d0 <_ZN16InGameTextLayout10setWarningEi>
  47f5a0:	e59f3068 	ldr	r3, [pc, #104]	; 47f610 <_ZN26MissionConditionStayWithinD2Ev+0x14c>
  47f5a4:	e3a02000 	mov	r2, #0	; 0x0
  47f5a8:	e1a00004 	mov	r0, r4
  47f5ac:	e7953003 	ldr	r3, [r5, r3]
  47f5b0:	e5832000 	str	r2, [r3]
  47f5b4:	e28dd008 	add	sp, sp, #8	; 0x8
  47f5b8:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  47f5bc:	e1a0000a 	mov	r0, sl
  47f5c0:	eb1eef9c 	bl	c3b438 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fc>
  47f5c4:	e1a0000a 	mov	r0, sl
  47f5c8:	e3a01000 	mov	r1, #0	; 0x0
  47f5cc:	ebfc336b 	bl	38c380 <_Z10CustomFreePvi>
  47f5d0:	eaffffd2 	b	47f520 <_ZN26MissionConditionStayWithinD2Ev+0x5c>
  47f5d4:	e5963000 	ldr	r3, [r6]
  47f5d8:	e1a00006 	mov	r0, r6
  47f5dc:	e1a0e00f 	mov	lr, pc
  47f5e0:	e593f140 	ldr	pc, [r3, #320]
  47f5e4:	e3500000 	cmp	r0, #0	; 0x0
  47f5e8:	0affffdc 	beq	47f560 <_ZN26MissionConditionStayWithinD2Ev+0x9c>
  47f5ec:	e1a00006 	mov	r0, r6
  47f5f0:	e5963000 	ldr	r3, [r6]
  47f5f4:	e1a0e00f 	mov	lr, pc
  47f5f8:	e593f140 	ldr	pc, [r3, #320]
  47f5fc:	e3e01000 	mvn	r1, #0	; 0x0
  47f600:	ebfd2ffe 	bl	3cb600 <_ZN11LevelObject13showHighlightEi>
  47f604:	eaffffd5 	b	47f560 <_ZN26MissionConditionStayWithinD2Ev+0x9c>
  47f608:	00a05fd0 	.word	0x00a05fd0
  47f60c:	00002c9c 	.word	0x00002c9c
  47f610:	000020d8 	.word	0x000020d8
