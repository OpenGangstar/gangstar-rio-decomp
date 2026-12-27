/* _ZN15ShopItemManager4LockEiP6Player
 * ShopItemManager::Lock(int, Player*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21526
 * Address: 0x003e8ca4  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ShopItemManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 21526
 * Status: analysis listing
 */

003e8ca4 <_ZN15ShopItemManager4LockEiP6Player>:
  3e8ca4:	e92d4010 	push	{r4, lr}
  3e8ca8:	e2524000 	subs	r4, r2, #0	; 0x0
  3e8cac:	0a000007 	beq	3e8cd0 <_ZN15ShopItemManager4LockEiP6Player+0x2c>
  3e8cb0:	ebfffcff 	bl	3e80b4 <_ZN15ShopItemManager11getShopItemEi>
  3e8cb4:	e2503000 	subs	r3, r0, #0	; 0x0
  3e8cb8:	08bd8010 	popeq	{r4, pc}
  3e8cbc:	e5933000 	ldr	r3, [r3]
  3e8cc0:	e1a01004 	mov	r1, r4
  3e8cc4:	e1a0e00f 	mov	lr, pc
  3e8cc8:	e593f010 	ldr	pc, [r3, #16]
  3e8ccc:	e8bd8010 	pop	{r4, pc}
  3e8cd0:	e59f3014 	ldr	r3, [pc, #20]	; 3e8cec <_ZN15ShopItemManager4LockEiP6Player+0x48>
  3e8cd4:	e79f3003 	ldr	r3, [pc, r3]
  3e8cd8:	e5934000 	ldr	r4, [r3]
  3e8cdc:	ebfffcf4 	bl	3e80b4 <_ZN15ShopItemManager11getShopItemEi>
  3e8ce0:	e2503000 	subs	r3, r0, #0	; 0x0
  3e8ce4:	1afffff4 	bne	3e8cbc <_ZN15ShopItemManager4LockEiP6Player+0x18>
  3e8ce8:	e8bd8010 	pop	{r4, pc}
  3e8cec:	00a9ff18 	.word	0x00a9ff18
