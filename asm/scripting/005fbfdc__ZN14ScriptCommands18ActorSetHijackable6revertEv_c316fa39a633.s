/* _ZN14ScriptCommands18ActorSetHijackable6revertEv
 * ScriptCommands::ActorSetHijackable::revert()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11248
 * Address: 0x005fbfdc  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 11248
 * Status: analysis listing
 */

005fbfdc <_ZN14ScriptCommands18ActorSetHijackable6revertEv>:
  5fbfdc:	e92d4010 	push	{r4, lr}
  5fbfe0:	e2801014 	add	r1, r0, #20	; 0x14
  5fbfe4:	e1a04000 	mov	r4, r0
  5fbfe8:	e5900004 	ldr	r0, [r0, #4]
  5fbfec:	ebfa1aa2 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5fbff0:	e5d43010 	ldrb	r3, [r4, #16]
  5fbff4:	e2233001 	eor	r3, r3, #1	; 0x1
  5fbff8:	e5c03621 	strb	r3, [r0, #1569]
  5fbffc:	e8bd8010 	pop	{r4, pc}
