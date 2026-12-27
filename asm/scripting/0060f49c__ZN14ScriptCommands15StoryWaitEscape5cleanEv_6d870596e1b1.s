/* _ZN14ScriptCommands15StoryWaitEscape5cleanEv
 * ScriptCommands::StoryWaitEscape::clean()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3181
 * Address: 0x0060f49c  Size: 0x13c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 3181
 * Status: analysis listing
 */

0060f49c <_ZN14ScriptCommands15StoryWaitEscape5cleanEv>:
  60f49c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  60f4a0:	e24dd00c 	sub	sp, sp, #12	; 0xc
  60f4a4:	ebf9467c 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  60f4a8:	e59f5114 	ldr	r5, [pc, #276]	; 60f5c4 <_ZN14ScriptCommands15StoryWaitEscape5cleanEv+0x128>
  60f4ac:	ebf94a34 	bl	461d84 <_ZNK12StoryManager13getEscapeListEv>
  60f4b0:	e08f5005 	add	r5, pc, r5
  60f4b4:	e5907000 	ldr	r7, [r0]
  60f4b8:	ebf94677 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  60f4bc:	ebf94a30 	bl	461d84 <_ZNK12StoryManager13getEscapeListEv>
  60f4c0:	e5908004 	ldr	r8, [r0, #4]
  60f4c4:	e1570008 	cmp	r7, r8
  60f4c8:	0a000020 	beq	60f550 <_ZN14ScriptCommands15StoryWaitEscape5cleanEv+0xb4>
  60f4cc:	e59f30f4 	ldr	r3, [pc, #244]	; 60f5c8 <_ZN14ScriptCommands15StoryWaitEscape5cleanEv+0x12c>
  60f4d0:	e59fa0f4 	ldr	sl, [pc, #244]	; 60f5cc <_ZN14ScriptCommands15StoryWaitEscape5cleanEv+0x130>
  60f4d4:	e59f60f4 	ldr	r6, [pc, #244]	; 60f5d0 <_ZN14ScriptCommands15StoryWaitEscape5cleanEv+0x134>
  60f4d8:	e59f90f4 	ldr	r9, [pc, #244]	; 60f5d4 <_ZN14ScriptCommands15StoryWaitEscape5cleanEv+0x138>
  60f4dc:	e58d3004 	str	r3, [sp, #4]
  60f4e0:	e5974000 	ldr	r4, [r7]
  60f4e4:	e3e01000 	mvn	r1, #0	; 0x0
  60f4e8:	e1a00004 	mov	r0, r4
  60f4ec:	ebf6f043 	bl	3cb600 <_ZN11LevelObject13showHighlightEi>
  60f4f0:	e1a00004 	mov	r0, r4
  60f4f4:	e3a01000 	mov	r1, #0	; 0x0
  60f4f8:	e3a02001 	mov	r2, #1	; 0x1
  60f4fc:	ebf84401 	bl	420508 <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  60f500:	e795b00a 	ldr	fp, [r5, sl]
  60f504:	e59b3000 	ldr	r3, [fp]
  60f508:	e3130001 	tst	r3, #1	; 0x1
  60f50c:	0a00001b 	beq	60f580 <_ZN14ScriptCommands15StoryWaitEscape5cleanEv+0xe4>
  60f510:	e7952006 	ldr	r2, [r5, r6]
  60f514:	e5b230fc 	ldr	r3, [r2, #252]!
  60f518:	e1530002 	cmp	r3, r2
  60f51c:	0a000008 	beq	60f544 <_ZN14ScriptCommands15StoryWaitEscape5cleanEv+0xa8>
  60f520:	e5932008 	ldr	r2, [r3, #8]
  60f524:	e593b000 	ldr	fp, [r3]
  60f528:	e1540002 	cmp	r4, r2
  60f52c:	0a00000b 	beq	60f560 <_ZN14ScriptCommands15StoryWaitEscape5cleanEv+0xc4>
  60f530:	e7952006 	ldr	r2, [r5, r6]
  60f534:	e1a0300b 	mov	r3, fp
  60f538:	e28220fc 	add	r2, r2, #252	; 0xfc
  60f53c:	e15b0002 	cmp	fp, r2
  60f540:	1afffff6 	bne	60f520 <_ZN14ScriptCommands15StoryWaitEscape5cleanEv+0x84>
  60f544:	e2877008 	add	r7, r7, #8	; 0x8
  60f548:	e1580007 	cmp	r8, r7
  60f54c:	1affffe3 	bne	60f4e0 <_ZN14ScriptCommands15StoryWaitEscape5cleanEv+0x44>
  60f550:	ebf94651 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  60f554:	e28dd00c 	add	sp, sp, #12	; 0xc
  60f558:	e8bd4ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  60f55c:	eaf94a0a 	b	461d8c <_ZN12StoryManager15clearEscapeListEv>
  60f560:	e1a00003 	mov	r0, r3
  60f564:	e58d3000 	str	r3, [sp]
  60f568:	eb18afb2 	bl	c3b438 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fc>
  60f56c:	e59d3000 	ldr	r3, [sp]
  60f570:	e3a01000 	mov	r1, #0	; 0x0
  60f574:	e1a00003 	mov	r0, r3
  60f578:	ebf5f380 	bl	38c380 <_Z10CustomFreePvi>
  60f57c:	eaffffeb 	b	60f530 <_ZN14ScriptCommands15StoryWaitEscape5cleanEv+0x94>
  60f580:	e1a0000b 	mov	r0, fp
  60f584:	ebf5864b 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  60f588:	e3500000 	cmp	r0, #0	; 0x0
  60f58c:	0affffdf 	beq	60f510 <_ZN14ScriptCommands15StoryWaitEscape5cleanEv+0x74>
  60f590:	e7953006 	ldr	r3, [r5, r6]
  60f594:	e1a00003 	mov	r0, r3
  60f598:	e58d3000 	str	r3, [sp]
  60f59c:	ebfeaaa9 	bl	5ba048 <_ZN7MenuMgrC1Ev>
  60f5a0:	e1a0000b 	mov	r0, fp
  60f5a4:	ebf586f1 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  60f5a8:	e59d3000 	ldr	r3, [sp]
  60f5ac:	e7951009 	ldr	r1, [r5, r9]
  60f5b0:	e1a00003 	mov	r0, r3
  60f5b4:	e59d3004 	ldr	r3, [sp, #4]
  60f5b8:	e7952003 	ldr	r2, [r5, r3]
  60f5bc:	ebf58517 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  60f5c0:	eaffffd2 	b	60f510 <_ZN14ScriptCommands15StoryWaitEscape5cleanEv+0x74>
  60f5c4:	00875ff4 	.word	0x00875ff4
  60f5c8:	00001838 	.word	0x00001838
  60f5cc:	00000fd4 	.word	0x00000fd4
  60f5d0:	00002a7c 	.word	0x00002a7c
  60f5d4:	00003998 	.word	0x00003998
