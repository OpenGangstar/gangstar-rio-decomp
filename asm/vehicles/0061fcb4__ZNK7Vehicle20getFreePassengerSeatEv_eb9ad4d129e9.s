/* _ZNK7Vehicle20getFreePassengerSeatEv
 * Vehicle::getFreePassengerSeat() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6402
 * Address: 0x0061fcb4  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 6402
 * Status: analysis listing
 */

0061fcb4 <_ZNK7Vehicle20getFreePassengerSeatEv>:
  61fcb4:	e59017d0 	ldr	r1, [r0, #2000]
  61fcb8:	e3510001 	cmp	r1, #1	; 0x1
  61fcbc:	da00000d 	ble	61fcf8 <_ZNK7Vehicle20getFreePassengerSeatEv+0x44>
  61fcc0:	e59037dc 	ldr	r3, [r0, #2012]
  61fcc4:	e5932014 	ldr	r2, [r3, #20]
  61fcc8:	e3520000 	cmp	r2, #0	; 0x0
  61fccc:	03a00001 	moveq	r0, #1	; 0x1
  61fcd0:	13a00001 	movne	r0, #1	; 0x1
  61fcd4:	1a000003 	bne	61fce8 <_ZNK7Vehicle20getFreePassengerSeatEv+0x34>
  61fcd8:	e12fff1e 	bx	lr
  61fcdc:	e5932014 	ldr	r2, [r3, #20]
  61fce0:	e3520000 	cmp	r2, #0	; 0x0
  61fce4:	012fff1e 	bxeq	lr
  61fce8:	e2800001 	add	r0, r0, #1	; 0x1
  61fcec:	e2833014 	add	r3, r3, #20	; 0x14
  61fcf0:	e1500001 	cmp	r0, r1
  61fcf4:	1afffff8 	bne	61fcdc <_ZNK7Vehicle20getFreePassengerSeatEv+0x28>
  61fcf8:	e3e00000 	mvn	r0, #0	; 0x0
  61fcfc:	e12fff1e 	bx	lr
