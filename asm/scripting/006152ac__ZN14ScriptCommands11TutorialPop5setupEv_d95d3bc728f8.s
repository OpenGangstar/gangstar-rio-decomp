/* _ZN14ScriptCommands11TutorialPop5setupEv
 * ScriptCommands::TutorialPop::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33733
 * Address: 0x006152ac  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 33733
 * Status: analysis listing
 */

006152ac <_ZN14ScriptCommands11TutorialPop5setupEv>:
  6152ac:	e92d4010 	push	{r4, lr}
  6152b0:	e1a04000 	mov	r4, r0
  6152b4:	ebf92ef8 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  6152b8:	e5903000 	ldr	r3, [r0]
  6152bc:	e3130001 	tst	r3, #1	; 0x1
  6152c0:	08bd8010 	popeq	{r4, pc}
  6152c4:	ebf5edd0 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  6152c8:	e5903004 	ldr	r3, [r0, #4]
  6152cc:	e3530000 	cmp	r3, #0	; 0x0
  6152d0:	08bd8010 	popeq	{r4, pc}
  6152d4:	ebf5edcc 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  6152d8:	e5942010 	ldr	r2, [r4, #16]
  6152dc:	e5941014 	ldr	r1, [r4, #20]
  6152e0:	e3a03001 	mov	r3, #1	; 0x1
  6152e4:	e5900004 	ldr	r0, [r0, #4]
  6152e8:	e8bd4010 	pop	{r4, lr}
  6152ec:	eafea3eb 	b	5be2a0 <_ZN16InGameTextLayout12showTutorialEiii>
