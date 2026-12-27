/* _ZN11CHudManager10notNearCarEv
 * CHudManager::notNearCar()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26838
 * Address: 0x004224ac  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 26838
 * Status: analysis listing
 */

004224ac <_ZN11CHudManager10notNearCarEv>:
  4224ac:	e92d4010 	push	{r4, lr}
  4224b0:	e5903004 	ldr	r3, [r0, #4]
  4224b4:	e1a04000 	mov	r4, r0
  4224b8:	e1a00003 	mov	r0, r3
  4224bc:	e5933000 	ldr	r3, [r3]
  4224c0:	e1a0e00f 	mov	lr, pc
  4224c4:	e593f00c 	ldr	pc, [r3, #12]
  4224c8:	e3500000 	cmp	r0, #0	; 0x0
  4224cc:	08bd8010 	popeq	{r4, pc}
  4224d0:	e5940004 	ldr	r0, [r4, #4]
  4224d4:	e8bd4010 	pop	{r4, lr}
  4224d8:	ea000fd7 	b	42643c <_ZN11CWalkingHud10notNearCarEv>
