/* _ZN11CHudManager9showGetupEv
 * CHudManager::showGetup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6110
 * Address: 0x004225a4  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 6110
 * Status: analysis listing
 */

004225a4 <_ZN11CHudManager9showGetupEv>:
  4225a4:	e92d4010 	push	{r4, lr}
  4225a8:	e5903004 	ldr	r3, [r0, #4]
  4225ac:	e1a04000 	mov	r4, r0
  4225b0:	e1a00003 	mov	r0, r3
  4225b4:	e5933000 	ldr	r3, [r3]
  4225b8:	e1a0e00f 	mov	lr, pc
  4225bc:	e593f00c 	ldr	pc, [r3, #12]
  4225c0:	e3500000 	cmp	r0, #0	; 0x0
  4225c4:	08bd8010 	popeq	{r4, pc}
  4225c8:	e5940004 	ldr	r0, [r4, #4]
  4225cc:	e3a01001 	mov	r1, #1	; 0x1
  4225d0:	e8bd4010 	pop	{r4, lr}
  4225d4:	ea00111b 	b	426a48 <_ZN11CWalkingHud9showGetupEb>
