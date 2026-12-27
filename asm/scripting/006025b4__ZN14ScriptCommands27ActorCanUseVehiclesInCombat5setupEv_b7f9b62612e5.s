/* _ZN14ScriptCommands27ActorCanUseVehiclesInCombat5setupEv
 * ScriptCommands::ActorCanUseVehiclesInCombat::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20124
 * Address: 0x006025b4  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 20124
 * Status: analysis listing
 */

006025b4 <_ZN14ScriptCommands27ActorCanUseVehiclesInCombat5setupEv>:
  6025b4:	e92d4010 	push	{r4, lr}
  6025b8:	e2801014 	add	r1, r0, #20	; 0x14
  6025bc:	e1a04000 	mov	r4, r0
  6025c0:	e5900004 	ldr	r0, [r0, #4]
  6025c4:	ebfa012c 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  6025c8:	e5d43010 	ldrb	r3, [r4, #16]
  6025cc:	e5c038f7 	strb	r3, [r0, #2295]
  6025d0:	e8bd8010 	pop	{r4, pc}
