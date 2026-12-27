/* _ZN13WeaponManager19setBonusMeleeDamageEfR11WeaponInfos
 * WeaponManager::setBonusMeleeDamage(float, WeaponInfos&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32070
 * Address: 0x0044bb60  Size: 0xec
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponManager; source candidate from embedded path
 * Source file candidate: WeaponManager.cpp
 * Section: .text
 * Alias symbol indices: 32070
 * Status: analysis listing
 */

0044bb60 <_ZN13WeaponManager19setBonusMeleeDamageEfR11WeaponInfos>:
  44bb60:	e92d4070 	push	{r4, r5, r6, lr}
  44bb64:	ed2d8b02 	vstmdb	sp!, {d8}
  44bb68:	e1a05000 	mov	r5, r0
  44bb6c:	ee081a10 	fmsr	s16, r1
  44bb70:	e1a06002 	mov	r6, r2
  44bb74:	e3a04001 	mov	r4, #1	; 0x1
  44bb78:	ea000002 	b	44bb88 <_ZN13WeaponManager19setBonusMeleeDamageEfR11WeaponInfos+0x28>
  44bb7c:	e2844001 	add	r4, r4, #1	; 0x1
  44bb80:	e354002c 	cmp	r4, #44	; 0x2c
  44bb84:	0a000014 	beq	44bbdc <_ZN13WeaponManager19setBonusMeleeDamageEfR11WeaponInfos+0x7c>
  44bb88:	e1a01004 	mov	r1, r4
  44bb8c:	e1a02006 	mov	r2, r6
  44bb90:	e1a00005 	mov	r0, r5
  44bb94:	eb000133 	bl	44c068 <_ZN13WeaponManager15getWeaponInListEiR11WeaponInfos>
  44bb98:	ebfff8d0 	bl	449ee0 <_ZNK6Weapon7isMeleeEv>
  44bb9c:	e3500000 	cmp	r0, #0	; 0x0
  44bba0:	0afffff5 	beq	44bb7c <_ZN13WeaponManager19setBonusMeleeDamageEfR11WeaponInfos+0x1c>
  44bba4:	e1a01004 	mov	r1, r4
  44bba8:	e1a00005 	mov	r0, r5
  44bbac:	e1a02006 	mov	r2, r6
  44bbb0:	e2844001 	add	r4, r4, #1	; 0x1
  44bbb4:	eb00012b 	bl	44c068 <_ZN13WeaponManager15getWeaponInListEiR11WeaponInfos>
  44bbb8:	e59030e4 	ldr	r3, [r0, #228]
  44bbbc:	e3530000 	cmp	r3, #0	; 0x0
  44bbc0:	ce073a10 	fmsrgt	s14, r3
  44bbc4:	cef87ac7 	fsitosgt	s15, s14
  44bbc8:	ce587a27 	fmscsgt	s15, s16, s15
  44bbcc:	cefd7ae7 	ftosizsgt	s15, s15
  44bbd0:	cdc07a3a 	fstsgt	s15, [r0, #232]
  44bbd4:	e354002c 	cmp	r4, #44	; 0x2c
  44bbd8:	1affffea 	bne	44bb88 <_ZN13WeaponManager19setBonusMeleeDamageEfR11WeaponInfos+0x28>
  44bbdc:	e3a04001 	mov	r4, #1	; 0x1
  44bbe0:	ea000002 	b	44bbf0 <_ZN13WeaponManager19setBonusMeleeDamageEfR11WeaponInfos+0x90>
  44bbe4:	e2844001 	add	r4, r4, #1	; 0x1
  44bbe8:	e354002c 	cmp	r4, #44	; 0x2c
  44bbec:	0a000014 	beq	44bc44 <_ZN13WeaponManager19setBonusMeleeDamageEfR11WeaponInfos+0xe4>
  44bbf0:	e1a01004 	mov	r1, r4
  44bbf4:	e1a02006 	mov	r2, r6
  44bbf8:	e1a00005 	mov	r0, r5
  44bbfc:	eb000119 	bl	44c068 <_ZN13WeaponManager15getWeaponInListEiR11WeaponInfos>
  44bc00:	ebfff8b6 	bl	449ee0 <_ZNK6Weapon7isMeleeEv>
  44bc04:	e3500000 	cmp	r0, #0	; 0x0
  44bc08:	1afffff5 	bne	44bbe4 <_ZN13WeaponManager19setBonusMeleeDamageEfR11WeaponInfos+0x84>
  44bc0c:	e1a01004 	mov	r1, r4
  44bc10:	e1a00005 	mov	r0, r5
  44bc14:	e1a02006 	mov	r2, r6
  44bc18:	e2844001 	add	r4, r4, #1	; 0x1
  44bc1c:	eb000111 	bl	44c068 <_ZN13WeaponManager15getWeaponInListEiR11WeaponInfos>
  44bc20:	e59030e4 	ldr	r3, [r0, #228]
  44bc24:	e3530000 	cmp	r3, #0	; 0x0
  44bc28:	ce073a10 	fmsrgt	s14, r3
  44bc2c:	cef87ac7 	fsitosgt	s15, s14
  44bc30:	ce587a27 	fmscsgt	s15, s16, s15
  44bc34:	cefd7ae7 	ftosizsgt	s15, s15
  44bc38:	cdc07a3a 	fstsgt	s15, [r0, #232]
  44bc3c:	e354002c 	cmp	r4, #44	; 0x2c
  44bc40:	1affffea 	bne	44bbf0 <_ZN13WeaponManager19setBonusMeleeDamageEfR11WeaponInfos+0x90>
  44bc44:	ecbd8b02 	vldmia	sp!, {d8}
  44bc48:	e8bd8070 	pop	{r4, r5, r6, pc}
