/* _ZN26MissionConditionStayWithinD1Ev
 * MissionConditionStayWithin::~MissionConditionStayWithin()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12769
 * Address: 0x0047f614  Size: 0x150
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:MissionConditionStayWithin
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 12769
 * Status: analysis listing
 */

0047f614 <_ZN26MissionConditionStayWithinD1Ev>:
  47f614:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  47f618:	e59f5138 	ldr	r5, [pc, #312]	; 47f758 <_ZN26MissionConditionStayWithinD1Ev+0x144>
  47f61c:	e59f3138 	ldr	r3, [pc, #312]	; 47f75c <_ZN26MissionConditionStayWithinD1Ev+0x148>
  47f620:	e1a04000 	mov	r4, r0
  47f624:	e08f5005 	add	r5, pc, r5
  47f628:	e5900004 	ldr	r0, [r0, #4]
  47f62c:	e24dd008 	sub	sp, sp, #8	; 0x8
  47f630:	e3a01000 	mov	r1, #0	; 0x0
  47f634:	e7953003 	ldr	r3, [r5, r3]
  47f638:	e3a02001 	mov	r2, #1	; 0x1
  47f63c:	e2833008 	add	r3, r3, #8	; 0x8
  47f640:	e5843000 	str	r3, [r4]
  47f644:	ebfe83af 	bl	420508 <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  47f648:	ebfc44ef 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  47f64c:	e5948004 	ldr	r8, [r4, #4]
  47f650:	e1a07000 	mov	r7, r0
  47f654:	e5b7a0fc 	ldr	sl, [r7, #252]!
  47f658:	e15a0007 	cmp	sl, r7
  47f65c:	0a000007 	beq	47f680 <_ZN26MissionConditionStayWithinD1Ev+0x6c>
  47f660:	e59a3008 	ldr	r3, [sl, #8]
  47f664:	e59a6000 	ldr	r6, [sl]
  47f668:	e1580003 	cmp	r8, r3
  47f66c:	0a000026 	beq	47f70c <_ZN26MissionConditionStayWithinD1Ev+0xf8>
  47f670:	e1570006 	cmp	r7, r6
  47f674:	e1a0a006 	mov	sl, r6
  47f678:	1afffff8 	bne	47f660 <_ZN26MissionConditionStayWithinD1Ev+0x4c>
  47f67c:	e5948004 	ldr	r8, [r4, #4]
  47f680:	e1a00008 	mov	r0, r8
  47f684:	e3e01000 	mvn	r1, #0	; 0x0
  47f688:	ebfd2fdc 	bl	3cb600 <_ZN11LevelObject13showHighlightEi>
  47f68c:	e5946004 	ldr	r6, [r4, #4]
  47f690:	e3a01000 	mov	r1, #0	; 0x0
  47f694:	e3a00002 	mov	r0, #2	; 0x2
  47f698:	e596304c 	ldr	r3, [r6, #76]
  47f69c:	e1c381d8 	ldrd	r8, [r3, #24]
  47f6a0:	e0082000 	and	r2, r8, r0
  47f6a4:	e0093001 	and	r3, r9, r1
  47f6a8:	e1921003 	orrs	r1, r2, r3
  47f6ac:	1a00001c 	bne	47f724 <_ZN26MissionConditionStayWithinD1Ev+0x110>
  47f6b0:	ebfc44d5 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  47f6b4:	e5903004 	ldr	r3, [r0, #4]
  47f6b8:	e3530000 	cmp	r3, #0	; 0x0
  47f6bc:	0a00000b 	beq	47f6f0 <_ZN26MissionConditionStayWithinD1Ev+0xdc>
  47f6c0:	ebfc44d1 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  47f6c4:	e3a0c000 	mov	ip, #0	; 0x0
  47f6c8:	e1a0100c 	mov	r1, ip
  47f6cc:	e1a0200c 	mov	r2, ip
  47f6d0:	e1a0300c 	mov	r3, ip
  47f6d4:	e5900004 	ldr	r0, [r0, #4]
  47f6d8:	e58dc000 	str	ip, [sp]
  47f6dc:	eb04f73b 	bl	5bd3d0 <_ZN16InGameTextLayout8setTimerEbiii>
  47f6e0:	ebfc44c9 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  47f6e4:	e3e01000 	mvn	r1, #0	; 0x0
  47f6e8:	e5900004 	ldr	r0, [r0, #4]
  47f6ec:	eb04f777 	bl	5bd4d0 <_ZN16InGameTextLayout10setWarningEi>
  47f6f0:	e59f3068 	ldr	r3, [pc, #104]	; 47f760 <_ZN26MissionConditionStayWithinD1Ev+0x14c>
  47f6f4:	e3a02000 	mov	r2, #0	; 0x0
  47f6f8:	e1a00004 	mov	r0, r4
  47f6fc:	e7953003 	ldr	r3, [r5, r3]
  47f700:	e5832000 	str	r2, [r3]
  47f704:	e28dd008 	add	sp, sp, #8	; 0x8
  47f708:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  47f70c:	e1a0000a 	mov	r0, sl
  47f710:	eb1eef48 	bl	c3b438 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fc>
  47f714:	e1a0000a 	mov	r0, sl
  47f718:	e3a01000 	mov	r1, #0	; 0x0
  47f71c:	ebfc3317 	bl	38c380 <_Z10CustomFreePvi>
  47f720:	eaffffd2 	b	47f670 <_ZN26MissionConditionStayWithinD1Ev+0x5c>
  47f724:	e5963000 	ldr	r3, [r6]
  47f728:	e1a00006 	mov	r0, r6
  47f72c:	e1a0e00f 	mov	lr, pc
  47f730:	e593f140 	ldr	pc, [r3, #320]
  47f734:	e3500000 	cmp	r0, #0	; 0x0
  47f738:	0affffdc 	beq	47f6b0 <_ZN26MissionConditionStayWithinD1Ev+0x9c>
  47f73c:	e1a00006 	mov	r0, r6
  47f740:	e5963000 	ldr	r3, [r6]
  47f744:	e1a0e00f 	mov	lr, pc
  47f748:	e593f140 	ldr	pc, [r3, #320]
  47f74c:	e3e01000 	mvn	r1, #0	; 0x0
  47f750:	ebfd2faa 	bl	3cb600 <_ZN11LevelObject13showHighlightEi>
  47f754:	eaffffd5 	b	47f6b0 <_ZN26MissionConditionStayWithinD1Ev+0x9c>
  47f758:	00a05e80 	.word	0x00a05e80
  47f75c:	00002c9c 	.word	0x00002c9c
  47f760:	000020d8 	.word	0x000020d8
