/* _ZN13ScriptManager16setLockedVehicleEP7Vehicle
 * ScriptManager::setLockedVehicle(Vehicle*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27316
 * Address: 0x00557cec  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 27316
 * Status: analysis listing
 */

00557cec <_ZN13ScriptManager16setLockedVehicleEP7Vehicle>:
  557cec:	e3a03000 	mov	r3, #0	; 0x0
  557cf0:	e58014ac 	str	r1, [r0, #1196]
  557cf4:	e5c034b0 	strb	r3, [r0, #1200]
  557cf8:	e12fff1e 	bx	lr
