/* _ZN13WeaponManager12debugWeaponsEP9Character
 * WeaponManager::debugWeapons(Character*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13014
 * Address: 0x0044de58  Size: 0x17c
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponManager; source candidate from embedded path
 * Source file candidate: WeaponManager.cpp
 * Section: .text
 * Alias symbol indices: 13014
 * Status: analysis listing
 */

0044de58 <_ZN13WeaponManager12debugWeaponsEP9Character>:
  44de58:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  44de5c:	e59f414c 	ldr	r4, [pc, #332]	; 44dfb0 <_ZN13WeaponManager12debugWeaponsEP9Character+0x158>
  44de60:	e59f614c 	ldr	r6, [pc, #332]	; 44dfb4 <_ZN13WeaponManager12debugWeaponsEP9Character+0x15c>
  44de64:	e1a05000 	mov	r5, r0
  44de68:	e59f0148 	ldr	r0, [pc, #328]	; 44dfb8 <_ZN13WeaponManager12debugWeaponsEP9Character+0x160>
  44de6c:	e24dd02c 	sub	sp, sp, #44	; 0x2c
  44de70:	e08f4004 	add	r4, pc, r4
  44de74:	e08f6006 	add	r6, pc, r6
  44de78:	e1a02004 	mov	r2, r4
  44de7c:	e1a08001 	mov	r8, r1
  44de80:	e08f0000 	add	r0, pc, r0
  44de84:	e1a01004 	mov	r1, r4
  44de88:	e1a03006 	mov	r3, r6
  44de8c:	e58d4000 	str	r4, [sp]
  44de90:	eb12dc1c 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  44de94:	e59f0120 	ldr	r0, [pc, #288]	; 44dfbc <_ZN13WeaponManager12debugWeaponsEP9Character+0x164>
  44de98:	e59f2120 	ldr	r2, [pc, #288]	; 44dfc0 <_ZN13WeaponManager12debugWeaponsEP9Character+0x168>
  44de9c:	e1a01004 	mov	r1, r4
  44dea0:	e59f311c 	ldr	r3, [pc, #284]	; 44dfc4 <_ZN13WeaponManager12debugWeaponsEP9Character+0x16c>
  44dea4:	e08f0000 	add	r0, pc, r0
  44dea8:	e08f2002 	add	r2, pc, r2
  44deac:	e58d6000 	str	r6, [sp]
  44deb0:	e08f3003 	add	r3, pc, r3
  44deb4:	e3a04000 	mov	r4, #0	; 0x0
  44deb8:	eb12dc12 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  44debc:	e5983700 	ldr	r3, [r8, #1792]
  44dec0:	e1a07003 	mov	r7, r3
  44dec4:	e58d3020 	str	r3, [sp, #32]
  44dec8:	e59f30f8 	ldr	r3, [pc, #248]	; 44dfc8 <_ZN13WeaponManager12debugWeaponsEP9Character+0x170>
  44decc:	e08f3003 	add	r3, pc, r3
  44ded0:	e58d3018 	str	r3, [sp, #24]
  44ded4:	e59f30f0 	ldr	r3, [pc, #240]	; 44dfcc <_ZN13WeaponManager12debugWeaponsEP9Character+0x174>
  44ded8:	e08f3003 	add	r3, pc, r3
  44dedc:	e58d301c 	str	r3, [sp, #28]
  44dee0:	e59f30e8 	ldr	r3, [pc, #232]	; 44dfd0 <_ZN13WeaponManager12debugWeaponsEP9Character+0x178>
  44dee4:	e08f3003 	add	r3, pc, r3
  44dee8:	e58d3024 	str	r3, [sp, #36]
  44deec:	e1a01004 	mov	r1, r4
  44def0:	e59d0018 	ldr	r0, [sp, #24]
  44def4:	eb12dc03 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  44def8:	e497a004 	ldr	sl, [r7], #4
  44defc:	e1a00005 	mov	r0, r5
  44df00:	e1a01008 	mov	r1, r8
  44df04:	e25a2000 	subs	r2, sl, #0	; 0x0
  44df08:	e2844001 	add	r4, r4, #1	; 0x1
  44df0c:	0a000021 	beq	44df98 <_ZN13WeaponManager12debugWeaponsEP9Character+0x140>
  44df10:	ebfffa6e 	bl	44c8d0 <_ZN13WeaponManager14isWeaponUsableER9CharacterP6Weapon>
  44df14:	e1a0100a 	mov	r1, sl
  44df18:	e59d2020 	ldr	r2, [sp, #32]
  44df1c:	e1a00005 	mov	r0, r5
  44df20:	ebfffe24 	bl	44d7b8 <_ZNK13WeaponManager9hasWeaponEP6WeaponR11WeaponInfos>
  44df24:	e1a0000a 	mov	r0, sl
  44df28:	ebffef7b 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  44df2c:	e1a09000 	mov	r9, r0
  44df30:	e1a0000a 	mov	r0, sl
  44df34:	ebffef7a 	bl	449d24 <_ZNK6Weapon14getWeaponClassEv>
  44df38:	e1a0b000 	mov	fp, r0
  44df3c:	e1a0000a 	mov	r0, sl
  44df40:	ebffef79 	bl	449d2c <_ZNK6Weapon11getAmmoTypeEv>
  44df44:	e5982700 	ldr	r2, [r8, #1792]
  44df48:	e1a06000 	mov	r6, r0
  44df4c:	e1a00005 	mov	r0, r5
  44df50:	e1a01006 	mov	r1, r6
  44df54:	ebfff683 	bl	44b968 <_ZN13WeaponManager7getAmmoEiR11WeaponInfos>
  44df58:	e1a0c000 	mov	ip, r0
  44df5c:	e1a0000a 	mov	r0, sl
  44df60:	e58dc010 	str	ip, [sp, #16]
  44df64:	ebfff1f9 	bl	44a750 <_ZNK6Weapon11getTypeNameEv>
  44df68:	e1a01000 	mov	r1, r0
  44df6c:	e1a0000a 	mov	r0, sl
  44df70:	e58d1014 	str	r1, [sp, #20]
  44df74:	ebfff21e 	bl	44a7f4 <_ZNK6Weapon12getClassNameEv>
  44df78:	e59dc010 	ldr	ip, [sp, #16]
  44df7c:	e1a02009 	mov	r2, r9
  44df80:	e59d1014 	ldr	r1, [sp, #20]
  44df84:	e58db000 	str	fp, [sp]
  44df88:	e98d1040 	stmib	sp, {r6, ip}
  44df8c:	e1a03000 	mov	r3, r0
  44df90:	e59d0024 	ldr	r0, [sp, #36]
  44df94:	eb12dbdb 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  44df98:	e59d001c 	ldr	r0, [sp, #28]
  44df9c:	eb12dbd9 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  44dfa0:	e354002c 	cmp	r4, #44	; 0x2c
  44dfa4:	1affffd0 	bne	44deec <_ZN13WeaponManager12debugWeaponsEP9Character+0x94>
  44dfa8:	e28dd02c 	add	sp, sp, #44	; 0x2c
  44dfac:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  44dfb0:	00926674 	.word	0x00926674
  44dfb4:	008e8e34 	.word	0x008e8e34
  44dfb8:	008e8e14 	.word	0x008e8e14
  44dfbc:	008e8e0c 	.word	0x008e8e0c
  44dfc0:	00977374 	.word	0x00977374
  44dfc4:	00964650 	.word	0x00964650
  44dfc8:	008e8df8 	.word	0x008e8df8
  44dfcc:	00947e2c 	.word	0x00947e2c
  44dfd0:	008e8de8 	.word	0x008e8de8
