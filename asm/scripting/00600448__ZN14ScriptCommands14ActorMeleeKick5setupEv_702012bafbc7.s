/* _ZN14ScriptCommands14ActorMeleeKick5setupEv
 * ScriptCommands::ActorMeleeKick::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3123
 * Address: 0x00600448  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 3123
 * Status: analysis listing
 */

00600448 <_ZN14ScriptCommands14ActorMeleeKick5setupEv>:
  600448:	e92d4010 	push	{r4, lr}
  60044c:	e2801010 	add	r1, r0, #16	; 0x10
  600450:	e5900004 	ldr	r0, [r0, #4]
  600454:	ebfa0988 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  600458:	e8bd4010 	pop	{r4, lr}
  60045c:	eafdf381 	b	57d268 <_ZN9Character9meleeKickEv>
