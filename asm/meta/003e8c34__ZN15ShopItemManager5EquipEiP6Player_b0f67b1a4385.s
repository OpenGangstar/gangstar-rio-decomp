/* _ZN15ShopItemManager5EquipEiP6Player
 * ShopItemManager::Equip(int, Player*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27165
 * Address: 0x003e8c34  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ShopItemManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 27165
 * Status: analysis listing
 */

003e8c34 <_ZN15ShopItemManager5EquipEiP6Player>:
  3e8c34:	e92d4010 	push	{r4, lr}
  3e8c38:	e2524000 	subs	r4, r2, #0	; 0x0
  3e8c3c:	0a000005 	beq	3e8c58 <_ZN15ShopItemManager5EquipEiP6Player+0x24>
  3e8c40:	ebfffd1b 	bl	3e80b4 <_ZN15ShopItemManager11getShopItemEi>
  3e8c44:	e1a01004 	mov	r1, r4
  3e8c48:	e5903000 	ldr	r3, [r0]
  3e8c4c:	e1a0e00f 	mov	lr, pc
  3e8c50:	e593f01c 	ldr	pc, [r3, #28]
  3e8c54:	e8bd8010 	pop	{r4, pc}
  3e8c58:	e59f3008 	ldr	r3, [pc, #8]	; 3e8c68 <_ZN15ShopItemManager5EquipEiP6Player+0x34>
  3e8c5c:	e79f3003 	ldr	r3, [pc, r3]
  3e8c60:	e5934000 	ldr	r4, [r3]
  3e8c64:	eafffff5 	b	3e8c40 <_ZN15ShopItemManager5EquipEiP6Player+0xc>
  3e8c68:	00a9ff90 	.word	0x00a9ff90
