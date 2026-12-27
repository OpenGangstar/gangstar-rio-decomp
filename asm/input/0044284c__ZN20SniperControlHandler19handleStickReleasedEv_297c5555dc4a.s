/* _ZN20SniperControlHandler19handleStickReleasedEv
 * SniperControlHandler::handleStickReleased()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34311
 * Address: 0x0044284c  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:SniperControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34311
 * Status: analysis listing
 */

0044284c <_ZN20SniperControlHandler19handleStickReleasedEv>:
  44284c:	e92d4010 	push	{r4, lr}
  442850:	e5903004 	ldr	r3, [r0, #4]
  442854:	e3a01000 	mov	r1, #0	; 0x0
  442858:	e1a00003 	mov	r0, r3
  44285c:	e1a02001 	mov	r2, r1
  442860:	e5933000 	ldr	r3, [r3]
  442864:	e1a0e00f 	mov	lr, pc
  442868:	e593f18c 	ldr	pc, [r3, #396]
  44286c:	e8bd8010 	pop	{r4, pc}
