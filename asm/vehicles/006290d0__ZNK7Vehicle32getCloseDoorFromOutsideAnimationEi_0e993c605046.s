/* _ZNK7Vehicle32getCloseDoorFromOutsideAnimationEi
 * Vehicle::getCloseDoorFromOutsideAnimation(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26230
 * Address: 0x006290d0  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 26230
 * Status: analysis listing
 */

006290d0 <_ZNK7Vehicle32getCloseDoorFromOutsideAnimationEi>:
  6290d0:	e3510003 	cmp	r1, #3	; 0x3
  6290d4:	83e00000 	mvnhi	r0, #0	; 0x0
  6290d8:	812fff1e 	bxhi	lr
  6290dc:	e59f3008 	ldr	r3, [pc, #8]	; 6290ec <_ZNK7Vehicle32getCloseDoorFromOutsideAnimationEi+0x1c>
  6290e0:	e08f3003 	add	r3, pc, r3
  6290e4:	e7930101 	ldr	r0, [r3, r1, lsl #2]
  6290e8:	e12fff1e 	bx	lr
  6290ec:	0072d034 	.word	0x0072d034
