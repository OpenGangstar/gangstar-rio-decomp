/* _ZN13WeaponManager7subAmmoEiiR11WeaponInfos
 * WeaponManager::subAmmo(int, int, WeaponInfos&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9001
 * Address: 0x0044dcc8  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponManager; source candidate from embedded path
 * Source file candidate: WeaponManager.cpp
 * Section: .text
 * Alias symbol indices: 9001
 * Status: analysis listing
 */

0044dcc8 <_ZN13WeaponManager7subAmmoEiiR11WeaponInfos>:
  44dcc8:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  44dccc:	e1a04003 	mov	r4, r3
  44dcd0:	e1a05001 	mov	r5, r1
  44dcd4:	e1a01003 	mov	r1, r3
  44dcd8:	e1a07002 	mov	r7, r2
  44dcdc:	e1a06000 	mov	r6, r0
  44dce0:	ebfff6ef 	bl	44b8a4 <_ZN13WeaponManager6decodeER11WeaponInfos>
  44dce4:	e5d4312a 	ldrb	r3, [r4, #298]
  44dce8:	e3530000 	cmp	r3, #0	; 0x0
  44dcec:	1a000004 	bne	44dd04 <_ZN13WeaponManager7subAmmoEiiR11WeaponInfos+0x3c>
  44dcf0:	e3550000 	cmp	r5, #0	; 0x0
  44dcf4:	a2855032 	addge	r5, r5, #50	; 0x32
  44dcf8:	a7943105 	ldrge	r3, [r4, r5, lsl #2]
  44dcfc:	a0677003 	rsbge	r7, r7, r3
  44dd00:	a7847105 	strge	r7, [r4, r5, lsl #2]
  44dd04:	e1a00006 	mov	r0, r6
  44dd08:	e1a01004 	mov	r1, r4
  44dd0c:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  44dd10:	eafff6f1 	b	44b8dc <_ZN13WeaponManager6encodeER11WeaponInfos>
