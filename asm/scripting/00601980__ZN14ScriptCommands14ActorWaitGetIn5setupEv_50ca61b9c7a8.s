/* _ZN14ScriptCommands14ActorWaitGetIn5setupEv
 * ScriptCommands::ActorWaitGetIn::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30795
 * Address: 0x00601980  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 30795
 * Status: analysis listing
 */

00601980 <_ZN14ScriptCommands14ActorWaitGetIn5setupEv>:
  601980:	e92d4070 	push	{r4, r5, r6, lr}
  601984:	e5905004 	ldr	r5, [r0, #4]
  601988:	e1a04000 	mov	r4, r0
  60198c:	e2801010 	add	r1, r0, #16	; 0x10
  601990:	e1a00005 	mov	r0, r5
  601994:	ebfa0438 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  601998:	e3a03001 	mov	r3, #1	; 0x1
  60199c:	e5850018 	str	r0, [r5, #24]
  6019a0:	e5c43018 	strb	r3, [r4, #24]
  6019a4:	e8bd8070 	pop	{r4, r5, r6, pc}
