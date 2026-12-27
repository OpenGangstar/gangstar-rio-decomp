/* _ZN14ScriptCommands15ActorLeaveCover5setupEv
 * ScriptCommands::ActorLeaveCover::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17323
 * Address: 0x0060223c  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 17323
 * Status: analysis listing
 */

0060223c <_ZN14ScriptCommands15ActorLeaveCover5setupEv>:
  60223c:	e92d4010 	push	{r4, lr}
  602240:	e5903004 	ldr	r3, [r0, #4]
  602244:	e5d01010 	ldrb	r1, [r0, #16]
  602248:	e5933018 	ldr	r3, [r3, #24]
  60224c:	e1a00003 	mov	r0, r3
  602250:	e5933000 	ldr	r3, [r3]
  602254:	e1a0e00f 	mov	lr, pc
  602258:	e593f150 	ldr	pc, [r3, #336]
  60225c:	e8bd8010 	pop	{r4, pc}
