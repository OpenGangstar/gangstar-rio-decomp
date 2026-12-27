/* _ZN14ScriptCommands14ActorAimTarget5setupEv
 * ScriptCommands::ActorAimTarget::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11636
 * Address: 0x00601588  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 11636
 * Status: analysis listing
 */

00601588 <_ZN14ScriptCommands14ActorAimTarget5setupEv>:
  601588:	e92d4010 	push	{r4, lr}
  60158c:	e2801010 	add	r1, r0, #16	; 0x10
  601590:	e5900004 	ldr	r0, [r0, #4]
  601594:	ebfa0538 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  601598:	e8bd4010 	pop	{r4, lr}
  60159c:	eafe471a 	b	59320c <_ZN9Character14setAimingTimerEv>
