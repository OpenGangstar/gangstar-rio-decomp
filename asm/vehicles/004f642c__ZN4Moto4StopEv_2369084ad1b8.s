/* _ZN4Moto4StopEv
 * Moto::Stop()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34276
 * Address: 0x004f642c  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Moto; source candidate from embedded path
 * Source file candidate: Moto.cpp
 * Section: .text
 * Alias symbol indices: 34276
 * Status: analysis listing
 */

004f642c <_ZN4Moto4StopEv>:
  4f642c:	e92d4010 	push	{r4, lr}
  4f6430:	e1a04000 	mov	r4, r0
  4f6434:	eb04b663 	bl	623dc8 <_ZN7Vehicle4StopEv>
  4f6438:	e3a03000 	mov	r3, #0	; 0x0
  4f643c:	e5c43834 	strb	r3, [r4, #2100]
  4f6440:	e8bd8010 	pop	{r4, pc}
