/* _ZN14ScriptCommands16ActorLowerWeapon5setupEv
 * ScriptCommands::ActorLowerWeapon::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35344
 * Address: 0x00600278  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 35344
 * Status: analysis listing
 */

00600278 <_ZN14ScriptCommands16ActorLowerWeapon5setupEv>:
  600278:	e92d4010 	push	{r4, lr}
  60027c:	e2801010 	add	r1, r0, #16	; 0x10
  600280:	e5900004 	ldr	r0, [r0, #4]
  600284:	ebfa09fc 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  600288:	e5903000 	ldr	r3, [r0]
  60028c:	e1a0e00f 	mov	lr, pc
  600290:	e593f158 	ldr	pc, [r3, #344]
  600294:	e8bd8010 	pop	{r4, pc}
