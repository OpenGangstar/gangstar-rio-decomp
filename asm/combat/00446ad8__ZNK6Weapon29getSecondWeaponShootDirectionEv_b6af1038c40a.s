/* _ZNK6Weapon29getSecondWeaponShootDirectionEv
 * Weapon::getSecondWeaponShootDirection() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 355
 * Address: 0x00446ad8  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 355
 * Status: analysis listing
 */

00446ad8 <_ZNK6Weapon29getSecondWeaponShootDirectionEv>:
  446ad8:	e92d4010 	push	{r4, lr}
  446adc:	e591316c 	ldr	r3, [r1, #364]
  446ae0:	e1a04000 	mov	r4, r0
  446ae4:	e3530000 	cmp	r3, #0	; 0x0
  446ae8:	0a00000e 	beq	446b28 <_ZNK6Weapon29getSecondWeaponShootDirectionEv+0x50>
  446aec:	e1a00003 	mov	r0, r3
  446af0:	e5933000 	ldr	r3, [r3]
  446af4:	e1a0e00f 	mov	lr, pc
  446af8:	e593f050 	ldr	pc, [r3, #80]
  446afc:	edd06a06 	flds	s13, [r0, #24]
  446b00:	ed907a04 	flds	s14, [r0, #16]
  446b04:	edd07a05 	flds	s15, [r0, #20]
  446b08:	eef16a66 	fnegs	s13, s13
  446b0c:	e1a00004 	mov	r0, r4
  446b10:	eeb17a47 	fnegs	s14, s14
  446b14:	edc46a02 	fsts	s13, [r4, #8]
  446b18:	eef17a67 	fnegs	s15, s15
  446b1c:	ed847a00 	fsts	s14, [r4]
  446b20:	edc47a01 	fsts	s15, [r4, #4]
  446b24:	e8bd8010 	pop	{r4, pc}
  446b28:	ebffff83 	bl	44693c <_ZNK6Weapon20getSecondWeaponFrontEv>
  446b2c:	e1a00004 	mov	r0, r4
  446b30:	e8bd8010 	pop	{r4, pc}
