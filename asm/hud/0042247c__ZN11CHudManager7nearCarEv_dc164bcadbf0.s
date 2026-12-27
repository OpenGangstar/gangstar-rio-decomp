/* _ZN11CHudManager7nearCarEv
 * CHudManager::nearCar()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28431
 * Address: 0x0042247c  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 28431
 * Status: analysis listing
 */

0042247c <_ZN11CHudManager7nearCarEv>:
  42247c:	e92d4010 	push	{r4, lr}
  422480:	e5903004 	ldr	r3, [r0, #4]
  422484:	e1a04000 	mov	r4, r0
  422488:	e1a00003 	mov	r0, r3
  42248c:	e5933000 	ldr	r3, [r3]
  422490:	e1a0e00f 	mov	lr, pc
  422494:	e593f00c 	ldr	pc, [r3, #12]
  422498:	e3500000 	cmp	r0, #0	; 0x0
  42249c:	08bd8010 	popeq	{r4, pc}
  4224a0:	e5940004 	ldr	r0, [r4, #4]
  4224a4:	e8bd4010 	pop	{r4, lr}
  4224a8:	ea000fcf 	b	4263ec <_ZN11CWalkingHud7nearCarEv>
