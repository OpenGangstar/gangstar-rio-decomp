/* _ZN13WeaponManager16getCurrentWeaponER11WeaponInfos
 * WeaponManager::getCurrentWeapon(WeaponInfos&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20580
 * Address: 0x0044c1c4  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponManager; source candidate from embedded path
 * Source file candidate: WeaponManager.cpp
 * Section: .text
 * Alias symbol indices: 20580
 * Status: analysis listing
 */

0044c1c4 <_ZN13WeaponManager16getCurrentWeaponER11WeaponInfos>:
  44c1c4:	e2512000 	subs	r2, r1, #0	; 0x0
  44c1c8:	1a000002 	bne	44c1d8 <_ZN13WeaponManager16getCurrentWeaponER11WeaponInfos+0x14>
  44c1cc:	e3a03000 	mov	r3, #0	; 0x0
  44c1d0:	e1a00003 	mov	r0, r3
  44c1d4:	e12fff1e 	bx	lr
  44c1d8:	e5921124 	ldr	r1, [r2, #292]
  44c1dc:	e3710001 	cmn	r1, #1	; 0x1
  44c1e0:	0afffff9 	beq	44c1cc <_ZN13WeaponManager16getCurrentWeaponER11WeaponInfos+0x8>
  44c1e4:	e5923130 	ldr	r3, [r2, #304]
  44c1e8:	e3530000 	cmp	r3, #0	; 0x0
  44c1ec:	1afffff7 	bne	44c1d0 <_ZN13WeaponManager16getCurrentWeaponER11WeaponInfos+0xc>
  44c1f0:	e5d23128 	ldrb	r3, [r2, #296]
  44c1f4:	e3530000 	cmp	r3, #0	; 0x0
  44c1f8:	0281102c 	addeq	r1, r1, #44	; 0x2c
  44c1fc:	07923101 	ldreq	r3, [r2, r1, lsl #2]
  44c200:	0afffff2 	beq	44c1d0 <_ZN13WeaponManager16getCurrentWeaponER11WeaponInfos+0xc>
  44c204:	eaffff97 	b	44c068 <_ZN13WeaponManager15getWeaponInListEiR11WeaponInfos>
