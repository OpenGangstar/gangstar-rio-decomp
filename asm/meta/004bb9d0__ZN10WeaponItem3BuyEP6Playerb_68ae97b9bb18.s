/* _ZN10WeaponItem3BuyEP6Playerb
 * WeaponItem::Buy(Player*, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25985
 * Address: 0x004bb9d0  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponItem
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25985
 * Status: analysis listing
 */

004bb9d0 <_ZN10WeaponItem3BuyEP6Playerb>:
  4bb9d0:	e3a03001 	mov	r3, #1	; 0x1
  4bb9d4:	e5c03010 	strb	r3, [r0, #16]
  4bb9d8:	e1a00003 	mov	r0, r3
  4bb9dc:	e12fff1e 	bx	lr
