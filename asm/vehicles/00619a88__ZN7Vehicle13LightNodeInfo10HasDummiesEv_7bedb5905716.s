/* _ZN7Vehicle13LightNodeInfo10HasDummiesEv
 * Vehicle::LightNodeInfo::HasDummies()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2057
 * Address: 0x00619a88  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 2057
 * Status: analysis listing
 */

00619a88 <_ZN7Vehicle13LightNodeInfo10HasDummiesEv>:
  619a88:	e5903010 	ldr	r3, [r0, #16]
  619a8c:	e3530000 	cmp	r3, #0	; 0x0
  619a90:	13a00001 	movne	r0, #1	; 0x1
  619a94:	112fff1e 	bxne	lr
  619a98:	e590001c 	ldr	r0, [r0, #28]
  619a9c:	e2500000 	subs	r0, r0, #0	; 0x0
  619aa0:	13a00001 	movne	r0, #1	; 0x1
  619aa4:	e12fff1e 	bx	lr
