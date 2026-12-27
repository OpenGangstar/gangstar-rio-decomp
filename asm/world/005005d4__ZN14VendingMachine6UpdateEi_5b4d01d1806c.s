/* _ZN14VendingMachine6UpdateEi
 * VendingMachine::Update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29015
 * Address: 0x005005d4  Size: 0x19c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:VendingMachine
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29015
 * Status: analysis listing
 */

005005d4 <_ZN14VendingMachine6UpdateEi>:
  5005d4:	e92d4070 	push	{r4, r5, r6, lr}
  5005d8:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  5005dc:	e1a04000 	mov	r4, r0
  5005e0:	e24dd018 	sub	sp, sp, #24	; 0x18
  5005e4:	e1a05001 	mov	r5, r1
  5005e8:	ebffd889 	bl	4f6814 <_ZN10GameObject6UpdateEi>
  5005ec:	e5d430ec 	ldrb	r3, [r4, #236]
  5005f0:	e3530000 	cmp	r3, #0	; 0x0
  5005f4:	1a000028 	bne	50069c <_ZN14VendingMachine6UpdateEi+0xc8>
  5005f8:	e5941114 	ldr	r1, [r4, #276]
  5005fc:	e5942118 	ldr	r2, [r4, #280]
  500600:	e1510002 	cmp	r1, r2
  500604:	aa000004 	bge	50061c <_ZN14VendingMachine6UpdateEi+0x48>
  500608:	e5940120 	ldr	r0, [r4, #288]
  50060c:	e0655000 	rsb	r5, r5, r0
  500610:	e5845120 	str	r5, [r4, #288]
  500614:	e3550000 	cmp	r5, #0	; 0x0
  500618:	ba00004a 	blt	500748 <_ZN14VendingMachine6UpdateEi+0x174>
  50061c:	e28d000c 	add	r0, sp, #12	; 0xc
  500620:	e1a01004 	mov	r1, r4
  500624:	e5943000 	ldr	r3, [r4]
  500628:	e1a0e00f 	mov	lr, pc
  50062c:	e593f06c 	ldr	pc, [r3, #108]
  500630:	e59f3130 	ldr	r3, [pc, #304]	; 500768 <_ZN14VendingMachine6UpdateEi+0x194>
  500634:	e1a0000d 	mov	r0, sp
  500638:	eddd8a03 	flds	s17, [sp, #12]
  50063c:	e79f5003 	ldr	r5, [pc, r3]
  500640:	ed9d8a04 	flds	s16, [sp, #16]
  500644:	ed9d9a05 	flds	s18, [sp, #20]
  500648:	e5953000 	ldr	r3, [r5]
  50064c:	e1a01003 	mov	r1, r3
  500650:	e5933000 	ldr	r3, [r3]
  500654:	e1a0e00f 	mov	lr, pc
  500658:	e593f06c 	ldr	pc, [r3, #108]
  50065c:	eddd7a01 	flds	s15, [sp, #4]
  500660:	ee388a67 	fsubs	s16, s16, s15
  500664:	ed9d7a00 	flds	s14, [sp]
  500668:	ee687a08 	fmuls	s15, s16, s16
  50066c:	ee788ac7 	fsubs	s17, s17, s14
  500670:	ed9d7a02 	flds	s14, [sp, #8]
  500674:	ee487aa8 	fmacs	s15, s17, s17
  500678:	ee399a47 	fsubs	s18, s18, s14
  50067c:	ed9f7a38 	flds	s14, [pc, #224]
  500680:	ee497a09 	fmacs	s15, s18, s18
  500684:	eef47ac7 	fcmpes	s15, s14
  500688:	eef1fa10 	fmstat
  50068c:	4a000005 	bmi	5006a8 <_ZN14VendingMachine6UpdateEi+0xd4>
  500690:	e5d43124 	ldrb	r3, [r4, #292]
  500694:	e3530000 	cmp	r3, #0	; 0x0
  500698:	1a000020 	bne	500720 <_ZN14VendingMachine6UpdateEi+0x14c>
  50069c:	e28dd018 	add	sp, sp, #24	; 0x18
  5006a0:	ecbd8b04 	vldmia	sp!, {d8-d9}
  5006a4:	e8bd8070 	pop	{r4, r5, r6, pc}
  5006a8:	e5950000 	ldr	r0, [r5]
  5006ac:	e1a01004 	mov	r1, r4
  5006b0:	ebfed270 	bl	4b5078 <_ZN6Player20setClosestGameObjectEP10GameObject>
  5006b4:	ebfd81f8 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  5006b8:	e5903000 	ldr	r3, [r0]
  5006bc:	e3130001 	tst	r3, #1	; 0x1
  5006c0:	0afffff5 	beq	50069c <_ZN14VendingMachine6UpdateEi+0xc8>
  5006c4:	e59f30a0 	ldr	r3, [pc, #160]	; 50076c <_ZN14VendingMachine6UpdateEi+0x198>
  5006c8:	e79f5003 	ldr	r5, [pc, r3]
  5006cc:	e5d53000 	ldrb	r3, [r5]
  5006d0:	e3530000 	cmp	r3, #0	; 0x0
  5006d4:	1afffff0 	bne	50069c <_ZN14VendingMachine6UpdateEi+0xc8>
  5006d8:	ebfa4150 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  5006dc:	eb01588a 	bl	55690c <_ZNK13ScriptManager13isInCinematicEv>
  5006e0:	e2506000 	subs	r6, r0, #0	; 0x0
  5006e4:	1affffec 	bne	50069c <_ZN14VendingMachine6UpdateEi+0xc8>
  5006e8:	e3a03001 	mov	r3, #1	; 0x1
  5006ec:	e5c53000 	strb	r3, [r5]
  5006f0:	e5c43124 	strb	r3, [r4, #292]
  5006f4:	ebfa40c4 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5006f8:	e5903004 	ldr	r3, [r0, #4]
  5006fc:	e3530000 	cmp	r3, #0	; 0x0
  500700:	0affffe5 	beq	50069c <_ZN14VendingMachine6UpdateEi+0xc8>
  500704:	ebfa40c0 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  500708:	e1a03006 	mov	r3, r6
  50070c:	e3031138 	movw	r1, #12600	; 0x3138
  500710:	e3032139 	movw	r2, #12601	; 0x3139
  500714:	e5900004 	ldr	r0, [r0, #4]
  500718:	eb02f6e0 	bl	5be2a0 <_ZN16InGameTextLayout12showTutorialEiii>
  50071c:	eaffffde 	b	50069c <_ZN14VendingMachine6UpdateEi+0xc8>
  500720:	ebfa40b9 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  500724:	e5903004 	ldr	r3, [r0, #4]
  500728:	e3530000 	cmp	r3, #0	; 0x0
  50072c:	0a000002 	beq	50073c <_ZN14VendingMachine6UpdateEi+0x168>
  500730:	ebfa40b5 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  500734:	e5900004 	ldr	r0, [r0, #4]
  500738:	eb02f8fc 	bl	5beb30 <_ZN16InGameTextLayout13closeTutorialEv>
  50073c:	e3a03000 	mov	r3, #0	; 0x0
  500740:	e5c43124 	strb	r3, [r4, #292]
  500744:	eaffffd4 	b	50069c <_ZN14VendingMachine6UpdateEi+0xc8>
  500748:	e2811001 	add	r1, r1, #1	; 0x1
  50074c:	e5843120 	str	r3, [r4, #288]
  500750:	e1510002 	cmp	r1, r2
  500754:	e5841114 	str	r1, [r4, #276]
  500758:	b594311c 	ldrlt	r3, [r4, #284]
  50075c:	b5843120 	strlt	r3, [r4, #288]
  500760:	eaffffad 	b	50061c <_ZN14VendingMachine6UpdateEi+0x48>
  500764:	47742400 	.word	0x47742400
  500768:	009885b0 	.word	0x009885b0
  50076c:	0098705c 	.word	0x0098705c
