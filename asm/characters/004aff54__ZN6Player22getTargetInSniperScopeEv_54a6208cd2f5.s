/* _ZN6Player22getTargetInSniperScopeEv
 * Player::getTargetInSniperScope()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30089
 * Address: 0x004aff54  Size: 0x78
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 30089
 * Status: analysis listing
 */

004aff54 <_ZN6Player22getTargetInSniperScopeEv>:
  4aff54:	e92d4010 	push	{r4, lr}
  4aff58:	e5903000 	ldr	r3, [r0]
  4aff5c:	e1a04000 	mov	r4, r0
  4aff60:	e1a0e00f 	mov	lr, pc
  4aff64:	e593f184 	ldr	pc, [r3, #388]
  4aff68:	e3500000 	cmp	r0, #0	; 0x0
  4aff6c:	1a000001 	bne	4aff78 <_ZN6Player22getTargetInSniperScopeEv+0x24>
  4aff70:	e3a00000 	mov	r0, #0	; 0x0
  4aff74:	e8bd8010 	pop	{r4, pc}
  4aff78:	e5943000 	ldr	r3, [r4]
  4aff7c:	e1a00004 	mov	r0, r4
  4aff80:	e1a0e00f 	mov	lr, pc
  4aff84:	e593f164 	ldr	pc, [r3, #356]
  4aff88:	ebfe6763 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  4aff8c:	e350001a 	cmp	r0, #26	; 0x1a
  4aff90:	0a000006 	beq	4affb0 <_ZN6Player22getTargetInSniperScopeEv+0x5c>
  4aff94:	e5943000 	ldr	r3, [r4]
  4aff98:	e1a00004 	mov	r0, r4
  4aff9c:	e1a0e00f 	mov	lr, pc
  4affa0:	e593f164 	ldr	pc, [r3, #356]
  4affa4:	ebfe675c 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  4affa8:	e350001f 	cmp	r0, #31	; 0x1f
  4affac:	1affffef 	bne	4aff70 <_ZN6Player22getTargetInSniperScopeEv+0x1c>
  4affb0:	e5943000 	ldr	r3, [r4]
  4affb4:	e1a00004 	mov	r0, r4
  4affb8:	e1a0e00f 	mov	lr, pc
  4affbc:	e593f164 	ldr	pc, [r3, #356]
  4affc0:	e1a01004 	mov	r1, r4
  4affc4:	e8bd4010 	pop	{r4, lr}
  4affc8:	eafe5d76 	b	4475a8 <_ZN6Weapon24getTargetPointedByWeaponEP9Character>
