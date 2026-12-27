/* _ZNK6Weapon23getWeaponShootDirectionEv
 * Weapon::getWeaponShootDirection() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23758
 * Address: 0x00446a40  Size: 0x98
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23758
 * Status: analysis listing
 */

00446a40 <_ZNK6Weapon23getWeaponShootDirectionEv>:
  446a40:	e92d4070 	push	{r4, r5, r6, lr}
  446a44:	e5913174 	ldr	r3, [r1, #372]
  446a48:	e1a05001 	mov	r5, r1
  446a4c:	e1a04000 	mov	r4, r0
  446a50:	e3530000 	cmp	r3, #0	; 0x0
  446a54:	0a00000e 	beq	446a94 <_ZNK6Weapon23getWeaponShootDirectionEv+0x54>
  446a58:	e1a00003 	mov	r0, r3
  446a5c:	e5933000 	ldr	r3, [r3]
  446a60:	e1a0e00f 	mov	lr, pc
  446a64:	e593f050 	ldr	pc, [r3, #80]
  446a68:	edd06a06 	flds	s13, [r0, #24]
  446a6c:	ed907a04 	flds	s14, [r0, #16]
  446a70:	edd07a05 	flds	s15, [r0, #20]
  446a74:	eef16a66 	fnegs	s13, s13
  446a78:	eeb17a47 	fnegs	s14, s14
  446a7c:	edc46a02 	fsts	s13, [r4, #8]
  446a80:	eef17a67 	fnegs	s15, s15
  446a84:	ed847a00 	fsts	s14, [r4]
  446a88:	edc47a01 	fsts	s15, [r4, #4]
  446a8c:	e1a00004 	mov	r0, r4
  446a90:	e8bd8070 	pop	{r4, r5, r6, pc}
  446a94:	e1a00001 	mov	r0, r1
  446a98:	eb000c9f 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  446a9c:	e3500023 	cmp	r0, #35	; 0x23
  446aa0:	0a000008 	beq	446ac8 <_ZNK6Weapon23getWeaponShootDirectionEv+0x88>
  446aa4:	e5953168 	ldr	r3, [r5, #360]
  446aa8:	e3530000 	cmp	r3, #0	; 0x0
  446aac:	1affffe9 	bne	446a58 <_ZNK6Weapon23getWeaponShootDirectionEv+0x18>
  446ab0:	e1a01005 	mov	r1, r5
  446ab4:	e5953000 	ldr	r3, [r5]
  446ab8:	e1a00004 	mov	r0, r4
  446abc:	e1a0e00f 	mov	lr, pc
  446ac0:	e593f078 	ldr	pc, [r3, #120]
  446ac4:	eafffff0 	b	446a8c <_ZNK6Weapon23getWeaponShootDirectionEv+0x4c>
  446ac8:	e2850e17 	add	r0, r5, #368	; 0x170
  446acc:	ebfeb869 	bl	3f4c78 <_ZNK5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEptEv>
  446ad0:	e5903000 	ldr	r3, [r0]
  446ad4:	eaffffe1 	b	446a60 <_ZNK6Weapon23getWeaponShootDirectionEv+0x20>
