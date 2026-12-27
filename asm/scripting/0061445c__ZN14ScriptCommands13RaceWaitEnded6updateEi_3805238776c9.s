/* _ZN14ScriptCommands13RaceWaitEnded6updateEi
 * ScriptCommands::RaceWaitEnded::update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22513
 * Address: 0x0061445c  Size: 0x174
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 22513
 * Status: analysis listing
 */

0061445c <_ZN14ScriptCommands13RaceWaitEnded6updateEi>:
  61445c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  614460:	e59f4150 	ldr	r4, [pc, #336]	; 6145b8 <_ZN14ScriptCommands13RaceWaitEnded6updateEi+0x15c>
  614464:	e59f3150 	ldr	r3, [pc, #336]	; 6145bc <_ZN14ScriptCommands13RaceWaitEnded6updateEi+0x160>
  614468:	e1a06001 	mov	r6, r1
  61446c:	e08f4004 	add	r4, pc, r4
  614470:	e7943003 	ldr	r3, [r4, r3]
  614474:	e5d33000 	ldrb	r3, [r3]
  614478:	e3530000 	cmp	r3, #0	; 0x0
  61447c:	1a000027 	bne	614520 <_ZN14ScriptCommands13RaceWaitEnded6updateEi+0xc4>
  614480:	ebf93285 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  614484:	e5905008 	ldr	r5, [r0, #8]
  614488:	ebf5f1e4 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  61448c:	e1a07000 	mov	r7, r0
  614490:	ebf93281 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  614494:	ebf935ec 	bl	461c4c <_ZN12StoryManager17isMissionSkippingEv>
  614498:	e3500000 	cmp	r0, #0	; 0x0
  61449c:	13a04000 	movne	r4, #0	; 0x0
  6144a0:	0a000001 	beq	6144ac <_ZN14ScriptCommands13RaceWaitEnded6updateEi+0x50>
  6144a4:	e1a00004 	mov	r0, r4
  6144a8:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  6144ac:	e1a00005 	mov	r0, r5
  6144b0:	ebf9af75 	bl	48028c <_ZN4Race8evaluateEv>
  6144b4:	e3500000 	cmp	r0, #0	; 0x0
  6144b8:	1a00001d 	bne	614534 <_ZN14ScriptCommands13RaceWaitEnded6updateEi+0xd8>
  6144bc:	e1a00005 	mov	r0, r5
  6144c0:	ebf9b11d 	bl	48093c <_ZNK4Race14isPlayerWinnerEv>
  6144c4:	e1a04000 	mov	r4, r0
  6144c8:	ebf5f14f 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  6144cc:	e5903004 	ldr	r3, [r0, #4]
  6144d0:	e3530000 	cmp	r3, #0	; 0x0
  6144d4:	0a000004 	beq	6144ec <_ZN14ScriptCommands13RaceWaitEnded6updateEi+0x90>
  6144d8:	ebf5f14b 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  6144dc:	e59f10dc 	ldr	r1, [pc, #220]	; 6145c0 <_ZN14ScriptCommands13RaceWaitEnded6updateEi+0x164>
  6144e0:	e08f1001 	add	r1, pc, r1
  6144e4:	e5900004 	ldr	r0, [r0, #4]
  6144e8:	ebfea44a 	bl	5bd618 <_ZN16InGameTextLayout12setRaceTimerEPKc>
  6144ec:	e1a00005 	mov	r0, r5
  6144f0:	ebf9aec4 	bl	480008 <_ZN4Race5resetEv>
  6144f4:	e3540000 	cmp	r4, #0	; 0x0
  6144f8:	0a000027 	beq	61459c <_ZN14ScriptCommands13RaceWaitEnded6updateEi+0x140>
  6144fc:	ebf5f298 	bl	390f64 <_ZN18WantedLevelManager11getInstanceEv>
  614500:	ebf8f497 	bl	451764 <_ZN18WantedLevelManager6unlockEv>
  614504:	ebf5f296 	bl	390f64 <_ZN18WantedLevelManager11getInstanceEv>
  614508:	ebf8f45d 	bl	451684 <_ZN18WantedLevelManager18restoreWantedLevelEv>
  61450c:	ebf93262 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  614510:	e3e01000 	mvn	r1, #0	; 0x0
  614514:	e3a02001 	mov	r2, #1	; 0x1
  614518:	ebf935ef 	bl	461cdc <_ZN12StoryManager16missionObjectiveEib>
  61451c:	eaffffe0 	b	6144a4 <_ZN14ScriptCommands13RaceWaitEnded6updateEi+0x48>
  614520:	e1a01000 	mov	r1, r0
  614524:	e59f0098 	ldr	r0, [pc, #152]	; 6145c4 <_ZN14ScriptCommands13RaceWaitEnded6updateEi+0x168>
  614528:	e08f0000 	add	r0, pc, r0
  61452c:	eb0bc275 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  614530:	eaffffd2 	b	614480 <_ZN14ScriptCommands13RaceWaitEnded6updateEi+0x24>
  614534:	e1a00007 	mov	r0, r7
  614538:	ebfd08ee 	bl	5568f8 <_ZNK13ScriptManager26areBlockingCommandsSkippedEv>
  61453c:	e3500000 	cmp	r0, #0	; 0x0
  614540:	1affffdd 	bne	6144bc <_ZN14ScriptCommands13RaceWaitEnded6updateEi+0x60>
  614544:	e59f507c 	ldr	r5, [pc, #124]	; 6145c8 <_ZN14ScriptCommands13RaceWaitEnded6updateEi+0x16c>
  614548:	e7947005 	ldr	r7, [r4, r5]
  61454c:	e5972000 	ldr	r2, [r7]
  614550:	e3520000 	cmp	r2, #0	; 0x0
  614554:	ba000005 	blt	614570 <_ZN14ScriptCommands13RaceWaitEnded6updateEi+0x114>
  614558:	e7943005 	ldr	r3, [r4, r5]
  61455c:	e3a04000 	mov	r4, #0	; 0x0
  614560:	e0666002 	rsb	r6, r6, r2
  614564:	e1a00004 	mov	r0, r4
  614568:	e5836000 	str	r6, [r3]
  61456c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  614570:	ebf5f125 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  614574:	e5903004 	ldr	r3, [r0, #4]
  614578:	e3530000 	cmp	r3, #0	; 0x0
  61457c:	0a000004 	beq	614594 <_ZN14ScriptCommands13RaceWaitEnded6updateEi+0x138>
  614580:	ebf5f121 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  614584:	e59f1040 	ldr	r1, [pc, #64]	; 6145cc <_ZN14ScriptCommands13RaceWaitEnded6updateEi+0x170>
  614588:	e08f1001 	add	r1, pc, r1
  61458c:	e5900004 	ldr	r0, [r0, #4]
  614590:	ebfea420 	bl	5bd618 <_ZN16InGameTextLayout12setRaceTimerEPKc>
  614594:	e5972000 	ldr	r2, [r7]
  614598:	eaffffee 	b	614558 <_ZN14ScriptCommands13RaceWaitEnded6updateEi+0xfc>
  61459c:	ebf9323e 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  6145a0:	ebf9355d 	bl	461b1c <_ZN12StoryManager11missionFailEv>
  6145a4:	ebf9323c 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  6145a8:	e3e01000 	mvn	r1, #0	; 0x0
  6145ac:	e3a02001 	mov	r2, #1	; 0x1
  6145b0:	ebf935c9 	bl	461cdc <_ZN12StoryManager16missionObjectiveEib>
  6145b4:	eaffffba 	b	6144a4 <_ZN14ScriptCommands13RaceWaitEnded6updateEi+0x48>
  6145b8:	00871038 	.word	0x00871038
  6145bc:	000044e4 	.word	0x000044e4
  6145c0:	00760004 	.word	0x00760004
  6145c4:	007408b4 	.word	0x007408b4
  6145c8:	00002794 	.word	0x00002794
  6145cc:	0075ff5c 	.word	0x0075ff5c
