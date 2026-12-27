/* _ZN14ScriptCommands22StoryWaitObjectRelease5setupEv
 * ScriptCommands::StoryWaitObjectRelease::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18372
 * Address: 0x00611530  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 18372
 * Status: analysis listing
 */

00611530 <_ZN14ScriptCommands22StoryWaitObjectRelease5setupEv>:
  611530:	e1a03000 	mov	r3, r0
  611534:	e59f101c 	ldr	r1, [pc, #28]	; 611558 <_ZN14ScriptCommands22StoryWaitObjectRelease5setupEv+0x28>
  611538:	e92d4010 	push	{r4, lr}
  61153c:	e79f0001 	ldr	r0, [pc, r1]
  611540:	e3a02000 	mov	r2, #0	; 0x0
  611544:	e5931010 	ldr	r1, [r3, #16]
  611548:	e5934004 	ldr	r4, [r3, #4]
  61154c:	ebff3074 	bl	5dd724 <_ZNK17GameObjectManager19GetGameObjectByNameEPKcb>
  611550:	e5840018 	str	r0, [r4, #24]
  611554:	e8bd8010 	pop	{r4, pc}
  611558:	00877568 	.word	0x00877568
