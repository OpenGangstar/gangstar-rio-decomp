/* _ZN7Vehicle12addPassengerEP9Character
 * Vehicle::addPassenger(Character*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31962
 * Address: 0x0061fe14  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 31962
 * Status: analysis listing
 */

0061fe14 <_ZN7Vehicle12addPassengerEP9Character>:
  61fe14:	e590c7d0 	ldr	ip, [r0, #2000]
  61fe18:	e35c0001 	cmp	ip, #1	; 0x1
  61fe1c:	da00000d 	ble	61fe58 <_ZN7Vehicle12addPassengerEP9Character+0x44>
  61fe20:	e59027dc 	ldr	r2, [r0, #2012]
  61fe24:	e2820014 	add	r0, r2, #20	; 0x14
  61fe28:	e5923014 	ldr	r3, [r2, #20]
  61fe2c:	e3530000 	cmp	r3, #0	; 0x0
  61fe30:	13a03001 	movne	r3, #1	; 0x1
  61fe34:	1a000003 	bne	61fe48 <_ZN7Vehicle12addPassengerEP9Character+0x34>
  61fe38:	ea000009 	b	61fe64 <_ZN7Vehicle12addPassengerEP9Character+0x50>
  61fe3c:	e5920014 	ldr	r0, [r2, #20]
  61fe40:	e3500000 	cmp	r0, #0	; 0x0
  61fe44:	0a000005 	beq	61fe60 <_ZN7Vehicle12addPassengerEP9Character+0x4c>
  61fe48:	e2833001 	add	r3, r3, #1	; 0x1
  61fe4c:	e2822014 	add	r2, r2, #20	; 0x14
  61fe50:	e153000c 	cmp	r3, ip
  61fe54:	1afffff8 	bne	61fe3c <_ZN7Vehicle12addPassengerEP9Character+0x28>
  61fe58:	e3a00000 	mov	r0, #0	; 0x0
  61fe5c:	e12fff1e 	bx	lr
  61fe60:	e2820014 	add	r0, r2, #20	; 0x14
  61fe64:	e5801000 	str	r1, [r0]
  61fe68:	e3a00001 	mov	r0, #1	; 0x1
  61fe6c:	e12fff1e 	bx	lr
