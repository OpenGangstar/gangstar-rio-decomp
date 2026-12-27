/* _ZN10CommonShopC2EN12ShopItemType4EnumEN11ShopManager10ShopIDTypeE
 * CommonShop::CommonShop(ShopItemType::Enum, ShopManager::ShopIDType)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27975
 * Address: 0x00630284  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:CommonShop
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 27975
 * Status: analysis listing
 */

00630284 <_ZN10CommonShopC2EN12ShopItemType4EnumEN11ShopManager10ShopIDTypeE>:
  630284:	e59f3020 	ldr	r3, [pc, #32]	; 6302ac <_ZN10CommonShopC2EN12ShopItemType4EnumEN11ShopManager10ShopIDTypeE+0x28>
  630288:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  63028c:	e59f401c 	ldr	r4, [pc, #28]	; 6302b0 <_ZN10CommonShopC2EN12ShopItemType4EnumEN11ShopManager10ShopIDTypeE+0x2c>
  630290:	e08f3003 	add	r3, pc, r3
  630294:	e9800006 	stmib	r0, {r1, r2}
  630298:	e7934004 	ldr	r4, [r3, r4]
  63029c:	e2844008 	add	r4, r4, #8	; 0x8
  6302a0:	e5804000 	str	r4, [r0]
  6302a4:	e8bd0010 	pop	{r4}
  6302a8:	e12fff1e 	bx	lr
  6302ac:	00855214 	.word	0x00855214
  6302b0:	000027f0 	.word	0x000027f0
