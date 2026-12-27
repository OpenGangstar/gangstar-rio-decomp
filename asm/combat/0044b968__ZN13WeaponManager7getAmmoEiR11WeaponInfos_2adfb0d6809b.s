/* _ZN13WeaponManager7getAmmoEiR11WeaponInfos
 * WeaponManager::getAmmo(int, WeaponInfos&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 36117
 * Address: 0x0044b968  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponManager; source candidate from embedded path
 * Source file candidate: WeaponManager.cpp
 * Section: .text
 * Alias symbol indices: 36117
 * Status: analysis listing
 */

0044b968 <_ZN13WeaponManager7getAmmoEiR11WeaponInfos>:
  44b968:	e92d4070 	push	{r4, r5, r6, lr}
  44b96c:	e1a05001 	mov	r5, r1
  44b970:	e1a04002 	mov	r4, r2
  44b974:	e2855032 	add	r5, r5, #50	; 0x32
  44b978:	e1a01002 	mov	r1, r2
  44b97c:	ebffffc8 	bl	44b8a4 <_ZN13WeaponManager6decodeER11WeaponInfos>
  44b980:	e7940105 	ldr	r0, [r4, r5, lsl #2]
  44b984:	e3500000 	cmp	r0, #0	; 0x0
  44b988:	c8bd8070 	popgt	{r4, r5, r6, pc}
  44b98c:	e5d4312a 	ldrb	r3, [r4, #298]
  44b990:	e3530000 	cmp	r3, #0	; 0x0
  44b994:	13a00001 	movne	r0, #1	; 0x1
  44b998:	e8bd8070 	pop	{r4, r5, r6, pc}
