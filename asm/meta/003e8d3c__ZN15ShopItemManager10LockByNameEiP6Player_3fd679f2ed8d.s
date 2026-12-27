/* _ZN15ShopItemManager10LockByNameEiP6Player
 * ShopItemManager::LockByName(int, Player*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17494
 * Address: 0x003e8d3c  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ShopItemManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 17494
 * Status: analysis listing
 */

003e8d3c <_ZN15ShopItemManager10LockByNameEiP6Player>:
  3e8d3c:	e92d4010 	push	{r4, lr}
  3e8d40:	e2524000 	subs	r4, r2, #0	; 0x0
  3e8d44:	0a000007 	beq	3e8d68 <_ZN15ShopItemManager10LockByNameEiP6Player+0x2c>
  3e8d48:	ebfffcf7 	bl	3e812c <_ZN15ShopItemManager17getShopItemByNameEi>
  3e8d4c:	e2503000 	subs	r3, r0, #0	; 0x0
  3e8d50:	08bd8010 	popeq	{r4, pc}
  3e8d54:	e5933000 	ldr	r3, [r3]
  3e8d58:	e1a01004 	mov	r1, r4
  3e8d5c:	e1a0e00f 	mov	lr, pc
  3e8d60:	e593f010 	ldr	pc, [r3, #16]
  3e8d64:	e8bd8010 	pop	{r4, pc}
  3e8d68:	e59f3014 	ldr	r3, [pc, #20]	; 3e8d84 <_ZN15ShopItemManager10LockByNameEiP6Player+0x48>
  3e8d6c:	e79f3003 	ldr	r3, [pc, r3]
  3e8d70:	e5934000 	ldr	r4, [r3]
  3e8d74:	ebfffcec 	bl	3e812c <_ZN15ShopItemManager17getShopItemByNameEi>
  3e8d78:	e2503000 	subs	r3, r0, #0	; 0x0
  3e8d7c:	1afffff4 	bne	3e8d54 <_ZN15ShopItemManager10LockByNameEiP6Player+0x18>
  3e8d80:	e8bd8010 	pop	{r4, pc}
  3e8d84:	00a9fe80 	.word	0x00a9fe80
