/* _ZN15ShopItemManager12UnlockByNameEibP6Player
 * ShopItemManager::UnlockByName(int, bool, Player*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22718
 * Address: 0x003e8f98  Size: 0x6c
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ShopItemManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22718
 * Status: analysis listing
 */

003e8f98 <_ZN15ShopItemManager12UnlockByNameEibP6Player>:
  3e8f98:	e92d4070 	push	{r4, r5, r6, lr}
  3e8f9c:	e2534000 	subs	r4, r3, #0	; 0x0
  3e8fa0:	e1a06002 	mov	r6, r2
  3e8fa4:	0a00000e 	beq	3e8fe4 <_ZN15ShopItemManager12UnlockByNameEibP6Player+0x4c>
  3e8fa8:	ebfffc5f 	bl	3e812c <_ZN15ShopItemManager17getShopItemByNameEi>
  3e8fac:	e2505000 	subs	r5, r0, #0	; 0x0
  3e8fb0:	08bd8070 	popeq	{r4, r5, r6, pc}
  3e8fb4:	e1a01004 	mov	r1, r4
  3e8fb8:	e5953000 	ldr	r3, [r5]
  3e8fbc:	e1a0e00f 	mov	lr, pc
  3e8fc0:	e593f014 	ldr	pc, [r3, #20]
  3e8fc4:	e3560000 	cmp	r6, #0	; 0x0
  3e8fc8:	18bd8070 	popne	{r4, r5, r6, pc}
  3e8fcc:	e1a00005 	mov	r0, r5
  3e8fd0:	e1a01006 	mov	r1, r6
  3e8fd4:	e5953000 	ldr	r3, [r5]
  3e8fd8:	e1a0e00f 	mov	lr, pc
  3e8fdc:	e593f02c 	ldr	pc, [r3, #44]
  3e8fe0:	e8bd8070 	pop	{r4, r5, r6, pc}
  3e8fe4:	e59f3014 	ldr	r3, [pc, #20]	; 3e9000 <_ZN15ShopItemManager12UnlockByNameEibP6Player+0x68>
  3e8fe8:	e79f3003 	ldr	r3, [pc, r3]
  3e8fec:	e5934000 	ldr	r4, [r3]
  3e8ff0:	ebfffc4d 	bl	3e812c <_ZN15ShopItemManager17getShopItemByNameEi>
  3e8ff4:	e2505000 	subs	r5, r0, #0	; 0x0
  3e8ff8:	1affffed 	bne	3e8fb4 <_ZN15ShopItemManager12UnlockByNameEibP6Player+0x1c>
  3e8ffc:	e8bd8070 	pop	{r4, r5, r6, pc}
  3e9000:	00a9fc04 	.word	0x00a9fc04
