/* _ZN14ScriptCommands12PlayerSwitch5setupEv
 * ScriptCommands::PlayerSwitch::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14441
 * Address: 0x0060bd74  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 14441
 * Status: analysis listing
 */

0060bd74 <_ZN14ScriptCommands12PlayerSwitch5setupEv>:
  60bd74:	e92d4010 	push	{r4, lr}
  60bd78:	e2801010 	add	r1, r0, #16	; 0x10
  60bd7c:	e5900004 	ldr	r0, [r0, #4]
  60bd80:	ebf9db3d 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  60bd84:	e8bd4010 	pop	{r4, lr}
  60bd88:	eafa9fe9 	b	4b3d34 <_ZN6Player12switchPlayerEPS_>
