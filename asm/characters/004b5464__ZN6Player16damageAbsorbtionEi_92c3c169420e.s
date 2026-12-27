/* _ZN6Player16damageAbsorbtionEi
 * Player::damageAbsorbtion(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4420
 * Address: 0x004b5464  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 4420
 * Status: analysis listing
 */

004b5464 <_ZN6Player16damageAbsorbtionEi>:
  4b5464:	e92d4070 	push	{r4, r5, r6, lr}
  4b5468:	e1a04001 	mov	r4, r1
  4b546c:	e1a05000 	mov	r5, r0
  4b5470:	ebfb55a0 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4b5474:	e3a01000 	mov	r1, #0	; 0x0
  4b5478:	ebfdbcdd 	bl	4247f4 <_ZN11CHudManager17pokeAbsorbtionBarEb>
  4b547c:	e1a00005 	mov	r0, r5
  4b5480:	e1a01004 	mov	r1, r4
  4b5484:	e8bd4070 	pop	{r4, r5, r6, lr}
  4b5488:	ea031bde 	b	57c408 <_ZN9Character16damageAbsorbtionEi>
