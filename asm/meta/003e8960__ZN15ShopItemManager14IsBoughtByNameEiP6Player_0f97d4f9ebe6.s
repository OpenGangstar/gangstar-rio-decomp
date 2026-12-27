/* _ZN15ShopItemManager14IsBoughtByNameEiP6Player
 * ShopItemManager::IsBoughtByName(int, Player*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30391
 * Address: 0x003e8960  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ShopItemManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 30391
 * Status: analysis listing
 */

003e8960 <_ZN15ShopItemManager14IsBoughtByNameEiP6Player>:
  3e8960:	e92d4070 	push	{r4, r5, r6, lr}
  3e8964:	e2526000 	subs	r6, r2, #0	; 0x0
  3e8968:	e1a04001 	mov	r4, r1
  3e896c:	0a00000e 	beq	3e89ac <_ZN15ShopItemManager14IsBoughtByNameEiP6Player+0x4c>
  3e8970:	e1a01004 	mov	r1, r4
  3e8974:	ebfffdec 	bl	3e812c <_ZN15ShopItemManager17getShopItemByNameEi>
  3e8978:	e2505000 	subs	r5, r0, #0	; 0x0
  3e897c:	0a000004 	beq	3e8994 <_ZN15ShopItemManager14IsBoughtByNameEiP6Player+0x34>
  3e8980:	e5953000 	ldr	r3, [r5]
  3e8984:	e1a01006 	mov	r1, r6
  3e8988:	e1a0e00f 	mov	lr, pc
  3e898c:	e593f000 	ldr	pc, [r3]
  3e8990:	e8bd8070 	pop	{r4, r5, r6, pc}
  3e8994:	e59f0020 	ldr	r0, [pc, #32]	; 3e89bc <_ZN15ShopItemManager14IsBoughtByNameEiP6Player+0x5c>
  3e8998:	e1a01004 	mov	r1, r4
  3e899c:	e08f0000 	add	r0, pc, r0
  3e89a0:	eb147158 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  3e89a4:	e1a00005 	mov	r0, r5
  3e89a8:	e8bd8070 	pop	{r4, r5, r6, pc}
  3e89ac:	e59f300c 	ldr	r3, [pc, #12]	; 3e89c0 <_ZN15ShopItemManager14IsBoughtByNameEiP6Player+0x60>
  3e89b0:	e79f3003 	ldr	r3, [pc, r3]
  3e89b4:	e5936000 	ldr	r6, [r3]
  3e89b8:	eaffffec 	b	3e8970 <_ZN15ShopItemManager14IsBoughtByNameEiP6Player+0x10>
  3e89bc:	00945888 	.word	0x00945888
  3e89c0:	00aa023c 	.word	0x00aa023c
