/* _ZN14ScriptCommands16VehicleLockDoors6revertEv
 * ScriptCommands::VehicleLockDoors::revert()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34034
 * Address: 0x00603f9c  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 34034
 * Status: analysis listing
 */

00603f9c <_ZN14ScriptCommands16VehicleLockDoors6revertEv>:
  603f9c:	e92d4010 	push	{r4, lr}
  603fa0:	e2801010 	add	r1, r0, #16	; 0x10
  603fa4:	e5900004 	ldr	r0, [r0, #4]
  603fa8:	ebf9fab3 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  603fac:	e5903008 	ldr	r3, [r0, #8]
  603fb0:	e3c33802 	bic	r3, r3, #131072	; 0x20000
  603fb4:	e5803008 	str	r3, [r0, #8]
  603fb8:	e8bd8010 	pop	{r4, pc}
