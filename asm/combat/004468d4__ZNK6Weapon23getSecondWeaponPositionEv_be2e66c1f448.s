/* _ZNK6Weapon23getSecondWeaponPositionEv
 * Weapon::getSecondWeaponPosition() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16782
 * Address: 0x004468d4  Size: 0x68
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 16782
 * Status: analysis listing
 */

004468d4 <_ZNK6Weapon23getSecondWeaponPositionEv>:
  4468d4:	e92d4070 	push	{r4, r5, r6, lr}
  4468d8:	e1a05001 	mov	r5, r1
  4468dc:	e5911160 	ldr	r1, [r1, #352]
  4468e0:	e1a04000 	mov	r4, r0
  4468e4:	e3510000 	cmp	r1, #0	; 0x0
  4468e8:	0a000003 	beq	4468fc <_ZNK6Weapon23getSecondWeaponPositionEv+0x28>
  4468ec:	e1a00004 	mov	r0, r4
  4468f0:	eb0947fa 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  4468f4:	e1a00004 	mov	r0, r4
  4468f8:	e8bd8070 	pop	{r4, r5, r6, pc}
  4468fc:	e59f002c 	ldr	r0, [pc, #44]	; 446930 <_ZNK6Weapon23getSecondWeaponPositionEv+0x5c>
  446900:	e3a010a6 	mov	r1, #166	; 0xa6
  446904:	e59f2028 	ldr	r2, [pc, #40]	; 446934 <_ZNK6Weapon23getSecondWeaponPositionEv+0x60>
  446908:	e59f3028 	ldr	r3, [pc, #40]	; 446938 <_ZNK6Weapon23getSecondWeaponPositionEv+0x64>
  44690c:	e08f0000 	add	r0, pc, r0
  446910:	e08f2002 	add	r2, pc, r2
  446914:	e08f3003 	add	r3, pc, r3
  446918:	ebfcaa98 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  44691c:	e1a00004 	mov	r0, r4
  446920:	e5951160 	ldr	r1, [r5, #352]
  446924:	eb0947ed 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  446928:	e1a00004 	mov	r0, r4
  44692c:	e8bd8070 	pop	{r4, r5, r6, pc}
  446930:	008e3488 	.word	0x008e3488
  446934:	008f0660 	.word	0x008f0660
  446938:	008e34bc 	.word	0x008e34bc
