/* _ZN14ScriptCommands20ActorSetMinimumRange6revertEv
 * ScriptCommands::ActorSetMinimumRange::revert()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2337
 * Address: 0x006034ec  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 2337
 * Status: analysis listing
 */

006034ec <_ZN14ScriptCommands20ActorSetMinimumRange6revertEv>:
  6034ec:	e92d4010 	push	{r4, lr}
  6034f0:	e2801014 	add	r1, r0, #20	; 0x14
  6034f4:	e5900004 	ldr	r0, [r0, #4]
  6034f8:	ebf9fd5f 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  6034fc:	e3a03000 	mov	r3, #0	; 0x0
  603500:	e5803a58 	str	r3, [r0, #2648]
  603504:	e8bd8010 	pop	{r4, pc}
