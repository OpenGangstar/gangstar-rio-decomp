/* _ZN14ScriptCommands14VehicleSetLock6revertEv
 * ScriptCommands::VehicleSetLock::revert()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 36367
 * Address: 0x00603d14  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 36367
 * Status: analysis listing
 */

00603d14 <_ZN14ScriptCommands14VehicleSetLock6revertEv>:
  603d14:	e92d4010 	push	{r4, lr}
  603d18:	ebf633c0 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  603d1c:	e3a01000 	mov	r1, #0	; 0x0
  603d20:	e8bd4010 	pop	{r4, lr}
  603d24:	eafd4ff0 	b	557cec <_ZN13ScriptManager16setLockedVehicleEP7Vehicle>
