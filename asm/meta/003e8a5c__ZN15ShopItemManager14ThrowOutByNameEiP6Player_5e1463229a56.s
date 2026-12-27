/* _ZN15ShopItemManager14ThrowOutByNameEiP6Player
 * ShopItemManager::ThrowOutByName(int, Player*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23901
 * Address: 0x003e8a5c  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ShopItemManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23901
 * Status: analysis listing
 */

003e8a5c <_ZN15ShopItemManager14ThrowOutByNameEiP6Player>:
  3e8a5c:	e92d4010 	push	{r4, lr}
  3e8a60:	e2524000 	subs	r4, r2, #0	; 0x0
  3e8a64:	0a000007 	beq	3e8a88 <_ZN15ShopItemManager14ThrowOutByNameEiP6Player+0x2c>
  3e8a68:	ebfffdaf 	bl	3e812c <_ZN15ShopItemManager17getShopItemByNameEi>
  3e8a6c:	e2503000 	subs	r3, r0, #0	; 0x0
  3e8a70:	08bd8010 	popeq	{r4, pc}
  3e8a74:	e5933000 	ldr	r3, [r3]
  3e8a78:	e1a01004 	mov	r1, r4
  3e8a7c:	e1a0e00f 	mov	lr, pc
  3e8a80:	e593f008 	ldr	pc, [r3, #8]
  3e8a84:	e8bd8010 	pop	{r4, pc}
  3e8a88:	e59f3014 	ldr	r3, [pc, #20]	; 3e8aa4 <_ZN15ShopItemManager14ThrowOutByNameEiP6Player+0x48>
  3e8a8c:	e79f3003 	ldr	r3, [pc, r3]
  3e8a90:	e5934000 	ldr	r4, [r3]
  3e8a94:	ebfffda4 	bl	3e812c <_ZN15ShopItemManager17getShopItemByNameEi>
  3e8a98:	e2503000 	subs	r3, r0, #0	; 0x0
  3e8a9c:	1afffff4 	bne	3e8a74 <_ZN15ShopItemManager14ThrowOutByNameEiP6Player+0x18>
  3e8aa0:	e8bd8010 	pop	{r4, pc}
  3e8aa4:	00aa0160 	.word	0x00aa0160
