/* _ZN14ScriptCommands9ActorMove5setupEv
 * ScriptCommands::ActorMove::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2081
 * Address: 0x005fb3f8  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 2081
 * Status: analysis listing
 */

005fb3f8 <_ZN14ScriptCommands9ActorMove5setupEv>:
  5fb3f8:	e92d4010 	push	{r4, lr}
  5fb3fc:	e2801010 	add	r1, r0, #16	; 0x10
  5fb400:	e5900004 	ldr	r0, [r0, #4]
  5fb404:	ebfa1d9c 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5fb408:	e1a04000 	mov	r4, r0
  5fb40c:	ebfdd883 	bl	571620 <_ZN9Character16checkDestinationEv>
  5fb410:	e2841e85 	add	r1, r4, #2128	; 0x850
  5fb414:	e1a00004 	mov	r0, r4
  5fb418:	e281100c 	add	r1, r1, #12	; 0xc
  5fb41c:	e8bd4010 	pop	{r4, lr}
  5fb420:	eafdd4d7 	b	570784 <_ZN9Character18setTurnTowardPointERKN6glitch4core8vector3dIfEE>
