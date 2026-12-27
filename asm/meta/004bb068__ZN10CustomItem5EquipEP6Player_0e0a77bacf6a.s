/* _ZN10CustomItem5EquipEP6Player
 * CustomItem::Equip(Player*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28258
 * Address: 0x004bb068  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomItem
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28258
 * Status: analysis listing
 */

004bb068 <_ZN10CustomItem5EquipEP6Player>:
  4bb068:	e59f301c 	ldr	r3, [pc, #28]	; 4bb08c <_ZN10CustomItem5EquipEP6Player+0x24>
  4bb06c:	e79f3003 	ldr	r3, [pc, r3]
  4bb070:	e5d33000 	ldrb	r3, [r3]
  4bb074:	e3530000 	cmp	r3, #0	; 0x0
  4bb078:	0a000000 	beq	4bb080 <_ZN10CustomItem5EquipEP6Player+0x18>
  4bb07c:	ea000006 	b	4bb09c <_ZN10CustomItem13EquipFromShopEP6Player>
  4bb080:	e3a03001 	mov	r3, #1	; 0x1
  4bb084:	e5c03012 	strb	r3, [r0, #18]
  4bb088:	eaffff42 	b	4bad98 <_ZN10CustomItem15EquipSkinModuleEP6Player>
  4bb08c:	009ce284 	.word	0x009ce284
