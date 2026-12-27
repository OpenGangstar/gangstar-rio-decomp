/* _ZN7Vehicle15removePassengerEP9Character
 * Vehicle::removePassenger(Character*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1152
 * Address: 0x0061fe70  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 1152
 * Status: analysis listing
 */

0061fe70 <_ZN7Vehicle15removePassengerEP9Character>:
  61fe70:	e590c7d0 	ldr	ip, [r0, #2000]
  61fe74:	e35c0001 	cmp	ip, #1	; 0x1
  61fe78:	da00000d 	ble	61feb4 <_ZN7Vehicle15removePassengerEP9Character+0x44>
  61fe7c:	e59027dc 	ldr	r2, [r0, #2012]
  61fe80:	e2820014 	add	r0, r2, #20	; 0x14
  61fe84:	e5923014 	ldr	r3, [r2, #20]
  61fe88:	e1530001 	cmp	r3, r1
  61fe8c:	13a03001 	movne	r3, #1	; 0x1
  61fe90:	1a000003 	bne	61fea4 <_ZN7Vehicle15removePassengerEP9Character+0x34>
  61fe94:	ea000009 	b	61fec0 <_ZN7Vehicle15removePassengerEP9Character+0x50>
  61fe98:	e5920014 	ldr	r0, [r2, #20]
  61fe9c:	e1500001 	cmp	r0, r1
  61fea0:	0a000005 	beq	61febc <_ZN7Vehicle15removePassengerEP9Character+0x4c>
  61fea4:	e2833001 	add	r3, r3, #1	; 0x1
  61fea8:	e2822014 	add	r2, r2, #20	; 0x14
  61feac:	e153000c 	cmp	r3, ip
  61feb0:	1afffff8 	bne	61fe98 <_ZN7Vehicle15removePassengerEP9Character+0x28>
  61feb4:	e3a00000 	mov	r0, #0	; 0x0
  61feb8:	e12fff1e 	bx	lr
  61febc:	e2820014 	add	r0, r2, #20	; 0x14
  61fec0:	e3a03000 	mov	r3, #0	; 0x0
  61fec4:	e5803000 	str	r3, [r0]
  61fec8:	e3a00001 	mov	r0, #1	; 0x1
  61fecc:	e12fff1e 	bx	lr
