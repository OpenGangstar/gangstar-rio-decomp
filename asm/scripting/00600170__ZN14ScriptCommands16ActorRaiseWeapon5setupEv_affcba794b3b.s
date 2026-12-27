/* _ZN14ScriptCommands16ActorRaiseWeapon5setupEv
 * ScriptCommands::ActorRaiseWeapon::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16080
 * Address: 0x00600170  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 16080
 * Status: analysis listing
 */

00600170 <_ZN14ScriptCommands16ActorRaiseWeapon5setupEv>:
  600170:	e92d4010 	push	{r4, lr}
  600174:	e2801010 	add	r1, r0, #16	; 0x10
  600178:	e5900004 	ldr	r0, [r0, #4]
  60017c:	ebfa0a3e 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  600180:	e8bd4010 	pop	{r4, lr}
  600184:	eafde3a1 	b	579010 <_ZN9Character10drawWeaponEv>
