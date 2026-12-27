/* _ZNK11CWalkingHud10isNearItemEv
 * CWalkingHud::isNearItem() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4790
 * Address: 0x00426764  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CWalkingHud
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4790
 * Status: analysis listing
 */

00426764 <_ZNK11CWalkingHud10isNearItemEv>:
  426764:	e92d4010 	push	{r4, lr}
  426768:	e5903010 	ldr	r3, [r0, #16]
  42676c:	e593305c 	ldr	r3, [r3, #92]
  426770:	e1a00003 	mov	r0, r3
  426774:	e5933000 	ldr	r3, [r3]
  426778:	e1a0e00f 	mov	lr, pc
  42677c:	e593f018 	ldr	pc, [r3, #24]
  426780:	e8bd8010 	pop	{r4, pc}
