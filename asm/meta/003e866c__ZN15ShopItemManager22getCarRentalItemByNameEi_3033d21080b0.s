/* _ZN15ShopItemManager22getCarRentalItemByNameEi
 * ShopItemManager::getCarRentalItemByName(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21407
 * Address: 0x003e866c  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ShopItemManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 21407
 * Status: analysis listing
 */

003e866c <_ZN15ShopItemManager22getCarRentalItemByNameEi>:
  3e866c:	e590303c 	ldr	r3, [r0, #60]
  3e8670:	e5900040 	ldr	r0, [r0, #64]
  3e8674:	ea000002 	b	3e8684 <_ZN15ShopItemManager22getCarRentalItemByNameEi+0x18>
  3e8678:	e5132038 	ldr	r2, [r3, #-56]
  3e867c:	e1510002 	cmp	r1, r2
  3e8680:	0a000004 	beq	3e8698 <_ZN15ShopItemManager22getCarRentalItemByNameEi+0x2c>
  3e8684:	e1500003 	cmp	r0, r3
  3e8688:	e283303c 	add	r3, r3, #60	; 0x3c
  3e868c:	1afffff9 	bne	3e8678 <_ZN15ShopItemManager22getCarRentalItemByNameEi+0xc>
  3e8690:	e3a00000 	mov	r0, #0	; 0x0
  3e8694:	e12fff1e 	bx	lr
  3e8698:	e243003c 	sub	r0, r3, #60	; 0x3c
  3e869c:	e12fff1e 	bx	lr
