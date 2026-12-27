/* _ZN15ShopItemManager3OldEiP6Player
 * ShopItemManager::Old(int, Player*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22876
 * Address: 0x003e929c  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ShopItemManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22876
 * Status: analysis listing
 */

003e929c <_ZN15ShopItemManager3OldEiP6Player>:
  3e929c:	e92d4010 	push	{r4, lr}
  3e92a0:	e2524000 	subs	r4, r2, #0	; 0x0
  3e92a4:	0a000005 	beq	3e92c0 <_ZN15ShopItemManager3OldEiP6Player+0x24>
  3e92a8:	ebfffb81 	bl	3e80b4 <_ZN15ShopItemManager11getShopItemEi>
  3e92ac:	e1a01004 	mov	r1, r4
  3e92b0:	e5903000 	ldr	r3, [r0]
  3e92b4:	e1a0e00f 	mov	lr, pc
  3e92b8:	e593f02c 	ldr	pc, [r3, #44]
  3e92bc:	e8bd8010 	pop	{r4, pc}
  3e92c0:	e59f3008 	ldr	r3, [pc, #8]	; 3e92d0 <_ZN15ShopItemManager3OldEiP6Player+0x34>
  3e92c4:	e79f3003 	ldr	r3, [pc, r3]
  3e92c8:	e5934000 	ldr	r4, [r3]
  3e92cc:	eafffff5 	b	3e92a8 <_ZN15ShopItemManager3OldEiP6Player+0xc>
  3e92d0:	00a9f928 	.word	0x00a9f928
