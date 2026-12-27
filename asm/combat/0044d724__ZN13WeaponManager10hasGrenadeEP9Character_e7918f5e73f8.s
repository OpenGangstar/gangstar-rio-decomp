/* _ZN13WeaponManager10hasGrenadeEP9Character
 * WeaponManager::hasGrenade(Character*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35282
 * Address: 0x0044d724  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponManager; source candidate from embedded path
 * Source file candidate: WeaponManager.cpp
 * Section: .text
 * Alias symbol indices: 35282
 * Status: analysis listing
 */

0044d724 <_ZN13WeaponManager10hasGrenadeEP9Character>:
  44d724:	e92d4070 	push	{r4, r5, r6, lr}
  44d728:	e3a02004 	mov	r2, #4	; 0x4
  44d72c:	e1a05000 	mov	r5, r0
  44d730:	e1a04001 	mov	r4, r1
  44d734:	ebfffff6 	bl	44d714 <_ZNK13WeaponManager16getWeaponOfClassEP9Characteri>
  44d738:	e2503000 	subs	r3, r0, #0	; 0x0
  44d73c:	01a00003 	moveq	r0, r3
  44d740:	08bd8070 	popeq	{r4, r5, r6, pc}
  44d744:	ebfff178 	bl	449d2c <_ZNK6Weapon11getAmmoTypeEv>
  44d748:	e5942700 	ldr	r2, [r4, #1792]
  44d74c:	e1a01000 	mov	r1, r0
  44d750:	e1a00005 	mov	r0, r5
  44d754:	ebfff883 	bl	44b968 <_ZN13WeaponManager7getAmmoEiR11WeaponInfos>
  44d758:	e2500000 	subs	r0, r0, #0	; 0x0
  44d75c:	13a00001 	movne	r0, #1	; 0x1
  44d760:	e8bd8070 	pop	{r4, r5, r6, pc}
