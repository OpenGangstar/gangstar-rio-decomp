/* _ZN6Player17getNextWeaponTypeEi
 * Player::getNextWeaponType(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28143
 * Address: 0x004b4304  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 28143
 * Status: analysis listing
 */

004b4304 <_ZN6Player17getNextWeaponTypeEi>:
  4b4304:	e92d4030 	push	{r4, r5, lr}
  4b4308:	e1a05000 	mov	r5, r0
  4b430c:	e24dd00c 	sub	sp, sp, #12	; 0xc
  4b4310:	e1a04001 	mov	r4, r1
  4b4314:	ebfb72c2 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  4b4318:	e5952700 	ldr	r2, [r5, #1792]
  4b431c:	e1a01005 	mov	r1, r5
  4b4320:	e3a03001 	mov	r3, #1	; 0x1
  4b4324:	e58d4000 	str	r4, [sp]
  4b4328:	ebfe5e5e 	bl	44bca8 <_ZN13WeaponManager15nextWeaponIndexER9CharacterR11WeaponInfosii>
  4b432c:	e28dd00c 	add	sp, sp, #12	; 0xc
  4b4330:	e8bd8030 	pop	{r4, r5, pc}
