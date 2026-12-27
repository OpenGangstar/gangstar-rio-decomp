/* _ZN14ScriptCommands18VehicleUnlockDoors5setupEv
 * ScriptCommands::VehicleUnlockDoors::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1122
 * Address: 0x006040ac  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 1122
 * Status: analysis listing
 */

006040ac <_ZN14ScriptCommands18VehicleUnlockDoors5setupEv>:
  6040ac:	e92d4010 	push	{r4, lr}
  6040b0:	e2801010 	add	r1, r0, #16	; 0x10
  6040b4:	e5900004 	ldr	r0, [r0, #4]
  6040b8:	ebf9fa6f 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  6040bc:	e5903008 	ldr	r3, [r0, #8]
  6040c0:	e3c33802 	bic	r3, r3, #131072	; 0x20000
  6040c4:	e5803008 	str	r3, [r0, #8]
  6040c8:	e8bd8010 	pop	{r4, pc}
