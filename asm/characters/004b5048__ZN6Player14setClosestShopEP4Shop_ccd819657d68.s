/* _ZN6Player14setClosestShopEP4Shop
 * Player::setClosestShop(Shop*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18605
 * Address: 0x004b5048  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 18605
 * Status: analysis listing
 */

004b5048 <_ZN6Player14setClosestShopEP4Shop>:
  4b5048:	e92d4070 	push	{r4, r5, r6, lr}
  4b504c:	e1a04000 	mov	r4, r0
  4b5050:	e5900b90 	ldr	r0, [r0, #2960]
  4b5054:	e1a05001 	mov	r5, r1
  4b5058:	e3500000 	cmp	r0, #0	; 0x0
  4b505c:	0a000003 	beq	4b5070 <_ZN6Player14setClosestShopEP4Shop+0x28>
  4b5060:	e1500001 	cmp	r0, r1
  4b5064:	0a000001 	beq	4b5070 <_ZN6Player14setClosestShopEP4Shop+0x28>
  4b5068:	e3a01000 	mov	r1, #0	; 0x0
  4b506c:	eb05eb1c 	bl	62fce4 <_ZN4Shop7triggerEb>
  4b5070:	e5845b90 	str	r5, [r4, #2960]
  4b5074:	e8bd8070 	pop	{r4, r5, r6, pc}
