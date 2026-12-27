/* _ZN13WeaponManager10nextWeaponER9CharacterR11WeaponInfosi
 * WeaponManager::nextWeapon(Character&, WeaponInfos&, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11146
 * Address: 0x0044bf9c  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponManager; source candidate from embedded path
 * Source file candidate: WeaponManager.cpp
 * Section: .text
 * Alias symbol indices: 11146
 * Status: analysis listing
 */

0044bf9c <_ZN13WeaponManager10nextWeaponER9CharacterR11WeaponInfosi>:
  44bf9c:	e52de004 	push	{lr}		; (str lr, [sp, #-4]!)
  44bfa0:	e24dd00c 	sub	sp, sp, #12	; 0xc
  44bfa4:	e3e0c000 	mvn	ip, #0	; 0x0
  44bfa8:	e58dc000 	str	ip, [sp]
  44bfac:	ebffff3d 	bl	44bca8 <_ZN13WeaponManager15nextWeaponIndexER9CharacterR11WeaponInfosii>
  44bfb0:	e28dd00c 	add	sp, sp, #12	; 0xc
  44bfb4:	e8bd8000 	pop	{pc}
