/* _ZN14ScriptCommands8CinePlay10revertTimeEv
 * ScriptCommands::CinePlay::revertTime()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27380
 * Address: 0x00605140  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 27380
 * Status: analysis listing
 */

00605140 <_ZN14ScriptCommands8CinePlay10revertTimeEv>:
  605140:	e92d4010 	push	{r4, lr}
  605144:	e5d0401c 	ldrb	r4, [r0, #28]
  605148:	e3540000 	cmp	r4, #0	; 0x0
  60514c:	18bd8010 	popne	{r4, pc}
  605150:	ebf68585 	bl	3a676c <_ZN7DayTime3GetEv>
  605154:	e5c04034 	strb	r4, [r0, #52]
  605158:	e8bd8010 	pop	{r4, pc}
