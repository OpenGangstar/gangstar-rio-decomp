/* _ZN15ShopItemManager11EquipByNameEiP6Player
 * ShopItemManager::EquipByName(int, Player*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4821
 * Address: 0x003e8c6c  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ShopItemManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4821
 * Status: analysis listing
 */

003e8c6c <_ZN15ShopItemManager11EquipByNameEiP6Player>:
  3e8c6c:	e92d4010 	push	{r4, lr}
  3e8c70:	e2524000 	subs	r4, r2, #0	; 0x0
  3e8c74:	0a000005 	beq	3e8c90 <_ZN15ShopItemManager11EquipByNameEiP6Player+0x24>
  3e8c78:	ebfffd2b 	bl	3e812c <_ZN15ShopItemManager17getShopItemByNameEi>
  3e8c7c:	e1a01004 	mov	r1, r4
  3e8c80:	e5903000 	ldr	r3, [r0]
  3e8c84:	e1a0e00f 	mov	lr, pc
  3e8c88:	e593f01c 	ldr	pc, [r3, #28]
  3e8c8c:	e8bd8010 	pop	{r4, pc}
  3e8c90:	e59f3008 	ldr	r3, [pc, #8]	; 3e8ca0 <_ZN15ShopItemManager11EquipByNameEiP6Player+0x34>
  3e8c94:	e79f3003 	ldr	r3, [pc, r3]
  3e8c98:	e5934000 	ldr	r4, [r3]
  3e8c9c:	eafffff5 	b	3e8c78 <_ZN15ShopItemManager11EquipByNameEiP6Player+0xc>
  3e8ca0:	00a9ff58 	.word	0x00a9ff58
