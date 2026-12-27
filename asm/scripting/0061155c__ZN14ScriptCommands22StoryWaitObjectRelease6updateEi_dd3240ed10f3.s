/* _ZN14ScriptCommands22StoryWaitObjectRelease6updateEi
 * ScriptCommands::StoryWaitObjectRelease::update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11374
 * Address: 0x0061155c  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 11374
 * Status: analysis listing
 */

0061155c <_ZN14ScriptCommands22StoryWaitObjectRelease6updateEi>:
  61155c:	e92d4010 	push	{r4, lr}
  611560:	e5903004 	ldr	r3, [r0, #4]
  611564:	e5934018 	ldr	r4, [r3, #24]
  611568:	e3540000 	cmp	r4, #0	; 0x0
  61156c:	0a000003 	beq	611580 <_ZN14ScriptCommands22StoryWaitObjectRelease6updateEi+0x24>
  611570:	e1a00004 	mov	r0, r4
  611574:	ebf6eb1e 	bl	3cc1f4 <_ZNK11LevelObject9isEnabledEv>
  611578:	e3500000 	cmp	r0, #0	; 0x0
  61157c:	1a000001 	bne	611588 <_ZN14ScriptCommands22StoryWaitObjectRelease6updateEi+0x2c>
  611580:	e3a00001 	mov	r0, #1	; 0x1
  611584:	e8bd8010 	pop	{r4, pc}
  611588:	e59f300c 	ldr	r3, [pc, #12]	; 61159c <_ZN14ScriptCommands22StoryWaitObjectRelease6updateEi+0x40>
  61158c:	e1a01004 	mov	r1, r4
  611590:	e79f0003 	ldr	r0, [pc, r3]
  611594:	e8bd4010 	pop	{r4, lr}
  611598:	eaff388f 	b	5df7dc <_ZNK17GameObjectManager13isBeingPurgedEPK11LevelObject>
  61159c:	00877514 	.word	0x00877514
