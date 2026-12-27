/* _ZN7Vehicle13postExplosionEv
 * Vehicle::postExplosion()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4837
 * Address: 0x006283c8  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 4837
 * Status: analysis listing
 */

006283c8 <_ZN7Vehicle13postExplosionEv>:
  6283c8:	e92d4010 	push	{r4, lr}
  6283cc:	e3a03000 	mov	r3, #0	; 0x0
  6283d0:	e5c03790 	strb	r3, [r0, #1936]
  6283d4:	e3a03001 	mov	r3, #1	; 0x1
  6283d8:	e5c03791 	strb	r3, [r0, #1937]
  6283dc:	e1a04000 	mov	r4, r0
  6283e0:	ebffffe0 	bl	628368 <_ZN7Vehicle10immobilizeEv>
  6283e4:	e1a00004 	mov	r0, r4
  6283e8:	e8bd4010 	pop	{r4, lr}
  6283ec:	eaffff60 	b	628174 <_ZN7Vehicle10hideWheelsEv>
