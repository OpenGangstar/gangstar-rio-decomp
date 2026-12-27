/* _ZN13WeaponManager14hasUnlockedGunER11WeaponInfos
 * WeaponManager::hasUnlockedGun(WeaponInfos&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23349
 * Address: 0x0044d05c  Size: 0x68
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponManager; source candidate from embedded path
 * Source file candidate: WeaponManager.cpp
 * Section: .text
 * Alias symbol indices: 23349
 * Status: analysis listing
 */

0044d05c <_ZN13WeaponManager14hasUnlockedGunER11WeaponInfos>:
  44d05c:	e92d4070 	push	{r4, r5, r6, lr}
  44d060:	e1a06000 	mov	r6, r0
  44d064:	e1a05001 	mov	r5, r1
  44d068:	e3a04001 	mov	r4, #1	; 0x1
  44d06c:	ea000002 	b	44d07c <_ZN13WeaponManager14hasUnlockedGunER11WeaponInfos+0x20>
  44d070:	e2844001 	add	r4, r4, #1	; 0x1
  44d074:	e354002c 	cmp	r4, #44	; 0x2c
  44d078:	0a00000f 	beq	44d0bc <_ZN13WeaponManager14hasUnlockedGunER11WeaponInfos+0x60>
  44d07c:	e1a01004 	mov	r1, r4
  44d080:	e1a02005 	mov	r2, r5
  44d084:	e1a00006 	mov	r0, r6
  44d088:	ebfffbf6 	bl	44c068 <_ZN13WeaponManager15getWeaponInListEiR11WeaponInfos>
  44d08c:	ebfff36e 	bl	449e4c <_ZNK6Weapon5isGunEv>
  44d090:	e3500000 	cmp	r0, #0	; 0x0
  44d094:	0afffff5 	beq	44d070 <_ZN13WeaponManager14hasUnlockedGunER11WeaponInfos+0x14>
  44d098:	e1a01004 	mov	r1, r4
  44d09c:	e1a02005 	mov	r2, r5
  44d0a0:	e1a00006 	mov	r0, r6
  44d0a4:	ebfffbef 	bl	44c068 <_ZN13WeaponManager15getWeaponInListEiR11WeaponInfos>
  44d0a8:	ebfff342 	bl	449db8 <_ZNK6Weapon8isLockedEv>
  44d0ac:	e3500000 	cmp	r0, #0	; 0x0
  44d0b0:	1affffee 	bne	44d070 <_ZN13WeaponManager14hasUnlockedGunER11WeaponInfos+0x14>
  44d0b4:	e3a00001 	mov	r0, #1	; 0x1
  44d0b8:	e8bd8070 	pop	{r4, r5, r6, pc}
  44d0bc:	e3a00000 	mov	r0, #0	; 0x0
  44d0c0:	e8bd8070 	pop	{r4, r5, r6, pc}
