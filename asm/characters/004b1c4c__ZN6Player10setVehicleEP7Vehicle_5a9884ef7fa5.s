/* _ZN6Player10setVehicleEP7Vehicle
 * Player::setVehicle(Vehicle*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30726
 * Address: 0x004b1c4c  Size: 0x6c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 30726
 * Status: analysis listing
 */

004b1c4c <_ZN6Player10setVehicleEP7Vehicle>:
  4b1c4c:	e92d4070 	push	{r4, r5, r6, lr}
  4b1c50:	e1a04001 	mov	r4, r1
  4b1c54:	e1a05000 	mov	r5, r0
  4b1c58:	eb0386d7 	bl	5937bc <_ZN9Character10setVehicleEP7Vehicle>
  4b1c5c:	e3540000 	cmp	r4, #0	; 0x0
  4b1c60:	08bd8070 	popeq	{r4, r5, r6, pc}
  4b1c64:	e5953b8c 	ldr	r3, [r5, #2956]
  4b1c68:	e1530004 	cmp	r3, r4
  4b1c6c:	0a00000d 	beq	4b1ca8 <_ZN6Player10setVehicleEP7Vehicle+0x5c>
  4b1c70:	e5953884 	ldr	r3, [r5, #2180]
  4b1c74:	e3a01013 	mov	r1, #19	; 0x13
  4b1c78:	e1a00003 	mov	r0, r3
  4b1c7c:	e5933000 	ldr	r3, [r3]
  4b1c80:	e1a0e00f 	mov	lr, pc
  4b1c84:	e593f048 	ldr	pc, [r3, #72]
  4b1c88:	ebfb639a 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4b1c8c:	e59414f0 	ldr	r1, [r4, #1264]
  4b1c90:	e59000a4 	ldr	r0, [r0, #164]
  4b1c94:	ebfe1601 	bl	4374a0 <_ZN5Radio10setStationEi>
  4b1c98:	ebfb7c24 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  4b1c9c:	e59414f0 	ldr	r1, [r4, #1264]
  4b1ca0:	e3a02001 	mov	r2, #1	; 0x1
  4b1ca4:	eb024695 	bl	543700 <_ZN12SoundManager18changeRadioStationEib>
  4b1ca8:	e1a00005 	mov	r0, r5
  4b1cac:	e1a01004 	mov	r1, r4
  4b1cb0:	e8bd4070 	pop	{r4, r5, r6, lr}
  4b1cb4:	eaffffff 	b	4b1cb8 <_ZN6Player18setLastUsedVehicleEP7Vehicle>
