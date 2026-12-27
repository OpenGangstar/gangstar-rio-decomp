/* _ZN14ScriptCommands14ActorTakeCover5setupEv
 * ScriptCommands::ActorTakeCover::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3920
 * Address: 0x006021a8  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 3920
 * Status: analysis listing
 */

006021a8 <_ZN14ScriptCommands14ActorTakeCover5setupEv>:
  6021a8:	e92d4010 	push	{r4, lr}
  6021ac:	e5903004 	ldr	r3, [r0, #4]
  6021b0:	e5d01010 	ldrb	r1, [r0, #16]
  6021b4:	e5933018 	ldr	r3, [r3, #24]
  6021b8:	e1a00003 	mov	r0, r3
  6021bc:	e5933000 	ldr	r3, [r3]
  6021c0:	e1a0e00f 	mov	lr, pc
  6021c4:	e593f14c 	ldr	pc, [r3, #332]
  6021c8:	e8bd8010 	pop	{r4, pc}
