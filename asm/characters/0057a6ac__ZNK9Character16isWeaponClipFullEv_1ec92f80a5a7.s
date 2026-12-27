/* _ZNK9Character16isWeaponClipFullEv
 * Character::isWeaponClipFull() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13306
 * Address: 0x0057a6ac  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 13306
 * Status: analysis listing
 */

0057a6ac <_ZNK9Character16isWeaponClipFullEv>:
  57a6ac:	e92d4010 	push	{r4, lr}
  57a6b0:	e5903000 	ldr	r3, [r0]
  57a6b4:	e1a04000 	mov	r4, r0
  57a6b8:	e1a0e00f 	mov	lr, pc
  57a6bc:	e593f164 	ldr	pc, [r3, #356]
  57a6c0:	e5941700 	ldr	r1, [r4, #1792]
  57a6c4:	e8bd4010 	pop	{r4, lr}
  57a6c8:	eafb3c9d 	b	449944 <_ZNK6Weapon10isClipFullEP11WeaponInfos>
