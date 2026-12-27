/* _ZN13WeaponManager10nearWeaponEP4Item
 * WeaponManager::nearWeapon(Item*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31704
 * Address: 0x0044cf38  Size: 0xe4
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponManager; source candidate from embedded path
 * Source file candidate: WeaponManager.cpp
 * Section: .text
 * Alias symbol indices: 31704
 * Status: analysis listing
 */

0044cf38 <_ZN13WeaponManager10nearWeaponEP4Item>:
  44cf38:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  44cf3c:	e59f40d0 	ldr	r4, [pc, #208]	; 44d014 <_ZN13WeaponManager10nearWeaponEP4Item+0xdc>
  44cf40:	e59f60d0 	ldr	r6, [pc, #208]	; 44d018 <_ZN13WeaponManager10nearWeaponEP4Item+0xe0>
  44cf44:	e1a08000 	mov	r8, r0
  44cf48:	e08f4004 	add	r4, pc, r4
  44cf4c:	e1a00001 	mov	r0, r1
  44cf50:	e1a05001 	mov	r5, r1
  44cf54:	e7943006 	ldr	r3, [r4, r6]
  44cf58:	e5933000 	ldr	r3, [r3]
  44cf5c:	e5937700 	ldr	r7, [r3, #1792]
  44cf60:	eb00fbb3 	bl	48be34 <_ZNK4Item13getWeaponTypeEv>
  44cf64:	e2501000 	subs	r1, r0, #0	; 0x0
  44cf68:	d8bd87f0 	pople	{r4, r5, r6, r7, r8, r9, sl, pc}
  44cf6c:	e1a00008 	mov	r0, r8
  44cf70:	e1a02007 	mov	r2, r7
  44cf74:	ebfffc3b 	bl	44c068 <_ZN13WeaponManager15getWeaponInListEiR11WeaponInfos>
  44cf78:	e1a0a000 	mov	sl, r0
  44cf7c:	ebfff368 	bl	449d24 <_ZNK6Weapon14getWeaponClassEv>
  44cf80:	e280002c 	add	r0, r0, #44	; 0x2c
  44cf84:	e7978100 	ldr	r8, [r7, r0, lsl #2]
  44cf88:	e3580000 	cmp	r8, #0	; 0x0
  44cf8c:	0a00001c 	beq	44d004 <_ZN13WeaponManager10nearWeaponEP4Item+0xcc>
  44cf90:	e1a00008 	mov	r0, r8
  44cf94:	ebfff3d1 	bl	449ee0 <_ZNK6Weapon7isMeleeEv>
  44cf98:	e3500000 	cmp	r0, #0	; 0x0
  44cf9c:	1a000006 	bne	44cfbc <_ZN13WeaponManager10nearWeaponEP4Item+0x84>
  44cfa0:	e1a0000a 	mov	r0, sl
  44cfa4:	ebfff360 	bl	449d2c <_ZNK6Weapon11getAmmoTypeEv>
  44cfa8:	e1a0a000 	mov	sl, r0
  44cfac:	e1a00008 	mov	r0, r8
  44cfb0:	ebfff35d 	bl	449d2c <_ZNK6Weapon11getAmmoTypeEv>
  44cfb4:	e15a0000 	cmp	sl, r0
  44cfb8:	0a000011 	beq	44d004 <_ZN13WeaponManager10nearWeaponEP4Item+0xcc>
  44cfbc:	e1a00008 	mov	r0, r8
  44cfc0:	ebfff3c6 	bl	449ee0 <_ZNK6Weapon7isMeleeEv>
  44cfc4:	e3500000 	cmp	r0, #0	; 0x0
  44cfc8:	1a000007 	bne	44cfec <_ZN13WeaponManager10nearWeaponEP4Item+0xb4>
  44cfcc:	e598309c 	ldr	r3, [r8, #156]
  44cfd0:	e3530000 	cmp	r3, #0	; 0x0
  44cfd4:	1a000004 	bne	44cfec <_ZN13WeaponManager10nearWeaponEP4Item+0xb4>
  44cfd8:	e1a00008 	mov	r0, r8
  44cfdc:	e1a01007 	mov	r1, r7
  44cfe0:	ebfff1ec 	bl	449798 <_ZNK6Weapon7hasAmmoEP11WeaponInfos>
  44cfe4:	e3500000 	cmp	r0, #0	; 0x0
  44cfe8:	0a000005 	beq	44d004 <_ZN13WeaponManager10nearWeaponEP4Item+0xcc>
  44cfec:	e7943006 	ldr	r3, [r4, r6]
  44cff0:	e5933000 	ldr	r3, [r3]
  44cff4:	e5932b94 	ldr	r2, [r3, #2964]
  44cff8:	e1550002 	cmp	r5, r2
  44cffc:	15835b94 	strne	r5, [r3, #2964]
  44d000:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  44d004:	e1a00005 	mov	r0, r5
  44d008:	e3a01000 	mov	r1, #0	; 0x0
  44d00c:	e8bd47f0 	pop	{r4, r5, r6, r7, r8, r9, sl, lr}
  44d010:	ea00f9ec 	b	48b7c8 <_ZN4Item6pickupEb>
  44d014:	00a3855c 	.word	0x00a3855c
  44d018:	00003748 	.word	0x00003748
