/* _ZN14ScriptCommands9ActorSail5setupEv
 * ScriptCommands::ActorSail::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13995
 * Address: 0x005fd540  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 13995
 * Status: analysis listing
 */

005fd540 <_ZN14ScriptCommands9ActorSail5setupEv>:
  5fd540:	e92d4010 	push	{r4, lr}
  5fd544:	e5903004 	ldr	r3, [r0, #4]
  5fd548:	e5934018 	ldr	r4, [r3, #24]
  5fd54c:	e1a00004 	mov	r0, r4
  5fd550:	ebfdd032 	bl	571620 <_ZN9Character16checkDestinationEv>
  5fd554:	e1a00004 	mov	r0, r4
  5fd558:	e8bd4010 	pop	{r4, lr}
  5fd55c:	eafde2b1 	b	576028 <_ZN9Character5driveEv>
