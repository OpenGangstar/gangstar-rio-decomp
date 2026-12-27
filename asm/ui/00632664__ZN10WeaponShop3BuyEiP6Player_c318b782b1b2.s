/* _ZN10WeaponShop3BuyEiP6Player
 * WeaponShop::Buy(int, Player*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19826
 * Address: 0x00632664  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponShop
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19826
 * Status: analysis listing
 */

00632664 <_ZN10WeaponShop3BuyEiP6Player>:
  632664:	e92d0030 	push	{r4, r5}
  632668:	e5905010 	ldr	r5, [r0, #16]
  63266c:	e590c00c 	ldr	ip, [r0, #12]
  632670:	ea000003 	b	632684 <_ZN10WeaponShop3BuyEiP6Player+0x20>
  632674:	e49c3004 	ldr	r3, [ip], #4
  632678:	e593400c 	ldr	r4, [r3, #12]
  63267c:	e1510004 	cmp	r1, r4
  632680:	0a00000b 	beq	6326b4 <_ZN10WeaponShop3BuyEiP6Player+0x50>
  632684:	e155000c 	cmp	r5, ip
  632688:	1afffff9 	bne	632674 <_ZN10WeaponShop3BuyEiP6Player+0x10>
  63268c:	e590501c 	ldr	r5, [r0, #28]
  632690:	e590c018 	ldr	ip, [r0, #24]
  632694:	ea000003 	b	6326a8 <_ZN10WeaponShop3BuyEiP6Player+0x44>
  632698:	e49c3004 	ldr	r3, [ip], #4
  63269c:	e593400c 	ldr	r4, [r3, #12]
  6326a0:	e1510004 	cmp	r1, r4
  6326a4:	0a000002 	beq	6326b4 <_ZN10WeaponShop3BuyEiP6Player+0x50>
  6326a8:	e155000c 	cmp	r5, ip
  6326ac:	1afffff9 	bne	632698 <_ZN10WeaponShop3BuyEiP6Player+0x34>
  6326b0:	e3a03000 	mov	r3, #0	; 0x0
  6326b4:	e1a01003 	mov	r1, r3
  6326b8:	e8bd0030 	pop	{r4, r5}
  6326bc:	ea000047 	b	6327e0 <_ZN10WeaponShop4_BuyEP10WeaponItemP6Player>
