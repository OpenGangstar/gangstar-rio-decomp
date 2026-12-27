/* _ZN14ScriptCommands17ObjectSetProperty5setupEv
 * ScriptCommands::ObjectSetProperty::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8436
 * Address: 0x00609a88  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 8436
 * Status: analysis listing
 */

00609a88 <_ZN14ScriptCommands17ObjectSetProperty5setupEv>:
  609a88:	e92d4010 	push	{r4, lr}
  609a8c:	e5903004 	ldr	r3, [r0, #4]
  609a90:	e5902018 	ldr	r2, [r0, #24]
  609a94:	e5901010 	ldr	r1, [r0, #16]
  609a98:	e5933018 	ldr	r3, [r3, #24]
  609a9c:	e1a00003 	mov	r0, r3
  609aa0:	e5933000 	ldr	r3, [r3]
  609aa4:	e1a0e00f 	mov	lr, pc
  609aa8:	e593f028 	ldr	pc, [r3, #40]
  609aac:	e8bd8010 	pop	{r4, pc}
