/* _ZN21JetpackControlHandler15handleStickMoveEPK11EvStickMove
 * JetpackControlHandler::handleStickMove(EvStickMove const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28334
 * Address: 0x00440de0  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:JetpackControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28334
 * Status: analysis listing
 */

00440de0 <_ZN21JetpackControlHandler15handleStickMoveEPK11EvStickMove>:
  440de0:	e92d4010 	push	{r4, lr}
  440de4:	edd17a03 	flds	s15, [r1, #12]
  440de8:	eef57ac0 	fcmpezs	s15
  440dec:	e1a04001 	mov	r4, r1
  440df0:	eef1fa10 	fmstat
  440df4:	d8bd8010 	pople	{r4, pc}
  440df8:	e59f303c 	ldr	r3, [pc, #60]	; 440e3c <_ZN21JetpackControlHandler15handleStickMoveEPK11EvStickMove+0x5c>
  440dfc:	e79f3003 	ldr	r3, [pc, r3]
  440e00:	e5933000 	ldr	r3, [r3]
  440e04:	e1a00003 	mov	r0, r3
  440e08:	e5933000 	ldr	r3, [r3]
  440e0c:	e1a0e00f 	mov	lr, pc
  440e10:	e593f140 	ldr	pc, [r3, #320]
  440e14:	e2503000 	subs	r3, r0, #0	; 0x0
  440e18:	08bd8010 	popeq	{r4, pc}
  440e1c:	e593304c 	ldr	r3, [r3, #76]
  440e20:	e5933010 	ldr	r3, [r3, #16]
  440e24:	e3530029 	cmp	r3, #41	; 0x29
  440e28:	18bd8010 	popne	{r4, pc}
  440e2c:	e594200c 	ldr	r2, [r4, #12]
  440e30:	e5941008 	ldr	r1, [r4, #8]
  440e34:	e8bd4010 	pop	{r4, lr}
  440e38:	ea02b0ec 	b	4ed1f0 <_ZN7Jetpack4moveEff>
  440e3c:	00a47df0 	.word	0x00a47df0
