/* _ZN14ScriptCommands20ActorDriveRecklessly5setupEv
 * ScriptCommands::ActorDriveRecklessly::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 113
 * Address: 0x005fd198  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 113
 * Status: analysis listing
 */

005fd198 <_ZN14ScriptCommands20ActorDriveRecklessly5setupEv>:
  5fd198:	e92d4010 	push	{r4, lr}
  5fd19c:	e2801014 	add	r1, r0, #20	; 0x14
  5fd1a0:	e1a04000 	mov	r4, r0
  5fd1a4:	e5900004 	ldr	r0, [r0, #4]
  5fd1a8:	ebfa1633 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5fd1ac:	e5d41010 	ldrb	r1, [r4, #16]
  5fd1b0:	e8bd4010 	pop	{r4, lr}
  5fd1b4:	eafdb6a5 	b	56ac50 <_ZN9Character18setDriveRecklesslyEb>
