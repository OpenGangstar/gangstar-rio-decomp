/* _ZN16GSWeaponShopMenu17clearSelectedItemEv
 * GSWeaponShopMenu::clearSelectedItem()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1806
 * Address: 0x003c8df8  Size: 0x8c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSWeaponShopMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 1806
 * Status: analysis listing
 */

003c8df8 <_ZN16GSWeaponShopMenu17clearSelectedItemEv>:
  3c8df8:	e92d4010 	push	{r4, lr}
  3c8dfc:	e5903004 	ldr	r3, [r0, #4]
  3c8e00:	e24dd010 	sub	sp, sp, #16	; 0x10
  3c8e04:	e1a04000 	mov	r4, r0
  3c8e08:	e3530000 	cmp	r3, #0	; 0x0
  3c8e0c:	0a000019 	beq	3c8e78 <_ZN16GSWeaponShopMenu17clearSelectedItemEv+0x80>
  3c8e10:	e5933024 	ldr	r3, [r3, #36]
  3c8e14:	e1a00003 	mov	r0, r3
  3c8e18:	e5933000 	ldr	r3, [r3]
  3c8e1c:	e1a0e00f 	mov	lr, pc
  3c8e20:	e593f07c 	ldr	pc, [r3, #124]
  3c8e24:	e5943004 	ldr	r3, [r4, #4]
  3c8e28:	eeba7a04 	fconsts	s14, #164
  3c8e2c:	eddf7a13 	flds	s15, [pc, #76]
  3c8e30:	e28d1004 	add	r1, sp, #4	; 0x4
  3c8e34:	e5932008 	ldr	r2, [r3, #8]
  3c8e38:	e3822b02 	orr	r2, r2, #2048	; 0x800
  3c8e3c:	e5832008 	str	r2, [r3, #8]
  3c8e40:	e5943004 	ldr	r3, [r4, #4]
  3c8e44:	e1a00003 	mov	r0, r3
  3c8e48:	e5933000 	ldr	r3, [r3]
  3c8e4c:	e593307c 	ldr	r3, [r3, #124]
  3c8e50:	edcd7a02 	fsts	s15, [sp, #8]
  3c8e54:	ed8d7a03 	fsts	s14, [sp, #12]
  3c8e58:	edcd7a01 	fsts	s15, [sp, #4]
  3c8e5c:	e12fff33 	blx	r3
  3c8e60:	e5943004 	ldr	r3, [r4, #4]
  3c8e64:	e5932008 	ldr	r2, [r3, #8]
  3c8e68:	e3822a01 	orr	r2, r2, #4096	; 0x1000
  3c8e6c:	e5832008 	str	r2, [r3, #8]
  3c8e70:	e3a03000 	mov	r3, #0	; 0x0
  3c8e74:	e5843004 	str	r3, [r4, #4]
  3c8e78:	e28dd010 	add	sp, sp, #16	; 0x10
  3c8e7c:	e8bd8010 	pop	{r4, pc}
  3c8e80:	00000000 	.word	0x00000000
