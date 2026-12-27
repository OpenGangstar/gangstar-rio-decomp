/* _ZN14ScriptCommands13ActorMeleeHit5setupEv
 * ScriptCommands::ActorMeleeHit::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16518
 * Address: 0x006003b0  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 16518
 * Status: analysis listing
 */

006003b0 <_ZN14ScriptCommands13ActorMeleeHit5setupEv>:
  6003b0:	e92d4010 	push	{r4, lr}
  6003b4:	e2801010 	add	r1, r0, #16	; 0x10
  6003b8:	e5900004 	ldr	r0, [r0, #4]
  6003bc:	ebfa09ae 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  6003c0:	e8bd4010 	pop	{r4, lr}
  6003c4:	eafdf29c 	b	57ce3c <_ZN9Character8meleeHitEv>
