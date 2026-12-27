/* _ZN11CHudManager12notNearCoverEv
 * CHudManager::notNearCover()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26046
 * Address: 0x00422544  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 26046
 * Status: analysis listing
 */

00422544 <_ZN11CHudManager12notNearCoverEv>:
  422544:	e92d4010 	push	{r4, lr}
  422548:	e5903004 	ldr	r3, [r0, #4]
  42254c:	e1a04000 	mov	r4, r0
  422550:	e1a00003 	mov	r0, r3
  422554:	e5933000 	ldr	r3, [r3]
  422558:	e1a0e00f 	mov	lr, pc
  42255c:	e593f00c 	ldr	pc, [r3, #12]
  422560:	e3500000 	cmp	r0, #0	; 0x0
  422564:	08bd8010 	popeq	{r4, pc}
  422568:	e5940004 	ldr	r0, [r4, #4]
  42256c:	e8bd4010 	pop	{r4, lr}
  422570:	ea000fe3 	b	426504 <_ZN11CWalkingHud12notNearCoverEv>
