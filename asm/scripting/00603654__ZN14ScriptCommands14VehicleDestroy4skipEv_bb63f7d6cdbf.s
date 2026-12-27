/* _ZN14ScriptCommands14VehicleDestroy4skipEv
 * ScriptCommands::VehicleDestroy::skip()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34685
 * Address: 0x00603654  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 34685
 * Status: analysis listing
 */

00603654 <_ZN14ScriptCommands14VehicleDestroy4skipEv>:
  603654:	e92d4010 	push	{r4, lr}
  603658:	e5903004 	ldr	r3, [r0, #4]
  60365c:	e3a01000 	mov	r1, #0	; 0x0
  603660:	e1a02001 	mov	r2, r1
  603664:	e5933018 	ldr	r3, [r3, #24]
  603668:	e1a00003 	mov	r0, r3
  60366c:	e5933000 	ldr	r3, [r3]
  603670:	e1a0e00f 	mov	lr, pc
  603674:	e593f190 	ldr	pc, [r3, #400]
  603678:	e8bd8010 	pop	{r4, pc}
