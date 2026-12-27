/* _ZN13WeaponManager10lockWeaponEiR11WeaponInfos
 * WeaponManager::lockWeapon(int, WeaponInfos&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4410
 * Address: 0x0044b4a8  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponManager; source candidate from embedded path
 * Source file candidate: WeaponManager.cpp
 * Section: .text
 * Alias symbol indices: 4410
 * Status: analysis listing
 */

0044b4a8 <_ZN13WeaponManager10lockWeaponEiR11WeaponInfos>:
  44b4a8:	e92d4010 	push	{r4, lr}
  44b4ac:	eb0002ed 	bl	44c068 <_ZN13WeaponManager15getWeaponInListEiR11WeaponInfos>
  44b4b0:	e8bd4010 	pop	{r4, lr}
  44b4b4:	eafffac0 	b	449fbc <_ZN6Weapon4lockEv>
