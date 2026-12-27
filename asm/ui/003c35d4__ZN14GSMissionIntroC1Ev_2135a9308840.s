/* _ZN14GSMissionIntroC1Ev
 * GSMissionIntro::GSMissionIntro()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33529
 * Address: 0x003c35d4  Size: 0xec
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSMissionIntro
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 33529
 * Status: analysis listing
 */

003c35d4 <_ZN14GSMissionIntroC1Ev>:
  3c35d4:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  3c35d8:	eddf7a32 	flds	s15, [pc, #200]
  3c35dc:	e59f40c8 	ldr	r4, [pc, #200]	; 3c36ac <_ZN14GSMissionIntroC1Ev+0xd8>
  3c35e0:	edc07a01 	fsts	s15, [r0, #4]
  3c35e4:	e59f20c4 	ldr	r2, [pc, #196]	; 3c36b0 <_ZN14GSMissionIntroC1Ev+0xdc>
  3c35e8:	e1a05000 	mov	r5, r0
  3c35ec:	e08f4004 	add	r4, pc, r4
  3c35f0:	e59f30bc 	ldr	r3, [pc, #188]	; 3c36b4 <_ZN14GSMissionIntroC1Ev+0xe0>
  3c35f4:	e7942002 	ldr	r2, [r4, r2]
  3c35f8:	e7943003 	ldr	r3, [r4, r3]
  3c35fc:	e2833008 	add	r3, r3, #8	; 0x8
  3c3600:	e5803000 	str	r3, [r0]
  3c3604:	e5920000 	ldr	r0, [r2]
  3c3608:	eb05afe2 	bl	52f598 <_ZN15TouchScreenBase5clearEv>
  3c360c:	ebff1d39 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3c3610:	eb017df0 	bl	422dd8 <_ZN11CHudManager4hideEv>
  3c3614:	ebff1d37 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3c3618:	eb018458 	bl	424780 <_ZN11CHudManager16deactivateScreenEv>
  3c361c:	ebff34fa 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3c3620:	e5903004 	ldr	r3, [r0, #4]
  3c3624:	e3530000 	cmp	r3, #0	; 0x0
  3c3628:	0a000002 	beq	3c3638 <_ZN14GSMissionIntroC1Ev+0x64>
  3c362c:	ebff34f6 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3c3630:	e5900004 	ldr	r0, [r0, #4]
  3c3634:	eb07ee39 	bl	5bef20 <_ZN16InGameTextLayout12clearAllTextEv>
  3c3638:	ebff34f3 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3c363c:	e1a06000 	mov	r6, r0
  3c3640:	e5900004 	ldr	r0, [r0, #4]
  3c3644:	eb07ee35 	bl	5bef20 <_ZN16InGameTextLayout12clearAllTextEv>
  3c3648:	e5963024 	ldr	r3, [r6, #36]
  3c364c:	e3530000 	cmp	r3, #0	; 0x0
  3c3650:	0a000005 	beq	3c366c <_ZN14GSMissionIntroC1Ev+0x98>
  3c3654:	e59f305c 	ldr	r3, [pc, #92]	; 3c36b8 <_ZN14GSMissionIntroC1Ev+0xe4>
  3c3658:	e3a02001 	mov	r2, #1	; 0x1
  3c365c:	e1a00005 	mov	r0, r5
  3c3660:	e7943003 	ldr	r3, [r4, r3]
  3c3664:	e5c32000 	strb	r2, [r3]
  3c3668:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  3c366c:	e59f1048 	ldr	r1, [pc, #72]	; 3c36bc <_ZN14GSMissionIntroC1Ev+0xe8>
  3c3670:	e30024ac 	movw	r2, #1196	; 0x4ac
  3c3674:	e3a03001 	mov	r3, #1	; 0x1
  3c3678:	e3a0000c 	mov	r0, #12	; 0xc
  3c367c:	e08f1001 	add	r1, pc, r1
  3c3680:	ebff2309 	bl	38c2ac <_Z11CustomAllocjPKcii>
  3c3684:	e1a07000 	mov	r7, r0
  3c3688:	eb0803a4 	bl	5c4520 <_ZN18MissionIntroLayoutC1Ev>
  3c368c:	e59f3024 	ldr	r3, [pc, #36]	; 3c36b8 <_ZN14GSMissionIntroC1Ev+0xe4>
  3c3690:	e3a02001 	mov	r2, #1	; 0x1
  3c3694:	e5867024 	str	r7, [r6, #36]
  3c3698:	e1a00005 	mov	r0, r5
  3c369c:	e7943003 	ldr	r3, [r4, r3]
  3c36a0:	e5c32000 	strb	r2, [r3]
  3c36a4:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  3c36a8:	00000000 	.word	0x00000000
  3c36ac:	00ac1eb8 	.word	0x00ac1eb8
  3c36b0:	00000654 	.word	0x00000654
  3c36b4:	00002688 	.word	0x00002688
  3c36b8:	00001b88 	.word	0x00001b88
  3c36bc:	00969cc4 	.word	0x00969cc4
