/* _ZNK7Vehicle30getOpenDoorFromInsideAnimationEi
 * Vehicle::getOpenDoorFromInsideAnimation(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19211
 * Address: 0x00629070  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 19211
 * Status: analysis listing
 */

00629070 <_ZNK7Vehicle30getOpenDoorFromInsideAnimationEi>:
  629070:	e3510003 	cmp	r1, #3	; 0x3
  629074:	83e00000 	mvnhi	r0, #0	; 0x0
  629078:	812fff1e 	bxhi	lr
  62907c:	e59f3008 	ldr	r3, [pc, #8]	; 62908c <_ZNK7Vehicle30getOpenDoorFromInsideAnimationEi+0x1c>
  629080:	e08f3003 	add	r3, pc, r3
  629084:	e7930101 	ldr	r0, [r3, r1, lsl #2]
  629088:	e12fff1e 	bx	lr
  62908c:	0072d064 	.word	0x0072d064
