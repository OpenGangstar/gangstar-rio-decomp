/* _ZNK11CHudManager17isNearInteractionEv
 * CHudManager::isNearInteraction() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6688
 * Address: 0x00422848  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 6688
 * Status: analysis listing
 */

00422848 <_ZNK11CHudManager17isNearInteractionEv>:
  422848:	e92d4010 	push	{r4, lr}
  42284c:	e5903004 	ldr	r3, [r0, #4]
  422850:	e1a04000 	mov	r4, r0
  422854:	e1a00003 	mov	r0, r3
  422858:	e5933000 	ldr	r3, [r3]
  42285c:	e1a0e00f 	mov	lr, pc
  422860:	e593f00c 	ldr	pc, [r3, #12]
  422864:	e3500000 	cmp	r0, #0	; 0x0
  422868:	08bd8010 	popeq	{r4, pc}
  42286c:	e5940004 	ldr	r0, [r4, #4]
  422870:	e8bd4010 	pop	{r4, lr}
  422874:	ea000ff4 	b	42684c <_ZNK11CWalkingHud17isNearInteractionEv>
