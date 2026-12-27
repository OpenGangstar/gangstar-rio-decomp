/* _ZN14ScriptCommands18ActorSetHijackable5setupEv
 * ScriptCommands::ActorSetHijackable::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11967
 * Address: 0x005fbfbc  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 11967
 * Status: analysis listing
 */

005fbfbc <_ZN14ScriptCommands18ActorSetHijackable5setupEv>:
  5fbfbc:	e92d4010 	push	{r4, lr}
  5fbfc0:	e2801014 	add	r1, r0, #20	; 0x14
  5fbfc4:	e1a04000 	mov	r4, r0
  5fbfc8:	e5900004 	ldr	r0, [r0, #4]
  5fbfcc:	ebfa1aaa 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5fbfd0:	e5d43010 	ldrb	r3, [r4, #16]
  5fbfd4:	e5c03621 	strb	r3, [r0, #1569]
  5fbfd8:	e8bd8010 	pop	{r4, pc}
