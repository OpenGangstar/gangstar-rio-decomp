/* _ZN14ScriptCommands14VehicleDestroy6updateEi
 * ScriptCommands::VehicleDestroy::update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23919
 * Address: 0x00603628  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 23919
 * Status: analysis listing
 */

00603628 <_ZN14ScriptCommands14VehicleDestroy6updateEi>:
  603628:	e92d4010 	push	{r4, lr}
  60362c:	e5903004 	ldr	r3, [r0, #4]
  603630:	e5d02010 	ldrb	r2, [r0, #16]
  603634:	e5d01011 	ldrb	r1, [r0, #17]
  603638:	e5933018 	ldr	r3, [r3, #24]
  60363c:	e1a00003 	mov	r0, r3
  603640:	e5933000 	ldr	r3, [r3]
  603644:	e1a0e00f 	mov	lr, pc
  603648:	e593f190 	ldr	pc, [r3, #400]
  60364c:	e3a00001 	mov	r0, #1	; 0x1
  603650:	e8bd8010 	pop	{r4, pc}
