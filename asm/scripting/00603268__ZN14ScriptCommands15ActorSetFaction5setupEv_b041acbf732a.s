/* _ZN14ScriptCommands15ActorSetFaction5setupEv
 * ScriptCommands::ActorSetFaction::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6135
 * Address: 0x00603268  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 6135
 * Status: analysis listing
 */

00603268 <_ZN14ScriptCommands15ActorSetFaction5setupEv>:
  603268:	e92d4010 	push	{r4, lr}
  60326c:	e2801014 	add	r1, r0, #20	; 0x14
  603270:	e1a04000 	mov	r4, r0
  603274:	e5900004 	ldr	r0, [r0, #4]
  603278:	ebf9fdff 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  60327c:	e5943010 	ldr	r3, [r4, #16]
  603280:	e58038d0 	str	r3, [r0, #2256]
  603284:	e8bd8010 	pop	{r4, pc}
