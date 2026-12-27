/* _ZNK7Vehicle9isOnWaterEv
 * Vehicle::isOnWater() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20392
 * Address: 0x006292cc  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 20392
 * Status: analysis listing
 */

006292cc <_ZNK7Vehicle9isOnWaterEv>:
  6292cc:	e590302c 	ldr	r3, [r0, #44]
  6292d0:	e3a01006 	mov	r1, #6	; 0x6
  6292d4:	e5930094 	ldr	r0, [r3, #148]
  6292d8:	eaf69a6e 	b	3cfc98 <_ZN10PhysicInfo19IsCurrentMaterialIDEi>
