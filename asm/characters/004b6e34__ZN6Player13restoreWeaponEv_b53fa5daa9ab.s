/* _ZN6Player13restoreWeaponEv
 * Player::restoreWeapon()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10652
 * Address: 0x004b6e34  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 10652
 * Status: analysis listing
 */

004b6e34 <_ZN6Player13restoreWeaponEv>:
  4b6e34:	e92d4010 	push	{r4, lr}
  4b6e38:	e5903bac 	ldr	r3, [r0, #2988]
  4b6e3c:	e1a04000 	mov	r4, r0
  4b6e40:	e3730001 	cmn	r3, #1	; 0x1
  4b6e44:	08bd8010 	popeq	{r4, pc}
  4b6e48:	ebfb67f5 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  4b6e4c:	e5941bac 	ldr	r1, [r4, #2988]
  4b6e50:	e5942700 	ldr	r2, [r4, #1792]
  4b6e54:	ebfe5a6d 	bl	44d810 <_ZNK13WeaponManager9hasWeaponEiR11WeaponInfos>
  4b6e58:	e3500000 	cmp	r0, #0	; 0x0
  4b6e5c:	08bd8010 	popeq	{r4, pc}
  4b6e60:	e5943000 	ldr	r3, [r4]
  4b6e64:	e1a00004 	mov	r0, r4
  4b6e68:	e5941bac 	ldr	r1, [r4, #2988]
  4b6e6c:	e1a0e00f 	mov	lr, pc
  4b6e70:	e593f120 	ldr	pc, [r3, #288]
  4b6e74:	e3e03000 	mvn	r3, #0	; 0x0
  4b6e78:	e5843bac 	str	r3, [r4, #2988]
  4b6e7c:	e8bd8010 	pop	{r4, pc}
