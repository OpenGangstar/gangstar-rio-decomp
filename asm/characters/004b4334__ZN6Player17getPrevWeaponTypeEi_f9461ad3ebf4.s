/* _ZN6Player17getPrevWeaponTypeEi
 * Player::getPrevWeaponType(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11272
 * Address: 0x004b4334  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 11272
 * Status: analysis listing
 */

004b4334 <_ZN6Player17getPrevWeaponTypeEi>:
  4b4334:	e92d4030 	push	{r4, r5, lr}
  4b4338:	e1a05000 	mov	r5, r0
  4b433c:	e24dd00c 	sub	sp, sp, #12	; 0xc
  4b4340:	e1a04001 	mov	r4, r1
  4b4344:	ebfb72b6 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  4b4348:	e5952700 	ldr	r2, [r5, #1792]
  4b434c:	e1a01005 	mov	r1, r5
  4b4350:	e3e03000 	mvn	r3, #0	; 0x0
  4b4354:	e58d4000 	str	r4, [sp]
  4b4358:	ebfe5e52 	bl	44bca8 <_ZN13WeaponManager15nextWeaponIndexER9CharacterR11WeaponInfosii>
  4b435c:	e28dd00c 	add	sp, sp, #12	; 0xc
  4b4360:	e8bd8030 	pop	{r4, r5, pc}
