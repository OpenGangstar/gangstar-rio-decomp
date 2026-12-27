/* _ZN14ScriptCommands14ActorSetBusted5setupEv
 * ScriptCommands::ActorSetBusted::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7708
 * Address: 0x005ff790  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 7708
 * Status: analysis listing
 */

005ff790 <_ZN14ScriptCommands14ActorSetBusted5setupEv>:
  5ff790:	e92d4010 	push	{r4, lr}
  5ff794:	e2801014 	add	r1, r0, #20	; 0x14
  5ff798:	e1a04000 	mov	r4, r0
  5ff79c:	e5900004 	ldr	r0, [r0, #4]
  5ff7a0:	ebfa0cb5 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5ff7a4:	e5d41010 	ldrb	r1, [r4, #16]
  5ff7a8:	e5903000 	ldr	r3, [r0]
  5ff7ac:	e1a0e00f 	mov	lr, pc
  5ff7b0:	e593f204 	ldr	pc, [r3, #516]
  5ff7b4:	e8bd8010 	pop	{r4, pc}
