/* _ZN14ScriptCommands34SystemPreventSpawnInFrontOfVehicle6revertEv
 * ScriptCommands::SystemPreventSpawnInFrontOfVehicle::revert()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21191
 * Address: 0x00612f24  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 21191
 * Status: analysis listing
 */

00612f24 <_ZN14ScriptCommands34SystemPreventSpawnInFrontOfVehicle6revertEv>:
  612f24:	e59f3008 	ldr	r3, [pc, #8]	; 612f34 <_ZN14ScriptCommands34SystemPreventSpawnInFrontOfVehicle6revertEv+0x10>
  612f28:	e3a01000 	mov	r1, #0	; 0x0
  612f2c:	e79f0003 	ldr	r0, [pc, r3]
  612f30:	eafab644 	b	4c0848 <_ZN8SpawnMgr16SetChasedVehicleEP7Vehicle>
  612f34:	00874f6c 	.word	0x00874f6c
