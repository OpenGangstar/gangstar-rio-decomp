/* _ZN14ScriptCommands13ActorCanFight5setupEv
 * ScriptCommands::ActorCanFight::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30182
 * Address: 0x00602464  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 30182
 * Status: analysis listing
 */

00602464 <_ZN14ScriptCommands13ActorCanFight5setupEv>:
  602464:	e92d4010 	push	{r4, lr}
  602468:	e2801014 	add	r1, r0, #20	; 0x14
  60246c:	e1a04000 	mov	r4, r0
  602470:	e5900004 	ldr	r0, [r0, #4]
  602474:	ebfa0180 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  602478:	e5d43010 	ldrb	r3, [r4, #16]
  60247c:	e5c038f4 	strb	r3, [r0, #2292]
  602480:	e5d43011 	ldrb	r3, [r4, #17]
  602484:	e5c038f5 	strb	r3, [r0, #2293]
  602488:	e8bd8010 	pop	{r4, pc}
