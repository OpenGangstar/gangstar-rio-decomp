/* _ZN15ShopItemManager16getCarRentalItemEi
 * ShopItemManager::getCarRentalItem(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9480
 * Address: 0x003e859c  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ShopItemManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 9480
 * Status: analysis listing
 */

003e859c <_ZN15ShopItemManager16getCarRentalItemEi>:
  3e859c:	e590303c 	ldr	r3, [r0, #60]
  3e85a0:	e5900040 	ldr	r0, [r0, #64]
  3e85a4:	ea000002 	b	3e85b4 <_ZN15ShopItemManager16getCarRentalItemEi+0x18>
  3e85a8:	e5132030 	ldr	r2, [r3, #-48]
  3e85ac:	e1510002 	cmp	r1, r2
  3e85b0:	0a000004 	beq	3e85c8 <_ZN15ShopItemManager16getCarRentalItemEi+0x2c>
  3e85b4:	e1500003 	cmp	r0, r3
  3e85b8:	e283303c 	add	r3, r3, #60	; 0x3c
  3e85bc:	1afffff9 	bne	3e85a8 <_ZN15ShopItemManager16getCarRentalItemEi+0xc>
  3e85c0:	e3a00000 	mov	r0, #0	; 0x0
  3e85c4:	e12fff1e 	bx	lr
  3e85c8:	e243003c 	sub	r0, r3, #60	; 0x3c
  3e85cc:	e12fff1e 	bx	lr
