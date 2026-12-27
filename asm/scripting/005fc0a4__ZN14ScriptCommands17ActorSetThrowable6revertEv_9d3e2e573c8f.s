/* _ZN14ScriptCommands17ActorSetThrowable6revertEv
 * ScriptCommands::ActorSetThrowable::revert()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23945
 * Address: 0x005fc0a4  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 23945
 * Status: analysis listing
 */

005fc0a4 <_ZN14ScriptCommands17ActorSetThrowable6revertEv>:
  5fc0a4:	e92d4010 	push	{r4, lr}
  5fc0a8:	e2801010 	add	r1, r0, #16	; 0x10
  5fc0ac:	e1a04000 	mov	r4, r0
  5fc0b0:	e5900004 	ldr	r0, [r0, #4]
  5fc0b4:	ebfa1a70 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5fc0b8:	e5d43014 	ldrb	r3, [r4, #20]
  5fc0bc:	e2233001 	eor	r3, r3, #1	; 0x1
  5fc0c0:	e5c03622 	strb	r3, [r0, #1570]
  5fc0c4:	e8bd8010 	pop	{r4, pc}
