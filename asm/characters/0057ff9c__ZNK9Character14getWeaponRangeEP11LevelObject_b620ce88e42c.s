/* _ZNK9Character14getWeaponRangeEP11LevelObject
 * Character::getWeaponRange(LevelObject*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15590
 * Address: 0x0057ff9c  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 15590
 * Status: analysis listing
 */

0057ff9c <_ZNK9Character14getWeaponRangeEP11LevelObject>:
  57ff9c:	e92d4010 	push	{r4, lr}
  57ffa0:	e1a04000 	mov	r4, r0
  57ffa4:	eb00003e 	bl	5800a4 <_ZNK9Character8canMeleeEP11LevelObject>
  57ffa8:	e3500000 	cmp	r0, #0	; 0x0
  57ffac:	1a000005 	bne	57ffc8 <_ZNK9Character14getWeaponRangeEP11LevelObject+0x2c>
  57ffb0:	e1a00004 	mov	r0, r4
  57ffb4:	e5943000 	ldr	r3, [r4]
  57ffb8:	e1a0e00f 	mov	lr, pc
  57ffbc:	e593f164 	ldr	pc, [r3, #356]
  57ffc0:	e8bd4010 	pop	{r4, lr}
  57ffc4:	eafb2760 	b	449d4c <_ZNK6Weapon8getRangeEv>
  57ffc8:	e1a00004 	mov	r0, r4
  57ffcc:	e5943000 	ldr	r3, [r4]
  57ffd0:	e1a0e00f 	mov	lr, pc
  57ffd4:	e593f164 	ldr	pc, [r3, #356]
  57ffd8:	e59000ec 	ldr	r0, [r0, #236]
  57ffdc:	e8bd8010 	pop	{r4, pc}
