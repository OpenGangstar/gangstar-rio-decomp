/* _ZN15ShopItemManager9OldByNameEiP6Player
 * ShopItemManager::OldByName(int, Player*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3295
 * Address: 0x003e92d4  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ShopItemManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 3295
 * Status: analysis listing
 */

003e92d4 <_ZN15ShopItemManager9OldByNameEiP6Player>:
  3e92d4:	e92d4010 	push	{r4, lr}
  3e92d8:	e2524000 	subs	r4, r2, #0	; 0x0
  3e92dc:	0a000005 	beq	3e92f8 <_ZN15ShopItemManager9OldByNameEiP6Player+0x24>
  3e92e0:	ebfffb91 	bl	3e812c <_ZN15ShopItemManager17getShopItemByNameEi>
  3e92e4:	e1a01004 	mov	r1, r4
  3e92e8:	e5903000 	ldr	r3, [r0]
  3e92ec:	e1a0e00f 	mov	lr, pc
  3e92f0:	e593f02c 	ldr	pc, [r3, #44]
  3e92f4:	e8bd8010 	pop	{r4, pc}
  3e92f8:	e59f3008 	ldr	r3, [pc, #8]	; 3e9308 <_ZN15ShopItemManager9OldByNameEiP6Player+0x34>
  3e92fc:	e79f3003 	ldr	r3, [pc, r3]
  3e9300:	e5934000 	ldr	r4, [r3]
  3e9304:	eafffff5 	b	3e92e0 <_ZN15ShopItemManager9OldByNameEiP6Player+0xc>
  3e9308:	00a9f8f0 	.word	0x00a9f8f0
