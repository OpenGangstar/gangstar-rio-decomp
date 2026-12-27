/* _ZNK6Weapon11getTypeNameEv
 * Weapon::getTypeName() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29422
 * Address: 0x0044a750  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29422
 * Status: analysis listing
 */

0044a750 <_ZNK6Weapon11getTypeNameEv>:
  44a750:	e92d4010 	push	{r4, lr}
  44a754:	ebfffd70 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  44a758:	e8bd4010 	pop	{r4, lr}
  44a75c:	eaffff29 	b	44a408 <_ZN6Weapon11getTypeNameEi>
