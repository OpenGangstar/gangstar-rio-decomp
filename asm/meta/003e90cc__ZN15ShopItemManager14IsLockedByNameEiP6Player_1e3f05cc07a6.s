/* _ZN15ShopItemManager14IsLockedByNameEiP6Player
 * ShopItemManager::IsLockedByName(int, Player*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18776
 * Address: 0x003e90cc  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ShopItemManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 18776
 * Status: analysis listing
 */

003e90cc <_ZN15ShopItemManager14IsLockedByNameEiP6Player>:
  3e90cc:	e92d4070 	push	{r4, r5, r6, lr}
  3e90d0:	e2526000 	subs	r6, r2, #0	; 0x0
  3e90d4:	e1a04001 	mov	r4, r1
  3e90d8:	0a00000e 	beq	3e9118 <_ZN15ShopItemManager14IsLockedByNameEiP6Player+0x4c>
  3e90dc:	e1a01004 	mov	r1, r4
  3e90e0:	ebfffc11 	bl	3e812c <_ZN15ShopItemManager17getShopItemByNameEi>
  3e90e4:	e2505000 	subs	r5, r0, #0	; 0x0
  3e90e8:	0a000004 	beq	3e9100 <_ZN15ShopItemManager14IsLockedByNameEiP6Player+0x34>
  3e90ec:	e5953000 	ldr	r3, [r5]
  3e90f0:	e1a01006 	mov	r1, r6
  3e90f4:	e1a0e00f 	mov	lr, pc
  3e90f8:	e593f00c 	ldr	pc, [r3, #12]
  3e90fc:	e8bd8070 	pop	{r4, r5, r6, pc}
  3e9100:	e59f0020 	ldr	r0, [pc, #32]	; 3e9128 <_ZN15ShopItemManager14IsLockedByNameEiP6Player+0x5c>
  3e9104:	e1a01004 	mov	r1, r4
  3e9108:	e08f0000 	add	r0, pc, r0
  3e910c:	eb146f7d 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  3e9110:	e1a00005 	mov	r0, r5
  3e9114:	e8bd8070 	pop	{r4, r5, r6, pc}
  3e9118:	e59f300c 	ldr	r3, [pc, #12]	; 3e912c <_ZN15ShopItemManager14IsLockedByNameEiP6Player+0x60>
  3e911c:	e79f3003 	ldr	r3, [pc, r3]
  3e9120:	e5936000 	ldr	r6, [r3]
  3e9124:	eaffffec 	b	3e90dc <_ZN15ShopItemManager14IsLockedByNameEiP6Player+0x10>
  3e9128:	0094515c 	.word	0x0094515c
  3e912c:	00a9fad0 	.word	0x00a9fad0
