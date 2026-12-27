/* _ZN7Vehicle8getWheelEi
 * Vehicle::getWheel(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22821
 * Address: 0x00629258  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 22821
 * Status: analysis listing
 */

00629258 <_ZN7Vehicle8getWheelEi>:
  629258:	e59032dc 	ldr	r3, [r0, #732]
  62925c:	e1530001 	cmp	r3, r1
  629260:	c0811101 	addgt	r1, r1, r1, lsl #2
  629264:	d3a00000 	movle	r0, #0	; 0x0
  629268:	c59032e0 	ldrgt	r3, [r0, #736]
  62926c:	c0830201 	addgt	r0, r3, r1, lsl #4
  629270:	e12fff1e 	bx	lr
