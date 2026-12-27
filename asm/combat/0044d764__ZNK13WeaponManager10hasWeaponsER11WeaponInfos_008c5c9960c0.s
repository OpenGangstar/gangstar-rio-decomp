/* _ZNK13WeaponManager10hasWeaponsER11WeaponInfos
 * WeaponManager::hasWeapons(WeaponInfos&) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18420
 * Address: 0x0044d764  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponManager; source candidate from embedded path
 * Source file candidate: WeaponManager.cpp
 * Section: .text
 * Alias symbol indices: 18420
 * Status: analysis listing
 */

0044d764 <_ZNK13WeaponManager10hasWeaponsER11WeaponInfos>:
  44d764:	e59130b0 	ldr	r3, [r1, #176]
  44d768:	e3530000 	cmp	r3, #0	; 0x0
  44d76c:	1a00000f 	bne	44d7b0 <_ZNK13WeaponManager10hasWeaponsER11WeaponInfos+0x4c>
  44d770:	e59130b4 	ldr	r3, [r1, #180]
  44d774:	e3530000 	cmp	r3, #0	; 0x0
  44d778:	1a00000c 	bne	44d7b0 <_ZNK13WeaponManager10hasWeaponsER11WeaponInfos+0x4c>
  44d77c:	e59130b8 	ldr	r3, [r1, #184]
  44d780:	e3530000 	cmp	r3, #0	; 0x0
  44d784:	1a000009 	bne	44d7b0 <_ZNK13WeaponManager10hasWeaponsER11WeaponInfos+0x4c>
  44d788:	e59130bc 	ldr	r3, [r1, #188]
  44d78c:	e3530000 	cmp	r3, #0	; 0x0
  44d790:	1a000006 	bne	44d7b0 <_ZNK13WeaponManager10hasWeaponsER11WeaponInfos+0x4c>
  44d794:	e59130c0 	ldr	r3, [r1, #192]
  44d798:	e3530000 	cmp	r3, #0	; 0x0
  44d79c:	1a000003 	bne	44d7b0 <_ZNK13WeaponManager10hasWeaponsER11WeaponInfos+0x4c>
  44d7a0:	e59100c4 	ldr	r0, [r1, #196]
  44d7a4:	e2500000 	subs	r0, r0, #0	; 0x0
  44d7a8:	13a00001 	movne	r0, #1	; 0x1
  44d7ac:	e12fff1e 	bx	lr
  44d7b0:	e3a00001 	mov	r0, #1	; 0x1
  44d7b4:	e12fff1e 	bx	lr
