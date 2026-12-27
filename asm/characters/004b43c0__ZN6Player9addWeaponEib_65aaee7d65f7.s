/* _ZN6Player9addWeaponEib
 * Player::addWeapon(int, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11663
 * Address: 0x004b43c0  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 11663
 * Status: analysis listing
 */

004b43c0 <_ZN6Player9addWeaponEib>:
  4b43c0:	e92d4070 	push	{r4, r5, r6, lr}
  4b43c4:	e1a04000 	mov	r4, r0
  4b43c8:	e1a05001 	mov	r5, r1
  4b43cc:	e1a06002 	mov	r6, r2
  4b43d0:	ebfb7293 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  4b43d4:	e5941700 	ldr	r1, [r4, #1792]
  4b43d8:	e1a02005 	mov	r2, r5
  4b43dc:	e3a03000 	mov	r3, #0	; 0x0
  4b43e0:	ebfe656b 	bl	44d994 <_ZN13WeaponManager9addWeaponER11WeaponInfosib>
  4b43e4:	e3560000 	cmp	r6, #0	; 0x0
  4b43e8:	08bd8070 	popeq	{r4, r5, r6, pc}
  4b43ec:	e1a00004 	mov	r0, r4
  4b43f0:	e1a01005 	mov	r1, r5
  4b43f4:	e5943000 	ldr	r3, [r4]
  4b43f8:	e1a0e00f 	mov	lr, pc
  4b43fc:	e593f120 	ldr	pc, [r3, #288]
  4b4400:	e8bd8070 	pop	{r4, r5, r6, pc}
