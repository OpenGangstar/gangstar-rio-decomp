/* _ZNK11CWalkingHud17isNearInteractionEv
 * CWalkingHud::isNearInteraction() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11284
 * Address: 0x0042684c  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CWalkingHud
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 11284
 * Status: analysis listing
 */

0042684c <_ZNK11CWalkingHud17isNearInteractionEv>:
  42684c:	e92d4010 	push	{r4, lr}
  426850:	e5903010 	ldr	r3, [r0, #16]
  426854:	e59330c0 	ldr	r3, [r3, #192]
  426858:	e1a00003 	mov	r0, r3
  42685c:	e5933000 	ldr	r3, [r3]
  426860:	e1a0e00f 	mov	lr, pc
  426864:	e593f018 	ldr	pc, [r3, #24]
  426868:	e8bd8010 	pop	{r4, pc}
