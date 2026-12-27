/* _ZN11CHudManager18setInteractionIconEi
 * CHudManager::setInteractionIcon(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3053
 * Address: 0x00422878  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 3053
 * Status: analysis listing
 */

00422878 <_ZN11CHudManager18setInteractionIconEi>:
  422878:	e92d4070 	push	{r4, r5, r6, lr}
  42287c:	e5903004 	ldr	r3, [r0, #4]
  422880:	e1a04000 	mov	r4, r0
  422884:	e1a05001 	mov	r5, r1
  422888:	e1a00003 	mov	r0, r3
  42288c:	e5933000 	ldr	r3, [r3]
  422890:	e1a0e00f 	mov	lr, pc
  422894:	e593f00c 	ldr	pc, [r3, #12]
  422898:	e3500000 	cmp	r0, #0	; 0x0
  42289c:	08bd8070 	popeq	{r4, r5, r6, pc}
  4228a0:	e5940004 	ldr	r0, [r4, #4]
  4228a4:	e1a01005 	mov	r1, r5
  4228a8:	e8bd4070 	pop	{r4, r5, r6, lr}
  4228ac:	ea000fee 	b	42686c <_ZN11CWalkingHud18setInteractionIconEi>
