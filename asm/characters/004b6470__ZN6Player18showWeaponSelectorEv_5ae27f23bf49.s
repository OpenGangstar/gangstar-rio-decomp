/* _ZN6Player18showWeaponSelectorEv
 * Player::showWeaponSelector()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28814
 * Address: 0x004b6470  Size: 0x120
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 28814
 * Status: analysis listing
 */

004b6470 <_ZN6Player18showWeaponSelectorEv>:
  4b6470:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  4b6474:	e5903884 	ldr	r3, [r0, #2180]
  4b6478:	e1a04000 	mov	r4, r0
  4b647c:	e3530000 	cmp	r3, #0	; 0x0
  4b6480:	0a000007 	beq	4b64a4 <_ZN6Player18showWeaponSelectorEv+0x34>
  4b6484:	e30038b8 	movw	r3, #2232	; 0x8b8
  4b6488:	e3a06c01 	mov	r6, #256	; 0x100
  4b648c:	e3a07000 	mov	r7, #0	; 0x0
  4b6490:	e18080d3 	ldrd	r8, [r0, r3]
  4b6494:	e0082006 	and	r2, r8, r6
  4b6498:	e0093007 	and	r3, r9, r7
  4b649c:	e3520c01 	cmp	r2, #256	; 0x100
  4b64a0:	0a000003 	beq	4b64b4 <_ZN6Player18showWeaponSelectorEv+0x44>
  4b64a4:	ebfb6a5e 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  4b64a8:	e5941700 	ldr	r1, [r4, #1792]
  4b64ac:	e8bd47f0 	pop	{r4, r5, r6, r7, r8, r9, sl, lr}
  4b64b0:	eafe5400 	b	44b4b8 <_ZN13WeaponManager18showWeaponSelectorER11WeaponInfos>
  4b64b4:	e3530000 	cmp	r3, #0	; 0x0
  4b64b8:	1afffff9 	bne	4b64a4 <_ZN6Player18showWeaponSelectorEv+0x34>
  4b64bc:	e5903000 	ldr	r3, [r0]
  4b64c0:	e1a0e00f 	mov	lr, pc
  4b64c4:	e593f140 	ldr	pc, [r3, #320]
  4b64c8:	e5903364 	ldr	r3, [r0, #868]
  4b64cc:	e3530000 	cmp	r3, #0	; 0x0
  4b64d0:	0a000001 	beq	4b64dc <_ZN6Player18showWeaponSelectorEv+0x6c>
  4b64d4:	e3a00001 	mov	r0, #1	; 0x1
  4b64d8:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  4b64dc:	e5943000 	ldr	r3, [r4]
  4b64e0:	e1a00004 	mov	r0, r4
  4b64e4:	e1a0e00f 	mov	lr, pc
  4b64e8:	e593f164 	ldr	pc, [r3, #356]
  4b64ec:	e3500000 	cmp	r0, #0	; 0x0
  4b64f0:	0a00000b 	beq	4b6524 <_ZN6Player18showWeaponSelectorEv+0xb4>
  4b64f4:	ebfb6a4a 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  4b64f8:	e5943000 	ldr	r3, [r4]
  4b64fc:	e1a05000 	mov	r5, r0
  4b6500:	e1a00004 	mov	r0, r4
  4b6504:	e1a0e00f 	mov	lr, pc
  4b6508:	e593f164 	ldr	pc, [r3, #356]
  4b650c:	e1a01004 	mov	r1, r4
  4b6510:	e1a02000 	mov	r2, r0
  4b6514:	e1a00005 	mov	r0, r5
  4b6518:	ebfe58ec 	bl	44c8d0 <_ZN13WeaponManager14isWeaponUsableER9CharacterP6Weapon>
  4b651c:	e3500000 	cmp	r0, #0	; 0x0
  4b6520:	1affffeb 	bne	4b64d4 <_ZN6Player18showWeaponSelectorEv+0x64>
  4b6524:	ebfb6a3e 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  4b6528:	e1a01004 	mov	r1, r4
  4b652c:	ebfe5ce2 	bl	44d8bc <_ZN13WeaponManager15hasUsableWeaponEP9Character>
  4b6530:	e3500000 	cmp	r0, #0	; 0x0
  4b6534:	1a000001 	bne	4b6540 <_ZN6Player18showWeaponSelectorEv+0xd0>
  4b6538:	e3a00000 	mov	r0, #0	; 0x0
  4b653c:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  4b6540:	e1a00004 	mov	r0, r4
  4b6544:	e3a01001 	mov	r1, #1	; 0x1
  4b6548:	ebfff785 	bl	4b4364 <_ZN6Player13setNextWeaponEi>
  4b654c:	e5943000 	ldr	r3, [r4]
  4b6550:	e1a00004 	mov	r0, r4
  4b6554:	e1a0e00f 	mov	lr, pc
  4b6558:	e593f164 	ldr	pc, [r3, #356]
  4b655c:	e3500000 	cmp	r0, #0	; 0x0
  4b6560:	0afffff4 	beq	4b6538 <_ZN6Player18showWeaponSelectorEv+0xc8>
  4b6564:	ebfb6a2e 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  4b6568:	e5943000 	ldr	r3, [r4]
  4b656c:	e1a05000 	mov	r5, r0
  4b6570:	e1a00004 	mov	r0, r4
  4b6574:	e1a0e00f 	mov	lr, pc
  4b6578:	e593f164 	ldr	pc, [r3, #356]
  4b657c:	e1a01004 	mov	r1, r4
  4b6580:	e1a02000 	mov	r2, r0
  4b6584:	e1a00005 	mov	r0, r5
  4b6588:	e8bd47f0 	pop	{r4, r5, r6, r7, r8, r9, sl, lr}
  4b658c:	eafe58cf 	b	44c8d0 <_ZN13WeaponManager14isWeaponUsableER9CharacterP6Weapon>
