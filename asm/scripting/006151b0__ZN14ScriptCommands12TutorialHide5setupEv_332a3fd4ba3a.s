/* _ZN14ScriptCommands12TutorialHide5setupEv
 * ScriptCommands::TutorialHide::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19393
 * Address: 0x006151b0  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 19393
 * Status: analysis listing
 */

006151b0 <_ZN14ScriptCommands12TutorialHide5setupEv>:
  6151b0:	e92d4010 	push	{r4, lr}
  6151b4:	ebf5ee14 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  6151b8:	e5903004 	ldr	r3, [r0, #4]
  6151bc:	e3530000 	cmp	r3, #0	; 0x0
  6151c0:	08bd8010 	popeq	{r4, pc}
  6151c4:	ebf5ee10 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  6151c8:	e5900004 	ldr	r0, [r0, #4]
  6151cc:	e8bd4010 	pop	{r4, lr}
  6151d0:	eafea656 	b	5beb30 <_ZN16InGameTextLayout13closeTutorialEv>
