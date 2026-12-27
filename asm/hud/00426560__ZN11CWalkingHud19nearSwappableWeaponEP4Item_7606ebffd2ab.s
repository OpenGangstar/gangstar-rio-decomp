/* _ZN11CWalkingHud19nearSwappableWeaponEP4Item
 * CWalkingHud::nearSwappableWeapon(Item*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 912
 * Address: 0x00426560  Size: 0x68
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CWalkingHud
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 912
 * Status: analysis listing
 */

00426560 <_ZN11CWalkingHud19nearSwappableWeaponEP4Item>:
  426560:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  426564:	e5903000 	ldr	r3, [r0]
  426568:	e1a04000 	mov	r4, r0
  42656c:	e1a05001 	mov	r5, r1
  426570:	e1a0e00f 	mov	lr, pc
  426574:	e593f008 	ldr	pc, [r3, #8]
  426578:	e3500000 	cmp	r0, #0	; 0x0
  42657c:	0a00000a 	beq	4265ac <_ZN11CWalkingHud19nearSwappableWeaponEP4Item+0x4c>
  426580:	e5943010 	ldr	r3, [r4, #16]
  426584:	e3e02000 	mvn	r2, #0	; 0x0
  426588:	e5933098 	ldr	r3, [r3, #152]
  42658c:	e5835070 	str	r5, [r3, #112]
  426590:	e583206c 	str	r2, [r3, #108]
  426594:	e5943010 	ldr	r3, [r4, #16]
  426598:	e5933098 	ldr	r3, [r3, #152]
  42659c:	e1a00003 	mov	r0, r3
  4265a0:	e5933000 	ldr	r3, [r3]
  4265a4:	e1a0e00f 	mov	lr, pc
  4265a8:	e593f014 	ldr	pc, [r3, #20]
  4265ac:	e1c460d8 	ldrd	r6, [r4, #8]
  4265b0:	e3a00000 	mov	r0, #0	; 0x0
  4265b4:	e3a01008 	mov	r1, #8	; 0x8
  4265b8:	e1862000 	orr	r2, r6, r0
  4265bc:	e1873001 	orr	r3, r7, r1
  4265c0:	e1c420f8 	strd	r2, [r4, #8]
  4265c4:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
