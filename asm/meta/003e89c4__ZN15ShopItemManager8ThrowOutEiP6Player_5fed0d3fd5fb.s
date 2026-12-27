/* _ZN15ShopItemManager8ThrowOutEiP6Player
 * ShopItemManager::ThrowOut(int, Player*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3073
 * Address: 0x003e89c4  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ShopItemManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 3073
 * Status: analysis listing
 */

003e89c4 <_ZN15ShopItemManager8ThrowOutEiP6Player>:
  3e89c4:	e92d4010 	push	{r4, lr}
  3e89c8:	e2524000 	subs	r4, r2, #0	; 0x0
  3e89cc:	0a000007 	beq	3e89f0 <_ZN15ShopItemManager8ThrowOutEiP6Player+0x2c>
  3e89d0:	ebfffdb7 	bl	3e80b4 <_ZN15ShopItemManager11getShopItemEi>
  3e89d4:	e2503000 	subs	r3, r0, #0	; 0x0
  3e89d8:	08bd8010 	popeq	{r4, pc}
  3e89dc:	e5933000 	ldr	r3, [r3]
  3e89e0:	e1a01004 	mov	r1, r4
  3e89e4:	e1a0e00f 	mov	lr, pc
  3e89e8:	e593f008 	ldr	pc, [r3, #8]
  3e89ec:	e8bd8010 	pop	{r4, pc}
  3e89f0:	e59f3014 	ldr	r3, [pc, #20]	; 3e8a0c <_ZN15ShopItemManager8ThrowOutEiP6Player+0x48>
  3e89f4:	e79f3003 	ldr	r3, [pc, r3]
  3e89f8:	e5934000 	ldr	r4, [r3]
  3e89fc:	ebfffdac 	bl	3e80b4 <_ZN15ShopItemManager11getShopItemEi>
  3e8a00:	e2503000 	subs	r3, r0, #0	; 0x0
  3e8a04:	1afffff4 	bne	3e89dc <_ZN15ShopItemManager8ThrowOutEiP6Player+0x18>
  3e8a08:	e8bd8010 	pop	{r4, pc}
  3e8a0c:	00aa01f8 	.word	0x00aa01f8
