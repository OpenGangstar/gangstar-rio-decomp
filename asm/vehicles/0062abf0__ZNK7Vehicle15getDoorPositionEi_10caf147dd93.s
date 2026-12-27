/* _ZNK7Vehicle15getDoorPositionEi
 * Vehicle::getDoorPosition(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13508
 * Address: 0x0062abf0  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 13508
 * Status: analysis listing
 */

0062abf0 <_ZNK7Vehicle15getDoorPositionEi>:
  62abf0:	e92d4070 	push	{r4, r5, r6, lr}
  62abf4:	e1a04001 	mov	r4, r1
  62abf8:	e1a05000 	mov	r5, r0
  62abfc:	e1a01002 	mov	r1, r2
  62ac00:	e1a00004 	mov	r0, r4
  62ac04:	e1a06002 	mov	r6, r2
  62ac08:	eb000040 	bl	62ad10 <_ZNK7Vehicle12getDoorDummyEi>
  62ac0c:	e3500000 	cmp	r0, #0	; 0x0
  62ac10:	0a000007 	beq	62ac34 <_ZNK7Vehicle15getDoorPositionEi+0x44>
  62ac14:	e1a01006 	mov	r1, r6
  62ac18:	e1a00004 	mov	r0, r4
  62ac1c:	eb00003b 	bl	62ad10 <_ZNK7Vehicle12getDoorDummyEi>
  62ac20:	e1a01000 	mov	r1, r0
  62ac24:	e1a00005 	mov	r0, r5
  62ac28:	eb01b72c 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  62ac2c:	e1a00005 	mov	r0, r5
  62ac30:	e8bd8070 	pop	{r4, r5, r6, pc}
  62ac34:	eeff7a00 	fconsts	s15, #240
  62ac38:	e1a00005 	mov	r0, r5
  62ac3c:	edc57a02 	fsts	s15, [r5, #8]
  62ac40:	edc57a00 	fsts	s15, [r5]
  62ac44:	edc57a01 	fsts	s15, [r5, #4]
  62ac48:	e8bd8070 	pop	{r4, r5, r6, pc}
