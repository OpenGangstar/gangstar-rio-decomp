/* _ZNK7Vehicle21getThrownOutAnimationEi
 * Vehicle::getThrownOutAnimation(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34934
 * Address: 0x006290f0  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 34934
 * Status: analysis listing
 */

006290f0 <_ZNK7Vehicle21getThrownOutAnimationEi>:
  6290f0:	e3510003 	cmp	r1, #3	; 0x3
  6290f4:	83e00000 	mvnhi	r0, #0	; 0x0
  6290f8:	812fff1e 	bxhi	lr
  6290fc:	e59f3008 	ldr	r3, [pc, #8]	; 62910c <_ZNK7Vehicle21getThrownOutAnimationEi+0x1c>
  629100:	e08f3003 	add	r3, pc, r3
  629104:	e7930101 	ldr	r0, [r3, r1, lsl #2]
  629108:	e12fff1e 	bx	lr
  62910c:	0072d024 	.word	0x0072d024
