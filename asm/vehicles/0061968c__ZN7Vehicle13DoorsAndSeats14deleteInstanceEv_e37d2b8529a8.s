/* _ZN7Vehicle13DoorsAndSeats14deleteInstanceEv
 * Vehicle::DoorsAndSeats::deleteInstance()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11291
 * Address: 0x0061968c  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 11291
 * Status: analysis listing
 */

0061968c <_ZN7Vehicle13DoorsAndSeats14deleteInstanceEv>:
  61968c:	e92d4070 	push	{r4, r5, r6, lr}
  619690:	e59f4034 	ldr	r4, [pc, #52]	; 6196cc <_ZN7Vehicle13DoorsAndSeats14deleteInstanceEv+0x40>
  619694:	e59f6034 	ldr	r6, [pc, #52]	; 6196d0 <_ZN7Vehicle13DoorsAndSeats14deleteInstanceEv+0x44>
  619698:	e08f4004 	add	r4, pc, r4
  61969c:	e7943006 	ldr	r3, [r4, r6]
  6196a0:	e5935000 	ldr	r5, [r3]
  6196a4:	e3550000 	cmp	r5, #0	; 0x0
  6196a8:	0a000004 	beq	6196c0 <_ZN7Vehicle13DoorsAndSeats14deleteInstanceEv+0x34>
  6196ac:	e1a00005 	mov	r0, r5
  6196b0:	ebffff29 	bl	61935c <_ZN7Vehicle13DoorsAndSeatsD1Ev>
  6196b4:	e1a00005 	mov	r0, r5
  6196b8:	ebf5cbe9 	bl	38c664 <_ZdlPv>
  6196bc:	e7943006 	ldr	r3, [r4, r6]
  6196c0:	e3a02000 	mov	r2, #0	; 0x0
  6196c4:	e5832000 	str	r2, [r3]
  6196c8:	e8bd8070 	pop	{r4, r5, r6, pc}
  6196cc:	0086be0c 	.word	0x0086be0c
  6196d0:	000027f4 	.word	0x000027f4
