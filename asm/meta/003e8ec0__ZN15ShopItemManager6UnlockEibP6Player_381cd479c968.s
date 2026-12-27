/* _ZN15ShopItemManager6UnlockEibP6Player
 * ShopItemManager::Unlock(int, bool, Player*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17462
 * Address: 0x003e8ec0  Size: 0x6c
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ShopItemManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 17462
 * Status: analysis listing
 */

003e8ec0 <_ZN15ShopItemManager6UnlockEibP6Player>:
  3e8ec0:	e92d4070 	push	{r4, r5, r6, lr}
  3e8ec4:	e2534000 	subs	r4, r3, #0	; 0x0
  3e8ec8:	e1a06002 	mov	r6, r2
  3e8ecc:	0a00000e 	beq	3e8f0c <_ZN15ShopItemManager6UnlockEibP6Player+0x4c>
  3e8ed0:	ebfffc77 	bl	3e80b4 <_ZN15ShopItemManager11getShopItemEi>
  3e8ed4:	e2505000 	subs	r5, r0, #0	; 0x0
  3e8ed8:	08bd8070 	popeq	{r4, r5, r6, pc}
  3e8edc:	e1a01004 	mov	r1, r4
  3e8ee0:	e5953000 	ldr	r3, [r5]
  3e8ee4:	e1a0e00f 	mov	lr, pc
  3e8ee8:	e593f014 	ldr	pc, [r3, #20]
  3e8eec:	e3560000 	cmp	r6, #0	; 0x0
  3e8ef0:	18bd8070 	popne	{r4, r5, r6, pc}
  3e8ef4:	e1a00005 	mov	r0, r5
  3e8ef8:	e1a01006 	mov	r1, r6
  3e8efc:	e5953000 	ldr	r3, [r5]
  3e8f00:	e1a0e00f 	mov	lr, pc
  3e8f04:	e593f02c 	ldr	pc, [r3, #44]
  3e8f08:	e8bd8070 	pop	{r4, r5, r6, pc}
  3e8f0c:	e59f3014 	ldr	r3, [pc, #20]	; 3e8f28 <_ZN15ShopItemManager6UnlockEibP6Player+0x68>
  3e8f10:	e79f3003 	ldr	r3, [pc, r3]
  3e8f14:	e5934000 	ldr	r4, [r3]
  3e8f18:	ebfffc65 	bl	3e80b4 <_ZN15ShopItemManager11getShopItemEi>
  3e8f1c:	e2505000 	subs	r5, r0, #0	; 0x0
  3e8f20:	1affffed 	bne	3e8edc <_ZN15ShopItemManager6UnlockEibP6Player+0x1c>
  3e8f24:	e8bd8070 	pop	{r4, r5, r6, pc}
  3e8f28:	00a9fcdc 	.word	0x00a9fcdc
