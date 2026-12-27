/* _ZN14ScriptCommands13RaceWaitEnded4skipEv
 * ScriptCommands::RaceWaitEnded::skip()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22525
 * Address: 0x006145d0  Size: 0xb8
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 22525
 * Status: analysis listing
 */

006145d0 <_ZN14ScriptCommands13RaceWaitEnded4skipEv>:
  6145d0:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  6145d4:	e59f409c 	ldr	r4, [pc, #156]	; 614678 <_ZN14ScriptCommands13RaceWaitEnded4skipEv+0xa8>
  6145d8:	e59f509c 	ldr	r5, [pc, #156]	; 61467c <_ZN14ScriptCommands13RaceWaitEnded4skipEv+0xac>
  6145dc:	e08f4004 	add	r4, pc, r4
  6145e0:	e7946005 	ldr	r6, [r4, r5]
  6145e4:	e5967000 	ldr	r7, [r6]
  6145e8:	e3570000 	cmp	r7, #0	; 0x0
  6145ec:	0a000008 	beq	614614 <_ZN14ScriptCommands13RaceWaitEnded4skipEv+0x44>
  6145f0:	e1a00007 	mov	r0, r7
  6145f4:	ebf8f45a 	bl	451764 <_ZN18WantedLevelManager6unlockEv>
  6145f8:	e7944005 	ldr	r4, [r4, r5]
  6145fc:	e5945000 	ldr	r5, [r4]
  614600:	e3550000 	cmp	r5, #0	; 0x0
  614604:	0a000011 	beq	614650 <_ZN14ScriptCommands13RaceWaitEnded4skipEv+0x80>
  614608:	e1a00005 	mov	r0, r5
  61460c:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  614610:	eaf8f41b 	b	451684 <_ZN18WantedLevelManager18restoreWantedLevelEv>
  614614:	e59f1064 	ldr	r1, [pc, #100]	; 614680 <_ZN14ScriptCommands13RaceWaitEnded4skipEv+0xb0>
  614618:	e3a02085 	mov	r2, #133	; 0x85
  61461c:	e3a03001 	mov	r3, #1	; 0x1
  614620:	e3a00080 	mov	r0, #128	; 0x80
  614624:	e08f1001 	add	r1, pc, r1
  614628:	ebf5df1f 	bl	38c2ac <_Z11CustomAllocjPKcii>
  61462c:	e1a07000 	mov	r7, r0
  614630:	ebf8f216 	bl	450e90 <_ZN18WantedLevelManagerC1Ev>
  614634:	e5867000 	str	r7, [r6]
  614638:	e1a00007 	mov	r0, r7
  61463c:	ebf8f448 	bl	451764 <_ZN18WantedLevelManager6unlockEv>
  614640:	e7944005 	ldr	r4, [r4, r5]
  614644:	e5945000 	ldr	r5, [r4]
  614648:	e3550000 	cmp	r5, #0	; 0x0
  61464c:	1affffed 	bne	614608 <_ZN14ScriptCommands13RaceWaitEnded4skipEv+0x38>
  614650:	e59f102c 	ldr	r1, [pc, #44]	; 614684 <_ZN14ScriptCommands13RaceWaitEnded4skipEv+0xb4>
  614654:	e3a02085 	mov	r2, #133	; 0x85
  614658:	e3a03001 	mov	r3, #1	; 0x1
  61465c:	e3a00080 	mov	r0, #128	; 0x80
  614660:	e08f1001 	add	r1, pc, r1
  614664:	ebf5df10 	bl	38c2ac <_Z11CustomAllocjPKcii>
  614668:	e1a05000 	mov	r5, r0
  61466c:	ebf8f207 	bl	450e90 <_ZN18WantedLevelManagerC1Ev>
  614670:	e5845000 	str	r5, [r4]
  614674:	eaffffe3 	b	614608 <_ZN14ScriptCommands13RaceWaitEnded4skipEv+0x38>
  614678:	00870ec8 	.word	0x00870ec8
  61467c:	00002c54 	.word	0x00002c54
  614680:	00715940 	.word	0x00715940
  614684:	00715904 	.word	0x00715904
