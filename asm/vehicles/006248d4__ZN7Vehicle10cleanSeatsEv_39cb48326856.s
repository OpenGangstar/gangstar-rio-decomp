/* _ZN7Vehicle10cleanSeatsEv
 * Vehicle::cleanSeats()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32764
 * Address: 0x006248d4  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 32764
 * Status: analysis listing
 */

006248d4 <_ZN7Vehicle10cleanSeatsEv>:
  6248d4:	e59037d0 	ldr	r3, [r0, #2000]
  6248d8:	e3530000 	cmp	r3, #0	; 0x0
  6248dc:	d12fff1e 	bxle	lr
  6248e0:	e3a03000 	mov	r3, #0	; 0x0
  6248e4:	e1a02003 	mov	r2, r3
  6248e8:	e1a0c003 	mov	ip, r3
  6248ec:	e59017dc 	ldr	r1, [r0, #2012]
  6248f0:	e2822001 	add	r2, r2, #1	; 0x1
  6248f4:	e781c003 	str	ip, [r1, r3]
  6248f8:	e2833014 	add	r3, r3, #20	; 0x14
  6248fc:	e59017d0 	ldr	r1, [r0, #2000]
  624900:	e1510002 	cmp	r1, r2
  624904:	cafffff8 	bgt	6248ec <_ZN7Vehicle10cleanSeatsEv+0x18>
  624908:	e12fff1e 	bx	lr
