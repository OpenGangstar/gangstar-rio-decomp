/* _ZN7VehicleD0Ev
 * Vehicle::~Vehicle()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14235
 * Address: 0x00618298  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 14235
 * Status: analysis listing
 */

00618298 <_ZN7VehicleD0Ev>:
  618298:	e92d4010 	push	{r4, lr}
  61829c:	e1a04000 	mov	r4, r0
  6182a0:	ebffff2f 	bl	617f64 <_ZN7VehicleD1Ev>
  6182a4:	e1a00004 	mov	r0, r4
  6182a8:	ebf5d0ed 	bl	38c664 <_ZdlPv>
  6182ac:	e1a00004 	mov	r0, r4
  6182b0:	e8bd8010 	pop	{r4, pc}
