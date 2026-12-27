/* _ZN10WeaponItem4LockEP6Player
 * WeaponItem::Lock(Player*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23381
 * Address: 0x004bb41c  Size: 0xc
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponItem
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23381
 * Status: analysis listing
 */

004bb41c <_ZN10WeaponItem4LockEP6Player>:
  4bb41c:	e3a03001 	mov	r3, #1	; 0x1
  4bb420:	e5c03011 	strb	r3, [r0, #17]
  4bb424:	e12fff1e 	bx	lr
