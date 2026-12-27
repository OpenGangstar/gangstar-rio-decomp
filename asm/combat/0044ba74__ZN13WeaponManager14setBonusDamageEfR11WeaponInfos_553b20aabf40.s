/* _ZN13WeaponManager14setBonusDamageEfR11WeaponInfos
 * WeaponManager::setBonusDamage(float, WeaponInfos&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30136
 * Address: 0x0044ba74  Size: 0xec
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponManager; source candidate from embedded path
 * Source file candidate: WeaponManager.cpp
 * Section: .text
 * Alias symbol indices: 30136
 * Status: analysis listing
 */

0044ba74 <_ZN13WeaponManager14setBonusDamageEfR11WeaponInfos>:
  44ba74:	e92d4070 	push	{r4, r5, r6, lr}
  44ba78:	ed2d8b02 	vstmdb	sp!, {d8}
  44ba7c:	e1a05000 	mov	r5, r0
  44ba80:	ee081a10 	fmsr	s16, r1
  44ba84:	e1a06002 	mov	r6, r2
  44ba88:	e3a04001 	mov	r4, #1	; 0x1
  44ba8c:	ea000002 	b	44ba9c <_ZN13WeaponManager14setBonusDamageEfR11WeaponInfos+0x28>
  44ba90:	e2844001 	add	r4, r4, #1	; 0x1
  44ba94:	e354002c 	cmp	r4, #44	; 0x2c
  44ba98:	0a000014 	beq	44baf0 <_ZN13WeaponManager14setBonusDamageEfR11WeaponInfos+0x7c>
  44ba9c:	e1a01004 	mov	r1, r4
  44baa0:	e1a02006 	mov	r2, r6
  44baa4:	e1a00005 	mov	r0, r5
  44baa8:	eb00016e 	bl	44c068 <_ZN13WeaponManager15getWeaponInListEiR11WeaponInfos>
  44baac:	ebfff90b 	bl	449ee0 <_ZNK6Weapon7isMeleeEv>
  44bab0:	e3500000 	cmp	r0, #0	; 0x0
  44bab4:	0afffff5 	beq	44ba90 <_ZN13WeaponManager14setBonusDamageEfR11WeaponInfos+0x1c>
  44bab8:	e1a01004 	mov	r1, r4
  44babc:	e1a00005 	mov	r0, r5
  44bac0:	e1a02006 	mov	r2, r6
  44bac4:	e2844001 	add	r4, r4, #1	; 0x1
  44bac8:	eb000166 	bl	44c068 <_ZN13WeaponManager15getWeaponInListEiR11WeaponInfos>
  44bacc:	e59030c4 	ldr	r3, [r0, #196]
  44bad0:	e3530000 	cmp	r3, #0	; 0x0
  44bad4:	ce073a10 	fmsrgt	s14, r3
  44bad8:	cef87ac7 	fsitosgt	s15, s14
  44badc:	ce587a27 	fmscsgt	s15, s16, s15
  44bae0:	cefd7ae7 	ftosizsgt	s15, s15
  44bae4:	cdc07a37 	fstsgt	s15, [r0, #220]
  44bae8:	e354002c 	cmp	r4, #44	; 0x2c
  44baec:	1affffea 	bne	44ba9c <_ZN13WeaponManager14setBonusDamageEfR11WeaponInfos+0x28>
  44baf0:	e3a04001 	mov	r4, #1	; 0x1
  44baf4:	ea000002 	b	44bb04 <_ZN13WeaponManager14setBonusDamageEfR11WeaponInfos+0x90>
  44baf8:	e2844001 	add	r4, r4, #1	; 0x1
  44bafc:	e354002c 	cmp	r4, #44	; 0x2c
  44bb00:	0a000014 	beq	44bb58 <_ZN13WeaponManager14setBonusDamageEfR11WeaponInfos+0xe4>
  44bb04:	e1a01004 	mov	r1, r4
  44bb08:	e1a02006 	mov	r2, r6
  44bb0c:	e1a00005 	mov	r0, r5
  44bb10:	eb000154 	bl	44c068 <_ZN13WeaponManager15getWeaponInListEiR11WeaponInfos>
  44bb14:	ebfff8f1 	bl	449ee0 <_ZNK6Weapon7isMeleeEv>
  44bb18:	e3500000 	cmp	r0, #0	; 0x0
  44bb1c:	1afffff5 	bne	44baf8 <_ZN13WeaponManager14setBonusDamageEfR11WeaponInfos+0x84>
  44bb20:	e1a01004 	mov	r1, r4
  44bb24:	e1a00005 	mov	r0, r5
  44bb28:	e1a02006 	mov	r2, r6
  44bb2c:	e2844001 	add	r4, r4, #1	; 0x1
  44bb30:	eb00014c 	bl	44c068 <_ZN13WeaponManager15getWeaponInListEiR11WeaponInfos>
  44bb34:	e59030c4 	ldr	r3, [r0, #196]
  44bb38:	e3530000 	cmp	r3, #0	; 0x0
  44bb3c:	ce073a10 	fmsrgt	s14, r3
  44bb40:	cef87ac7 	fsitosgt	s15, s14
  44bb44:	ce587a27 	fmscsgt	s15, s16, s15
  44bb48:	cefd7ae7 	ftosizsgt	s15, s15
  44bb4c:	cdc07a37 	fstsgt	s15, [r0, #220]
  44bb50:	e354002c 	cmp	r4, #44	; 0x2c
  44bb54:	1affffea 	bne	44bb04 <_ZN13WeaponManager14setBonusDamageEfR11WeaponInfos+0x90>
  44bb58:	ecbd8b02 	vldmia	sp!, {d8}
  44bb5c:	e8bd8070 	pop	{r4, r5, r6, pc}
