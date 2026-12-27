/* _ZN11CHudManager11notNearItemEv
 * CHudManager::notNearItem()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19243
 * Address: 0x00422764  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 19243
 * Status: analysis listing
 */

00422764 <_ZN11CHudManager11notNearItemEv>:
  422764:	e92d4010 	push	{r4, lr}
  422768:	e5903004 	ldr	r3, [r0, #4]
  42276c:	e1a04000 	mov	r4, r0
  422770:	e1a00003 	mov	r0, r3
  422774:	e5933000 	ldr	r3, [r3]
  422778:	e1a0e00f 	mov	lr, pc
  42277c:	e593f00c 	ldr	pc, [r3, #12]
  422780:	e3500000 	cmp	r0, #0	; 0x0
  422784:	08bd8010 	popeq	{r4, pc}
  422788:	e5940004 	ldr	r0, [r4, #4]
  42278c:	e8bd4010 	pop	{r4, lr}
  422790:	ea000ffb 	b	426784 <_ZN11CWalkingHud11notNearItemEv>
