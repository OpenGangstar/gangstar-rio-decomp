/* _ZN14ScriptCommands11ActorReload5setupEv
 * ScriptCommands::ActorReload::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16993
 * Address: 0x006008b0  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 16993
 * Status: analysis listing
 */

006008b0 <_ZN14ScriptCommands11ActorReload5setupEv>:
  6008b0:	e92d4010 	push	{r4, lr}
  6008b4:	e2801010 	add	r1, r0, #16	; 0x10
  6008b8:	e5900004 	ldr	r0, [r0, #4]
  6008bc:	ebfa086e 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  6008c0:	e8bd4010 	pop	{r4, lr}
  6008c4:	eafde671 	b	57a290 <_ZN9Character12reloadWeaponEv>
