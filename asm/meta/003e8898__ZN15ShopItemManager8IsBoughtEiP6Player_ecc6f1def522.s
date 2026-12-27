/* _ZN15ShopItemManager8IsBoughtEiP6Player
 * ShopItemManager::IsBought(int, Player*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3225
 * Address: 0x003e8898  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ShopItemManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 3225
 * Status: analysis listing
 */

003e8898 <_ZN15ShopItemManager8IsBoughtEiP6Player>:
  3e8898:	e92d4070 	push	{r4, r5, r6, lr}
  3e889c:	e2526000 	subs	r6, r2, #0	; 0x0
  3e88a0:	e1a04001 	mov	r4, r1
  3e88a4:	0a00000e 	beq	3e88e4 <_ZN15ShopItemManager8IsBoughtEiP6Player+0x4c>
  3e88a8:	e1a01004 	mov	r1, r4
  3e88ac:	ebfffe00 	bl	3e80b4 <_ZN15ShopItemManager11getShopItemEi>
  3e88b0:	e2505000 	subs	r5, r0, #0	; 0x0
  3e88b4:	0a000004 	beq	3e88cc <_ZN15ShopItemManager8IsBoughtEiP6Player+0x34>
  3e88b8:	e5953000 	ldr	r3, [r5]
  3e88bc:	e1a01006 	mov	r1, r6
  3e88c0:	e1a0e00f 	mov	lr, pc
  3e88c4:	e593f000 	ldr	pc, [r3]
  3e88c8:	e8bd8070 	pop	{r4, r5, r6, pc}
  3e88cc:	e59f0020 	ldr	r0, [pc, #32]	; 3e88f4 <_ZN15ShopItemManager8IsBoughtEiP6Player+0x5c>
  3e88d0:	e1a01004 	mov	r1, r4
  3e88d4:	e08f0000 	add	r0, pc, r0
  3e88d8:	eb14718a 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  3e88dc:	e1a00005 	mov	r0, r5
  3e88e0:	e8bd8070 	pop	{r4, r5, r6, pc}
  3e88e4:	e59f300c 	ldr	r3, [pc, #12]	; 3e88f8 <_ZN15ShopItemManager8IsBoughtEiP6Player+0x60>
  3e88e8:	e79f3003 	ldr	r3, [pc, r3]
  3e88ec:	e5936000 	ldr	r6, [r3]
  3e88f0:	eaffffec 	b	3e88a8 <_ZN15ShopItemManager8IsBoughtEiP6Player+0x10>
  3e88f4:	009458d8 	.word	0x009458d8
  3e88f8:	00aa0304 	.word	0x00aa0304
