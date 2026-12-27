/* _ZN13WeaponManager26getBestUnlockedMeleeWeaponER11WeaponInfos
 * WeaponManager::getBestUnlockedMeleeWeapon(WeaponInfos&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23863
 * Address: 0x0044d128  Size: 0x6c
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponManager; source candidate from embedded path
 * Source file candidate: WeaponManager.cpp
 * Section: .text
 * Alias symbol indices: 23863
 * Status: analysis listing
 */

0044d128 <_ZN13WeaponManager26getBestUnlockedMeleeWeaponER11WeaponInfos>:
  44d128:	e92d4070 	push	{r4, r5, r6, lr}
  44d12c:	e1a04001 	mov	r4, r1
  44d130:	e1a02004 	mov	r2, r4
  44d134:	e3a01004 	mov	r1, #4	; 0x4
  44d138:	e1a05000 	mov	r5, r0
  44d13c:	ebfffbc9 	bl	44c068 <_ZN13WeaponManager15getWeaponInListEiR11WeaponInfos>
  44d140:	ebfff31c 	bl	449db8 <_ZNK6Weapon8isLockedEv>
  44d144:	e3500000 	cmp	r0, #0	; 0x0
  44d148:	13a00004 	movne	r0, #4	; 0x4
  44d14c:	18bd8070 	popne	{r4, r5, r6, pc}
  44d150:	e3a01003 	mov	r1, #3	; 0x3
  44d154:	e1a02004 	mov	r2, r4
  44d158:	e1a00005 	mov	r0, r5
  44d15c:	ebfffbc1 	bl	44c068 <_ZN13WeaponManager15getWeaponInListEiR11WeaponInfos>
  44d160:	ebfff314 	bl	449db8 <_ZNK6Weapon8isLockedEv>
  44d164:	e3500000 	cmp	r0, #0	; 0x0
  44d168:	13a00003 	movne	r0, #3	; 0x3
  44d16c:	18bd8070 	popne	{r4, r5, r6, pc}
  44d170:	e1a02004 	mov	r2, r4
  44d174:	e3a01002 	mov	r1, #2	; 0x2
  44d178:	e1a00005 	mov	r0, r5
  44d17c:	ebfffbb9 	bl	44c068 <_ZN13WeaponManager15getWeaponInListEiR11WeaponInfos>
  44d180:	ebfff30c 	bl	449db8 <_ZNK6Weapon8isLockedEv>
  44d184:	e3500000 	cmp	r0, #0	; 0x0
  44d188:	13a00002 	movne	r0, #2	; 0x2
  44d18c:	03a00001 	moveq	r0, #1	; 0x1
  44d190:	e8bd8070 	pop	{r4, r5, r6, pc}
