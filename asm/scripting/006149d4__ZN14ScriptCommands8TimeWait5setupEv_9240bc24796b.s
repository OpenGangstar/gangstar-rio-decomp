/* _ZN14ScriptCommands8TimeWait5setupEv
 * ScriptCommands::TimeWait::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27555
 * Address: 0x006149d4  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 27555
 * Status: analysis listing
 */

006149d4 <_ZN14ScriptCommands8TimeWait5setupEv>:
  6149d4:	e92d4010 	push	{r4, lr}
  6149d8:	e5d03018 	ldrb	r3, [r0, #24]
  6149dc:	e1a04000 	mov	r4, r0
  6149e0:	e2233001 	eor	r3, r3, #1	; 0x1
  6149e4:	e5c03019 	strb	r3, [r0, #25]
  6149e8:	ebf6475f 	bl	3a676c <_ZN7DayTime3GetEv>
  6149ec:	ebfef6e0 	bl	5d2574 <_ZNK7DayTime7getHourEv>
  6149f0:	e584001c 	str	r0, [r4, #28]
  6149f4:	e8bd8010 	pop	{r4, pc}
