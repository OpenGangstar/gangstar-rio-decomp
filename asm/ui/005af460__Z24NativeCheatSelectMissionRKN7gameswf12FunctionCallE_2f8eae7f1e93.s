/* _Z24NativeCheatSelectMissionRKN7gameswf12FunctionCallE
 * NativeCheatSelectMission(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21867
 * Address: 0x005af460  Size: 0x1c0
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 21867
 * Status: analysis listing
 */

005af460 <_Z24NativeCheatSelectMissionRKN7gameswf12FunctionCallE>:
  5af460:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  5af464:	e5903014 	ldr	r3, [r0, #20]
  5af468:	e590200c 	ldr	r2, [r0, #12]
  5af46c:	e59f61a4 	ldr	r6, [pc, #420]	; 5af618 <_Z24NativeCheatSelectMissionRKN7gameswf12FunctionCallE+0x1b8>
  5af470:	e0833083 	add	r3, r3, r3, lsl #1
  5af474:	e5922000 	ldr	r2, [r2]
  5af478:	e08f6006 	add	r6, pc, r6
  5af47c:	e0820103 	add	r0, r2, r3, lsl #2
  5af480:	eb11a38c 	bl	a182b8 <_ZNK7gameswf7ASValue8toNumberEv>
  5af484:	ec410b17 	vmov	d7, r0, r1
  5af488:	eefd7bc7 	ftosizd	s15, d7
  5af48c:	ee177a90 	fmrs	r7, s15
  5af490:	ebfac681 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  5af494:	e5908004 	ldr	r8, [r0, #4]
  5af498:	ebf785e0 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  5af49c:	e5903470 	ldr	r3, [r0, #1136]
  5af4a0:	e1a05000 	mov	r5, r0
  5af4a4:	e3530000 	cmp	r3, #0	; 0x0
  5af4a8:	da00001a 	ble	5af518 <_Z24NativeCheatSelectMissionRKN7gameswf12FunctionCallE+0xb8>
  5af4ac:	e3a04000 	mov	r4, #0	; 0x0
  5af4b0:	ea000002 	b	5af4c0 <_Z24NativeCheatSelectMissionRKN7gameswf12FunctionCallE+0x60>
  5af4b4:	e5953470 	ldr	r3, [r5, #1136]
  5af4b8:	e1540003 	cmp	r4, r3
  5af4bc:	aa000015 	bge	5af518 <_Z24NativeCheatSelectMissionRKN7gameswf12FunctionCallE+0xb8>
  5af4c0:	e3a02000 	mov	r2, #0	; 0x0
  5af4c4:	e1a01004 	mov	r1, r4
  5af4c8:	e1a00005 	mov	r0, r5
  5af4cc:	e2844001 	add	r4, r4, #1	; 0x1
  5af4d0:	ebfe9c8a 	bl	556700 <_ZNK13ScriptManager9getScriptEiN6Script5eTypeE>
  5af4d4:	e1a0a000 	mov	sl, r0
  5af4d8:	e1a00005 	mov	r0, r5
  5af4dc:	e1a0100a 	mov	r1, sl
  5af4e0:	ebfe96c1 	bl	554fec <_ZN13ScriptManager10lockScriptEP6Script>
  5af4e4:	e1a0000a 	mov	r0, sl
  5af4e8:	ebfb506a 	bl	483698 <_ZNK6Script12getMissionIDEv>
  5af4ec:	e1570000 	cmp	r7, r0
  5af4f0:	1affffef 	bne	5af4b4 <_Z24NativeCheatSelectMissionRKN7gameswf12FunctionCallE+0x54>
  5af4f4:	e1a00008 	mov	r0, r8
  5af4f8:	eb00738d 	bl	5cc334 <_ZN7Mission4idleEv>
  5af4fc:	e1a0000a 	mov	r0, sl
  5af500:	ebfb50af 	bl	4837c4 <_ZN6Script11setUpCheatsEv>
  5af504:	e1a0000a 	mov	r0, sl
  5af508:	ebfb505f 	bl	48368c <_ZN6Script3runEv>
  5af50c:	e5953470 	ldr	r3, [r5, #1136]
  5af510:	e1540003 	cmp	r4, r3
  5af514:	baffffe9 	blt	5af4c0 <_Z24NativeCheatSelectMissionRKN7gameswf12FunctionCallE+0x60>
  5af518:	ebf7866f 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  5af51c:	e5902010 	ldr	r2, [r0, #16]
  5af520:	e5903014 	ldr	r3, [r0, #20]
  5af524:	e0622003 	rsb	r2, r2, r3
  5af528:	e1b02122 	lsrs	r2, r2, #2
  5af52c:	0a000013 	beq	5af580 <_Z24NativeCheatSelectMissionRKN7gameswf12FunctionCallE+0x120>
  5af530:	e5134004 	ldr	r4, [r3, #-4]
  5af534:	e3540000 	cmp	r4, #0	; 0x0
  5af538:	0a000010 	beq	5af580 <_Z24NativeCheatSelectMissionRKN7gameswf12FunctionCallE+0x120>
  5af53c:	e5943000 	ldr	r3, [r4]
  5af540:	e1a00004 	mov	r0, r4
  5af544:	e1a0e00f 	mov	lr, pc
  5af548:	e593f008 	ldr	pc, [r3, #8]
  5af54c:	e3500000 	cmp	r0, #0	; 0x0
  5af550:	0a00000a 	beq	5af580 <_Z24NativeCheatSelectMissionRKN7gameswf12FunctionCallE+0x120>
  5af554:	e59f30c0 	ldr	r3, [pc, #192]	; 5af61c <_Z24NativeCheatSelectMissionRKN7gameswf12FunctionCallE+0x1bc>
  5af558:	e7962003 	ldr	r2, [r6, r3]
  5af55c:	e1500002 	cmp	r0, r2
  5af560:	1a000003 	bne	5af574 <_Z24NativeCheatSelectMissionRKN7gameswf12FunctionCallE+0x114>
  5af564:	ea000027 	b	5af608 <_Z24NativeCheatSelectMissionRKN7gameswf12FunctionCallE+0x1a8>
  5af568:	e7962003 	ldr	r2, [r6, r3]
  5af56c:	e1500002 	cmp	r0, r2
  5af570:	0a000024 	beq	5af608 <_Z24NativeCheatSelectMissionRKN7gameswf12FunctionCallE+0x1a8>
  5af574:	e5900004 	ldr	r0, [r0, #4]
  5af578:	e3500000 	cmp	r0, #0	; 0x0
  5af57c:	1afffff9 	bne	5af568 <_Z24NativeCheatSelectMissionRKN7gameswf12FunctionCallE+0x108>
  5af580:	e3a03000 	mov	r3, #0	; 0x0
  5af584:	e3a04001 	mov	r4, #1	; 0x1
  5af588:	e5c34012 	strb	r4, [r3, #18]
  5af58c:	ebf7851e 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5af590:	e5c040dd 	strb	r4, [r0, #221]
  5af594:	ebf78650 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  5af598:	e5902010 	ldr	r2, [r0, #16]
  5af59c:	e5903014 	ldr	r3, [r0, #20]
  5af5a0:	e0622003 	rsb	r2, r2, r3
  5af5a4:	e1b02122 	lsrs	r2, r2, #2
  5af5a8:	0a000013 	beq	5af5fc <_Z24NativeCheatSelectMissionRKN7gameswf12FunctionCallE+0x19c>
  5af5ac:	e5134004 	ldr	r4, [r3, #-4]
  5af5b0:	e3540000 	cmp	r4, #0	; 0x0
  5af5b4:	0a000010 	beq	5af5fc <_Z24NativeCheatSelectMissionRKN7gameswf12FunctionCallE+0x19c>
  5af5b8:	e5943000 	ldr	r3, [r4]
  5af5bc:	e1a00004 	mov	r0, r4
  5af5c0:	e1a0e00f 	mov	lr, pc
  5af5c4:	e593f008 	ldr	pc, [r3, #8]
  5af5c8:	e3500000 	cmp	r0, #0	; 0x0
  5af5cc:	0a00000a 	beq	5af5fc <_Z24NativeCheatSelectMissionRKN7gameswf12FunctionCallE+0x19c>
  5af5d0:	e59f3044 	ldr	r3, [pc, #68]	; 5af61c <_Z24NativeCheatSelectMissionRKN7gameswf12FunctionCallE+0x1bc>
  5af5d4:	e7962003 	ldr	r2, [r6, r3]
  5af5d8:	e1500002 	cmp	r0, r2
  5af5dc:	1a000003 	bne	5af5f0 <_Z24NativeCheatSelectMissionRKN7gameswf12FunctionCallE+0x190>
  5af5e0:	ea00000a 	b	5af610 <_Z24NativeCheatSelectMissionRKN7gameswf12FunctionCallE+0x1b0>
  5af5e4:	e7962003 	ldr	r2, [r6, r3]
  5af5e8:	e1500002 	cmp	r0, r2
  5af5ec:	0a000007 	beq	5af610 <_Z24NativeCheatSelectMissionRKN7gameswf12FunctionCallE+0x1b0>
  5af5f0:	e5900004 	ldr	r0, [r0, #4]
  5af5f4:	e3500000 	cmp	r0, #0	; 0x0
  5af5f8:	1afffff9 	bne	5af5e4 <_Z24NativeCheatSelectMissionRKN7gameswf12FunctionCallE+0x184>
  5af5fc:	e3a00000 	mov	r0, #0	; 0x0
  5af600:	e8bd47f0 	pop	{r4, r5, r6, r7, r8, r9, sl, lr}
  5af604:	eaf83db6 	b	3bece4 <_ZN14GSCashShopMenu13askForClosingEv>
  5af608:	e1a03004 	mov	r3, r4
  5af60c:	eaffffdc 	b	5af584 <_Z24NativeCheatSelectMissionRKN7gameswf12FunctionCallE+0x124>
  5af610:	e1a00004 	mov	r0, r4
  5af614:	eafffff9 	b	5af600 <_Z24NativeCheatSelectMissionRKN7gameswf12FunctionCallE+0x1a0>
  5af618:	008d602c 	.word	0x008d602c
  5af61c:	00001a18 	.word	0x00001a18
