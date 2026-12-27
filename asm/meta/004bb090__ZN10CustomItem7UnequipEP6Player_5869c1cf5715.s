/* _ZN10CustomItem7UnequipEP6Player
 * CustomItem::Unequip(Player*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14601
 * Address: 0x004bb090  Size: 0xc
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomItem
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14601
 * Status: analysis listing
 */

004bb090 <_ZN10CustomItem7UnequipEP6Player>:
  4bb090:	e3a02000 	mov	r2, #0	; 0x0
  4bb094:	e5c02012 	strb	r2, [r0, #18]
  4bb098:	eaffff71 	b	4bae64 <_ZN10CustomItem17UnEquipSkinModuleEP6Player>
