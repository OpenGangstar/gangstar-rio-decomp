/* _ZN20OnFootControlHandler19handleStickReleasedEv
 * OnFootControlHandler::handleStickReleased()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7043
 * Address: 0x004419b8  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:OnFootControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7043
 * Status: analysis listing
 */

004419b8 <_ZN20OnFootControlHandler19handleStickReleasedEv>:
  4419b8:	e92d4010 	push	{r4, lr}
  4419bc:	e5903004 	ldr	r3, [r0, #4]
  4419c0:	e3a01000 	mov	r1, #0	; 0x0
  4419c4:	e1a00003 	mov	r0, r3
  4419c8:	e1a02001 	mov	r2, r1
  4419cc:	e5933000 	ldr	r3, [r3]
  4419d0:	e1a0e00f 	mov	lr, pc
  4419d4:	e593f18c 	ldr	pc, [r3, #396]
  4419d8:	e8bd8010 	pop	{r4, pc}
