/* _ZN14ScriptCommands8TimeStop5setupEv
 * ScriptCommands::TimeStop::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16946
 * Address: 0x00614860  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 16946
 * Status: analysis listing
 */

00614860 <_ZN14ScriptCommands8TimeStop5setupEv>:
  614860:	e92d4010 	push	{r4, lr}
  614864:	e1a04000 	mov	r4, r0
  614868:	ebf647bf 	bl	3a676c <_ZN7DayTime3GetEv>
  61486c:	e5d43010 	ldrb	r3, [r4, #16]
  614870:	e5c03034 	strb	r3, [r0, #52]
  614874:	e8bd8010 	pop	{r4, pc}
