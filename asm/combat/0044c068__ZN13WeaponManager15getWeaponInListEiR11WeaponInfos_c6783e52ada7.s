/* _ZN13WeaponManager15getWeaponInListEiR11WeaponInfos
 * WeaponManager::getWeaponInList(int, WeaponInfos&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15475
 * Address: 0x0044c068  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponManager; source candidate from embedded path
 * Source file candidate: WeaponManager.cpp
 * Section: .text
 * Alias symbol indices: 15475
 * Status: analysis listing
 */

0044c068 <_ZN13WeaponManager15getWeaponInListEiR11WeaponInfos>:
  44c068:	e92d4010 	push	{r4, lr}
  44c06c:	e7920101 	ldr	r0, [r2, r1, lsl #2]
  44c070:	e24dd008 	sub	sp, sp, #8	; 0x8
  44c074:	e1a04001 	mov	r4, r1
  44c078:	e3500000 	cmp	r0, #0	; 0x0
  44c07c:	0a000001 	beq	44c088 <_ZN13WeaponManager15getWeaponInListEiR11WeaponInfos+0x20>
  44c080:	e28dd008 	add	sp, sp, #8	; 0x8
  44c084:	e8bd8010 	pop	{r4, pc}
  44c088:	e1a00001 	mov	r0, r1
  44c08c:	e3a01001 	mov	r1, #1	; 0x1
  44c090:	e58d2004 	str	r2, [sp, #4]
  44c094:	eb00005b 	bl	44c208 <_ZN13WeaponManager12createWeaponEib>
  44c098:	e59d2004 	ldr	r2, [sp, #4]
  44c09c:	e7820104 	str	r0, [r2, r4, lsl #2]
  44c0a0:	eafffff6 	b	44c080 <_ZN13WeaponManager15getWeaponInListEiR11WeaponInfos+0x18>
