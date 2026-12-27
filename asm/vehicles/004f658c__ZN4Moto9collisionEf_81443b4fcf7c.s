/* _ZN4Moto9collisionEf
 * Moto::collision(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32413
 * Address: 0x004f658c  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Moto; source candidate from embedded path
 * Source file candidate: Moto.cpp
 * Section: .text
 * Alias symbol indices: 32413
 * Status: analysis listing
 */

004f658c <_ZN4Moto9collisionEf>:
  4f658c:	e92d4010 	push	{r4, lr}
  4f6590:	e1a04000 	mov	r4, r0
  4f6594:	eb04c560 	bl	627b1c <_ZN7Vehicle9collisionEf>
  4f6598:	e3a03001 	mov	r3, #1	; 0x1
  4f659c:	e5c43834 	strb	r3, [r4, #2100]
  4f65a0:	e8bd8010 	pop	{r4, pc}
