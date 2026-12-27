/* _ZNK8SaveGame16BlockWeaponEquip4SizeEv
 * SaveGame::BlockWeaponEquip::Size() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5105
 * Address: 0x0045cafc  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:SaveGame
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 5105
 * Status: analysis listing
 */

0045cafc <_ZNK8SaveGame16BlockWeaponEquip4SizeEv>:
  45cafc:	e92d4010 	push	{r4, lr}
  45cb00:	ebffd4f2 	bl	451ed0 <_ZNK11Persistence5Block4SizeEv>
  45cb04:	e2800006 	add	r0, r0, #6	; 0x6
  45cb08:	e8bd8010 	pop	{r4, pc}
