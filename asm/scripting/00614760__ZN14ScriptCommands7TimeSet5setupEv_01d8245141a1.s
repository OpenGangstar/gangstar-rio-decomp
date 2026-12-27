/* _ZN14ScriptCommands7TimeSet5setupEv
 * ScriptCommands::TimeSet::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10915
 * Address: 0x00614760  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 10915
 * Status: analysis listing
 */

00614760 <_ZN14ScriptCommands7TimeSet5setupEv>:
  614760:	e92d4010 	push	{r4, lr}
  614764:	e1a04000 	mov	r4, r0
  614768:	ebf647ff 	bl	3a676c <_ZN7DayTime3GetEv>
  61476c:	e5942014 	ldr	r2, [r4, #20]
  614770:	e5941010 	ldr	r1, [r4, #16]
  614774:	e8bd4010 	pop	{r4, lr}
  614778:	eafef73e 	b	5d2478 <_ZN7DayTime7setTimeEii>
