/* _ZN14GSMissionIntroC2Ev
 * GSMissionIntro::GSMissionIntro()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8150
 * Address: 0x003c34e8  Size: 0xec
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSMissionIntro
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8150
 * Status: analysis listing
 */

003c34e8 <_ZN14GSMissionIntroC2Ev>:
  3c34e8:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  3c34ec:	eddf7a32 	flds	s15, [pc, #200]
  3c34f0:	e59f40c8 	ldr	r4, [pc, #200]	; 3c35c0 <_ZN14GSMissionIntroC2Ev+0xd8>
  3c34f4:	edc07a01 	fsts	s15, [r0, #4]
  3c34f8:	e59f20c4 	ldr	r2, [pc, #196]	; 3c35c4 <_ZN14GSMissionIntroC2Ev+0xdc>
  3c34fc:	e1a05000 	mov	r5, r0
  3c3500:	e08f4004 	add	r4, pc, r4
  3c3504:	e59f30bc 	ldr	r3, [pc, #188]	; 3c35c8 <_ZN14GSMissionIntroC2Ev+0xe0>
  3c3508:	e7942002 	ldr	r2, [r4, r2]
  3c350c:	e7943003 	ldr	r3, [r4, r3]
  3c3510:	e2833008 	add	r3, r3, #8	; 0x8
  3c3514:	e5803000 	str	r3, [r0]
  3c3518:	e5920000 	ldr	r0, [r2]
  3c351c:	eb05b01d 	bl	52f598 <_ZN15TouchScreenBase5clearEv>
  3c3520:	ebff1d74 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3c3524:	eb017e2b 	bl	422dd8 <_ZN11CHudManager4hideEv>
  3c3528:	ebff1d72 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3c352c:	eb018493 	bl	424780 <_ZN11CHudManager16deactivateScreenEv>
  3c3530:	ebff3535 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3c3534:	e5903004 	ldr	r3, [r0, #4]
  3c3538:	e3530000 	cmp	r3, #0	; 0x0
  3c353c:	0a000002 	beq	3c354c <_ZN14GSMissionIntroC2Ev+0x64>
  3c3540:	ebff3531 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3c3544:	e5900004 	ldr	r0, [r0, #4]
  3c3548:	eb07ee74 	bl	5bef20 <_ZN16InGameTextLayout12clearAllTextEv>
  3c354c:	ebff352e 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3c3550:	e1a06000 	mov	r6, r0
  3c3554:	e5900004 	ldr	r0, [r0, #4]
  3c3558:	eb07ee70 	bl	5bef20 <_ZN16InGameTextLayout12clearAllTextEv>
  3c355c:	e5963024 	ldr	r3, [r6, #36]
  3c3560:	e3530000 	cmp	r3, #0	; 0x0
  3c3564:	0a000005 	beq	3c3580 <_ZN14GSMissionIntroC2Ev+0x98>
  3c3568:	e59f305c 	ldr	r3, [pc, #92]	; 3c35cc <_ZN14GSMissionIntroC2Ev+0xe4>
  3c356c:	e3a02001 	mov	r2, #1	; 0x1
  3c3570:	e1a00005 	mov	r0, r5
  3c3574:	e7943003 	ldr	r3, [r4, r3]
  3c3578:	e5c32000 	strb	r2, [r3]
  3c357c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  3c3580:	e59f1048 	ldr	r1, [pc, #72]	; 3c35d0 <_ZN14GSMissionIntroC2Ev+0xe8>
  3c3584:	e30024ac 	movw	r2, #1196	; 0x4ac
  3c3588:	e3a03001 	mov	r3, #1	; 0x1
  3c358c:	e3a0000c 	mov	r0, #12	; 0xc
  3c3590:	e08f1001 	add	r1, pc, r1
  3c3594:	ebff2344 	bl	38c2ac <_Z11CustomAllocjPKcii>
  3c3598:	e1a07000 	mov	r7, r0
  3c359c:	eb0803df 	bl	5c4520 <_ZN18MissionIntroLayoutC1Ev>
  3c35a0:	e59f3024 	ldr	r3, [pc, #36]	; 3c35cc <_ZN14GSMissionIntroC2Ev+0xe4>
  3c35a4:	e3a02001 	mov	r2, #1	; 0x1
  3c35a8:	e5867024 	str	r7, [r6, #36]
  3c35ac:	e1a00005 	mov	r0, r5
  3c35b0:	e7943003 	ldr	r3, [r4, r3]
  3c35b4:	e5c32000 	strb	r2, [r3]
  3c35b8:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  3c35bc:	00000000 	.word	0x00000000
  3c35c0:	00ac1fa4 	.word	0x00ac1fa4
  3c35c4:	00000654 	.word	0x00000654
  3c35c8:	00002688 	.word	0x00002688
  3c35cc:	00001b88 	.word	0x00001b88
  3c35d0:	00969db0 	.word	0x00969db0
