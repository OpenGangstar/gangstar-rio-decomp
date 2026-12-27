/* _ZN14ScriptCommands16VehicleLockDoors5setupEv
 * ScriptCommands::VehicleLockDoors::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27456
 * Address: 0x00603f7c  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 27456
 * Status: analysis listing
 */

00603f7c <_ZN14ScriptCommands16VehicleLockDoors5setupEv>:
  603f7c:	e92d4010 	push	{r4, lr}
  603f80:	e2801010 	add	r1, r0, #16	; 0x10
  603f84:	e5900004 	ldr	r0, [r0, #4]
  603f88:	ebf9fabb 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  603f8c:	e5903008 	ldr	r3, [r0, #8]
  603f90:	e3833802 	orr	r3, r3, #131072	; 0x20000
  603f94:	e5803008 	str	r3, [r0, #8]
  603f98:	e8bd8010 	pop	{r4, pc}
