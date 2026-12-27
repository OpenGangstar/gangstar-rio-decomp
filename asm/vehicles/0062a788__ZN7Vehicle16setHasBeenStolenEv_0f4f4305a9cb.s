/* _ZN7Vehicle16setHasBeenStolenEv
 * Vehicle::setHasBeenStolen()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22588
 * Address: 0x0062a788  Size: 0xc
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 22588
 * Status: analysis listing
 */

0062a788 <_ZN7Vehicle16setHasBeenStolenEv>:
  62a788:	e3a03001 	mov	r3, #1	; 0x1
  62a78c:	e5c035c8 	strb	r3, [r0, #1480]
  62a790:	e12fff1e 	bx	lr
