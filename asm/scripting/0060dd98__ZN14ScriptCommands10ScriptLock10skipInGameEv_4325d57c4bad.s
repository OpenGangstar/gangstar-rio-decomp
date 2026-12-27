/* _ZN14ScriptCommands10ScriptLock10skipInGameEv
 * ScriptCommands::ScriptLock::skipInGame()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23117
 * Address: 0x0060dd98  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 23117
 * Status: analysis listing
 */

0060dd98 <_ZN14ScriptCommands10ScriptLock10skipInGameEv>:
  60dd98:	e92d4010 	push	{r4, lr}
  60dd9c:	e5903000 	ldr	r3, [r0]
  60dda0:	e1a0e00f 	mov	lr, pc
  60dda4:	e593f000 	ldr	pc, [r3]
  60dda8:	e8bd8010 	pop	{r4, pc}
