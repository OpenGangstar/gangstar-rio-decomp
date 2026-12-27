/* _Z14NativeCloseIgmRKN7gameswf12FunctionCallE
 * NativeCloseIgm(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2096
 * Address: 0x005a54bc  Size: 0x12c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 2096
 * Status: analysis listing
 */

005a54bc <_Z14NativeCloseIgmRKN7gameswf12FunctionCallE>:
  5a54bc:	e59f3114 	ldr	r3, [pc, #276]	; 5a55d8 <_Z14NativeCloseIgmRKN7gameswf12FunctionCallE+0x11c>
  5a54c0:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5a54c4:	e79f6003 	ldr	r6, [pc, r3]
  5a54c8:	e24dd034 	sub	sp, sp, #52	; 0x34
  5a54cc:	e1a04000 	mov	r4, r0
  5a54d0:	e5960000 	ldr	r0, [r6]
  5a54d4:	e28d5028 	add	r5, sp, #40	; 0x28
  5a54d8:	ebf7b065 	bl	391674 <_ZN11Application27cleanAllReleasedGamePadBtnsEv>
  5a54dc:	ebf7ae13 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  5a54e0:	e59f20f4 	ldr	r2, [pc, #244]	; 5a55dc <_Z14NativeCloseIgmRKN7gameswf12FunctionCallE+0x120>
  5a54e4:	e08f2002 	add	r2, pc, r2
  5a54e8:	e1a01000 	mov	r1, r0
  5a54ec:	e1a0000d 	mov	r0, sp
  5a54f0:	eb004180 	bl	5b5af8 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EE13_M_insert_auxEN9__gnu_cxx17__normal_iteratorIPS4_S6_EERKS4_+0x2bd4>
  5a54f4:	e1a0000d 	mov	r0, sp
  5a54f8:	eb0dccbe 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  5a54fc:	e594200c 	ldr	r2, [r4, #12]
  5a5500:	e5943014 	ldr	r3, [r4, #20]
  5a5504:	e5922000 	ldr	r2, [r2]
  5a5508:	e0833083 	add	r3, r3, r3, lsl #1
  5a550c:	e0820103 	add	r0, r2, r3, lsl #2
  5a5510:	eb11cb68 	bl	a182b8 <_ZNK7gameswf7ASValue8toNumberEv>
  5a5514:	e59f30c4 	ldr	r3, [pc, #196]	; 5a55e0 <_Z14NativeCloseIgmRKN7gameswf12FunctionCallE+0x124>
  5a5518:	e79f7003 	ldr	r7, [pc, r3]
  5a551c:	ec410b16 	vmov	d6, r0, r1
  5a5520:	eefd7bc6 	ftosizd	s15, d6
  5a5524:	edc77a00 	fsts	s15, [r7]
  5a5528:	e5943014 	ldr	r3, [r4, #20]
  5a552c:	e594200c 	ldr	r2, [r4, #12]
  5a5530:	e2433001 	sub	r3, r3, #1	; 0x1
  5a5534:	e5922000 	ldr	r2, [r2]
  5a5538:	e0833083 	add	r3, r3, r3, lsl #1
  5a553c:	e0820103 	add	r0, r2, r3, lsl #2
  5a5540:	eb11cb5c 	bl	a182b8 <_ZNK7gameswf7ASValue8toNumberEv>
  5a5544:	e59f3098 	ldr	r3, [pc, #152]	; 5a55e4 <_Z14NativeCloseIgmRKN7gameswf12FunctionCallE+0x128>
  5a5548:	e3a02000 	mov	r2, #0	; 0x0
  5a554c:	e79f3003 	ldr	r3, [pc, r3]
  5a5550:	e5c32000 	strb	r2, [r3]
  5a5554:	ec410b16 	vmov	d6, r0, r1
  5a5558:	eefd7bc6 	ftosizd	s15, d6
  5a555c:	e1a00005 	mov	r0, r5
  5a5560:	edc77a01 	fsts	s15, [r7, #4]
  5a5564:	ebfac7e5 	bl	457500 <_ZN8SaveGameC1Ev>
  5a5568:	ebfadb97 	bl	45c3cc <_ZN8SaveGame18GetDefaultFilenameEv>
  5a556c:	e1a01000 	mov	r1, r0
  5a5570:	e1a00005 	mov	r0, r5
  5a5574:	ebfac83b 	bl	457668 <_ZN8SaveGame13SampleAndSaveEPKc>
  5a5578:	e3a01001 	mov	r1, #1	; 0x1
  5a557c:	e5960000 	ldr	r0, [r6]
  5a5580:	ebf7ce74 	bl	398f58 <_ZN11Application10SetDrawAllEb>
  5a5584:	ebf7ae54 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  5a5588:	e5902010 	ldr	r2, [r0, #16]
  5a558c:	e5903014 	ldr	r3, [r0, #20]
  5a5590:	e0620003 	rsb	r0, r2, r3
  5a5594:	e1b00140 	asrs	r0, r0, #2
  5a5598:	15130004 	ldrne	r0, [r3, #-4]
  5a559c:	ebf97ff2 	bl	40556c <_ZN3glf11DynamicCastI12GSInGameMenu9StateBaseEEPT_PT0_>
  5a55a0:	ebf87462 	bl	3c2730 <_ZN12GSInGameMenu13askForClosingEv>
  5a55a4:	ebf7ad18 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5a55a8:	e3a03001 	mov	r3, #1	; 0x1
  5a55ac:	e5c030dd 	strb	r3, [r0, #221]
  5a55b0:	ebf7ad15 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5a55b4:	e3e03000 	mvn	r3, #0	; 0x0
  5a55b8:	e58030e4 	str	r3, [r0, #228]
  5a55bc:	ebf7ad12 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5a55c0:	e3a01000 	mov	r1, #0	; 0x0
  5a55c4:	eb0080e6 	bl	5c5964 <_ZN7MenuMgr13EnterShopMenuEb>
  5a55c8:	e1a00005 	mov	r0, r5
  5a55cc:	ebfac7e6 	bl	45756c <_ZN8SaveGameD1Ev>
  5a55d0:	e28dd034 	add	sp, sp, #52	; 0x34
  5a55d4:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  5a55d8:	008e47c0 	.word	0x008e47c0
  5a55dc:	007aa94c 	.word	0x007aa94c
  5a55e0:	008e24c8 	.word	0x008e24c8
  5a55e4:	008e3c88 	.word	0x008e3c88
