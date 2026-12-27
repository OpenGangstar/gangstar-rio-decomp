/* _ZN14ScriptCommands14ActorSneakFrom6revertEv
 * ScriptCommands::ActorSneakFrom::revert()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1218
 * Address: 0x006023c0  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 1218
 * Status: analysis listing
 */

006023c0 <_ZN14ScriptCommands14ActorSneakFrom6revertEv>:
  6023c0:	e92d4010 	push	{r4, lr}
  6023c4:	e1a04000 	mov	r4, r0
  6023c8:	ebf97ab3 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  6023cc:	e5941018 	ldr	r1, [r4, #24]
  6023d0:	e5900004 	ldr	r0, [r0, #4]
  6023d4:	e8bd4010 	pop	{r4, lr}
  6023d8:	eaff2821 	b	5cc464 <_ZN7Mission15removeConditionEP17IMissionCondition>
