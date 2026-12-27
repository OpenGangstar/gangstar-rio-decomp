/* _ZN11CWalkingHud22notNearSwappableWeaponEv
 * CWalkingHud::notNearSwappableWeapon()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10881
 * Address: 0x004265c8  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CWalkingHud
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 10881
 * Status: analysis listing
 */

004265c8 <_ZN11CWalkingHud22notNearSwappableWeaponEv>:
  4265c8:	e92d40d0 	push	{r4, r6, r7, lr}
  4265cc:	e5903010 	ldr	r3, [r0, #16]
  4265d0:	e1a04000 	mov	r4, r0
  4265d4:	e5933098 	ldr	r3, [r3, #152]
  4265d8:	e1a00003 	mov	r0, r3
  4265dc:	e5933000 	ldr	r3, [r3]
  4265e0:	e1a0e00f 	mov	lr, pc
  4265e4:	e593f010 	ldr	pc, [r3, #16]
  4265e8:	e1c460d8 	ldrd	r6, [r4, #8]
  4265ec:	e3e00000 	mvn	r0, #0	; 0x0
  4265f0:	e3e01008 	mvn	r1, #8	; 0x8
  4265f4:	e0062000 	and	r2, r6, r0
  4265f8:	e0073001 	and	r3, r7, r1
  4265fc:	e1c420f8 	strd	r2, [r4, #8]
  426600:	e8bd80d0 	pop	{r4, r6, r7, pc}
