/* _ZN14ScriptCommands20ActorSetMinimumRange5setupEv
 * ScriptCommands::ActorSetMinimumRange::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26282
 * Address: 0x006034cc  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 26282
 * Status: analysis listing
 */

006034cc <_ZN14ScriptCommands20ActorSetMinimumRange5setupEv>:
  6034cc:	e92d4010 	push	{r4, lr}
  6034d0:	e2801014 	add	r1, r0, #20	; 0x14
  6034d4:	e1a04000 	mov	r4, r0
  6034d8:	e5900004 	ldr	r0, [r0, #4]
  6034dc:	ebf9fd66 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  6034e0:	e5943010 	ldr	r3, [r4, #16]
  6034e4:	e5803a58 	str	r3, [r0, #2648]
  6034e8:	e8bd8010 	pop	{r4, pc}
