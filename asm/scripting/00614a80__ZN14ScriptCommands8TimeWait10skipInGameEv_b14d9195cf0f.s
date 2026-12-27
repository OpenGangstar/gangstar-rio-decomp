/* _ZN14ScriptCommands8TimeWait10skipInGameEv
 * ScriptCommands::TimeWait::skipInGame()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2080
 * Address: 0x00614a80  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 2080
 * Status: analysis listing
 */

00614a80 <_ZN14ScriptCommands8TimeWait10skipInGameEv>:
  614a80:	e92d4010 	push	{r4, lr}
  614a84:	e1a04000 	mov	r4, r0
  614a88:	ebf64737 	bl	3a676c <_ZN7DayTime3GetEv>
  614a8c:	e5942014 	ldr	r2, [r4, #20]
  614a90:	e5941010 	ldr	r1, [r4, #16]
  614a94:	e8bd4010 	pop	{r4, lr}
  614a98:	eafef676 	b	5d2478 <_ZN7DayTime7setTimeEii>
