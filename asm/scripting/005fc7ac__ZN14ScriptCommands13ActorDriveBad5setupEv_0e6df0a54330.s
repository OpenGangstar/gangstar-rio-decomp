/* _ZN14ScriptCommands13ActorDriveBad5setupEv
 * ScriptCommands::ActorDriveBad::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8925
 * Address: 0x005fc7ac  Size: 0xb0
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 8925
 * Status: analysis listing
 */

005fc7ac <_ZN14ScriptCommands13ActorDriveBad5setupEv>:
  5fc7ac:	e59f20a0 	ldr	r2, [pc, #160]	; 5fc854 <_ZN14ScriptCommands13ActorDriveBad5setupEv+0xa8>
  5fc7b0:	e3a03000 	mov	r3, #0	; 0x0
  5fc7b4:	e92d4070 	push	{r4, r5, r6, lr}
  5fc7b8:	eddf7a23 	flds	s15, [pc, #140]
  5fc7bc:	e79f5002 	ldr	r5, [pc, r2]
  5fc7c0:	edc07a0b 	fsts	s15, [r0, #44]
  5fc7c4:	edc07a0a 	fsts	s15, [r0, #40]
  5fc7c8:	e5803024 	str	r3, [r0, #36]
  5fc7cc:	e5803018 	str	r3, [r0, #24]
  5fc7d0:	eddf7a1e 	flds	s15, [pc, #120]
  5fc7d4:	e5803020 	str	r3, [r0, #32]
  5fc7d8:	edc07a07 	fsts	s15, [r0, #28]
  5fc7dc:	e5956000 	ldr	r6, [r5]
  5fc7e0:	e1a04000 	mov	r4, r0
  5fc7e4:	e1560003 	cmp	r6, r3
  5fc7e8:	0a00000d 	beq	5fc824 <_ZN14ScriptCommands13ActorDriveBad5setupEv+0x78>
  5fc7ec:	e5963004 	ldr	r3, [r6, #4]
  5fc7f0:	e5843038 	str	r3, [r4, #56]
  5fc7f4:	ebf638bf 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  5fc7f8:	ebf89ebe 	bl	4242f8 <_ZN11CHudManager23useDriveBadBGInSpyGaugeEv>
  5fc7fc:	ebf638bd 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  5fc800:	e3a01001 	mov	r1, #1	; 0x1
  5fc804:	ebf89eb0 	bl	4242cc <_ZN11CHudManager12showSpyGaugeEb>
  5fc808:	ebf65104 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  5fc80c:	e1a04000 	mov	r4, r0
  5fc810:	ebf991a1 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  5fc814:	e5900004 	ldr	r0, [r0, #4]
  5fc818:	ebff3c72 	bl	5cb9e8 <_ZNK7Mission20getLastObjectiveTextEv>
  5fc81c:	e5840004 	str	r0, [r4, #4]
  5fc820:	e8bd8070 	pop	{r4, r5, r6, pc}
  5fc824:	e59f102c 	ldr	r1, [pc, #44]	; 5fc858 <_ZN14ScriptCommands13ActorDriveBad5setupEv+0xac>
  5fc828:	e3a02085 	mov	r2, #133	; 0x85
  5fc82c:	e3a03001 	mov	r3, #1	; 0x1
  5fc830:	e3a00080 	mov	r0, #128	; 0x80
  5fc834:	e08f1001 	add	r1, pc, r1
  5fc838:	ebf63e9b 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5fc83c:	e1a06000 	mov	r6, r0
  5fc840:	ebf95192 	bl	450e90 <_ZN18WantedLevelManagerC1Ev>
  5fc844:	e5856000 	str	r6, [r5]
  5fc848:	eaffffe7 	b	5fc7ec <_ZN14ScriptCommands13ActorDriveBad5setupEv+0x40>
  5fc84c:	00000000 	.word	0x00000000
  5fc850:	447a0000 	.word	0x447a0000
  5fc854:	0088b93c 	.word	0x0088b93c
  5fc858:	0072d730 	.word	0x0072d730
