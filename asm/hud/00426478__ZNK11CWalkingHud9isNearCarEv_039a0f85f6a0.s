/* _ZNK11CWalkingHud9isNearCarEv
 * CWalkingHud::isNearCar() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27612
 * Address: 0x00426478  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CWalkingHud
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 27612
 * Status: analysis listing
 */

00426478 <_ZNK11CWalkingHud9isNearCarEv>:
  426478:	e92d4010 	push	{r4, lr}
  42647c:	e5903010 	ldr	r3, [r0, #16]
  426480:	e5933058 	ldr	r3, [r3, #88]
  426484:	e1a00003 	mov	r0, r3
  426488:	e5933000 	ldr	r3, [r3]
  42648c:	e1a0e00f 	mov	lr, pc
  426490:	e593f018 	ldr	pc, [r3, #24]
  426494:	e8bd8010 	pop	{r4, pc}
