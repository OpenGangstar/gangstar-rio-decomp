/* _ZN14ScriptCommands18ActorCanCombatMove5setupEv
 * ScriptCommands::ActorCanCombatMove::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4921
 * Address: 0x00602510  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 4921
 * Status: analysis listing
 */

00602510 <_ZN14ScriptCommands18ActorCanCombatMove5setupEv>:
  602510:	e92d4010 	push	{r4, lr}
  602514:	e2801014 	add	r1, r0, #20	; 0x14
  602518:	e1a04000 	mov	r4, r0
  60251c:	e5900004 	ldr	r0, [r0, #4]
  602520:	ebfa0155 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  602524:	e5d43010 	ldrb	r3, [r4, #16]
  602528:	e5c038f6 	strb	r3, [r0, #2294]
  60252c:	e8bd8010 	pop	{r4, pc}
