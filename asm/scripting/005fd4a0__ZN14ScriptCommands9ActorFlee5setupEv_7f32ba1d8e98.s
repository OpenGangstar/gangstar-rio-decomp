/* _ZN14ScriptCommands9ActorFlee5setupEv
 * ScriptCommands::ActorFlee::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18008
 * Address: 0x005fd4a0  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 18008
 * Status: analysis listing
 */

005fd4a0 <_ZN14ScriptCommands9ActorFlee5setupEv>:
  5fd4a0:	e92d4010 	push	{r4, lr}
  5fd4a4:	e2801014 	add	r1, r0, #20	; 0x14
  5fd4a8:	e1a04000 	mov	r4, r0
  5fd4ac:	e5900004 	ldr	r0, [r0, #4]
  5fd4b0:	ebfa1571 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5fd4b4:	e5d41010 	ldrb	r1, [r4, #16]
  5fd4b8:	e8bd4010 	pop	{r4, lr}
  5fd4bc:	eafe0fa6 	b	58135c <_ZN9Character4fleeEb>
