/* _ZNK11CHudManager11isNearCoverEv
 * CHudManager::isNearCover() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15693
 * Address: 0x00422574  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 15693
 * Status: analysis listing
 */

00422574 <_ZNK11CHudManager11isNearCoverEv>:
  422574:	e92d4010 	push	{r4, lr}
  422578:	e5903004 	ldr	r3, [r0, #4]
  42257c:	e1a04000 	mov	r4, r0
  422580:	e1a00003 	mov	r0, r3
  422584:	e5933000 	ldr	r3, [r3]
  422588:	e1a0e00f 	mov	lr, pc
  42258c:	e593f00c 	ldr	pc, [r3, #12]
  422590:	e3500000 	cmp	r0, #0	; 0x0
  422594:	08bd8010 	popeq	{r4, pc}
  422598:	e5940004 	ldr	r0, [r4, #4]
  42259c:	e8bd4010 	pop	{r4, lr}
  4225a0:	ea000fe6 	b	426540 <_ZNK11CWalkingHud11isNearCoverEv>
