/* _ZN15ShopItemManager8ThrowOutERSt6vectorI10CustomItem13GameAllocatorIS1_EEP6Player
 * ShopItemManager::ThrowOut(std::vector<CustomItem, GameAllocator<CustomItem> >&, Player*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24295
 * Address: 0x003e8aa8  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ShopItemManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24295
 * Status: analysis listing
 */

003e8aa8 <_ZN15ShopItemManager8ThrowOutERSt6vectorI10CustomItem13GameAllocatorIS1_EEP6Player>:
  3e8aa8:	e92d4070 	push	{r4, r5, r6, lr}
  3e8aac:	e2526000 	subs	r6, r2, #0	; 0x0
  3e8ab0:	e1a05001 	mov	r5, r1
  3e8ab4:	0a00000c 	beq	3e8aec <_ZN15ShopItemManager8ThrowOutERSt6vectorI10CustomItem13GameAllocatorIS1_EEP6Player+0x44>
  3e8ab8:	e5954000 	ldr	r4, [r5]
  3e8abc:	ea000002 	b	3e8acc <_ZN15ShopItemManager8ThrowOutERSt6vectorI10CustomItem13GameAllocatorIS1_EEP6Player+0x24>
  3e8ac0:	e5143050 	ldr	r3, [r4, #-80]
  3e8ac4:	e1a0e00f 	mov	lr, pc
  3e8ac8:	e593f008 	ldr	pc, [r3, #8]
  3e8acc:	e595c004 	ldr	ip, [r5, #4]
  3e8ad0:	e1a03004 	mov	r3, r4
  3e8ad4:	e1a01006 	mov	r1, r6
  3e8ad8:	e2844050 	add	r4, r4, #80	; 0x50
  3e8adc:	e15c0003 	cmp	ip, r3
  3e8ae0:	e1a00003 	mov	r0, r3
  3e8ae4:	1afffff5 	bne	3e8ac0 <_ZN15ShopItemManager8ThrowOutERSt6vectorI10CustomItem13GameAllocatorIS1_EEP6Player+0x18>
  3e8ae8:	e8bd8070 	pop	{r4, r5, r6, pc}
  3e8aec:	e59f3008 	ldr	r3, [pc, #8]	; 3e8afc <_ZN15ShopItemManager8ThrowOutERSt6vectorI10CustomItem13GameAllocatorIS1_EEP6Player+0x54>
  3e8af0:	e79f3003 	ldr	r3, [pc, r3]
  3e8af4:	e5936000 	ldr	r6, [r3]
  3e8af8:	eaffffee 	b	3e8ab8 <_ZN15ShopItemManager8ThrowOutERSt6vectorI10CustomItem13GameAllocatorIS1_EEP6Player+0x10>
  3e8afc:	00aa00fc 	.word	0x00aa00fc
