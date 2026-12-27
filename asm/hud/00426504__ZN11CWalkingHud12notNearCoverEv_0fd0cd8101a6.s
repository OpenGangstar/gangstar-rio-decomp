/* _ZN11CWalkingHud12notNearCoverEv
 * CWalkingHud::notNearCover()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8644
 * Address: 0x00426504  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CWalkingHud
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8644
 * Status: analysis listing
 */

00426504 <_ZN11CWalkingHud12notNearCoverEv>:
  426504:	e92d40d0 	push	{r4, r6, r7, lr}
  426508:	e5903010 	ldr	r3, [r0, #16]
  42650c:	e1a04000 	mov	r4, r0
  426510:	e5933084 	ldr	r3, [r3, #132]
  426514:	e1a00003 	mov	r0, r3
  426518:	e5933000 	ldr	r3, [r3]
  42651c:	e1a0e00f 	mov	lr, pc
  426520:	e593f010 	ldr	pc, [r3, #16]
  426524:	e1c460d8 	ldrd	r6, [r4, #8]
  426528:	e3e00c02 	mvn	r0, #512	; 0x200
  42652c:	e3e01000 	mvn	r1, #0	; 0x0
  426530:	e0062000 	and	r2, r6, r0
  426534:	e0073001 	and	r3, r7, r1
  426538:	e1c420f8 	strd	r2, [r4, #8]
  42653c:	e8bd80d0 	pop	{r4, r6, r7, pc}
