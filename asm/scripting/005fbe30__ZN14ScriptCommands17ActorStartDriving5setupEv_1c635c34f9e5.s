/* _ZN14ScriptCommands17ActorStartDriving5setupEv
 * ScriptCommands::ActorStartDriving::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31496
 * Address: 0x005fbe30  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 31496
 * Status: analysis listing
 */

005fbe30 <_ZN14ScriptCommands17ActorStartDriving5setupEv>:
  5fbe30:	e92d4010 	push	{r4, lr}
  5fbe34:	e5903004 	ldr	r3, [r0, #4]
  5fbe38:	e5933018 	ldr	r3, [r3, #24]
  5fbe3c:	e1a00003 	mov	r0, r3
  5fbe40:	e5933000 	ldr	r3, [r3]
  5fbe44:	e1a0e00f 	mov	lr, pc
  5fbe48:	e593f140 	ldr	pc, [r3, #320]
  5fbe4c:	e2503000 	subs	r3, r0, #0	; 0x0
  5fbe50:	08bd8010 	popeq	{r4, pc}
  5fbe54:	e5933000 	ldr	r3, [r3]
  5fbe58:	e1a0e00f 	mov	lr, pc
  5fbe5c:	e593f118 	ldr	pc, [r3, #280]
  5fbe60:	e8bd8010 	pop	{r4, pc}
