/* _ZN14ScriptCommands15ActorMeleeReset5setupEv
 * ScriptCommands::ActorMeleeReset::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27761
 * Address: 0x00600318  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 27761
 * Status: analysis listing
 */

00600318 <_ZN14ScriptCommands15ActorMeleeReset5setupEv>:
  600318:	e92d4010 	push	{r4, lr}
  60031c:	e2801010 	add	r1, r0, #16	; 0x10
  600320:	e5900004 	ldr	r0, [r0, #4]
  600324:	ebfa09d4 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  600328:	e8bd4010 	pop	{r4, lr}
  60032c:	eafdf612 	b	57db7c <_ZN9Character10meleeResetEv>
