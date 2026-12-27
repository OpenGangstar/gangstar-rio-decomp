/* _ZN13WeaponManager23getBestUsableSafeWeaponEP9Character
 * WeaponManager::getBestUsableSafeWeapon(Character*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35387
 * Address: 0x0044d1f4  Size: 0x74
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponManager; source candidate from embedded path
 * Source file candidate: WeaponManager.cpp
 * Section: .text
 * Alias symbol indices: 35387
 * Status: analysis listing
 */

0044d1f4 <_ZN13WeaponManager23getBestUsableSafeWeaponEP9Character>:
  44d1f4:	e92d4070 	push	{r4, r5, r6, lr}
  44d1f8:	e3a02005 	mov	r2, #5	; 0x5
  44d1fc:	e1a05000 	mov	r5, r0
  44d200:	e1a04001 	mov	r4, r1
  44d204:	ebffffe2 	bl	44d194 <_ZN13WeaponManager29isWeaponInClassSafeAndUseableEP9Characteri>
  44d208:	e3700001 	cmn	r0, #1	; 0x1
  44d20c:	18bd8070 	popne	{r4, r5, r6, pc}
  44d210:	e1a00005 	mov	r0, r5
  44d214:	e1a01004 	mov	r1, r4
  44d218:	e3a02003 	mov	r2, #3	; 0x3
  44d21c:	ebffffdc 	bl	44d194 <_ZN13WeaponManager29isWeaponInClassSafeAndUseableEP9Characteri>
  44d220:	e3700001 	cmn	r0, #1	; 0x1
  44d224:	18bd8070 	popne	{r4, r5, r6, pc}
  44d228:	e1a00005 	mov	r0, r5
  44d22c:	e1a01004 	mov	r1, r4
  44d230:	e3a02002 	mov	r2, #2	; 0x2
  44d234:	ebffffd6 	bl	44d194 <_ZN13WeaponManager29isWeaponInClassSafeAndUseableEP9Characteri>
  44d238:	e3700001 	cmn	r0, #1	; 0x1
  44d23c:	18bd8070 	popne	{r4, r5, r6, pc}
  44d240:	e1a00005 	mov	r0, r5
  44d244:	e1a01004 	mov	r1, r4
  44d248:	e3a02001 	mov	r2, #1	; 0x1
  44d24c:	ebffffd0 	bl	44d194 <_ZN13WeaponManager29isWeaponInClassSafeAndUseableEP9Characteri>
  44d250:	e3700001 	cmn	r0, #1	; 0x1
  44d254:	18bd8070 	popne	{r4, r5, r6, pc}
  44d258:	e5943700 	ldr	r3, [r4, #1792]
  44d25c:	e59300b0 	ldr	r0, [r3, #176]
  44d260:	e8bd4070 	pop	{r4, r5, r6, lr}
  44d264:	eafff2ac 	b	449d1c <_ZNK6Weapon13getWeaponTypeEv>
