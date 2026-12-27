/* _ZN13WeaponManager7addAmmoEiiR11WeaponInfos
 * WeaponManager::addAmmo(int, int, WeaponInfos&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 871
 * Address: 0x0044dc40  Size: 0x88
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponManager; source candidate from embedded path
 * Source file candidate: WeaponManager.cpp
 * Section: .text
 * Alias symbol indices: 871
 * Status: analysis listing
 */

0044dc40 <_ZN13WeaponManager7addAmmoEiiR11WeaponInfos>:
  44dc40:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  44dc44:	e1a04003 	mov	r4, r3
  44dc48:	e1a06001 	mov	r6, r1
  44dc4c:	e1a01003 	mov	r1, r3
  44dc50:	e1a08002 	mov	r8, r2
  44dc54:	e1a05000 	mov	r5, r0
  44dc58:	ebfff711 	bl	44b8a4 <_ZN13WeaponManager6decodeER11WeaponInfos>
  44dc5c:	e5d4312a 	ldrb	r3, [r4, #298]
  44dc60:	e3530000 	cmp	r3, #0	; 0x0
  44dc64:	1a000013 	bne	44dcb8 <_ZN13WeaponManager7addAmmoEiiR11WeaponInfos+0x78>
  44dc68:	e3560000 	cmp	r6, #0	; 0x0
  44dc6c:	ba000011 	blt	44dcb8 <_ZN13WeaponManager7addAmmoEiiR11WeaponInfos+0x78>
  44dc70:	e2867032 	add	r7, r6, #50	; 0x32
  44dc74:	e1a01006 	mov	r1, r6
  44dc78:	e1a00005 	mov	r0, r5
  44dc7c:	e7943107 	ldr	r3, [r4, r7, lsl #2]
  44dc80:	e0888003 	add	r8, r8, r3
  44dc84:	e7848107 	str	r8, [r4, r7, lsl #2]
  44dc88:	ebfffe06 	bl	44d4a8 <_ZN13WeaponManager25getWeaponTypeFromAmmoTypeEi>
  44dc8c:	e1a02004 	mov	r2, r4
  44dc90:	e1a01000 	mov	r1, r0
  44dc94:	e1a00005 	mov	r0, r5
  44dc98:	ebfff8f2 	bl	44c068 <_ZN13WeaponManager15getWeaponInListEiR11WeaponInfos>
  44dc9c:	e1a06000 	mov	r6, r0
  44dca0:	ebfff025 	bl	449d3c <_ZNK6Weapon10getMaxAmmoEv>
  44dca4:	e7943107 	ldr	r3, [r4, r7, lsl #2]
  44dca8:	e5962090 	ldr	r2, [r6, #144]
  44dcac:	e0802002 	add	r2, r0, r2
  44dcb0:	e1520003 	cmp	r2, r3
  44dcb4:	b7842107 	strlt	r2, [r4, r7, lsl #2]
  44dcb8:	e1a00005 	mov	r0, r5
  44dcbc:	e1a01004 	mov	r1, r4
  44dcc0:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  44dcc4:	eafff704 	b	44b8dc <_ZN13WeaponManager6encodeER11WeaponInfos>
