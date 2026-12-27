/* _ZN14ScriptCommands14ActorCanGetOut5setupEv
 * ScriptCommands::ActorCanGetOut::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11640
 * Address: 0x006026fc  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 11640
 * Status: analysis listing
 */

006026fc <_ZN14ScriptCommands14ActorCanGetOut5setupEv>:
  6026fc:	e92d4010 	push	{r4, lr}
  602700:	e2801014 	add	r1, r0, #20	; 0x14
  602704:	e1a04000 	mov	r4, r0
  602708:	e5900004 	ldr	r0, [r0, #4]
  60270c:	ebfa00da 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  602710:	e5d43010 	ldrb	r3, [r4, #16]
  602714:	e5c038f9 	strb	r3, [r0, #2297]
  602718:	e8bd8010 	pop	{r4, pc}
