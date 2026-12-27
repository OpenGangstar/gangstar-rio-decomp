/* _ZN14ScriptCommands14VehicleDestroy5setupEv
 * ScriptCommands::VehicleDestroy::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28777
 * Address: 0x00603608  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 28777
 * Status: analysis listing
 */

00603608 <_ZN14ScriptCommands14VehicleDestroy5setupEv>:
  603608:	e92d4010 	push	{r4, lr}
  60360c:	e2801014 	add	r1, r0, #20	; 0x14
  603610:	e1a04000 	mov	r4, r0
  603614:	e5900004 	ldr	r0, [r0, #4]
  603618:	ebf9fd17 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  60361c:	e5943004 	ldr	r3, [r4, #4]
  603620:	e5830018 	str	r0, [r3, #24]
  603624:	e8bd8010 	pop	{r4, pc}
