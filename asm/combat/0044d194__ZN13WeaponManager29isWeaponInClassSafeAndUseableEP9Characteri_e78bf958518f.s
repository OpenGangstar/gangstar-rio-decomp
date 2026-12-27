/* _ZN13WeaponManager29isWeaponInClassSafeAndUseableEP9Characteri
 * WeaponManager::isWeaponInClassSafeAndUseable(Character*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21724
 * Address: 0x0044d194  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponManager; source candidate from embedded path
 * Source file candidate: WeaponManager.cpp
 * Section: .text
 * Alias symbol indices: 21724
 * Status: analysis listing
 */

0044d194 <_ZN13WeaponManager29isWeaponInClassSafeAndUseableEP9Characteri>:
  44d194:	e92d4070 	push	{r4, r5, r6, lr}
  44d198:	e5913700 	ldr	r3, [r1, #1792]
  44d19c:	e282502c 	add	r5, r2, #44	; 0x2c
  44d1a0:	e1a06000 	mov	r6, r0
  44d1a4:	e1a04001 	mov	r4, r1
  44d1a8:	e7930105 	ldr	r0, [r3, r5, lsl #2]
  44d1ac:	e3500000 	cmp	r0, #0	; 0x0
  44d1b0:	0a000002 	beq	44d1c0 <_ZN13WeaponManager29isWeaponInClassSafeAndUseableEP9Characteri+0x2c>
  44d1b4:	ebfff36c 	bl	449f6c <_ZNK6Weapon6isSafeEv>
  44d1b8:	e3500000 	cmp	r0, #0	; 0x0
  44d1bc:	1a000001 	bne	44d1c8 <_ZN13WeaponManager29isWeaponInClassSafeAndUseableEP9Characteri+0x34>
  44d1c0:	e3e00000 	mvn	r0, #0	; 0x0
  44d1c4:	e8bd8070 	pop	{r4, r5, r6, pc}
  44d1c8:	e5943700 	ldr	r3, [r4, #1792]
  44d1cc:	e1a00006 	mov	r0, r6
  44d1d0:	e1a01004 	mov	r1, r4
  44d1d4:	e7932105 	ldr	r2, [r3, r5, lsl #2]
  44d1d8:	ebfffdbc 	bl	44c8d0 <_ZN13WeaponManager14isWeaponUsableER9CharacterP6Weapon>
  44d1dc:	e3500000 	cmp	r0, #0	; 0x0
  44d1e0:	0afffff6 	beq	44d1c0 <_ZN13WeaponManager29isWeaponInClassSafeAndUseableEP9Characteri+0x2c>
  44d1e4:	e5943700 	ldr	r3, [r4, #1792]
  44d1e8:	e7930105 	ldr	r0, [r3, r5, lsl #2]
  44d1ec:	e8bd4070 	pop	{r4, r5, r6, lr}
  44d1f0:	eafff2c9 	b	449d1c <_ZNK6Weapon13getWeaponTypeEv>
