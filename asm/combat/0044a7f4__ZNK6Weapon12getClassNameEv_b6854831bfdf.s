/* _ZNK6Weapon12getClassNameEv
 * Weapon::getClassName() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28966
 * Address: 0x0044a7f4  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28966
 * Status: analysis listing
 */

0044a7f4 <_ZNK6Weapon12getClassNameEv>:
  44a7f4:	e92d4010 	push	{r4, lr}
  44a7f8:	ebfffd49 	bl	449d24 <_ZNK6Weapon14getWeaponClassEv>
  44a7fc:	e8bd4010 	pop	{r4, lr}
  44a800:	eaffffd6 	b	44a760 <_ZN6Weapon12getClassNameEi>
