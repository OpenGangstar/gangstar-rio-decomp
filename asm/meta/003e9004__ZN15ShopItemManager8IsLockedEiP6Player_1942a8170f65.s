/* _ZN15ShopItemManager8IsLockedEiP6Player
 * ShopItemManager::IsLocked(int, Player*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20859
 * Address: 0x003e9004  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ShopItemManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 20859
 * Status: analysis listing
 */

003e9004 <_ZN15ShopItemManager8IsLockedEiP6Player>:
  3e9004:	e92d4070 	push	{r4, r5, r6, lr}
  3e9008:	e2526000 	subs	r6, r2, #0	; 0x0
  3e900c:	e1a04001 	mov	r4, r1
  3e9010:	0a00000e 	beq	3e9050 <_ZN15ShopItemManager8IsLockedEiP6Player+0x4c>
  3e9014:	e1a01004 	mov	r1, r4
  3e9018:	ebfffc25 	bl	3e80b4 <_ZN15ShopItemManager11getShopItemEi>
  3e901c:	e2505000 	subs	r5, r0, #0	; 0x0
  3e9020:	0a000004 	beq	3e9038 <_ZN15ShopItemManager8IsLockedEiP6Player+0x34>
  3e9024:	e5953000 	ldr	r3, [r5]
  3e9028:	e1a01006 	mov	r1, r6
  3e902c:	e1a0e00f 	mov	lr, pc
  3e9030:	e593f00c 	ldr	pc, [r3, #12]
  3e9034:	e8bd8070 	pop	{r4, r5, r6, pc}
  3e9038:	e59f0020 	ldr	r0, [pc, #32]	; 3e9060 <_ZN15ShopItemManager8IsLockedEiP6Player+0x5c>
  3e903c:	e1a01004 	mov	r1, r4
  3e9040:	e08f0000 	add	r0, pc, r0
  3e9044:	eb146faf 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  3e9048:	e1a00005 	mov	r0, r5
  3e904c:	e8bd8070 	pop	{r4, r5, r6, pc}
  3e9050:	e59f300c 	ldr	r3, [pc, #12]	; 3e9064 <_ZN15ShopItemManager8IsLockedEiP6Player+0x60>
  3e9054:	e79f3003 	ldr	r3, [pc, r3]
  3e9058:	e5936000 	ldr	r6, [r3]
  3e905c:	eaffffec 	b	3e9014 <_ZN15ShopItemManager8IsLockedEiP6Player+0x10>
  3e9060:	00945224 	.word	0x00945224
  3e9064:	00a9fb98 	.word	0x00a9fb98
