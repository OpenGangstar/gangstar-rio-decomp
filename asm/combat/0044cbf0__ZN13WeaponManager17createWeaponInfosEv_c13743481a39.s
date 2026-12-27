/* _ZN13WeaponManager17createWeaponInfosEv
 * WeaponManager::createWeaponInfos()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58
 * Address: 0x0044cbf0  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponManager; source candidate from embedded path
 * Source file candidate: WeaponManager.cpp
 * Section: .text
 * Alias symbol indices: 58
 * Status: analysis listing
 */

0044cbf0 <_ZN13WeaponManager17createWeaponInfosEv>:
  44cbf0:	e59f1024 	ldr	r1, [pc, #36]	; 44cc1c <_ZN13WeaponManager17createWeaponInfosEv+0x2c>
  44cbf4:	e300233f 	movw	r2, #831	; 0x33f
  44cbf8:	e92d4010 	push	{r4, lr}
  44cbfc:	e3a03001 	mov	r3, #1	; 0x1
  44cc00:	e08f1001 	add	r1, pc, r1
  44cc04:	e3a00f4d 	mov	r0, #308	; 0x134
  44cc08:	ebfcfda7 	bl	38c2ac <_Z11CustomAllocjPKcii>
  44cc0c:	e1a04000 	mov	r4, r0
  44cc10:	ebfff8b3 	bl	44aee4 <_ZN11WeaponInfosC1Ev>
  44cc14:	e1a00004 	mov	r0, r4
  44cc18:	e8bd8010 	pop	{r4, pc}
  44cc1c:	008ea044 	.word	0x008ea044
