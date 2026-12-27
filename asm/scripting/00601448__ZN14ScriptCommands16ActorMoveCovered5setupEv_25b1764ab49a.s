/* _ZN14ScriptCommands16ActorMoveCovered5setupEv
 * ScriptCommands::ActorMoveCovered::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16482
 * Address: 0x00601448  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 16482
 * Status: analysis listing
 */

00601448 <_ZN14ScriptCommands16ActorMoveCovered5setupEv>:
  601448:	e92d4010 	push	{r4, lr}
  60144c:	eddf7a0a 	flds	s15, [pc, #40]
  601450:	ed907a04 	flds	s14, [r0, #16]
  601454:	ee676a27 	fmuls	s13, s14, s15
  601458:	e5903004 	ldr	r3, [r0, #4]
  60145c:	e5902014 	ldr	r2, [r0, #20]
  601460:	e5933018 	ldr	r3, [r3, #24]
  601464:	e1a00003 	mov	r0, r3
  601468:	e5933000 	ldr	r3, [r3]
  60146c:	ee161a90 	fmrs	r1, s13
  601470:	e1a0e00f 	mov	lr, pc
  601474:	e593f18c 	ldr	pc, [r3, #396]
  601478:	e8bd8010 	pop	{r4, pc}
  60147c:	3c8efa35 	.word	0x3c8efa35
