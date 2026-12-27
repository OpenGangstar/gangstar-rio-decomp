/* _ZNK7Vehicle12hasOccupantsEv
 * Vehicle::hasOccupants() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10613
 * Address: 0x0061fd70  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 10613
 * Status: analysis listing
 */

0061fd70 <_ZNK7Vehicle12hasOccupantsEv>:
  61fd70:	e59037d0 	ldr	r3, [r0, #2000]
  61fd74:	e3530000 	cmp	r3, #0	; 0x0
  61fd78:	da000005 	ble	61fd94 <_ZNK7Vehicle12hasOccupantsEv+0x24>
  61fd7c:	e59037dc 	ldr	r3, [r0, #2012]
  61fd80:	e5933000 	ldr	r3, [r3]
  61fd84:	e3530000 	cmp	r3, #0	; 0x0
  61fd88:	0a000001 	beq	61fd94 <_ZNK7Vehicle12hasOccupantsEv+0x24>
  61fd8c:	e3a00001 	mov	r0, #1	; 0x1
  61fd90:	e12fff1e 	bx	lr
  61fd94:	eaffffff 	b	61fd98 <_ZNK7Vehicle13hasPassengersEv>
