/* _ZN14ScriptCommands9RaceStart6revertEv
 * ScriptCommands::RaceStart::revert()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29206
 * Address: 0x006141b0  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 29206
 * Status: analysis listing
 */

006141b0 <_ZN14ScriptCommands9RaceStart6revertEv>:
  6141b0:	e92d4010 	push	{r4, lr}
  6141b4:	ebf93338 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  6141b8:	e5900008 	ldr	r0, [r0, #8]
  6141bc:	e8bd4010 	pop	{r4, lr}
  6141c0:	eaf9af90 	b	480008 <_ZN4Race5resetEv>
