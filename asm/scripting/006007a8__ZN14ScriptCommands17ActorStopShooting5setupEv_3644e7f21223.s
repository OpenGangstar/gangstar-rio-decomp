/* _ZN14ScriptCommands17ActorStopShooting5setupEv
 * ScriptCommands::ActorStopShooting::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8415
 * Address: 0x006007a8  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 8415
 * Status: analysis listing
 */

006007a8 <_ZN14ScriptCommands17ActorStopShooting5setupEv>:
  6007a8:	e92d4010 	push	{r4, lr}
  6007ac:	e2801010 	add	r1, r0, #16	; 0x10
  6007b0:	e5900004 	ldr	r0, [r0, #4]
  6007b4:	ebfa08b0 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  6007b8:	e8bd4010 	pop	{r4, lr}
  6007bc:	eafde3e1 	b	579748 <_ZN9Character12stopShootingEv>
