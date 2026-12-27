/* _ZN7Vehicle14removeOccupantEP9Character
 * Vehicle::removeOccupant(Character*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15836
 * Address: 0x0061fed0  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 15836
 * Status: analysis listing
 */

0061fed0 <_ZN7Vehicle14removeOccupantEP9Character>:
  61fed0:	e590c7d0 	ldr	ip, [r0, #2000]
  61fed4:	e35c0000 	cmp	ip, #0	; 0x0
  61fed8:	da00000b 	ble	61ff0c <_ZN7Vehicle14removeOccupantEP9Character+0x3c>
  61fedc:	e59027dc 	ldr	r2, [r0, #2012]
  61fee0:	e5923000 	ldr	r3, [r2]
  61fee4:	e1530001 	cmp	r3, r1
  61fee8:	13a03000 	movne	r3, #0	; 0x0
  61feec:	1a000003 	bne	61ff00 <_ZN7Vehicle14removeOccupantEP9Character+0x30>
  61fef0:	ea000007 	b	61ff14 <_ZN7Vehicle14removeOccupantEP9Character+0x44>
  61fef4:	e5b20014 	ldr	r0, [r2, #20]!
  61fef8:	e1500001 	cmp	r0, r1
  61fefc:	0a000004 	beq	61ff14 <_ZN7Vehicle14removeOccupantEP9Character+0x44>
  61ff00:	e2833001 	add	r3, r3, #1	; 0x1
  61ff04:	e153000c 	cmp	r3, ip
  61ff08:	1afffff9 	bne	61fef4 <_ZN7Vehicle14removeOccupantEP9Character+0x24>
  61ff0c:	e3a00000 	mov	r0, #0	; 0x0
  61ff10:	e12fff1e 	bx	lr
  61ff14:	e3a03000 	mov	r3, #0	; 0x0
  61ff18:	e3a00001 	mov	r0, #1	; 0x1
  61ff1c:	e5823000 	str	r3, [r2]
  61ff20:	e12fff1e 	bx	lr
