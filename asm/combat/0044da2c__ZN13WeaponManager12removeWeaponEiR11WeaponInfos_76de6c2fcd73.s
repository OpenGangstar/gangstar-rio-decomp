/* _ZN13WeaponManager12removeWeaponEiR11WeaponInfos
 * WeaponManager::removeWeapon(int, WeaponInfos&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15021
 * Address: 0x0044da2c  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponManager; source candidate from embedded path
 * Source file candidate: WeaponManager.cpp
 * Section: .text
 * Alias symbol indices: 15021
 * Status: analysis listing
 */

0044da2c <_ZN13WeaponManager12removeWeaponEiR11WeaponInfos>:
  44da2c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  44da30:	e5d26128 	ldrb	r6, [r2, #296]
  44da34:	e1a05002 	mov	r5, r2
  44da38:	e1a07000 	mov	r7, r0
  44da3c:	e3560000 	cmp	r6, #0	; 0x0
  44da40:	13a04000 	movne	r4, #0	; 0x0
  44da44:	0a000001 	beq	44da50 <_ZN13WeaponManager12removeWeaponEiR11WeaponInfos+0x24>
  44da48:	e1a00004 	mov	r0, r4
  44da4c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  44da50:	ebfff984 	bl	44c068 <_ZN13WeaponManager15getWeaponInListEiR11WeaponInfos>
  44da54:	e1a04000 	mov	r4, r0
  44da58:	ebfff0b1 	bl	449d24 <_ZNK6Weapon14getWeaponClassEv>
  44da5c:	e1a01005 	mov	r1, r5
  44da60:	e280302c 	add	r3, r0, #44	; 0x2c
  44da64:	e1a00007 	mov	r0, r7
  44da68:	e7856103 	str	r6, [r5, r3, lsl #2]
  44da6c:	ebffff3c 	bl	44d764 <_ZNK13WeaponManager10hasWeaponsER11WeaponInfos>
  44da70:	e2503000 	subs	r3, r0, #0	; 0x0
  44da74:	1afffff3 	bne	44da48 <_ZN13WeaponManager12removeWeaponEiR11WeaponInfos+0x1c>
  44da78:	e1a00007 	mov	r0, r7
  44da7c:	e1a01005 	mov	r1, r5
  44da80:	e3a02001 	mov	r2, #1	; 0x1
  44da84:	ebffffc2 	bl	44d994 <_ZN13WeaponManager9addWeaponER11WeaponInfosib>
  44da88:	e1a00004 	mov	r0, r4
  44da8c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
