/* _ZN15ShopItemManager8ThrowOutERSt6vectorI10WeaponItem13GameAllocatorIS1_EEP6Player
 * ShopItemManager::ThrowOut(std::vector<WeaponItem, GameAllocator<WeaponItem> >&, Player*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22088
 * Address: 0x003e8b00  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ShopItemManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22088
 * Status: analysis listing
 */

003e8b00 <_ZN15ShopItemManager8ThrowOutERSt6vectorI10WeaponItem13GameAllocatorIS1_EEP6Player>:
  3e8b00:	e92d4070 	push	{r4, r5, r6, lr}
  3e8b04:	e2526000 	subs	r6, r2, #0	; 0x0
  3e8b08:	e1a05001 	mov	r5, r1
  3e8b0c:	0a00000c 	beq	3e8b44 <_ZN15ShopItemManager8ThrowOutERSt6vectorI10WeaponItem13GameAllocatorIS1_EEP6Player+0x44>
  3e8b10:	e5954000 	ldr	r4, [r5]
  3e8b14:	ea000002 	b	3e8b24 <_ZN15ShopItemManager8ThrowOutERSt6vectorI10WeaponItem13GameAllocatorIS1_EEP6Player+0x24>
  3e8b18:	e5143050 	ldr	r3, [r4, #-80]
  3e8b1c:	e1a0e00f 	mov	lr, pc
  3e8b20:	e593f008 	ldr	pc, [r3, #8]
  3e8b24:	e595c004 	ldr	ip, [r5, #4]
  3e8b28:	e1a03004 	mov	r3, r4
  3e8b2c:	e1a01006 	mov	r1, r6
  3e8b30:	e2844050 	add	r4, r4, #80	; 0x50
  3e8b34:	e15c0003 	cmp	ip, r3
  3e8b38:	e1a00003 	mov	r0, r3
  3e8b3c:	1afffff5 	bne	3e8b18 <_ZN15ShopItemManager8ThrowOutERSt6vectorI10WeaponItem13GameAllocatorIS1_EEP6Player+0x18>
  3e8b40:	e8bd8070 	pop	{r4, r5, r6, pc}
  3e8b44:	e59f3008 	ldr	r3, [pc, #8]	; 3e8b54 <_ZN15ShopItemManager8ThrowOutERSt6vectorI10WeaponItem13GameAllocatorIS1_EEP6Player+0x54>
  3e8b48:	e79f3003 	ldr	r3, [pc, r3]
  3e8b4c:	e5936000 	ldr	r6, [r3]
  3e8b50:	eaffffee 	b	3e8b10 <_ZN15ShopItemManager8ThrowOutERSt6vectorI10WeaponItem13GameAllocatorIS1_EEP6Player+0x10>
  3e8b54:	00aa00a4 	.word	0x00aa00a4
