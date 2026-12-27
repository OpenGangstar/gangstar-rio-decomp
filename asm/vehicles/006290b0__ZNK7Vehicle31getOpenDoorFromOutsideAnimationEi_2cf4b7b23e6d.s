/* _ZNK7Vehicle31getOpenDoorFromOutsideAnimationEi
 * Vehicle::getOpenDoorFromOutsideAnimation(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3667
 * Address: 0x006290b0  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 3667
 * Status: analysis listing
 */

006290b0 <_ZNK7Vehicle31getOpenDoorFromOutsideAnimationEi>:
  6290b0:	e3510003 	cmp	r1, #3	; 0x3
  6290b4:	83e00000 	mvnhi	r0, #0	; 0x0
  6290b8:	812fff1e 	bxhi	lr
  6290bc:	e59f3008 	ldr	r3, [pc, #8]	; 6290cc <_ZNK7Vehicle31getOpenDoorFromOutsideAnimationEi+0x1c>
  6290c0:	e08f3003 	add	r3, pc, r3
  6290c4:	e7930101 	ldr	r0, [r3, r1, lsl #2]
  6290c8:	e12fff1e 	bx	lr
  6290cc:	0072d044 	.word	0x0072d044
