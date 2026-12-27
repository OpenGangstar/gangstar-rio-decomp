/* _ZN14ScriptCommands17ActorFollowTarget5setupEv
 * ScriptCommands::ActorFollowTarget::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3325
 * Address: 0x005fb2ec  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 3325
 * Status: analysis listing
 */

005fb2ec <_ZN14ScriptCommands17ActorFollowTarget5setupEv>:
  5fb2ec:	e92d4010 	push	{r4, lr}
  5fb2f0:	e2801010 	add	r1, r0, #16	; 0x10
  5fb2f4:	e5900004 	ldr	r0, [r0, #4]
  5fb2f8:	ebfa1ddf 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5fb2fc:	e5901850 	ldr	r1, [r0, #2128]
  5fb300:	e8bd4010 	pop	{r4, lr}
  5fb304:	eafde9d1 	b	575a50 <_ZN9Character16aiSetDestinationEP11LevelObject>
