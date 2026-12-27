/* _ZNK7Vehicle6hasLodEv
 * Vehicle::hasLod() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17707
 * Address: 0x004a4d8c  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 17707
 * Status: analysis listing
 */

004a4d8c <_ZNK7Vehicle6hasLodEv>:
  4a4d8c:	e5903740 	ldr	r3, [r0, #1856]
  4a4d90:	e3530000 	cmp	r3, #0	; 0x0
  4a4d94:	13a00001 	movne	r0, #1	; 0x1
  4a4d98:	112fff1e 	bxne	lr
  4a4d9c:	e5900744 	ldr	r0, [r0, #1860]
  4a4da0:	e2500000 	subs	r0, r0, #0	; 0x0
  4a4da4:	13a00001 	movne	r0, #1	; 0x1
  4a4da8:	e12fff1e 	bx	lr
