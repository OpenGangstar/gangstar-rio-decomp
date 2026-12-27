/* _ZN14GSMissionIntroD2Ev
 * GSMissionIntro::~GSMissionIntro()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15477
 * Address: 0x003c36c0  Size: 0x94
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSMissionIntro
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 15477
 * Status: analysis listing
 */

003c36c0 <_ZN14GSMissionIntroD2Ev>:
  3c36c0:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  3c36c4:	e59f4078 	ldr	r4, [pc, #120]	; 3c3744 <_ZN14GSMissionIntroD2Ev+0x84>
  3c36c8:	e59f3078 	ldr	r3, [pc, #120]	; 3c3748 <_ZN14GSMissionIntroD2Ev+0x88>
  3c36cc:	e1a06000 	mov	r6, r0
  3c36d0:	e08f4004 	add	r4, pc, r4
  3c36d4:	e7943003 	ldr	r3, [r4, r3]
  3c36d8:	e2833008 	add	r3, r3, #8	; 0x8
  3c36dc:	e5803000 	str	r3, [r0]
  3c36e0:	ebff1d04 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3c36e4:	eb017cb6 	bl	4229c4 <_ZN11CHudManager4showEv>
  3c36e8:	ebff354c 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  3c36ec:	eb06471e 	bl	55536c <_ZN13ScriptManager6resumeEv>
  3c36f0:	ebff34c5 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3c36f4:	e5903024 	ldr	r3, [r0, #36]
  3c36f8:	e1a07000 	mov	r7, r0
  3c36fc:	e3530000 	cmp	r3, #0	; 0x0
  3c3700:	0a000003 	beq	3c3714 <_ZN14GSMissionIntroD2Ev+0x54>
  3c3704:	e1a00003 	mov	r0, r3
  3c3708:	e5933000 	ldr	r3, [r3]
  3c370c:	e1a0e00f 	mov	lr, pc
  3c3710:	e593f004 	ldr	pc, [r3, #4]
  3c3714:	e59f3030 	ldr	r3, [pc, #48]	; 3c374c <_ZN14GSMissionIntroD2Ev+0x8c>
  3c3718:	e3a05000 	mov	r5, #0	; 0x0
  3c371c:	e3a01001 	mov	r1, #1	; 0x1
  3c3720:	e5875024 	str	r5, [r7, #36]
  3c3724:	e7943003 	ldr	r3, [r4, r3]
  3c3728:	e5930000 	ldr	r0, [r3]
  3c372c:	ebff5609 	bl	398f58 <_ZN11Application10SetDrawAllEb>
  3c3730:	e59f3018 	ldr	r3, [pc, #24]	; 3c3750 <_ZN14GSMissionIntroD2Ev+0x90>
  3c3734:	e1a00006 	mov	r0, r6
  3c3738:	e7943003 	ldr	r3, [r4, r3]
  3c373c:	e5c35000 	strb	r5, [r3]
  3c3740:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  3c3744:	00ac1dd4 	.word	0x00ac1dd4
  3c3748:	00002688 	.word	0x00002688
  3c374c:	000047e0 	.word	0x000047e0
  3c3750:	00001b88 	.word	0x00001b88
