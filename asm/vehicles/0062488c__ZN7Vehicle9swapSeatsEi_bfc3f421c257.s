/* _ZN7Vehicle9swapSeatsEi
 * Vehicle::swapSeats(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24453
 * Address: 0x0062488c  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 24453
 * Status: analysis listing
 */

0062488c <_ZN7Vehicle9swapSeatsEi>:
  62488c:	e92d4070 	push	{r4, r5, r6, lr}
  624890:	e1a06000 	mov	r6, r0
  624894:	e1a05001 	mov	r5, r1
  624898:	ebffed18 	bl	61fd00 <_ZNK7Vehicle11getFreeSeatEi>
  62489c:	e3700001 	cmn	r0, #1	; 0x1
  6248a0:	e1a04000 	mov	r4, r0
  6248a4:	03a00000 	moveq	r0, #0	; 0x0
  6248a8:	08bd8070 	popeq	{r4, r5, r6, pc}
  6248ac:	e1a01005 	mov	r1, r5
  6248b0:	e1a00006 	mov	r0, r6
  6248b4:	ebffed4b 	bl	61fde8 <_ZNK7Vehicle15getSeatOccupantEi>
  6248b8:	e1a02005 	mov	r2, r5
  6248bc:	e1a03004 	mov	r3, r4
  6248c0:	e1a01000 	mov	r1, r0
  6248c4:	e1a00006 	mov	r0, r6
  6248c8:	ebffff60 	bl	624650 <_ZN7Vehicle9swapSeatsEP9Characterii>
  6248cc:	e3a00001 	mov	r0, #1	; 0x1
  6248d0:	e8bd8070 	pop	{r4, r5, r6, pc}
