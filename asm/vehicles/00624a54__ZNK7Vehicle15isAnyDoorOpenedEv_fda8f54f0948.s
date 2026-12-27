/* _ZNK7Vehicle15isAnyDoorOpenedEv
 * Vehicle::isAnyDoorOpened() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8734
 * Address: 0x00624a54  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 8734
 * Status: analysis listing
 */

00624a54 <_ZNK7Vehicle15isAnyDoorOpenedEv>:
  624a54:	e92d4010 	push	{r4, lr}
  624a58:	eb000026 	bl	624af8 <_ZNK7Vehicle14areDoorsClosedEv>
  624a5c:	e2200001 	eor	r0, r0, #1	; 0x1
  624a60:	e6ef0070 	uxtb	r0, r0
  624a64:	e8bd8010 	pop	{r4, pc}
