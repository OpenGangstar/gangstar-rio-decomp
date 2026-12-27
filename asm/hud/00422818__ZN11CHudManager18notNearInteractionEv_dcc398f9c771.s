/* _ZN11CHudManager18notNearInteractionEv
 * CHudManager::notNearInteraction()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26960
 * Address: 0x00422818  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 26960
 * Status: analysis listing
 */

00422818 <_ZN11CHudManager18notNearInteractionEv>:
  422818:	e92d4010 	push	{r4, lr}
  42281c:	e5903004 	ldr	r3, [r0, #4]
  422820:	e1a04000 	mov	r4, r0
  422824:	e1a00003 	mov	r0, r3
  422828:	e5933000 	ldr	r3, [r3]
  42282c:	e1a0e00f 	mov	lr, pc
  422830:	e593f00c 	ldr	pc, [r3, #12]
  422834:	e3500000 	cmp	r0, #0	; 0x0
  422838:	08bd8010 	popeq	{r4, pc}
  42283c:	e5940004 	ldr	r0, [r4, #4]
  422840:	e8bd4010 	pop	{r4, lr}
  422844:	ea000ff1 	b	426810 <_ZN11CWalkingHud18notNearInteractionEv>
