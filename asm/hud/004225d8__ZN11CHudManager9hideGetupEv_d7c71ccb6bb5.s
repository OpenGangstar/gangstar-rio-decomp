/* _ZN11CHudManager9hideGetupEv
 * CHudManager::hideGetup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25879
 * Address: 0x004225d8  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 25879
 * Status: analysis listing
 */

004225d8 <_ZN11CHudManager9hideGetupEv>:
  4225d8:	e92d4010 	push	{r4, lr}
  4225dc:	e5903004 	ldr	r3, [r0, #4]
  4225e0:	e1a04000 	mov	r4, r0
  4225e4:	e1a00003 	mov	r0, r3
  4225e8:	e5933000 	ldr	r3, [r3]
  4225ec:	e1a0e00f 	mov	lr, pc
  4225f0:	e593f00c 	ldr	pc, [r3, #12]
  4225f4:	e3500000 	cmp	r0, #0	; 0x0
  4225f8:	08bd8010 	popeq	{r4, pc}
  4225fc:	e5940004 	ldr	r0, [r4, #4]
  422600:	e3a01000 	mov	r1, #0	; 0x0
  422604:	e8bd4010 	pop	{r4, lr}
  422608:	ea00110e 	b	426a48 <_ZN11CWalkingHud9showGetupEb>
