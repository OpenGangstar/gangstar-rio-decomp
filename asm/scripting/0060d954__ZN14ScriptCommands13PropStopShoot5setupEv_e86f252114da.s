/* _ZN14ScriptCommands13PropStopShoot5setupEv
 * ScriptCommands::PropStopShoot::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4446
 * Address: 0x0060d954  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 4446
 * Status: analysis listing
 */

0060d954 <_ZN14ScriptCommands13PropStopShoot5setupEv>:
  60d954:	e92d4010 	push	{r4, lr}
  60d958:	e2801010 	add	r1, r0, #16	; 0x10
  60d95c:	e5900004 	ldr	r0, [r0, #4]
  60d960:	ebf9d445 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  60d964:	e8bd4010 	pop	{r4, lr}
  60d968:	eafdaf76 	b	579748 <_ZN9Character12stopShootingEv>
