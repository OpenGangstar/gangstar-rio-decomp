/* _ZN16GSWeaponShopMenu14getWeaponStockEv
 * GSWeaponShopMenu::getWeaponStock()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3826
 * Address: 0x003c78f8  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSWeaponShopMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 3826
 * Status: analysis listing
 */

003c78f8 <_ZN16GSWeaponShopMenu14getWeaponStockEv>:
  3c78f8:	e92d4010 	push	{r4, lr}
  3c78fc:	e1a04000 	mov	r4, r0
  3c7900:	e5911018 	ldr	r1, [r1, #24]
  3c7904:	eb09af86 	bl	633724 <_ZN10WeaponShop14getWeaponStockEv>
  3c7908:	e1a00004 	mov	r0, r4
  3c790c:	e8bd8010 	pop	{r4, pc}
