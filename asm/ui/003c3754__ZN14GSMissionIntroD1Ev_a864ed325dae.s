/* _ZN14GSMissionIntroD1Ev
 * GSMissionIntro::~GSMissionIntro()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3657
 * Address: 0x003c3754  Size: 0x94
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSMissionIntro
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 3657
 * Status: analysis listing
 */

003c3754 <_ZN14GSMissionIntroD1Ev>:
  3c3754:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  3c3758:	e59f4078 	ldr	r4, [pc, #120]	; 3c37d8 <_ZN14GSMissionIntroD1Ev+0x84>
  3c375c:	e59f3078 	ldr	r3, [pc, #120]	; 3c37dc <_ZN14GSMissionIntroD1Ev+0x88>
  3c3760:	e1a06000 	mov	r6, r0
  3c3764:	e08f4004 	add	r4, pc, r4
  3c3768:	e7943003 	ldr	r3, [r4, r3]
  3c376c:	e2833008 	add	r3, r3, #8	; 0x8
  3c3770:	e5803000 	str	r3, [r0]
  3c3774:	ebff1cdf 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3c3778:	eb017c91 	bl	4229c4 <_ZN11CHudManager4showEv>
  3c377c:	ebff3527 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  3c3780:	eb0646f9 	bl	55536c <_ZN13ScriptManager6resumeEv>
  3c3784:	ebff34a0 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3c3788:	e5903024 	ldr	r3, [r0, #36]
  3c378c:	e1a07000 	mov	r7, r0
  3c3790:	e3530000 	cmp	r3, #0	; 0x0
  3c3794:	0a000003 	beq	3c37a8 <_ZN14GSMissionIntroD1Ev+0x54>
  3c3798:	e1a00003 	mov	r0, r3
  3c379c:	e5933000 	ldr	r3, [r3]
  3c37a0:	e1a0e00f 	mov	lr, pc
  3c37a4:	e593f004 	ldr	pc, [r3, #4]
  3c37a8:	e59f3030 	ldr	r3, [pc, #48]	; 3c37e0 <_ZN14GSMissionIntroD1Ev+0x8c>
  3c37ac:	e3a05000 	mov	r5, #0	; 0x0
  3c37b0:	e3a01001 	mov	r1, #1	; 0x1
  3c37b4:	e5875024 	str	r5, [r7, #36]
  3c37b8:	e7943003 	ldr	r3, [r4, r3]
  3c37bc:	e5930000 	ldr	r0, [r3]
  3c37c0:	ebff55e4 	bl	398f58 <_ZN11Application10SetDrawAllEb>
  3c37c4:	e59f3018 	ldr	r3, [pc, #24]	; 3c37e4 <_ZN14GSMissionIntroD1Ev+0x90>
  3c37c8:	e1a00006 	mov	r0, r6
  3c37cc:	e7943003 	ldr	r3, [r4, r3]
  3c37d0:	e5c35000 	strb	r5, [r3]
  3c37d4:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  3c37d8:	00ac1d40 	.word	0x00ac1d40
  3c37dc:	00002688 	.word	0x00002688
  3c37e0:	000047e0 	.word	0x000047e0
  3c37e4:	00001b88 	.word	0x00001b88
