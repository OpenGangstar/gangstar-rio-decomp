/* _ZN13WeaponManager14getWeaponClassEi
 * WeaponManager::getWeaponClass(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11426
 * Address: 0x0044d038  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponManager; source candidate from embedded path
 * Source file candidate: WeaponManager.cpp
 * Section: .text
 * Alias symbol indices: 11426
 * Status: analysis listing
 */

0044d038 <_ZN13WeaponManager14getWeaponClassEi>:
  44d038:	e59f3018 	ldr	r3, [pc, #24]	; 44d058 <_ZN13WeaponManager14getWeaponClassEi+0x20>
  44d03c:	e92d4010 	push	{r4, lr}
  44d040:	e79f3003 	ldr	r3, [pc, r3]
  44d044:	e5933000 	ldr	r3, [r3]
  44d048:	e5932700 	ldr	r2, [r3, #1792]
  44d04c:	ebfffc05 	bl	44c068 <_ZN13WeaponManager15getWeaponInListEiR11WeaponInfos>
  44d050:	e8bd4010 	pop	{r4, lr}
  44d054:	eafff332 	b	449d24 <_ZNK6Weapon14getWeaponClassEv>
  44d058:	00a3bbac 	.word	0x00a3bbac
