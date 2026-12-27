/* _ZN14ScriptCommands16ActorMeleeAttack5setupEv
 * ScriptCommands::ActorMeleeAttack::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5492
 * Address: 0x00600550  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 5492
 * Status: analysis listing
 */

00600550 <_ZN14ScriptCommands16ActorMeleeAttack5setupEv>:
  600550:	e92d4010 	push	{r4, lr}
  600554:	e2801010 	add	r1, r0, #16	; 0x10
  600558:	e5900004 	ldr	r0, [r0, #4]
  60055c:	ebfa0946 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  600560:	e8bd4010 	pop	{r4, lr}
  600564:	eafdf58a 	b	57db94 <_ZN9Character11meleeAttackEv>
