/* _ZN13WeaponManager6decodeER11WeaponInfos
 * WeaponManager::decode(WeaponInfos&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29440
 * Address: 0x0044b8a4  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponManager; source candidate from embedded path
 * Source file candidate: WeaponManager.cpp
 * Section: .text
 * Alias symbol indices: 29440
 * Status: analysis listing
 */

0044b8a4 <_ZN13WeaponManager6decodeER11WeaponInfos>:
  44b8a4:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  44b8a8:	e1a06000 	mov	r6, r0
  44b8ac:	e28150c8 	add	r5, r1, #200	; 0xc8
  44b8b0:	e280400c 	add	r4, r0, #12	; 0xc
  44b8b4:	e2807068 	add	r7, r0, #104	; 0x68
  44b8b8:	e5b40004 	ldr	r0, [r4, #4]!
  44b8bc:	e596100c 	ldr	r1, [r6, #12]
  44b8c0:	ebfcd71a 	bl	381530 <__aeabi_idiv>
  44b8c4:	e4953004 	ldr	r3, [r5], #4
  44b8c8:	e1530000 	cmp	r3, r0
  44b8cc:	15050004 	strne	r0, [r5, #-4]
  44b8d0:	e1540007 	cmp	r4, r7
  44b8d4:	1afffff7 	bne	44b8b8 <_ZN13WeaponManager6decodeER11WeaponInfos+0x14>
  44b8d8:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
