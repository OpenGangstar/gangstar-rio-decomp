/* _ZN14ScriptCommands10ObjectStop5setupEv
 * ScriptCommands::ObjectStop::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2564
 * Address: 0x00609f04  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 2564
 * Status: analysis listing
 */

00609f04 <_ZN14ScriptCommands10ObjectStop5setupEv>:
  609f04:	e92d4010 	push	{r4, lr}
  609f08:	e2801010 	add	r1, r0, #16	; 0x10
  609f0c:	e5900004 	ldr	r0, [r0, #4]
  609f10:	ebf9e2d9 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  609f14:	e5903000 	ldr	r3, [r0]
  609f18:	e1a0e00f 	mov	lr, pc
  609f1c:	e593f0c4 	ldr	pc, [r3, #196]
  609f20:	e8bd8010 	pop	{r4, pc}
