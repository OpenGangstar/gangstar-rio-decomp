/* _ZN9GSFailure4ctorEPK12StateMachine
 * GSFailure::ctor(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31828
 * Address: 0x003c056c  Size: 0x1cc
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSFailure
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31828
 * Status: analysis listing
 */

003c056c <_ZN9GSFailure4ctorEPK12StateMachine>:
  3c056c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  3c0570:	e59f41a0 	ldr	r4, [pc, #416]	; 3c0718 <_ZN9GSFailure4ctorEPK12StateMachine+0x1ac>
  3c0574:	e59f31a0 	ldr	r3, [pc, #416]	; 3c071c <_ZN9GSFailure4ctorEPK12StateMachine+0x1b0>
  3c0578:	e1a05000 	mov	r5, r0
  3c057c:	e08f4004 	add	r4, pc, r4
  3c0580:	e7943003 	ldr	r3, [r4, r3]
  3c0584:	e5d33000 	ldrb	r3, [r3]
  3c0588:	e3530000 	cmp	r3, #0	; 0x0
  3c058c:	0a000006 	beq	3c05ac <_ZN9GSFailure4ctorEPK12StateMachine+0x40>
  3c0590:	e59f2188 	ldr	r2, [pc, #392]	; 3c0720 <_ZN9GSFailure4ctorEPK12StateMachine+0x1b4>
  3c0594:	e3a03000 	mov	r3, #0	; 0x0
  3c0598:	e7941002 	ldr	r1, [r4, r2]
  3c059c:	e59f2180 	ldr	r2, [pc, #384]	; 3c0724 <_ZN9GSFailure4ctorEPK12StateMachine+0x1b8>
  3c05a0:	e5c13000 	strb	r3, [r1]
  3c05a4:	e7942002 	ldr	r2, [r4, r2]
  3c05a8:	e5c23000 	strb	r3, [r2]
  3c05ac:	e59f3174 	ldr	r3, [pc, #372]	; 3c0728 <_ZN9GSFailure4ctorEPK12StateMachine+0x1bc>
  3c05b0:	e7943003 	ldr	r3, [r4, r3]
  3c05b4:	e5930000 	ldr	r0, [r3]
  3c05b8:	eb05bbf6 	bl	52f598 <_ZN15TouchScreenBase5clearEv>
  3c05bc:	ebff294d 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3c05c0:	eb018a04 	bl	422dd8 <_ZN11CHudManager4hideEv>
  3c05c4:	ebff294b 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3c05c8:	ebff4194 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  3c05cc:	eb065363 	bl	555360 <_ZN13ScriptManager5pauseEv>
  3c05d0:	eb065d6e 	bl	557b90 <_ZN13ScriptManager15getFailureCauseEv>
  3c05d4:	e3100002 	tst	r0, #2	; 0x2
  3c05d8:	1a000026 	bne	3c0678 <_ZN9GSFailure4ctorEPK12StateMachine+0x10c>
  3c05dc:	ebff410a 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3c05e0:	e1a06000 	mov	r6, r0
  3c05e4:	e5900004 	ldr	r0, [r0, #4]
  3c05e8:	eb07fa4c 	bl	5bef20 <_ZN16InGameTextLayout12clearAllTextEv>
  3c05ec:	e5963020 	ldr	r3, [r6, #32]
  3c05f0:	e3530000 	cmp	r3, #0	; 0x0
  3c05f4:	0a00003d 	beq	3c06f0 <_ZN9GSFailure4ctorEPK12StateMachine+0x184>
  3c05f8:	ebff293e 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3c05fc:	eb01905f 	bl	424780 <_ZN11CHudManager16deactivateScreenEv>
  3c0600:	e3a03ffa 	mov	r3, #1000	; 0x3e8
  3c0604:	e5853008 	str	r3, [r5, #8]
  3c0608:	eb065d60 	bl	557b90 <_ZN13ScriptManager15getFailureCauseEv>
  3c060c:	e3100002 	tst	r0, #2	; 0x2
  3c0610:	0a000027 	beq	3c06b4 <_ZN9GSFailure4ctorEPK12StateMachine+0x148>
  3c0614:	e59f6110 	ldr	r6, [pc, #272]	; 3c072c <_ZN9GSFailure4ctorEPK12StateMachine+0x1c0>
  3c0618:	e7943006 	ldr	r3, [r4, r6]
  3c061c:	e5933000 	ldr	r3, [r3]
  3c0620:	e1a00003 	mov	r0, r3
  3c0624:	e5933000 	ldr	r3, [r3]
  3c0628:	e1a0e00f 	mov	lr, pc
  3c062c:	e593f140 	ldr	pc, [r3, #320]
  3c0630:	e3500000 	cmp	r0, #0	; 0x0
  3c0634:	e585000c 	str	r0, [r5, #12]
  3c0638:	0a00000a 	beq	3c0668 <_ZN9GSFailure4ctorEPK12StateMachine+0xfc>
  3c063c:	ebff41bb 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  3c0640:	e59030c4 	ldr	r3, [r0, #196]
  3c0644:	e2033001 	and	r3, r3, #1	; 0x1
  3c0648:	e5c53010 	strb	r3, [r5, #16]
  3c064c:	e3530000 	cmp	r3, #0	; 0x0
  3c0650:	1a000020 	bne	3c06d8 <_ZN9GSFailure4ctorEPK12StateMachine+0x16c>
  3c0654:	e595300c 	ldr	r3, [r5, #12]
  3c0658:	e1a00003 	mov	r0, r3
  3c065c:	e5933000 	ldr	r3, [r3]
  3c0660:	e1a0e00f 	mov	lr, pc
  3c0664:	e593f0c4 	ldr	pc, [r3, #196]
  3c0668:	e7943006 	ldr	r3, [r4, r6]
  3c066c:	e5930000 	ldr	r0, [r3]
  3c0670:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  3c0674:	ea03d5ca 	b	4b5da4 <_ZN6Player9clearGotoEv>
  3c0678:	e59f20b0 	ldr	r2, [pc, #176]	; 3c0730 <_ZN9GSFailure4ctorEPK12StateMachine+0x1c4>
  3c067c:	e3073abc 	movw	r3, #31420	; 0x7abc
  3c0680:	e3403001 	movt	r3, #1	; 0x1
  3c0684:	e7942002 	ldr	r2, [r4, r2]
  3c0688:	e5922000 	ldr	r2, [r2]
  3c068c:	e7923003 	ldr	r3, [r2, r3]
  3c0690:	e593301c 	ldr	r3, [r3, #28]
  3c0694:	e1a00003 	mov	r0, r3
  3c0698:	e5933000 	ldr	r3, [r3]
  3c069c:	e1a0e00f 	mov	lr, pc
  3c06a0:	e593f010 	ldr	pc, [r3, #16]
  3c06a4:	e2800ebb 	add	r0, r0, #2992	; 0xbb0
  3c06a8:	e2800008 	add	r0, r0, #8	; 0x8
  3c06ac:	e5850014 	str	r0, [r5, #20]
  3c06b0:	eaffffc9 	b	3c05dc <_ZN9GSFailure4ctorEPK12StateMachine+0x70>
  3c06b4:	eb0281f8 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  3c06b8:	e5906004 	ldr	r6, [r0, #4]
  3c06bc:	e1a00006 	mov	r0, r6
  3c06c0:	eb0831f4 	bl	5cce98 <_ZNK7Mission8getStateEv>
  3c06c4:	e3500006 	cmp	r0, #6	; 0x6
  3c06c8:	0a000005 	beq	3c06e4 <_ZN9GSFailure4ctorEPK12StateMachine+0x178>
  3c06cc:	e1a00006 	mov	r0, r6
  3c06d0:	eb082ecd 	bl	5cc20c <_ZN7Mission4failEv>
  3c06d4:	eaffffce 	b	3c0614 <_ZN9GSFailure4ctorEPK12StateMachine+0xa8>
  3c06d8:	ebff4194 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  3c06dc:	eb060bf1 	bl	5436a8 <_ZN12SoundManager9stopRadioEv>
  3c06e0:	eaffffdb 	b	3c0654 <_ZN9GSFailure4ctorEPK12StateMachine+0xe8>
  3c06e4:	e1a00006 	mov	r0, r6
  3c06e8:	eb082f11 	bl	5cc334 <_ZN7Mission4idleEv>
  3c06ec:	eaffffc8 	b	3c0614 <_ZN9GSFailure4ctorEPK12StateMachine+0xa8>
  3c06f0:	e59f103c 	ldr	r1, [pc, #60]	; 3c0734 <_ZN9GSFailure4ctorEPK12StateMachine+0x1c8>
  3c06f4:	e3002498 	movw	r2, #1176	; 0x498
  3c06f8:	e3a03001 	mov	r3, #1	; 0x1
  3c06fc:	e3a0000c 	mov	r0, #12	; 0xc
  3c0700:	e08f1001 	add	r1, pc, r1
  3c0704:	ebff2ee8 	bl	38c2ac <_Z11CustomAllocjPKcii>
  3c0708:	e1a07000 	mov	r7, r0
  3c070c:	eb080edd 	bl	5c4288 <_ZN17DeathScreenLayoutC1Ev>
  3c0710:	e5867020 	str	r7, [r6, #32]
  3c0714:	eaffffb7 	b	3c05f8 <_ZN9GSFailure4ctorEPK12StateMachine+0x8c>
  3c0718:	00ac4f28 	.word	0x00ac4f28
  3c071c:	000009c0 	.word	0x000009c0
  3c0720:	00000e10 	.word	0x00000e10
  3c0724:	000013ac 	.word	0x000013ac
  3c0728:	00000654 	.word	0x00000654
  3c072c:	00003748 	.word	0x00003748
  3c0730:	000047e0 	.word	0x000047e0
  3c0734:	0096cc40 	.word	0x0096cc40
