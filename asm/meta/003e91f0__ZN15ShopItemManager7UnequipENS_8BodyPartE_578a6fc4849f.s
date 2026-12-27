/* _ZN15ShopItemManager7UnequipENS_8BodyPartE
 * ShopItemManager::Unequip(ShopItemManager::BodyPart)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31628
 * Address: 0x003e91f0  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ShopItemManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31628
 * Status: analysis listing
 */

003e91f0 <_ZN15ShopItemManager7UnequipENS_8BodyPartE>:
  3e91f0:	e3510003 	cmp	r1, #3	; 0x3
  3e91f4:	e92d4010 	push	{r4, lr}
  3e91f8:	18bd8010 	popne	{r4, pc}
  3e91fc:	e59f301c 	ldr	r3, [pc, #28]	; 3e9220 <_ZN15ShopItemManager7UnequipENS_8BodyPartE+0x30>
  3e9200:	e3a01001 	mov	r1, #1	; 0x1
  3e9204:	e79f3003 	ldr	r3, [pc, r3]
  3e9208:	e5933000 	ldr	r3, [r3]
  3e920c:	e1a00003 	mov	r0, r3
  3e9210:	e5933000 	ldr	r3, [r3]
  3e9214:	e1a0e00f 	mov	lr, pc
  3e9218:	e593f120 	ldr	pc, [r3, #288]
  3e921c:	e8bd8010 	pop	{r4, pc}
  3e9220:	00a9f9e8 	.word	0x00a9f9e8
