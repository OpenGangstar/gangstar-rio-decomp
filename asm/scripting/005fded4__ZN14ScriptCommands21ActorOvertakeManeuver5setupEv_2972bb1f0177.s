/* _ZN14ScriptCommands21ActorOvertakeManeuver5setupEv
 * ScriptCommands::ActorOvertakeManeuver::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31974
 * Address: 0x005fded4  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 31974
 * Status: analysis listing
 */

005fded4 <_ZN14ScriptCommands21ActorOvertakeManeuver5setupEv>:
  5fded4:	e92d4010 	push	{r4, lr}
  5fded8:	e2801010 	add	r1, r0, #16	; 0x10
  5fdedc:	e5900004 	ldr	r0, [r0, #4]
  5fdee0:	ebfa12e5 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5fdee4:	e8bd4010 	pop	{r4, lr}
  5fdee8:	eafdb0ae 	b	56a1a8 <_ZN9Character16overtakeManeuverEv>
