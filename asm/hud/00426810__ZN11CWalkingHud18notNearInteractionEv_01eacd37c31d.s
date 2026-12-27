/* _ZN11CWalkingHud18notNearInteractionEv
 * CWalkingHud::notNearInteraction()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23861
 * Address: 0x00426810  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CWalkingHud
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23861
 * Status: analysis listing
 */

00426810 <_ZN11CWalkingHud18notNearInteractionEv>:
  426810:	e92d40d0 	push	{r4, r6, r7, lr}
  426814:	e5903010 	ldr	r3, [r0, #16]
  426818:	e1a04000 	mov	r4, r0
  42681c:	e59330c0 	ldr	r3, [r3, #192]
  426820:	e1a00003 	mov	r0, r3
  426824:	e5933000 	ldr	r3, [r3]
  426828:	e1a0e00f 	mov	lr, pc
  42682c:	e593f010 	ldr	pc, [r3, #16]
  426830:	e1c460d8 	ldrd	r6, [r4, #8]
  426834:	e3e00000 	mvn	r0, #0	; 0x0
  426838:	e3e01010 	mvn	r1, #16	; 0x10
  42683c:	e0062000 	and	r2, r6, r0
  426840:	e0073001 	and	r3, r7, r1
  426844:	e1c420f8 	strd	r2, [r4, #8]
  426848:	e8bd80d0 	pop	{r4, r6, r7, pc}
