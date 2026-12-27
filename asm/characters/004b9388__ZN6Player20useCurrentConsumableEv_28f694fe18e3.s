/* _ZN6Player20useCurrentConsumableEv
 * Player::useCurrentConsumable()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30822
 * Address: 0x004b9388  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 30822
 * Status: analysis listing
 */

004b9388 <_ZN6Player20useCurrentConsumableEv>:
  4b9388:	e92d4010 	push	{r4, lr}
  4b938c:	e5903b64 	ldr	r3, [r0, #2916]
  4b9390:	e1a04000 	mov	r4, r0
  4b9394:	e0803103 	add	r3, r0, r3, lsl #2
  4b9398:	e5930b54 	ldr	r0, [r3, #2900]
  4b939c:	ebff369e 	bl	486e1c <_ZN14ConsumableItem7isEmptyEv>
  4b93a0:	e3500000 	cmp	r0, #0	; 0x0
  4b93a4:	18bd8010 	popne	{r4, pc}
  4b93a8:	e5943b64 	ldr	r3, [r4, #2916]
  4b93ac:	e0844103 	add	r4, r4, r3, lsl #2
  4b93b0:	e5943b54 	ldr	r3, [r4, #2900]
  4b93b4:	e1a00003 	mov	r0, r3
  4b93b8:	e5933000 	ldr	r3, [r3]
  4b93bc:	e1a0e00f 	mov	lr, pc
  4b93c0:	e593f008 	ldr	pc, [r3, #8]
  4b93c4:	e8bd8010 	pop	{r4, pc}
