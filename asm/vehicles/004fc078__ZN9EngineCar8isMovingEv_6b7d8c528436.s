/* _ZN9EngineCar8isMovingEv
 * EngineCar::isMoving()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10921
 * Address: 0x004fc078  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:EngineCar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 10921
 * Status: analysis listing
 */

004fc078 <_ZN9EngineCar8isMovingEv>:
  4fc078:	e5d03169 	ldrb	r3, [r0, #361]
  4fc07c:	e3530000 	cmp	r3, #0	; 0x0
  4fc080:	13a00000 	movne	r0, #0	; 0x0
  4fc084:	112fff1e 	bxne	lr
  4fc088:	e5900164 	ldr	r0, [r0, #356]
  4fc08c:	e2700001 	rsbs	r0, r0, #1	; 0x1
  4fc090:	33a00000 	movcc	r0, #0	; 0x0
  4fc094:	e12fff1e 	bx	lr
