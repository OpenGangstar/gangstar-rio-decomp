/* _ZN13PlayerCustoms17UnEquipCustonListEN15ShopItemManager8BodyPartE
 * PlayerCustoms::UnEquipCustonList(ShopItemManager::BodyPart)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1918
 * Address: 0x005ec97c  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PlayerCustoms
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 1918
 * Status: analysis listing
 */

005ec97c <_ZN13PlayerCustoms17UnEquipCustonListEN15ShopItemManager8BodyPartE>:
  5ec97c:	e3510001 	cmp	r1, #1	; 0x1
  5ec980:	0a000009 	beq	5ec9ac <_ZN13PlayerCustoms17UnEquipCustonListEN15ShopItemManager8BodyPartE+0x30>
  5ec984:	e3510002 	cmp	r1, #2	; 0x2
  5ec988:	0a000004 	beq	5ec9a0 <_ZN13PlayerCustoms17UnEquipCustonListEN15ShopItemManager8BodyPartE+0x24>
  5ec98c:	e3510000 	cmp	r1, #0	; 0x0
  5ec990:	112fff1e 	bxne	lr
  5ec994:	e5901030 	ldr	r1, [r0, #48]
  5ec998:	e2811018 	add	r1, r1, #24	; 0x18
  5ec99c:	eafa6df6 	b	48817c <_ZN13PlayerCustoms17UnEquipCustomListERSt6vectorI10CustomItem13GameAllocatorIS1_EE>
  5ec9a0:	e5901030 	ldr	r1, [r0, #48]
  5ec9a4:	e2811030 	add	r1, r1, #48	; 0x30
  5ec9a8:	eafa6df3 	b	48817c <_ZN13PlayerCustoms17UnEquipCustomListERSt6vectorI10CustomItem13GameAllocatorIS1_EE>
  5ec9ac:	e5901030 	ldr	r1, [r0, #48]
  5ec9b0:	e2811024 	add	r1, r1, #36	; 0x24
  5ec9b4:	eafa6df0 	b	48817c <_ZN13PlayerCustoms17UnEquipCustomListERSt6vectorI10CustomItem13GameAllocatorIS1_EE>
