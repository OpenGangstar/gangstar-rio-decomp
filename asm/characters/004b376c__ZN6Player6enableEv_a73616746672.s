/* _ZN6Player6enableEv
 * Player::enable()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17052
 * Address: 0x004b376c  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 17052
 * Status: analysis listing
 */

004b376c <_ZN6Player6enableEv>:
  4b376c:	e92d4070 	push	{r4, r5, r6, lr}
  4b3770:	e1a04000 	mov	r4, r0
  4b3774:	eb02dd62 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  4b3778:	e2505000 	subs	r5, r0, #0	; 0x0
  4b377c:	18bd8070 	popne	{r4, r5, r6, pc}
  4b3780:	e1a00004 	mov	r0, r4
  4b3784:	eb02f0e2 	bl	56fb14 <_ZN9Character15resetCollisionsEv>
  4b3788:	e1a00004 	mov	r0, r4
  4b378c:	eb02f5c3 	bl	570ea0 <_ZN9Character6enableEv>
  4b3790:	e1a00004 	mov	r0, r4
  4b3794:	e1a01005 	mov	r1, r5
  4b3798:	e5943000 	ldr	r3, [r4]
  4b379c:	e1a0e00f 	mov	lr, pc
  4b37a0:	e593f0e0 	ldr	pc, [r3, #224]
  4b37a4:	e8bd8070 	pop	{r4, r5, r6, pc}
