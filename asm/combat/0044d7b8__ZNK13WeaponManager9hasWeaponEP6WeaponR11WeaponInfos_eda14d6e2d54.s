/* _ZNK13WeaponManager9hasWeaponEP6WeaponR11WeaponInfos
 * WeaponManager::hasWeapon(Weapon*, WeaponInfos&) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15146
 * Address: 0x0044d7b8  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponManager; source candidate from embedded path
 * Source file candidate: WeaponManager.cpp
 * Section: .text
 * Alias symbol indices: 15146
 * Status: analysis listing
 */

0044d7b8 <_ZNK13WeaponManager9hasWeaponEP6WeaponR11WeaponInfos>:
  44d7b8:	e59230b0 	ldr	r3, [r2, #176]
  44d7bc:	e1530001 	cmp	r3, r1
  44d7c0:	0a000010 	beq	44d808 <_ZNK13WeaponManager9hasWeaponEP6WeaponR11WeaponInfos+0x50>
  44d7c4:	e59230b4 	ldr	r3, [r2, #180]
  44d7c8:	e1530001 	cmp	r3, r1
  44d7cc:	0a00000d 	beq	44d808 <_ZNK13WeaponManager9hasWeaponEP6WeaponR11WeaponInfos+0x50>
  44d7d0:	e59230b8 	ldr	r3, [r2, #184]
  44d7d4:	e1530001 	cmp	r3, r1
  44d7d8:	0a00000a 	beq	44d808 <_ZNK13WeaponManager9hasWeaponEP6WeaponR11WeaponInfos+0x50>
  44d7dc:	e59230bc 	ldr	r3, [r2, #188]
  44d7e0:	e1530001 	cmp	r3, r1
  44d7e4:	0a000007 	beq	44d808 <_ZNK13WeaponManager9hasWeaponEP6WeaponR11WeaponInfos+0x50>
  44d7e8:	e59230c0 	ldr	r3, [r2, #192]
  44d7ec:	e1530001 	cmp	r3, r1
  44d7f0:	0a000004 	beq	44d808 <_ZNK13WeaponManager9hasWeaponEP6WeaponR11WeaponInfos+0x50>
  44d7f4:	e59200c4 	ldr	r0, [r2, #196]
  44d7f8:	e1500001 	cmp	r0, r1
  44d7fc:	13a00000 	movne	r0, #0	; 0x0
  44d800:	03a00001 	moveq	r0, #1	; 0x1
  44d804:	e12fff1e 	bx	lr
  44d808:	e3a00001 	mov	r0, #1	; 0x1
  44d80c:	e12fff1e 	bx	lr
