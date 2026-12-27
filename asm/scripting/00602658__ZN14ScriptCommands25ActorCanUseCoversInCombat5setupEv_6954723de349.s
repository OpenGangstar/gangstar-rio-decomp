/* _ZN14ScriptCommands25ActorCanUseCoversInCombat5setupEv
 * ScriptCommands::ActorCanUseCoversInCombat::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3821
 * Address: 0x00602658  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 3821
 * Status: analysis listing
 */

00602658 <_ZN14ScriptCommands25ActorCanUseCoversInCombat5setupEv>:
  602658:	e92d4010 	push	{r4, lr}
  60265c:	e2801014 	add	r1, r0, #20	; 0x14
  602660:	e1a04000 	mov	r4, r0
  602664:	e5900004 	ldr	r0, [r0, #4]
  602668:	ebfa0103 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  60266c:	e5d43010 	ldrb	r3, [r4, #16]
  602670:	e5c038f8 	strb	r3, [r0, #2296]
  602674:	e8bd8010 	pop	{r4, pc}
