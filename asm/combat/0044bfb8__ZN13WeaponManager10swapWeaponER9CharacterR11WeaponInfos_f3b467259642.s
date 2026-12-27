/* _ZN13WeaponManager10swapWeaponER9CharacterR11WeaponInfos
 * WeaponManager::swapWeapon(Character&, WeaponInfos&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33619
 * Address: 0x0044bfb8  Size: 0xb0
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponManager; source candidate from embedded path
 * Source file candidate: WeaponManager.cpp
 * Section: .text
 * Alias symbol indices: 33619
 * Status: analysis listing
 */

0044bfb8 <_ZN13WeaponManager10swapWeaponER9CharacterR11WeaponInfos>:
  44bfb8:	e5d23128 	ldrb	r3, [r2, #296]
  44bfbc:	e92d4070 	push	{r4, r5, r6, lr}
  44bfc0:	e3530000 	cmp	r3, #0	; 0x0
  44bfc4:	e1a04002 	mov	r4, r2
  44bfc8:	1a000022 	bne	44c058 <_ZN13WeaponManager10swapWeaponER9CharacterR11WeaponInfos+0xa0>
  44bfcc:	e5925130 	ldr	r5, [r2, #304]
  44bfd0:	e3550000 	cmp	r5, #0	; 0x0
  44bfd4:	05923124 	ldreq	r3, [r2, #292]
  44bfd8:	0283302c 	addeq	r3, r3, #44	; 0x2c
  44bfdc:	07925103 	ldreq	r5, [r2, r3, lsl #2]
  44bfe0:	e1a00005 	mov	r0, r5
  44bfe4:	ebfff74c 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  44bfe8:	e3500021 	cmp	r0, #33	; 0x21
  44bfec:	0a00000f 	beq	44c030 <_ZN13WeaponManager10swapWeaponER9CharacterR11WeaponInfos+0x78>
  44bff0:	e1a00005 	mov	r0, r5
  44bff4:	ebfff748 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  44bff8:	e3500022 	cmp	r0, #34	; 0x22
  44bffc:	0a00000b 	beq	44c030 <_ZN13WeaponManager10swapWeaponER9CharacterR11WeaponInfos+0x78>
  44c000:	e1a00005 	mov	r0, r5
  44c004:	ebfff744 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  44c008:	e3500028 	cmp	r0, #40	; 0x28
  44c00c:	0a000007 	beq	44c030 <_ZN13WeaponManager10swapWeaponER9CharacterR11WeaponInfos+0x78>
  44c010:	e1a00005 	mov	r0, r5
  44c014:	ebfff740 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  44c018:	e3500029 	cmp	r0, #41	; 0x29
  44c01c:	0a000003 	beq	44c030 <_ZN13WeaponManager10swapWeaponER9CharacterR11WeaponInfos+0x78>
  44c020:	e1a00005 	mov	r0, r5
  44c024:	ebfff73c 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  44c028:	e350002a 	cmp	r0, #42	; 0x2a
  44c02c:	18bd8070 	popne	{r4, r5, r6, pc}
  44c030:	e595309c 	ldr	r3, [r5, #156]
  44c034:	e3530000 	cmp	r3, #0	; 0x0
  44c038:	d8bd8070 	pople	{r4, r5, r6, pc}
  44c03c:	e5953100 	ldr	r3, [r5, #256]
  44c040:	e3530000 	cmp	r3, #0	; 0x0
  44c044:	18bd8070 	popne	{r4, r5, r6, pc}
  44c048:	e1a00005 	mov	r0, r5
  44c04c:	e1a01004 	mov	r1, r4
  44c050:	e8bd4070 	pop	{r4, r5, r6, lr}
  44c054:	eafff686 	b	449a74 <_ZN6Weapon16reloadProjectileEP11WeaponInfos>
  44c058:	e5921124 	ldr	r1, [r2, #292]
  44c05c:	eb000001 	bl	44c068 <_ZN13WeaponManager15getWeaponInListEiR11WeaponInfos>
  44c060:	e1a05000 	mov	r5, r0
  44c064:	eaffffdd 	b	44bfe0 <_ZN13WeaponManager10swapWeaponER9CharacterR11WeaponInfos+0x28>
