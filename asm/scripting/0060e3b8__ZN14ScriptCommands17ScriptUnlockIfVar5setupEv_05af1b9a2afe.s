/* _ZN14ScriptCommands17ScriptUnlockIfVar5setupEv
 * ScriptCommands::ScriptUnlockIfVar::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28105
 * Address: 0x0060e3b8  Size: 0xe4
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 28105
 * Status: analysis listing
 */

0060e3b8 <_ZN14ScriptCommands17ScriptUnlockIfVar5setupEv>:
  60e3b8:	e92d4010 	push	{r4, lr}
  60e3bc:	e1a04000 	mov	r4, r0
  60e3c0:	ebf60a16 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  60e3c4:	e594201c 	ldr	r2, [r4, #28]
  60e3c8:	e5943010 	ldr	r3, [r4, #16]
  60e3cc:	e2433009 	sub	r3, r3, #9	; 0x9
  60e3d0:	e0802102 	add	r2, r0, r2, lsl #2
  60e3d4:	e59225ac 	ldr	r2, [r2, #1452]
  60e3d8:	e3530004 	cmp	r3, #4	; 0x4
  60e3dc:	908ff103 	addls	pc, pc, r3, lsl #2
  60e3e0:	ea000004 	b	60e3f8 <_ZN14ScriptCommands17ScriptUnlockIfVar5setupEv+0x40>
  60e3e4:	ea000010 	b	60e42c <_ZN14ScriptCommands17ScriptUnlockIfVar5setupEv+0x74>
  60e3e8:	ea000016 	b	60e448 <_ZN14ScriptCommands17ScriptUnlockIfVar5setupEv+0x90>
  60e3ec:	ea00001c 	b	60e464 <_ZN14ScriptCommands17ScriptUnlockIfVar5setupEv+0xac>
  60e3f0:	ea000022 	b	60e480 <_ZN14ScriptCommands17ScriptUnlockIfVar5setupEv+0xc8>
  60e3f4:	ea000000 	b	60e3fc <_ZN14ScriptCommands17ScriptUnlockIfVar5setupEv+0x44>
  60e3f8:	e8bd8010 	pop	{r4, pc}
  60e3fc:	e5943018 	ldr	r3, [r4, #24]
  60e400:	e1530002 	cmp	r3, r2
  60e404:	a3a02000 	movge	r2, #0	; 0x0
  60e408:	b3a02001 	movlt	r2, #1	; 0x1
  60e40c:	e3520000 	cmp	r2, #0	; 0x0
  60e410:	08bd8010 	popeq	{r4, pc}
  60e414:	ebf60a01 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  60e418:	e5941014 	ldr	r1, [r4, #20]
  60e41c:	e3a02000 	mov	r2, #0	; 0x0
  60e420:	ebfd20b6 	bl	556700 <_ZNK13ScriptManager9getScriptEiN6Script5eTypeE>
  60e424:	e8bd4010 	pop	{r4, lr}
  60e428:	eaf9d497 	b	48368c <_ZN6Script3runEv>
  60e42c:	e5943018 	ldr	r3, [r4, #24]
  60e430:	e1530002 	cmp	r3, r2
  60e434:	d3a02000 	movle	r2, #0	; 0x0
  60e438:	c3a02001 	movgt	r2, #1	; 0x1
  60e43c:	e3520000 	cmp	r2, #0	; 0x0
  60e440:	08bd8010 	popeq	{r4, pc}
  60e444:	eafffff2 	b	60e414 <_ZN14ScriptCommands17ScriptUnlockIfVar5setupEv+0x5c>
  60e448:	e5943018 	ldr	r3, [r4, #24]
  60e44c:	e1530002 	cmp	r3, r2
  60e450:	b3a02000 	movlt	r2, #0	; 0x0
  60e454:	a3a02001 	movge	r2, #1	; 0x1
  60e458:	e3520000 	cmp	r2, #0	; 0x0
  60e45c:	08bd8010 	popeq	{r4, pc}
  60e460:	eaffffeb 	b	60e414 <_ZN14ScriptCommands17ScriptUnlockIfVar5setupEv+0x5c>
  60e464:	e5943018 	ldr	r3, [r4, #24]
  60e468:	e1530002 	cmp	r3, r2
  60e46c:	13a02000 	movne	r2, #0	; 0x0
  60e470:	03a02001 	moveq	r2, #1	; 0x1
  60e474:	e3520000 	cmp	r2, #0	; 0x0
  60e478:	08bd8010 	popeq	{r4, pc}
  60e47c:	eaffffe4 	b	60e414 <_ZN14ScriptCommands17ScriptUnlockIfVar5setupEv+0x5c>
  60e480:	e5943018 	ldr	r3, [r4, #24]
  60e484:	e1530002 	cmp	r3, r2
  60e488:	c3a02000 	movgt	r2, #0	; 0x0
  60e48c:	d3a02001 	movle	r2, #1	; 0x1
  60e490:	e3520000 	cmp	r2, #0	; 0x0
  60e494:	08bd8010 	popeq	{r4, pc}
  60e498:	eaffffdd 	b	60e414 <_ZN14ScriptCommands17ScriptUnlockIfVar5setupEv+0x5c>
