/* _ZNK7Vehicle17getAccessibleSeatEv
 * Vehicle::getAccessibleSeat() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25869
 * Address: 0x0061fc60  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 25869
 * Status: analysis listing
 */

0061fc60 <_ZNK7Vehicle17getAccessibleSeatEv>:
  61fc60:	e92d4070 	push	{r4, r5, r6, lr}
  61fc64:	e59037d0 	ldr	r3, [r0, #2000]
  61fc68:	e1a05000 	mov	r5, r0
  61fc6c:	e3530000 	cmp	r3, #0	; 0x0
  61fc70:	da00000c 	ble	61fca8 <_ZNK7Vehicle17getAccessibleSeatEv+0x48>
  61fc74:	e3a04000 	mov	r4, #0	; 0x0
  61fc78:	ea000003 	b	61fc8c <_ZNK7Vehicle17getAccessibleSeatEv+0x2c>
  61fc7c:	e59537d0 	ldr	r3, [r5, #2000]
  61fc80:	e2844001 	add	r4, r4, #1	; 0x1
  61fc84:	e1530004 	cmp	r3, r4
  61fc88:	da000006 	ble	61fca8 <_ZNK7Vehicle17getAccessibleSeatEv+0x48>
  61fc8c:	e1a01004 	mov	r1, r4
  61fc90:	e1a00005 	mov	r0, r5
  61fc94:	ebffffb6 	bl	61fb74 <_ZNK7Vehicle16isSeatAccessibleEi>
  61fc98:	e3500000 	cmp	r0, #0	; 0x0
  61fc9c:	0afffff6 	beq	61fc7c <_ZNK7Vehicle17getAccessibleSeatEv+0x1c>
  61fca0:	e1a00004 	mov	r0, r4
  61fca4:	e8bd8070 	pop	{r4, r5, r6, pc}
  61fca8:	e3e04000 	mvn	r4, #0	; 0x0
  61fcac:	e1a00004 	mov	r0, r4
  61fcb0:	e8bd8070 	pop	{r4, r5, r6, pc}
