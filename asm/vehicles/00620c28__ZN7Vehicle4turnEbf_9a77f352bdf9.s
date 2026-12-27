/* _ZN7Vehicle4turnEbf
 * Vehicle::turn(bool, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33222
 * Address: 0x00620c28  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 33222
 * Status: analysis listing
 */

00620c28 <_ZN7Vehicle4turnEbf>:
  620c28:	e5903518 	ldr	r3, [r0, #1304]
  620c2c:	e5c0150c 	strb	r1, [r0, #1292]
  620c30:	e3833004 	orr	r3, r3, #4	; 0x4
  620c34:	e5802510 	str	r2, [r0, #1296]
  620c38:	e5803518 	str	r3, [r0, #1304]
  620c3c:	e12fff1e 	bx	lr
