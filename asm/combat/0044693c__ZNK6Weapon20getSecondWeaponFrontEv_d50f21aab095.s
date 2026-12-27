/* _ZNK6Weapon20getSecondWeaponFrontEv
 * Weapon::getSecondWeaponFront() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27212
 * Address: 0x0044693c  Size: 0x88
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 27212
 * Status: analysis listing
 */

0044693c <_ZNK6Weapon20getSecondWeaponFrontEv>:
  44693c:	e92d4070 	push	{r4, r5, r6, lr}
  446940:	e5913160 	ldr	r3, [r1, #352]
  446944:	e1a05001 	mov	r5, r1
  446948:	e1a04000 	mov	r4, r0
  44694c:	e3530000 	cmp	r3, #0	; 0x0
  446950:	0a00000e 	beq	446990 <_ZNK6Weapon20getSecondWeaponFrontEv+0x54>
  446954:	e1a00003 	mov	r0, r3
  446958:	e5933000 	ldr	r3, [r3]
  44695c:	e1a0e00f 	mov	lr, pc
  446960:	e593f050 	ldr	pc, [r3, #80]
  446964:	edd06a06 	flds	s13, [r0, #24]
  446968:	ed907a04 	flds	s14, [r0, #16]
  44696c:	edd07a05 	flds	s15, [r0, #20]
  446970:	eef16a66 	fnegs	s13, s13
  446974:	e1a00004 	mov	r0, r4
  446978:	eeb17a47 	fnegs	s14, s14
  44697c:	edc46a02 	fsts	s13, [r4, #8]
  446980:	eef17a67 	fnegs	s15, s15
  446984:	ed847a00 	fsts	s14, [r4]
  446988:	edc47a01 	fsts	s15, [r4, #4]
  44698c:	e8bd8070 	pop	{r4, r5, r6, pc}
  446990:	e59f0020 	ldr	r0, [pc, #32]	; 4469b8 <_ZNK6Weapon20getSecondWeaponFrontEv+0x7c>
  446994:	e3a010a6 	mov	r1, #166	; 0xa6
  446998:	e59f201c 	ldr	r2, [pc, #28]	; 4469bc <_ZNK6Weapon20getSecondWeaponFrontEv+0x80>
  44699c:	e59f301c 	ldr	r3, [pc, #28]	; 4469c0 <_ZNK6Weapon20getSecondWeaponFrontEv+0x84>
  4469a0:	e08f0000 	add	r0, pc, r0
  4469a4:	e08f2002 	add	r2, pc, r2
  4469a8:	e08f3003 	add	r3, pc, r3
  4469ac:	ebfcaa73 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4469b0:	e5953160 	ldr	r3, [r5, #352]
  4469b4:	eaffffe6 	b	446954 <_ZNK6Weapon20getSecondWeaponFrontEv+0x18>
  4469b8:	008e33f4 	.word	0x008e33f4
  4469bc:	008f05cc 	.word	0x008f05cc
  4469c0:	008e3428 	.word	0x008e3428
