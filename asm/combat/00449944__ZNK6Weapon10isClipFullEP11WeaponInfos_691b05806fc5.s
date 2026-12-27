/* _ZNK6Weapon10isClipFullEP11WeaponInfos
 * Weapon::isClipFull(WeaponInfos*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34941
 * Address: 0x00449944  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34941
 * Status: analysis listing
 */

00449944 <_ZNK6Weapon10isClipFullEP11WeaponInfos>:
  449944:	e590309c 	ldr	r3, [r0, #156]
  449948:	e5900088 	ldr	r0, [r0, #136]
  44994c:	e1500003 	cmp	r0, r3
  449950:	13a00000 	movne	r0, #0	; 0x0
  449954:	03a00001 	moveq	r0, #1	; 0x1
  449958:	e12fff1e 	bx	lr
