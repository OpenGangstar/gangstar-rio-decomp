/* _ZNK11CHudManager9isNearCarEv
 * CHudManager::isNearCar() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14044
 * Address: 0x004224dc  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 14044
 * Status: analysis listing
 */

004224dc <_ZNK11CHudManager9isNearCarEv>:
  4224dc:	e92d4010 	push	{r4, lr}
  4224e0:	e5903004 	ldr	r3, [r0, #4]
  4224e4:	e1a04000 	mov	r4, r0
  4224e8:	e1a00003 	mov	r0, r3
  4224ec:	e5933000 	ldr	r3, [r3]
  4224f0:	e1a0e00f 	mov	lr, pc
  4224f4:	e593f00c 	ldr	pc, [r3, #12]
  4224f8:	e3500000 	cmp	r0, #0	; 0x0
  4224fc:	08bd8010 	popeq	{r4, pc}
  422500:	e5940004 	ldr	r0, [r4, #4]
  422504:	e8bd4010 	pop	{r4, lr}
  422508:	ea000fda 	b	426478 <_ZNK11CWalkingHud9isNearCarEv>
