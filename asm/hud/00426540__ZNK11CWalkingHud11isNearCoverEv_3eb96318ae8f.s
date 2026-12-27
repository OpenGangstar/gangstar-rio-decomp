/* _ZNK11CWalkingHud11isNearCoverEv
 * CWalkingHud::isNearCover() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35674
 * Address: 0x00426540  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CWalkingHud
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 35674
 * Status: analysis listing
 */

00426540 <_ZNK11CWalkingHud11isNearCoverEv>:
  426540:	e92d4010 	push	{r4, lr}
  426544:	e5903010 	ldr	r3, [r0, #16]
  426548:	e5933084 	ldr	r3, [r3, #132]
  42654c:	e1a00003 	mov	r0, r3
  426550:	e5933000 	ldr	r3, [r3]
  426554:	e1a0e00f 	mov	lr, pc
  426558:	e593f018 	ldr	pc, [r3, #24]
  42655c:	e8bd8010 	pop	{r4, pc}
