/* _ZNK7Vehicle17hasAccessibleSeatEv
 * Vehicle::hasAccessibleSeat() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30917
 * Address: 0x0061fc4c  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 30917
 * Status: analysis listing
 */

0061fc4c <_ZNK7Vehicle17hasAccessibleSeatEv>:
  61fc4c:	e92d4010 	push	{r4, lr}
  61fc50:	eb000002 	bl	61fc60 <_ZNK7Vehicle17getAccessibleSeatEv>
  61fc54:	e2900001 	adds	r0, r0, #1	; 0x1
  61fc58:	13a00001 	movne	r0, #1	; 0x1
  61fc5c:	e8bd8010 	pop	{r4, pc}
